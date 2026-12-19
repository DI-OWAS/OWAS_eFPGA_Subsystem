# SPDX-License-Identifier: Apache-2.0
# Setup repair after the hold repair in Regions.ResizerTimingPostCTS, sourced by
# regions_wrap.tcl when POSTCTS_SETUP_REPAIR_AFTER_HOLD is set (env _REGIONS_SETUP_AFTER_HOLD).
#
# Hold buffers land on long paths that share logic with hold-critical endpoints and push
# them past the setup limit. LibreLane's script repairs setup only before hold. Wraps
# repair_timing: after the first -hold call it legalizes and re-estimates parasitics as the
# script's end does, then repeats the script's setup call (global setup_args) and the hold
# call once. Same as running the step a second time on its own output.
if { [info commands repair_timing] ne "" && [info commands __setup_after_hold_orig_repair_timing] eq "" } {
    rename repair_timing __setup_after_hold_orig_repair_timing
    proc repair_timing { args } {
        set rc [uplevel 1 [list __setup_after_hold_orig_repair_timing {*}$args]]
        if { [lsearch -exact $args -hold] < 0 || [info exists ::setup_after_hold_done] } {
            return $rc
        }
        set ::setup_after_hold_done 1
        puts [format "\[INFO\] setup_after_hold: after hold repair setup WNS %.4f hold WNS %.4f, legalize and repair setup + hold again" \
            [sta::worst_slack -max] [sta::worst_slack -min]]
        uplevel #0 [list source $::env(SCRIPTS_DIR)/openroad/common/dpl.tcl]
        uplevel #0 [list source $::env(SCRIPTS_DIR)/openroad/common/set_rc.tcl]
        estimate_parasitics -placement
        uplevel #0 [list log_cmd repair_timing {*}$::setup_args]
        set rc [uplevel 1 [list __setup_after_hold_orig_repair_timing {*}$args]]
        puts [format "\[INFO\] setup_after_hold: final setup WNS %.4f hold WNS %.4f" \
            [sta::worst_slack -max] [sta::worst_slack -min]]
        return $rc
    }
}
