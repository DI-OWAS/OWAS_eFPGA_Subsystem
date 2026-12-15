# SPDX-License-Identifier: Apache-2.0
"""
Mid-PnR STA in every STA corner. LibreLane's ``OpenROAD.STAMidPNR`` runs corner.tcl,
which reports one corner per process (``PNR_CORNERS`` or ``DEFAULT_CORNER``), so slow
corner slew and cap stay hidden until ``OpenROAD.STAPostPNR``.
"""
import glob
import os
import shutil

from librelane.steps import Step
from librelane.steps.openroad import STAMidPNR


@Step.factory.register()
class STAMidPNRAllCorners(STAMidPNR):
    """Runs ``OpenROAD.STAMidPNR`` once per ``STA_CORNERS`` entry, one log and report folder per corner."""

    id = "OpenROAD.STAMidPNRAllCorners"
    name = "STA (Mid-PnR, all corners)"

    def run(self, state_in, **kwargs):
        metrics = {}
        views = {}
        for corner in self.config["STA_CORNERS"]:
            log = os.path.join(self.step_dir, f"{corner}.log")
            views, corner_metrics = super().run(state_in, corners=[corner], log_to=log, **kwargs)
            metrics.update(corner_metrics)
            # corner.tcl writes fixed report names: keep each corner's set apart
            corner_dir = os.path.join(self.step_dir, corner)
            os.makedirs(corner_dir)
            for report in glob.glob(os.path.join(self.step_dir, "*.rpt")):
                shutil.move(report, corner_dir)
        return views, metrics
