# Apply after linking and defining analysis corners. Units are ns.
if {![info exists FABRIC_INSTANCE]} {error "Set FABRIC_INSTANCE to the instance path"}
apply {{inst mapping root} {
    set aliases {typ typ slow slow fast fast}
    set single "slow"
    set groups {}
    if {[llength [info commands ::sta::scenes]]} {
        set names [lmap scene [::sta::scenes] {get_name $scene}]
    } else {
        set names [lmap view [::sta::corners] {$view name}]
    }
    foreach corner $names {
        set key [string tolower $corner]
        if {[dict exists $mapping $corner]} {
            set view [dict get $mapping $corner]
        } elseif {[dict exists $aliases $key]} {
            set view [dict get $aliases $key]
        } elseif {[llength $names] == 1 && $single ne "" && $key in {default ""}} {
            set view $single
        } else {
            error "Map '$corner' with FABRIC_CORNER_MAP"
        }
        if {$view ni [dict values $aliases]} {error "Unknown view $view"}
        dict lappend groups $view $corner
    }
    if {![dict size $groups]} {error "Define corners before applying the interface SDC"}
    if {![dict exists $groups $single]} {error "No active corner matches $single"}
    set path [regsub -all {[][\\*?]} $inst {\\&}]
    set cell [get_cells -quiet $path]
    if {[llength $cell] != 1 || [get_property $cell ref_name] ne "act_bank_container"} {
        error "Expected one act_bank_container at $inst"
    }
    foreach {src pin rise_ns fall_ns} {
        clk_i clk_o 0.236252472 0.236998558    weight_shift_en_west weight_shift_en_east 0.315486000 0.298324000    clk_i act_rdata_east[7] 6.410629000 6.289876000    clk_i act_rdata_east[6] 6.416159000 6.294088000    clk_i act_rdata_east[5] 6.411655000 6.290698000
        clk_i act_rdata_east[4] 6.411675000 6.290539000    clk_i act_rdata_east[3] 6.708263000 6.581590000    clk_i act_rdata_east[2] 6.731561000 6.601354000    clk_i act_rdata_east[1] 6.758123000 6.624426000    clk_i act_rdata_east[0] 6.749415000 6.615806000
        clk_i act_rdata_west[7] 6.811140000 6.665306000    clk_i act_rdata_west[6] 6.832379000 6.682446000    clk_i act_rdata_west[5] 6.830215000 6.681090000    clk_i act_rdata_west[4] 6.830095000 6.680851000    clk_i act_rdata_west[3] 6.733289000 6.598844000
        clk_i act_rdata_west[2] 6.703595000 6.571602000    clk_i act_rdata_west[1] 6.527806000 6.403316000    clk_i act_rdata_west[0] 6.714528000 6.580985000    weight_in_west[7] weight_in_east[7] 0.280803000 0.268652000    weight_in_west[6] weight_in_east[6] 0.371009000 0.347895000
        weight_in_west[5] weight_in_east[5] 0.396070000 0.368136000    weight_in_west[4] weight_in_east[4] 0.342668000 0.321852000    weight_in_west[3] weight_in_east[3] 0.404958000 0.376242000    weight_in_west[2] weight_in_east[2] 0.344589000 0.323562000    weight_in_west[1] weight_in_east[1] 0.350863000 0.329521000
        weight_in_west[0] weight_in_east[0] 0.256973000 0.247397000    xbar_sel_west[3] xbar_sel_east[3] 0.333711000 0.313940000    xbar_sel_west[2] xbar_sel_east[2] 0.302825000 0.287839000    xbar_sel_west[1] xbar_sel_east[1] 0.276092000 0.264499000    xbar_sel_west[0] xbar_sel_east[0] 0.260552000 0.250892000
    } {
        set clk [get_pins -quiet $path/$src]
        set dst [get_pins -quiet $path/$pin]
        if {[llength $clk] != 1 || [llength $dst] != 1} {error "Missing $inst pin $src or $pin"}
        foreach corner [dict get $groups $single] {
            set_assigned_delay -corner $corner -cell -min -rise -from $clk -to $dst $rise_ns
            set_assigned_delay -corner $corner -cell -min -fall -from $clk -to $dst $fall_ns
        }
    }
}} $FABRIC_INSTANCE [expr {[info exists FABRIC_CORNER_MAP] ? $FABRIC_CORNER_MAP : {}}] [file dirname [info script]]
