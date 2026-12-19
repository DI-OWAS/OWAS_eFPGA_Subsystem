#!/usr/bin/env python3
"""Fail if a macro signal pin contains no routing track of its own layer at its placed position.

OpenROAD's detailed router warns "Term ... has no pins on routing grid" (DRT-0418) for such pins and
then often cannot route into them cleanly. A pin passes if one of its rectangles contains a track of
its layer in either direction (preferred or wrong-way), the same test as DRT's io::Parser::checkFig.

Placements come from the top config.yaml (MACROS.<name>.instances, orientation N/R0 only). Tracks come
from the PDK tracks.info (layer, direction, offset, pitch).

usage: macro_pin_track_check.py --config config.yaml --tracks tracks.info --lef NAME=path.lef ...
       [--shift INSTANCE_REGEX DX DY] [--pin-shift PIN_REGEX DY] (what-if moves, um)
"""

import argparse
import re
import sys

import yaml

DBU = 1000  # nm per um, all comparisons in integer nm


def nm(value):
    return round(float(value) * DBU)


def read_tracks(path):
    tracks = {}
    with open(path) as handle:
        lines = handle.readlines()
    for line in lines:
        fields = line.split()
        if not fields:
            continue
        if len(fields) != 4 or fields[1] not in ("X", "Y"):
            sys.exit(f"ERROR: bad tracks.info line: {line.strip()}")
        tracks[(fields[0], fields[1])] = (nm(fields[2]), nm(fields[3]))
    return tracks


def read_lef_pins(path):
    with open(path) as handle:
        text = handle.read()
    pins = {}
    for match in re.finditer(r"^  PIN (\S+)\n(.*?)^  END \1\s*$", text, re.MULTILINE | re.DOTALL):
        body = match.group(2)
        if re.search(r"USE\s+(POWER|GROUND)", body):
            continue
        rects, layer = [], None
        for line in body.splitlines():
            fields = line.split()
            if fields[:1] == ["LAYER"]:
                layer = fields[1]
            elif fields[:1] == ["RECT"]:
                rects.append((layer, *(nm(v) for v in fields[1:5])))
        if rects:
            pins[match.group(1)] = rects
    if not pins:
        sys.exit(f"ERROR: no signal pins parsed from {path}")
    return pins


def has_track(low, high, offset, pitch):
    first = offset + -(-(low - offset) // pitch) * pitch  # first track >= low
    return first <= high


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--config", required=True)
    parser.add_argument("--tracks", required=True)
    parser.add_argument("--lef", action="append", required=True, metavar="NAME=PATH")
    parser.add_argument("--shift", action="append", nargs=3, default=[], metavar=("INSTANCE_REGEX", "DX", "DY"))
    parser.add_argument("--pin-shift", action="append", nargs=2, default=[], metavar=("PIN_REGEX", "DY"))
    args = parser.parse_args()

    tracks = read_tracks(args.tracks)
    with open(args.config) as handle:
        config = yaml.safe_load(handle)
    lefs = dict(item.split("=", 1) for item in args.lef)
    bad, checked = [], 0
    for name, lef in lefs.items():
        macro = config.get("MACROS", {}).get(name)
        if macro is None or not macro.get("instances"):
            sys.exit(f"ERROR: macro {name} has no instances in {args.config}")
        pins = read_lef_pins(lef)
        for inst, place in macro["instances"].items():
            if place.get("orientation", "N") not in ("N", "R0"):
                sys.exit(f"ERROR: {inst}: orientation {place['orientation']} not supported (N/R0 only)")
            ox, oy = (nm(v) for v in place["location"])
            for regex, dx, dy in args.shift:
                if re.fullmatch(regex, inst):
                    ox, oy = ox + nm(dx), oy + nm(dy)
            for pin, rects in pins.items():
                pdy = sum(nm(dy) for regex, dy in args.pin_shift if re.fullmatch(regex, pin))
                checked += 1
                on_grid = False
                for layer, x1, y1, x2, y2 in rects:
                    if (layer, "X") not in tracks:
                        continue
                    x_off, x_pitch = tracks[(layer, "X")]
                    y_off, y_pitch = tracks[(layer, "Y")]
                    if has_track(ox + x1, ox + x2, x_off, x_pitch) or has_track(
                        oy + y1 + pdy, oy + y2 + pdy, y_off, y_pitch
                    ):
                        on_grid = True
                        break
                if not on_grid:
                    layer, x1, y1, x2, y2 = rects[0]
                    bad.append(f"{inst}/{pin} {layer} ({(ox + x1) / DBU}, {(oy + y1 + pdy) / DBU})")
    if bad:
        print(f"ERROR: {len(bad)} of {checked} macro signal pins contain no track of their layer (DRT-0418):")
        print("  " + "\n  ".join(bad[:40]) + (f"\n  ... {len(bad) - 40} more" if len(bad) > 40 else ""))
        sys.exit(1)
    print(f"macro pins on track: all {checked} signal pins contain a track of their layer")


if __name__ == "__main__":
    main()
