# OWAS eFPGA Subsystem — Filelist Directory (`FILE_LISTS/`)

All filelists in this directory are **100% flat** (zero nested `-f`/`-c` includes) with paths relative to the repository root, so every list works directly out-of-the-box in Icarus Verilog (`iverilog -f`), Vivado (`xvlog -f`), Verilator (`verilator -f`), LibreLane (`scripts/filelist_to_librelane.py`), and `chip-di-owas` Makefiles.

---

## The 5 Primary Target Filelists (3 Flows + 2 Tier-1 ASIC Subtargets)

| Flow / Target | Filelist Path | Description |
| :--- | :--- | :--- |
| **1. Simulation Flow** | `FILE_LISTS/efpga_subsystem.f` | Behavioral simulation (`target_config_pkg.sv`, behavioral `cg_cell.sv` & `sram_bank.sv`, full `OWAS_Fabric` tiles & fabric). |
| **2. Vivado Emulation Flow** | `FILE_LISTS/vivado/efpga_subsystem_vivado.f` | Xilinx FPGA emulation (`VIVADO/target_config_pkg.sv` with `TARGET_USE_LADDER_CLOCKS = 0`, `BUFGCE` clock gate, inferred BRAM). |
| **3. Tier-2 ASIC Top Macro** | `FILE_LISTS/asic/efpga_subsystem_asic.f` | Full `efpga_subsystem_top` ASIC synthesis (`sg13cmos5l_lgcp_1` clock gate, `eFPGA` tile-grid blackbox + soft `eFPGA_top` config shell, Tier-1 container blackboxes). |
| **4. Tier-1 Act Bank Macro** | `FILE_LISTS/asic/act_bank_container_asic.f` | Standalone `act_bank_container` ASIC macro (`RM_IHPSG13_1P_512x8_c3_bm_bist` + ASIC `act_hold_delay`). |
| **5. Tier-1 Psum + Requant Macro** | `FILE_LISTS/asic/psum_requant_container_asic.f` | Standalone `psum_requant_container` ASIC macro (`RM_IHPSG13_1P_256x32_c2_bm_bist` + `npu_requantizer_lane`). |

### Supporting Filelists
* **External AXI Register Slices**: `FILE_LISTS/libs/axi_lib.f` — kept separate from the 5 target lists so parent SoCs (such as `chip-di-owas` with `vendor/verilog-axi`) do not hit duplicate module definitions.
* **Standalone Testbenches**: `FILE_LISTS/tb/tb_*.f` — self-contained flat filelists for manager, NPU, soft-logic harness, and full-fabric bitstream verification.

---

## Directory Layout

```text
FILE_LISTS/
├── README.md                              # This quick-reference guide
├── efpga_subsystem.f                      # Flow 1: Simulation (flat)
├── vivado/
│   └── efpga_subsystem_vivado.f           # Flow 2: Vivado Emulation (flat)
├── asic/
│   ├── efpga_subsystem_asic.f             # Flow 3: Tier-2 ASIC Top Macro (flat)
│   ├── act_bank_container_asic.f          # Flow 4: Tier-1 Activation Bank Macro (flat)
│   └── psum_requant_container_asic.f      # Flow 5: Tier-1 Psum + Requantizer Macro (flat)
├── libs/
│   └── axi_lib.f                          # External AXI register slice library (flat)
└── tb/                                    # Flat testbench filelists (tb_*.f)
```
