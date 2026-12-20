#!/usr/bin/env python3
"""Write an SDC that gives the eFPGA AXI soft pins a fixed ASIC-side budget, leaving the lib untouched.

Outputs get set_assigned_delay -max := period - budget_out on every rising_edge arc, inputs get
set_assigned_check -setup := period - budget_in on every setup_rising arc (from the arcs found in the lib).
The lib stays byte-identical, so slews, wire delays and every min/hold value stay identical: a rewritten lib moved
hold by up to 30 ps through OpenSTA's DMP (driver resistance from the cell_rise slope, roots found to 1% of absolute time).
Usage: budget_sdc.py --period 20 --budget-in 4 --budget-out 4 --expect-pins 292 --instance fabric_inst.eFPGA_inst IN.lib OUT.sdc
"""

import argparse
import re
import sys

PIN_RE = re.compile(r'^\s*pin \("(?P<name>[^"]+)"\) \{\s*$')
SOFT_PIN_RE = re.compile(r"^Tile_X\d+Y\d+_(AXI_M|AXIL_S)_")
TIMING_TYPE_RE = re.compile(r"^\s*timing_type : (\w+);\s*$")
RELATED_RE = re.compile(r'^\s*related_pin : "(\w+)";\s*$')
DIRECTION_RE = re.compile(r"^\s*direction : (\w+);\s*$")
CLOCK_RE = re.compile(r"(Tile_X0Y\d+_)?UserCLK")  # one UserCLK, or one pin per fabric row (per-row model)
TARGET_ARC = {"input": "setup_rising", "output": "rising_edge"}


def block_end(lines: list[str], start: int) -> int:
    """Return the index of the line closing the brace block opened on lines[start]."""
    depth = 0
    for i in range(start, len(lines)):
        depth += lines[i].count("{") - lines[i].count("}")
        if depth == 0:
            return i
    raise ValueError(f"Unclosed block at line {start + 1}")


def pin_arcs(lines: list[str], start: int, end: int, name: str) -> tuple[str, list[str]]:
    """Return the direction of one soft pin and the clock pins of its budget arcs."""
    direction = next((m[1] for m in map(DIRECTION_RE.match, lines[start:end]) if m), None)
    if direction not in TARGET_ARC:
        raise ValueError(f"{name}: unexpected direction {direction}")
    clocks = []
    i = start + 1
    while i < end:
        if lines[i].strip() == "timing () {":
            t_end = block_end(lines, i)
            body = lines[i:t_end]
            kind = next((m[1] for m in map(TIMING_TYPE_RE.match, body) if m), "combinational")
            related = next((m[1] for m in map(RELATED_RE.match, body) if m), None)
            if kind == TARGET_ARC[direction]:
                if related is None or not CLOCK_RE.fullmatch(related):
                    raise ValueError(f"{name}: {kind} related to {related}, expected {CLOCK_RE.pattern}")
                clocks.append(related)
            i = t_end
        i += 1
    if not clocks:
        raise ValueError(f"{name}: no {TARGET_ARC[direction]} arc")
    return direction, clocks


def main() -> int:
    """Collect the soft-pin arcs from the lib and write the budget SDC."""
    ap = argparse.ArgumentParser(description="Write an SDC with fixed AXI soft-pin budgets for the eFPGA macro.")
    ap.add_argument("--period", type=float, required=True, help="clock period in ns")
    ap.add_argument("--budget-in", type=float, required=True, help="ASIC-side budget to soft input pins in ns")
    ap.add_argument("--budget-out", type=float, required=True, help="ASIC-side budget from soft output pins in ns")
    ap.add_argument("--expect-pins", type=int, required=True, help="number of soft pins the lib must contain")
    ap.add_argument("--instance", required=True, help="eFPGA instance path in the design")
    ap.add_argument("src")
    ap.add_argument("dst")
    a = ap.parse_args()
    for b in (a.budget_in, a.budget_out):
        if not 0 < b < a.period:
            raise ValueError(f"budget {b} outside (0, {a.period})")
    value = {"input": a.period - a.budget_in, "output": a.period - a.budget_out}
    with open(a.src) as f:
        lines = f.read().split("\n")
    arcs = {"input": [], "output": []}
    pins = 0
    i = 0
    while i < len(lines):
        m = PIN_RE.match(lines[i])
        if m and SOFT_PIN_RE.match(m["name"]):
            end = block_end(lines, i)
            direction, clocks = pin_arcs(lines, i, end, m["name"])
            arcs[direction] += [(clk, m["name"]) for clk in clocks]
            pins += 1
            i = end
        i += 1
    if pins != a.expect_pins:
        raise ValueError(f"found {pins} soft pins, expected {a.expect_pins}")
    flat = {d: " ".join(f"{c} {p}" for c, p in arcs[d]) for d in arcs}
    out = [
        (
            f"# AXI soft pins: setup {value['input']:g} ns, max clk->out {value['output']:g} ns (period {a.period:g},"
            f" ASIC budget in {a.budget_in:g} / out {a.budget_out:g}) by budget_sdc.py, lib unchanged"
        ),
        "apply {{inst out_arcs in_arcs out_ns in_ns n_out n_in} {",
        "    set path [regsub -all {[][\\\\*?]} $inst {\\\\&}]",
        '    if {[llength [get_cells -quiet $path]] != 1} {error "budget_sdc: no instance $inst"}',
        "    foreach {arcs n} [list $out_arcs $n_out $in_arcs $n_in] {",
        '        if {[llength $arcs] != 2 * $n} {error "budget_sdc: arc list length"}',
        "    }",
        "    # one value per corner: multi-corner OpenROAD (resizer steps) requires -corner on assigned delays/checks",
        "    set corners {}",
        "    foreach c [sta::corners] { lappend corners [$c name] }",
        "    foreach {src pin} $out_arcs {",
        "        set clk [get_pins -quiet $path/$src]",
        "        set dst [get_pins -quiet $path/$pin]",
        '        if {[llength $clk] != 1 || [llength $dst] != 1} {error "budget_sdc: missing $src or $pin"}',
        "        foreach c $corners {",
        "            set_assigned_delay -cell -corner $c -max -rise -from $clk -to $dst $out_ns",
        "            set_assigned_delay -cell -corner $c -max -fall -from $clk -to $dst $out_ns",
        "        }",
        "    }",
        "    foreach {src pin} $in_arcs {",
        "        set clk [get_pins -quiet $path/$src]",
        "        set dst [get_pins -quiet $path/$pin]",
        '        if {[llength $clk] != 1 || [llength $dst] != 1} {error "budget_sdc: missing $src or $pin"}',
        "        foreach c $corners {",
        "            set_assigned_check -setup -corner $c -clock rise -rise -from $clk -to $dst $in_ns",
        "            set_assigned_check -setup -corner $c -clock rise -fall -from $clk -to $dst $in_ns",
        "        }",
        "    }",
        '    puts "budget_sdc: [expr {[llength $out_arcs] / 2}] output arcs, [expr {[llength $in_arcs] / 2}] input arcs, corners $corners"',
        (
            f"}}}} {a.instance} {{{flat['output']}}} {{{flat['input']}}} {value['output']:.9f} {value['input']:.9f}"
            f" {len(arcs['output'])} {len(arcs['input'])}"
        ),
    ]
    with open(a.dst, "w") as f:
        f.write("\n".join(out) + "\n")
    print(f"{a.dst}: {pins} soft pins, {len(arcs['output'])} output arcs, {len(arcs['input'])} input arcs")
    return 0


if __name__ == "__main__":
    sys.exit(main())
