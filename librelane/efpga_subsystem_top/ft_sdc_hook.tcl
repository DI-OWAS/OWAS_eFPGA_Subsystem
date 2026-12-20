# STA_EXTRA_CORNER_TCL_FILE: apply the fabric_timing interface SDC of this corner view to every act and psum container
# (the FT lib alone is not the model: its min clk->out lives in the SDC).
set _d [file join [file dirname [info script]] ft_models]
set _view [dict get {nom_typ_1p20V_25C typ nom_slow_1p08V_125C slow nom_fast_1p32V_m40C fast} $corner_name]
set FABRIC_CORNER_MAP [dict create $corner_name $_view]
foreach {_pat _dir _cell} {npu_inst.act_buffer_stage.gen_containers* act act_bank_container npu_inst.psum_requant_stage.gen_containers* psum psum_requant_container} {
    set _insts [get_cells $_pat]
    if {[llength $_insts] != 8} { error "expected 8 instances for $_pat, got [llength $_insts]" }
    foreach _i $_insts {
        set FABRIC_INSTANCE [get_full_name $_i]
        source [file join $_d $_dir $_view ${_cell}_interface.sdc]
    }
    puts "FT_MODEL: applied $_view $_cell SDC to [llength $_insts] instances"
}
