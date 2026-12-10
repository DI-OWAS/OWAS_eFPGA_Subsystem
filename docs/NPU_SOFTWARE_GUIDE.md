# DI-OWAS eFPGA NPU Software Programmer's Guide

This guide covers everything the software team needs to build, pack tensors for, simulate, and run bare-metal C applications on the two precompiled OWAS eFPGA NPU accelerators:

| Accelerator | Checked-In Bitstream | Size | Primary Workloads | Bare-Metal Driver |
| :--- | :--- | :--- | :--- | :--- |
| **Flex CNN** | `SOFT_LOGIC/flex/flex.bin` | `39,316 B` (`9,829` words) | 3×3 & 1×1 Conv2D, 256-entry LUT (ReLU / LeakyReLU / Mish / SiLU), 2×2 stride-2 & stride-1 MaxPool | `HAL/npu_flex_driver.h` |
| **Transformer / GEMM** | `SOFT_LOGIC/transformer/transformer.bin` | `39,316 B` (`9,829` words) | Arbitrary `M×K×N` INT8 GEMM, MLP / FFN, Self-Attention (`QK^T` with causal mask, `PV`), 256-entry LUT (GELU / SiLU / Exp), `M=1` compact decode | `HAL/npu_xfmr_driver.h` |

Both bitstreams are pre-routed against `OWAS_Fabric`, verified 100% bit-exact in gate-level fabric simulation, and share the exact same subsystem manager, reset sequence, PMP sandboxing, and `GPIO_IN[1]` completion interrupt contract.

---

## 1. Quick Start (Run a Demo in Seconds)

From the `DI-OWAS/chip-di-owas` repository root (in Linux / WSL with `iverilog` and RISC-V GCC):

```bash
# Fast bare-metal Flex 3x3 Conv + LeakyReLU SoC simulation (completes in seconds)
make -C units/top demo_flex

# Fast bare-metal Transformer 8x16x8 GEMM + GELU SoC simulation (completes in seconds)
make -C units/top demo_xfmr
```

Both demos compile bare-metal `rv32emc` firmware (`units/firmware/efpga_flex_demo/` and `units/firmware/efpga_xfmr_demo/`), boot the full `diowas_top` SoC (NEORV32 CPU + AXI crossbar + `SRAM0`/`SRAM1` + `efpga_subsystem_top` + NPU complex), execute real INT8 NPU math, verify 100% of output bytes bit-exact, and print `FLEX DEMO PASS` / `XFMR DEMO PASS` over `UART0`.

> **Fast Harness vs. Real Fabric**: By default, `demo_flex` and `demo_xfmr` swap the gate-level 144-tile FABulous fabric (`eFPGA_top.v`) for a cycle-accurate RTL harness (`FILE_LISTS/efpga_subsystem_{flex,xfmr}_harness.f`) so `iverilog` finishes in seconds. To run the **real** gate-level `OWAS_Fabric` with the checked-in `.bin` bitstream preloaded, use Vivado `xsim` (`SIMULATOR=xsim REAL_FABRIC=1` or `python3 scripts/run_fabric_sim.py --quick`).

---

## 2. DI-OWAS Hardware & Memory Map Contract

### 2.1 CPU & Toolchain

DI-OWAS instantiates a 50 MHz **NEORV32** configured with:
* **ISA / ABI**: `-march=rv32emc_zicsr_zifencei -mabi=ilp32e` (16-register `E` extension, hardware `M` multiply/divide, `C` compressed instructions).
* **No I-Cache / D-Cache** (`ICACHE_EN=false`, `DCACHE_EN=false`, `BURST_EN=false`): CPU reads and writes go straight to the AXI crossbar without needing cache flushes (a standard `fence` suffices for memory ordering).

### 2.2 SoC Address Map

| Region | Base Address | Size | Characteristics & Role |
| :--- | :--- | :--- | :--- |
| **`SRAM0`** | `0x0000_0000` | `16 KB` | Fast on-chip single-port SRAM (~1 word/cycle INCR bursts). Holds firmware `.text` / `.rodata`. |
| **`SRAM1`** | `0x8000_0000` | `16 KB` | Fast on-chip single-port SRAM (~1 word/cycle INCR bursts). Holds `.data`, `.bss`, stack, and small NPU arenas. |
| **`SPIRAM`** | `0x1000_0000` | `2 MB` | 1-bit SPI PSRAM via AXI-Lite bridge (~150–300 cycles/word). Usable for cold storage; **avoid for NPU DMA hot paths**. |
| **`OCTRAM`** | `0x2000_0000` | `64 MB` | 4× Octal PSRAM with AXI4 INCR burst support. **Primary real-silicon home** for `.bin` bitstreams and large ML models. |
| **`EFPGA_MGR`** | `0xF000_0000` | `256 KB` | `efpga_manager` (bitstream streaming, decoupler, PMP, watchdogs, `DEBUG_OUT[0]` soft reset). |
| **`EFPGA_SLOT`** | `0xF100_0000` | `64 KB` | Slot 0 Accelerator CSRs (`flex.bin` `0x00..0x1C` or `transformer.bin` `0x00..0x20`). |
| **`RESET_CTRL`** | `0xFFEB_0000` | `4 B` | NEORV32 CFS Register 0 (`NEORV32_CFS->REG[0]`): active-**HIGH** per-subsystem reset bits. |

### 2.3 Top-Level Reset Controller (`NEORV32_CFS->REG[0]`)

On DI-OWAS, `EFPGA_MGR->SLOT_RESET` (`0xF000_1000`) is **vacant / ignored** (reads `0`). All eFPGA domain resets are driven by `NEORV32_CFS->REG[0]` (`0xFFEB_0000`), where writing `1` **asserts** reset and `0` **releases** reset:

| Bit | Domain | Effect |
| :--- | :--- | :--- |
| `8` | `RESET_EFPGA_CON0` | Resets `efpga_manager`, decouplers, watchdogs, PMP (boots decoupled). |
| `9` | `RESET_EFPGA_CON1` | Resets AXI register slices on the connector edge. |
| `10` | `RESET_EFPGA_FAB` | Resets FABulous `ConfigFSM` only (configuration latches survive). |
| `11` | `RESET_EFPGA_SLOT` | Resets soft-logic `SLOT_SOFT_RST_N` (used by fast RTL harnesses). |
| `12` | `RESET_EFPGA_NPU` | Resets the hardened 8×8 NPU complex (PE array, requantizer, SRAM wrappers). |

### 2.4 Interrupt Wiring (Zero-Contention Completion Polling)

Do **not** hammer the AXI crossbar while the NPU is executing DMA bursts. On DI-OWAS, eFPGA interrupts are wired directly into internal NEORV32 `GPIO_PORT_IN` (`neorv32_gpio_port_get()`, zero AXI bus traffic):

| `GPIO_PORT_IN` Bit | Signal | Meaning |
| :--- | :--- | :--- |
| Bit `0` (`0x01`) | `efpga_fault_irq_o` | Latched PMP violation or AXI/AXI-Lite watchdog fault (slot is force-decoupled). |
| Bit `1` (`0x02`) | `efpga_usr_irq_o[0]` | **NPU Tile Done** (sticky high until next `START` write; requires `SLOT0_CTRL[2] = 1`). |
| Bits `4:2` | `efpga_usr_irq_o[3:1]` | Reserved user IRQ lines. |

### 2.5 Where to Store the 39 KB Bitstream

Both `flex.bin` and `transformer.bin` are **`39,316 bytes`** (`9,829` 32-bit words). Because `SRAM0` and `SRAM1` are 16 KB each, a `.bin` file **cannot** be linked into on-chip SRAM. On real hardware, store `.bin` bitstreams in:
1. **`OCTRAM` (`0x2000_0000`)** — load once at boot from SPI flash or JTAG, then pass `(const uint8_t *)0x20000000` to `efpga_subsystem_stream_bitstream_isolated()`.
2. **Streaming from SPI flash / UART0** — read chunks (e.g., 256 bytes at a time into a small `SRAM1` buffer) and write each 32-bit little-endian word directly to `EFPGA_MGR(0xF0000000)->CONFIG_DATA` (`0xF000_0008`).

> **Never strip bytes from `.bin`**: Pass the raw unmodified `39,316`-byte `.bin` file as-is. `efpga_manager` automatically byte-swaps little-endian CPU words into big-endian FABulous frames, and `ConfigFSM` automatically scans for the `0xFAB0FAB1` sync marker.

---

## 3. Universal Bring-Up Sequence (Harnesses + Real Silicon)

Use this exact sequence for **both** `flex.bin` and `transformer.bin`. Pulsing both `RESET_EFPGA_SLOT | RESET_EFPGA_NPU` and `DEBUG_OUT[0]` guarantees identical behavior on fast RTL harnesses and compiled bitstreams:

```c
#include "efpga_subsystem_hal.h"

#define EFPGA_MGR_BASE   0xF0000000UL
#define EFPGA_SLOT_BASE  0xF1000000UL
#define OWAS_RST_SLOT    (1U << 11)
#define OWAS_RST_NPU     (1U << 12)

int owas_npu_boot(const uint8_t *bitstream, size_t bs_len,
                  uint32_t pmp_base, uint32_t pmp_limit)
{
    /* Verify manager presence (0xFAB00001) */
    if (efpga_subsystem_init(EFPGA_MGR_BASE) == 0U) {
        return -1;
    }

    /* Isolate slot before streaming bitstream or programming PMP */
    if (efpga_subsystem_decouple(EFPGA_MGR_BASE, true, 10000U) != 0) {
        return -2;
    }

    /* Stream raw 39,316 B .bin while staying decoupled (pass NULL in harness mode) */
    if (bitstream != NULL && bs_len > 0U) {
        int rc = efpga_subsystem_stream_bitstream_isolated(EFPGA_MGR_BASE, bitstream, bs_len);
        if (rc != 0) {
            return rc;
        }
    }

    /* Pulse top-level SLOT + NPU resets (for harnesses & hardened NPU) */
    NEORV32_CFS->REG[0] |= (OWAS_RST_SLOT | OWAS_RST_NPU);
    for (volatile int d = 0; d < 16; d++) { __asm__ volatile("nop"); }
    NEORV32_CFS->REG[0] &= ~(OWAS_RST_SLOT | OWAS_RST_NPU);
    for (volatile int d = 0; d < 16; d++) { __asm__ volatile("nop"); }

    /* Pulse DEBUG_OUT[0] (0 -> 1) to reset compiled flex.bin / transformer.bin flops */
    efpga_subsystem_pulse_debug_reset(EFPGA_MGR_BASE);

    /* Clear any reconfiguration-induced latched watchdog/PMP faults */
    efpga_subsystem_clear_faults(EFPGA_MGR_BASE, true, true, true);

    /* Program 4 KB-aligned PMP DMA sandbox while still decoupled */
    if (pmp_limit > pmp_base) {
        if (efpga_subsystem_set_pmp_region(EFPGA_MGR_BASE, 0U,
                                           pmp_base, pmp_limit,
                                           true, true, false, false) != 0) {
            return -3;
        }
        efpga_subsystem_set_pmp_en(EFPGA_MGR_BASE, true);
    } else {
        efpga_subsystem_set_pmp_en(EFPGA_MGR_BASE, false);
    }

    /* Enable user IRQ forwarding and recouple slot */
    efpga_subsystem_set_usr_irq_en(EFPGA_MGR_BASE, true);
    efpga_subsystem_recouple(EFPGA_MGR_BASE);

    efpga_subsystem_slot_state_t st;
    efpga_subsystem_get_slot_state(EFPGA_MGR_BASE, &st);
    return st.is_decoupled ? -4 : 0;
}
```

---

## 4. Flex CNN Accelerator (`flex.bin`, `HAL/npu_flex_driver.h`)

### 4.1 Capabilities & Constraints

* **Operations**: 3×3 Conv2D (`same` zero-padding, stride 1) and 1×1 Conv2D (`MODE_1X1=1`), per-channel INT32 bias + fixed-point requantization, optional 256-entry INT8 activation LUT, optional fused 2×2 MaxPool (stride 2 or stride 1).
* **Write-Only CSRs**: Do **not** read `0xF100_0000..0xF100_001C` on `flex.bin` (read channel is tied off to save fabric LUTs). Always wait for completion via `GPIO_PORT_IN[1]`.
* **Shared Upper Address Bits & Alignment (CRITICAL)**:
  `REG_ACT_BASE` owns the shared upper address bits for all other buffers:
  * `OUT`, `BIAS`, `QUANT`, and `LUT` **must lie in the same 4 MB aligned window** as `ACT_BASE` (`addr[31:22] == ACT_BASE[31:22]`).
  * `WEIGHT` **must lie in the same 32 MB aligned window** as `ACT_BASE` (`addr[31:25] == ACT_BASE[31:25]`).
  * Required byte alignments: `ACT` & `OUT` = **64 B**, `WEIGHT` & `BIAS` & `QUANT` = **32 B**, `LUT` = **256 B**.
  * `npu_flex_validate_layer()` checks all alignment and window constraints automatically before touching hardware.

### 4.2 CSR Map (`EFPGA_SLOT_BASE = 0xF100_0000`)

| Offset | Register | Bitfields |
| :--- | :--- | :--- |
| `0x00` | `REG_CONFIG` | `[0]` `AUTO_DRAIN`, `[1]` `START` (W1P), `[2]` `START_DRAIN` (W1P), `[4]` `MODE_1X1`, `[5]` `LUT_EN`, `[6]` `POOL_S2`, `[7]` `POOL_S1`, `[18:8]` `TOTAL_PASSES`, `[26:24]` `CIN[10:8]`, `[27]` `TILE_X[4]`, `[28]` `TILE_Y[4]`, `[29]` `IMG_W[8]`, `[30]` `IMG_H[8]` |
| `0x04` | `REG_ACT_BASE` | `[31:6]` 64B-aligned activation base (owns shared `[31:25]` & `[31:22]`) |
| `0x08` | `REG_WEIGHT_BASE` | `[24:5]` 32B-aligned weight base |
| `0x0C` | `REG_OUT_BASE` | `[21:6]` 64B-aligned output base |
| `0x10` | `REG_BIAS_BASE` | `[21:5]` 32B-aligned bias base |
| `0x14` | `REG_QUANT_BASE` | `[21:5]` 32B-aligned quantizer config base |
| `0x18` | `REG_LUT_BASE` | `[21:8]` 256B-aligned LUT base |
| `0x1C` | `REG_GEOM` | `[3:0]` `TILE_X[3:0]`, `[7:4]` `TILE_Y[3:0]`, `[15:8]` `IMG_W[7:0]`, `[23:16]` `IMG_H[7:0]`, `[31:24]` `CIN[7:0]` |

### 4.3 Memory Layouts (Use `SW_TOOLS/npu_pack.py`)

* **Activations & Outputs**: `[C][ceil(H/4)][W_stride][4]` where `W_stride = next_pow2(W) >= 16` (`16, 32, 64, 128, 256, 512`). Each 32-bit word packs 4 vertical pixels `{row+3, row+2, row+1, row+0}` in little-endian byte order.
* **3×3 Weights**: `cout_groups * ceil(9*Cin/8) * 16` words (`64 B` per pass), taps ordered `g_idx = cin*9 + ky*3 + kx`, columns reversed (`col = 7 - beat`).
* **1×1 Weights**: `cout_groups * ceil(Cin/4) * 8` words (`32 B` per pass), 4 input channels per word, columns reversed (`col = 7 - beat`).
* **Bias**: `8 × int32` per output group in ascending channel order `[0..7]`.
* **Quantizer**: `8 × uint32` per output group in **reversed shift-chain order** `[7..0]`.
* **LUT**: `256 × int8` packed little-endian (`64` words), indexed by `(uint8_t)requant_out`.

### 4.4 Minimal C Example

```c
#include "npu_flex_driver.h"

static int wait_owas_irq(void *ctx) {
    (void)ctx;
    return npu_flex_wait_done_gpio(&NEORV32_GPIO->PORT_IN, (1U << 1), (1U << 0), 2000000U);
}

int run_conv(void) {
    npu_flex_layer_t layer = {
        .act_base    = (uint32_t)(uintptr_t)act_buf,
        .out_base    = (uint32_t)(uintptr_t)out_buf,
        .weight_base = (uint32_t)(uintptr_t)weight_buf,
        .bias_base   = (uint32_t)(uintptr_t)bias_buf,
        .quant_base  = (uint32_t)(uintptr_t)quant_buf,
        .lut_base    = (uint32_t)(uintptr_t)lut_buf,
        .img_h       = 16U,
        .img_w       = 16U,
        .cin         = 4U,
        .cout_groups = 1U, /* 8 output channels */
        .mode_flags  = NPU_FLEX_CFG_LUT_EN,
    };
    return npu_flex_run_layer(EFPGA_SLOT_BASE, &layer, wait_owas_irq, NULL);
}
```

---

## 5. Transformer / GEMM Accelerator (`transformer.bin`, `HAL/npu_xfmr_driver.h`)

### 5.1 Capabilities & Constraints

* **Operations**: General INT8 matrix multiplication `C[M, N] = requant(A[M, K] @ B[K, N] + bias[N])`, with optional 256-entry LUT (GELU / SiLU / Exp), optional causal masking (`col > row -> -128` before LUT), optional `ZERO_BIAS` (zero AXI beats), `SKIP_ACT_LOAD` (reuse pinned `A` tile across projections), and `COMPACT_M1` (contiguous stride-1 decode vectors when `M == 1`).
* **Adaptive K-Chunking**: The sequencer automatically packs `A` into the 8×512B Activation SRAM based on `M`:
  * `M <= 4`: up to `K = 1024` per chunk
  * `M <= 8`: up to `K = 512` per chunk
  * `M <= 16`: up to `K = 256` per chunk
  * `M > 16`: up to `K = 128` per chunk (larger `K` uses `ACC_CONT=1` across chunks automatically via `npu_xfmr_run_gemm()`).
* **Shared Upper Address Bits & Alignment**:
  * All pointers (`WEIGHT`, `OUT`, `BIAS`, `QUANT`, `LUT`) **must share `ACT_BASE[31:25]` (same 32 MB window)**.
  * All pointers only require **4-byte word alignment**.
* **Status Readback**: Unlike `flex.bin`, any AXI-Lite read of `EFPGA_SLOT_BASE` returns `{DONE (bit 31), BUSY (bit 30), 30'd0}`. Still prefer `GPIO_PORT_IN[1]` polling (`npu_xfmr_wait_done_gpio`) on DI-OWAS to avoid crossbar contention.

### 5.2 CSR Map (`EFPGA_SLOT_BASE = 0xF100_0000`)

| Offset | Register | Bitfields |
| :--- | :--- | :--- |
| `0x00` | `REG_CTRL` (RW) | **Write**: `[0]` `START`, `[1]` `START_DRAIN`, `[2]` `AUTO_DRAIN`, `[3]` `ACC_CONT`, `[4]` `SKIP_ACT_LOAD`, `[5]` `LUT_EN`, `[6]` `CAUSAL_MASK_EN`, `[7]` `ZERO_BIAS`, `[10:8]` `N_BLKS_M1`, `[11]` `AUTO_TN_EN`, `[18:12]` `K_PASSES_M1`, `[19]` `FORCE_FULL_N_BLKS`, `[22:20]` `K_VALID[10:8]`, `[23]` `COMPACT_M1_EN`. **Read**: `[31]` `DONE`, `[30]` `BUSY`. |
| `0x04` | `REG_DIM_MN` | `[15:0]` `CFG_M`, `[31:16]` `CFG_N` |
| `0x08` | `REG_DIM_KTILE` | `[7:0]` `K_VALID[7:0]`, `[15:8]` `K_CHUNK_IDX`, `[23:16]` `TILE_M`, `[31:24]` `TILE_N` |
| `0x0C` | `REG_ACT_BASE` | `[31:2]` 4B-aligned `A` base (owns shared `[31:25]`) |
| `0x10` | `REG_WEIGHT_BASE` | `[24:2]` 4B-aligned `B` base |
| `0x14` | `REG_OUT_BASE` | `[24:2]` 4B-aligned `C` base |
| `0x18` | `REG_BIAS_BASE` | `[24:2]` 4B-aligned bias base (set `0` to enable `ZERO_BIAS`) |
| `0x1C` | `REG_QUANT_BASE` | `[24:2]` 4B-aligned quantizer config base |
| `0x20` | `REG_LUT_BASE` | `[24:2]` 4B-aligned LUT base |

### 5.3 Memory Layouts (Use `SW_TOOLS/npu_pack.py`)

* **Matrices `A[M, K]` & `C[M, N]`**: `[ceil(Cols/4)][M_stride][4]` where `M_stride = 1` if `compact_m1 && M == 1`, else `ceil(M/32) * 32`. Each 32-bit word packs 4 consecutive columns `{c+3, c+2, c+1, c+0}` little-endian.
* **Weights `B[K, N]`**: Tiled sequentially by `(tn, kc, k_pass, nb)`. Each `(k_pass, nb)` block is 16 words (`64 B`): words `0..7` carry `k + [0..3]`, words `8..15` carry `k + [4..7]`, with reversed column index `col = n_start + nb*8 + (7 - beat)`.
* **Bias**: `int32` array, `256 B` (`64` entries) per N-tile (padded to 8 for `N <= 64`).
* **Quantizer**: Reversed shift-chain order within each 8-column block (`[7..0]`), `256 B` per N-tile (padded to 8 for `N <= 64`).

### 5.4 Minimal C Example

```c
#include "npu_xfmr_driver.h"

static int wait_owas_irq(void *ctx) {
    (void)ctx;
    return npu_xfmr_wait_done_gpio(&NEORV32_GPIO->PORT_IN, (1U << 1), (1U << 0), 2000000U);
}

int run_gemm(void) {
    npu_xfmr_gemm_t job = {
        .act_base      = (uint32_t)(uintptr_t)mat_a_buf,
        .weight_base   = (uint32_t)(uintptr_t)mat_b_buf,
        .out_base      = (uint32_t)(uintptr_t)mat_c_buf,
        .bias_base     = (uint32_t)(uintptr_t)bias_buf, /* or 0U for zero-bias */
        .quant_base    = (uint32_t)(uintptr_t)quant_buf,
        .lut_base      = (uint32_t)(uintptr_t)gelu_lut_buf,
        .m_dim         = 8U,
        .k_dim         = 16U,
        .n_dim         = 8U,
        .lut_en        = true,
        .causal_mask   = false,
        .skip_act_load = false,
        .compact_m1    = false,
    };
    return npu_xfmr_run_gemm(EFPGA_SLOT_BASE, &job, wait_owas_irq, NULL);
}
```

---

## 6. Requantizer Math & Offline Tensor Packing (`SW_TOOLS/npu_pack.py`)

Every output lane executes the exact integer pipeline in `npu_requantizer_lane.sv`:

```python
prod    = int64(psum_i32) * int64(scale_m0_i16)     # NOTE: scale_m0 is SIGNED 16-bit!
rnd     = (1 << (shift - 1)) - (1 if prod < 0 else 0)  # round-half-away-from-zero (when shift > 0)
shifted = (prod + rnd) >> shift
out_i8  = clamp(shifted + zero_point_i8, -128, 127)
```

> **Signed `scale_m0` Warning**: `scale_m0` is a **signed** 16-bit integer (`-32768..32767`). Always keep positive multipliers in `0..32767`; values `>= 32768` sign-extend negative in hardware. `npu_pack.choose_quant_params()` enforces this automatically.

### Packing & Generating Golden Vectors with `npu_pack.py`

```python
import numpy as np
from pathlib import Path
import sys
sys.path.insert(0, "SW_TOOLS")
import npu_pack as npu

A = np.random.randint(-16, 16, size=(8, 16), dtype=np.int8)
B = np.random.randint(-16, 16, size=(16, 8), dtype=np.int8)
bias = np.zeros(8, dtype=np.int32)
m0, sh, zp = np.full(8, 1600, np.int16), np.full(8, 13, np.int64), np.zeros(8, np.int8)
lut = npu.make_gelu_lut()

golden = npu.ref_xfmr_gemm(A, B, bias, m0, sh, zp, lut=lut)

a_words = npu.pack_xfmr_mat(A)
b_words, _, _ = npu.pack_xfmr_weights(B, m_dim=8)
q_words = npu.pack_xfmr_quant(m0, sh, zp)
lut_words = npu.pack_lut(lut)
gold_words = npu.pack_xfmr_mat(golden)

npu.emit_c_header(
    Path("my_gemm_vectors.h"),
    guard="MY_GEMM_VECTORS_H",
    defines={"GEMM_M": 8, "GEMM_K": 16, "GEMM_N": 8},
    arrays={
        "demo_act":   (a_words, 16, False),
        "demo_w":     (b_words, 16, False),
        "demo_bias":  (npu.pack_xfmr_bias(bias), 16, False),
        "demo_quant": (q_words, 16, False),
        "demo_lut":   (lut_words, 16, False),
        "demo_gold":  (gold_words, 4, True),
    },
)
```

Verify the packer itself anytime with `python3 SW_TOOLS/npu_pack.py --self-test`.

---

## 7. Simulation Workflows

| Target | Simulator | Runtime | Use Case |
| :--- | :--- | :--- | :--- |
| `make -C units/top demo_flex` / `demo_xfmr` | Icarus Verilog (`iverilog`) | ~15–45 s | Day-to-day firmware & driver development (uses fast RTL harness `FILE_LISTS/efpga_subsystem_{flex,xfmr}_harness.f`). |
| `make -C units/top demo_flex SIMULATOR=xsim REAL_FABRIC=1` | Vivado `xsim` | ~3–6 min | Full-SoC real-bitstream verification (`diowas_top` + real `OWAS_Fabric` + checked-in `.bin`). |
| `python3 scripts/run_fabric_sim.py --quick` | Vivado `xsim` | ~5–10 min | Standalone `efpga_subsystem_top` gate-level fabric verification (`--tb tb_npu_flex_crossbar_stress` or `--tb tb_npu_xfmr_fabric_smoke`). |

To convert a `.bin` file into `.hex`, 32-bit `.mem`, or a C header for custom testbenches:

```bash
python3 SW_TOOLS/bin_to_mem.py SOFT_LOGIC/flex/flex.bin -f hex -o flex.hex
```

---

## 8. Troubleshooting FAQ

1. **First write to `0xF100_0000` hangs or returns `SLVERR` / slot stays decoupled (`is_decoupled == 1`)**:
   * A watchdog or PMP fault is latched in `SLOT0_STATUS` (`0xF000_1008`). Call `efpga_subsystem_clear_faults(EFPGA_MGR_BASE, true, true, true)` **after** pulsing `DEBUG_OUT[0]` and **before** checking `is_decoupled`.
2. **NPU never finishes (timeout waiting on `GPIO_PORT_IN[1]`)**:
   * Check `SLOT0_CTRL[2]` (`USR_IRQ_EN`) is set to `1`.
   * Verify `DEBUG_OUT[0]` (`0xF000_1010`) was pulsed `0 -> 1` and left at `1` (active-low reset for both `.bin` bitstreams!).
   * Check `GPIO_PORT_IN[0]` (`efpga_fault_irq_o`): a PMP violation mid-tile immediately force-decouples the slot and freezes DMA.
3. **PMP writes read back as `0` or fail with `-2`**:
   * Hardware write-protects PMP registers unless `SLOT0_STATUS[0]` (`is_decoupled`) is `1`. Always call `efpga_subsystem_decouple()` first, program PMP (4 KB-aligned addresses; bits `[11:2]` are truncated), and recouple last.
4. **DMA reads/writes wrong addresses or trips PMP unexpectedly**:
   * Check the shared upper-bit window: `flex.bin` requires `ACT/OUT/BIAS/QUANT/LUT` within the **same 4 MB** (`[31:22]`) and `WEIGHT` within the **same 32 MB** (`[31:25]`). `transformer.bin` requires all buffers within the **same 32 MB** (`[31:25]`).
   * Verify `flex.bin` alignments (`64B` ACT/OUT, `32B` WEIGHT/BIAS/QUANT, `256B` LUT).
5. **Outputs have inverted signs or slight mismatches vs. Python reference**:
   * Quantizer words in every 8-channel group must be in **reversed order** (`ch 7` first, `ch 0` last).
   * Ensure `scale_m0 <= 32767` (signed 16-bit).
   * For `flex.bin`, verify `W_stride = next_pow2(W) >= 16` strip padding on both inputs and outputs.
6. **Hardware runs slowly when tensors live in `SPIRAM` (`0x1000_0000`)**:
   * `SPIRAM` is a 1-bit SPI bridge (~200 cycles/word). Place active tensors in `SRAM1` (`0x8000_0000`, up to 16 KB) or `OCTRAM` (`0x2000_0000`, 64 MB) on real silicon.
