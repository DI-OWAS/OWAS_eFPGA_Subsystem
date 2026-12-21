# efpga_subsystem_top

LibreLane design of the subsystem top on the 4000 x 4000 um die. `make librelane` runs `config.yaml` plus the
view-set overlays listed in `VIEWSET_OVERLAYS` (Makefile), in that order. Each overlay holds one decision and
says why in its header.

- `ov_ft_models.yaml`: act/psum macro timing from the fabric_timing interface models in `ft_models/`, with
  `ft_sdc_hook.tcl` applying their per-instance min-delay SDC in every STA corner.
- `ov_border_sdc.yaml`: border IO delays of `efpga_subsystem_top_passthrough.sdc` in PnR and signoff. The SDC drives
  `clk_i` with `set_input_transition` (the clock transition), no driving cell, so every number is in the `clk_i` pin
  frame the chip sees, and the border delays are generated in that frame.
- `ov_axi_budget.yaml`: AXI ASIC time budget (3.5 ns) on the eFPGA AXI soft pins, SDC
  `efpga_subsystem_top_axi_budget.sdc` = the pass-through SDC plus the output of `scripts/budget_sdc.py` (command in
  its header). Regenerate it when the pass-through SDC or the eFPGA lib changes.
- `eFPGA_interface/`: eFPGA timing model (lib + SDC per corner).
- `HIER_MODEL_STA` (OpenSTA for Lib.HierarchicalModel) is machine-specific: add an overlay that sets it.
  Without it the step skips and no hierarchical model is written.

Known in this view set: post-GRT timing repair builds long buf_1 rebuffer chains on NPU lane paths, the worst into the
NPU lane 2 `stage1_prod[33]` register. With three post-GRT passes (`ov_grt_passes.yaml`) the slow-corner setup slack
is +0.179 ns. The view set keeps the stock OpenROAD.

`MACROS/efpga_subsystem_top/views/` holds the signed-off views of this build. `views/fabric_timing_sdc/` has the
per-corner model SDCs, the macro timing hook `efpga_subsystem_top_model.sdc` (the only macro timing file the chip
sources) and the interface contract values `efpga_subsystem_top_contract_values.yaml`. The old integration SDC was
removed.
