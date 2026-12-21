###############################################################################
# Created by write_sdc
###############################################################################
current_design efpga_subsystem_top
###############################################################################
# Timing Constraints
###############################################################################
create_clock -name clk_i -period 20.0000 [get_ports {clk_i}]
set_clock_transition 0.2500 [get_clocks {clk_i}]
set_clock_uncertainty 0.1000 clk_i
set_propagated_clock [get_clocks {clk_i}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arready}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awready}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_bid[0]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_bid[1]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_bid[2]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_bid[3]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_bid[4]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_bid[5]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_bid[6]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_bid[7]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_bresp[0]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_bresp[1]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_bvalid}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[0]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[10]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[11]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[12]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[13]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[14]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[15]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[16]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[17]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[18]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[19]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[1]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[20]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[21]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[22]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[23]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[24]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[25]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[26]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[27]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[28]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[29]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[2]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[30]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[31]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[3]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[4]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[5]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[6]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[7]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[8]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rdata[9]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rid[0]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rid[1]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rid[2]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rid[3]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rid[4]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rid[5]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rid[6]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rid[7]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rlast}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rresp[0]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rresp[1]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rvalid}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wready}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {rst_efpga_connector_n_i}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {rst_efpga_fabric_n_i}]
set_input_delay 0.9440 -clock [get_clocks {clk_i}] -min -add_delay [get_ports {rst_efpga_slot_n_i[0]}]
set_input_delay 18.2750 -clock [get_clocks {clk_i}] -max -add_delay [get_ports {rst_efpga_slot_n_i[0]}]
set_input_delay 1.2290 -clock [get_clocks {clk_i}] -min -add_delay [get_ports {rst_efpga_slot_n_i[1]}]
set_input_delay 18.5920 -clock [get_clocks {clk_i}] -max -add_delay [get_ports {rst_efpga_slot_n_i[1]}]
set_input_delay 1.1410 -clock [get_clocks {clk_i}] -min -add_delay [get_ports {rst_efpga_slot_n_i[2]}]
set_input_delay 18.4570 -clock [get_clocks {clk_i}] -max -add_delay [get_ports {rst_efpga_slot_n_i[2]}]
set_input_delay 1.2850 -clock [get_clocks {clk_i}] -min -add_delay [get_ports {rst_efpga_slot_n_i[3]}]
set_input_delay 18.6260 -clock [get_clocks {clk_i}] -max -add_delay [get_ports {rst_efpga_slot_n_i[3]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[0]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[10]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[11]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[12]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[13]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[14]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[15]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[16]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[17]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[18]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[19]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[1]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[20]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[21]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[22]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[23]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[24]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[25]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[26]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[27]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[28]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[29]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[2]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[30]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[31]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[3]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[4]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[5]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[6]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[7]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[8]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_araddr[9]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_arprot[0]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_arprot[1]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_arprot[2]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_arvalid}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[0]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[10]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[11]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[12]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[13]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[14]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[15]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[16]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[17]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[18]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[19]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[1]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[20]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[21]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[22]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[23]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[24]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[25]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[26]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[27]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[28]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[29]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[2]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[30]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[31]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[3]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[4]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[5]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[6]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[7]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[8]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awaddr[9]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awprot[0]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awprot[1]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awprot[2]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awvalid}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_bready}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rready}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[0]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[10]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[11]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[12]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[13]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[14]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[15]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[16]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[17]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[18]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[19]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[1]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[20]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[21]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[22]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[23]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[24]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[25]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[26]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[27]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[28]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[29]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[2]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[30]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[31]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[3]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[4]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[5]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[6]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[7]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[8]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wdata[9]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wstrb[0]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wstrb[1]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wstrb[2]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wstrb[3]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wvalid}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[0]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[10]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[11]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[12]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[13]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[14]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[15]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[16]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[17]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[18]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[19]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[1]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[20]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[21]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[22]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[23]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[24]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[25]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[26]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[27]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[28]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[29]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[2]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[30]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[31]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[3]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[4]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[5]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[6]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[7]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[8]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_araddr[9]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_arprot[0]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_arprot[1]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_arprot[2]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_arvalid}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[0]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[10]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[11]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[12]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[13]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[14]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[15]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[16]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[17]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[18]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[19]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[1]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[20]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[21]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[22]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[23]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[24]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[25]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[26]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[27]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[28]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[29]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[2]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[30]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[31]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[3]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[4]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[5]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[6]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[7]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[8]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awaddr[9]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awprot[0]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awprot[1]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awprot[2]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awvalid}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_bready}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rready}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[0]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[10]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[11]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[12]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[13]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[14]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[15]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[16]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[17]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[18]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[19]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[1]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[20]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[21]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[22]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[23]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[24]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[25]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[26]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[27]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[28]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[29]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[2]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[30]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[31]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[3]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[4]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[5]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[6]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[7]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[8]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wdata[9]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wstrb[0]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wstrb[1]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wstrb[2]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wstrb[3]}]
set_input_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wvalid}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {efpga_cfg_led_o}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {efpga_fault_irq_o}]
set_output_delay -0.6680 -clock [get_clocks {clk_i}] -min -add_delay [get_ports {efpga_usr_irq_o[0]}]
set_output_delay 12.4950 -clock [get_clocks {clk_i}] -max -add_delay [get_ports {efpga_usr_irq_o[0]}]
set_output_delay -0.6370 -clock [get_clocks {clk_i}] -min -add_delay [get_ports {efpga_usr_irq_o[1]}]
set_output_delay 12.6060 -clock [get_clocks {clk_i}] -max -add_delay [get_ports {efpga_usr_irq_o[1]}]
set_output_delay -0.7240 -clock [get_clocks {clk_i}] -min -add_delay [get_ports {efpga_usr_irq_o[2]}]
set_output_delay 12.6150 -clock [get_clocks {clk_i}] -max -add_delay [get_ports {efpga_usr_irq_o[2]}]
set_output_delay -0.7290 -clock [get_clocks {clk_i}] -min -add_delay [get_ports {efpga_usr_irq_o[3]}]
set_output_delay 12.6290 -clock [get_clocks {clk_i}] -max -add_delay [get_ports {efpga_usr_irq_o[3]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[10]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[11]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[12]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[13]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[14]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[15]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[16]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[17]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[18]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[19]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[20]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[21]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[22]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[23]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[24]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[25]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[26]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[27]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[28]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[29]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[2]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[30]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[31]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[3]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[4]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[5]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[6]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[7]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[8]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_araddr[9]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arburst[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arburst[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arcache[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arcache[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arcache[2]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arcache[3]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arid[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arid[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arid[2]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arid[3]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arid[4]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arid[5]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arid[6]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arid[7]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arlen[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arlen[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arlen[2]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arlen[3]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arlen[4]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arlen[5]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arlen[6]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arlen[7]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arlock}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arprot[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arprot[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arprot[2]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arsize[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arsize[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arsize[2]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_arvalid}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[10]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[11]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[12]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[13]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[14]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[15]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[16]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[17]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[18]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[19]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[20]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[21]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[22]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[23]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[24]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[25]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[26]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[27]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[28]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[29]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[2]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[30]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[31]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[3]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[4]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[5]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[6]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[7]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[8]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awaddr[9]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awburst[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awburst[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awcache[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awcache[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awcache[2]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awcache[3]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awid[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awid[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awid[2]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awid[3]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awid[4]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awid[5]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awid[6]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awid[7]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awlen[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awlen[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awlen[2]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awlen[3]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awlen[4]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awlen[5]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awlen[6]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awlen[7]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awlock}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awprot[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awprot[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awprot[2]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awsize[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awsize[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awsize[2]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_awvalid}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_bready}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_rready}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[10]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[11]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[12]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[13]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[14]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[15]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[16]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[17]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[18]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[19]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[20]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[21]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[22]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[23]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[24]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[25]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[26]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[27]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[28]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[29]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[2]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[30]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[31]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[3]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[4]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[5]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[6]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[7]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[8]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wdata[9]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wlast}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wstrb[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wstrb[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wstrb[2]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wstrb[3]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {m_axi_dma_wvalid}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_arready}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_awready}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_bresp[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_bresp[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_bvalid}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[10]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[11]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[12]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[13]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[14]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[15]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[16]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[17]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[18]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[19]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[20]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[21]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[22]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[23]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[24]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[25]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[26]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[27]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[28]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[29]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[2]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[30]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[31]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[3]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[4]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[5]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[6]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[7]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[8]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rdata[9]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rresp[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rresp[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_rvalid}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_ctrl_wready}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_arready}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_awready}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_bresp[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_bresp[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_bvalid}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[10]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[11]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[12]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[13]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[14]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[15]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[16]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[17]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[18]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[19]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[20]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[21]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[22]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[23]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[24]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[25]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[26]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[27]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[28]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[29]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[2]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[30]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[31]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[3]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[4]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[5]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[6]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[7]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[8]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rdata[9]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rresp[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rresp[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_rvalid}]
set_output_delay 4.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {s_axil_mgr_wready}]
set_false_path -setup\
    -from [list [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y0_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y10_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y11_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y12_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y13_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y14_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y15_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y16_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y17_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y1_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y2_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y3_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y4_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y5_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y6_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y7_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y9_UserCLK}]]\
    -through [list [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_ADDR0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_ADDR1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_ADDR2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_ADDR3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_ADDR4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_ADDR5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_ADDR6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_ADDR7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_ADDR8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_RE}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_WADDR0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_WADDR1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_WADDR2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_WADDR3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_WADDR4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_WADDR5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_WADDR6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_WADDR7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_WADDR8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_WDATA0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_WDATA1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_WDATA2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_WDATA3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_WDATA4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_WDATA5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_WDATA6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_WDATA7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_ACT_WE}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_WEIGHT_IN0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_WEIGHT_IN1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_WEIGHT_IN2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_WEIGHT_IN3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_WEIGHT_IN4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_WEIGHT_IN5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_WEIGHT_IN6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_WEIGHT_IN7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_WEIGHT_SHIFT_EN}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_XBAR_SEL0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_XBAR_SEL1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_XBAR_SEL2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y7_NPU_XBAR_SEL3}]]
set_false_path -setup\
    -from [list [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y0_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y10_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y11_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y12_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y13_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y14_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y15_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y16_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y17_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y1_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y2_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y3_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y4_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y5_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y7_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y8_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y9_UserCLK}]]\
    -through [list [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_ADDR0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_ADDR1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_ADDR2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_ADDR3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_ADDR4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_ADDR5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_ADDR6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_ADDR7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_ADDR8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_RE}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_WADDR0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_WADDR1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_WADDR2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_WADDR3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_WADDR4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_WADDR5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_WADDR6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_WADDR7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_WADDR8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_WDATA0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_WDATA1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_WDATA2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_WDATA3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_WDATA4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_WDATA5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_WDATA6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_WDATA7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_ACT_WE}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_WEIGHT_IN0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_WEIGHT_IN1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_WEIGHT_IN2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_WEIGHT_IN3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_WEIGHT_IN4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_WEIGHT_IN5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_WEIGHT_IN6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_WEIGHT_IN7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_WEIGHT_SHIFT_EN}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_XBAR_SEL0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_XBAR_SEL1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_XBAR_SEL2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y5_NPU_XBAR_SEL3}]]
set_false_path -setup\
    -from [list [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y0_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y10_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y11_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y12_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y13_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y14_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y15_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y16_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y17_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y1_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y2_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y3_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y5_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y6_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y7_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y8_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y9_UserCLK}]]\
    -through [list [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_ADDR0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_ADDR1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_ADDR2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_ADDR3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_ADDR4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_ADDR5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_ADDR6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_ADDR7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_ADDR8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_RE}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_WADDR0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_WADDR1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_WADDR2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_WADDR3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_WADDR4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_WADDR5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_WADDR6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_WADDR7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_WADDR8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_WDATA0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_WDATA1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_WDATA2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_WDATA3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_WDATA4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_WDATA5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_WDATA6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_WDATA7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_ACT_WE}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_WEIGHT_IN0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_WEIGHT_IN1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_WEIGHT_IN2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_WEIGHT_IN3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_WEIGHT_IN4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_WEIGHT_IN5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_WEIGHT_IN6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_WEIGHT_IN7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_WEIGHT_SHIFT_EN}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_XBAR_SEL0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_XBAR_SEL1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_XBAR_SEL2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y3_NPU_XBAR_SEL3}]]
set_false_path -setup\
    -from [list [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y0_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y10_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y11_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y12_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y13_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y14_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y15_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y16_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y17_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y1_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y3_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y4_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y5_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y6_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y7_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y8_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y9_UserCLK}]]\
    -through [list [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_ADDR0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_ADDR1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_ADDR2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_ADDR3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_ADDR4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_ADDR5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_ADDR6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_ADDR7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_ADDR8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_RE}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_WADDR0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_WADDR1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_WADDR2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_WADDR3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_WADDR4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_WADDR5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_WADDR6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_WADDR7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_WADDR8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_WDATA0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_WDATA1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_WDATA2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_WDATA3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_WDATA4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_WDATA5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_WDATA6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_WDATA7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_ACT_WE}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_WEIGHT_IN0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_WEIGHT_IN1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_WEIGHT_IN2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_WEIGHT_IN3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_WEIGHT_IN4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_WEIGHT_IN5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_WEIGHT_IN6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_WEIGHT_IN7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_WEIGHT_SHIFT_EN}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_XBAR_SEL0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_XBAR_SEL1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_XBAR_SEL2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y1_NPU_XBAR_SEL3}]]
set_false_path -setup\
    -from [list [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y0_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y10_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y11_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y12_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y13_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y14_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y15_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y16_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y1_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y2_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y3_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y4_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y5_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y6_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y7_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y8_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y9_UserCLK}]]\
    -through [list [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y17_DEBUG_IN0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y17_DEBUG_IN1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y17_DEBUG_IN2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y17_DEBUG_IN3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y17_DEBUG_IN4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y17_DEBUG_IN5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y17_DEBUG_IN6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y17_DEBUG_IN7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y17_USR_IRQ}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X2Y17_DEBUG_IN0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X2Y17_DEBUG_IN1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X2Y17_DEBUG_IN2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X2Y17_DEBUG_IN3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X2Y17_DEBUG_IN4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X2Y17_DEBUG_IN5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X2Y17_DEBUG_IN6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X2Y17_DEBUG_IN7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X2Y17_USR_IRQ}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y17_DEBUG_IN0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y17_DEBUG_IN1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y17_DEBUG_IN2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y17_DEBUG_IN3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y17_DEBUG_IN4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y17_DEBUG_IN5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y17_DEBUG_IN6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y17_DEBUG_IN7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y17_USR_IRQ}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X4Y17_DEBUG_IN0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X4Y17_DEBUG_IN1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X4Y17_DEBUG_IN2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X4Y17_DEBUG_IN3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X4Y17_DEBUG_IN4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X4Y17_DEBUG_IN5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X4Y17_DEBUG_IN6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X4Y17_DEBUG_IN7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X4Y17_USR_IRQ}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_ADDR0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_ADDR1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_ADDR2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_ADDR3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_ADDR4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_ADDR5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_ADDR6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_ADDR7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_ADDR8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_RE}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_READ_BANK_SEL0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_READ_BANK_SEL1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_READ_BANK_SEL2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA10}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA11}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA12}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA13}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA14}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA15}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA16}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA17}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA18}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA19}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA20}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA21}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA22}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA23}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA24}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA25}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA26}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA27}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA28}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA29}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA30}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA31}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WDATA9}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WE0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WE1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WE2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WE3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WE4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WE5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WE6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y17_NPU_WE7}]]
set_false_path -setup\
    -from [list [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y0_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y10_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y11_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y12_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y13_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y14_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y15_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y17_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y1_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y2_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y3_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y4_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y5_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y6_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y7_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y8_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y9_UserCLK}]]\
    -through [list [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_ADDR0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_ADDR1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_ADDR2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_ADDR3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_ADDR4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_ADDR5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_ADDR6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_ADDR7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_ADDR8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_RE}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_WADDR0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_WADDR1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_WADDR2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_WADDR3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_WADDR4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_WADDR5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_WADDR6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_WADDR7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_WADDR8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_WDATA0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_WDATA1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_WDATA2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_WDATA3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_WDATA4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_WDATA5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_WDATA6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_WDATA7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_ACT_WE}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_WEIGHT_IN0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_WEIGHT_IN1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_WEIGHT_IN2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_WEIGHT_IN3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_WEIGHT_IN4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_WEIGHT_IN5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_WEIGHT_IN6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_WEIGHT_IN7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_WEIGHT_SHIFT_EN}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_XBAR_SEL0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_XBAR_SEL1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_XBAR_SEL2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y15_NPU_XBAR_SEL3}]]
set_false_path -setup\
    -from [list [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y0_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y10_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y11_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y12_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y13_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y15_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y16_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y17_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y1_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y2_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y3_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y4_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y5_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y6_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y7_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y8_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y9_UserCLK}]]\
    -through [list [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_ADDR0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_ADDR1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_ADDR2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_ADDR3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_ADDR4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_ADDR5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_ADDR6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_ADDR7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_ADDR8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_RE}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_WADDR0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_WADDR1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_WADDR2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_WADDR3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_WADDR4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_WADDR5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_WADDR6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_WADDR7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_WADDR8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_WDATA0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_WDATA1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_WDATA2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_WDATA3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_WDATA4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_WDATA5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_WDATA6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_WDATA7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_ACT_WE}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_WEIGHT_IN0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_WEIGHT_IN1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_WEIGHT_IN2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_WEIGHT_IN3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_WEIGHT_IN4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_WEIGHT_IN5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_WEIGHT_IN6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_WEIGHT_IN7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_WEIGHT_SHIFT_EN}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_XBAR_SEL0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_XBAR_SEL1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_XBAR_SEL2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y13_NPU_XBAR_SEL3}]]
set_false_path -setup\
    -from [list [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y0_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y10_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y11_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y13_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y14_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y15_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y16_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y17_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y1_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y2_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y3_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y4_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y5_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y6_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y7_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y8_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y9_UserCLK}]]\
    -through [list [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_ADDR0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_ADDR1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_ADDR2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_ADDR3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_ADDR4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_ADDR5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_ADDR6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_ADDR7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_ADDR8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_RE}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_WADDR0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_WADDR1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_WADDR2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_WADDR3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_WADDR4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_WADDR5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_WADDR6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_WADDR7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_WADDR8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_WDATA0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_WDATA1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_WDATA2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_WDATA3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_WDATA4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_WDATA5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_WDATA6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_WDATA7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_ACT_WE}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_WEIGHT_IN0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_WEIGHT_IN1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_WEIGHT_IN2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_WEIGHT_IN3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_WEIGHT_IN4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_WEIGHT_IN5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_WEIGHT_IN6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_WEIGHT_IN7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_WEIGHT_SHIFT_EN}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_XBAR_SEL0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_XBAR_SEL1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_XBAR_SEL2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y11_NPU_XBAR_SEL3}]]
set_false_path -setup\
    -from [list [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y0_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y11_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y12_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y13_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y14_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y15_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y16_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y17_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y1_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y2_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y3_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y4_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y5_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y6_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y7_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y8_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y9_UserCLK}]]\
    -through [list [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_ADDR0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_ADDR1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_ADDR2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_ADDR3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_ADDR4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_ADDR5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_ADDR6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_ADDR7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_ADDR8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_RE}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_WADDR0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_WADDR1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_WADDR2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_WADDR3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_WADDR4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_WADDR5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_WADDR6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_WADDR7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_WADDR8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_WDATA0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_WDATA1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_WDATA2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_WDATA3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_WDATA4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_WDATA5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_WDATA6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_WDATA7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_ACT_WE}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_WEIGHT_IN0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_WEIGHT_IN1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_WEIGHT_IN2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_WEIGHT_IN3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_WEIGHT_IN4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_WEIGHT_IN5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_WEIGHT_IN6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_WEIGHT_IN7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_WEIGHT_SHIFT_EN}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_XBAR_SEL0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_XBAR_SEL1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_XBAR_SEL2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X10Y9_NPU_XBAR_SEL3}]]
set_false_path -setup\
    -from [list [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y10_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y11_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y12_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y13_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y14_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y15_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y16_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y17_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y1_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y2_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y3_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y4_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y5_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y6_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y7_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y8_UserCLK}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X0Y9_UserCLK}]]\
    -through [list [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y0_PMOD_IO_O0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y0_PMOD_IO_O1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y0_PMOD_IO_O2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y0_PMOD_IO_O3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y0_PMOD_IO_O4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y0_PMOD_IO_O5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y0_PMOD_IO_O6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y0_PMOD_IO_O7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y0_PMOD_IO_OE_O0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y0_PMOD_IO_OE_O1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y0_PMOD_IO_OE_O2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y0_PMOD_IO_OE_O3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y0_PMOD_IO_OE_O4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y0_PMOD_IO_OE_O5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y0_PMOD_IO_OE_O6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X1Y0_PMOD_IO_OE_O7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_ACT_INT_FOUR_EN}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_ACT_UNSIGNED}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_ARRAY_EN}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_COMPUTE_BANK_SWAP}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_PSUM_IN_SHIFT0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_PSUM_IN_SHIFT1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_PSUM_LUT_EN}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_PSUM_RDATA_MODE0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_PSUM_RDATA_MODE1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_PSUM_SKEW_EN}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_PSUM_SYSTOLIC_EN}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_EN}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN10}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN11}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN12}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN13}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN14}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN15}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN16}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN17}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN18}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN19}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN20}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN21}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN22}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN23}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN24}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN25}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN26}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN27}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN28}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN29}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_QUANT_SHIFT_IN9}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_SWAP_WEIGHTS}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X3Y0_NPU_WEIGHT_UNSIGNED}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_ADDR0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_ADDR1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_ADDR2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_ADDR3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_ADDR4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_ADDR5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_ADDR6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_ADDR7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_ADDR8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_RE}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_READ_BANK_SEL0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_READ_BANK_SEL1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_READ_BANK_SEL2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA10}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA11}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA12}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA13}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA14}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA15}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA16}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA17}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA18}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA19}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA20}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA21}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA22}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA23}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA24}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA25}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA26}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA27}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA28}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA29}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA30}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA31}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA7}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA8}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WDATA9}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WE0}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WE1}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WE2}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WE3}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WE4}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WE5}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WE6}]\
           [get_pins {fabric_inst.eFPGA_inst/Tile_X5Y0_NPU_WE7}]]
set_false_path\
    -from [list [get_ports {efpga_cfg_rx_i}]\
           [get_ports {pmod_io_i[0]}]\
           [get_ports {pmod_io_i[1]}]\
           [get_ports {pmod_io_i[2]}]\
           [get_ports {pmod_io_i[3]}]\
           [get_ports {pmod_io_i[4]}]\
           [get_ports {pmod_io_i[5]}]\
           [get_ports {pmod_io_i[6]}]\
           [get_ports {pmod_io_i[7]}]]
set_false_path\
    -to [list [get_ports {pmod_io_o[0]}]\
           [get_ports {pmod_io_o[1]}]\
           [get_ports {pmod_io_o[2]}]\
           [get_ports {pmod_io_o[3]}]\
           [get_ports {pmod_io_o[4]}]\
           [get_ports {pmod_io_o[5]}]\
           [get_ports {pmod_io_o[6]}]\
           [get_ports {pmod_io_o[7]}]\
           [get_ports {pmod_io_oe_o[0]}]\
           [get_ports {pmod_io_oe_o[1]}]\
           [get_ports {pmod_io_oe_o[2]}]\
           [get_ports {pmod_io_oe_o[3]}]\
           [get_ports {pmod_io_oe_o[4]}]\
           [get_ports {pmod_io_oe_o[5]}]\
           [get_ports {pmod_io_oe_o[6]}]\
           [get_ports {pmod_io_oe_o[7]}]]
###############################################################################
# Environment
###############################################################################
set_load -pin_load 0.4000 [get_ports {efpga_cfg_led_o}]
set_load -pin_load 0.4000 [get_ports {efpga_fault_irq_o}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arlock}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arvalid}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awlock}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awvalid}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_bready}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_rready}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wlast}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wvalid}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_arready}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_awready}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_bvalid}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rvalid}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_wready}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_arready}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_awready}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_bvalid}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rvalid}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_wready}]
set_load -pin_load 0.4000 [get_ports {efpga_usr_irq_o[3]}]
set_load -pin_load 0.4000 [get_ports {efpga_usr_irq_o[2]}]
set_load -pin_load 0.4000 [get_ports {efpga_usr_irq_o[1]}]
set_load -pin_load 0.4000 [get_ports {efpga_usr_irq_o[0]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[31]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[30]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[29]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[28]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[27]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[26]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[25]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[24]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[23]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[22]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[21]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[20]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[19]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[18]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[17]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[16]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[15]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[14]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[13]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[12]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[11]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[10]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[9]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[8]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[7]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[6]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[5]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[4]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[3]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[2]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[1]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_araddr[0]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arburst[1]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arburst[0]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arcache[3]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arcache[2]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arcache[1]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arcache[0]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arid[7]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arid[6]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arid[5]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arid[4]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arid[3]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arid[2]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arid[1]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arid[0]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arlen[7]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arlen[6]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arlen[5]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arlen[4]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arlen[3]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arlen[2]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arlen[1]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arlen[0]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arprot[2]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arprot[1]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arprot[0]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arsize[2]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arsize[1]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_arsize[0]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[31]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[30]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[29]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[28]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[27]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[26]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[25]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[24]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[23]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[22]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[21]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[20]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[19]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[18]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[17]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[16]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[15]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[14]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[13]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[12]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[11]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[10]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[9]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[8]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[7]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[6]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[5]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[4]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[3]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[2]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[1]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awaddr[0]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awburst[1]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awburst[0]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awcache[3]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awcache[2]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awcache[1]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awcache[0]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awid[7]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awid[6]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awid[5]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awid[4]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awid[3]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awid[2]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awid[1]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awid[0]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awlen[7]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awlen[6]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awlen[5]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awlen[4]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awlen[3]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awlen[2]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awlen[1]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awlen[0]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awprot[2]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awprot[1]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awprot[0]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awsize[2]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awsize[1]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_awsize[0]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[31]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[30]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[29]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[28]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[27]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[26]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[25]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[24]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[23]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[22]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[21]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[20]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[19]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[18]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[17]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[16]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[15]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[14]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[13]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[12]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[11]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[10]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[9]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[8]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[7]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[6]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[5]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[4]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[3]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[2]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[1]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wdata[0]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wstrb[3]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wstrb[2]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wstrb[1]}]
set_load -pin_load 0.4000 [get_ports {m_axi_dma_wstrb[0]}]
set_load -pin_load 0.4000 [get_ports {pmod_io_o[7]}]
set_load -pin_load 0.4000 [get_ports {pmod_io_o[6]}]
set_load -pin_load 0.4000 [get_ports {pmod_io_o[5]}]
set_load -pin_load 0.4000 [get_ports {pmod_io_o[4]}]
set_load -pin_load 0.4000 [get_ports {pmod_io_o[3]}]
set_load -pin_load 0.4000 [get_ports {pmod_io_o[2]}]
set_load -pin_load 0.4000 [get_ports {pmod_io_o[1]}]
set_load -pin_load 0.4000 [get_ports {pmod_io_o[0]}]
set_load -pin_load 0.4000 [get_ports {pmod_io_oe_o[7]}]
set_load -pin_load 0.4000 [get_ports {pmod_io_oe_o[6]}]
set_load -pin_load 0.4000 [get_ports {pmod_io_oe_o[5]}]
set_load -pin_load 0.4000 [get_ports {pmod_io_oe_o[4]}]
set_load -pin_load 0.4000 [get_ports {pmod_io_oe_o[3]}]
set_load -pin_load 0.4000 [get_ports {pmod_io_oe_o[2]}]
set_load -pin_load 0.4000 [get_ports {pmod_io_oe_o[1]}]
set_load -pin_load 0.4000 [get_ports {pmod_io_oe_o[0]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_bresp[1]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_bresp[0]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[31]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[30]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[29]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[28]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[27]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[26]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[25]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[24]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[23]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[22]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[21]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[20]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[19]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[18]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[17]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[16]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[15]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[14]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[13]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[12]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[11]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[10]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[9]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[8]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[7]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[6]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[5]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[4]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[3]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[2]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[1]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rdata[0]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rresp[1]}]
set_load -pin_load 0.4000 [get_ports {s_axil_ctrl_rresp[0]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_bresp[1]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_bresp[0]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[31]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[30]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[29]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[28]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[27]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[26]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[25]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[24]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[23]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[22]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[21]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[20]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[19]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[18]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[17]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[16]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[15]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[14]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[13]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[12]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[11]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[10]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[9]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[8]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[7]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[6]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[5]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[4]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[3]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[2]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[1]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rdata[0]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rresp[1]}]
set_load -pin_load 0.4000 [get_ports {s_axil_mgr_rresp[0]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {efpga_cfg_rx_i}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_arready}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_awready}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_bvalid}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rlast}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rvalid}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_wready}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {rst_efpga_connector_n_i}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {rst_efpga_fabric_n_i}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_arvalid}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awvalid}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_bready}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_rready}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wvalid}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_arvalid}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awvalid}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_bready}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_rready}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wvalid}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_bid[7]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_bid[6]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_bid[5]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_bid[4]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_bid[3]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_bid[2]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_bid[1]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_bid[0]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_bresp[1]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_bresp[0]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[31]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[30]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[29]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[28]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[27]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[26]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[25]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[24]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[23]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[22]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[21]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[20]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[19]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[18]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[17]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[16]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[15]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[14]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[13]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[12]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[11]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[10]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[9]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[8]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[7]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[6]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[5]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[4]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[3]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[2]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[1]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rdata[0]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rid[7]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rid[6]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rid[5]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rid[4]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rid[3]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rid[2]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rid[1]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rid[0]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rresp[1]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {m_axi_dma_rresp[0]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {pmod_io_i[7]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {pmod_io_i[6]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {pmod_io_i[5]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {pmod_io_i[4]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {pmod_io_i[3]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {pmod_io_i[2]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {pmod_io_i[1]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {pmod_io_i[0]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {rst_efpga_slot_n_i[3]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {rst_efpga_slot_n_i[2]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {rst_efpga_slot_n_i[1]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {rst_efpga_slot_n_i[0]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[31]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[30]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[29]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[28]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[27]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[26]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[25]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[24]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[23]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[22]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[21]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[20]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[19]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[18]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[17]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[16]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[15]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[14]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[13]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[12]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[11]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[10]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[9]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[8]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[7]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[6]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[5]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[4]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[3]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[2]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[1]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_araddr[0]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_arprot[2]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_arprot[1]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_arprot[0]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[31]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[30]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[29]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[28]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[27]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[26]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[25]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[24]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[23]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[22]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[21]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[20]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[19]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[18]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[17]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[16]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[15]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[14]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[13]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[12]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[11]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[10]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[9]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[8]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[7]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[6]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[5]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[4]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[3]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[2]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[1]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awaddr[0]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awprot[2]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awprot[1]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_awprot[0]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[31]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[30]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[29]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[28]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[27]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[26]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[25]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[24]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[23]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[22]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[21]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[20]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[19]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[18]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[17]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[16]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[15]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[14]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[13]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[12]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[11]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[10]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[9]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[8]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[7]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[6]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[5]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[4]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[3]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[2]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[1]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wdata[0]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wstrb[3]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wstrb[2]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wstrb[1]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_ctrl_wstrb[0]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[31]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[30]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[29]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[28]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[27]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[26]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[25]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[24]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[23]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[22]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[21]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[20]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[19]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[18]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[17]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[16]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[15]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[14]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[13]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[12]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[11]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[10]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[9]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[8]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[7]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[6]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[5]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[4]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[3]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[2]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[1]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_araddr[0]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_arprot[2]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_arprot[1]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_arprot[0]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[31]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[30]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[29]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[28]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[27]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[26]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[25]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[24]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[23]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[22]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[21]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[20]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[19]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[18]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[17]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[16]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[15]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[14]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[13]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[12]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[11]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[10]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[9]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[8]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[7]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[6]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[5]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[4]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[3]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[2]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[1]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awaddr[0]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awprot[2]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awprot[1]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_awprot[0]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[31]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[30]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[29]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[28]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[27]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[26]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[25]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[24]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[23]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[22]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[21]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[20]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[19]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[18]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[17]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[16]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[15]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[14]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[13]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[12]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[11]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[10]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[9]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[8]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[7]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[6]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[5]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[4]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[3]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[2]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[1]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wdata[0]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wstrb[3]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wstrb[2]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wstrb[1]}]
set_driving_cell -lib_cell sg13cmos5l_buf_4 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {s_axil_mgr_wstrb[0]}]
set_input_transition 0.2500 [get_ports {clk_i}]
###############################################################################
# Design Rules
###############################################################################
set_max_transition 0.8000 [current_design]
set_max_fanout 16.0000 [current_design]
