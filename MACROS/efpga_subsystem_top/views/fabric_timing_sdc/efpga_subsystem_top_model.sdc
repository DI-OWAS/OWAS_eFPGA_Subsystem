# SPDX-License-Identifier: Apache-2.0
#
# Timing model hook of the efpga_subsystem_top macro. Source it in the chip PnR SDC and the chip signoff SDC, after the
# clocks are created. The macro is timed from its .lib only: list lib + vh in MACROS, no nl and no spef (with nl + spef
# LibreLane times the macro from them and skips the .lib).
# Set before sourcing:
#   FABRIC_INSTANCE      instance path of efpga_subsystem_top in the chip netlist
#   FABRIC_CORNER_MAP    dict: chip corner name -> macro view (fast, typ or slow), one entry per chip corner
#   EFPGA_MODEL_SDC_DIR  the views' fabric_timing_sdc directory: <corner>/efpga_subsystem_top__<corner>.sdc per macro corner
# Each per-corner macro SDC sets the early (min) clock-to-out of the macro outputs for the chip corners mapped to it.
# Without it chip STA and hold repair take the max arc for min and are optimistic on macro outputs.

foreach _efpga_var {FABRIC_INSTANCE FABRIC_CORNER_MAP EFPGA_MODEL_SDC_DIR} {
    if {![info exists $_efpga_var]} {error "efpga_subsystem_top model hook: set $_efpga_var before sourcing"}
}
unset _efpga_var

apply {{dir mapping} {
    # macro view -> corner name in the macro's SDC file names
    set view_files {fast nom_fast_1p32V_m40C typ nom_typ_1p20V_25C slow nom_slow_1p08V_125C}
    if {[llength [info commands ::sta::scenes]]} {
        set corners [lmap scene [::sta::scenes] {get_name $scene}]
    } else {
        set corners [lmap view [::sta::corners] {$view name}]
    }
    if {![llength $corners]} {error "efpga_subsystem_top model hook: define the timing corners first"}
    set views {}
    foreach corner $corners {
        if {![dict exists $mapping $corner]} {error "efpga_subsystem_top model hook: corner $corner not in FABRIC_CORNER_MAP"}
        set view [dict get $mapping $corner]
        if {![dict exists $view_files $view]} {error "efpga_subsystem_top model hook: unknown view $view for corner $corner"}
        if {$view ni $views} {lappend views $view}
    }
    foreach view $views {
        set name [dict get $view_files $view]
        set sdc [file join $dir $name efpga_subsystem_top__$name.sdc]
        if {![file readable $sdc]} {error "efpga_subsystem_top model hook: missing $sdc"}
        puts "efpga_subsystem_top model hook: view $view, $sdc"
        # the macro SDC reads FABRIC_INSTANCE and FABRIC_CORNER_MAP as globals
        uplevel #0 [list source $sdc]
    }
}} $EFPGA_MODEL_SDC_DIR $FABRIC_CORNER_MAP
