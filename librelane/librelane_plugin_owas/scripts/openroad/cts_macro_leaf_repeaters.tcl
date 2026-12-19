# SPDX-License-Identifier: Apache-2.0
# Clock repeaters on long CTS leaf wires to macro clock pins, sourced by regions_wrap.tcl
# when CTS_MACRO_LEAF_MAX_WIRE is set (passed by the plugin as env _CTS_MACRO_LEAF_MAX_WIRE).
#
# TritonCTS clusters macro clock sinks along a space-filling curve in per-axis normalized
# coordinates, so a column of macro clock pins can share one leaf over millimetres, and
# the macro diameter limit does not apply to collinear sinks (see README). repair_clock_nets
# only buffers the clock source nets.
#
# Wraps repair_clock_nets (called once in cts.tcl, after clock_tree_synthesis and before
# legalization): after it, every block-instance input on a clock net whose Manhattan
# distance to the net's driver exceeds the limit gets ceil(distance / limit) - 1 buffers
# (first CTS_CLK_BUFFERS cell) on the straight line from the driver to the pin, so each
# segment is at most the limit long. The step's detailed_placement legalizes them.

if { [info commands repair_clock_nets] ne "" && [info commands __macro_leaf_orig_repair_clock_nets] eq "" } {
    rename repair_clock_nets __macro_leaf_orig_repair_clock_nets
    proc repair_clock_nets { args } {
        set rc [uplevel 1 [list __macro_leaf_orig_repair_clock_nets {*}$args]]
        set max_wire $::env(_CTS_MACRO_LEAF_MAX_WIRE)
        set cell [lindex $::env(CTS_CLK_BUFFERS) 0]
        set lib_cell [get_lib_cells -quiet */$cell]
        if { [llength $lib_cell] == 0 } {
            utl::error ORD 9330 "cts_macro_leaf_repeaters: buffer cell '$cell' not found."
        }
        # An inverter here would invert the macro clock (TritonCTS is not polarity aware)
        if { ![get_property [lindex $lib_cell 0] is_buffer] } {
            utl::error ORD 9331 "cts_macro_leaf_repeaters: '$cell' (first CTS_CLK_BUFFERS) is not a buffer."
        }
        set block [ord::get_db_block]
        set dbu [$block getDbUnitsPerMicron]
        set inserted 0
        foreach inst [$block getInsts] {
            if { ![[$inst getMaster] isBlock] } {
                continue
            }
            foreach iterm [$inst getITerms] {
                set net [$iterm getNet]
                if { $net eq "NULL" || ![$iterm isInputSignal] || [$net getSigType] ne "CLOCK" } {
                    continue
                }
                set drvr [$net getFirstOutput]
                if { $drvr eq "NULL" } {
                    continue
                }
                set pb [$iterm getBBox]
                set db [$drvr getBBox]
                set px [expr { ([$pb xMin] + [$pb xMax]) / 2.0 / $dbu }]
                set py [expr { ([$pb yMin] + [$pb yMax]) / 2.0 / $dbu }]
                set dx [expr { ([$db xMin] + [$db xMax]) / 2.0 / $dbu }]
                set dy [expr { ([$db yMin] + [$db yMax]) / 2.0 / $dbu }]
                set dist [expr { abs($px - $dx) + abs($py - $dy) }]
                set count [expr { int(ceil($dist / $max_wire)) - 1 }]
                if { $count < 1 } {
                    continue
                }
                set pin_name "[$inst getName]/[[$iterm getMTerm] getName]"
                # From the pin back to the driver: each new buffer drives the previous one
                set load [get_pins $pin_name]
                for { set i 1 } { $i <= $count } { incr i } {
                    set f [expr { double($i) / ($count + 1) }]
                    set x [expr { $px + ($dx - $px) * $f }]
                    set y [expr { $py + ($dy - $py) * $f }]
                    # One load pin: insert_buffer ignores -net and -net_name (RSZ-0069); it makes
                    # the name unique with a numeric suffix and returns the instance
                    set sta_buf [insert_buffer -buffer_cell $cell -load_pins $load \
                        -location [list $x $y] -buffer_name "clkleafrep_${inserted}_"]
                    if { $sta_buf eq "" } {
                        utl::error ORD 9333 "cts_macro_leaf_repeaters: insert_buffer created no buffer for $pin_name."
                    }
                    set buf [sta::sta_to_db_inst $sta_buf]
                    set load {}
                    foreach b_iterm [$buf getITerms] {
                        if { [$b_iterm isInputSignal] } {
                            lappend load [get_pins [$buf getName]/[[$b_iterm getMTerm] getName]]
                        } elseif { [$b_iterm isOutputSignal] } {
                            # The new net between buffer and load is part of the clock tree
                            [$b_iterm getNet] setSigType CLOCK
                        }
                    }
                    if { [llength $load] != 1 } {
                        utl::error ORD 9332 "cts_macro_leaf_repeaters: '$cell' has [llength $load] signal inputs, expected 1."
                    }
                    incr inserted
                }
                puts [format "\[INFO\] cts_macro_leaf_repeaters: %s on %s, %.0f um from %s: %d buffer(s)" \
                    $pin_name [$net getName] $dist [[$drvr getInst] getName] $count]
            }
        }
        puts "\[INFO\] cts_macro_leaf_repeaters: $inserted buffer(s) inserted (limit $max_wire um)"
        if { $inserted > 0 } {
            estimate_parasitics -placement
        }
        return $rc
    }
}
