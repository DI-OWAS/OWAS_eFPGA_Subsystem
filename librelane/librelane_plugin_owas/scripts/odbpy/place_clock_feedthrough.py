# SPDX-License-Identifier: Apache-2.0
# Runs inside `openroad -python`; invoked by Odb.PlaceClockFeedthrough.
#
# Finds the single core cell on the input clock port net whose output reaches the
# output clock port (directly or through one port buffer), moves it to the
# nearest free row site next to the chosen port (outside placement blockages and
# macros) and sets dont_touch; swaps the port buffer's master if asked. Detailed
# placement then legalizes it in place.
import fnmatch
import sys

import click
from reader import click_odb  # LibreLane's scripts/odbpy, on PYTHONPATH


def fail(msg):
    print(f"[ERROR] {msg}", file=sys.stderr)
    sys.exit(1)


def port_net(block, name):
    bterm = block.findBTerm(name)
    if bterm is None:
        fail(f"port {name} not found")
    return bterm, bterm.getNet()


def core_sinks(net):
    """Input iterms of core (std cell) instances on net."""
    return [
        it
        for it in net.getITerms()
        if it.isInputSignal() and it.getInst().getMaster().isCore()
    ]


def output_net(inst):
    outs = [
        it.getNet() for it in inst.getITerms() if it.isOutputSignal() and it.getNet()
    ]
    if len(outs) != 1:
        fail(f"{inst.getName()}: expected one connected output, got {len(outs)}")
    return outs[0]


def drives_port(net, port):
    # SWIG proxies do not compare equal by object, compare names
    return port in [bt.getName() for bt in net.getBTerms()]


def reaches(net, port):
    if drives_port(net, port):
        return True
    # one port buffer between the feed-through cell and the port
    return any(drives_port(output_net(it.getInst()), port) for it in core_sinks(net))


def port_center(bterm):
    boxes = [box for bpin in bterm.getBPins() for box in bpin.getBoxes()]
    if not boxes:
        fail(f"port {bterm.getName()} has no pin shapes")
    b = boxes[0]
    return (b.xMin() + b.xMax()) // 2, (b.yMin() + b.yMax()) // 2


def obstacles(block):
    rects = [b.getBBox() for b in block.getBlockages()]
    for inst in block.getInsts():
        if inst.getMaster().isBlock():
            rects.append(inst.getBBox())
    return [(r.xMin(), r.yMin(), r.xMax(), r.yMax()) for r in rects]


def overlaps(a, b):
    return a[0] < b[2] and b[0] < a[2] and a[1] < b[3] and b[1] < a[3]


def nearest_site(block, target, width, height):
    """Lower-left of the row site closest (Manhattan) to target where a width x height cell fits free."""
    obs = obstacles(block)
    best = None
    for row in block.getRows():
        r = row.getBBox()
        step = row.getSite().getWidth()
        x = r.xMin()
        while x + width <= r.xMax():
            cell = (x, r.yMin(), x + width, r.yMin() + height)
            d = abs(x + width // 2 - target[0]) + abs(
                r.yMin() + height // 2 - target[1]
            )
            if (best is None or d < best[0]) and not any(
                overlaps(cell, o) for o in obs
            ):
                best = (d, x, r.yMin(), row.getOrient())
            x += step
    if best is None:
        fail("no free row site")
    return best


def swap(reader, inst, master_name):
    master = reader.db.findMaster(master_name)
    if master is None:
        fail(f"master {master_name} not found")
    if not inst.swapMaster(master):
        fail(f"swapMaster {inst.getName()} -> {master_name} failed")


@click.command()
@click_odb
def main(reader):
    cfg = reader.config
    block = reader.block
    in_name, out_name = cfg["CLOCK_FEEDTHROUGH_PORTS"]
    near = cfg["CLOCK_FEEDTHROUGH_NEAR"]
    if near not in ("in", "out"):
        fail(f"CLOCK_FEEDTHROUGH_NEAR must be 'in' or 'out', got {near!r}")

    in_bterm, in_net = port_net(block, in_name)
    out_bterm, _ = port_net(block, out_name)
    cands = [
        it.getInst()
        for it in core_sinks(in_net)
        if reaches(output_net(it.getInst()), out_name)
    ]
    if len(cands) != 1:
        fail(
            f"expected one feed-through cell on {in_name} -> {out_name}, got {[c.getName() for c in cands]}"
        )
    inst = cands[0]
    old_master, old_loc = inst.getMaster().getName(), inst.getLocation()

    port_buf_master = cfg["CLOCK_FEEDTHROUGH_PORT_BUFFER_MASTER"]
    if port_buf_master:
        # swapMaster calls OpenSTA's equivalence check, which needs the liberty cells
        for pattern, libs in cfg["CELL_LIBS"].items():
            if fnmatch.fnmatch(cfg["DEFAULT_CORNER"], pattern):
                for lib in libs:
                    reader.design.evalTclString(f"read_liberty {lib}")
        drivers = [
            it.getInst() for it in out_bterm.getNet().getITerms() if it.isOutputSignal()
        ]
        if len(drivers) != 1 or drivers[0].getName() == inst.getName():
            fail(
                f"expected one port buffer driving {out_name}, got {[d.getName() for d in drivers]}"
            )
        pb = drivers[0]
        old = pb.getMaster().getName()
        swap(reader, pb, port_buf_master)
        pb.setDoNotTouch(True)
        print(
            f"[INFO] port buffer {pb.getName()}: {old} -> {port_buf_master}, dont_touch"
        )

    m = inst.getMaster()
    target = port_center(in_bterm if near == "in" else out_bterm)
    _, x, y, orient = nearest_site(block, target, m.getWidth(), m.getHeight())
    inst.setOrient(orient)
    inst.setLocation(x, y)
    inst.setPlacementStatus("PLACED")
    inst.setDoNotTouch(True)
    dbu = block.getDbUnitsPerMicron()
    print(
        f"[INFO] {inst.getName()}: {old_master} at ({old_loc[0] / dbu}, {old_loc[1] / dbu})"
        f" -> {m.getName()} at ({x / dbu}, {y / dbu}), near {near} port"
        f" {in_name if near == 'in' else out_name} at ({target[0] / dbu}, {target[1] / dbu}), dont_touch"
    )


if __name__ == "__main__":
    main()
