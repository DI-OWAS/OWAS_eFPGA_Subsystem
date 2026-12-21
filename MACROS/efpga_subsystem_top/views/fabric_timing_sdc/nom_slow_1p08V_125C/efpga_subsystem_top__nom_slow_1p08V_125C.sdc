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
    if {[llength $cell] != 1 || [get_property $cell ref_name] ne "efpga_subsystem_top"} {
        error "Expected one efpga_subsystem_top at $inst"
    }
    foreach {src pin rise_ns fall_ns} {
        clk_i efpga_cfg_led_o 4.996428000 4.882051000    clk_i efpga_fault_irq_o 3.346475000 3.670376000    clk_i m_axi_dma_arlock 2.213725000 2.187346000    clk_i m_axi_dma_arvalid 2.277862000 2.246191000    clk_i m_axi_dma_awlock 2.573722000 2.522787000
        clk_i m_axi_dma_awvalid 2.274130000 2.242945000    clk_i m_axi_dma_bready 2.513786000 2.520170000    clk_i m_axi_dma_rready 2.979993000 2.840366000    clk_i m_axi_dma_wlast 2.142616000 2.122592000    clk_i m_axi_dma_wvalid 2.208643000 2.182638000
        clk_i s_axil_ctrl_arready 3.021233000 2.676749000    clk_i s_axil_ctrl_awready 3.642266000 3.265994000    clk_i s_axil_ctrl_bvalid 2.982026000 2.902472000    clk_i s_axil_ctrl_rvalid 2.336045000 2.302068000    clk_i s_axil_ctrl_wready 3.366039000 3.067945000
        clk_i s_axil_mgr_arready 2.587704000 2.636911000    clk_i s_axil_mgr_awready 2.633575000 2.594226000    clk_i s_axil_mgr_bvalid 2.351377000 2.308926000    clk_i s_axil_mgr_rvalid 2.460977000 2.415148000    clk_i s_axil_mgr_wready 3.102618000 2.891249000
        clk_i efpga_usr_irq_o[3] 2.678608000 2.679197000    clk_i efpga_usr_irq_o[2] 2.617849000 2.654287000    clk_i efpga_usr_irq_o[1] 2.486805000 2.512518000    clk_i efpga_usr_irq_o[0] 2.550757000 2.565248000    clk_i m_axi_dma_araddr[31] 3.240998000 3.087052000
        clk_i m_axi_dma_araddr[30] 2.743989000 2.704360000    clk_i m_axi_dma_araddr[29] 2.999687000 2.897433000    clk_i m_axi_dma_araddr[28] 2.807589000 2.798798000    clk_i m_axi_dma_araddr[27] 2.730417000 2.682203000    clk_i m_axi_dma_araddr[26] 2.830701000 2.755440000
        clk_i m_axi_dma_araddr[25] 2.878502000 2.850914000    clk_i m_axi_dma_araddr[24] 2.890937000 2.822510000    clk_i m_axi_dma_araddr[23] 2.965436000 2.880245000    clk_i m_axi_dma_araddr[22] 2.713191000 2.681552000    clk_i m_axi_dma_araddr[21] 2.788508000 2.767698000
        clk_i m_axi_dma_araddr[20] 2.902215000 2.853758000    clk_i m_axi_dma_araddr[19] 2.817995000 2.758903000    clk_i m_axi_dma_araddr[18] 3.078552000 2.972936000    clk_i m_axi_dma_araddr[17] 3.029315000 2.950867000    clk_i m_axi_dma_araddr[16] 2.973078000 2.940562000
        clk_i m_axi_dma_araddr[15] 2.888405000 2.804332000    clk_i m_axi_dma_araddr[14] 2.982973000 2.910805000    clk_i m_axi_dma_araddr[13] 2.780489000 2.763125000    clk_i m_axi_dma_araddr[12] 2.666767000 2.640289000    clk_i m_axi_dma_araddr[11] 2.861841000 2.855876000
        clk_i m_axi_dma_araddr[10] 2.447006000 2.389213000    clk_i m_axi_dma_araddr[9] 2.368536000 2.312585000    clk_i m_axi_dma_araddr[8] 2.240600000 2.217916000    clk_i m_axi_dma_araddr[7] 2.350187000 2.306776000    clk_i m_axi_dma_araddr[6] 2.406112000 2.350612000
        clk_i m_axi_dma_araddr[5] 2.415182000 2.364340000    clk_i m_axi_dma_araddr[4] 2.374459000 2.322581000    clk_i m_axi_dma_araddr[3] 2.428724000 2.371568000    clk_i m_axi_dma_araddr[2] 2.392095000 2.338407000    clk_i m_axi_dma_araddr[1] 2.550367000 2.488306000
        clk_i m_axi_dma_araddr[0] 2.389911000 2.335277000    clk_i m_axi_dma_arburst[1] 2.315951000 2.268168000    clk_i m_axi_dma_arburst[0] 2.282553000 2.241527000    clk_i m_axi_dma_arcache[3] 2.124010000 2.106630000    clk_i m_axi_dma_arcache[2] 2.157986000 2.139949000
        clk_i m_axi_dma_arcache[1] 2.177817000 2.157254000    clk_i m_axi_dma_arcache[0] 2.181657000 2.162740000    clk_i m_axi_dma_arid[0] 2.271142000 2.246048000    clk_i m_axi_dma_arlen[7] 2.352653000 2.308605000    clk_i m_axi_dma_arlen[6] 2.342630000 2.301696000
        clk_i m_axi_dma_arlen[5] 2.273555000 2.236347000    clk_i m_axi_dma_arlen[4] 2.486638000 2.428778000    clk_i m_axi_dma_arlen[3] 2.301337000 2.258110000    clk_i m_axi_dma_arlen[2] 2.333160000 2.286514000    clk_i m_axi_dma_arlen[1] 2.381898000 2.340955000
        clk_i m_axi_dma_arlen[0] 2.769481000 2.678024000    clk_i m_axi_dma_arprot[2] 2.080215000 2.076147000    clk_i m_axi_dma_arprot[1] 2.669529000 2.653020000    clk_i m_axi_dma_arprot[0] 2.897145000 2.810813000    clk_i m_axi_dma_arsize[2] 2.426498000 2.372943000
        clk_i m_axi_dma_arsize[1] 2.256701000 2.221307000    clk_i m_axi_dma_arsize[0] 2.274270000 2.236956000    clk_i m_axi_dma_awaddr[31] 3.589437000 3.420217000    clk_i m_axi_dma_awaddr[30] 3.459040000 3.343637000    clk_i m_axi_dma_awaddr[29] 3.058885000 3.029282000
        clk_i m_axi_dma_awaddr[28] 2.859076000 2.768806000    clk_i m_axi_dma_awaddr[27] 2.742033000 2.678401000    clk_i m_axi_dma_awaddr[26] 2.700838000 2.702891000    clk_i m_axi_dma_awaddr[25] 3.477374000 3.358818000    clk_i m_axi_dma_awaddr[24] 2.866964000 2.811098000
        clk_i m_axi_dma_awaddr[23] 2.861589000 2.826600000    clk_i m_axi_dma_awaddr[22] 2.914987000 2.887105000    clk_i m_axi_dma_awaddr[21] 3.369701000 3.316070000    clk_i m_axi_dma_awaddr[20] 3.296661000 3.266962000    clk_i m_axi_dma_awaddr[19] 3.314736000 3.174873000
        clk_i m_axi_dma_awaddr[18] 3.125261000 3.051411000    clk_i m_axi_dma_awaddr[17] 3.224767000 3.128663000    clk_i m_axi_dma_awaddr[16] 3.128633000 3.073952000    clk_i m_axi_dma_awaddr[15] 3.088928000 3.089270000    clk_i m_axi_dma_awaddr[14] 3.439247000 3.318973000
        clk_i m_axi_dma_awaddr[13] 2.679486000 2.633695000    clk_i m_axi_dma_awaddr[12] 2.966779000 2.862674000    clk_i m_axi_dma_awaddr[11] 2.838103000 2.810407000    clk_i m_axi_dma_awaddr[10] 2.780408000 2.758591000    clk_i m_axi_dma_awaddr[9] 2.708470000 2.674035000
        clk_i m_axi_dma_awaddr[8] 2.603496000 2.549103000    clk_i m_axi_dma_awaddr[7] 2.471623000 2.432467000    clk_i m_axi_dma_awaddr[6] 2.545441000 2.500031000    clk_i m_axi_dma_awaddr[5] 2.341682000 2.319738000    clk_i m_axi_dma_awaddr[4] 2.530404000 2.481234000
        clk_i m_axi_dma_awaddr[3] 2.430645000 2.399083000    clk_i m_axi_dma_awaddr[2] 2.394546000 2.331843000    clk_i m_axi_dma_awaddr[1] 2.447161000 2.415206000    clk_i m_axi_dma_awaddr[0] 2.355752000 2.302739000    clk_i m_axi_dma_awburst[1] 2.473435000 2.432296000
        clk_i m_axi_dma_awburst[0] 2.536757000 2.487128000    clk_i m_axi_dma_awcache[3] 2.367547000 2.353465000    clk_i m_axi_dma_awcache[2] 2.541547000 2.484587000    clk_i m_axi_dma_awcache[1] 2.469432000 2.431668000    clk_i m_axi_dma_awcache[0] 2.526464000 2.479845000
        clk_i m_axi_dma_awid[0] 2.314730000 2.268990000    clk_i m_axi_dma_awlen[7] 2.451710000 2.412092000    clk_i m_axi_dma_awlen[6] 2.380815000 2.350532000    clk_i m_axi_dma_awlen[5] 2.426662000 2.395623000    clk_i m_axi_dma_awlen[4] 2.463376000 2.421793000
        clk_i m_axi_dma_awlen[3] 2.433995000 2.380473000    clk_i m_axi_dma_awlen[2] 2.645828000 2.583305000    clk_i m_axi_dma_awlen[1] 2.488888000 2.440174000    clk_i m_axi_dma_awlen[0] 2.423213000 2.388357000    clk_i m_axi_dma_awprot[2] 2.223296000 2.190117000
        clk_i m_axi_dma_awprot[1] 2.617471000 2.590981000    clk_i m_axi_dma_awprot[0] 3.357152000 3.204897000    clk_i m_axi_dma_awsize[2] 2.411066000 2.383298000    clk_i m_axi_dma_awsize[1] 2.305883000 2.290808000    clk_i m_axi_dma_awsize[0] 2.444166000 2.411807000
        clk_i m_axi_dma_wdata[31] 2.299471000 2.255829000    clk_i m_axi_dma_wdata[30] 2.280319000 2.239596000    clk_i m_axi_dma_wdata[29] 2.460070000 2.399638000    clk_i m_axi_dma_wdata[28] 2.380344000 2.327885000    clk_i m_axi_dma_wdata[27] 2.292865000 2.244876000
        clk_i m_axi_dma_wdata[26] 2.303634000 2.250762000    clk_i m_axi_dma_wdata[25] 2.305911000 2.263143000    clk_i m_axi_dma_wdata[24] 2.250801000 2.209054000    clk_i m_axi_dma_wdata[23] 2.235493000 2.204594000    clk_i m_axi_dma_wdata[22] 2.143672000 2.125143000
        clk_i m_axi_dma_wdata[21] 2.201631000 2.172802000    clk_i m_axi_dma_wdata[20] 2.094831000 2.078919000    clk_i m_axi_dma_wdata[19] 2.178311000 2.151145000    clk_i m_axi_dma_wdata[18] 2.054500000 2.043811000    clk_i m_axi_dma_wdata[17] 2.140982000 2.119496000
        clk_i m_axi_dma_wdata[16] 2.100776000 2.087954000    clk_i m_axi_dma_wdata[15] 2.000273000 1.995163000    clk_i m_axi_dma_wdata[14] 2.028676000 2.018824000    clk_i m_axi_dma_wdata[13] 1.989854000 1.986450000    clk_i m_axi_dma_wdata[12] 2.030948000 2.028193000
        clk_i m_axi_dma_wdata[11] 2.052243000 2.045943000    clk_i m_axi_dma_wdata[10] 1.999792000 1.997415000    clk_i m_axi_dma_wdata[9] 1.994112000 1.989898000    clk_i m_axi_dma_wdata[8] 1.990811000 1.987216000    clk_i m_axi_dma_wdata[7] 2.005157000 1.999357000
        clk_i m_axi_dma_wdata[6] 1.998897000 1.994032000    clk_i m_axi_dma_wdata[5] 2.039527000 2.035240000    clk_i m_axi_dma_wdata[4] 2.015059000 2.009403000    clk_i m_axi_dma_wdata[3] 1.997429000 1.995254000    clk_i m_axi_dma_wdata[2] 2.004335000 2.000897000
        clk_i m_axi_dma_wdata[1] 2.062662000 2.057822000    clk_i m_axi_dma_wdata[0] 2.020483000 2.015287000    clk_i m_axi_dma_wstrb[3] 2.053591000 2.049953000    clk_i m_axi_dma_wstrb[2] 2.035834000 2.032043000    clk_i m_axi_dma_wstrb[1] 2.086656000 2.077219000
        clk_i m_axi_dma_wstrb[0] 1.992617000 1.992237000    clk_i pmod_io_o[7] 2.401142000 2.361562000    clk_i pmod_io_o[6] 2.379145000 2.352697000    clk_i pmod_io_o[5] 2.381061000 2.354556000    clk_i pmod_io_o[4] 2.356868000 2.335499000
        clk_i pmod_io_o[3] 2.400796000 2.376470000    clk_i pmod_io_o[2] 2.597695000 2.556296000    clk_i pmod_io_o[1] 2.574852000 2.538478000    clk_i pmod_io_o[0] 2.554057000 2.513888000    clk_i pmod_io_oe_o[7] 2.421714000 2.369457000
        clk_i pmod_io_oe_o[6] 2.402441000 2.352688000    clk_i pmod_io_oe_o[5] 2.378736000 2.332310000    clk_i pmod_io_oe_o[4] 2.431030000 2.375172000    clk_i pmod_io_oe_o[3] 2.382583000 2.379117000    clk_i pmod_io_oe_o[2] 2.566366000 2.482459000
        clk_i pmod_io_oe_o[1] 2.592546000 2.535959000    clk_i pmod_io_oe_o[0] 2.570623000 2.517743000    clk_i s_axil_ctrl_bresp[1] 2.730806000 2.709752000    clk_i s_axil_ctrl_bresp[0] 2.596670000 2.589150000    clk_i s_axil_ctrl_rdata[31] 2.056880000 2.055384000
        clk_i s_axil_ctrl_rdata[30] 2.113493000 2.108793000    clk_i s_axil_ctrl_rdata[29] 2.068675000 2.064923000    clk_i s_axil_ctrl_rdata[28] 2.060497000 2.058144000    clk_i s_axil_ctrl_rdata[27] 2.053212000 2.052247000    clk_i s_axil_ctrl_rdata[26] 2.088078000 2.085581000
        clk_i s_axil_ctrl_rdata[25] 2.062935000 2.059560000    clk_i s_axil_ctrl_rdata[24] 2.088327000 2.080187000    clk_i s_axil_ctrl_rdata[23] 2.071585000 2.066485000    clk_i s_axil_ctrl_rdata[22] 2.062812000 2.060385000    clk_i s_axil_ctrl_rdata[21] 2.076232000 2.070466000
        clk_i s_axil_ctrl_rdata[20] 2.063505000 2.060868000    clk_i s_axil_ctrl_rdata[19] 2.054615000 2.052571000    clk_i s_axil_ctrl_rdata[18] 2.056262000 2.056625000    clk_i s_axil_ctrl_rdata[17] 2.081665000 2.079735000    clk_i s_axil_ctrl_rdata[16] 2.076328000 2.075608000
        clk_i s_axil_ctrl_rdata[15] 2.086218000 2.082764000    clk_i s_axil_ctrl_rdata[14] 2.086851000 2.083108000    clk_i s_axil_ctrl_rdata[13] 2.099707000 2.094942000    clk_i s_axil_ctrl_rdata[12] 2.057017000 2.057132000    clk_i s_axil_ctrl_rdata[11] 2.093546000 2.090357000
        clk_i s_axil_ctrl_rdata[10] 2.067991000 2.067808000    clk_i s_axil_ctrl_rdata[9] 2.099340000 2.095462000    clk_i s_axil_ctrl_rdata[8] 2.079914000 2.077444000    clk_i s_axil_ctrl_rdata[7] 2.068682000 2.066512000    clk_i s_axil_ctrl_rdata[6] 2.058757000 2.058220000
        clk_i s_axil_ctrl_rdata[5] 2.102495000 2.098449000    clk_i s_axil_ctrl_rdata[4] 2.078582000 2.076381000    clk_i s_axil_ctrl_rdata[3] 2.075759000 2.072301000    clk_i s_axil_ctrl_rdata[2] 2.082603000 2.078018000    clk_i s_axil_ctrl_rdata[1] 2.120481000 2.110240000
        clk_i s_axil_ctrl_rdata[0] 2.096766000 2.092516000    clk_i s_axil_ctrl_rresp[1] 2.071745000 2.068997000    clk_i s_axil_ctrl_rresp[0] 2.179294000 2.168165000    clk_i s_axil_mgr_rdata[31] 2.268852000 2.242051000    clk_i s_axil_mgr_rdata[30] 2.082000000 2.079366000
        clk_i s_axil_mgr_rdata[29] 2.163895000 2.149569000    clk_i s_axil_mgr_rdata[28] 2.163633000 2.151213000    clk_i s_axil_mgr_rdata[27] 2.150545000 2.140970000    clk_i s_axil_mgr_rdata[26] 2.100182000 2.098028000    clk_i s_axil_mgr_rdata[25] 2.151547000 2.138730000
        clk_i s_axil_mgr_rdata[24] 2.131854000 2.121165000    clk_i s_axil_mgr_rdata[23] 2.134241000 2.124351000    clk_i s_axil_mgr_rdata[22] 2.190135000 2.175272000    clk_i s_axil_mgr_rdata[21] 2.624262000 2.540908000    clk_i s_axil_mgr_rdata[20] 2.125664000 2.118150000
        clk_i s_axil_mgr_rdata[19] 2.100897000 2.096802000    clk_i s_axil_mgr_rdata[18] 2.075227000 2.075513000    clk_i s_axil_mgr_rdata[17] 2.111518000 2.106717000    clk_i s_axil_mgr_rdata[16] 2.104161000 2.098276000    clk_i s_axil_mgr_rdata[15] 2.132822000 2.125599000
        clk_i s_axil_mgr_rdata[14] 2.159293000 2.147617000    clk_i s_axil_mgr_rdata[13] 2.178477000 2.173740000    clk_i s_axil_mgr_rdata[12] 2.244970000 2.223905000    clk_i s_axil_mgr_rdata[11] 2.173140000 2.159101000    clk_i s_axil_mgr_rdata[10] 2.286949000 2.261169000
        clk_i s_axil_mgr_rdata[9] 2.156915000 2.144255000    clk_i s_axil_mgr_rdata[8] 2.256364000 2.232228000    clk_i s_axil_mgr_rdata[7] 2.194003000 2.186623000    clk_i s_axil_mgr_rdata[6] 2.194662000 2.187176000    clk_i s_axil_mgr_rdata[5] 2.164792000 2.161962000
        clk_i s_axil_mgr_rdata[4] 2.185116000 2.177930000    clk_i s_axil_mgr_rdata[3] 2.183257000 2.177087000    clk_i s_axil_mgr_rdata[2] 2.141067000 2.140641000    clk_i s_axil_mgr_rdata[1] 2.406173000 2.360710000    clk_i s_axil_mgr_rdata[0] 2.392195000 2.347843000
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
