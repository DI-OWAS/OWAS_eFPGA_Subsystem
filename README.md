# OWAS eFPGA Subsystem

Unified eFPGA Subsystem, NPU Complex, AXI Connector, and ASIC Macro Hardening Flow.

## Running the backend flow

Install Nix and its binary cache (Linux or WSL2) with the
[nix-eda guide](https://github.com/fossi-foundation/nix-eda/blob/main/docs/installation.md).

### Tool shell

```bash
export PDK_ROOT=~/.ciel/ihp-sg13            # also in ~/.bashrc, the shell inherits it
git submodule update --init --recursive
# open the shell from the FABulous folder: from librelane/ (make nix) FABulous fails to import (build_hooks)
cd OWAS_Fabric/FABulous && nix develop      # the first start takes a while
cd ../../librelane
```

### PDK (once)

```bash
ciel enable --pdk-family ihp-sg13 $FAB_PDK_HASH
make -C efpga_subsystem_top check-versions
```

### Macros

The results overwrite `MACROS/<macro>/views/`. The top uses the committed act and psum views.

```bash
make act_bank_container
make psum_requant_container
# HIER_MODEL_STA: the OpenSTA for the step that writes the top's LIB views (skipped without it)
make efpga_subsystem_top \
  LL_ARGS="--pdk ihp-sg13cmos5l --pdk-root $PDK_ROOT --manual-pdk -c HIER_MODEL_STA=$(command -v fab-sta)"
```

`librelane/efpga_subsystem_top/README.md` describes the overlays the top run adds to its `config.yaml`.

### Fabric

The eFPGA tiles, the fabric stitch and its timing model are built in OWAS_Fabric, see
[`OWAS_Fabric/flow/README.md`](OWAS_Fabric/flow/README.md). The stitch writes `OWAS_Fabric/Fabric/macro/final_views`,
which the top reads.
