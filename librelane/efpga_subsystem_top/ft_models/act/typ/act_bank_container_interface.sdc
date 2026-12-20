# Apply after linking and defining analysis corners. Units are ns.
if {![info exists FABRIC_INSTANCE]} {error "Set FABRIC_INSTANCE to the instance path"}
apply {{inst mapping root} {
    set aliases {typ typ slow slow fast fast}
    set single "typ"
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
        clk_i clk_o 0.158170894 0.159820557    weight_shift_en_west weight_shift_en_east 0.201359000 0.187369000    clk_i act_rdata_east[7] 3.834918000 3.768975000    clk_i act_rdata_east[6] 3.838054000 3.771492000    clk_i act_rdata_east[5] 3.835541000 3.769478000
        clk_i act_rdata_east[4] 3.835455000 3.769372000    clk_i act_rdata_east[3] 4.019304000 3.951495000    clk_i act_rdata_east[2] 4.033715000 3.963258000    clk_i act_rdata_east[1] 4.051413000 3.977137000    clk_i act_rdata_east[0] 4.045028000 3.971660000
        clk_i act_rdata_west[7] 4.085098000 3.999802000    clk_i act_rdata_west[6] 4.097628000 4.010534000    clk_i act_rdata_west[5] 4.096264000 4.009223000    clk_i act_rdata_west[4] 4.096200000 4.009076000    clk_i act_rdata_west[3] 4.034479000 3.959054000
        clk_i act_rdata_west[2] 4.015672000 3.943466000    clk_i act_rdata_west[1] 3.908717000 3.840335000    clk_i act_rdata_west[0] 4.022911000 3.948949000    weight_in_west[7] weight_in_east[7] 0.178589000 0.168332000    weight_in_west[6] weight_in_east[6] 0.235374000 0.216483000
        weight_in_west[5] weight_in_east[5] 0.250767000 0.228064000    weight_in_west[4] weight_in_east[4] 0.217211000 0.201518000    weight_in_west[3] weight_in_east[3] 0.256873000 0.233256000    weight_in_west[2] weight_in_east[2] 0.218247000 0.202381000    weight_in_west[1] weight_in_east[1] 0.223039000 0.207015000
        weight_in_west[0] weight_in_east[0] 0.162428000 0.155245000    xbar_sel_west[3] xbar_sel_east[3] 0.212442000 0.197639000    xbar_sel_west[2] xbar_sel_east[2] 0.194079000 0.181190000    xbar_sel_west[1] xbar_sel_east[1] 0.175347000 0.165593000    xbar_sel_west[0] xbar_sel_east[0] 0.165145000 0.157558000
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
