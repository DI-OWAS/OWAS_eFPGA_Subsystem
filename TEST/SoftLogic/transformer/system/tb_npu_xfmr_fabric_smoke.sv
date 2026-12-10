`timescale 1ns / 1ps

module tb_npu_xfmr_fabric_smoke;

    parameter bit    FABRIC_SIM    = 1'b1;
    parameter string BITSTREAM_HEX = "transformer.hex";
    parameter int    WEIGHT_SPLIT  = 8;

    localparam int S_COUNT      = 2;
    localparam int M_COUNT      = 3;
    localparam int AXI_ID_WIDTH = 8;
    localparam int M_ID_WIDTH   = AXI_ID_WIDTH;
    localparam int RAM_ADDR_W   = 16;

    localparam logic [31:0] RAM_BASE_ADDR  = 32'h0000_0000;
    localparam logic [31:0] MGR_BASE_ADDR  = 32'h1000_0000;
    localparam logic [31:0] CTRL_BASE_ADDR = 32'h2000_0000;

    localparam logic [M_COUNT*32-1:0] CROSSBAR_BASE_ADDRS  = {CTRL_BASE_ADDR, MGR_BASE_ADDR, RAM_BASE_ADDR};
    localparam logic [M_COUNT*32-1:0] CROSSBAR_ADDR_WIDTHS = {32'd18, 32'd18, 32'(RAM_ADDR_W)};

    // Transformer CSR offsets
    localparam logic [31:0] REG_CTRL        = 32'h0000_0000;
    localparam logic [31:0] REG_DIM_MN      = 32'h0000_0004;
    localparam logic [31:0] REG_DIM_KTILE   = 32'h0000_0008;
    localparam logic [31:0] REG_ACT_BASE    = 32'h0000_000C;
    localparam logic [31:0] REG_WEIGHT_BASE = 32'h0000_0010;
    localparam logic [31:0] REG_OUT_BASE    = 32'h0000_0014;
    localparam logic [31:0] REG_BIAS_BASE   = 32'h0000_0018;
    localparam logic [31:0] REG_QUANT_BASE  = 32'h0000_001C;
    localparam logic [31:0] REG_LUT_BASE    = 32'h0000_0020;

    // Single-tile 8x16x8 GEMM buffers inside 64 KB system RAM
    localparam int M_DIM = 8;
    localparam int K_DIM = 16;
    localparam int N_DIM = 8;

    localparam logic [31:0] ACT_BASE      = 32'h0000_0000;
    localparam logic [31:0] WEIGHT_BASE   = 32'h0000_1000;
    localparam logic [31:0] BIAS_BASE     = 32'h0000_2000;
    localparam logic [31:0] QUANT_BASE    = 32'h0000_2100;
    localparam logic [31:0] LUT_BASE      = 32'h0000_2200;
    localparam logic [31:0] OUT_LIN_BASE  = 32'h0000_3000;
    localparam logic [31:0] OUT_LUT_BASE  = 32'h0000_3400;

    logic clk, rst_n;
    wire  rst = ~rst_n;

    initial clk = 1'b0;
    always #5 clk = ~clk;

    logic [AXI_ID_WIDTH-1:0] tb_axi_awid, tb_axi_arid;
    logic [31:0]             tb_axi_awaddr, tb_axi_wdata, tb_axi_araddr;
    logic [7:0]              tb_axi_awlen, tb_axi_arlen;
    logic [2:0]              tb_axi_awsize, tb_axi_awprot, tb_axi_arsize, tb_axi_arprot;
    logic [1:0]              tb_axi_awburst, tb_axi_arburst;
    logic                    tb_axi_awlock, tb_axi_arlock;
    logic [3:0]              tb_axi_awcache, tb_axi_wstrb, tb_axi_arcache;
    logic                    tb_axi_awvalid, tb_axi_wlast, tb_axi_wvalid, tb_axi_bready;
    logic                    tb_axi_arvalid, tb_axi_rready;
    wire                     tb_axi_awready, tb_axi_wready, tb_axi_bvalid, tb_axi_arready, tb_axi_rlast, tb_axi_rvalid;
    wire  [AXI_ID_WIDTH-1:0] tb_axi_bid, tb_axi_rid;
    wire  [1:0]              tb_axi_bresp, tb_axi_rresp;
    wire  [31:0]             tb_axi_rdata;

    wire [AXI_ID_WIDTH-1:0] dma_axi_awid, dma_axi_bid, dma_axi_arid, dma_axi_rid;
    wire [31:0]             dma_axi_awaddr, dma_axi_wdata, dma_axi_araddr, dma_axi_rdata;
    wire [7:0]              dma_axi_awlen, dma_axi_arlen;
    wire [2:0]              dma_axi_awsize, dma_axi_awprot, dma_axi_arsize, dma_axi_arprot;
    wire [1:0]              dma_axi_awburst, dma_axi_bresp, dma_axi_arburst, dma_axi_rresp;
    wire                    dma_axi_awlock, dma_axi_arlock;
    wire [3:0]              dma_axi_awcache, dma_axi_wstrb, dma_axi_arcache;
    wire                    dma_axi_awvalid, dma_axi_awready, dma_axi_wlast, dma_axi_wvalid, dma_axi_wready;
    wire                    dma_axi_bvalid, dma_axi_bready, dma_axi_arvalid, dma_axi_arready, dma_axi_rlast, dma_axi_rvalid, dma_axi_rready;

    wire [M_COUNT*M_ID_WIDTH-1:0] m_axi_awid, m_axi_bid, m_axi_arid, m_axi_rid;
    wire [M_COUNT*32-1:0]         m_axi_awaddr, m_axi_wdata, m_axi_araddr, m_axi_rdata;
    wire [M_COUNT*8-1:0]          m_axi_awlen, m_axi_arlen;
    wire [M_COUNT*3-1:0]          m_axi_awsize, m_axi_awprot, m_axi_arsize, m_axi_arprot;
    wire [M_COUNT*2-1:0]          m_axi_awburst, m_axi_bresp, m_axi_arburst, m_axi_rresp;
    wire [M_COUNT-1:0]            m_axi_awlock, m_axi_arlock;
    wire [M_COUNT*4-1:0]          m_axi_awcache, m_axi_wstrb, m_axi_arcache;
    wire [M_COUNT-1:0]            m_axi_awvalid, m_axi_awready, m_axi_wlast, m_axi_wvalid, m_axi_wready;
    wire [M_COUNT-1:0]            m_axi_bvalid, m_axi_bready, m_axi_arvalid, m_axi_arready, m_axi_rlast, m_axi_rvalid, m_axi_rready;

    axi_interconnect #(
        .S_COUNT(S_COUNT), .M_COUNT(M_COUNT), .DATA_WIDTH(32), .ADDR_WIDTH(32),
        .ID_WIDTH(AXI_ID_WIDTH), .M_REGIONS(1),
        .M_BASE_ADDR(CROSSBAR_BASE_ADDRS), .M_ADDR_WIDTH(CROSSBAR_ADDR_WIDTHS),
        .M_CONNECT_READ({M_COUNT{{S_COUNT{1'b1}}}}), .M_CONNECT_WRITE({M_COUNT{{S_COUNT{1'b1}}}})
    ) u_axi_interconnect (
        .clk(clk), .rst(rst),
        .s_axi_awid({dma_axi_awid, tb_axi_awid}), .s_axi_awaddr({dma_axi_awaddr, tb_axi_awaddr}),
        .s_axi_awlen({dma_axi_awlen, tb_axi_awlen}), .s_axi_awsize({dma_axi_awsize, tb_axi_awsize}),
        .s_axi_awburst({dma_axi_awburst, tb_axi_awburst}), .s_axi_awlock({dma_axi_awlock, tb_axi_awlock}),
        .s_axi_awcache({dma_axi_awcache, tb_axi_awcache}), .s_axi_awprot({dma_axi_awprot, tb_axi_awprot}),
        .s_axi_awqos({S_COUNT{4'd0}}), .s_axi_awuser({S_COUNT{1'b0}}),
        .s_axi_awvalid({dma_axi_awvalid, tb_axi_awvalid}), .s_axi_awready({dma_axi_awready, tb_axi_awready}),
        .s_axi_wdata({dma_axi_wdata, tb_axi_wdata}), .s_axi_wstrb({dma_axi_wstrb, tb_axi_wstrb}),
        .s_axi_wlast({dma_axi_wlast, tb_axi_wlast}), .s_axi_wuser({S_COUNT{1'b0}}),
        .s_axi_wvalid({dma_axi_wvalid, tb_axi_wvalid}), .s_axi_wready({dma_axi_wready, tb_axi_wready}),
        .s_axi_bid({dma_axi_bid, tb_axi_bid}), .s_axi_bresp({dma_axi_bresp, tb_axi_bresp}), .s_axi_buser(),
        .s_axi_bvalid({dma_axi_bvalid, tb_axi_bvalid}), .s_axi_bready({dma_axi_bready, tb_axi_bready}),
        .s_axi_arid({dma_axi_arid, tb_axi_arid}), .s_axi_araddr({dma_axi_araddr, tb_axi_araddr}),
        .s_axi_arlen({dma_axi_arlen, tb_axi_arlen}), .s_axi_arsize({dma_axi_arsize, tb_axi_arsize}),
        .s_axi_arburst({dma_axi_arburst, tb_axi_arburst}), .s_axi_arlock({dma_axi_arlock, tb_axi_arlock}),
        .s_axi_arcache({dma_axi_arcache, tb_axi_arcache}), .s_axi_arprot({dma_axi_arprot, tb_axi_arprot}),
        .s_axi_arqos({S_COUNT{4'd0}}), .s_axi_aruser({S_COUNT{1'b0}}),
        .s_axi_arvalid({dma_axi_arvalid, tb_axi_arvalid}), .s_axi_arready({dma_axi_arready, tb_axi_arready}),
        .s_axi_rid({dma_axi_rid, tb_axi_rid}), .s_axi_rdata({dma_axi_rdata, tb_axi_rdata}),
        .s_axi_rresp({dma_axi_rresp, tb_axi_rresp}), .s_axi_rlast({dma_axi_rlast, tb_axi_rlast}), .s_axi_ruser(),
        .s_axi_rvalid({dma_axi_rvalid, tb_axi_rvalid}), .s_axi_rready({dma_axi_rready, tb_axi_rready}),
        .m_axi_awid(m_axi_awid), .m_axi_awaddr(m_axi_awaddr), .m_axi_awlen(m_axi_awlen),
        .m_axi_awsize(m_axi_awsize), .m_axi_awburst(m_axi_awburst), .m_axi_awlock(m_axi_awlock),
        .m_axi_awcache(m_axi_awcache), .m_axi_awprot(m_axi_awprot), .m_axi_awqos(), .m_axi_awregion(), .m_axi_awuser(),
        .m_axi_awvalid(m_axi_awvalid), .m_axi_awready(m_axi_awready),
        .m_axi_wdata(m_axi_wdata), .m_axi_wstrb(m_axi_wstrb), .m_axi_wlast(m_axi_wlast), .m_axi_wuser(),
        .m_axi_wvalid(m_axi_wvalid), .m_axi_wready(m_axi_wready),
        .m_axi_bid(m_axi_bid), .m_axi_bresp(m_axi_bresp), .m_axi_buser({M_COUNT{1'b0}}),
        .m_axi_bvalid(m_axi_bvalid), .m_axi_bready(m_axi_bready),
        .m_axi_arid(m_axi_arid), .m_axi_araddr(m_axi_araddr), .m_axi_arlen(m_axi_arlen),
        .m_axi_arsize(m_axi_arsize), .m_axi_arburst(m_axi_arburst), .m_axi_arlock(m_axi_arlock),
        .m_axi_arcache(m_axi_arcache), .m_axi_arprot(m_axi_arprot), .m_axi_arqos(), .m_axi_arregion(), .m_axi_aruser(),
        .m_axi_arvalid(m_axi_arvalid), .m_axi_arready(m_axi_arready),
        .m_axi_rid(m_axi_rid), .m_axi_rdata(m_axi_rdata), .m_axi_rresp(m_axi_rresp),
        .m_axi_rlast(m_axi_rlast), .m_axi_ruser({M_COUNT{1'b0}}),
        .m_axi_rvalid(m_axi_rvalid), .m_axi_rready(m_axi_rready)
    );

    axi_ram #(.DATA_WIDTH(32), .ADDR_WIDTH(RAM_ADDR_W), .ID_WIDTH(M_ID_WIDTH), .PIPELINE_OUTPUT(0)) u_sys_ram (
        .clk(clk), .rst(rst),
        .s_axi_awid(m_axi_awid[0*M_ID_WIDTH +: M_ID_WIDTH]), .s_axi_awaddr(m_axi_awaddr[0*32 +: RAM_ADDR_W]),
        .s_axi_awlen(m_axi_awlen[0*8 +: 8]), .s_axi_awsize(m_axi_awsize[0*3 +: 3]),
        .s_axi_awburst(m_axi_awburst[0*2 +: 2]), .s_axi_awlock(m_axi_awlock[0]),
        .s_axi_awcache(m_axi_awcache[0*4 +: 4]), .s_axi_awprot(m_axi_awprot[0*3 +: 3]),
        .s_axi_awvalid(m_axi_awvalid[0]), .s_axi_awready(m_axi_awready[0]),
        .s_axi_wdata(m_axi_wdata[0*32 +: 32]), .s_axi_wstrb(m_axi_wstrb[0*4 +: 4]),
        .s_axi_wlast(m_axi_wlast[0]), .s_axi_wvalid(m_axi_wvalid[0]), .s_axi_wready(m_axi_wready[0]),
        .s_axi_bid(m_axi_bid[0*M_ID_WIDTH +: M_ID_WIDTH]), .s_axi_bresp(m_axi_bresp[0*2 +: 2]),
        .s_axi_bvalid(m_axi_bvalid[0]), .s_axi_bready(m_axi_bready[0]),
        .s_axi_arid(m_axi_arid[0*M_ID_WIDTH +: M_ID_WIDTH]), .s_axi_araddr(m_axi_araddr[0*32 +: RAM_ADDR_W]),
        .s_axi_arlen(m_axi_arlen[0*8 +: 8]), .s_axi_arsize(m_axi_arsize[0*3 +: 3]),
        .s_axi_arburst(m_axi_arburst[0*2 +: 2]), .s_axi_arlock(m_axi_arlock[0]),
        .s_axi_arcache(m_axi_arcache[0*4 +: 4]), .s_axi_arprot(m_axi_arprot[0*3 +: 3]),
        .s_axi_arvalid(m_axi_arvalid[0]), .s_axi_arready(m_axi_arready[0]),
        .s_axi_rid(m_axi_rid[0*M_ID_WIDTH +: M_ID_WIDTH]), .s_axi_rdata(m_axi_rdata[0*32 +: 32]),
        .s_axi_rresp(m_axi_rresp[0*2 +: 2]), .s_axi_rlast(m_axi_rlast[0]),
        .s_axi_rvalid(m_axi_rvalid[0]), .s_axi_rready(m_axi_rready[0])
    );

    wire [31:0] axil_mgr_awaddr, axil_mgr_wdata, axil_mgr_araddr, axil_mgr_rdata;
    wire [2:0]  axil_mgr_awprot, axil_mgr_arprot;
    wire [3:0]  axil_mgr_wstrb;
    wire [1:0]  axil_mgr_bresp, axil_mgr_rresp;
    wire        axil_mgr_awvalid, axil_mgr_awready, axil_mgr_wvalid, axil_mgr_wready, axil_mgr_bvalid, axil_mgr_bready;
    wire        axil_mgr_arvalid, axil_mgr_arready, axil_mgr_rvalid, axil_mgr_rready;

    wire [31:0] axil_ctrl_awaddr, axil_ctrl_wdata, axil_ctrl_araddr, axil_ctrl_rdata;
    wire [2:0]  axil_ctrl_awprot, axil_ctrl_arprot;
    wire [3:0]  axil_ctrl_wstrb;
    wire [1:0]  axil_ctrl_bresp, axil_ctrl_rresp;
    wire        axil_ctrl_awvalid, axil_ctrl_awready, axil_ctrl_wvalid, axil_ctrl_wready, axil_ctrl_bvalid, axil_ctrl_bready;
    wire        axil_ctrl_arvalid, axil_ctrl_arready, axil_ctrl_rvalid, axil_ctrl_rready;

    axi_axil_adapter #(.ADDR_WIDTH(32), .AXI_DATA_WIDTH(32), .AXIL_DATA_WIDTH(32), .AXI_ID_WIDTH(M_ID_WIDTH)) u_mgr_bridge (
        .clk(clk), .rst(rst),
        .s_axi_awid(m_axi_awid[1*M_ID_WIDTH +: M_ID_WIDTH]), .s_axi_awaddr(m_axi_awaddr[1*32 +: 32]),
        .s_axi_awlen(m_axi_awlen[1*8 +: 8]), .s_axi_awsize(m_axi_awsize[1*3 +: 3]),
        .s_axi_awburst(m_axi_awburst[1*2 +: 2]), .s_axi_awlock(m_axi_awlock[1]),
        .s_axi_awcache(m_axi_awcache[1*4 +: 4]), .s_axi_awprot(m_axi_awprot[1*3 +: 3]),
        .s_axi_awvalid(m_axi_awvalid[1]), .s_axi_awready(m_axi_awready[1]),
        .s_axi_wdata(m_axi_wdata[1*32 +: 32]), .s_axi_wstrb(m_axi_wstrb[1*4 +: 4]),
        .s_axi_wlast(m_axi_wlast[1]), .s_axi_wvalid(m_axi_wvalid[1]), .s_axi_wready(m_axi_wready[1]),
        .s_axi_bid(m_axi_bid[1*M_ID_WIDTH +: M_ID_WIDTH]), .s_axi_bresp(m_axi_bresp[1*2 +: 2]),
        .s_axi_bvalid(m_axi_bvalid[1]), .s_axi_bready(m_axi_bready[1]),
        .s_axi_arid(m_axi_arid[1*M_ID_WIDTH +: M_ID_WIDTH]), .s_axi_araddr(m_axi_araddr[1*32 +: 32]),
        .s_axi_arlen(m_axi_arlen[1*8 +: 8]), .s_axi_arsize(m_axi_arsize[1*3 +: 3]),
        .s_axi_arburst(m_axi_arburst[1*2 +: 2]), .s_axi_arlock(m_axi_arlock[1]),
        .s_axi_arcache(m_axi_arcache[1*4 +: 4]), .s_axi_arprot(m_axi_arprot[1*3 +: 3]),
        .s_axi_arvalid(m_axi_arvalid[1]), .s_axi_arready(m_axi_arready[1]),
        .s_axi_rid(m_axi_rid[1*M_ID_WIDTH +: M_ID_WIDTH]), .s_axi_rdata(m_axi_rdata[1*32 +: 32]),
        .s_axi_rresp(m_axi_rresp[1*2 +: 2]), .s_axi_rlast(m_axi_rlast[1]),
        .s_axi_rvalid(m_axi_rvalid[1]), .s_axi_rready(m_axi_rready[1]),
        .m_axil_awaddr(axil_mgr_awaddr), .m_axil_awprot(axil_mgr_awprot), .m_axil_awvalid(axil_mgr_awvalid), .m_axil_awready(axil_mgr_awready),
        .m_axil_wdata(axil_mgr_wdata), .m_axil_wstrb(axil_mgr_wstrb), .m_axil_wvalid(axil_mgr_wvalid), .m_axil_wready(axil_mgr_wready),
        .m_axil_bresp(axil_mgr_bresp), .m_axil_bvalid(axil_mgr_bvalid), .m_axil_bready(axil_mgr_bready),
        .m_axil_araddr(axil_mgr_araddr), .m_axil_arprot(axil_mgr_arprot), .m_axil_arvalid(axil_mgr_arvalid), .m_axil_arready(axil_mgr_arready),
        .m_axil_rdata(axil_mgr_rdata), .m_axil_rresp(axil_mgr_rresp), .m_axil_rvalid(axil_mgr_rvalid), .m_axil_rready(axil_mgr_rready)
    );

    axi_axil_adapter #(.ADDR_WIDTH(32), .AXI_DATA_WIDTH(32), .AXIL_DATA_WIDTH(32), .AXI_ID_WIDTH(M_ID_WIDTH)) u_ctrl_bridge (
        .clk(clk), .rst(rst),
        .s_axi_awid(m_axi_awid[2*M_ID_WIDTH +: M_ID_WIDTH]), .s_axi_awaddr(m_axi_awaddr[2*32 +: 32]),
        .s_axi_awlen(m_axi_awlen[2*8 +: 8]), .s_axi_awsize(m_axi_awsize[2*3 +: 3]),
        .s_axi_awburst(m_axi_awburst[2*2 +: 2]), .s_axi_awlock(m_axi_awlock[2]),
        .s_axi_awcache(m_axi_awcache[2*4 +: 4]), .s_axi_awprot(m_axi_awprot[2*3 +: 3]),
        .s_axi_awvalid(m_axi_awvalid[2]), .s_axi_awready(m_axi_awready[2]),
        .s_axi_wdata(m_axi_wdata[2*32 +: 32]), .s_axi_wstrb(m_axi_wstrb[2*4 +: 4]),
        .s_axi_wlast(m_axi_wlast[2]), .s_axi_wvalid(m_axi_wvalid[2]), .s_axi_wready(m_axi_wready[2]),
        .s_axi_bid(m_axi_bid[2*M_ID_WIDTH +: M_ID_WIDTH]), .s_axi_bresp(m_axi_bresp[2*2 +: 2]),
        .s_axi_bvalid(m_axi_bvalid[2]), .s_axi_bready(m_axi_bready[2]),
        .s_axi_arid(m_axi_arid[2*M_ID_WIDTH +: M_ID_WIDTH]), .s_axi_araddr(m_axi_araddr[2*32 +: 32]),
        .s_axi_arlen(m_axi_arlen[2*8 +: 8]), .s_axi_arsize(m_axi_arsize[2*3 +: 3]),
        .s_axi_arburst(m_axi_arburst[2*2 +: 2]), .s_axi_arlock(m_axi_arlock[2]),
        .s_axi_arcache(m_axi_arcache[2*4 +: 4]), .s_axi_arprot(m_axi_arprot[2*3 +: 3]),
        .s_axi_arvalid(m_axi_arvalid[2]), .s_axi_arready(m_axi_arready[2]),
        .s_axi_rid(m_axi_rid[2*M_ID_WIDTH +: M_ID_WIDTH]), .s_axi_rdata(m_axi_rdata[2*32 +: 32]),
        .s_axi_rresp(m_axi_rresp[2*2 +: 2]), .s_axi_rlast(m_axi_rlast[2]),
        .s_axi_rvalid(m_axi_rvalid[2]), .s_axi_rready(m_axi_rready[2]),
        .m_axil_awaddr(axil_ctrl_awaddr), .m_axil_awprot(axil_ctrl_awprot), .m_axil_awvalid(axil_ctrl_awvalid), .m_axil_awready(axil_ctrl_awready),
        .m_axil_wdata(axil_ctrl_wdata), .m_axil_wstrb(axil_ctrl_wstrb), .m_axil_wvalid(axil_ctrl_wvalid), .m_axil_wready(axil_ctrl_wready),
        .m_axil_bresp(axil_ctrl_bresp), .m_axil_bvalid(axil_ctrl_bvalid), .m_axil_bready(axil_ctrl_bready),
        .m_axil_araddr(axil_ctrl_araddr), .m_axil_arprot(axil_ctrl_arprot), .m_axil_arvalid(axil_ctrl_arvalid), .m_axil_arready(axil_ctrl_arready),
        .m_axil_rdata(axil_ctrl_rdata), .m_axil_rresp(axil_ctrl_rresp), .m_axil_rvalid(axil_ctrl_rvalid), .m_axil_rready(axil_ctrl_rready)
    );

    wire [3:0] soc_usr_irq;
    wire       soc_fault_irq;

    efpga_subsystem_top #(.NUM_SLOTS(1), .AXI_ID_WIDTH(AXI_ID_WIDTH), .WEIGHT_SPLIT(WEIGHT_SPLIT)) u_efpga_subsystem (
        .clk_i(clk), .rst_efpga_connector_n_i(rst_n), .rst_efpga_connector_i(rst),
        .rst_efpga_fabric_n_i(rst_n), .rst_efpga_slot_n_i({4{rst_n}}), .rst_efpga_npu_n_i(rst_n),
        .s_axil_mgr_awaddr(axil_mgr_awaddr), .s_axil_mgr_awprot(axil_mgr_awprot), .s_axil_mgr_awvalid(axil_mgr_awvalid), .s_axil_mgr_awready(axil_mgr_awready),
        .s_axil_mgr_wdata(axil_mgr_wdata), .s_axil_mgr_wstrb(axil_mgr_wstrb), .s_axil_mgr_wvalid(axil_mgr_wvalid), .s_axil_mgr_wready(axil_mgr_wready),
        .s_axil_mgr_bresp(axil_mgr_bresp), .s_axil_mgr_bvalid(axil_mgr_bvalid), .s_axil_mgr_bready(axil_mgr_bready),
        .s_axil_mgr_araddr(axil_mgr_araddr), .s_axil_mgr_arprot(axil_mgr_arprot), .s_axil_mgr_arvalid(axil_mgr_arvalid), .s_axil_mgr_arready(axil_mgr_arready),
        .s_axil_mgr_rdata(axil_mgr_rdata), .s_axil_mgr_rresp(axil_mgr_rresp), .s_axil_mgr_rvalid(axil_mgr_rvalid), .s_axil_mgr_rready(axil_mgr_rready),
        .s_axil_ctrl_awaddr(axil_ctrl_awaddr), .s_axil_ctrl_awprot(axil_ctrl_awprot), .s_axil_ctrl_awvalid(axil_ctrl_awvalid), .s_axil_ctrl_awready(axil_ctrl_awready),
        .s_axil_ctrl_wdata(axil_ctrl_wdata), .s_axil_ctrl_wstrb(axil_ctrl_wstrb), .s_axil_ctrl_wvalid(axil_ctrl_wvalid), .s_axil_ctrl_wready(axil_ctrl_wready),
        .s_axil_ctrl_bresp(axil_ctrl_bresp), .s_axil_ctrl_bvalid(axil_ctrl_bvalid), .s_axil_ctrl_bready(axil_ctrl_bready),
        .s_axil_ctrl_araddr(axil_ctrl_araddr), .s_axil_ctrl_arprot(axil_ctrl_arprot), .s_axil_ctrl_arvalid(axil_ctrl_arvalid), .s_axil_ctrl_arready(axil_ctrl_arready),
        .s_axil_ctrl_rdata(axil_ctrl_rdata), .s_axil_ctrl_rresp(axil_ctrl_rresp), .s_axil_ctrl_rvalid(axil_ctrl_rvalid), .s_axil_ctrl_rready(axil_ctrl_rready),
        .m_axi_dma_awid(dma_axi_awid), .m_axi_dma_awaddr(dma_axi_awaddr), .m_axi_dma_awlen(dma_axi_awlen),
        .m_axi_dma_awsize(dma_axi_awsize), .m_axi_dma_awburst(dma_axi_awburst), .m_axi_dma_awlock(dma_axi_awlock),
        .m_axi_dma_awcache(dma_axi_awcache), .m_axi_dma_awprot(dma_axi_awprot), .m_axi_dma_awvalid(dma_axi_awvalid), .m_axi_dma_awready(dma_axi_awready),
        .m_axi_dma_wdata(dma_axi_wdata), .m_axi_dma_wstrb(dma_axi_wstrb), .m_axi_dma_wlast(dma_axi_wlast), .m_axi_dma_wvalid(dma_axi_wvalid), .m_axi_dma_wready(dma_axi_wready),
        .m_axi_dma_bid(dma_axi_bid), .m_axi_dma_bresp(dma_axi_bresp), .m_axi_dma_bvalid(dma_axi_bvalid), .m_axi_dma_bready(dma_axi_bready),
        .m_axi_dma_arid(dma_axi_arid), .m_axi_dma_araddr(dma_axi_araddr), .m_axi_dma_arlen(dma_axi_arlen),
        .m_axi_dma_arsize(dma_axi_arsize), .m_axi_dma_arburst(dma_axi_arburst), .m_axi_dma_arlock(dma_axi_arlock),
        .m_axi_dma_arcache(dma_axi_arcache), .m_axi_dma_arprot(dma_axi_arprot), .m_axi_dma_arvalid(dma_axi_arvalid), .m_axi_dma_arready(dma_axi_arready),
        .m_axi_dma_rid(dma_axi_rid), .m_axi_dma_rdata(dma_axi_rdata), .m_axi_dma_rresp(dma_axi_rresp), .m_axi_dma_rlast(dma_axi_rlast),
        .m_axi_dma_rvalid(dma_axi_rvalid), .m_axi_dma_rready(dma_axi_rready),
        .pmod_io_i(8'h00), .pmod_io_o(), .pmod_io_oe_o(),
        .efpga_cfg_sclk_i(1'b0), .efpga_cfg_sdata_i(1'b0),
        .efpga_usr_irq_o(soc_usr_irq), .efpga_fault_irq_o(soc_fault_irq)
    );

    task automatic cpu_axi_write_word(input logic [31:0] addr, input logic [31:0] data);
        @(posedge clk);
        tb_axi_awid    <= 8'h01; tb_axi_awaddr <= addr; tb_axi_awlen <= 8'd0;
        tb_axi_awsize  <= 3'd2;  tb_axi_awburst <= 2'b01; tb_axi_awlock <= 1'b0;
        tb_axi_awcache <= 4'd0;  tb_axi_awprot <= 3'd0; tb_axi_awvalid <= 1'b1;
        tb_axi_wdata   <= data;  tb_axi_wstrb <= 4'hF; tb_axi_wlast <= 1'b1; tb_axi_wvalid <= 1'b1;
        tb_axi_bready  <= 1'b1;
        fork
            begin do @(posedge clk); while (!tb_axi_awready); tb_axi_awvalid <= 1'b0; end
            begin do @(posedge clk); while (!tb_axi_wready);  tb_axi_wvalid  <= 1'b0; tb_axi_wlast <= 1'b0; end
        join
        do @(posedge clk); while (!tb_axi_bvalid);
        if (tb_axi_bresp != 2'b00) $fatal(1, "[CPU WR ERR] BRESP=%0b addr=0x%08x", tb_axi_bresp, addr);
        tb_axi_bready <= 1'b0;
    endtask

    task automatic cpu_axi_read_word(input logic [31:0] addr, output logic [31:0] data);
        @(posedge clk);
        tb_axi_arid    <= 8'h02; tb_axi_araddr <= addr; tb_axi_arlen <= 8'd0;
        tb_axi_arsize  <= 3'd2;  tb_axi_arburst <= 2'b01; tb_axi_arlock <= 1'b0;
        tb_axi_arcache <= 4'd0;  tb_axi_arprot <= 3'd0; tb_axi_arvalid <= 1'b1;
        tb_axi_rready  <= 1'b1;
        do @(posedge clk); while (!tb_axi_arready);
        tb_axi_arvalid <= 1'b0;
        do @(posedge clk); while (!tb_axi_rvalid);
        data = tb_axi_rdata;
        if (tb_axi_rresp != 2'b00) $fatal(1, "[CPU RD ERR] RRESP=%0b addr=0x%08x", tb_axi_rresp, addr);
        tb_axi_rready <= 1'b0;
    endtask

    `include "load_fabric_bitstream.svh"

    function automatic logic signed [7:0] hw_requant(
        input logic signed [31:0] acc, input logic signed [15:0] m0, input logic [5:0] sh, input logic signed [7:0] zp
    );
        longint signed prod, rnd, shifted, res;
        prod = longint'(acc) * longint'(m0);
        if (sh > 0) begin
            rnd = (64'sd1 <<< (sh - 1)) - ((prod < 0) ? 64'sd1 : 64'sd0);
            shifted = (prod + rnd) >>> sh;
        end else begin
            shifted = prod;
        end
        res = shifted + longint'(zp);
        if (res > 127)  return 8'sd127;
        if (res < -128) return -8'sd128;
        return res[7:0];
    endfunction

    logic signed [7:0]  A_mat [0:M_DIM-1][0:K_DIM-1];
    logic signed [7:0]  B_mat [0:K_DIM-1][0:N_DIM-1];
    logic signed [31:0] bias_v [0:N_DIM-1];
    logic signed [15:0] m0_v [0:N_DIM-1];
    logic [5:0]         sh_v [0:N_DIM-1];
    logic signed [7:0]  zp_v [0:N_DIM-1];
    logic signed [7:0]  lut_tbl [0:255];
    logic signed [7:0]  gold_lin [0:M_DIM-1][0:N_DIM-1];
    logic signed [7:0]  gold_lut [0:M_DIM-1][0:N_DIM-1];

    initial begin
        logic [31:0] st, rword, ctrl_val, ktile_val;
        int cyc, errs_lin, errs_lut;

        rst_n = 1'b0;
        tb_axi_awid = 0; tb_axi_awaddr = 0; tb_axi_awlen = 0; tb_axi_awsize = 2; tb_axi_awburst = 1;
        tb_axi_awlock = 0; tb_axi_awcache = 0; tb_axi_awprot = 0; tb_axi_awvalid = 0;
        tb_axi_wdata = 0; tb_axi_wstrb = 0; tb_axi_wlast = 0; tb_axi_wvalid = 0; tb_axi_bready = 0;
        tb_axi_arid = 0; tb_axi_araddr = 0; tb_axi_arlen = 0; tb_axi_arsize = 2; tb_axi_arburst = 1;
        tb_axi_arlock = 0; tb_axi_arcache = 0; tb_axi_arprot = 0; tb_axi_arvalid = 0; tb_axi_rready = 0;

        for (int i = 0; i < M_DIM; i++)
            for (int k = 0; k < K_DIM; k++)
                A_mat[i][k] = 8'(((i * 7 + k * 5 - 31) % 29) - 14);
        for (int k = 0; k < K_DIM; k++)
            for (int j = 0; j < N_DIM; j++)
                B_mat[k][j] = 8'(((k * 11 + j * 3 - 19) % 23) - 11);
        for (int j = 0; j < N_DIM; j++) begin
            bias_v[j] = (j - 3) * 150;
            m0_v[j]   = 16'sd1000 + 16'(j * 137);
            sh_v[j]   = 6'd14;
            zp_v[j]   = 8'((j * 5) - 15);
        end
        for (int x = 0; x < 256; x++) begin
            int signed sx;
            sx = (x >= 128) ? (x - 256) : x;
            lut_tbl[x] = (sx >= 0) ? 8'(sx) : 8'(sx / 4);
        end
        for (int i = 0; i < M_DIM; i++) begin
            for (int j = 0; j < N_DIM; j++) begin
                logic signed [31:0] acc;
                acc = bias_v[j];
                for (int k = 0; k < K_DIM; k++) acc += int'(A_mat[i][k]) * int'(B_mat[k][j]);
                gold_lin[i][j] = hw_requant(acc, m0_v[j], sh_v[j], zp_v[j]);
                gold_lut[i][j] = lut_tbl[gold_lin[i][j][7:0]];
            end
        end

        repeat (10) @(negedge clk);
        rst_n = 1'b1;
        repeat (10) @(negedge clk);

        if (FABRIC_SIM) cpu_load_fabric_bitstream(BITSTREAM_HEX);

        cpu_axi_read_word(MGR_BASE_ADDR + 32'h1008, st);
        $display("[XFMR-SMOKE] Pre-recouple  SLOT0_STATUS=0x%08x", st);
        cpu_axi_write_word(MGR_BASE_ADDR + 32'h1004, 32'h0000_0004);
        repeat (4) @(negedge clk);
        cpu_axi_write_word(MGR_BASE_ADDR + 32'h100C, 32'h001F_0300);
        repeat (4) @(negedge clk);
        cpu_axi_read_word(MGR_BASE_ADDR + 32'h1008, st);
        $display("[XFMR-SMOKE] Post-recouple SLOT0_STATUS=0x%08x", st);
        if (st !== 32'h0000_0000) $fatal(1, "[XFMR-SMOKE] Unexpected SLOT0_STATUS=0x%08x", st);

        for (int s = 0; s < K_DIM/4; s++) begin
            for (int r = 0; r < M_DIM; r++) begin
                cpu_axi_write_word(ACT_BASE + (s * 32 + r) * 4,
                    {A_mat[r][s*4+3], A_mat[r][s*4+2], A_mat[r][s*4+1], A_mat[r][s*4+0]});
            end
        end
        for (int p = 0; p < K_DIM/8; p++) begin
            for (int b = 0; b < 8; b++) begin
                int col;
                col = 7 - b;
                cpu_axi_write_word(WEIGHT_BASE + (p * 16 + b) * 4,
                    {B_mat[p*8+3][col], B_mat[p*8+2][col], B_mat[p*8+1][col], B_mat[p*8+0][col]});
                cpu_axi_write_word(WEIGHT_BASE + (p * 16 + 8 + b) * 4,
                    {B_mat[p*8+7][col], B_mat[p*8+6][col], B_mat[p*8+5][col], B_mat[p*8+4][col]});
            end
        end
        for (int j = 0; j < 8; j++) begin
            cpu_axi_write_word(BIAS_BASE + j * 4, bias_v[j]);
            cpu_axi_write_word(QUANT_BASE + j * 4,
                {2'b00, zp_v[7-j], sh_v[7-j], m0_v[7-j]});
        end
        for (int w = 0; w < 64; w++) begin
            cpu_axi_write_word(LUT_BASE + w * 4,
                {lut_tbl[w*4+3], lut_tbl[w*4+2], lut_tbl[w*4+1], lut_tbl[w*4+0]});
        end

        cpu_axi_write_word(CTRL_BASE_ADDR + REG_DIM_MN,      {16'(N_DIM), 16'(M_DIM)});
        cpu_axi_write_word(CTRL_BASE_ADDR + REG_ACT_BASE,    ACT_BASE);
        cpu_axi_write_word(CTRL_BASE_ADDR + REG_WEIGHT_BASE, WEIGHT_BASE);
        cpu_axi_write_word(CTRL_BASE_ADDR + REG_BIAS_BASE,   BIAS_BASE);
        cpu_axi_write_word(CTRL_BASE_ADDR + REG_QUANT_BASE,  QUANT_BASE);
        cpu_axi_write_word(CTRL_BASE_ADDR + REG_LUT_BASE,    LUT_BASE);

        ktile_val = {8'd0, 8'd0, 8'd0, 8'(K_DIM)};
        ctrl_val  = (32'd1 << 12) | (32'd0 << 8) | (32'd1 << 2) | 32'd1;
        cpu_axi_write_word(CTRL_BASE_ADDR + REG_OUT_BASE,  OUT_LIN_BASE);
        cpu_axi_write_word(CTRL_BASE_ADDR + REG_DIM_KTILE, ktile_val);
        cpu_axi_write_word(CTRL_BASE_ADDR + REG_CTRL,      ctrl_val);
        cyc = 0;
        @(posedge clk);
        while (!soc_usr_irq[0]) begin
            @(posedge clk); cyc++;
            if (soc_fault_irq) $fatal(1, "[XFMR-SMOKE] Fault IRQ during Pass 1!");
            if (cyc > 20000) $fatal(1, "[XFMR-SMOKE] Timeout during Pass 1!");
        end
        $display("[XFMR-SMOKE] Pass 1 (Linear 8x16x8) completed in %0d cycles!", cyc);

        ctrl_val = (32'd1 << 12) | (32'd0 << 8) | (32'd1 << 5) | (32'd1 << 4) | (32'd1 << 2) | 32'd1;
        cpu_axi_write_word(CTRL_BASE_ADDR + REG_OUT_BASE,  OUT_LUT_BASE);
        cpu_axi_write_word(CTRL_BASE_ADDR + REG_DIM_KTILE, ktile_val);
        cpu_axi_write_word(CTRL_BASE_ADDR + REG_CTRL,      ctrl_val);
        cyc = 0;
        repeat (2) @(posedge clk);
        while (!soc_usr_irq[0]) begin
            @(posedge clk); cyc++;
            if (soc_fault_irq) $fatal(1, "[XFMR-SMOKE] Fault IRQ during Pass 2!");
            if (cyc > 20000) $fatal(1, "[XFMR-SMOKE] Timeout during Pass 2!");
        end
        $display("[XFMR-SMOKE] Pass 2 (LUT 8x16x8, skip_act_load=1) completed in %0d cycles!", cyc);

        errs_lin = 0; errs_lut = 0;
        for (int s = 0; s < N_DIM/4; s++) begin
            for (int r = 0; r < M_DIM; r++) begin
                cpu_axi_read_word(OUT_LIN_BASE + (s * 32 + r) * 4, rword);
                for (int lane = 0; lane < 4; lane++) begin
                    logic signed [7:0] got;
                    got = rword[lane*8 +: 8];
                    if (got !== gold_lin[r][s*4 + lane]) begin
                        if (errs_lin < 8) $display("[ERR LIN] r=%0d c=%0d exp=%0d got=%0d", r, s*4+lane, gold_lin[r][s*4+lane], got);
                        errs_lin++;
                    end
                end
                cpu_axi_read_word(OUT_LUT_BASE + (s * 32 + r) * 4, rword);
                for (int lane = 0; lane < 4; lane++) begin
                    logic signed [7:0] got;
                    got = rword[lane*8 +: 8];
                    if (got !== gold_lut[r][s*4 + lane]) begin
                        if (errs_lut < 8) $display("[ERR LUT] r=%0d c=%0d exp=%0d got=%0d", r, s*4+lane, gold_lut[r][s*4+lane], got);
                        errs_lut++;
                    end
                end
            end
        end

        $display("[XFMR-SMOKE] Linear: %0d/64 exact (errs=%0d) | LUT: %0d/64 exact (errs=%0d)",
                 64 - errs_lin, errs_lin, 64 - errs_lut, errs_lut);
        if (errs_lin != 0 || errs_lut != 0) $fatal(1, "Transformer fabric smoke FAILED!");

        $display("\n=========================================================================================");
        $display(" >>> ALL TRANSFORMER REAL-FABRIC BITSTREAM CHECKS PASSED (100%%) <<< ");
        $display("=========================================================================================\n");
        $finish;
    end

endmodule
