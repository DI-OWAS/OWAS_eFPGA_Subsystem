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
    if {[llength $cell] != 1 || [get_property $cell ref_name] ne "psum_requant_container"} {
        error "Expected one psum_requant_container at $inst"
    }
    foreach {src pin rise_ns fall_ns} {
        clk_i bank_A_rdata[31] 4.184507000 4.094098000    clk_i bank_A_rdata[30] 4.242592000 4.165750000    clk_i bank_A_rdata[29] 4.245787000 4.164773000    clk_i bank_A_rdata[28] 4.304644000 4.213180000    clk_i bank_A_rdata[27] 4.281440000 4.193643000
        clk_i bank_A_rdata[26] 4.180678000 4.126008000    clk_i bank_A_rdata[25] 4.191042000 4.134365000    clk_i bank_A_rdata[24] 4.193629000 4.131473000    clk_i bank_A_rdata[23] 4.196771000 4.138541000    clk_i bank_A_rdata[22] 4.186272000 4.130637000
        clk_i bank_A_rdata[21] 4.209125000 4.138867000    clk_i bank_A_rdata[20] 4.195491000 4.137878000    clk_i bank_A_rdata[19] 4.200647000 4.142653000    clk_i bank_A_rdata[18] 4.186793000 4.130770000    clk_i bank_A_rdata[17] 4.193886000 4.136474000
        clk_i bank_A_rdata[16] 4.204884000 4.144907000    clk_i bank_A_rdata[15] 4.266900000 4.216513000    clk_i bank_A_rdata[14] 4.243369000 4.194587000    clk_i bank_A_rdata[13] 4.243640000 4.195164000    clk_i bank_A_rdata[12] 4.252353000 4.202436000
        clk_i bank_A_rdata[11] 4.257239000 4.206631000    clk_i bank_A_rdata[10] 4.256403000 4.205473000    clk_i bank_A_rdata[9] 4.248558000 4.199456000    clk_i bank_A_rdata[8] 4.268809000 4.216318000    clk_i bank_A_rdata[7] 4.262763000 4.210345000
        clk_i bank_A_rdata[6] 4.198197000 4.140177000    clk_i bank_A_rdata[5] 4.250611000 4.201106000    clk_i bank_A_rdata[4] 4.257378000 4.207055000    clk_i bank_A_rdata[3] 4.254057000 4.204348000    clk_i bank_A_rdata[2] 4.261254000 4.209744000
        clk_i bank_A_rdata[1] 4.257099000 4.206370000    clk_i bank_A_rdata[0] 4.255196000 4.204835000    clk_i bank_B_rdata[31] 4.360271000 4.262938000    clk_i bank_B_rdata[30] 4.370584000 4.265304000    clk_i bank_B_rdata[29] 4.432610000 4.310453000
        clk_i bank_B_rdata[28] 4.410213000 4.291605000    clk_i bank_B_rdata[27] 4.440271000 4.317476000    clk_i bank_B_rdata[26] 4.403692000 4.293800000    clk_i bank_B_rdata[25] 4.359768000 4.258279000    clk_i bank_B_rdata[24] 4.369253000 4.279122000
        clk_i bank_B_rdata[23] 4.370260000 4.279615000    clk_i bank_B_rdata[22] 4.320879000 4.244411000    clk_i bank_B_rdata[21] 4.351374000 4.269607000    clk_i bank_B_rdata[20] 4.359927000 4.276995000    clk_i bank_B_rdata[19] 4.320252000 4.244051000
        clk_i bank_B_rdata[18] 4.370834000 4.280074000    clk_i bank_B_rdata[17] 4.396488000 4.302482000    clk_i bank_B_rdata[16] 4.338689000 4.240427000    clk_i bank_B_rdata[15] 4.292731000 4.207076000    clk_i bank_B_rdata[14] 4.256879000 4.177432000
        clk_i bank_B_rdata[13] 4.264271000 4.183841000    clk_i bank_B_rdata[12] 4.233314000 4.144726000    clk_i bank_B_rdata[11] 4.292963000 4.207334000    clk_i bank_B_rdata[10] 4.256488000 4.177176000    clk_i bank_B_rdata[9] 4.261236000 4.180741000
        clk_i bank_B_rdata[8] 4.270814000 4.188730000    clk_i bank_B_rdata[7] 4.255965000 4.176542000    clk_i bank_B_rdata[6] 4.263546000 4.182906000    clk_i bank_B_rdata[5] 4.234517000 4.159218000    clk_i bank_B_rdata[4] 4.216486000 4.139918000
        clk_i bank_B_rdata[3] 4.218508000 4.141199000    clk_i bank_B_rdata[2] 4.227404000 4.150066000    clk_i bank_B_rdata[1] 4.136535000 4.062150000    clk_i bank_B_rdata[0] 4.119775000 4.048869000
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
