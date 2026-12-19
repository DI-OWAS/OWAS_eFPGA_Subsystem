# SPDX-License-Identifier: Apache-2.0
# Entry script of OpenROAD.IRDropReport when MACRO_POWER_FILE is set: wraps analyze_power_grid so that its
# first call sets the power of every macro instance (set_pdnsim_inst_power), then runs LibreLane's
# irdrop.tcl unchanged. File lines: <corner> <instance> <power_W>, the rows of DEFAULT_CORNER are used.

proc macro_power_apply {} {
    set corner $::env(DEFAULT_CORNER)
    set block [ord::get_db_block]
    # ODB names escape the brackets of generate scopes, the file uses the config form without backslashes
    set macros [dict create]
    foreach inst [$block getInsts] {
        if { [[$inst getMaster] isBlock] } {
            dict set macros [string map {\\ {}} [$inst getName]] $inst
        }
    }
    set powers [dict create]
    set fh [open $::env(MACRO_POWER_FILE)]
    set lineno 0
    foreach line [split [read $fh] "\n"] {
        incr lineno
        set line [string trim $line]
        if { $line eq "" || [string index $line 0] eq "#" } { continue }
        if { [llength $line] != 3 } {
            error "MACRO_POWER_FILE line $lineno: expected '<corner> <instance> <power_W>', got '$line'"
        }
        lassign $line row_corner name power
        if { ![string is double -strict $power] || $power < 0 } {
            error "MACRO_POWER_FILE line $lineno: power '$power' is not a number >= 0"
        }
        if { ![dict exists $macros $name] } {
            error "MACRO_POWER_FILE line $lineno: '$name' is not a macro instance of the design"
        }
        if { $row_corner ne $corner } { continue }
        if { [dict exists $powers $name] } {
            error "MACRO_POWER_FILE line $lineno: second entry for $name in corner $corner"
        }
        dict set powers $name $power
    }
    close $fh
    set missing [list]
    dict for {name inst} $macros {
        if { ![dict exists $powers $name] } { lappend missing $name }
    }
    if { [llength $missing] } {
        error "MACRO_POWER_FILE has no $corner entry for the macro instances: $missing"
    }
    set sta_corner [sta::cmd_corner]
    dict for {name power} $powers {
        set inst [dict get $macros $name]
        # PSM adds the given power to the STA power of the instance: refuse a macro whose lib carries power
        # (internal or leakage). Switching power is that of the top-level nets the macro drives
        lassign [sta::instance_power [sta::find_instance [$inst getName]] $sta_corner] internal switching leakage
        if { $internal > 0 || $leakage > 0 } {
            error "MACRO_POWER_FILE: $name has internal $internal W, leakage $leakage W from its lib,\
                $power W would be counted twice"
        }
        set_pdnsim_inst_power -inst [$inst getName] -power $power
        puts "\[INFO\] macro power: $name $power W ($corner), plus STA switching $switching W of its output nets"
    }
}

if { [info commands __macro_power_orig_analyze_power_grid] eq "" } {
    rename analyze_power_grid __macro_power_orig_analyze_power_grid
    proc analyze_power_grid { args } {
        if { ![info exists ::macro_power_applied] } {
            macro_power_apply
            set ::macro_power_applied 1
        }
        return [uplevel 1 [list __macro_power_orig_analyze_power_grid {*}$args]]
    }
}
source $::env(_MACRO_POWER_ORIG_SCRIPT)
