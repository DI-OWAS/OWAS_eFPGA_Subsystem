
set clock_port $::env(CLOCK_PORT)
create_clock [get_ports $clock_port] -name $clock_port -period $::env(CLOCK_PERIOD)
set clocks [get_clocks $clock_port]

# Single clock: clk_i propagates through the eFPGA (UserCLK -> FAB_USER_CLK) and the
# act bank 3 (clk_i -> clk_o) combinational clock arcs into the NPU. CTS roots on these
# macro outputs come from CTS_CLOCK_ROOT_PINS (config.yaml).
set all_clks [get_clocks $clock_port]

set input_delay_value [expr $::env(CLOCK_PERIOD) * $::env(IO_DELAY_CONSTRAINT) / 100]
set output_delay_value [expr $::env(CLOCK_PERIOD) * $::env(IO_DELAY_CONSTRAINT) / 100]
puts "\[INFO] Setting output delay to: $output_delay_value"
puts "\[INFO] Setting input delay to: $input_delay_value"

set_max_fanout $::env(MAX_FANOUT_CONSTRAINT) [current_design]
if { [info exists ::env(MAX_TRANSITION_CONSTRAINT)] } {
    set_max_transition $::env(MAX_TRANSITION_CONSTRAINT) [current_design]
}
if { [info exists ::env(MAX_CAPACITANCE_CONSTRAINT)] } {
    set_max_capacitance $::env(MAX_CAPACITANCE_CONSTRAINT) [current_design]
}

set clk_input [get_ports $clock_port]
# UART config input, asynchronous to clk_i, synchronized by two flops in the eFPGA config UART: no input
# delay, paths from it are false
set async_inputs [get_ports {efpga_cfg_rx_i}]
# PMOD pins are asynchronous: false paths, no IO delay, no timing promise; the chip bounds its PMOD pads itself
set pmod_inputs [get_ports pmod_io_i*]
set pmod_outputs [get_ports {pmod_io_o* pmod_io_oe_o*}]

set sync_inputs [list]
foreach port [all_inputs] {
    if { $port != $clk_input && [lsearch $async_inputs $port] < 0 && [lsearch $pmod_inputs $port] < 0 } {
        lappend sync_inputs $port
    }
}
set sync_outputs [list]
foreach port [all_outputs] {
    if { [lsearch $pmod_outputs $port] < 0 } {
        lappend sync_outputs $port
    }
}

set_input_delay $input_delay_value -clock $clocks $sync_inputs
set_output_delay $output_delay_value -clock $clocks $sync_outputs

set_false_path -from $async_inputs
set_false_path -from $pmod_inputs
set_false_path -to $pmod_outputs

if { ![info exists ::env(SYNTH_CLK_DRIVING_CELL)] } {
    set ::env(SYNTH_CLK_DRIVING_CELL) $::env(SYNTH_DRIVING_CELL)
}

set_driving_cell \
    -lib_cell [lindex [split $::env(SYNTH_DRIVING_CELL) "/"] 0] \
    -pin [lindex [split $::env(SYNTH_DRIVING_CELL) "/"] 1] \
    [concat $sync_inputs $async_inputs $pmod_inputs]

# clk_i gets the clock transition of the chip SDC and no driving cell (a driving cell would add its delay before the
# pin), so every number is at the clk_i pin.
set_input_transition $::env(CLOCK_TRANSITION_CONSTRAINT) $clk_input

set cap_load [expr $::env(OUTPUT_CAP_LOAD) / 1000.0]
puts "\[INFO] Setting load to: $cap_load"
set_load $cap_load [all_outputs]

puts "\[INFO] Setting clock uncertainty to: $::env(CLOCK_UNCERTAINTY_CONSTRAINT)"
set_clock_uncertainty $::env(CLOCK_UNCERTAINTY_CONSTRAINT) $all_clks

puts "\[INFO] Setting clock transition to: $::env(CLOCK_TRANSITION_CONSTRAINT)"
set_clock_transition $::env(CLOCK_TRANSITION_CONSTRAINT) $all_clks

puts "\[INFO] Setting timing derate to: $::env(TIME_DERATING_CONSTRAINT)%"
set_timing_derate -early [expr 1-[expr $::env(TIME_DERATING_CONSTRAINT) / 100.0]]
set_timing_derate -late [expr 1+[expr $::env(TIME_DERATING_CONSTRAINT) / 100.0]]

# eFPGA timing model: lib arcs and min UserCLK-to-output delays (set_assigned_delay -min) per STA corner
# from the typ, slow and fast characterisation; no derates
set OWAS_INSTANCE fabric_inst.eFPGA_inst
source [file join [file dirname [info script]] eFPGA_interface eFPGA_interface.sdc]

if { [info exists ::env(OPENLANE_SDC_IDEAL_CLOCKS)] && $::env(OPENLANE_SDC_IDEAL_CLOCKS) } {
    unset_propagated_clock [all_clocks]
} else {
    set_propagated_clock [all_clocks]
}

# Border IO delays of the IRQ outputs and slot-reset inputs, derived from the eFPGA timing model with resizer
# headroom (setup 0.6 ns and hold 0.25 ns over the resizer margins, plus the per-corner hold-cell delay and a layout
# allowance). They replace the base -max and -min values of these ports only.
set_output_delay -max 12.495 -clock [get_clocks clk_i] [get_ports {efpga_usr_irq_o[0]}]  ;# nom_slow_1p08V_125C ASIC path, Tile_X1Y17_USR_IRQ model 2.382 share 0.721
set_output_delay -max 12.606 -clock [get_clocks clk_i] [get_ports {efpga_usr_irq_o[1]}]  ;# nom_slow_1p08V_125C ASIC path, Tile_X2Y17_USR_IRQ model 2.465 share 0.611
set_output_delay -max 12.615 -clock [get_clocks clk_i] [get_ports {efpga_usr_irq_o[2]}]  ;# nom_slow_1p08V_125C ASIC path, Tile_X3Y17_USR_IRQ model 2.435 share 0.760
set_output_delay -max 12.629 -clock [get_clocks clk_i] [get_ports {efpga_usr_irq_o[3]}]  ;# nom_slow_1p08V_125C ASIC path, Tile_X4Y17_USR_IRQ model 2.406 share 0.893
set_input_delay -max 18.275 -clock [get_clocks clk_i] [get_ports {rst_efpga_slot_n_i[0]}]  ;# nom_slow_1p08V_125C eFPGA path, Tile_X1Y17_SLOT_SOFT_RST_N model 21.101 share 1.295
set_input_delay -max 18.592 -clock [get_clocks clk_i] [get_ports {rst_efpga_slot_n_i[1]}]  ;# nom_slow_1p08V_125C eFPGA path, Tile_X2Y17_SLOT_SOFT_RST_N model 21.113 share 0.990
set_input_delay -max 18.457 -clock [get_clocks clk_i] [get_ports {rst_efpga_slot_n_i[2]}]  ;# nom_slow_1p08V_125C eFPGA path, Tile_X3Y17_SLOT_SOFT_RST_N model 21.065 share 1.078
set_input_delay -max 18.626 -clock [get_clocks clk_i] [get_ports {rst_efpga_slot_n_i[3]}]  ;# nom_slow_1p08V_125C eFPGA path, Tile_X4Y17_SLOT_SOFT_RST_N model 21.086 share 0.929
set_output_delay -min -0.668 -clock [get_clocks clk_i] [get_ports {efpga_usr_irq_o[0]}]  ;# nom_fast_1p32V_m40C eFPGA path, Tile_X1Y17_USR_IRQ min model 1.089 share 0.276
set_output_delay -min -0.637 -clock [get_clocks clk_i] [get_ports {efpga_usr_irq_o[1]}]  ;# nom_fast_1p32V_m40C eFPGA path, Tile_X2Y17_USR_IRQ min model 1.091 share 0.242
set_output_delay -min -0.724 -clock [get_clocks clk_i] [get_ports {efpga_usr_irq_o[2]}]  ;# nom_fast_1p32V_m40C eFPGA path, Tile_X3Y17_USR_IRQ min model 1.071 share 0.349
set_output_delay -min -0.729 -clock [get_clocks clk_i] [get_ports {efpga_usr_irq_o[3]}]  ;# nom_fast_1p32V_m40C eFPGA path, Tile_X4Y17_USR_IRQ min model 1.094 share 0.331
set_input_delay -min 0.944 -clock [get_clocks clk_i] [get_ports {rst_efpga_slot_n_i[0]}]  ;# nom_slow_1p08V_125C eFPGA path, Tile_X1Y17_SLOT_SOFT_RST_N min model 1.722 share 1.258
set_input_delay -min 1.229 -clock [get_clocks clk_i] [get_ports {rst_efpga_slot_n_i[1]}]  ;# nom_slow_1p08V_125C eFPGA path, Tile_X2Y17_SLOT_SOFT_RST_N min model 1.725 share 0.976
set_input_delay -min 1.141 -clock [get_clocks clk_i] [get_ports {rst_efpga_slot_n_i[2]}]  ;# nom_slow_1p08V_125C eFPGA path, Tile_X3Y17_SLOT_SOFT_RST_N min model 1.726 share 1.065
set_input_delay -min 1.285 -clock [get_clocks clk_i] [get_ports {rst_efpga_slot_n_i[3]}]  ;# nom_slow_1p08V_125C eFPGA path, Tile_X4Y17_SLOT_SOFT_RST_N min model 1.728 share 0.923
