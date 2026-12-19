#!/usr/bin/env python3
"""Derive the input/output delays of the psum_requant_container ports from the top-level STA.

Reads the per-pin budgets that scripts/psum_io_budget.tcl writes from the top STA (one CSV per corner)
and prints one set_input_delay/set_output_delay -max/-min per port, worst over all container
instances. Times are relative to the clk_i arrival at the container pin in the top:

    input delay        = data arrival - clk arrival
    output delay -max  = period - uncertainty - (setup required - clk arrival)
    output delay -min  = uncertainty - (hold required - clk arrival)

Max delays come from the slow corner, min delays from the fast corner. Fails on a port without a
budget (unconstrained in the top).

Optional OUT_ARRIVAL_FLOOR (ns after clk_i at the container pin) caps output delay -max at
period - uncertainty - OUT_ARRIVAL_FLOOR, so a budget below the fastest feasible output arrival
(macro clock insertion + SRAM CLK->DOUT + port path) does not ask the macro for the impossible.

Usage: python3 scripts/psum_io_delay.py SLOW_CSV FAST_CSV PERIOD UNCERTAINTY [OUT_ARRIVAL_FLOOR]
       > psum_io_delay.sdc
"""

import csv
import sys

INF = 1e29
if len(sys.argv) not in (5, 6):
    sys.exit(__doc__)
slow_csv, fast_csv, period, unc = sys.argv[1], sys.argv[2], float(sys.argv[3]), float(sys.argv[4])
out_max_cap = period - unc - float(sys.argv[5]) if len(sys.argv) == 6 else INF


def rows(path):
    with open(path) as f:
        yield from csv.DictReader(f)


def fin(*xs):
    return [x for x in xs if abs(x) < INF]


dmax, dmin = {}, {}
for r in rows(slow_csv):
    v = {k: float(x) for k, x in r.items() if k not in ("container", "pin", "dir")}
    if r["dir"] == "input":
        arr = fin(v["arr_max_r"], v["arr_max_f"])
        if arr:
            d = max(arr) - v["clk_max"]
            dmax[r["pin"]] = max(dmax.get(r["pin"], -INF), d)
    else:
        req = fin(
            v["arr_max_r"] + v["slk_max_r"] if abs(v["slk_max_r"]) < INF else INF,
            v["arr_max_f"] + v["slk_max_f"] if abs(v["slk_max_f"]) < INF else INF,
        )
        if req:
            d = min(period - unc - (min(req) - v["clk_max"]), out_max_cap)
            dmax[r["pin"]] = max(dmax.get(r["pin"], -INF), d)
for r in rows(fast_csv):
    v = {k: float(x) for k, x in r.items() if k not in ("container", "pin", "dir")}
    if r["dir"] == "input":
        arr = fin(v["arr_min_r"], v["arr_min_f"])
        if arr:
            d = min(arr) - v["clk_min"]
            dmin[r["pin"]] = min(dmin.get(r["pin"], INF), d)
    else:
        req = fin(
            v["arr_min_r"] - v["slk_min_r"] if abs(v["slk_min_r"]) < INF else -INF,
            v["arr_min_f"] - v["slk_min_f"] if abs(v["slk_min_f"]) < INF else -INF,
        )
        if req:
            d = unc - (max(req) - v["clk_min"])
            dmin[r["pin"]] = min(dmin.get(r["pin"], INF), d)


def key(p):
    base, _, idx = p.partition("[")
    return (base, int(idx.rstrip("]")) if idx else -1)


pins = sorted(set(dmax) | set(dmin), key=key)
for p in pins:
    kind = "output" if "rdata" in p else "input"
    for flag, table in (("-max", dmax), ("-min", dmin)):
        if p not in table:
            sys.exit(f"no {flag} budget for {p}: unconstrained in the top")
        print(f"set_{kind}_delay {flag} {table[p]:.3f} -clock $clocks [get_ports {{{p}}}]")
