#ifndef NPU_XFMR_DRIVER_H
#define NPU_XFMR_DRIVER_H

#include <stdint.h>
#include <stdbool.h>

#ifdef __cplusplus
extern "C" {
#endif

/* ===============================================================================================
 * OWAS eFPGA Soft-Logic Driver: Transformer / GEMM Accelerator (SOFT_LOGIC/transformer/transformer.bin)
 *
 * Header-only bare-metal C99 driver targeting `npu_xfmr_sequencer` on DI-OWAS
 * (Slot 0 MMIO base: 0xF100_0000). Zero RTOS or libc dependencies.
 *
 * Hardware Register Map (relative to slot_base):
 *   0x00  REG_CTRL (RW)       Write:
 *                               [0]     START (W1P, clears sticky DONE)
 *                               [1]     START_DRAIN (W1P)
 *                               [2]     AUTO_DRAIN
 *                               [3]     ACC_CONT (keep PSUM across multi-K chunks)
 *                               [4]     SKIP_ACT_LOAD (reuse pinned Activation SRAM)
 *                               [5]     LUT_EN (apply 256-entry activation LUT)
 *                               [6]     CAUSAL_MASK_EN (force col > row to -128)
 *                               [7]     ZERO_BIAS (zero-AXI-beat internal bias clear)
 *                               [10:8]  N_BLKS_M1 (active 8-col blocks minus 1, 0..7)
 *                               [11]    AUTO_TN_EN (autonomous N-tile sweep when K fits 1 chunk)
 *                               [18:12] K_PASSES_M1 (ceil(K_valid / 8) - 1, 0..127)
 *                               [19]    FORCE_FULL_N_BLKS (treat partial N-tile as 8 blocks)
 *                               [22:20] CFG_K_VALID[10:8]
 *                               [23]    COMPACT_M1_EN (stride=1 word when M==1)
 *                             Read (any offset):
 *                               [31]    DONE (sticky, cleared on START/START_DRAIN)
 *                               [30]    BUSY (sequencer active)
 *   0x04  REG_DIM_MN          [15:0]  CFG_M | [31:16] CFG_N
 *   0x08  REG_DIM_KTILE       [7:0]   CFG_K_VALID[7:0] | [15:8] K_CHUNK_IDX |
 *                             [23:16] TILE_M           | [31:24] TILE_N
 *   0x0C  REG_ACT_BASE        [31:2]  4B-aligned; owns shared upper bits [31:25] (32 MB window)
 *   0x10  REG_WEIGHT_BASE     [24:2]  4B-aligned, must share ACT_BASE[31:25]
 *   0x14  REG_OUT_BASE        [24:2]  4B-aligned, must share ACT_BASE[31:25]
 *   0x18  REG_BIAS_BASE       [24:2]  4B-aligned, must share ACT_BASE[31:25] (unused if ZERO_BIAS=1)
 *   0x1C  REG_QUANT_BASE      [24:2]  4B-aligned, must share ACT_BASE[31:25]
 *   0x20  REG_LUT_BASE        [24:2]  4B-aligned, must share ACT_BASE[31:25] (unused if LUT_EN=0)
 * =============================================================================================== */

#define NPU_XFMR_REG_CTRL           0x00U
#define NPU_XFMR_REG_DIM_MN         0x04U
#define NPU_XFMR_REG_DIM_KTILE      0x08U
#define NPU_XFMR_REG_ACT_BASE       0x0CU
#define NPU_XFMR_REG_WEIGHT_BASE    0x10U
#define NPU_XFMR_REG_OUT_BASE       0x14U
#define NPU_XFMR_REG_BIAS_BASE      0x18U
#define NPU_XFMR_REG_QUANT_BASE     0x1CU
#define NPU_XFMR_REG_LUT_BASE       0x20U

/* Status readback bits (any read from slot_base) */
#define NPU_XFMR_STATUS_DONE        (1UL << 31)
#define NPU_XFMR_STATUS_BUSY        (1UL << 30)

/* Return status codes */
#define NPU_XFMR_OK                 0
#define NPU_XFMR_ERR_PARAM         (-1)
#define NPU_XFMR_ERR_ALIGN         (-2)
#define NPU_XFMR_ERR_WINDOW        (-3)
#define NPU_XFMR_ERR_TIMEOUT       (-4)
#define NPU_XFMR_ERR_FAULT         (-5)

typedef struct {
    uint32_t act_base;      /* 4B-aligned packed A[M, K] (`[ceil(K/4)][M_stride][4]`) */
    uint32_t weight_base;   /* 4B-aligned tiled B[K, N] (same 32 MB window as act_base) */
    uint32_t out_base;      /* 4B-aligned packed C[M, N] (same 32 MB window as act_base) */
    uint32_t bias_base;     /* 4B-aligned int32 bias[N], or 0 to enable zero-AXI-beat ZERO_BIAS */
    uint32_t quant_base;    /* 4B-aligned reversed quantizer words (same 32 MB window) */
    uint32_t lut_base;      /* 4B-aligned 256B LUT (required if lut_en, same 32 MB window) */
    uint16_t m_dim;         /* Rows of A / C (>= 1) */
    uint16_t k_dim;         /* Inner reduction dimension (>= 1) */
    uint16_t n_dim;         /* Columns of B / C (>= 1) */
    bool     lut_en;        /* Apply 256-entry Bank-B activation LUT on drain */
    bool     causal_mask;   /* Force upper triangle (col > row) to -128 */
    bool     skip_act_load; /* Reuse already-pinned Activation SRAM for single-M-tile call */
    bool     compact_m1;    /* Use stride=1 word when m_dim == 1 */
} npu_xfmr_gemm_t;

typedef int (*npu_xfmr_wait_fn_t)(void *user_ctx);

static inline void npu_xfmr_mmio_write32(uintptr_t addr, uint32_t val) {
    *(volatile uint32_t *)addr = val;
}

static inline uint32_t npu_xfmr_mmio_read32(uintptr_t addr) {
    return *(volatile const uint32_t *)addr;
}

static inline uint32_t npu_xfmr_max_k_chunk(uint32_t m_dim) {
    if      (m_dim <= 4U)  return 1024U;
    else if (m_dim <= 8U)  return 512U;
    else if (m_dim <= 16U) return 256U;
    else                   return 128U;
}

static inline uint32_t npu_xfmr_m_stride(uint32_t m_dim, bool compact_m1) {
    return (compact_m1 && (m_dim == 1U)) ? 1U : ((m_dim + 31U) & ~31U);
}

static inline uint32_t npu_xfmr_pack_ctrl(bool start, bool start_drain, bool auto_drain,
                                          bool acc_cont, bool skip_act_load, bool lut_en,
                                          bool causal_mask, bool zero_bias,
                                          uint8_t n_blks_m1, bool auto_tn_en,
                                          uint8_t k_passes_m1, bool force_full_n_blks,
                                          uint8_t k_valid_hi, bool compact_m1_en) {
    return (compact_m1_en     ? (1UL << 23) : 0UL) |
           (((uint32_t)(k_valid_hi  & 0x07U)) << 20) |
           (force_full_n_blks ? (1UL << 19) : 0UL) |
           (((uint32_t)(k_passes_m1 & 0x7FU)) << 12) |
           (auto_tn_en        ? (1UL << 11) : 0UL) |
           (((uint32_t)(n_blks_m1   & 0x07U)) <<  8) |
           (zero_bias         ? (1UL << 7)  : 0UL) |
           (causal_mask       ? (1UL << 6)  : 0UL) |
           (lut_en            ? (1UL << 5)  : 0UL) |
           (skip_act_load     ? (1UL << 4)  : 0UL) |
           (acc_cont          ? (1UL << 3)  : 0UL) |
           (auto_drain        ? (1UL << 2)  : 0UL) |
           (start_drain       ? (1UL << 1)  : 0UL) |
           (start             ? (1UL << 0)  : 0UL);
}

/**
 * @brief Validates 4-byte alignment and 32 MB shared address window (`ACT_BASE[31:25]`).
 */
static inline int npu_xfmr_validate_gemm(const npu_xfmr_gemm_t *G) {
    if (!G || G->m_dim == 0U || G->k_dim == 0U || G->n_dim == 0U) {
        return NPU_XFMR_ERR_PARAM;
    }
    if ((G->act_base    & 0x3U) != 0U ||
        (G->weight_base & 0x3U) != 0U ||
        (G->out_base    & 0x3U) != 0U ||
        (G->quant_base  & 0x3U) != 0U) {
        return NPU_XFMR_ERR_ALIGN;
    }
    if (G->bias_base != 0U && ((G->bias_base & 0x3U) != 0U)) {
        return NPU_XFMR_ERR_ALIGN;
    }
    if (G->lut_en && ((G->lut_base & 0x3U) != 0U)) {
        return NPU_XFMR_ERR_ALIGN;
    }

    uint32_t win32 = G->act_base & 0xFE000000U;
    if ((G->weight_base & 0xFE000000U) != win32 ||
        (G->out_base    & 0xFE000000U) != win32 ||
        (G->quant_base  & 0xFE000000U) != win32) {
        return NPU_XFMR_ERR_WINDOW;
    }
    if (G->bias_base != 0U && ((G->bias_base & 0xFE000000U) != win32)) {
        return NPU_XFMR_ERR_WINDOW;
    }
    if (G->lut_en && ((G->lut_base & 0xFE000000U) != win32)) {
        return NPU_XFMR_ERR_WINDOW;
    }
    return NPU_XFMR_OK;
}

/**
 * @brief Polls a GPIO input register for `usr_irq_o[0]` completion (zero crossbar traffic).
 */
static inline int npu_xfmr_wait_done_gpio(volatile const uint32_t *gpio_in_reg,
                                          uint32_t done_mask,
                                          uint32_t fault_mask,
                                          uint32_t max_polls) {
    for (uint32_t s = 0; s < 16U; s++) {
        if ((*gpio_in_reg & done_mask) == 0U) {
            break;
        }
    }
    for (uint32_t i = 0; i < max_polls; i++) {
        uint32_t g = *gpio_in_reg;
        if ((g & fault_mask) != 0U) {
            return NPU_XFMR_ERR_FAULT;
        }
        if ((g & done_mask) != 0U) {
            return NPU_XFMR_OK;
        }
    }
    return NPU_XFMR_ERR_TIMEOUT;
}

/**
 * @brief Polls `transformer.bin` AXI-Lite status readback (`DONE=bit31`, `BUSY=bit30`).
 *
 * Useful when GPIO interrupts are not wired; prefer `npu_xfmr_wait_done_gpio()` on
 * DI-OWAS to avoid sharing the AXI crossbar while NPU DMA bursts are active.
 */
static inline int npu_xfmr_poll_done_axil(uintptr_t slot_base, uint32_t max_polls) {
    for (uint32_t i = 0; i < max_polls; i++) {
        uint32_t st = npu_xfmr_mmio_read32(slot_base + NPU_XFMR_REG_CTRL);
        if ((st & NPU_XFMR_STATUS_DONE) != 0U && (st & NPU_XFMR_STATUS_BUSY) == 0U) {
            return NPU_XFMR_OK;
        }
    }
    return NPU_XFMR_ERR_TIMEOUT;
}

/**
 * @brief Executes an arbitrary-size INT8 GEMM (`C[M,N] = A[M,K] * B[K,N] + bias`),
 *        automatically selecting single-chunk `auto_tn_en` or multi-K-chunk `acc_cont`.
 *
 * If `wait_fn` is NULL, falls back to AXI-Lite status polling (`npu_xfmr_poll_done_axil`).
 */
static inline int npu_xfmr_run_gemm(uintptr_t slot_base,
                                    const npu_xfmr_gemm_t *G,
                                    npu_xfmr_wait_fn_t wait_fn,
                                    void *wait_ctx) {
    int rc = npu_xfmr_validate_gemm(G);
    if (rc != NPU_XFMR_OK) {
        return rc;
    }
    if (slot_base == 0U) {
        return NPU_XFMR_ERR_PARAM;
    }

    uint32_t m_dim       = G->m_dim;
    uint32_t k_dim       = G->k_dim;
    uint32_t n_dim       = G->n_dim;
    uint32_t max_kc      = npu_xfmr_max_k_chunk(m_dim);
    uint32_t num_tm      = (m_dim + 31U) >> 5;
    uint32_t num_kc      = (k_dim + max_kc - 1U) / max_kc;
    uint32_t num_tn      = (n_dim + 63U) >> 6;
    bool     zero_bias   = (G->bias_base == 0U);
    bool     use_auto_tn = (num_kc == 1U) && (num_tn > 1U);
    bool     compact_m1  = G->compact_m1 && (m_dim == 1U);

    npu_xfmr_mmio_write32(slot_base + NPU_XFMR_REG_ACT_BASE,   G->act_base);
    npu_xfmr_mmio_write32(slot_base + NPU_XFMR_REG_OUT_BASE,   G->out_base);
    npu_xfmr_mmio_write32(slot_base + NPU_XFMR_REG_BIAS_BASE,  G->bias_base);
    npu_xfmr_mmio_write32(slot_base + NPU_XFMR_REG_QUANT_BASE, G->quant_base);
    if (G->lut_en) {
        npu_xfmr_mmio_write32(slot_base + NPU_XFMR_REG_LUT_BASE, G->lut_base);
    }
    npu_xfmr_mmio_write32(slot_base + NPU_XFMR_REG_DIM_MN,
                          ((n_dim & 0xFFFFU) << 16) | (m_dim & 0xFFFFU));

    if (use_auto_tn) {
        uint8_t k_passes_m1 = (uint8_t)(((k_dim + 7U) >> 3) - 1U);
        uint8_t k_valid_hi  = (uint8_t)((k_dim >> 8) & 0x07U);

        for (uint32_t tm = 0; tm < num_tm; tm++) {
            bool     skip_act  = G->skip_act_load && (tm == 0U);
            uint32_t ktile_reg = ((tm & 0xFFU) << 16) | (k_dim & 0xFFU);
            uint32_t ctrl_reg  = npu_xfmr_pack_ctrl(true, false, true,
                                                    false, skip_act,
                                                    G->lut_en, G->causal_mask,
                                                    zero_bias, 7U, true,
                                                    k_passes_m1, false,
                                                    k_valid_hi, compact_m1);

            npu_xfmr_mmio_write32(slot_base + NPU_XFMR_REG_WEIGHT_BASE, G->weight_base);
            npu_xfmr_mmio_write32(slot_base + NPU_XFMR_REG_DIM_KTILE,   ktile_reg);
            npu_xfmr_mmio_write32(slot_base + NPU_XFMR_REG_CTRL,        ctrl_reg);

            rc = wait_fn ? wait_fn(wait_ctx) : npu_xfmr_poll_done_axil(slot_base, 10000000U);
            if (rc != NPU_XFMR_OK) {
                return rc;
            }
        }
    } else {
        uint32_t total_k_passes = 0U;
        for (uint32_t kc = 0; kc < num_kc; kc++) {
            uint32_t rem_k   = k_dim - kc * max_kc;
            uint32_t k_valid = (rem_k >= max_kc) ? max_kc : rem_k;
            total_k_passes  += (k_valid + 7U) >> 3;
        }

        for (uint32_t tm = 0; tm < num_tm; tm++) {
            uint32_t w_tn_base = G->weight_base;
            for (uint32_t tn = 0; tn < num_tn; tn++) {
                uint32_t rem_n       = n_dim - (tn << 6);
                uint32_t n_cols_tile = (rem_n >= 64U) ? 64U : rem_n;
                uint32_t n_blks      = (n_cols_tile + 7U) >> 3;
                uint8_t  n_blks_m1   = (uint8_t)(n_blks - 1U);
                uint32_t w_kc_addr   = w_tn_base;

                for (uint32_t kc = 0; kc < num_kc; kc++) {
                    uint32_t rem_k       = k_dim - kc * max_kc;
                    uint32_t k_valid     = (rem_k >= max_kc) ? max_kc : rem_k;
                    uint32_t k_passes    = (k_valid + 7U) >> 3;
                    uint32_t kc_128_idx  = (kc * max_kc) >> 7;
                    bool     is_last_kc  = (kc == (num_kc - 1U));
                    bool     skip_act    = (G->skip_act_load && (tm == 0U) && (kc == 0U)) ||
                                           ((num_kc == 1U) && (tn > 0U));

                    uint32_t ktile_reg = ((tn         & 0xFFU) << 24) |
                                         ((tm         & 0xFFU) << 16) |
                                         ((kc_128_idx & 0xFFU) <<  8) |
                                         (k_valid     & 0xFFU);
                    uint32_t ctrl_reg  = npu_xfmr_pack_ctrl(true, false, is_last_kc,
                                                            (kc > 0U), skip_act,
                                                            G->lut_en && is_last_kc,
                                                            G->causal_mask && is_last_kc,
                                                            zero_bias, n_blks_m1, false,
                                                            (uint8_t)(k_passes - 1U), false,
                                                            (uint8_t)((k_valid >> 8) & 0x07U),
                                                            compact_m1);

                    npu_xfmr_mmio_write32(slot_base + NPU_XFMR_REG_WEIGHT_BASE, w_kc_addr);
                    npu_xfmr_mmio_write32(slot_base + NPU_XFMR_REG_DIM_KTILE,   ktile_reg);
                    npu_xfmr_mmio_write32(slot_base + NPU_XFMR_REG_CTRL,        ctrl_reg);

                    rc = wait_fn ? wait_fn(wait_ctx) : npu_xfmr_poll_done_axil(slot_base, 10000000U);
                    if (rc != NPU_XFMR_OK) {
                        return rc;
                    }
                    w_kc_addr += k_passes * n_blks * 64U;
                }
                w_tn_base += total_k_passes * n_blks * 64U;
            }
        }
    }

    return NPU_XFMR_OK;
}

#ifdef __cplusplus
}
#endif

#endif /* NPU_XFMR_DRIVER_H */
