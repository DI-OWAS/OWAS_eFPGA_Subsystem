# SPDX-License-Identifier: Apache-2.0
"""Lib.HierarchicalModel SPEF lookup against the state key form OpenROAD.RCX writes. Run in the flow env:
PYTHONPATH=<repo>/librelane python3 -m pytest <this file>"""
from fnmatch import fnmatch

import pytest
from librelane.steps import StepException

from librelane_plugin_owas.hiermodel import HierarchicalModel, spef_view

RCX_KEY = "nom_*"  # RCX_RULESETS key in the subsystem configs, = the state's SPEF key
SPEF = "/runs/x/62-openroad-rcx/nom/top.nom.spef"


def default_rc() -> str:
    return next(v.default for v in HierarchicalModel.config_vars if v.name == "HIER_MODEL_RC")


def test_default_rc_finds_rcx_state_key():
    assert spef_view({RCX_KEY: SPEF}, default_rc()) == SPEF


def test_default_rc_covers_the_model_corners():
    for corner in ("nom_typ_1p20V_25C", "nom_slow_1p08V_125C", "nom_fast_1p32V_m40C"):
        assert fnmatch(corner, default_rc())


def test_missing_key_lists_state_keys():
    with pytest.raises(StepException, match=r"keys: \['nom_\*'\]"):
        spef_view({RCX_KEY: SPEF}, "nom")
