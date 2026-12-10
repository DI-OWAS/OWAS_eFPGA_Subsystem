#ifndef NPU_FLEX_DRIVER_H
#define NPU_FLEX_DRIVER_H

#include <stdint.h>
#include <stdbool.h>

#ifdef __cplusplus
extern "C" {
#endif

/* ===============================================================================================
 * OWAS eFPGA Soft-Logic Driver: Flex CNN Accelerator (SOFT_LOGIC/flex/flex.bin)
 *
 * Header-only bare-metal C99 driver targeting `npu_flex_sequencer` on DI-OWAS
 * (Slot 0 MMIO base: 0xF100_0000). Zero RTOS or libc dependencies.
 *
 * Hardware Register Map (Write-Only AXI4-Lite CSRs, relative to slot_base):
 *   0x00  REG_CONFIG      [0]     AUTO_DRAIN (set 1 for standard single-call execution)
 *                         [1]     START (write-1 pulse, clears sticky done IRQ)
 *                         [2]     START_DRAIN (write-1 pulse for manual drain)
 *                         [4]     MODE_1X1 (0 = 3x3 Conv, 1 = 1x1 Conv)
 *                         [5]     LUT_EN (apply 256-entry Bank-B activation LUT)
 *                         [6]     POOL_EN (2x2 stride-2 MaxPool)
 *                         [7]     POOL_S1_EN (2x2 stride-1 MaxPool, mutually exclusive with [6])
 *                         [18:8]  TOTAL_PASSES (3x3: ceil(9*Cin/8); 1x1: ceil(Cin/4))
 *                         [26:24] CFG_CIN[10:8]
 *                         [27]    TILE_X[4]
 *                         [28]    TILE_Y[4]
 *                         [29]    IMG_W[8]
 *                         [30]    IMG_H[8]
 *   0x04  REG_ACT_BASE    [31:6]  64B-aligned; owns shared upper bits:
 *                                   [31:25] shared with WEIGHT (32 MB window)
 *                                   [31:22] shared with OUT, BIAS, QUANT, LUT (4 MB window)
 *   0x08  REG_WEIGHT_BASE [24:5]  32B-aligned, must share ACT_BASE[31:25]
 *   0x0C  REG_OUT_BASE    [21:6]  64B-aligned, must share ACT_BASE[31:22]
 *   0x10  REG_BIAS_BASE   [21:5]  32B-aligned, must share ACT_BASE[31:22]
 *   0x14  REG_QUANT_BASE  [21:5]  32B-aligned, must share ACT_BASE[31:22]
 *   0x18  REG_LUT_BASE    [21:8]  256B-aligned, must share ACT_BASE[31:22]
 *   0x1C  REG_GEOM        [3:0]   TILE_X[3:0]
 *                         [7:4]   TILE_Y[3:0]
 *                         [15:8]  IMG_W[7:0]
 *                         [23:16] IMG_H[7:0]
 *                         [31:24] CFG_CIN[7:0]
 *
 * Completion Signaling:
 *   `flex.bin` CSRs are write-only; tile completion asserts `efpga_usr_irq_o[0]`
 *   (wired to NEORV32 `GPIO_PORT_IN[1]` on DI-OWAS). Always enable `USR_IRQ_EN`
 *   in `efpga_manager` `SLOT0_CTRL` (bit 2) before launching tiles.
 * =============================================================================================== */

#define NPU_FLEX_REG_CONFIG         0x00U
#define NPU_FLEX_REG_ACT_BASE       0x04U
#define NPU_FLEX_REG_WEIGHT_BASE    0x08U
#define NPU_FLEX_REG_OUT_BASE       0x0CU
#define NPU_FLEX_REG_BIAS_BASE      0x10U
#define NPU_FLEX_REG_QUANT_BASE     0x14U
#define NPU_FLEX_REG_LUT_BASE       0x18U
#define NPU_FLEX_REG_GEOM           0x1CU

/* REG_CONFIG mode flag bits (bits [7:0]) */
#define NPU_FLEX_CFG_AUTO_DRAIN     (1U << 0)
#define NPU_FLEX_CFG_START          (1U << 1)
#define NPU_FLEX_CFG_START_DRAIN    (1U << 2)
#define NPU_FLEX_CFG_MODE_1X1       (1U << 4)
#define NPU_FLEX_CFG_LUT_EN         (1U << 5)
#define NPU_FLEX_CFG_POOL_S2        (1U << 6)
#define NPU_FLEX_CFG_POOL_S1        (1U << 7)

/* Return status codes */
#define NPU_FLEX_OK                 0
#define NPU_FLEX_ERR_PARAM         (-1)
#define NPU_FLEX_ERR_ALIGN         (-2)
#define NPU_FLEX_ERR_WINDOW        (-3)
#define NPU_FLEX_ERR_TIMEOUT       (-4)
#define NPU_FLEX_ERR_FAULT         (-5)

typedef struct {
    uint32_t act_base;      /* 64B-aligned input activation tensor `[Cin][ceil(H/4)][W_stride][4]` */
    uint32_t out_base;      /* 64B-aligned output tensor `[Cout][ceil(H_out/4)][W_out_stride][4]` */
    uint32_t weight_base;   /* 32B-aligned packed weights (same 32 MB window as act_base) */
    uint32_t bias_base;     /* 32B-aligned int32 biases (same 4 MB window as act_base) */
    uint32_t quant_base;    /* 32B-aligned reversed quantizer words (same 4 MB window as act_base) */
    uint32_t lut_base;      /* 256B-aligned 256B LUT (required if LUT_EN, same 4 MB window) */
    uint16_t img_h;         /* Input feature-map height (1..511) */
    uint16_t img_w;         /* Input feature-map width  (1..511) */
    uint16_t cin;           /* Input channel count      (1..2047) */
    uint16_t cout_groups;   /* Output channel groups of 8 (`ceil(Cout / 8)`) */
    uint8_t  mode_flags;    /* Bitwise OR of NPU_FLEX_CFG_{MODE_1X1,LUT_EN,POOL_S2,POOL_S1} */
} npu_flex_layer_t;

typedef int (*npu_flex_wait_fn_t)(void *user_ctx);

static inline void npu_flex_mmio_write32(uintptr_t addr, uint32_t val) {
    *(volatile uint32_t *)addr = val;
}

static inline uint32_t npu_flex_get_w_stride(uint32_t w_dim) {
    if      (w_dim <= 16U)  return 16U;
    else if (w_dim <= 32U)  return 32U;
    else if (w_dim <= 64U)  return 64U;
    else if (w_dim <= 128U) return 128U;
    else if (w_dim <= 256U) return 256U;
    else                    return 512U;
}

static inline uint32_t npu_flex_calc_passes(uint32_t cin, bool mode_1x1) {
    return mode_1x1 ? ((cin + 3U) >> 2) : ((9U * cin + 7U) >> 3);
}

/**
 * @brief Validates buffer alignment and shared upper-bit address windows required by `flex.bin`.
 */
static inline int npu_flex_validate_layer(const npu_flex_layer_t *L) {
    if (!L || L->img_h == 0U || L->img_w == 0U || L->cin == 0U || L->cout_groups == 0U) {
        return NPU_FLEX_ERR_PARAM;
    }
    if (L->img_h > 511U || L->img_w > 511U || L->cin > 2047U) {
        return NPU_FLEX_ERR_PARAM;
    }
    if ((L->mode_flags & (NPU_FLEX_CFG_POOL_S2 | NPU_FLEX_CFG_POOL_S1)) ==
        (NPU_FLEX_CFG_POOL_S2 | NPU_FLEX_CFG_POOL_S1)) {
        return NPU_FLEX_ERR_PARAM;
    }

    if ((L->act_base    & 0x3FU) != 0U ||
        (L->out_base    & 0x3FU) != 0U ||
        (L->weight_base & 0x1FU) != 0U ||
        (L->bias_base   & 0x1FU) != 0U ||
        (L->quant_base  & 0x1FU) != 0U) {
        return NPU_FLEX_ERR_ALIGN;
    }
    bool use_lut = (L->mode_flags & NPU_FLEX_CFG_LUT_EN) != 0U;
    if (use_lut && ((L->lut_base & 0xFFU) != 0U)) {
        return NPU_FLEX_ERR_ALIGN;
    }

    uint32_t win32 = L->act_base & 0xFE000000U;
    uint32_t win4  = L->act_base & 0xFFC00000U;
    if ((L->weight_base & 0xFE000000U) != win32) {
        return NPU_FLEX_ERR_WINDOW;
    }
    if ((L->out_base   & 0xFFC00000U) != win4 ||
        (L->bias_base  & 0xFFC00000U) != win4 ||
        (L->quant_base & 0xFFC00000U) != win4) {
        return NPU_FLEX_ERR_WINDOW;
    }
    if (use_lut && ((L->lut_base & 0xFFC00000U) != win4)) {
        return NPU_FLEX_ERR_WINDOW;
    }
    return NPU_FLEX_OK;
}

/**
 * @brief Polls a GPIO input register for `usr_irq_o[0]` completion (zero crossbar traffic).
 *
 * Waits briefly for the previous tile's sticky done clear to propagate through the
 * 2-FF GPIO input synchronizer before waiting for `done_mask` (or aborting on `fault_mask`).
 */
static inline int npu_flex_wait_done_gpio(volatile const uint32_t *gpio_in_reg,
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
            return NPU_FLEX_ERR_FAULT;
        }
        if ((g & done_mask) != 0U) {
            return NPU_FLEX_OK;
        }
    }
    return NPU_FLEX_ERR_TIMEOUT;
}

/**
 * @brief Executes a full Conv2D (+ optional LUT + optional 2x2 MaxPool) layer across all
 *        output channel groups and 16x16 spatial tiles.
 */
static inline int npu_flex_run_layer(uintptr_t slot_base,
                                     const npu_flex_layer_t *L,
                                     npu_flex_wait_fn_t wait_fn,
                                     void *wait_ctx) {
    int rc = npu_flex_validate_layer(L);
    if (rc != NPU_FLEX_OK) {
        return rc;
    }
    if (slot_base == 0U || !wait_fn) {
        return NPU_FLEX_ERR_PARAM;
    }

    bool     is_1x1         = (L->mode_flags & NPU_FLEX_CFG_MODE_1X1) != 0U;
    bool     is_pool_s2     = (L->mode_flags & NPU_FLEX_CFG_POOL_S2)  != 0U;
    uint32_t num_passes     = npu_flex_calc_passes(L->cin, is_1x1);
    uint32_t tiles_y        = ((uint32_t)L->img_h + 15U) >> 4;
    uint32_t tiles_x        = ((uint32_t)L->img_w + 15U) >> 4;
    uint32_t h_out          = is_pool_s2 ? ((uint32_t)L->img_h >> 1) : (uint32_t)L->img_h;
    uint32_t w_out          = is_pool_s2 ? ((uint32_t)L->img_w >> 1) : (uint32_t)L->img_w;
    uint32_t num_strips_out = (h_out + 3U) >> 2;
    uint32_t w_stride_out   = npu_flex_get_w_stride(w_out);
    uint32_t grp_out_bytes  = 8U * num_strips_out * w_stride_out * 4U;
    uint32_t w_grp_bytes    = num_passes * (is_1x1 ? 32U : 64U);

    uint32_t cin_11b        = ((uint32_t)L->cin)   & 0x7FFU;
    uint32_t passes_11b     = num_passes           & 0x7FFU;
    uint32_t h_9b           = ((uint32_t)L->img_h) & 0x1FFU;
    uint32_t w_9b           = ((uint32_t)L->img_w) & 0x1FFU;

    uint32_t geom_static = ((cin_11b & 0xFFU) << 24) |
                           ((h_9b    & 0xFFU) << 16) |
                           ((w_9b    & 0xFFU) <<  8);
    uint32_t cfg_static  = (((h_9b    >> 8) & 0x1U) << 30) |
                           (((w_9b    >> 8) & 0x1U) << 29) |
                           (((cin_11b >> 8) & 0x7U) << 24) |
                           ((passes_11b     & 0x7FFU) << 8) |
                           ((uint32_t)(L->mode_flags & 0xF0U)) |
                           NPU_FLEX_CFG_START | NPU_FLEX_CFG_AUTO_DRAIN;

    npu_flex_mmio_write32(slot_base + NPU_FLEX_REG_ACT_BASE, L->act_base);
    if ((L->mode_flags & NPU_FLEX_CFG_LUT_EN) != 0U) {
        npu_flex_mmio_write32(slot_base + NPU_FLEX_REG_LUT_BASE, L->lut_base);
    }

    uint32_t w_addr   = L->weight_base;
    uint32_t b_addr   = L->bias_base;
    uint32_t q_addr   = L->quant_base;
    uint32_t out_addr = L->out_base;

    for (uint32_t g = 0; g < (uint32_t)L->cout_groups; g++) {
        npu_flex_mmio_write32(slot_base + NPU_FLEX_REG_WEIGHT_BASE, w_addr);
        npu_flex_mmio_write32(slot_base + NPU_FLEX_REG_BIAS_BASE,   b_addr);
        npu_flex_mmio_write32(slot_base + NPU_FLEX_REG_QUANT_BASE,  q_addr);
        npu_flex_mmio_write32(slot_base + NPU_FLEX_REG_OUT_BASE,    out_addr);

        for (uint32_t ty = 0; ty < tiles_y; ty++) {
            uint32_t geom_row = geom_static | ((ty & 0x0FU) << 4);
            uint32_t cfg_row  = cfg_static  | (((ty >> 4) & 0x1U) << 28);

            for (uint32_t tx = 0; tx < tiles_x; tx++) {
                uint32_t geom_val = geom_row | (tx & 0x0FU);
                uint32_t cfg_val  = cfg_row  | (((tx >> 4) & 0x1U) << 27);

                npu_flex_mmio_write32(slot_base + NPU_FLEX_REG_GEOM,   geom_val);
                npu_flex_mmio_write32(slot_base + NPU_FLEX_REG_CONFIG, cfg_val);

                rc = wait_fn(wait_ctx);
                if (rc != NPU_FLEX_OK) {
                    return rc;
                }
            }
        }

        w_addr   += w_grp_bytes;
        b_addr   += 32U;
        q_addr   += 32U;
        out_addr += grp_out_bytes;
    }

    return NPU_FLEX_OK;
}

#ifdef __cplusplus
}
#endif

#endif /* NPU_FLEX_DRIVER_H */
