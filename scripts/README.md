# OWAS eFPGA Subsystem — Automation Scripts Guide (`scripts/`)

All build automation, code generation, formal verification, and bitstream compilation tools live in `scripts/`. Every Python and shell script supports `-h` / `--help` directly from the terminal.

---

## Quick Cheat-Sheet

| Goal | Command to Run (in WSL) |
| :--- | :--- |
| **Regenerate `VERILOG_MIRROR_GENERATED/`** (with Yosys SAT proofs & Icarus lints) | `source ~/custom_functions/custom_functions.sh && pyenv Yosys && ./scripts/generate_verilog_mirror.sh` |
| **Fast regenerate `VERILOG_MIRROR_GENERATED/`** (~2s, skips SAT proofs) | `./scripts/generate_verilog_mirror.sh -e none` |
| **Install/update bitstream tools in `tools/` & compile `flex` bitstream** | `python3 scripts/generate_bitstream.py --install-tools`<br>`python3 scripts/generate_bitstream.py` |
| **Run full-fabric bitstream simulation in Vivado `xsim`** | `python3 scripts/run_fabric_sim.py --quick` *(or omit `--quick` for full 5-layer suite)* |
| **Sync `MACROS/FABulous/eFPGA.v` blackbox after FABulous regen** | `python3 scripts/generate_blackbox_stub.py` |
| **Turn `.f` filelists into LibreLane `VERILOG_FILES`** *(called by the `librelane/` Makefiles)* | `python3 scripts/filelist_to_librelane.py FILE_LISTS/asic/act_bank_container_asic.f -o <out.json>` |
| **Strip Windows CRLF line endings from all `.f` files** | `python3 scripts/clean_filelists_crlf.py` |
| **Regenerate the eFPGA LEF with open TopMetal1 bands** *(in `make nix`)* | `make -C librelane/efpga_subsystem_top tm1-lef` |
| **Regenerate the act SRAM input min delays from the eFPGA interface model** *(after a new `eFPGA_interface/` or act macro)* | `python3 scripts/act_input_min_delay.py --act-lib-dir <act lib views> [--model-dir <eFPGA interface model>]` |
| **Sum the eFPGA placeholder power for the top IR drop report** *(after a new fabric stitch)* | `python3 scripts/efpga_tile_power_sum.py --def <eFPGA.def> --report <TILE>=<irdrop.rpt> ...` |
| **Generate a fabric netlist with a soft-logic design's bitstream hard-coded** *(Vivado, FPGA prototyping)* | `vivado -mode batch -nojournal -source scripts/hardcoded_fabric/generate_hardcoded_netlist.tcl -tclargs -vh SOFT_LOGIC/build/flex/flex.vh -o SOFT_LOGIC/build/flex/flex_hardcoded_fabric.v` |

---

## Scripts Reference

### 1. `generate_verilog_mirror.sh` — Verilog-2001 Mirror & Formal LEC Runner

Transpiles SystemVerilog sources (`RTL/`, `MACROS/`, `VIVADO/`, `SOFT_LOGIC/`, `TEST/`) into `VERILOG_MIRROR_GENERATED/` (excluding hardened physical macro views under `MACROS/*/views/`), symlinks `OWAS_Fabric`, and runs formal SAT equivalence checking plus post-generation Icarus Verilog lint checks across Simulation, ASIC, Macro, Soft-Logic, and Testbench filelists.

```bash
./scripts/generate_verilog_mirror.sh --help
```

Needs [sv2v](https://github.com/zachjs/sv2v). The script looks for it on `PATH`, in `~/.local/bin` and in `tools/bin/` (repo root, gitignored). If it finds none, it downloads the latest Linux release binary into `tools/bin/sv2v` (needs internet access and `python3`). Offline, put an sv2v binary in one of those places first, e.g. from the [releases page](https://github.com/zachjs/sv2v/releases) or with nix (`nix profile install nixpkgs#sv2v`). The modes other than `-e none` also need Yosys with the slang plugin and Icarus Verilog on `PATH`.

| Flag | Description |
| :--- | :--- |
| `-e`, `--equiv <mode>` | `leaf` *(default)*: Yosys formal SAT proofs on leaf modules + structural audit fallback.<br>`none`: Fast transpilation only (skips formal verification and lints).<br>`full`: Full hierarchical formal equivalence checking. |
| `-d`, `--dir <path>` | Scope transpilation and verification to a single subdirectory (e.g. `-d SOFT_LOGIC/flex`). |
| `-h`, `--help` | Show help message and examples. |

---

### 2. `generate_bitstream.py` — Soft-Logic Bitstream Compiler

Maps, packs, routes, and generates bitstreams (`SOFT_LOGIC/build/<design>/<design>.bin` and `.hex`) for soft-logic controllers targeting the 9x16 `OWAS_Fabric` eFPGA fabric. Never downloads external tools unless `--install-tools` is explicitly passed.

```bash
python3 scripts/generate_bitstream.py --help
python3 scripts/generate_bitstream.py --install-tools
python3 scripts/generate_bitstream.py
```

---

### 3. `run_fabric_sim.py` — Full-Fabric Bitstream Simulation Runner

Compiles and runs a system testbench (`FILE_LISTS/tb/<tb>_fabric.f`) on the real `eFPGA_top` fabric in Vivado `xsim`, preloading `SOFT_LOGIC/build/flex/flex.hex` via `efpga_manager`. Supports `-q` / `--quick` for single-tile smoke verification (2,048 golden outputs in minutes instead of hours).

```bash
python3 scripts/run_fabric_sim.py --help
python3 scripts/run_fabric_sim.py --quick
python3 scripts/run_fabric_sim.py --tb tb_npu_flex_crossbar_stress
```

---

### 4. `generate_blackbox_stub.py` — Hard Macro Blackbox Stub Generator

Parses a structural/RTL Verilog or SystemVerilog module header and generates a synthesis/lint-ready `(* blackbox *)` Verilog stub with all parameters, ports, and deterministic output tie-offs.

```bash
python3 scripts/generate_blackbox_stub.py --help

# Default: updates MACROS/FABulous/eFPGA.v from OWAS_Fabric/Fabric/eFPGA.v
python3 scripts/generate_blackbox_stub.py

# Custom module:
python3 scripts/generate_blackbox_stub.py -i <src.v> -o <dst_blackbox.v>
```

---

### 5. `vivado_reimport_sources.tcl` & `disable_drc.tcl` — Vivado Project Setup & DRC Hook

Reimports `FILE_LISTS/vivado/efpga_subsystem_vivado.f` and `FILE_LISTS/libs/axi_lib.f` into Vivado `sources_1`, adds simulation testbenches to `sim_1`, configures Out-Of-Context (OOC) synthesis on the 11 active fabric tiles, and attaches `disable_drc.tcl` to prevent placer combinatorial loop stack overflows.

---

### 6. `filelist_utils.py` — Shared Filelist Parser & Writer Library

Provides the shared `parse_flist()` and `write_flist()` helpers imported by `filelist_to_librelane.py` and `run_fabric_sim.py` (comment/blank-line stripping, path normalization, deduplication, and LF-only output).

---

### 7. `rebase_filelist.py` — Filelist Path Prefix Rebaser

Rebases path prefixes inside a `.f` filelist without touching the underlying hardware files.

```bash
python3 scripts/rebase_filelist.py --help
python3 scripts/rebase_filelist.py <filelist.f> <rebase_prefix> [output_file.f]
```

---

### 8. `clean_filelists_crlf.py` — Filelist Line-Ending Sanitizer

Converts Windows CRLF (`\r\n`) to Unix LF (`\n`) across `.f` and `.flist` files.

```bash
python3 scripts/clean_filelists_crlf.py --help
python3 scripts/clean_filelists_crlf.py
```

---

### 9. `hardcoded_fabric/generate_hardcoded_netlist.tcl` — Fabric Netlist with Hard-Coded Bitstream

Synthesises the fabric with one design's bitstream hard-coded (FABulous `EMULATION` mode, `<design>.vh` from `generate_bitstream.py`) into a flat, loop-free gate-level `eFPGA_top` that replaces the `OWAS_Fabric/` sources in FPGA builds. Configuration logic and unused routing are optimised away, so the netlist implements only that design, not the reconfigurable fabric. Options, checks and the two-pass flow: [`hardcoded_fabric/README.md`](hardcoded_fabric/README.md).

```bash
vivado -mode batch -nojournal -source scripts/hardcoded_fabric/generate_hardcoded_netlist.tcl \
  -tclargs -vh SOFT_LOGIC/build/flex/flex.vh -o SOFT_LOGIC/build/flex/flex_hardcoded_fabric.v
```
