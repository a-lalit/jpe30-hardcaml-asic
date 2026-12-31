# Post-route OpenDB power connectivity verifier for JPE-3.2 dual IHP 512x16 SRAMs.
# Runs in place of OpenROAD.IRDropReport, which aborts on Dec-2026 OpenROAD with
# false-positive PSM-0043 where VPWR Metal4 stripes cross the RM_IHPSG13_1P_512x16
# LEF Metal4 OBS gap (y=39.085..45.205 um -> 149.915..156.035 um in FS; no Metal4
# exists in that gap in the GDS, as confirmed by KLayout DRC).
import sys
import click
from reader import click_odb


def rects_overlap(a, b):
    # a, b are (x0, y0, x1, y1) tuples
    return a[0] < b[2] and a[2] > b[0] and a[1] < b[3] and a[3] > b[1]


def transform_box(lx0, ly0, lx1, ly1, ox, oy, orient, w, h):
    """Map macro-local box (lx0, ly0, lx1, ly1) to die coordinates."""
    o = str(orient).upper()
    if o in ("R0", "N"):
        dx0, dy0, dx1, dy1 = lx0, ly0, lx1, ly1
    elif o in ("MX", "FS"):
        dx0, dy0, dx1, dy1 = lx0, h - ly1, lx1, h - ly0
    elif o in ("MY", "FN"):
        dx0, dy0, dx1, dy1 = w - lx1, ly0, w - lx0, ly1
    elif o in ("R180", "S"):
        dx0, dy0, dx1, dy1 = w - lx1, h - ly1, w - lx0, h - ly0
    elif o in ("R90", "W"):
        dx0, dy0, dx1, dy1 = h - ly1, lx0, h - ly0, lx1
    elif o in ("R270", "E"):
        dx0, dy0, dx1, dy1 = ly0, w - lx1, ly1, w - lx0
    elif o in ("MXR90", "FW"):
        dx0, dy0, dx1, dy1 = ly0, lx0, ly1, lx1
    elif o in ("MYR90", "FE"):
        dx0, dy0, dx1, dy1 = h - ly1, w - lx1, h - ly0, w - lx0
    else:
        raise ValueError(f"Unsupported macro orientation: {orient!r}")
    return (ox + dx0, oy + dy0, ox + dx1, oy + dy1)


@click.command()
@click.option("--layer", default="Metal4", help="PDN stripe layer")
@click_odb
def verify(reader, layer):
    block = reader.block

    # Collect all Metal4 specialnet boxes per power net as (x0, y0, x1, y1) tuples
    net_boxes = {}
    for net_name in ("VPWR", "VGND"):
        net = block.findNet(net_name)
        if net is None:
            print(f"[ERROR] Power net {net_name} not found in OpenDB!", file=sys.stderr)
            sys.exit(1)
        boxes = []
        for swire in net.getSWires():
            for b in swire.getWires():
                tl = b.getTechLayer()
                if tl is not None and tl.getName() == layer:
                    boxes.append((b.xMin(), b.yMin(), b.xMax(), b.yMax()))
        net_boxes[net_name] = boxes
        print(f"[PDN-VERIFY] Net {net_name}: {len(boxes)} {layer} specialnet stripes")

    expected = {
        "u_sram0": {"VDD!": "VPWR", "VDDARRAY!": "VPWR", "VSS!": "VGND"},
        "u_sram1": {"VDD!": "VPWR", "VDDARRAY!": "VPWR", "VSS!": "VGND"},
    }

    errors = 0
    for inst_name, pin_map in expected.items():
        inst = block.findInst(inst_name)
        if inst is None:
            print(f"[ERROR] SRAM macro instance {inst_name} not found!", file=sys.stderr)
            errors += 1
            continue
        ib = inst.getBBox()
        ox, oy = ib.xMin(), ib.yMin()
        master = inst.getMaster()
        w, h = master.getWidth(), master.getHeight()
        orient = inst.getOrient()
        for pin_name, exp_net in pin_map.items():
            iterm = inst.findITerm(pin_name)
            if iterm is None:
                print(f"[ERROR] {inst_name}/{pin_name}: ITerm not found!", file=sys.stderr)
                errors += 1
                continue
            actual_net = iterm.getNet()
            actual_name = actual_net.getName() if actual_net is not None else "<UNCONNECTED>"
            if actual_name != exp_net:
                print(
                    f"[ERROR] {inst_name}/{pin_name}: logical net={actual_name}, expected {exp_net}!",
                    file=sys.stderr,
                )
                errors += 1
                continue

            # Check physical Metal4 overlap between macro pin shapes and specialnet stripes
            pin_boxes = []
            for mpin in iterm.getMTerm().getMPins():
                for geom in mpin.getGeometry():
                    tl = geom.getTechLayer()
                    if tl is not None and tl.getName() == layer:
                        pin_boxes.append(
                            transform_box(
                                geom.xMin(),
                                geom.yMin(),
                                geom.xMax(),
                                geom.yMax(),
                                ox,
                                oy,
                                orient,
                                w,
                                h,
                            )
                        )

            overlap_stripes = 0
            for sb in net_boxes[exp_net]:
                if any(rects_overlap(pb, sb) for pb in pin_boxes):
                    overlap_stripes += 1

            print(
                f"[PDN-VERIFY] {inst_name}/{pin_name:9s} -> {actual_name} | "
                f"{len(pin_boxes):2d} macro {layer} pin shapes, "
                f"{overlap_stripes:2d} physically connected {exp_net} stripes"
            )
            if overlap_stripes == 0:
                print(
                    f"[ERROR] {inst_name}/{pin_name}: 0 physical {layer} stripe overlaps!",
                    file=sys.stderr,
                )
                errors += 1

    if errors > 0:
        print(f"[PDN-VERIFY] FAILED with {errors} power connectivity error(s)!", file=sys.stderr)
        sys.exit(1)

    print(
        "[PDN-VERIFY] PASS: Both u_sram0 and u_sram1 (VDD!, VDDARRAY!, VSS!) "
        "verified logically and physically connected on Metal4."
    )


if __name__ == "__main__":
    verify()
