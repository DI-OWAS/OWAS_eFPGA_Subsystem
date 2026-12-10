# OWAS eFPGA Subsystem — Soft-Logic Controllers (`SOFT_LOGIC/`)

This directory contains the reconfigurable NPU sequencers and DMA controllers synthesized onto the OWAS **FABulous eFPGA fabric** ($9 \times 16$ tile architecture, `144` `FLUT51PSDM` tiles = `1,152` FLUT5s).

---

## Controller Variants & Fabric Utilization

| Variant | Directory | Top Module | Fabric Wrapper | Utilization (`1,152` FLUT5 Capacity) | Precompiled Bitstream | Status |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **`flex`** *(Production)* | `SOFT_LOGIC/flex/` | `npu_flex_sequencer` | `flex/fabulous_top_wrapper.v` | **`1,098 / 1,152` FLUTs (`95.3%`)** | `SOFT_LOGIC/flex/flex.bin` | Fits fabric; dual-mode $3 \times 3$ and $1 \times 1$ CNN controller |
| **`transformer`** *(Production)* | `SOFT_LOGIC/transformer/` | `npu_xfmr_sequencer` | `transformer/fabulous_top_wrapper.v` | **`908 / 1,152` FLUTs (`78.8%`)** | `SOFT_LOGIC/transformer/transformer.bin` | Fits fabric; sub-paged $32 \times 64$ / $16 \times 64$ Transformer & LLM Decode controller |
| **`minimal`** | `SOFT_LOGIC/minimal/` | `npu_min_controller` | — | — | — | Minimal single-pass RTL test controller |

---

## Precompiled Bitstreams

Because `FAB-mapper` (`FPGA-Research/FAB-mapper`) is partner-private, precompiled `39,316`-byte `OWAS_Fabric`-native FABulous bitstreams are checked in directly alongside each production soft-logic design and verified 100% bit-exact in gate-level `OWAS_Fabric` simulation:

* **`SOFT_LOGIC/flex/flex.bin`** (`39,316 B`, SHA-256: `5addd2f8c407e49a17fd1888335fb6f82285e2053d96449e51136e19c26296bc`): Dual-mode 3×3 / 1×1 CNN + LUT + MaxPool sequencer. Uses `DEBUG_OUT[0]` (active-low) for soft-logic reset.
* **`SOFT_LOGIC/transformer/transformer.bin`** (`39,316 B`, SHA-256: `0ac5379a53539dd163d666c69f4b996caec047aa1656e982685d550d1dbb50a9`): Sub-paged Transformer / INT8 GEMM + LUT + causal mask sequencer. Uses `DEBUG_OUT[0]` (active-low) for soft-logic reset.

After streaming either bitstream through `efpga_manager` (`CONFIG_DATA`), pulse Slot 0 `DEBUG_OUT[0]` (`MGR_BASE + 0x1010`: `0` then `1`) and clear latched faults (`MGR_BASE + 0x100C <= 0x001F_0300`) before recoupling.

For bare-metal C drivers (`HAL/npu_flex_driver.h`, `HAL/npu_xfmr_driver.h`), offline tensor packing (`SW_TOOLS/npu_pack.py`), fast RTL simulation harnesses (`FILE_LISTS/efpga_subsystem_{flex,xfmr}_harness.f`), and DI-OWAS bring-up examples, see [`docs/NPU_SOFTWARE_GUIDE.md`](../docs/NPU_SOFTWARE_GUIDE.md).

---

## 1. Bitstream Generation (`scripts/generate_bitstream.py`)

For partners with access to `FAB-mapper`, this script maps, packs, routes, and generates bitstreams (`SOFT_LOGIC/build/<design>/<design>.bin` and `.hex`) using `FAB-mapper`, `nextpnr-generic`, and `FABulous-bit-gen-OWAS`.

```bash
python3 scripts/generate_bitstream.py --help
```

### Tool Setup & Isolation (`--install-tools`)
To prevent accidental multi-GB downloads, `generate_bitstream.py` **never** downloads or compiles external tools unless `--install-tools` is explicitly passed.
* When `--install-tools` is run, partner tools (`FAB-mapper`, `FABulous-bit-gen-OWAS` — updated to latest) and `nextpnr-generic` (pinned commit `42fc4d5b` for constant-driver compatibility) are installed strictly inside `<repo_root>/tools/` (git-ignored).
* If `yosys` is already active in your shell, it is used directly; otherwise `--install-tools` downloads `oss-cad-suite` into `tools/oss-cad-suite/`.

```bash
# One-time setup (or to pull newer versions of FAB-mapper & bit_gen into tools/):
python3 scripts/generate_bitstream.py --install-tools

# Build the default 'flex' bitstream into SOFT_LOGIC/build/flex/flex.{bin,hex}:
python3 scripts/generate_bitstream.py

# Build the 'transformer' bitstream into SOFT_LOGIC/build/transformer/transformer.{bin,hex}:
python3 scripts/generate_bitstream.py -d transformer
```

---

## 2. Full-Fabric Bitstream Simulation (`scripts/run_fabric_sim.py`)

For running a system testbench (`FILE_LISTS/tb/tb_npu_flex_*_fabric.f`) on the real `eFPGA_top` fabric in Vivado `xsim` with a bitstream preloaded via `efpga_manager`:

```bash
python3 scripts/run_fabric_sim.py --help

# Run crossbar stress test on the real fabric using the precompiled bitstream:
python3 scripts/run_fabric_sim.py --tb tb_npu_flex_crossbar_stress --bitstream SOFT_LOGIC/flex/flex.bin --quick
```
