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
    if {[llength $cell] != 1 || [get_property $cell ref_name] ne "efpga_subsystem_top"} {
        error "Expected one efpga_subsystem_top at $inst"
    }
    foreach {src pin rise_ns fall_ns} {
        clk_i efpga_cfg_led_o 3.287639000 3.202345000    clk_i efpga_fault_irq_o 2.236933000 2.439529000    clk_i m_axi_dma_arlock 1.510712000 1.489171000    clk_i m_axi_dma_arvalid 1.535485000 1.508826000    clk_i m_axi_dma_awlock 1.726773000 1.692023000
        clk_i m_axi_dma_awvalid 1.546163000 1.520784000    clk_i m_axi_dma_bready 1.693407000 1.684846000    clk_i m_axi_dma_rready 1.974531000 1.893477000    clk_i m_axi_dma_wlast 1.460403000 1.443452000    clk_i m_axi_dma_wvalid 1.502050000 1.481724000
        clk_i s_axil_ctrl_arready 2.025613000 1.817175000    clk_i s_axil_ctrl_awready 2.403285000 2.174945000    clk_i s_axil_ctrl_bvalid 2.006004000 1.937423000    clk_i s_axil_ctrl_rvalid 1.588225000 1.560078000    clk_i s_axil_ctrl_wready 2.235181000 2.048140000
        clk_i s_axil_mgr_arready 1.748289000 1.788717000    clk_i s_axil_mgr_awready 1.767060000 1.753342000    clk_i s_axil_mgr_bvalid 1.595492000 1.562245000    clk_i s_axil_mgr_rvalid 1.677983000 1.643068000    clk_i s_axil_mgr_wready 2.060191000 1.937872000
        clk_i efpga_usr_irq_o[3] 1.815702000 1.819532000    clk_i efpga_usr_irq_o[2] 1.778552000 1.807874000    clk_i efpga_usr_irq_o[1] 1.689713000 1.709951000    clk_i efpga_usr_irq_o[0] 1.730384000 1.741937000    clk_i m_axi_dma_araddr[31] 2.169561000 2.067301000
        clk_i m_axi_dma_araddr[30] 1.851979000 1.822918000    clk_i m_axi_dma_araddr[29] 2.013164000 1.945601000    clk_i m_axi_dma_araddr[28] 1.886125000 1.881594000    clk_i m_axi_dma_araddr[27] 1.842292000 1.801712000    clk_i m_axi_dma_araddr[26] 1.917942000 1.864097000
        clk_i m_axi_dma_araddr[25] 1.949568000 1.927819000    clk_i m_axi_dma_araddr[24] 1.956540000 1.901458000    clk_i m_axi_dma_araddr[23] 1.998394000 1.928393000    clk_i m_axi_dma_araddr[22] 1.845927000 1.823005000    clk_i m_axi_dma_araddr[21] 1.893941000 1.881884000
        clk_i m_axi_dma_araddr[20] 1.948802000 1.908543000    clk_i m_axi_dma_araddr[19] 1.914250000 1.863779000    clk_i m_axi_dma_araddr[18] 2.069420000 1.985730000    clk_i m_axi_dma_araddr[17] 2.049290000 1.983639000    clk_i m_axi_dma_araddr[16] 1.999315000 1.983540000
        clk_i m_axi_dma_araddr[15] 1.946894000 1.884461000    clk_i m_axi_dma_araddr[14] 2.017641000 1.954461000    clk_i m_axi_dma_araddr[13] 1.887812000 1.875338000    clk_i m_axi_dma_araddr[12] 1.817976000 1.799791000    clk_i m_axi_dma_araddr[11] 1.936823000 1.936019000
        clk_i m_axi_dma_araddr[10] 1.640773000 1.593619000    clk_i m_axi_dma_araddr[9] 1.596788000 1.555031000    clk_i m_axi_dma_araddr[8] 1.512623000 1.493452000    clk_i m_axi_dma_araddr[7] 1.593176000 1.558473000    clk_i m_axi_dma_araddr[6] 1.621837000 1.574751000
        clk_i m_axi_dma_araddr[5] 1.618068000 1.579559000    clk_i m_axi_dma_araddr[4] 1.601366000 1.559087000    clk_i m_axi_dma_araddr[3] 1.647047000 1.598961000    clk_i m_axi_dma_araddr[2] 1.612374000 1.567832000    clk_i m_axi_dma_araddr[1] 1.710684000 1.658118000
        clk_i m_axi_dma_araddr[0] 1.621053000 1.579330000    clk_i m_axi_dma_arburst[1] 1.564837000 1.528345000    clk_i m_axi_dma_arburst[0] 1.554497000 1.521563000    clk_i m_axi_dma_arcache[3] 1.442740000 1.428544000    clk_i m_axi_dma_arcache[2] 1.470206000 1.455204000
        clk_i m_axi_dma_arcache[1] 1.483675000 1.466161000    clk_i m_axi_dma_arcache[0] 1.474318000 1.458466000    clk_i m_axi_dma_arid[0] 1.532222000 1.511361000    clk_i m_axi_dma_arlen[7] 1.582898000 1.548223000    clk_i m_axi_dma_arlen[6] 1.577084000 1.543709000
        clk_i m_axi_dma_arlen[5] 1.549770000 1.519183000    clk_i m_axi_dma_arlen[4] 1.676390000 1.633976000    clk_i m_axi_dma_arlen[3] 1.567230000 1.533097000    clk_i m_axi_dma_arlen[2] 1.586166000 1.550571000    clk_i m_axi_dma_arlen[1] 1.603421000 1.570012000
        clk_i m_axi_dma_arlen[0] 1.857818000 1.788407000    clk_i m_axi_dma_arprot[2] 1.408079000 1.405211000    clk_i m_axi_dma_arprot[1] 1.804719000 1.793847000    clk_i m_axi_dma_arprot[0] 1.947562000 1.883510000    clk_i m_axi_dma_arsize[2] 1.639407000 1.594085000
        clk_i m_axi_dma_arsize[1] 1.538249000 1.508872000    clk_i m_axi_dma_arsize[0] 1.550084000 1.519219000    clk_i m_axi_dma_awaddr[31] 2.381539000 2.269460000    clk_i m_axi_dma_awaddr[30] 2.301425000 2.218480000    clk_i m_axi_dma_awaddr[29] 2.048630000 2.028324000
        clk_i m_axi_dma_awaddr[28] 1.914665000 1.847426000    clk_i m_axi_dma_awaddr[27] 1.840264000 1.796465000    clk_i m_axi_dma_awaddr[26] 1.822033000 1.825129000    clk_i m_axi_dma_awaddr[25] 2.310146000 2.230830000    clk_i m_axi_dma_awaddr[24] 1.917230000 1.880888000
        clk_i m_axi_dma_awaddr[23] 1.909528000 1.884936000    clk_i m_axi_dma_awaddr[22] 1.946227000 1.927545000    clk_i m_axi_dma_awaddr[21] 2.235692000 2.195797000    clk_i m_axi_dma_awaddr[20] 2.187939000 2.163409000    clk_i m_axi_dma_awaddr[19] 2.203948000 2.114483000
        clk_i m_axi_dma_awaddr[18] 2.080005000 2.031358000    clk_i m_axi_dma_awaddr[17] 2.143344000 2.073242000    clk_i m_axi_dma_awaddr[16] 2.093915000 2.051713000    clk_i m_axi_dma_awaddr[15] 2.067281000 2.071411000    clk_i m_axi_dma_awaddr[14] 2.283317000 2.203108000
        clk_i m_axi_dma_awaddr[13] 1.794716000 1.769804000    clk_i m_axi_dma_awaddr[12] 1.967889000 1.893184000    clk_i m_axi_dma_awaddr[11] 1.901225000 1.880878000    clk_i m_axi_dma_awaddr[10] 1.865393000 1.848715000    clk_i m_axi_dma_awaddr[9] 1.819396000 1.792789000
        clk_i m_axi_dma_awaddr[8] 1.750830000 1.706687000    clk_i m_axi_dma_awaddr[7] 1.669494000 1.638503000    clk_i m_axi_dma_awaddr[6] 1.715548000 1.678498000    clk_i m_axi_dma_awaddr[5] 1.588268000 1.570406000    clk_i m_axi_dma_awaddr[4] 1.703883000 1.666965000
        clk_i m_axi_dma_awaddr[3] 1.643850000 1.618590000    clk_i m_axi_dma_awaddr[2] 1.622034000 1.576664000    clk_i m_axi_dma_awaddr[1] 1.652649000 1.627205000    clk_i m_axi_dma_awaddr[0] 1.586569000 1.545696000    clk_i m_axi_dma_awburst[1] 1.671905000 1.639223000
        clk_i m_axi_dma_awburst[0] 1.709871000 1.671803000    clk_i m_axi_dma_awcache[3] 1.598541000 1.589762000    clk_i m_axi_dma_awcache[2] 1.715086000 1.677555000    clk_i m_axi_dma_awcache[1] 1.671645000 1.640715000    clk_i m_axi_dma_awcache[0] 1.706443000 1.670274000
        clk_i m_axi_dma_awid[0] 1.562044000 1.523162000    clk_i m_axi_dma_awlen[7] 1.661447000 1.629450000    clk_i m_axi_dma_awlen[6] 1.613737000 1.590742000    clk_i m_axi_dma_awlen[5] 1.644558000 1.619779000    clk_i m_axi_dma_awlen[4] 1.665080000 1.631529000
        clk_i m_axi_dma_awlen[3] 1.642395000 1.597935000    clk_i m_axi_dma_awlen[2] 1.779034000 1.730260000    clk_i m_axi_dma_awlen[1] 1.682512000 1.645122000    clk_i m_axi_dma_awlen[0] 1.641001000 1.612014000    clk_i m_axi_dma_awprot[2] 1.505011000 1.478801000
        clk_i m_axi_dma_awprot[1] 1.760938000 1.744051000    clk_i m_axi_dma_awprot[0] 2.231145000 2.121617000    clk_i m_axi_dma_awsize[2] 1.631482000 1.610727000    clk_i m_axi_dma_awsize[1] 1.562457000 1.552415000    clk_i m_axi_dma_awsize[0] 1.650482000 1.624923000
        clk_i m_axi_dma_wdata[31] 1.559130000 1.524765000    clk_i m_axi_dma_wdata[30] 1.543232000 1.510217000    clk_i m_axi_dma_wdata[29] 1.655191000 1.604145000    clk_i m_axi_dma_wdata[28] 1.609321000 1.566911000    clk_i m_axi_dma_wdata[27] 1.558027000 1.525285000
        clk_i m_axi_dma_wdata[26] 1.563160000 1.527043000    clk_i m_axi_dma_wdata[25] 1.555098000 1.521603000    clk_i m_axi_dma_wdata[24] 1.530463000 1.503000000    clk_i m_axi_dma_wdata[23] 1.512388000 1.486527000    clk_i m_axi_dma_wdata[22] 1.454291000 1.439250000
        clk_i m_axi_dma_wdata[21] 1.493276000 1.469449000    clk_i m_axi_dma_wdata[20] 1.423737000 1.410583000    clk_i m_axi_dma_wdata[19] 1.479048000 1.458268000    clk_i m_axi_dma_wdata[18] 1.397595000 1.390138000    clk_i m_axi_dma_wdata[17] 1.455811000 1.437952000
        clk_i m_axi_dma_wdata[16] 1.431340000 1.421698000    clk_i m_axi_dma_wdata[15] 1.361775000 1.358224000    clk_i m_axi_dma_wdata[14] 1.378997000 1.372115000    clk_i m_axi_dma_wdata[13] 1.355385000 1.353012000    clk_i m_axi_dma_wdata[12] 1.383769000 1.381884000
        clk_i m_axi_dma_wdata[11] 1.396699000 1.392293000    clk_i m_axi_dma_wdata[10] 1.364430000 1.362793000    clk_i m_axi_dma_wdata[9] 1.357922000 1.355052000    clk_i m_axi_dma_wdata[8] 1.355825000 1.353366000    clk_i m_axi_dma_wdata[7] 1.364828000 1.360835000
        clk_i m_axi_dma_wdata[6] 1.361154000 1.357757000    clk_i m_axi_dma_wdata[5] 1.388548000 1.385583000    clk_i m_axi_dma_wdata[4] 1.372291000 1.368373000    clk_i m_axi_dma_wdata[3] 1.362476000 1.360981000    clk_i m_axi_dma_wdata[2] 1.366634000 1.364283000
        clk_i m_axi_dma_wdata[1] 1.411907000 1.408543000    clk_i m_axi_dma_wdata[0] 1.378902000 1.375342000    clk_i m_axi_dma_wstrb[3] 1.406009000 1.403449000    clk_i m_axi_dma_wstrb[2] 1.386077000 1.383460000    clk_i m_axi_dma_wstrb[1] 1.425831000 1.419214000
        clk_i m_axi_dma_wstrb[0] 1.362020000 1.361817000    clk_i pmod_io_o[7] 1.627199000 1.605655000    clk_i pmod_io_o[6] 1.613840000 1.601911000    clk_i pmod_io_o[5] 1.614481000 1.601779000    clk_i pmod_io_o[4] 1.600343000 1.591462000
        clk_i pmod_io_o[3] 1.629031000 1.620874000    clk_i pmod_io_o[2] 1.750377000 1.729466000    clk_i pmod_io_o[1] 1.736466000 1.715857000    clk_i pmod_io_o[0] 1.723063000 1.700289000    clk_i pmod_io_oe_o[7] 1.642991000 1.609598000
        clk_i pmod_io_oe_o[6] 1.632497000 1.599050000    clk_i pmod_io_oe_o[5] 1.618148000 1.586155000    clk_i pmod_io_oe_o[4] 1.649576000 1.612933000    clk_i pmod_io_oe_o[3] 1.620802000 1.616927000    clk_i pmod_io_oe_o[2] 1.738209000 1.681381000
        clk_i pmod_io_oe_o[1] 1.750600000 1.713306000    clk_i pmod_io_oe_o[0] 1.737379000 1.702966000    clk_i s_axil_ctrl_bresp[1] 1.845983000 1.828957000    clk_i s_axil_ctrl_bresp[0] 1.765610000 1.762795000    clk_i s_axil_ctrl_rdata[31] 1.413000000 1.411979000
        clk_i s_axil_ctrl_rdata[30] 1.449907000 1.446600000    clk_i s_axil_ctrl_rdata[29] 1.419753000 1.417192000    clk_i s_axil_ctrl_rdata[28] 1.414838000 1.413214000    clk_i s_axil_ctrl_rdata[27] 1.410519000 1.409914000    clk_i s_axil_ctrl_rdata[26] 1.435358000 1.433654000
        clk_i s_axil_ctrl_rdata[25] 1.417434000 1.415096000    clk_i s_axil_ctrl_rdata[24] 1.432087000 1.426462000    clk_i s_axil_ctrl_rdata[23] 1.422211000 1.418632000    clk_i s_axil_ctrl_rdata[22] 1.416968000 1.415300000    clk_i s_axil_ctrl_rdata[21] 1.425331000 1.421282000
        clk_i s_axil_ctrl_rdata[20] 1.417352000 1.415573000    clk_i s_axil_ctrl_rdata[19] 1.412225000 1.410822000    clk_i s_axil_ctrl_rdata[18] 1.421113000 1.421438000    clk_i s_axil_ctrl_rdata[17] 1.437549000 1.436227000    clk_i s_axil_ctrl_rdata[16] 1.427797000 1.427349000
        clk_i s_axil_ctrl_rdata[15] 1.438498000 1.436127000    clk_i s_axil_ctrl_rdata[14] 1.438659000 1.436074000    clk_i s_axil_ctrl_rdata[13] 1.441775000 1.438409000    clk_i s_axil_ctrl_rdata[12] 1.421193000 1.421329000    clk_i s_axil_ctrl_rdata[11] 1.439179000 1.436966000
        clk_i s_axil_ctrl_rdata[10] 1.427360000 1.427299000    clk_i s_axil_ctrl_rdata[9] 1.443613000 1.440919000    clk_i s_axil_ctrl_rdata[8] 1.434445000 1.432785000    clk_i s_axil_ctrl_rdata[7] 1.427716000 1.426251000    clk_i s_axil_ctrl_rdata[6] 1.421223000 1.420919000
        clk_i s_axil_ctrl_rdata[5] 1.445878000 1.443062000    clk_i s_axil_ctrl_rdata[4] 1.433707000 1.432220000    clk_i s_axil_ctrl_rdata[3] 1.431634000 1.429231000    clk_i s_axil_ctrl_rdata[2] 1.435815000 1.432671000    clk_i s_axil_ctrl_rdata[1] 1.459375000 1.451385000
        clk_i s_axil_ctrl_rdata[0] 1.446852000 1.443903000    clk_i s_axil_ctrl_rresp[1] 1.429286000 1.427413000    clk_i s_axil_ctrl_rresp[0] 1.496843000 1.489003000    clk_i s_axil_mgr_rdata[31] 1.544710000 1.523152000    clk_i s_axil_mgr_rdata[30] 1.434371000 1.432487000
        clk_i s_axil_mgr_rdata[29] 1.478888000 1.467595000    clk_i s_axil_mgr_rdata[28] 1.478015000 1.468684000    clk_i s_axil_mgr_rdata[27] 1.469980000 1.463185000    clk_i s_axil_mgr_rdata[26] 1.444724000 1.443213000    clk_i s_axil_mgr_rdata[25] 1.471005000 1.462012000
        clk_i s_axil_mgr_rdata[24] 1.457789000 1.450288000    clk_i s_axil_mgr_rdata[23] 1.465858000 1.458908000    clk_i s_axil_mgr_rdata[22] 1.495026000 1.483248000    clk_i s_axil_mgr_rdata[21] 1.774968000 1.716247000    clk_i s_axil_mgr_rdata[20] 1.459263000 1.453988000
        clk_i s_axil_mgr_rdata[19] 1.445757000 1.442849000    clk_i s_axil_mgr_rdata[18] 1.429939000 1.430170000    clk_i s_axil_mgr_rdata[17] 1.450858000 1.447480000    clk_i s_axil_mgr_rdata[16] 1.441290000 1.437176000    clk_i s_axil_mgr_rdata[15] 1.458539000 1.453482000
        clk_i s_axil_mgr_rdata[14] 1.474607000 1.466400000    clk_i s_axil_mgr_rdata[13] 1.502116000 1.498757000    clk_i s_axil_mgr_rdata[12] 1.531820000 1.514666000    clk_i s_axil_mgr_rdata[11] 1.483809000 1.473083000    clk_i s_axil_mgr_rdata[10] 1.558499000 1.538645000
        clk_i s_axil_mgr_rdata[9] 1.472572000 1.463695000    clk_i s_axil_mgr_rdata[8] 1.536954000 1.516790000    clk_i s_axil_mgr_rdata[7] 1.511141000 1.506007000    clk_i s_axil_mgr_rdata[6] 1.511790000 1.506539000    clk_i s_axil_mgr_rdata[5] 1.493348000 1.491333000
        clk_i s_axil_mgr_rdata[4] 1.492810000 1.487805000    clk_i s_axil_mgr_rdata[3] 1.504624000 1.500309000    clk_i s_axil_mgr_rdata[2] 1.466013000 1.465747000    clk_i s_axil_mgr_rdata[1] 1.632082000 1.593874000    clk_i s_axil_mgr_rdata[0] 1.633366000 1.605482000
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
