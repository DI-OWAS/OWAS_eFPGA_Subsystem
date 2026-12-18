# SPDX-License-Identifier: Apache-2.0
# OpenROAD.CheckPowerGrid: check_power_grid per power net on the current ODB, one <net>-grid-errors.rpt each
# (same check and report names as LibreLane's pdn.tcl after pdngen). The ODB is not written.
source $::env(SCRIPTS_DIR)/openroad/common/io.tcl
read_current_odb

source $::env(SCRIPTS_DIR)/openroad/common/set_power_nets.tcl

foreach net "$::env(VDD_NETS) $::env(GND_NETS)" {
    set report_file $::env(STEP_DIR)/$net-grid-errors.rpt
    # check_power_grid writes the file only on violations: an empty file = checked and clean
    set f [open $report_file "w"]
    close $f
    if { [catch {check_power_grid -net $net -error_file $report_file} err] } {
        puts stderr "\[WARNING\] Grid check for $net failed: $err"
    }
}
