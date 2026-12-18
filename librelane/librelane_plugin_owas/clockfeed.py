# SPDX-License-Identifier: Apache-2.0
"""
Clock feed-through buffer: ``Odb.PlaceClockFeedthrough`` finds the std cell on
the input clock net that feeds an output clock port (directly or via its port
buffer), moves it next to one of the two ports and marks it dont_touch;
optionally swaps the port buffer's master. Insert before detailed placement,
e.g. ``"+OpenROAD.RepairDesignPostGPL": Odb.PlaceClockFeedthrough``.
"""

from typing import List, Optional

from librelane.config import Variable
from librelane.steps import Step

from ._common import PluginOdbpyStep


@Step.factory.register()
class PlaceClockFeedthrough(PluginOdbpyStep):
    id = "Odb.PlaceClockFeedthrough"
    name = "Place Clock Feed-Through Buffer"
    script = "place_clock_feedthrough.py"
    required_vars = ("CLOCK_FEEDTHROUGH_PORTS",)

    config_vars = [
        Variable(
            "CLOCK_FEEDTHROUGH_PORTS",
            Optional[List[str]],
            "Input and output clock port names, e.g. [clk_i, clk_o].",
            default=None,
        ),
        Variable(
            "CLOCK_FEEDTHROUGH_PORT_BUFFER_MASTER",
            Optional[str],
            "New master of the port buffer that drives the output clock port (dont_touch);"
            + " unset keeps the resizer's choice.",
            default=None,
        ),
        Variable(
            "CLOCK_FEEDTHROUGH_NEAR",
            str,
            "Port the cell is moved next to: 'in' or 'out'.",
            default="in",
        ),
    ]
