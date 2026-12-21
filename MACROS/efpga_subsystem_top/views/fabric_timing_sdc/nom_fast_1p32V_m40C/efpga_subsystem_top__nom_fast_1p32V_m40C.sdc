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
    if {[llength $cell] != 1 || [get_property $cell ref_name] ne "efpga_subsystem_top"} {
        error "Expected one efpga_subsystem_top at $inst"
    }
    foreach {src pin rise_ns fall_ns} {
        clk_i efpga_cfg_led_o 2.281453000 2.233365000    clk_i efpga_fault_irq_o 1.576148000 1.713275000    clk_i m_axi_dma_arlock 1.088529000 1.080076000    clk_i m_axi_dma_arvalid 1.088922000 1.075831000    clk_i m_axi_dma_awlock 1.218281000 1.199519000
        clk_i m_axi_dma_awvalid 1.111626000 1.100505000    clk_i m_axi_dma_bready 1.204535000 1.203892000    clk_i m_axi_dma_rready 1.376932000 1.339297000    clk_i m_axi_dma_wlast 1.051786000 1.045500000    clk_i m_axi_dma_wvalid 1.078781000 1.069877000
        clk_i s_axil_ctrl_arready 1.439898000 1.305435000    clk_i s_axil_ctrl_awready 1.673173000 1.527096000    clk_i s_axil_ctrl_bvalid 1.409078000 1.377498000    clk_i s_axil_ctrl_rvalid 1.138869000 1.125211000    clk_i s_axil_ctrl_wready 1.561054000 1.443434000
        clk_i s_axil_mgr_arready 1.258035000 1.277149000    clk_i s_axil_mgr_awready 1.260731000 1.250733000    clk_i s_axil_mgr_bvalid 1.143392000 1.128119000    clk_i s_axil_mgr_rvalid 1.207864000 1.191022000    clk_i s_axil_mgr_wready 1.458250000 1.366744000
        clk_i efpga_usr_irq_o[3] 1.309726000 1.311923000    clk_i efpga_usr_irq_o[2] 1.290001000 1.306394000    clk_i efpga_usr_irq_o[1] 1.228739000 1.233801000    clk_i efpga_usr_irq_o[0] 1.247865000 1.255370000    clk_i m_axi_dma_araddr[31] 1.533256000 1.471018000
        clk_i m_axi_dma_araddr[30] 1.320959000 1.308198000    clk_i m_axi_dma_araddr[29] 1.425629000 1.385229000    clk_i m_axi_dma_araddr[28] 1.346145000 1.344683000    clk_i m_axi_dma_araddr[27] 1.305582000 1.288658000    clk_i m_axi_dma_araddr[26] 1.373440000 1.344508000
        clk_i m_axi_dma_araddr[25] 1.396684000 1.388459000    clk_i m_axi_dma_araddr[24] 1.397323000 1.368973000    clk_i m_axi_dma_araddr[23] 1.420828000 1.383587000    clk_i m_axi_dma_araddr[22] 1.329457000 1.320269000    clk_i m_axi_dma_araddr[21] 1.362074000 1.358975000
        clk_i m_axi_dma_araddr[20] 1.376645000 1.357655000    clk_i m_axi_dma_araddr[19] 1.369141000 1.346409000    clk_i m_axi_dma_araddr[18] 1.466019000 1.418895000    clk_i m_axi_dma_araddr[17] 1.459967000 1.427420000    clk_i m_axi_dma_araddr[16] 1.429047000 1.420031000
        clk_i m_axi_dma_araddr[15] 1.380313000 1.348306000    clk_i m_axi_dma_araddr[14] 1.438229000 1.405608000    clk_i m_axi_dma_araddr[13] 1.356603000 1.353111000    clk_i m_axi_dma_araddr[12] 1.311596000 1.304863000    clk_i m_axi_dma_araddr[11] 1.390587000 1.393772000
        clk_i m_axi_dma_araddr[10] 1.160347000 1.136327000    clk_i m_axi_dma_araddr[9] 1.134718000 1.114199000    clk_i m_axi_dma_araddr[8] 1.071171000 1.063249000    clk_i m_axi_dma_araddr[7] 1.140647000 1.124710000    clk_i m_axi_dma_araddr[6] 1.151490000 1.127301000
        clk_i m_axi_dma_araddr[5] 1.138695000 1.119831000    clk_i m_axi_dma_araddr[4] 1.138415000 1.116543000    clk_i m_axi_dma_araddr[3] 1.180305000 1.155466000    clk_i m_axi_dma_araddr[2] 1.145227000 1.122432000    clk_i m_axi_dma_araddr[1] 1.204578000 1.177905000
        clk_i m_axi_dma_araddr[0] 1.163272000 1.141838000    clk_i m_axi_dma_arburst[1] 1.114430000 1.097108000    clk_i m_axi_dma_arburst[0] 1.118973000 1.104073000    clk_i m_axi_dma_arcache[3] 1.033792000 1.028714000    clk_i m_axi_dma_arcache[2] 1.058660000 1.053190000
        clk_i m_axi_dma_arcache[1] 1.066781000 1.060260000    clk_i m_axi_dma_arcache[0] 1.050168000 1.044258000    clk_i m_axi_dma_arid[0] 1.083992000 1.075643000    clk_i m_axi_dma_arlen[7] 1.119943000 1.103713000    clk_i m_axi_dma_arlen[6] 1.115754000 1.100831000
        clk_i m_axi_dma_arlen[5] 1.116644000 1.102905000    clk_i m_axi_dma_arlen[4] 1.194847000 1.173366000    clk_i m_axi_dma_arlen[3] 1.128681000 1.112805000    clk_i m_axi_dma_arlen[2] 1.140973000 1.123724000    clk_i m_axi_dma_arlen[1] 1.130371000 1.115495000
        clk_i m_axi_dma_arlen[0] 1.312785000 1.278393000    clk_i m_axi_dma_arprot[2] 1.007185000 1.007016000    clk_i m_axi_dma_arprot[1] 1.291338000 1.286893000    clk_i m_axi_dma_arprot[0] 1.376709000 1.342537000    clk_i m_axi_dma_arsize[2] 1.169516000 1.146078000
        clk_i m_axi_dma_arsize[1] 1.108325000 1.094686000    clk_i m_axi_dma_arsize[0] 1.116338000 1.102609000    clk_i m_axi_dma_awaddr[31] 1.662427000 1.595539000    clk_i m_axi_dma_awaddr[30] 1.612665000 1.564078000    clk_i m_axi_dma_awaddr[29] 1.446056000 1.438730000
        clk_i m_axi_dma_awaddr[28] 1.348557000 1.313374000    clk_i m_axi_dma_awaddr[27] 1.305463000 1.280805000    clk_i m_axi_dma_awaddr[26] 1.303236000 1.307191000    clk_i m_axi_dma_awaddr[25] 1.617432000 1.573377000    clk_i m_axi_dma_awaddr[24] 1.349787000 1.330300000
        clk_i m_axi_dma_awaddr[23] 1.346622000 1.336785000    clk_i m_axi_dma_awaddr[22] 1.376088000 1.367160000    clk_i m_axi_dma_awaddr[21] 1.563877000 1.545783000    clk_i m_axi_dma_awaddr[20] 1.535812000 1.523979000    clk_i m_axi_dma_awaddr[19] 1.545948000 1.490277000
        clk_i m_axi_dma_awaddr[18] 1.463014000 1.435572000    clk_i m_axi_dma_awaddr[17] 1.498597000 1.459471000    clk_i m_axi_dma_awaddr[16] 1.469348000 1.451100000    clk_i m_axi_dma_awaddr[15] 1.463166000 1.468442000    clk_i m_axi_dma_awaddr[14] 1.595570000 1.549240000
        clk_i m_axi_dma_awaddr[13] 1.273023000 1.259560000    clk_i m_axi_dma_awaddr[12] 1.370055000 1.327961000    clk_i m_axi_dma_awaddr[11] 1.345591000 1.338380000    clk_i m_axi_dma_awaddr[10] 1.323322000 1.317572000    clk_i m_axi_dma_awaddr[9] 1.290699000 1.280517000
        clk_i m_axi_dma_awaddr[8] 1.243417000 1.220935000    clk_i m_axi_dma_awaddr[7] 1.191658000 1.177955000    clk_i m_axi_dma_awaddr[6] 1.219319000 1.199495000    clk_i m_axi_dma_awaddr[5] 1.137921000 1.131090000    clk_i m_axi_dma_awaddr[4] 1.212181000 1.194710000
        clk_i m_axi_dma_awaddr[3] 1.175601000 1.163295000    clk_i m_axi_dma_awaddr[2] 1.158651000 1.133223000    clk_i m_axi_dma_awaddr[1] 1.179528000 1.166919000    clk_i m_axi_dma_awaddr[0] 1.129201000 1.108700000    clk_i m_axi_dma_awburst[1] 1.193818000 1.180109000
        clk_i m_axi_dma_awburst[0] 1.217077000 1.199770000    clk_i m_axi_dma_awcache[3] 1.138918000 1.136648000    clk_i m_axi_dma_awcache[2] 1.224833000 1.203623000    clk_i m_axi_dma_awcache[1] 1.194466000 1.180971000    clk_i m_axi_dma_awcache[0] 1.217416000 1.201728000
        clk_i m_axi_dma_awid[0] 1.109254000 1.091453000    clk_i m_axi_dma_awlen[7] 1.188537000 1.174144000    clk_i m_axi_dma_awlen[6] 1.154141000 1.145075000    clk_i m_axi_dma_awlen[5] 1.178438000 1.165957000    clk_i m_axi_dma_awlen[4] 1.187523000 1.172836000
        clk_i m_axi_dma_awlen[3] 1.170574000 1.148047000    clk_i m_axi_dma_awlen[2] 1.260458000 1.235789000    clk_i m_axi_dma_awlen[1] 1.202352000 1.184842000    clk_i m_axi_dma_awlen[0] 1.171645000 1.157816000    clk_i m_axi_dma_awprot[2] 1.076105000 1.063308000
        clk_i m_axi_dma_awprot[1] 1.249382000 1.243010000    clk_i m_axi_dma_awprot[0] 1.553209000 1.489887000    clk_i m_axi_dma_awsize[2] 1.166071000 1.157320000    clk_i m_axi_dma_awsize[1] 1.121820000 1.118845000    clk_i m_axi_dma_awsize[0] 1.174325000 1.163127000
        clk_i m_axi_dma_wdata[31] 1.117340000 1.101775000    clk_i m_axi_dma_wdata[30] 1.102962000 1.088460000    clk_i m_axi_dma_wdata[29] 1.174112000 1.148845000    clk_i m_axi_dma_wdata[28] 1.150180000 1.128792000    clk_i m_axi_dma_wdata[27] 1.120889000 1.102532000
        clk_i m_axi_dma_wdata[26] 1.123281000 1.103086000    clk_i m_axi_dma_wdata[25] 1.107922000 1.092498000    clk_i m_axi_dma_wdata[24] 1.103545000 1.087747000    clk_i m_axi_dma_wdata[23] 1.080763000 1.068023000    clk_i m_axi_dma_wdata[22] 1.042778000 1.037235000
        clk_i m_axi_dma_wdata[21] 1.070812000 1.059006000    clk_i m_axi_dma_wdata[20] 1.023885000 1.019300000    clk_i m_axi_dma_wdata[19] 1.061598000 1.051594000    clk_i m_axi_dma_wdata[18] 1.008549000 1.006405000    clk_i m_axi_dma_wdata[17] 1.045140000 1.038487000
        clk_i m_axi_dma_wdata[16] 1.033598000 1.030448000    clk_i m_axi_dma_wdata[15] 0.984643000 0.984278000    clk_i m_axi_dma_wdata[14] 0.994898000 0.993072000    clk_i m_axi_dma_wdata[13] 0.980779000 0.980927000    clk_i m_axi_dma_wdata[12] 1.000836000 1.001129000
        clk_i m_axi_dma_wdata[11] 1.008452000 1.007657000    clk_i m_axi_dma_wdata[10] 0.989027000 0.989498000    clk_i m_axi_dma_wdata[9] 0.982294000 0.982215000    clk_i m_axi_dma_wdata[8] 0.980950000 0.981056000    clk_i m_axi_dma_wdata[7] 0.986534000 0.985966000
        clk_i m_axi_dma_wdata[6] 0.984529000 0.984271000    clk_i m_axi_dma_wdata[5] 1.003143000 1.002971000    clk_i m_axi_dma_wdata[4] 0.992226000 0.991728000    clk_i m_axi_dma_wdata[3] 0.987346000 0.987851000    clk_i m_axi_dma_wdata[2] 0.989801000 0.989936000
        clk_i m_axi_dma_wdata[1] 1.026149000 1.025772000    clk_i m_axi_dma_wdata[0] 0.999210000 0.998817000    clk_i m_axi_dma_wstrb[3] 1.022308000 1.022291000    clk_i m_axi_dma_wstrb[2] 1.001495000 1.001470000    clk_i m_axi_dma_wstrb[1] 1.033849000 1.032138000
        clk_i m_axi_dma_wstrb[0] 0.989235000 0.990314000    clk_i pmod_io_o[7] 1.170143000 1.159039000    clk_i pmod_io_o[6] 1.163808000 1.154997000    clk_i pmod_io_o[5] 1.163622000 1.156770000    clk_i pmod_io_o[4] 1.155854000 1.148601000
        clk_i pmod_io_o[3] 1.171609000 1.164467000    clk_i pmod_io_o[2] 1.249586000 1.235946000    clk_i pmod_io_o[1] 1.241399000 1.231093000    clk_i pmod_io_o[0] 1.233517000 1.220975000    clk_i pmod_io_oe_o[7] 1.181840000 1.160128000
        clk_i pmod_io_oe_o[6] 1.175365000 1.153927000    clk_i pmod_io_oe_o[5] 1.167558000 1.145766000    clk_i pmod_io_oe_o[4] 1.186915000 1.162042000    clk_i pmod_io_oe_o[3] 1.170113000 1.165110000    clk_i pmod_io_oe_o[2] 1.248000000 1.206835000
        clk_i pmod_io_oe_o[1] 1.255998000 1.228402000    clk_i pmod_io_oe_o[0] 1.248875000 1.221621000    clk_i s_axil_ctrl_bresp[1] 1.320726000 1.313459000    clk_i s_axil_ctrl_bresp[0] 1.269154000 1.269984000    clk_i s_axil_ctrl_rdata[31] 1.032866000 1.033572000
        clk_i s_axil_ctrl_rdata[30] 1.057230000 1.056885000    clk_i s_axil_ctrl_rdata[29] 1.036529000 1.036553000    clk_i s_axil_ctrl_rdata[28] 1.033661000 1.034101000    clk_i s_axil_ctrl_rdata[27] 1.031245000 1.032121000    clk_i s_axil_ctrl_rdata[26] 1.050108000 1.050462000
        clk_i s_axil_ctrl_rdata[25] 1.036819000 1.036947000    clk_i s_axil_ctrl_rdata[24] 1.044734000 1.043422000    clk_i s_axil_ctrl_rdata[23] 1.039159000 1.038751000    clk_i s_axil_ctrl_rdata[22] 1.035664000 1.036082000    clk_i s_axil_ctrl_rdata[21] 1.041313000 1.040699000
        clk_i s_axil_ctrl_rdata[20] 1.035869000 1.036234000    clk_i s_axil_ctrl_rdata[19] 1.033585000 1.034122000    clk_i s_axil_ctrl_rdata[18] 1.046368000 1.047650000    clk_i s_axil_ctrl_rdata[17] 1.057024000 1.057589000    clk_i s_axil_ctrl_rdata[16] 1.045199000 1.046118000
        clk_i s_axil_ctrl_rdata[15] 1.055901000 1.056030000    clk_i s_axil_ctrl_rdata[14] 1.055736000 1.055759000    clk_i s_axil_ctrl_rdata[13] 1.053176000 1.052827000    clk_i s_axil_ctrl_rdata[12] 1.046021000 1.047224000    clk_i s_axil_ctrl_rdata[11] 1.052870000 1.053014000
        clk_i s_axil_ctrl_rdata[10] 1.049267000 1.050370000    clk_i s_axil_ctrl_rdata[9] 1.056413000 1.056339000    clk_i s_axil_ctrl_rdata[8] 1.053226000 1.053643000    clk_i s_axil_ctrl_rdata[7] 1.049256000 1.049774000    clk_i s_axil_ctrl_rdata[6] 1.044975000 1.045994000
        clk_i s_axil_ctrl_rdata[5] 1.057977000 1.057843000    clk_i s_axil_ctrl_rdata[4] 1.052895000 1.053377000    clk_i s_axil_ctrl_rdata[3] 1.051207000 1.051317000    clk_i s_axil_ctrl_rdata[2] 1.053737000 1.053506000    clk_i s_axil_ctrl_rdata[1] 1.067609000 1.065288000
        clk_i s_axil_ctrl_rdata[0] 1.062744000 1.062586000    clk_i s_axil_ctrl_rresp[1] 1.049912000 1.050251000    clk_i s_axil_ctrl_rresp[0] 1.092017000 1.089643000    clk_i s_axil_mgr_rdata[31] 1.110655000 1.099879000    clk_i s_axil_mgr_rdata[30] 1.049761000 1.050100000
        clk_i s_axil_mgr_rdata[29] 1.069583000 1.065808000    clk_i s_axil_mgr_rdata[28] 1.069084000 1.066136000    clk_i s_axil_mgr_rdata[27] 1.064517000 1.062656000    clk_i s_axil_mgr_rdata[26] 1.055225000 1.055697000    clk_i s_axil_mgr_rdata[25] 1.065486000 1.062669000
        clk_i s_axil_mgr_rdata[24] 1.056443000 1.054302000    clk_i s_axil_mgr_rdata[23] 1.068112000 1.066247000    clk_i s_axil_mgr_rdata[22] 1.079181000 1.075149000    clk_i s_axil_mgr_rdata[21] 1.265678000 1.231241000    clk_i s_axil_mgr_rdata[20] 1.062868000 1.061721000
        clk_i s_axil_mgr_rdata[19] 1.056361000 1.056260000    clk_i s_axil_mgr_rdata[18] 1.046781000 1.048026000    clk_i s_axil_mgr_rdata[17] 1.058180000 1.057841000    clk_i s_axil_mgr_rdata[16] 1.046880000 1.046235000    clk_i s_axil_mgr_rdata[15] 1.057043000 1.055950000
        clk_i s_axil_mgr_rdata[14] 1.066545000 1.064079000    clk_i s_axil_mgr_rdata[13] 1.097321000 1.096999000    clk_i s_axil_mgr_rdata[12] 1.103223000 1.096678000    clk_i s_axil_mgr_rdata[11] 1.072172000 1.068621000    clk_i s_axil_mgr_rdata[10] 1.121246000 1.112070000
        clk_i s_axil_mgr_rdata[9] 1.064835000 1.062098000    clk_i s_axil_mgr_rdata[8] 1.103067000 1.095259000    clk_i s_axil_mgr_rdata[7] 1.102111000 1.100960000    clk_i s_axil_mgr_rdata[6] 1.102754000 1.101564000    clk_i s_axil_mgr_rdata[5] 1.091603000 1.091839000
        clk_i s_axil_mgr_rdata[4] 1.078819000 1.077607000    clk_i s_axil_mgr_rdata[3] 1.098365000 1.097609000    clk_i s_axil_mgr_rdata[2] 1.062963000 1.063853000    clk_i s_axil_mgr_rdata[1] 1.165016000 1.147288000    clk_i s_axil_mgr_rdata[0] 1.181771000 1.166029000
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
