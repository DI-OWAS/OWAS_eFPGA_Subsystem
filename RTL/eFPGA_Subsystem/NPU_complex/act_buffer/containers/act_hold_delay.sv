`timescale 1ns / 1ps

/* ===============================================================================================
 * Hold delay at the activation SRAM inputs: plain feedthrough in all flows.
 * The ASIC act_bank_container closes hold at the SRAM inputs through its SDC
 * (librelane/act_bank_container/act_input_min_delay.sdc), not with delay cells.
 * =============================================================================================== */

module act_hold_delay #(
    parameter int WIDTH  = 1,
    parameter int STAGES = 12
)(
    input  wire [WIDTH-1:0] d_i,
    output wire [WIDTH-1:0] d_o
);

    assign d_o = d_i;

endmodule
