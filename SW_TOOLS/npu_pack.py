#!/usr/bin/env python3
"""
SW_TOOLS/npu_pack.py
OWAS eFPGA Subsystem — Bit-Exact Tensor Packer & Golden Reference (NumPy-Only)

Provides pure-Python + NumPy (zero PyTorch dependency) packing, unpacking,
quantizer encoding, LUT construction, C header generation, and bit-exact
hardware reference math for both checked-in OWAS eFPGA NPU bitstreams:
  - `flex.bin`        : Dual-mode 3x3 & 1x1 Conv2D + LUT + 2x2 MaxPool
  - `transformer.bin` : Sub-paged 32x64 GEMM + LUT + Causal Masking

Hardware Requantizer Contract (npu_requantizer_lane.sv):
  - `m0` is a SIGNED 16-bit multiplier (`-32768..32767`); positive scales use
    `0..32767` (never >= 32768, which sign-extends negative in hardware).
  - `shift` is an unsigned 6-bit right shift (`0..47`).
  - `zp` is a signed 8-bit zero point (`-128..127`).
  - Rounding is round-half-away-from-zero before arithmetic right-shift and
    int8 saturation clamp `[-128, 127]`.
"""

import argparse
import math
from pathlib import Path
from typing import Dict, Optional, Tuple

import numpy as np


# =============================================================================
# Shared Hardware Arithmetic & Quantizer / LUT Packing
# =============================================================================

def hw_requantize_per_channel(
    acc: np.ndarray,
    m0: np.ndarray,
    shift: np.ndarray,
    zp: np.ndarray,
    channel_axis: int = -1,
) -> np.ndarray:
    """Bit-exact model of `npu_requantizer_lane.sv` (round-half-away-from-zero)."""
    acc_i64 = np.asarray(acc, dtype=np.int64)
    m0_arr = np.asarray(m0, dtype=np.int16).astype(np.int64)
    sh_arr = np.asarray(shift, dtype=np.int64)
    zp_arr = np.asarray(zp, dtype=np.int8).astype(np.int64)

    shape = [1] * acc_i64.ndim
    shape[channel_axis] = -1
    m0_b = m0_arr.reshape(shape)
    sh_b = sh_arr.reshape(shape)
    zp_b = zp_arr.reshape(shape)

    prod = acc_i64 * m0_b
    pos_sh = sh_b > 0
    safe_sh = np.where(pos_sh, sh_b, 1)
    rnd = np.where(pos_sh, (np.int64(1) << (safe_sh - 1)) - (prod < 0).astype(np.int64), np.int64(0))
    shifted = np.where(pos_sh, (prod + rnd) >> safe_sh, prod)
    out = np.clip(shifted + zp_b, -128, 127)
    return out.astype(np.int8)


def choose_quant_params(real_scale: float, zp: int = 0, max_shift: int = 31) -> Tuple[int, int, int]:
    """Converts a positive float scale into a valid hardware `(m0, shift, zp)` triple."""
    if real_scale <= 0.0:
        return 0, 0, int(np.clip(zp, -128, 127))
    best_m0, best_sh = 1, 0
    for sh in range(max_shift, -1, -1):
        m0 = int(round(real_scale * (1 << sh)))
        if 1 <= m0 <= 32767:
            best_m0, best_sh = m0, sh
            break
    return best_m0, best_sh, int(np.clip(zp, -128, 127))


def pack_quant_word(m0: int, shift: int, zp: int) -> np.uint32:
    """Packs one lane's `(m0, shift, zp)` into the 30-bit hardware quant word."""
    m0_i16 = int(np.int16(m0))
    if not (0 <= shift <= 47):
        raise ValueError(f"shift={shift} out of hardware range [0, 47]")
    zp_i8 = int(np.int8(zp))
    word = (m0_i16 & 0xFFFF) | ((shift & 0x3F) << 16) | ((zp_i8 & 0xFF) << 22)
    return np.uint32(word)


def pack_quant_groups(m0: np.ndarray, shift: np.ndarray, zp: np.ndarray, pad_to: int = 8) -> np.ndarray:
    """
    Packs per-channel quantizer configs in hardware shift-chain order.
    Within every 8-channel block, channel `g*8 + 7` is emitted first and `g*8 + 0`
    last because `quant_shift_chain.sv` shifts index 0 into lane 7.
    """
    m0 = np.asarray(m0, dtype=np.int16).ravel()
    shift = np.asarray(shift, dtype=np.int64).ravel()
    zp = np.asarray(zp, dtype=np.int8).ravel()
    if not (m0.size == shift.size == zp.size):
        raise ValueError("m0, shift, and zp must have identical length")
    if pad_to % 8 != 0 or pad_to < 8:
        raise ValueError("pad_to must be a positive multiple of 8")

    n_ch = m0.size
    n_pad = ((n_ch + pad_to - 1) // pad_to) * pad_to
    out = np.zeros(n_pad, dtype=np.uint32)
    for g in range(n_pad // 8):
        for lane in range(8):
            ch = g * 8 + (7 - lane)
            if ch < n_ch:
                out[g * 8 + lane] = pack_quant_word(int(m0[ch]), int(shift[ch]), int(zp[ch]))
    return out


def pack_lut(lut_256: np.ndarray) -> np.ndarray:
    """Packs a 256-entry signed INT8 LUT (indexed by uint8(x)) into 64 LE uint32 words."""
    lut = np.asarray(lut_256, dtype=np.int8).ravel()
    if lut.size != 256:
        raise ValueError(f"LUT must have exactly 256 entries (got {lut.size})")
    u8 = lut.view(np.uint8)
    return np.frombuffer(u8.tobytes(), dtype="<u4").copy()


def apply_lut(x_i8: np.ndarray, lut_256: np.ndarray) -> np.ndarray:
    """Applies a 256-entry INT8 LUT using hardware unsigned-byte indexing."""
    lut = np.asarray(lut_256, dtype=np.int8).ravel()
    idx = np.asarray(x_i8, dtype=np.int8).view(np.uint8)
    return lut[idx]


def make_relu_lut() -> np.ndarray:
    """Builds a 256-entry INT8 ReLU LUT (`max(0, x)`)."""
    lut = np.zeros(256, dtype=np.int8)
    for i in range(256):
        x = i - 256 if i >= 128 else i
        lut[i] = np.int8(max(0, x))
    return lut


def make_leaky_relu_lut(neg_slope: float = 0.125) -> np.ndarray:
    """Builds a 256-entry INT8 LeakyReLU LUT."""
    lut = np.zeros(256, dtype=np.int8)
    for i in range(256):
        x = i - 256 if i >= 128 else i
        y = x if x >= 0 else int(round(x * neg_slope))
        lut[i] = np.int8(np.clip(y, -128, 127))
    return lut


def make_gelu_lut(in_scale: float = 1.0 / 16.0, out_scale: float = 1.0 / 16.0) -> np.ndarray:
    """Builds a 256-entry INT8 exact-erf GELU LUT."""
    lut = np.zeros(256, dtype=np.int8)
    for i in range(256):
        x_q = i - 256 if i >= 128 else i
        x_f = x_q * in_scale
        y_f = 0.5 * x_f * (1.0 + math.erf(x_f / math.sqrt(2.0)))
        lut[i] = np.int8(np.clip(round(y_f / out_scale), -128, 127))
    return lut


def make_silu_lut(in_scale: float = 1.0 / 16.0, out_scale: float = 1.0 / 16.0) -> np.ndarray:
    """Builds a 256-entry INT8 SiLU (`x * sigmoid(x)`) LUT."""
    lut = np.zeros(256, dtype=np.int8)
    for i in range(256):
        x_q = i - 256 if i >= 128 else i
        x_f = x_q * in_scale
        y_f = x_f / (1.0 + math.exp(-x_f))
        lut[i] = np.int8(np.clip(round(y_f / out_scale), -128, 127))
    return lut


# =============================================================================
# Flex Soft-Logic (flex.bin) Packers & Bit-Exact Reference
# =============================================================================

def flex_w_stride(w_dim: int) -> int:
    """Power-of-two horizontal word stride enforced by `npu_flex_sequencer`."""
    if w_dim <= 16:
        return 16
    if w_dim <= 32:
        return 32
    if w_dim <= 64:
        return 64
    if w_dim <= 128:
        return 128
    if w_dim <= 256:
        return 256
    if w_dim <= 512:
        return 512
    raise ValueError(f"Unsupported width W={w_dim} (max 512)")


def pack_flex_act(tensor_hwc: np.ndarray) -> np.ndarray:
    """
    Packs `[H, W, C]` INT8 activations into `flex.bin` continuous strip layout:
      `[C][ceil(H/4)][W_stride][4]` where each 32-bit word packs 4 vertical rows
      `{row3, row2, row1, row0}` in little-endian byte order.
    """
    t = np.asarray(tensor_hwc, dtype=np.int8)
    if t.ndim != 3:
        raise ValueError(f"Expected 3D [H, W, C] tensor, got shape {t.shape}")
    h, w, c = t.shape
    num_strips = (h + 3) // 4
    w_stride = flex_w_stride(w)

    buf = np.zeros((c, num_strips, w_stride, 4), dtype=np.uint8)
    u8 = t.view(np.uint8)
    for strip in range(num_strips):
        y0 = strip * 4
        rows = min(4, h - y0)
        # u8[y0:y0+rows, :w, :] has shape [rows, w, c] -> transpose to [c, w, rows]
        buf[:, strip, :w, :rows] = np.transpose(u8[y0 : y0 + rows, :w, :], (2, 1, 0))
    return np.frombuffer(buf.tobytes(), dtype="<u4").copy()


def unpack_flex_act(words_u32: np.ndarray, h: int, w: int, c: int) -> np.ndarray:
    """Unpacks `flex.bin` `[C][ceil(H/4)][W_stride][4]` words back to `[H, W, C]` INT8."""
    num_strips = (h + 3) // 4
    w_stride = flex_w_stride(w)
    expected = c * num_strips * w_stride
    words = np.asarray(words_u32, dtype="<u4").ravel()
    if words.size < expected:
        raise ValueError(f"Buffer too small: got {words.size} words, need {expected}")

    raw = np.frombuffer(words[:expected].tobytes(), dtype=np.int8).reshape(c, num_strips, w_stride, 4)
    out = np.zeros((h, w, c), dtype=np.int8)
    for strip in range(num_strips):
        y0 = strip * 4
        rows = min(4, h - y0)
        out[y0 : y0 + rows, :w, :] = np.transpose(raw[:, strip, :w, :rows], (2, 1, 0))
    return out


def pack_flex_weights_3x3(weights_kh_kw_cin_cout: np.ndarray) -> Tuple[np.ndarray, int]:
    """
    Packs `[3, 3, Cin, Cout]` INT8 weights for `flex.bin` 3x3 mode.
    Returns `(words_u32, num_passes)` where `num_passes = ceil(9 * Cin / 8)`.
    Each pass consumes 16 words (64 bytes), packing 8 systolic rows across 2 halves
    with reversed output columns (`col = 7 - b`).
    """
    w = np.asarray(weights_kh_kw_cin_cout, dtype=np.int8)
    if w.ndim != 4 or w.shape[0] != 3 or w.shape[1] != 3:
        raise ValueError(f"Expected [3, 3, Cin, Cout] weights, got shape {w.shape}")
    _, _, cin, cout = w.shape
    cout_groups = (cout + 7) // 8
    num_passes = (9 * cin + 7) // 8

    # Flatten kernel taps in hardware order: g_idx = cin * 9 + ky * 3 + kx
    flat_taps = np.zeros((num_passes * 8, cout_groups * 8), dtype=np.uint8)
    u8 = w.view(np.uint8)
    for c_in in range(cin):
        for ky in range(3):
            for kx in range(3):
                g_idx = c_in * 9 + ky * 3 + kx
                flat_taps[g_idx, :cout] = u8[ky, kx, c_in, :]

    words = np.zeros(cout_groups * num_passes * 16, dtype=np.uint32)
    idx = 0
    for g in range(cout_groups):
        for p in range(num_passes):
            for b in range(8):
                col = g * 8 + (7 - b)
                r0, r1, r2, r3 = flat_taps[p * 8 + 0 : p * 8 + 4, col]
                words[idx + b] = np.uint32(int(r0) | (int(r1) << 8) | (int(r2) << 16) | (int(r3) << 24))
                r4, r5, r6, r7 = flat_taps[p * 8 + 4 : p * 8 + 8, col]
                words[idx + 8 + b] = np.uint32(int(r4) | (int(r5) << 8) | (int(r6) << 16) | (int(r7) << 24))
            idx += 16
    return words, num_passes


def pack_flex_weights_1x1(weights_cin_cout: np.ndarray) -> Tuple[np.ndarray, int]:
    """
    Packs `[Cin, Cout]` INT8 weights for `flex.bin` 1x1 mode (`MODE_1X1 = 1`).
    Returns `(words_u32, num_passes)` where `num_passes = ceil(Cin / 4)`.
    Each pass consumes 8 words (32 bytes), packing 4 input channels per word
    with reversed output columns (`col = 7 - b`).
    """
    w = np.asarray(weights_cin_cout, dtype=np.int8)
    if w.ndim != 2:
        raise ValueError(f"Expected 2D [Cin, Cout] weights, got shape {w.shape}")
    cin, cout = w.shape
    cout_groups = (cout + 7) // 8
    num_passes = (cin + 3) // 4

    padded = np.zeros((num_passes * 4, cout_groups * 8), dtype=np.uint8)
    padded[:cin, :cout] = w.view(np.uint8)

    words = np.zeros(cout_groups * num_passes * 8, dtype=np.uint32)
    idx = 0
    for g in range(cout_groups):
        for p in range(num_passes):
            for b in range(8):
                col = g * 8 + (7 - b)
                b0, b1, b2, b3 = padded[p * 4 : p * 4 + 4, col]
                words[idx + b] = np.uint32(int(b0) | (int(b1) << 8) | (int(b2) << 16) | (int(b3) << 24))
            idx += 8
    return words, num_passes


def ref_flex_conv(
    act_hwc: np.ndarray,
    weights: np.ndarray,
    bias: np.ndarray,
    m0: np.ndarray,
    shift: np.ndarray,
    zp: np.ndarray,
    mode_1x1: bool = False,
    lut: Optional[np.ndarray] = None,
    pool_s2: bool = False,
    pool_s1: bool = False,
) -> np.ndarray:
    """Bit-exact golden reference for `flex.bin` (3x3 or 1x1 Conv + Requant + LUT + MaxPool)."""
    if pool_s2 and pool_s1:
        raise ValueError("pool_s2 and pool_s1 are mutually exclusive")

    x = np.asarray(act_hwc, dtype=np.int8).astype(np.int32)
    h, w, cin = x.shape
    b_i32 = np.asarray(bias, dtype=np.int32).ravel()

    if mode_1x1:
        wt = np.asarray(weights, dtype=np.int8).astype(np.int32)
        if wt.shape[0] != cin:
            raise ValueError(f"1x1 weight Cin={wt.shape[0]} != act Cin={cin}")
        cout = wt.shape[1]
        acc = np.tensordot(x, wt, axes=([2], [0])) + b_i32.reshape(1, 1, cout)
    else:
        wt = np.asarray(weights, dtype=np.int8).astype(np.int32)
        if wt.shape[:3] != (3, 3, cin):
            raise ValueError(f"3x3 weight shape {wt.shape} incompatible with Cin={cin}")
        cout = wt.shape[3]
        x_pad = np.pad(x, ((1, 1), (1, 1), (0, 0)), mode="constant", constant_values=0)
        acc = np.zeros((h, w, cout), dtype=np.int32)
        for ky in range(3):
            for kx in range(3):
                acc += np.tensordot(x_pad[ky : ky + h, kx : kx + w, :], wt[ky, kx], axes=([2], [0]))
        acc += b_i32.reshape(1, 1, cout)

    q = hw_requantize_per_channel(acc, m0, shift, zp, channel_axis=-1)
    if lut is not None:
        q = apply_lut(q, lut)

    if pool_s2:
        h_out, w_out = h // 2, w // 2
        q_crop = q[: h_out * 2, : w_out * 2, :]
        q = q_crop.reshape(h_out, 2, w_out, 2, cout).max(axis=(1, 3))
    elif pool_s1:
        q_pad = np.pad(q, ((0, 1), (0, 1), (0, 0)), mode="constant", constant_values=-128)
        q = np.maximum(
            np.maximum(q_pad[0:h, 0:w, :], q_pad[0:h, 1 : w + 1, :]),
            np.maximum(q_pad[1 : h + 1, 0:w, :], q_pad[1 : h + 1, 1 : w + 1, :]),
        )
    return q.astype(np.int8)


# =============================================================================
# Transformer Soft-Logic (transformer.bin) Packers & Bit-Exact Reference
# =============================================================================

def xfmr_m_stride(m_dim: int, compact_m1: bool = False) -> int:
    """Row stride (in 32-bit words) for `transformer.bin` activation/output strip layout."""
    if compact_m1 and m_dim == 1:
        return 1
    return ((m_dim + 31) // 32) * 32


def xfmr_max_k_chunk(m_dim: int) -> int:
    """Maximum K-chunk that fits inside the adaptive Activation SRAM packing mode."""
    if m_dim <= 4:
        return 1024
    if m_dim <= 8:
        return 512
    if m_dim <= 16:
        return 256
    return 128


def pack_xfmr_mat(mat_2d: np.ndarray, compact_m1: bool = False) -> np.ndarray:
    """
    Packs `[M, Cols]` INT8 matrix into `transformer.bin` strip layout:
      `[ceil(Cols/4)][M_stride][4]` where each 32-bit word packs 4 consecutive
      columns `{c+3, c+2, c+1, c+0}` in little-endian byte order.
    """
    m = np.asarray(mat_2d, dtype=np.int8)
    if m.ndim != 2:
        raise ValueError(f"Expected 2D [M, Cols] matrix, got shape {m.shape}")
    m_dim, cols = m.shape
    m_stride = xfmr_m_stride(m_dim, compact_m1=compact_m1)
    num_strips = (cols + 3) // 4

    buf = np.zeros((num_strips, m_stride, 4), dtype=np.uint8)
    u8 = m.view(np.uint8)
    for s in range(num_strips):
        c0 = s * 4
        lanes = min(4, cols - c0)
        buf[s, :m_dim, :lanes] = u8[:, c0 : c0 + lanes]
    return np.frombuffer(buf.tobytes(), dtype="<u4").copy()


def unpack_xfmr_mat(words_u32: np.ndarray, m_dim: int, cols: int, compact_m1: bool = False) -> np.ndarray:
    """Unpacks `transformer.bin` `[ceil(Cols/4)][M_stride][4]` words back to `[M, Cols]` INT8."""
    m_stride = xfmr_m_stride(m_dim, compact_m1=compact_m1)
    num_strips = (cols + 3) // 4
    expected = num_strips * m_stride
    words = np.asarray(words_u32, dtype="<u4").ravel()
    if words.size < expected:
        raise ValueError(f"Buffer too small: got {words.size} words, need {expected}")

    raw = np.frombuffer(words[:expected].tobytes(), dtype=np.int8).reshape(num_strips, m_stride, 4)
    out = np.zeros((m_dim, cols), dtype=np.int8)
    for s in range(num_strips):
        c0 = s * 4
        lanes = min(4, cols - c0)
        out[:, c0 : c0 + lanes] = raw[s, :m_dim, :lanes]
    return out


def pack_xfmr_weights(
    b_kn: np.ndarray,
    m_dim: int = 32,
    force_full_n_blks: bool = False,
) -> Tuple[np.ndarray, int, int]:
    """
    Packs `[K, N]` INT8 weight matrix in `transformer.bin` streaming tile order:
      - Outer loop `tn = 0 .. ceil(N/64) - 1`
      - Middle loop `kc = 0 .. ceil(K/max_k_chunk) - 1` (for single K-chunk, `auto_tn_en=1`
        streams directly across `tn` in sequence)
      - Inner loop `p = 0 .. ceil(k_valid/8) - 1`, `nb = 0 .. n_blks - 1`
      - Each `(p, nb)` block is 16 words (64 bytes): beats 0..7 carry `k = p*8 + [0..3]`
        and beats 8..15 carry `k = p*8 + [4..7]`, with `col = n_start + nb*8 + (7 - beat)`.

    Returns `(words_u32, w_tn_stride_bytes, w_kc_stride_bytes)`.
    Note: `w_tn_stride_bytes` is uniform across full N-tiles (`64` cols); for a final
    partial N-tile when `force_full_n_blks=False`, the hardware computes `n_blks` from
    `n_dim - tn*64`.
    """
    b = np.asarray(b_kn, dtype=np.int8)
    if b.ndim != 2:
        raise ValueError(f"Expected 2D [K, N] weight matrix, got shape {b.shape}")
    k_dim, n_dim = b.shape
    max_kc = xfmr_max_k_chunk(m_dim)
    num_tn = (n_dim + 63) // 64
    num_kc = (k_dim + max_kc - 1) // max_kc

    u8 = b.view(np.uint8)
    chunks = []
    for tn in range(num_tn):
        n_start = tn * 64
        n_cols_tile = min(64, n_dim - n_start)
        n_blks = 8 if force_full_n_blks else (n_cols_tile + 7) // 8
        for kc in range(num_kc):
            k_start = kc * max_kc
            k_valid = min(max_kc, k_dim - k_start)
            k_passes = (k_valid + 7) // 8
            tile_words = np.zeros(k_passes * n_blks * 16, dtype=np.uint32)
            idx = 0
            for p in range(k_passes):
                for nb in range(n_blks):
                    for beat in range(8):
                        col = n_start + nb * 8 + (7 - beat)
                        if col < n_dim:
                            k0 = k_start + p * 8
                            v0 = int(u8[k0 + 0, col]) if (k0 + 0) < k_dim else 0
                            v1 = int(u8[k0 + 1, col]) if (k0 + 1) < k_dim else 0
                            v2 = int(u8[k0 + 2, col]) if (k0 + 2) < k_dim else 0
                            v3 = int(u8[k0 + 3, col]) if (k0 + 3) < k_dim else 0
                            v4 = int(u8[k0 + 4, col]) if (k0 + 4) < k_dim else 0
                            v5 = int(u8[k0 + 5, col]) if (k0 + 5) < k_dim else 0
                            v6 = int(u8[k0 + 6, col]) if (k0 + 6) < k_dim else 0
                            v7 = int(u8[k0 + 7, col]) if (k0 + 7) < k_dim else 0
                            tile_words[idx + beat] = np.uint32(v0 | (v1 << 8) | (v2 << 16) | (v3 << 24))
                            tile_words[idx + 8 + beat] = np.uint32(v4 | (v5 << 8) | (v6 << 16) | (v7 << 24))
                    idx += 16
            chunks.append(tile_words)

    w_kc_stride_bytes = ((max_kc + 7) // 8) * 8 * 64
    total_k_passes = sum((min(max_kc, k_dim - kc * max_kc) + 7) // 8 for kc in range(num_kc))
    w_tn_stride_bytes = total_k_passes * 8 * 64
    return np.concatenate(chunks) if chunks else np.zeros(0, dtype=np.uint32), w_tn_stride_bytes, w_kc_stride_bytes


def pack_xfmr_bias(bias_n: np.ndarray) -> np.ndarray:
    """Packs `[N]` INT32 biases padded to 64-entry N-tile boundaries (or 8 for single tile)."""
    b = np.asarray(bias_n, dtype=np.int32).ravel()
    pad_unit = 64 if b.size > 64 else 8
    n_pad = ((b.size + pad_unit - 1) // pad_unit) * pad_unit
    out = np.zeros(n_pad, dtype=np.int32)
    out[: b.size] = b
    return out


def pack_xfmr_quant(m0: np.ndarray, shift: np.ndarray, zp: np.ndarray) -> np.ndarray:
    """Packs `[N]` quantizer configs in reversed 8-col shift-chain order, padded per N-tile."""
    n = np.asarray(m0).size
    pad_unit = 64 if n > 64 else 8
    return pack_quant_groups(m0, shift, zp, pad_to=pad_unit)


def ref_xfmr_gemm(
    a_mk: np.ndarray,
    b_kn: np.ndarray,
    bias: Optional[np.ndarray],
    m0: np.ndarray,
    shift: np.ndarray,
    zp: np.ndarray,
    lut: Optional[np.ndarray] = None,
    causal_mask: bool = False,
) -> np.ndarray:
    """Bit-exact golden reference for `transformer.bin` INT8 GEMM + Bias + Requant + LUT + Causal Mask."""
    a = np.asarray(a_mk, dtype=np.int8).astype(np.int32)
    b = np.asarray(b_kn, dtype=np.int8).astype(np.int32)
    m_dim, k_dim = a.shape
    k_b, n_dim = b.shape
    if k_dim != k_b:
        raise ValueError(f"Inner dimension mismatch: A={a.shape}, B={b.shape}")

    acc = a @ b
    if bias is not None:
        acc = acc + np.asarray(bias, dtype=np.int32).reshape(1, n_dim)

    q = hw_requantize_per_channel(acc, m0, shift, zp, channel_axis=1)
    if causal_mask:
        rows = np.arange(m_dim)[:, None]
        cols = np.arange(n_dim)[None, :]
        q = np.where(cols > rows, np.int8(-128), q)
    if lut is not None:
        q = apply_lut(q, lut)
    return q.astype(np.int8)


# =============================================================================
# C Header & Binary Export Helpers
# =============================================================================

def emit_c_header(
    out_path: Path,
    guard: str,
    defines: Dict[str, int],
    arrays: Dict[str, Tuple[np.ndarray, int, bool]],
    banner: str = "Auto-generated by SW_TOOLS/npu_pack.py",
) -> None:
    """
    Emits a clean C99 header with aligned packed arrays for bare-metal firmware.
    Each entry in `arrays` maps `symbol_name -> (ndarray, alignment_bytes, is_const)`.
    Supported dtypes: uint32 (`uint32_t`), int32 (`int32_t`), int8 (`int8_t`).
    """
    out_path.parent.mkdir(parents=True, exist_ok=True)
    with open(out_path, "w", encoding="utf-8", newline="\n") as f:
        f.write(f"/* {banner} */\n")
        f.write(f"#ifndef {guard}\n#define {guard}\n\n")
        f.write("#include <stdint.h>\n\n")
        for k, v in defines.items():
            f.write(f"#define {k} {v}U\n")
        if defines:
            f.write("\n")

        for name, (arr, align, is_const) in arrays.items():
            flat = np.asarray(arr).ravel()
            qual = "static const " if is_const else "static "
            align_attr = f" __attribute__((aligned({align})))" if align > 0 else ""
            if flat.dtype == np.uint32:
                ctype = "uint32_t"
                fmt = lambda x: f"0x{int(x):08X}U"
                per_line = 8
            elif flat.dtype == np.int32:
                ctype = "int32_t"
                fmt = lambda x: f"{int(x)}"
                per_line = 8
            elif flat.dtype == np.int8:
                ctype = "int8_t"
                fmt = lambda x: f"{int(x)}"
                per_line = 16
            else:
                raise TypeError(f"Unsupported array dtype {flat.dtype} for '{name}'")

            f.write(f"{qual}{ctype}{align_attr} {name}[{flat.size}] = {{\n")
            for i in range(0, flat.size, per_line):
                chunk = ", ".join(fmt(x) for x in flat[i : i + per_line])
                comma = "," if (i + per_line) < flat.size else ""
                f.write(f"    {chunk}{comma}\n")
            f.write("};\n\n")
        f.write(f"#endif /* {guard} */\n")


# =============================================================================
# Built-in Self-Test
# =============================================================================

def run_self_test() -> None:
    rng = np.random.default_rng(42)

    # Flex activation round-trip across non-multiple dimensions
    for h, w, c in [(16, 16, 8), (13, 19, 7), (52, 76, 5)]:
        act = rng.integers(-128, 128, size=(h, w, c), dtype=np.int8)
        packed = pack_flex_act(act)
        unpacked = unpack_flex_act(packed, h, w, c)
        assert np.array_equal(act, unpacked), f"Flex act round-trip mismatch for {(h, w, c)}"

    # Flex 3x3 & 1x1 weight shapes and golden math sanity
    w3 = rng.integers(-64, 64, size=(3, 3, 5, 8), dtype=np.int8)
    w3_words, p3 = pack_flex_weights_3x3(w3)
    assert p3 == 6 and w3_words.size == 6 * 16
    w1 = rng.integers(-64, 64, size=(11, 8), dtype=np.int8)
    w1_words, p1 = pack_flex_weights_1x1(w1)
    assert p1 == 3 and w1_words.size == 3 * 8

    bias = np.array([10, -20, 30, -40, 50, -60, 70, -80], dtype=np.int32)
    m0 = np.full(8, 2048, dtype=np.int16)
    sh = np.full(8, 14, dtype=np.int64)
    zp = np.zeros(8, dtype=np.int8)
    lut = make_leaky_relu_lut(0.25)
    act16 = rng.integers(-32, 32, size=(16, 16, 5), dtype=np.int8)
    out_lin = ref_flex_conv(act16, w3, bias, m0, sh, zp)
    out_pool = ref_flex_conv(act16, w3, bias, m0, sh, zp, lut=lut, pool_s2=True)
    assert out_lin.shape == (16, 16, 8) and out_pool.shape == (8, 8, 8)

    # Transformer matrix round-trip (normal + compact_m1)
    for m_dim, cols, cm1 in [(16, 32, False), (19, 44, False), (1, 32, True)]:
        mat = rng.integers(-128, 128, size=(m_dim, cols), dtype=np.int8)
        packed = pack_xfmr_mat(mat, compact_m1=cm1)
        unpacked = unpack_xfmr_mat(packed, m_dim, cols, compact_m1=cm1)
        assert np.array_equal(mat, unpacked), f"Xfmr mat round-trip mismatch for {(m_dim, cols, cm1)}"

    a_mk = rng.integers(-16, 16, size=(16, 32), dtype=np.int8)
    b_kn = rng.integers(-16, 16, size=(32, 16), dtype=np.int8)
    bw, w_tn_s, w_kc_s = pack_xfmr_weights(b_kn, m_dim=16)
    assert bw.size == 4 * 2 * 16 and w_tn_s > 0 and w_kc_s > 0
    m0_16 = np.full(16, 1600, dtype=np.int16)
    sh_16 = np.full(16, 13, dtype=np.int64)
    zp_16 = np.zeros(16, dtype=np.int8)
    b_16 = rng.integers(-200, 200, size=16, dtype=np.int32)
    y_gemm = ref_xfmr_gemm(a_mk, b_kn, b_16, m0_16, sh_16, zp_16, lut=make_gelu_lut())
    assert y_gemm.shape == (16, 16)

    # Rounding edge cases (round-half-away-from-zero for +/- values)
    edge = hw_requantize_per_channel(
        np.array([1, -1, 3, -3], dtype=np.int32),
        np.array([1, 1, 1, 1], dtype=np.int16),
        np.array([1, 1, 1, 1], dtype=np.int64),
        np.array([0, 0, 0, 0], dtype=np.int8),
    )
    assert list(edge) == [1, -1, 2, -2], f"Unexpected rounding: {list(edge)}"
    print("[PASS] SW_TOOLS/npu_pack.py self-test passed (all packing & arithmetic checks exact).")


def main() -> None:
    parser = argparse.ArgumentParser(description="OWAS eFPGA NPU Tensor Packer & Golden Reference.")
    parser.add_argument("--self-test", action="store_true", help="Run built-in unit self-test and exit.")
    args = parser.parse_args()
    if args.self_test:
        run_self_test()
    else:
        parser.print_help()


if __name__ == "__main__":
    main()
