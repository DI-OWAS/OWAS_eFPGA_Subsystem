# efpga_subsystem_top

LibreLane design of the subsystem top on the 4000 x 4000 um die. `make librelane` runs `config.yaml` plus the
view-set overlays listed in `VIEWSET_OVERLAYS` (Makefile), in that order. Each overlay holds one decision and
says why in its header.

- `ov_ft_models.yaml`: act/psum macro timing from the fabric_timing interface models in `ft_models/`, with
  `ft_sdc_hook.tcl` applying their per-instance min-delay SDC in every STA corner.
- `ov_border_sdc.yaml`: border IO delays of `efpga_subsystem_top_passthrough.sdc` in PnR and signoff.
- `eFPGA_interface/`: eFPGA timing model (lib + SDC per corner).
- `HIER_MODEL_STA` (OpenSTA for Lib.HierarchicalModel) is machine-specific: add an overlay that sets it.
  Without it the step skips and no hierarchical model is written.

Known in this view set: post-GRT timing repair builds a 31-cell buf_1 chain (3.62 ns) on the worst slow-corner
setup path, into the NPU lane 2 `stage1_prod[33]` register (slack +0.194 ns). The view set keeps the stock OpenROAD.
