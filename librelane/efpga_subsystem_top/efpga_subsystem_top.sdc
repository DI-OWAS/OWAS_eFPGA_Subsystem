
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
# PMOD pins: false paths, no IO delay (no current design uses PMOD, the chip leaves its PMOD pads unconstrained)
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

set_driving_cell \
    -lib_cell [lindex [split $::env(SYNTH_CLK_DRIVING_CELL) "/"] 0] \
    -pin [lindex [split $::env(SYNTH_CLK_DRIVING_CELL) "/"] 1] \
    $clk_input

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
