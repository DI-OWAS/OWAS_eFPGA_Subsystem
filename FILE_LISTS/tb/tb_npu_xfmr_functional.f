# Flat file list
# Source: FILE_LISTS/tb/tb_npu_xfmr_functional.f
# Total files: 35

OWAS_Fabric/Fabric/models_pack.v
OWAS_Fabric/Tile/FLUT51PSDM/common/FLUT51PSDM_architecture.v
OWAS_Fabric/Tile/FLUT51PSDM/common/MUX8LUT_frame_config_mux.v
OWAS_Fabric/Tile/AXIL_S_IO_W/AXIL_S_BEL.v
OWAS_Fabric/Tile/AXI_M_IO_W/AXI_M_BEL.v
OWAS_Fabric/Tile/EXT_PMOD/EXT_PMOD_BEL.v
OWAS_Fabric/Tile/NPU_CTRL_CFG/NPU_CTRL_CFG_BEL.v
OWAS_Fabric/Tile/NPU_ACCUM_N/NPU_ACCUM_SRAM_BEL.v
OWAS_Fabric/Tile/NPU_SLICE/NPU_SLICE_DATA_SRAM_BEL.v
OWAS_Fabric/Tile/SOC_DEBUG_IO/SOC_DEBUG_CTRL_BEL.v
RTL/Config/target_config_pkg.sv
RTL/eFPGA_Subsystem/NPU_complex/shared/clock_gate/cg_cell.sv
RTL/eFPGA_Subsystem/NPU_complex/shared/sram/sram_bank.sv
RTL/eFPGA_Subsystem/NPU_complex/act_buffer/containers/act_hold_delay.sv
RTL/eFPGA_Subsystem/NPU_complex/act_buffer/containers/act_bank_container.sv
RTL/eFPGA_Subsystem/NPU_complex/psum_requant/containers/requantizer/npu_requantizer_lane.sv
RTL/eFPGA_Subsystem/NPU_complex/psum_requant/containers/psum_requant_container.sv
RTL/eFPGA_Subsystem/NPU_complex/act_buffer/act_buffer_TOP/act_buffer_top.sv
RTL/eFPGA_Subsystem/NPU_complex/compute_core/systolic_array/pe.sv
RTL/eFPGA_Subsystem/NPU_complex/compute_core/systolic_array/systolic_array.sv
RTL/eFPGA_Subsystem/NPU_complex/compute_core/crossbar/npu_crossbar.sv
RTL/eFPGA_Subsystem/NPU_complex/compute_core/quant_config/quant_shift_chain.sv
RTL/eFPGA_Subsystem/NPU_complex/compute_core/compute_core_TOP/compute_core_top.sv
RTL/eFPGA_Subsystem/NPU_complex/psum_requant/psum_requant_TOP/psum_requant_top.sv
RTL/eFPGA_Subsystem/NPU_complex/NPU_complex_TOP/npu_wrapper.sv
SOFT_LOGIC/transformer/npu_xfmr_axil_csr.sv
SOFT_LOGIC/transformer/npu_xfmr_fsm.sv
SOFT_LOGIC/transformer/npu_xfmr_addr.sv
SOFT_LOGIC/transformer/npu_xfmr_psum.sv
SOFT_LOGIC/transformer/npu_xfmr_axi_reader.sv
SOFT_LOGIC/transformer/npu_xfmr_axi_writer.sv
SOFT_LOGIC/transformer/npu_xfmr_sequencer.sv
TEST/AXI_VIP/axi_ram.v
TEST/SoftLogic/common/efpga_boundary_harness.sv
TEST/SoftLogic/transformer/system/tb_npu_xfmr_functional.sv
