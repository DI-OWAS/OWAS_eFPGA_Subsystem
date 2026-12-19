# Inventory for Lib.HierarchicalModel, run by OpenSTA on the routed top. Env: HM_LIBS (space list), HM_NETLIST, HM_TOP,
# HM_SPEF, HM_CLOCKS (space list), HM_MACRO_CELLS (space list), HM_OUT (dir). Writes:
#   roles.txt      "input|output <port> n=<paths> <check role counts>" per non-clock port, "FAIL <dir> <port>" on error
#   macros.txt     "<cell> <instance>" per macro instance
#   unannotated.txt  per net whose driver has no SPEF: "NET <net>", then "PORT <port> <direction>" and
#                    "PIN <instance> <port> <direction> <cell>" lines, "UNCONNECTED <driver>" for a driver without a net
set GROUP_PATHS 5000  ;# paths per port, only the set of check roles matters, not every path
foreach lib $::env(HM_LIBS) { read_liberty $lib }
read_verilog $::env(HM_NETLIST)
link_design $::env(HM_TOP)
set out $::env(HM_OUT)

set f [open $out/macros.txt w]
foreach cell $::env(HM_MACRO_CELLS) {
    foreach inst [get_cells -quiet -filter "ref_name == $cell" *] { puts $f "$cell [get_full_name $inst]" }
}
close $f

# Pin roles: check roles of the timing paths through each port, zero I/O delays on the clocks
set clocks [get_ports $::env(HM_CLOCKS)]
create_clock -name hm_clk -period 20 $clocks
set data_in [delete_from_list [all_inputs] $clocks]
set_input_delay 0 -clock hm_clk $data_in
set_output_delay 0 -clock hm_clk [all_outputs]
proc roles_of {args} {
    set roles [dict create]
    set pes [find_timing_paths {*}$args -path_delay min_max -group_path_count $::GROUP_PATHS \
                 -endpoint_path_count 1 -unique_paths_to_endpoint]
    foreach pe $pes { dict incr roles [$pe check_role] }
    return [list [llength $pes] $roles]
}
set f [open $out/roles.txt w]
foreach port $data_in {
    set name [get_full_name $port]
    if {[catch {lassign [roles_of -from $port] n roles}]} { puts $f "FAIL input $name"; continue }
    puts $f "input $name n=$n $roles"
}
foreach port [all_outputs] {
    set name [get_full_name $port]
    if {[catch {lassign [roles_of -to $port] n roles}]} { puts $f "FAIL output $name"; continue }
    puts $f "output $name n=$n $roles"
}
close $f

# Nets the SPEF leaves out: terminals of each net with an unannotated driver
read_spef $::env(HM_SPEF)
sta::redirect_file_begin $out/annotation.rpt
report_parasitic_annotation -report_unannotated
sta::redirect_file_end
set f [open $out/unannotated.txt w]
set rpt [open $out/annotation.rpt]
set listing 0
set seen [dict create]
while {[gets $rpt line] >= 0} {
    if {[regexp {^Found \d+ unannotated drivers} $line]} { set listing 1; continue }
    if {[regexp {^Found \d+ partially unannotated} $line]} { break }
    set name [string trim $line]
    if {!$listing || $name eq ""} { continue }
    set pin [get_pins -quiet $name]
    if {$pin ne ""} {
        set net [get_nets -quiet -of_objects $pin]
    } elseif {[get_ports -quiet $name] ne ""} {
        set net [get_nets -quiet $name]  ;# a top port's net carries the port name
    } else {
        error "unannotated driver $name is neither a pin nor a port"
    }
    if {$net in {"" NULL}} { puts $f "UNCONNECTED $name"; continue }  ;# OpenSTA returns NULL for an unconnected pin
    set nname [get_full_name $net]
    if {[dict exists $seen $nname]} { continue }
    dict set seen $nname 1
    puts $f "NET $nname"
    foreach p [get_ports -quiet -of_objects $net] { puts $f "PORT [get_full_name $p] [get_property $p direction]" }
    foreach p [get_pins -quiet -of_objects $net] {
        set inst [get_cells -quiet -of_objects $p]
        if {$inst eq ""} { continue }  ;# the top port's own pin, listed above
        puts $f "PIN [get_full_name $inst] [get_property $p lib_pin_name] [get_property $p direction] [get_property $inst ref_name]"
    }
}
close $rpt
close $f
