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
    if {[llength $cell] != 1 || [get_property $cell ref_name] ne "psum_requant_container"} {
        error "Expected one psum_requant_container at $inst"
    }
    foreach {src pin rise_ns fall_ns} {
        clk_i bank_A_rdata[31] 2.591558000 2.544365000    clk_i bank_A_rdata[30] 2.630546000 2.589149000    clk_i bank_A_rdata[29] 2.631685000 2.588319000    clk_i bank_A_rdata[28] 2.666502000 2.618103000    clk_i bank_A_rdata[27] 2.652035000 2.605877000
        clk_i bank_A_rdata[26] 2.600163000 2.568081000    clk_i bank_A_rdata[25] 2.604384000 2.571378000    clk_i bank_A_rdata[24] 2.603673000 2.568336000    clk_i bank_A_rdata[23] 2.612062000 2.573070000    clk_i bank_A_rdata[22] 2.601036000 2.569025000
        clk_i bank_A_rdata[21] 2.615993000 2.578999000    clk_i bank_A_rdata[20] 2.610788000 2.573080000    clk_i bank_A_rdata[19] 2.616422000 2.577680000    clk_i bank_A_rdata[18] 2.602482000 2.569613000    clk_i bank_A_rdata[17] 2.610830000 2.572880000
        clk_i bank_A_rdata[16] 2.618546000 2.578110000    clk_i bank_A_rdata[15] 2.658319000 2.628744000    clk_i bank_A_rdata[14] 2.642019000 2.612664000    clk_i bank_A_rdata[13] 2.642515000 2.613564000    clk_i bank_A_rdata[12] 2.652442000 2.618384000
        clk_i bank_A_rdata[11] 2.656222000 2.621310000    clk_i bank_A_rdata[10] 2.655020000 2.619396000    clk_i bank_A_rdata[9] 2.645943000 2.616699000    clk_i bank_A_rdata[8] 2.664607000 2.632067000    clk_i bank_A_rdata[7] 2.658212000 2.621988000
        clk_i bank_A_rdata[6] 2.614948000 2.579645000    clk_i bank_A_rdata[5] 2.651411000 2.617383000    clk_i bank_A_rdata[4] 2.656561000 2.622120000    clk_i bank_A_rdata[3] 2.649867000 2.620219000    clk_i bank_A_rdata[2] 2.658473000 2.622521000
        clk_i bank_A_rdata[1] 2.655434000 2.620452000    clk_i bank_A_rdata[0] 2.654227000 2.619579000    clk_i bank_B_rdata[31] 2.712537000 2.652076000    clk_i bank_B_rdata[30] 2.712931000 2.653471000    clk_i bank_B_rdata[29] 2.752522000 2.680827000
        clk_i bank_B_rdata[28] 2.734788000 2.669241000    clk_i bank_B_rdata[27] 2.754358000 2.685091000    clk_i bank_B_rdata[26] 2.732719000 2.671165000    clk_i bank_B_rdata[25] 2.701249000 2.645476000    clk_i bank_B_rdata[24] 2.710239000 2.661411000
        clk_i bank_B_rdata[23] 2.714536000 2.661913000    clk_i bank_B_rdata[22] 2.682829000 2.640609000    clk_i bank_B_rdata[21] 2.701132000 2.656018000    clk_i bank_B_rdata[20] 2.706540000 2.661097000    clk_i bank_B_rdata[19] 2.683060000 2.640645000
        clk_i bank_B_rdata[18] 2.711583000 2.662997000    clk_i bank_B_rdata[17] 2.727287000 2.677141000    clk_i bank_B_rdata[16] 2.687997000 2.635746000    clk_i bank_B_rdata[15] 2.666580000 2.614486000    clk_i bank_B_rdata[14] 2.644541000 2.595849000
        clk_i bank_B_rdata[13] 2.644915000 2.600219000    clk_i bank_B_rdata[12] 2.627787000 2.576313000    clk_i bank_B_rdata[11] 2.662144000 2.615064000    clk_i bank_B_rdata[10] 2.639949000 2.596287000    clk_i bank_B_rdata[9] 2.642574000 2.597815000
        clk_i bank_B_rdata[8] 2.652829000 2.602973000    clk_i bank_B_rdata[7] 2.638675000 2.595285000    clk_i bank_B_rdata[6] 2.643060000 2.599201000    clk_i bank_B_rdata[5] 2.625193000 2.584650000    clk_i bank_B_rdata[4] 2.613236000 2.572173000
        clk_i bank_B_rdata[3] 2.613889000 2.572388000    clk_i bank_B_rdata[2] 2.619524000 2.577905000    clk_i bank_B_rdata[1] 2.566896000 2.519563000    clk_i bank_B_rdata[0] 2.551696000 2.511774000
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
