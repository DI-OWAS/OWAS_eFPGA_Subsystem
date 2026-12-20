# Apply after linking and defining analysis corners. Units are ns.
if {![info exists FABRIC_INSTANCE]} {error "Set FABRIC_INSTANCE to the instance path"}
apply {{inst mapping root} {
    set aliases {typ typ slow slow fast fast}
    set single "fast"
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
        clk_i clk_o 0.113130130 0.113904953    weight_shift_en_west weight_shift_en_east 0.131474000 0.124756000    clk_i act_rdata_east[7] 2.362271000 2.325370000    clk_i act_rdata_east[6] 2.364408000 2.326920000    clk_i act_rdata_east[5] 2.362766000 2.325770000
        clk_i act_rdata_east[4] 2.362721000 2.325642000    clk_i act_rdata_east[3] 2.483393000 2.445730000    clk_i act_rdata_east[2] 2.491905000 2.452987000    clk_i act_rdata_east[1] 2.502389000 2.461935000    clk_i act_rdata_east[0] 2.498383000 2.458141000
        clk_i act_rdata_west[7] 2.520814000 2.474942000    clk_i act_rdata_west[6] 2.529268000 2.481595000    clk_i act_rdata_west[5] 2.527957000 2.480803000    clk_i act_rdata_west[4] 2.527933000 2.480638000    clk_i act_rdata_west[3] 2.490791000 2.449726000
        clk_i act_rdata_west[2] 2.479674000 2.440034000    clk_i act_rdata_west[1] 2.411194000 2.373486000    clk_i act_rdata_west[0] 2.483861000 2.443347000    weight_in_west[7] weight_in_east[7] 0.117262000 0.112655000    weight_in_west[6] weight_in_east[6] 0.154115000 0.143387000
        weight_in_west[5] weight_in_east[5] 0.163755000 0.151514000    weight_in_west[4] weight_in_east[4] 0.141757000 0.133082000    weight_in_west[3] weight_in_east[3] 0.167797000 0.155345000    weight_in_west[2] weight_in_east[2] 0.142320000 0.133463000    weight_in_west[1] weight_in_east[1] 0.146137000 0.137021000
        weight_in_west[0] weight_in_east[0] 0.107722000 0.104501000    xbar_sel_west[3] xbar_sel_east[3] 0.139249000 0.131406000    xbar_sel_west[2] xbar_sel_east[2] 0.126862000 0.121088000    xbar_sel_west[1] xbar_sel_east[1] 0.115196000 0.110825000    xbar_sel_west[0] xbar_sel_east[0] 0.109683000 0.106301000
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
