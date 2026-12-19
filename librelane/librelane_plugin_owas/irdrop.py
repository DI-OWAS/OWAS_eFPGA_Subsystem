# SPDX-License-Identifier: Apache-2.0
"""
Macro power in OpenROAD.IRDropReport (scripts/openroad/irdrop_macro_power.tcl): with
``MACRO_POWER_FILE`` set, every macro instance gets its power from that file through
``set_pdnsim_inst_power`` before the first ``analyze_power_grid``. LibreLane's irdrop.tcl runs
unchanged after it. Unset: as LibreLane (PSM counts only the power STA computes from the libs, zero
for macros whose lib has no power data).

Importing this module extends LibreLane's own step class.
"""
from typing import Optional

from librelane.common import Path
from librelane.config import Variable

from ._common import openroad_script

macro_power_file_variable = Variable(
    "MACRO_POWER_FILE",
    Optional[Path],
    "Macro instance power for the IR drop analysis: lines '<corner> <instance> <power_W>', '#' comments."
    + " The rows of DEFAULT_CORNER are used. Every macro instance needs one, every instance named must"
    + " exist. PSM adds this power to the instance's STA power, so a macro whose lib carries power is"
    + " refused (it would be counted twice). Unset: as LibreLane.",
    default=None,
)


def _install():
    from librelane.steps.openroad import IRDropReport

    IRDropReport.config_vars = IRDropReport.config_vars + [macro_power_file_variable]

    orig_prepare_env = IRDropReport.prepare_env

    def prepare_env(self, env, state):
        env = orig_prepare_env(self, env, state)
        if self.config["MACRO_POWER_FILE"] is not None:
            env["_MACRO_POWER_ORIG_SCRIPT"] = self.get_script_path()
        return env

    IRDropReport.prepare_env = prepare_env

    orig_get_command = IRDropReport.get_command

    def get_command(self):
        command = orig_get_command(self)
        if self.config["MACRO_POWER_FILE"] is not None:
            command[-1] = openroad_script("irdrop_macro_power.tcl")
        return command

    IRDropReport.get_command = get_command


_install()
