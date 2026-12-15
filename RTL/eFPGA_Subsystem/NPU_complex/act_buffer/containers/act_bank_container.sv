`timescale 1ns / 1ps

module act_bank_container #(
    parameter int ACTIVATION_WIDTH = 8,
    parameter bit ACT_DUAL_PORT    = 1'b1,
    parameter int ACT_WORDS        = ACT_DUAL_PORT ? 512 : 1024,
    parameter int WEIGHT_WIDTH     = 8,
    parameter int XBAR_SEL_WIDTH   = 4,
    // Delay cells per SRAM input bit (ASIC act_hold_delay only)
    parameter int HOLD_DLY_STAGES  = 12,

    localparam int ACT_ADDR_WIDTH  = $clog2(ACT_WORDS)
)(
    // West Interface (facing Slice 2 / eFPGA Fabric)
    input  wire                                           clk_i,
    input  wire                                           act_we,
    input  wire                                           act_re,
    input  wire        [ACT_ADDR_WIDTH-1:0]               act_addr,
    input  wire        [ACT_ADDR_WIDTH-1:0]               act_waddr,
    input  wire signed [ACTIVATION_WIDTH-1:0]             act_wdata,
    output wire signed [ACTIVATION_WIDTH-1:0]             act_rdata_west,

    input  wire signed [WEIGHT_WIDTH-1:0]                 weight_in_west,
    input  wire                                           weight_shift_en_west,
    input  wire        [XBAR_SEL_WIDTH-1:0]               xbar_sel_west,

    // East Interface (facing Slice 4 / Compute Core)
    output wire                                           clk_o,
    output wire signed [ACTIVATION_WIDTH-1:0]             act_rdata_east,
    output wire signed [WEIGHT_WIDTH-1:0]                 weight_in_east,
    output wire                                           weight_shift_en_east,
    output wire        [XBAR_SEL_WIDTH-1:0]               xbar_sel_east
);

    wire signed [ACTIVATION_WIDTH-1:0] sram_rdata;

    // -------------------------------------------------------------------------
    // Hold delay at the SRAM inputs.
    // In the ASIC flow of this container, act_hold_delay (MACROS/Cells) inserts
    // delay-cell chains for hold closure at the eFPGA interface; in all other
    // flows it is a wire feedthrough.
    // -------------------------------------------------------------------------
    wire                               sram_we;
    wire                               sram_re;
    wire        [ACT_ADDR_WIDTH-1:0]   sram_addr;
    wire        [ACT_ADDR_WIDTH-1:0]   sram_waddr;
    wire signed [ACTIVATION_WIDTH-1:0] sram_wdata;

    act_hold_delay #(
        .WIDTH (ACT_ADDR_WIDTH),
        .STAGES(HOLD_DLY_STAGES)
    ) u_hold_dly_addr (
        .d_i(act_addr),
        .d_o(sram_addr)
    );

    act_hold_delay #(
        .WIDTH (ACT_ADDR_WIDTH),
        .STAGES(HOLD_DLY_STAGES)
    ) u_hold_dly_waddr (
        .d_i(act_waddr),
        .d_o(sram_waddr)
    );

    act_hold_delay #(
        .WIDTH (ACTIVATION_WIDTH),
        .STAGES(HOLD_DLY_STAGES)
    ) u_hold_dly_wdata (
        .d_i(act_wdata),
        .d_o(sram_wdata)
    );

    act_hold_delay #(
        .WIDTH (1),
        .STAGES(HOLD_DLY_STAGES)
    ) u_hold_dly_we (
        .d_i(act_we),
        .d_o(sram_we)
    );

    act_hold_delay #(
        .WIDTH (1),
        .STAGES(HOLD_DLY_STAGES)
    ) u_hold_dly_re (
        .d_i(act_re),
        .d_o(sram_re)
    );

    sram_bank #(
        .DATA_WIDTH(ACTIVATION_WIDTH),
        .DEPTH     (ACT_WORDS),
        .DUAL_PORT (ACT_DUAL_PORT)
    ) act_sram_inst (
        .clk_i(clk_i),
        .we   (sram_we),
        .re   (sram_re),
        .addr (sram_addr),
        .waddr(sram_waddr),
        .wdata(sram_wdata),
        .rdata(sram_rdata)
    );

    // Local SRAM read data drives both West (Fabric readback) and East (Compute Core)
    assign act_rdata_west = sram_rdata;
    assign act_rdata_east = sram_rdata;

    // Clock feedthrough to East side
    assign clk_o = clk_i;

    // West-to-East feedthrough channels
    assign weight_in_east       = weight_in_west;
    assign weight_shift_en_east = weight_shift_en_west;
    assign xbar_sel_east        = xbar_sel_west;

endmodule
