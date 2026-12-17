# SPDX-License-Identifier: Apache-2.0
"""
Stops OpenROAD.RCX when a corner's rules file is missing or was made for another
metal stack: its ``LayerCount`` differs from the routing layer count of the
corner's tech LEF. OpenRCX maps the rules layers by index and does not compare
the count, so the sg13cmos5l PDK default (the 7-layer sg13g2 rules) extracts
TopMetal1 with the thin Metal5 tables and no warning.

Importing this module extends LibreLane's own OpenROAD.RCX.
"""
import os

from librelane.steps.step import StepError


def rules_layer_count(rules: str) -> int:
    """``LayerCount`` of an OpenRCX rules file."""
    if not os.path.isfile(rules):
        raise StepError(f"RCX rules file {rules} does not exist.")
    with open(rules) as f:
        for line in f:
            fields = line.split()
            if len(fields) == 2 and fields[0] == "LayerCount":
                return int(fields[1])
    raise StepError(f"RCX rules file {rules} has no 'LayerCount' line.")


def lef_routing_layer_count(tech_lef: str) -> int:
    """Number of ``TYPE ROUTING`` layers in a tech LEF."""
    with open(tech_lef) as f:
        return sum(1 for line in f if line.split() == ["TYPE", "ROUTING", ";"])


def check_rcx_rules(step) -> None:
    """Raises StepError if a corner's rules do not match its tech LEF."""
    for corner, rules in step.config["RCX_RULESETS"].items():
        tech_lefs = step.toolbox.filter_views(step.config, step.config["TECH_LEFS"], corner)
        # OpenROAD.RCX skips (with a warning) a corner without a tech LEF.
        if not tech_lefs:
            continue
        rules_layers = rules_layer_count(str(rules))
        lef_layers = lef_routing_layer_count(str(tech_lefs[0]))
        if rules_layers != lef_layers:
            raise StepError(
                f"RCX rules {rules} (corner {corner}) are for {rules_layers} metal layers, "
                f"but the tech LEF {tech_lefs[0]} has {lef_layers} routing layers. "
                "Set RCX_RULESETS to the rules of this metal stack."
            )


def _install():
    from librelane.steps.openroad import RCX

    orig_run = RCX.run

    def run(self, state_in, **kwargs):
        check_rcx_rules(self)
        return orig_run(self, state_in, **kwargs)

    RCX.run = run


_install()
