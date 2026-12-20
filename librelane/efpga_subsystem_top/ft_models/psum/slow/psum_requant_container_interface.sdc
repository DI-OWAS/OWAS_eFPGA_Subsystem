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
    if {[llength $cell] != 1 || [get_property $cell ref_name] ne "psum_requant_container"} {
        error "Expected one psum_requant_container at $inst"
    }
    foreach {src pin rise_ns fall_ns} {
        clk_i bank_A_rdata[31] 6.970574000 6.824890000    clk_i bank_A_rdata[30] 7.069234000 6.935233000    clk_i bank_A_rdata[29] 7.077003000 6.937105000    clk_i bank_A_rdata[28] 7.169580000 7.018260000    clk_i bank_A_rdata[27] 7.132700000 6.985103000
        clk_i bank_A_rdata[26] 6.963936000 6.856558000    clk_i bank_A_rdata[25] 6.984914000 6.874471000    clk_i bank_A_rdata[24] 6.991148000 6.873366000    clk_i bank_A_rdata[23] 6.996534000 6.883029000    clk_i bank_A_rdata[22] 6.976911000 6.868602000
        clk_i bank_A_rdata[21] 6.999308000 6.882867000    clk_i bank_A_rdata[20] 6.993060000 6.881150000    clk_i bank_A_rdata[19] 6.998963000 6.885845000    clk_i bank_A_rdata[18] 6.977220000 6.867638000    clk_i bank_A_rdata[17] 6.989352000 6.877232000
        clk_i bank_A_rdata[16] 7.008781000 6.891965000    clk_i bank_A_rdata[15] 7.100418000 6.998092000    clk_i bank_A_rdata[14] 7.066443000 6.966376000    clk_i bank_A_rdata[13] 7.065903000 6.966677000    clk_i bank_A_rdata[12] 7.080124000 6.978158000
        clk_i bank_A_rdata[11] 7.087840000 6.984578000    clk_i bank_A_rdata[10] 7.088543000 6.984561000    clk_i bank_A_rdata[9] 7.073103000 6.972856000    clk_i bank_A_rdata[8] 7.106707000 6.999375000    clk_i bank_A_rdata[7] 7.099885000 6.993006000
        clk_i bank_A_rdata[6] 6.995386000 6.882473000    clk_i bank_A_rdata[5] 7.077634000 6.976307000    clk_i bank_A_rdata[4] 7.086813000 6.984408000    clk_i bank_A_rdata[3] 7.081465000 6.980151000    clk_i bank_A_rdata[2] 7.095687000 6.990858000
        clk_i bank_A_rdata[1] 7.089006000 6.985527000    clk_i bank_A_rdata[0] 7.085560000 6.982744000    clk_i bank_B_rdata[31] 7.265101000 7.091740000    clk_i bank_B_rdata[30] 7.279788000 7.098856000    clk_i bank_B_rdata[29] 7.376226000 7.175766000
        clk_i bank_B_rdata[28] 7.337214000 7.143425000    clk_i bank_B_rdata[27] 7.387065000 7.185202000    clk_i bank_B_rdata[26] 7.330093000 7.144685000    clk_i bank_B_rdata[25] 7.258943000 7.092000000    clk_i bank_B_rdata[24] 7.274602000 7.122287000
        clk_i bank_B_rdata[23] 7.281259000 7.124533000    clk_i bank_B_rdata[22] 7.200523000 7.061288000    clk_i bank_B_rdata[21] 7.251869000 7.104491000    clk_i bank_B_rdata[20] 7.264550000 7.116272000    clk_i bank_B_rdata[19] 7.199203000 7.060434000
        clk_i bank_B_rdata[18] 7.277261000 7.122933000    clk_i bank_B_rdata[17] 7.319166000 7.161437000    clk_i bank_B_rdata[16] 7.220591000 7.060489000    clk_i bank_B_rdata[15] 7.155057000 7.005595000    clk_i bank_B_rdata[14] 7.098881000 6.956535000
        clk_i bank_B_rdata[13] 7.108912000 6.966951000    clk_i bank_B_rdata[12] 7.057935000 6.899230000    clk_i bank_B_rdata[11] 7.154229000 7.005330000    clk_i bank_B_rdata[10] 7.095764000 6.954571000    clk_i bank_B_rdata[9] 7.105825000 6.961663000
        clk_i bank_B_rdata[8] 7.121743000 6.974941000    clk_i bank_B_rdata[7] 7.095291000 6.954975000    clk_i bank_B_rdata[6] 7.107010000 6.965561000    clk_i bank_B_rdata[5] 7.058276000 6.924838000    clk_i bank_B_rdata[4] 7.031058000 6.895661000
        clk_i bank_B_rdata[3] 7.036685000 6.899230000    clk_i bank_B_rdata[2] 7.046337000 6.911307000    clk_i bank_B_rdata[1] 6.907286000 6.771275000    clk_i bank_B_rdata[0] 6.877919000 6.748335000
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
