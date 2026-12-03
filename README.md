# OWAS eFPGA Subsystem

Unified eFPGA Subsystem, NPU Complex, AXI Connector, and ASIC Macro Hardening Flow.

## Running the backend flow

Install Nix and its binary cache (Linux or WSL2) with the
[nix-eda guide](https://github.com/fossi-foundation/nix-eda/blob/main/docs/installation.md).

Open the tool shell from the repository root (the first start takes a while):

```bash
git submodule update --init --recursive
make -C librelane nix
```

Each time you open the tool shell, set the PDK root to a directory of your choice, for example:

```bash
export PDK_ROOT=~/.ciel/ihp-sg13
```

To set it permanently, add it to your `~/.bashrc` (the tool shell loads it):

```bash
echo 'export PDK_ROOT=~/.ciel/ihp-sg13' >> ~/.bashrc
```

Install the PDK (once):

```bash
ciel enable --pdk-family ihp-sg13 $FAB_PDK_HASH
```

Build the macros. The results overwrite `MACROS/<macro>/views/`.

```bash
make act_bank_container
make psum_requant_container
make efpga_subsystem_top
```
