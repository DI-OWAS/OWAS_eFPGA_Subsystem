# Per psum container pin: clk_i arrival and data pin arrival/slack (rise + fall) in the top-level STA,
# written to psum_io_budget_<corner>.csv for scripts/psum_io_delay.py. Source after loading and linking
# the top (netlist, libs, SDC, SPEF of one corner, corner_name set), e.g. from a copy of the signoff STA setup.
puts "WS_MAX [sta::worst_slack -max] WS_MIN [sta::worst_slack -min]"
set f [open "psum_io_budget_$corner_name.csv" w]
puts $f "container,pin,dir,clk_max,clk_min,arr_max_r,arr_max_f,arr_min_r,arr_min_f,slk_max_r,slk_max_f,slk_min_r,slk_min_f"
for {set c 0} {$c < 8} {incr c} {
  set inst "npu_inst.psum_requant_stage.gen_containers\[$c\].container_inst"
  set ck [get_pins "$inst/clk_i"]
  set cmax [get_property $ck arrival_max_rise]
  set cmin [get_property $ck arrival_min_rise]
  foreach p [get_pins "$inst/*"] {
    set n [get_property $p lib_pin_name]
    if { $n eq "clk_i" } { continue }
    set d [get_property $p direction]
    set v {}
    foreach prop {arrival_max_rise arrival_max_fall arrival_min_rise arrival_min_fall slack_max_rise slack_max_fall slack_min_rise slack_min_fall} {
      lappend v [get_property $p $prop]
    }
    puts $f "$c,$n,$d,$cmax,$cmin,[join $v ,]"
  }
}
close $f
puts "budget written"
