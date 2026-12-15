# OWAS eFPGA Subsystem — Filelist Directory (`FILE_LISTS/`)

All filelists in this directory are static, flat, self-contained `.f` lists with no nested `-f` includes.

---

## The 5 Primary Filelists (3 Flows + 2 Tier-1 Containers)

| Flow / Target | Filelist Path | Description |
| :--- | :--- | :--- |
| **1. Simulation Flow** | `FILE_LISTS/efpga_subsystem.f` | Behavioral simulation (`target_config_pkg.sv`, behavioral `cg_cell.sv` & `sram_bank.sv`, full `OWAS_Fabric` tiles & fabric). |
| **2. Vivado Emulation Flow** | `FILE_LISTS/vivado/efpga_subsystem_vivado.f` | Xilinx FPGA emulation (`VIVADO/target_config_pkg.sv` with `TARGET_USE_LADDER_CLOCKS = 0`, `BUFGCE` clock gate, inferred BRAM). |
| **3. Tier-2 ASIC Macro Flow** | `FILE_LISTS/asic/efpga_subsystem_asic.f` | Full `efpga_subsystem_top` ASIC synthesis (`sg13cmos5l_lgcp_1` clock gate, `eFPGA` tile-grid blackbox + soft `eFPGA_top` config shell, Tier-1 container blackboxes). |
| **4. Tier-1 Act Bank Macro** | `FILE_LISTS/asic/act_bank_container_asic.f` | Standalone `act_bank_container` ASIC macro (`RM_IHPSG13_2P_512x8_c2_bm_bist` / `1P_1024x8` + `act_hold_delay`). |
| **5. Tier-1 Psum Macro** | `FILE_LISTS/asic/psum_requant_container_asic.f` | Standalone dual-SRAM `psum_requant_container` ASIC macro (`RM_IHPSG13_1P_512x32_c2_bm_bist`; requantizer lanes live in Tier-2 `psum_requant_top`). |

### Additional Filelists
* **Regression & Benchmark Testbenches**: `FILE_LISTS/tb/tb_*.f`
* **AXI Register Slice Library**: `FILE_LISTS/libs/axi_lib.f`
