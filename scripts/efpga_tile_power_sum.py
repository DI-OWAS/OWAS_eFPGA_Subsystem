#!/usr/bin/env python3
"""Sum the eFPGA macro power from the tile builds' IR drop reports, for the top MACRO_POWER_FILE.

eFPGA power = sum over tile types of (Total power of the tile's OpenROAD.IRDropReport irdrop.rpt)
x (instances of that tile in the stitched eFPGA DEF). The tile reports are vectorless (default
activity) at the tile flow's clock, so the result is a placeholder, not a measured fabric power.

    python3 scripts/efpga_tile_power_sum.py --def <stitch>/final/def/eFPGA.def \\
        --report FLUT51PSDM=<tile run>/NN-openroad-irdropreport/irdrop.rpt --report ...
"""

import argparse
import re
import sys
from pathlib import Path
from typing import NoReturn

POWER_NETS = ("VPWR", "VGND")
COMPONENT_LINE = re.compile(r"^\s*-\s+(\S+)\s+(\S+)")
REPORT_FIELD = re.compile(r"^(Net|Corner|Total power)\s*:\s*(\S+)")


def fail(msg: str) -> NoReturn:
    sys.exit(f"ERROR: {msg}")


def def_tile_counts(def_path: Path) -> dict[str, int]:
    counts: dict[str, int] = {}
    in_components = False
    for line in def_path.read_text().splitlines():
        if line.startswith("COMPONENTS"):
            in_components = True
        elif line.startswith("END COMPONENTS"):
            return counts
        elif in_components and (m := COMPONENT_LINE.match(line)):
            counts[m.group(2)] = counts.get(m.group(2), 0) + 1
    fail(f"{def_path}: no complete COMPONENTS section")


def report_power(rpt: Path) -> tuple[str, float]:
    """Corner and total power of one irdrop.rpt, VPWR and VGND must agree."""
    nets: dict[str, dict[str, str]] = {}
    current: dict[str, str] = {}
    for line in rpt.read_text().splitlines():
        if not (m := REPORT_FIELD.match(line)):
            continue
        if m.group(1) == "Net":
            current = nets.setdefault(m.group(2), {})
        current[m.group(1)] = m.group(2)
    if sorted(nets) != sorted(POWER_NETS):
        fail(f"{rpt}: nets {sorted(nets)}, expected {sorted(POWER_NETS)}")
    corners = {n["Corner"] for n in nets.values()}
    powers = {float(n["Total power"]) for n in nets.values()}
    if len(corners) != 1 or len(powers) != 1:
        fail(f"{rpt}: VPWR/VGND differ in corner or power: {nets}")
    return corners.pop(), powers.pop()


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--def", dest="def_path", type=Path, required=True, help="stitched eFPGA DEF")
    ap.add_argument("--report", action="append", required=True, metavar="TILE=irdrop.rpt")
    args = ap.parse_args()

    reports: dict[str, Path] = {}
    for item in args.report:
        tile, sep, path = item.partition("=")
        if not sep or not tile or not path:
            fail(f"--report {item!r}: expected TILE=path")
        if tile in reports:
            fail(f"--report: {tile} given twice")
        reports[tile] = Path(path)

    counts = def_tile_counts(args.def_path)
    if missing := sorted(set(counts) - set(reports)):
        fail(f"no report for tile types in the DEF: {missing}")
    if extra := sorted(set(reports) - set(counts)):
        fail(f"reports for tile types not in the DEF: {extra}")

    corners = set()
    total = 0.0
    print(f"{'tile':<20} {'count':>5} {'power_W':>10} {'sum_W':>11}")
    for tile in sorted(counts, key=lambda t: -counts[t] * report_power(reports[t])[1]):
        corner, power = report_power(reports[tile])
        corners.add(corner)
        total += power * counts[tile]
        print(f"{tile:<20} {counts[tile]:>5} {power:>10.3e} {power * counts[tile]:>11.4e}")
    if len(corners) != 1:
        fail(f"tile reports from different corners: {sorted(corners)}")
    print(f"total {corners.pop()} {total:.4e} W ({sum(counts.values())} tiles)")


if __name__ == "__main__":
    main()
