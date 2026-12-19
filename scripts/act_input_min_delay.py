#!/usr/bin/env python3
"""Derive the min input delays of the act_bank_container SRAM inputs from the eFPGA interface model.

Each act bank takes its clock (Tile_X*Y*_FAB_USER_CLK, a buffered copy of one row UserCLK) and all
its SRAM inputs (Tile_X*Y*_NPU_ACT_*) from the same eFPGA tile. The earliest data change after the
act clock edge is therefore

    min clk->out of the data pin (interface SDC, set_assigned_delay -min, over all UserCLK rows)
  - UserCLK -> FAB_USER_CLK cell_rise (interface lib, at the clock transition and the act clk_i load)

worst over all banks. Valid for the registered NPU_SLICE_DATA_SRAM_BEL outputs (BYPASS_OUT_REG=0),
the only paths the interface SDC samples. Writes one set_input_delay -min per port group, from the
fast corner (smallest result), rounded down to the next 10 ps; sourced by the act constraint.sdc.

Run from the repo root (needs PyYAML):
    python3 scripts/act_input_min_delay.py
"""

import argparse
import gzip
import hashlib
import math
import re
import sys
from pathlib import Path
from typing import NoReturn

import yaml

REPO = Path(__file__).resolve().parent.parent
MODEL_DIR = REPO / "librelane/efpga_subsystem_top/eFPGA_interface"
ACT_CONFIG = REPO / "librelane/act_bank_container/config.yaml"
OUT_SDC = REPO / "librelane/act_bank_container/act_input_min_delay.sdc"

CORNERS = {
    "fast": "nom_fast_1p32V_m40C",
    "typ": "nom_typ_1p20V_25C",
    "slow": "nom_slow_1p08V_125C",
}
SDC_CORNER = "fast"  # earliest data, used for all corners of the act flow
ROUND_NS = 0.01
# eFPGA pin group -> act port (bus ports get [*])
GROUPS = {
    "ADDR": "act_addr",
    "WADDR": "act_waddr",
    "WDATA": "act_wdata",
    "RE": "act_re",
    "WE": "act_we",
}
ACT_CLK_PIN = "clk_i"

DATA_PIN = re.compile(
    r"^Tile_X(\d+)Y(\d+)_NPU_ACT_(WADDR|WDATA|RDATA|ADDR|RE|WE)(\d*)$"
)
SECTION = re.compile(r'^\s*set single "(\w+)"', re.MULTILINE)
TUPLE_BLOCK = re.compile(
    r"foreach \{src pin rise_ns fall_ns\} \{(.*?)\n\s*\} \{", re.DOTALL
)


def fail(msg) -> NoReturn:
    sys.exit(f"act_input_min_delay: {msg}")


def read_lib(path):
    with gzip.open(path, "rt") if path.suffix == ".gz" else open(path) as f:
        return f.read()


def group_body(text, start):
    """Body of the Liberty group whose opening brace is the first one at or after start."""
    i = text.index("{", start) + 1
    depth, j = 1, i
    while depth:
        c = text[j]
        depth += (c == "{") - (c == "}")
        j += 1
    return text[i : j - 1]


def floats(s):
    return [float(v) for v in s.replace("\\", "").replace('"', "").split(",")]


def interp2(idx1, idx2, table, x1, x2):
    def bracket(axis, v):
        for k in range(len(axis) - 1):
            if axis[k] <= v <= axis[k + 1]:
                return k, (v - axis[k]) / (axis[k + 1] - axis[k])
        fail(f"{v} outside the table index {axis}")

    i, fi = bracket(idx1, x1)
    j, fj = bracket(idx2, x2)
    lo = table[i][j] * (1 - fj) + table[i][j + 1] * fj
    hi = table[i + 1][j] * (1 - fj) + table[i + 1][j + 1] * fj
    return lo * (1 - fi) + hi * fi


def sdc_min_delays(path):
    """{corner: {pin: min(rise, fall) over all source clocks}} from the interface SDC."""
    text = path.read_text()
    if "set_timing_derate" in text:
        fail(f"{path} applies a timing derate, the derivation assumes none")
    sections = list(SECTION.finditer(text))
    out = {}
    for k, sec in enumerate(sections):
        end = sections[k + 1].start() if k + 1 < len(sections) else len(text)
        block = TUPLE_BLOCK.search(text, sec.end(), end)
        if block is None:
            fail(f"no delay table in section {sec.group(1)} of {path}")
        words = block.group(1).split()
        if len(words) % 4:
            fail(
                f"section {sec.group(1)}: delay table is not {{src pin rise fall}} tuples"
            )
        mins = {}
        for src, pin, rise, fall in zip(*[iter(words)] * 4):
            if not src.endswith("_UserCLK"):
                fail(f"unexpected launch clock {src}")
            v = min(float(rise), float(fall))
            mins[pin] = min(mins.get(pin, v), v)
        out[sec.group(1)] = mins
    missing = set(CORNERS) - set(out)
    if missing:
        fail(f"{path} has no section for {sorted(missing)}")
    return out


def clock_arcs(lib):
    """{(x, y): (row UserCLK pin, cell_rise table, index_1, index_2)} for every FAB_USER_CLK pin."""
    tmpl = re.search(
        r"lu_table_template \((\w+)\) \{[^}]*?variable_1 : input_net_transition;\s*variable_2 : "
        r"total_output_net_capacitance;\s*index_1 \(([^)]*)\);\s*index_2 \(([^)]*)\);",
        lib,
    )
    if tmpl is None:
        fail("no slew x load lu_table_template in the interface lib")
    arcs = {}
    for m in re.finditer(r'pin \("Tile_X(\d+)Y(\d+)_FAB_USER_CLK"\)', lib):
        body = group_body(lib, m.end())
        timings = re.findall(r"timing \(\)", body)
        rel = re.findall(r'related_pin : "(\S+)"', body)
        if len(timings) != 1 or len(rel) != 1 or not rel[0].endswith("_UserCLK"):
            fail(
                f"Tile_X{m.group(1)}Y{m.group(2)}_FAB_USER_CLK: expected one arc from a UserCLK, got {rel}"
            )
        rise = re.search(r"cell_rise \((\w+)\) \{(.*?)\}", body, re.DOTALL)
        if rise is None or rise.group(1) != tmpl.group(1):
            fail(
                f"Tile_X{m.group(1)}Y{m.group(2)}_FAB_USER_CLK: no cell_rise on template {tmpl.group(1)}"
            )
        own1 = re.search(r"index_1 \(([^)]*)\)", rise.group(2))
        own2 = re.search(r"index_2 \(([^)]*)\)", rise.group(2))
        idx1 = floats(own1.group(1) if own1 else tmpl.group(2))
        idx2 = floats(own2.group(1) if own2 else tmpl.group(3))
        values = re.search(r"values \((.*?)\);", rise.group(2), re.DOTALL)
        if values is None:
            fail(
                f"Tile_X{m.group(1)}Y{m.group(2)}_FAB_USER_CLK: cell_rise has no values"
            )
        rows = re.findall(r'"([^"]+)"', values.group(1))
        table = [floats(r) for r in rows]
        if len(table) != len(idx1) or any(len(r) != len(idx2) for r in table):
            fail(
                f"Tile_X{m.group(1)}Y{m.group(2)}_FAB_USER_CLK: table size does not match its index"
            )
        arcs[(int(m.group(1)), int(m.group(2)))] = (rel[0], table, idx1, idx2)
    if not arcs:
        fail("no FAB_USER_CLK pin in the interface lib")
    return arcs


def act_lib_ports(lib_dir, corner):
    """(clk_i capacitance, {port: width}) from an act_bank_container lib (<lib_dir>/<corner>/*.lib)."""
    path = lib_dir / CORNERS[corner] / f"act_bank_container__{CORNERS[corner]}.lib"
    lib = read_lib(path)
    m = re.search(rf'pin\s*\("?{ACT_CLK_PIN}"?\)\s*\{{', lib)
    if m is None:
        fail(f"no pin {ACT_CLK_PIN} in {path}")
    cap = re.search(r"\bcapacitance : ([\d.]+);", group_body(lib, m.start()))
    if cap is None:
        fail(f"no capacitance on {ACT_CLK_PIN} in {path}")
    widths = {}
    for port in GROUPS.values():
        bus = re.search(rf'bus\s*\("?{re.escape(port)}"?\)\s*\{{', lib)
        if bus:
            t = re.search(r"bus_type : \"?(\w+)\"?;", group_body(lib, bus.start()))
            ty = t and re.search(
                rf"type\s*\(\"?{t.group(1)}\"?\)\s*\{{[^}}]*bit_width : (\d+);", lib
            )
            if not ty:
                fail(f"no bus type width for {port} in {path}")
            widths[port] = int(ty.group(1))
        elif re.search(rf'pin\s*\("?{re.escape(port)}"?\)\s*\{{', lib):
            widths[port] = 1
        else:
            fail(f"act port {port} not in {path}")
    return float(cap.group(1)), widths


def main():
    ap = argparse.ArgumentParser(
        description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter
    )
    ap.add_argument(
        "-o",
        "--output",
        type=Path,
        default=OUT_SDC,
        help=f"SDC fragment (default {OUT_SDC.relative_to(REPO)})",
    )
    ap.add_argument(
        "--act-lib-dir",
        type=Path,
        required=True,
        help="lib views of the act_bank_container build the SDC is for, one dir per corner (clk_i load, port widths)",
    )
    ap.add_argument(
        "--model-dir",
        type=Path,
        default=MODEL_DIR,
        help=f"eFPGA interface model dir (default {MODEL_DIR.relative_to(REPO)})",
    )
    args = ap.parse_args()
    model_dir = args.model_dir.resolve()
    model_sdc = model_dir / "eFPGA_interface.sdc"
    # Repo-relative name only: the header must not carry local paths
    model_name = (
        model_dir.relative_to(REPO)
        if model_dir.is_relative_to(REPO)
        else model_dir.name
    )

    clk_slew = float(
        yaml.safe_load(ACT_CONFIG.read_text())["CLOCK_TRANSITION_CONSTRAINT"]
    )
    sdc = sdc_min_delays(model_sdc)
    result, loads = {}, {}
    for corner, lib_corner in CORNERS.items():
        clk_cap, widths = act_lib_ports(args.act_lib_dir, corner)
        arcs = clock_arcs(read_lib(model_dir / f"eFPGA_interface__{lib_corner}.lib.gz"))
        loads[corner] = clk_cap
        print(
            f"{corner}: act {ACT_CLK_PIN} load {clk_cap} pF, clock transition {clk_slew} ns, {len(arcs)} act banks"
        )
        by_tile = {}
        for pin, v in sdc[corner].items():
            m = DATA_PIN.match(pin)
            if m and m.group(3) in GROUPS:
                by_tile.setdefault((int(m.group(1)), int(m.group(2))), {}).setdefault(
                    m.group(3), {}
                )[pin] = v
        if set(by_tile) != set(arcs):
            fail(
                f"{corner}: tiles with act data pins {sorted(by_tile)} != tiles with FAB_USER_CLK {sorted(arcs)}"
            )
        worst = {}
        for tile, (row_clk, table, idx1, idx2) in sorted(
            arcs.items(), key=lambda kv: kv[0][1]
        ):
            clk = interp2(idx1, idx2, table, clk_slew, clk_cap)
            for grp, port in GROUPS.items():
                pins = by_tile[tile].get(grp, {})
                if len(pins) != widths[port]:
                    fail(
                        f"{corner} Tile_X{tile[0]}Y{tile[1]}: {len(pins)} {grp} pins, act port {port} has {widths[port]}"
                    )
                pin, dmin = min(pins.items(), key=lambda kv: kv[1])
                imin = dmin - clk
                print(
                    f"  Tile_X{tile[0]}Y{tile[1]} ({row_clk} {clk:.3f}) {grp:5s} {pin} {dmin:.3f} -> {imin:+.3f}"
                )
                if grp not in worst or imin < worst[grp][0]:
                    worst[grp] = (imin, tile)
        result[corner] = worst
        print("  worst: " + ", ".join(f"{g} {w[0]:+.3f}" for g, w in worst.items()))

    lines = [
        "# Generated by scripts/act_input_min_delay.py, do not edit.",
        f"# Earliest SRAM input change after the act clock edge, {SDC_CORNER} corner (worst bank, ns, rounded down",
        f"# to {ROUND_NS * 1000:.0f} ps): eFPGA interface model min clk->out - UserCLK->FAB_USER_CLK at {clk_slew} ns clock",
        f"# transition and {loads[SDC_CORNER]} pF act {ACT_CLK_PIN} load. Registered eFPGA outputs only (BYPASS_OUT_REG=0).",
        f"# Model {model_name}, eFPGA_interface.sdc sha256 {hashlib.sha256(model_sdc.read_bytes()).hexdigest()}",
    ]
    for grp, port in GROUPS.items():
        v = math.floor(result[SDC_CORNER][grp][0] / ROUND_NS) * ROUND_NS
        sel = f"{port}[*]" if widths[port] > 1 else port
        others = ", ".join(
            f"{c} {result[c][grp][0]:+.3f}" for c in CORNERS if c != SDC_CORNER
        )
        lines.append(
            f"set_input_delay -min {v:.2f} -clock $clocks [get_ports {{{sel}}}] ;# {others}"
        )
    args.output.write_text("\n".join(lines) + "\n")
    print(f"wrote {args.output}")


if __name__ == "__main__":
    main()
