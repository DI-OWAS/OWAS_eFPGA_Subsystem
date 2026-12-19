# SPDX-License-Identifier: Apache-2.0
"""
``Lib.HierarchicalModel``: the macro's Liberty timing model from its routed views with
``fabric_timing`` in hierarchical mode, in place of ``write_timing_model``.

Child macros (MACROS with instances in the netlist) are timed from their own LIB
views and, where given, their own minimum-delay SDC (``HIER_MODEL_CHILD_SDC``, e.g. a
``fabric_timing`` model of the eFPGA). Pin roles come from the routed netlist: an
input or output without any timing path is static, an input with recovery/removal
checks is a reset (with setup/hold checks too: a mixed reset), every other port is
data. Nets that OpenRCX writes no D_NET for must have no wiring in the DEF (abutted
pins). They get a zero-RC D_NET so the clock tree through them stays annotated.
"""
import importlib.util
import json
import os
import re
import shutil
import subprocess
import sys
from decimal import Decimal
from pathlib import Path
from typing import Dict, List, Mapping, Optional, Set, Tuple

# LibreLane's Path: config values unwrap one-file dir:: globs and must exist, state views must be this type
from librelane.common import Path as LLPath
from librelane.config import Variable
from librelane.logging import info, warn
from librelane.state import DesignFormat, State
from librelane.steps import Step, StepException

from ._common import PLUGIN_DIR

ASYNC_CHECKS = {"recovery", "removal"}
SYNC_CHECKS = {"setup", "hold"}
RESET_EDGES = {"rise", "fall"}
ZERO_RC_OHM = 0.001  # pin-to-pin short, OpenSTA counts a D_NET without a resistor path as partially annotated
DEF_WIRING = re.compile(r"\+\s*(ROUTED|FIXED|COVER)\b")
SDC_FORMAT_ID = "fabric_timing_sdc"  # same id as FABulous.FabricTimingModel: same kind of file

if DesignFormat.factory.get(SDC_FORMAT_ID) is None:
    DesignFormat(
        SDC_FORMAT_ID,
        "sdc",
        "Fabric Timing Model Minimum-Delay SDC",
        multiple=True,
    ).register()


def unescape(name: str) -> str:
    """Name without SPEF/DEF/Verilog backslash escapes, for matching across formats."""
    return re.sub(r"\\(.)", r"\1", name)


def parse_roles(text: str, resets: Mapping[str, str]) -> Tuple[List[str], Dict[str, str], Dict[str, str]]:
    """Static ports, resets and mixed resets from the inventory's roles.txt."""
    static, async_only, mixed = [], [], []
    for line in text.splitlines():
        fields = line.split(" ", 3)
        if fields[0] == "FAIL":
            raise ValueError(f"role derivation failed for {fields[1]} {fields[2]}")
        _, port, count = fields[:3]
        roles = set(re.findall(r"(\w+) \d+", fields[3])) if len(fields) > 3 else set()
        if count == "n=0":
            static.append(port)
        elif roles & ASYNC_CHECKS:
            (mixed if roles & SYNC_CHECKS else async_only).append(port)
    derived = set(async_only) | set(mixed)
    missing = sorted(derived - set(resets))
    if missing:
        raise ValueError(f"reset ports without a HIER_MODEL_RESET_EDGES entry: {missing}")
    unknown = sorted(set(resets) - derived)
    if unknown:
        raise ValueError(f"HIER_MODEL_RESET_EDGES names ports without recovery/removal checks: {unknown}")
    bad = sorted(p for p, edge in resets.items() if edge not in RESET_EDGES)
    if bad:
        raise ValueError(f"HIER_MODEL_RESET_EDGES: edge must be one of {sorted(RESET_EDGES)} for {bad}")
    return (
        sorted(static),
        {p: resets[p] for p in sorted(async_only)},
        {p: resets[p] for p in sorted(mixed)},
    )


def parse_unannotated(text: str) -> Tuple[Dict[str, List[Tuple[str, ...]]], int]:
    """
    Net -> terminals ("PORT", name, dir) / ("PIN", instance, port, dir, cell) from unannotated.txt,
    and the number of drivers without a net.
    """
    nets: Dict[str, List[Tuple[str, ...]]] = {}
    unconnected = 0
    current: Optional[str] = None
    for line in text.splitlines():
        kind, _, rest = line.partition(" ")
        if kind == "UNCONNECTED":
            unconnected += 1
        elif kind == "NET":
            current = rest
            nets[current] = []
        elif kind in ("PIN", "PORT") and current is not None:
            nets[current].append((kind, *rest.split(" ")))
        else:
            raise ValueError(f"unexpected inventory line: {line}")
    return nets, unconnected


def wired_nets(def_text: str) -> Set[str]:
    """Unescaped names of the DEF ``NETS`` with ROUTED/FIXED/COVER wiring."""
    wired: Set[str] = set()
    in_nets = False
    name = None
    for line in def_text.splitlines():
        stripped = line.strip()
        if stripped.startswith("NETS "):
            in_nets = True
        elif stripped.startswith("END NETS"):
            break
        elif in_nets:
            if stripped.startswith("- "):
                name = unescape(stripped.split()[1])
            if name is not None and DEF_WIRING.search(stripped):
                wired.add(name)
    return wired


def zero_rc_dnets(spef: str, nets: Mapping[str, List[Tuple[str, ...]]]) -> Tuple[str, int, int]:
    """
    Appends one zero-RC D_NET per net with loads (driver shorted to every load). Returns the SPEF,
    the number of D_NETs added and the number of nets without loads (nothing to time, left out).
    """
    section = re.search(r"^\*NAME_MAP\s*$(.*?)^(?=\*PORTS|\*D_NET)", spef, re.MULTILINE | re.DOTALL)
    if section is None:
        raise ValueError("SPEF has no *NAME_MAP section")
    ids = {unescape(n): i for i, n in re.findall(r"^\*(\d+) (\S+)$", section.group(1), re.MULTILINE)}
    annotated = set(re.findall(r"^\*D_NET \*(\d+) ", spef, re.MULTILINE))
    parts = [spef.rstrip("\n"), ""]
    added = unloaded = 0
    for net, terms in sorted(nets.items()):
        loads_of_net = [t for t in terms if t[0] == "PIN" and t[3] == "input"]
        loads_of_net += [t for t in terms if t[0] == "PORT" and t[2] == "output"]
        if not loads_of_net:
            unloaded += 1
            continue
        if net not in ids:
            raise ValueError(f"net {net} is not in the SPEF name map")
        if ids[net] in annotated:
            raise ValueError(f"net {net} already has a D_NET")
        ports = [t for t in terms if t[0] == "PORT"]
        if ports:
            raise ValueError(f"net {net} connects port(s) {[t[1] for t in ports]}: needs real extraction")
        pins = []
        for _, inst, port, direction, cell in terms:
            if inst not in ids:
                raise ValueError(f"instance {inst} is not in the SPEF name map")
            pins.append((f"*{ids[inst]}:{port}", direction, cell))
        drivers = [p for p in pins if p[1] == "output"]
        loads = [p for p in pins if p[1] == "input"]
        if len(drivers) != 1 or len(loads) + 1 != len(pins):
            raise ValueError(f"net {net}: expected one output and only inputs, found {[p[:2] for p in pins]}")
        drv = drivers[0][0]
        parts += [f"*D_NET *{ids[net]} 0", "", "*CONN"]
        parts += [f"*I {pin} {'O' if d == 'output' else 'I'} *D {cell}" for pin, d, cell in pins]
        parts += ["", "*CAP", f"1 {drv} 0", "", "*RES"]
        parts += [f"{k} {drv} {pin} {ZERO_RC_OHM}" for k, (pin, _, _) in enumerate(loads, 1)]
        parts += ["", "*END", ""]
        added += 1
    return "\n".join(parts) + "\n", added, unloaded


def spef_view(spefs: Mapping[str, object], rc: str) -> str:
    """The SPEF view a state keys ``rc`` (OpenROAD.RCX keys its views by the RCX_RULESETS keys, e.g. ``nom_*``)."""
    if rc not in spefs:
        raise StepException(f"No SPEF keyed '{rc}' in the input state (keys: {sorted(spefs)}). Set HIER_MODEL_RC to one.")
    return str(spefs[rc])


@Step.factory.register()
class HierarchicalModel(Step):
    """
    Replaces the LIB views with a ``fabric_timing`` hierarchical model per STA corner
    and adds its minimum-delay SDC (``fabric_timing_sdc``), see the module doc. Insert
    it after ``OpenROAD.STAPostPNR`` (before ``Lib.CornerLibraryNames``). The release
    (manifest, reports, inventory) stays in the step directory.
    """

    id = "Lib.HierarchicalModel"
    name = "Hierarchical Timing Model"

    inputs = [DesignFormat.NETLIST, DesignFormat.SPEF, DesignFormat.DEF]
    outputs = [DesignFormat.LIB, DesignFormat.factory.get(SDC_FORMAT_ID)]

    config_vars = [
        Variable(
            "HIER_MODEL_STA",
            Optional[LLPath],
            "Absolute path of the OpenSTA executable for the inventory and ``fabric_timing``. "
            "If unset, the step is skipped.",
            default=None,
        ),
        Variable(
            "HIER_MODEL_STA_VERSION",
            str,
            "Version ``HIER_MODEL_STA -version`` must report.",
            default="3.1.0",
        ),
        Variable(
            "HIER_MODEL_VIEWS",
            Optional[Dict[str, str]],
            "Model view name -> fully qualified STA corner whose CELL_LIBS and macro LIB views the view uses.",
            default=None,
        ),
        Variable(
            "HIER_MODEL_RC",
            str,
            "State key of the SPEF view the model is timed with: an RCX_RULESETS key.",
            default="nom_*",
        ),
        Variable(
            "HIER_MODEL_CHILD_SDC",
            Optional[Dict[str, Dict[str, LLPath]]],
            "Macro name -> (wildcard) STA corner -> the child's minimum-delay SDC (e.g. the "
            "``fabric_timing_sdc`` view of the eFPGA). Children without one are timed from their LIB only.",
            default=None,
        ),
        Variable(
            "HIER_MODEL_RESET_EDGES",
            Dict[str, str],
            "Deasserting edge (rise/fall) of every input with recovery/removal checks. "
            "Must name exactly the derived reset inputs.",
            default={},
        ),
        Variable(
            "HIER_MODEL_PULSE",
            bool,
            "Characterize clock pulse width. Needs pulse checks in every child LIB that the clock reaches.",
            default=True,
        ),
        Variable(
            "HIER_MODEL_GRID",
            Optional[Dict[str, List[Decimal]]],
            "Sweep grid (``clock``, ``data`` slews, ``loads``). Unset: the tool's.",
            default=None,
        ),
        Variable(
            "HIER_MODEL_MAX_TRANSITION",
            Optional[Decimal],
            "Maximum transition written to the model.",
            default=None,
            units="ns",
        ),
        Variable(
            "HIER_MODEL_JOBS",
            int,
            "Parallel ``fabric_timing`` sweep workers.",
            default=4,
        ),
    ]

    def _sta(self) -> str:
        sta = str(self.config["HIER_MODEL_STA"])
        if not os.path.isfile(sta):
            raise StepException(f"OpenSTA executable {sta} does not exist.")
        result = subprocess.run([sta, "-version"], capture_output=True, text=True, check=False)
        version = result.stdout.strip()
        if result.returncode != 0 or version != self.config["HIER_MODEL_STA_VERSION"]:
            raise StepException(
                f"{sta} -version: '{version}' (rc {result.returncode}), expected "
                f"{self.config['HIER_MODEL_STA_VERSION']}."
            )
        return sta

    def _one(self, views: Mapping[str, object], corner: str, what: str) -> str:
        # filter_views expects a list of views per corner
        views = {k: v if isinstance(v, (list, tuple)) else [v] for k, v in views.items()}
        found = self.toolbox.filter_views(self.config, views, corner)
        if len(found) != 1:
            raise StepException(f"{what}: expected one view for {corner}, found {len(found)}.")
        return str(found[0])

    def run(self, state_in: State, **kwargs):
        if self.config["HIER_MODEL_STA"] is None:
            self.warn("HIER_MODEL_STA is not set; skipping.")
            return {}, {}
        if importlib.util.find_spec("fabric_timing") is None:
            raise StepException("fabric_timing is not importable in the flow's Python environment.")
        sta = self._sta()
        views = self.config["HIER_MODEL_VIEWS"]
        if not views:
            raise StepException("Set HIER_MODEL_VIEWS (model view -> STA corner).")
        clocks = self.config["CLOCK_PORT"]
        clocks = [clocks] if isinstance(clocks, str) else list(clocks)
        top = self.config["DESIGN_NAME"]
        netlist = str(state_in[DesignFormat.NETLIST])
        spefs = state_in[DesignFormat.SPEF] or {}
        rc = self.config["HIER_MODEL_RC"]
        spef_in = spef_view(spefs, rc)
        macros = self.config["MACROS"] or {}
        child_sdc = self.config["HIER_MODEL_CHILD_SDC"] or {}
        unknown = sorted(set(child_sdc) - set(macros))
        if unknown:
            raise StepException(f"HIER_MODEL_CHILD_SDC names macros not in MACROS: {unknown}")

        step = Path(self.step_dir)
        inventory = step / "inventory"
        inventory.mkdir(exist_ok=True)
        first = next(iter(views.values()))
        libs = {view: [str(p) for p in self.toolbox.filter_views(self.config, self.config["CELL_LIBS"], corner)]
                for view, corner in views.items()}
        macro_libs = {view: {name: self._one(m.lib, corner, f"MACROS.{name}.lib") for name, m in macros.items()}
                      for view, corner in views.items()}
        first_view = next(iter(views))
        env = os.environ.copy()
        env.update(
            HM_LIBS=" ".join(libs[first_view] + list(macro_libs[first_view].values())),
            HM_NETLIST=netlist,
            HM_TOP=top,
            HM_SPEF=spef_in,
            HM_CLOCKS=" ".join(clocks),
            HM_MACRO_CELLS=" ".join(macros),
            HM_OUT=str(inventory),
        )
        script = os.path.join(PLUGIN_DIR, "scripts", "sta", "hier_model_inventory.tcl")
        self.run_subprocess([sta, "-no_init", "-no_splash", "-exit", script], env=env, **kwargs)
        info(f"Inventory from STA corner {first}.")

        try:
            static, resets, mixed = parse_roles(
                (inventory / "roles.txt").read_text(), self.config["HIER_MODEL_RESET_EDGES"]
            )
        except ValueError as e:
            raise StepException(str(e)) from e
        instances: Dict[str, str] = {}
        for line in (inventory / "macros.txt").read_text().splitlines():
            cell, inst = line.split(" ", 1)
            instances[inst] = cell
        for name in child_sdc:
            if name not in instances.values():
                raise StepException(f"HIER_MODEL_CHILD_SDC: macro {name} has no instance in {top}.")

        nets, unconnected = parse_unannotated((inventory / "unannotated.txt").read_text())
        wired = wired_nets(Path(str(state_in[DesignFormat.DEF])).read_text()) & set(nets)
        if wired:
            raise StepException(f"{len(wired)} routed nets have no D_NET in the SPEF, e.g. {sorted(wired)[:5]}.")
        try:
            text, added, unloaded = zero_rc_dnets(Path(spef_in).read_text(), nets)
        except ValueError as e:
            raise StepException(str(e)) from e
        spef = step / f"{Path(spef_in).stem}.abutted.spef"
        spef.write_text(text)
        info(
            f"{added} abutted nets (no DEF wiring) annotated with zero RC; {unloaded} unannotated nets "
            f"without loads and {unconnected} drivers without a net left out."
        )

        project = {
            "fabric": {
                "top": top,
                "netlist": str(Path(netlist).resolve()),
                "spef": str(spef.resolve()),
                "clocks": clocks,
                "resets": resets,
                "mixed_resets": mixed,
                "static": static,
            },
            "pulse": self.config["HIER_MODEL_PULSE"],
            "corners": {
                view: {
                    "libraries": libs[view],
                    "macros": {
                        inst: {
                            "cell": cell,
                            "liberty": macro_libs[view][cell],
                            **({"sdc": self._one(child_sdc[cell], corner, f"HIER_MODEL_CHILD_SDC.{cell}")}
                               if cell in child_sdc else {}),
                        }
                        for inst, cell in sorted(instances.items())
                    },
                }
                for view, corner in views.items()
            },
        }
        if self.config["HIER_MODEL_GRID"] is not None:
            project["grid"] = {k: [float(v) for v in vs] for k, vs in self.config["HIER_MODEL_GRID"].items()}
        if self.config["HIER_MODEL_MAX_TRANSITION"] is not None:
            project["max_transition_ns"] = float(self.config["HIER_MODEL_MAX_TRANSITION"])
        project_file = step / "fabric_timing_project.json"
        project_file.write_text(json.dumps(project, indent=1) + "\n")
        if not project["pulse"]:
            warn("HIER_MODEL_PULSE is off: the model has no clock pulse width checks.")

        release = step / "release"
        cmd = [sys.executable, "-c", "import sys; from fabric_timing.cli import main; sys.exit(main())",
               str(project_file), "--sta", sta, "-j", str(self.config["HIER_MODEL_JOBS"]), "-o", str(release)]
        for view in views:
            cmd += ["-c", view]
        self.run_subprocess(cmd, **kwargs)

        out_libs, out_sdcs = {}, {}
        for view, corner in views.items():
            for ext, target in (("lib", out_libs), ("sdc", out_sdcs)):
                source = release / view / f"{top}_interface.{ext}"
                if not source.is_file():
                    raise StepException(f"fabric_timing wrote no {source}.")
                published = step / corner / f"{top}__{corner}.{ext}"
                published.parent.mkdir(exist_ok=True)
                shutil.copyfile(source, published)
                target[corner] = LLPath(published)
        metrics = {
            "hier_model__static_ports": len(static),
            "hier_model__resets": len(resets) + len(mixed),
            "hier_model__children": len(instances),
            "hier_model__abutted_nets": added,
            "hier_model__unloaded_unannotated_nets": unloaded,
        }
        return {DesignFormat.LIB: out_libs, DesignFormat.factory.get(SDC_FORMAT_ID): out_sdcs}, metrics
