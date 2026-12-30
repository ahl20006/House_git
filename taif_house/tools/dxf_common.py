"""dxf_common.py · Taif / Palm House · V11-idea · shared by tools/make_dxf.py, make_dxf_ff.py and make_dxf_roof.py (R-12, 24 Dec 2026).

query(file, label)        the value of a `#metadata(...) <label>` of a Typst file (typst query), so nothing is typed in twice
draw_structure(...)       the structure of one floor from studies/structure.typ <dxf-structure>: the columns C1 … C41, the six fins,
                          the columns added in R-11, the RC lift core and RC walls, and the RC shear walls SW1 … SW8 of R-12
out_dir(), shown(path)    the optional output folder (environment variable TAIF_DXF_DIR) and a path for the "wrote …" line
STATE                     the stage named in every DXF title
"""
import json
import os
import shutil
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent          # taif_house
STATE = "V11-idea · R-15b (30 Dec 2026) · design frozen"

STRUCT_LAYERS = {   # name: (ACI colour, linetype, description)
    "STRUCT-COLUMNS": (1, "CONTINUOUS", "existing columns C1 … C41: a 0.30 m marker on the column's point (size and direction: studies/structure.typ)"),
    "STRUCT-COLUMNS-ADDED": (30, "CONTINUOUS", "columns added in R-11, inside the walls, drawn to size (sizes ASSUMED: the engineer's)"),
    "STRUCT-FINS": (5, "CONTINUOUS", "the six fin columns (R-8 / R-10): 0.30 × 0.72 at the ground floor, a pilaster at the first floor"),
    "STRUCT-RC-WALLS": (6, "CONTINUOUS", "RC walls: the lift core W1 (R-11), W3, W4"),
    "STRUCT-SHEAR-WALLS": (200, "CONTINUOUS", "RC shear walls SW1 … SW8 in the south half (R-12), drawn at their thickness; NOT calculated: the engineer's"),
}


def out_dir():
    """The folder named by the environment variable TAIF_DXF_DIR, or None (= taif_house/output)."""
    d = os.environ.get("TAIF_DXF_DIR")
    return Path(d) if d else None


def shown(path):
    try:
        return path.relative_to(ROOT.parent)
    except ValueError:
        return path


def query(rel, label):
    typst = shutil.which("typst")
    if not typst:
        raise SystemExit("ERROR: typst not found on PATH")
    r = subprocess.run([typst, "query", "--root", str(ROOT), str(ROOT / rel), f"<{label}>", "--field", "value", "--one"],
                       capture_output=True, text=True, encoding="utf-8")
    if r.returncode != 0:
        raise SystemExit(f"ERROR: typst query {rel} <{label}> failed: " + r.stderr.strip()[-400:])
    return json.loads(r.stdout)


def box_pts(b):
    return [(b[0], b[1]), (b[2], b[1]), (b[2], b[3]), (b[0], b[3])]


def wall_pts(a, b, t):
    """The rectangle of a wall of thickness t on the centre line a–b (axis-parallel)."""
    h = t / 2
    if abs(a[1] - b[1]) < 1e-9:
        return [(min(a[0], b[0]), a[1] - h), (max(a[0], b[0]), a[1] - h), (max(a[0], b[0]), a[1] + h), (min(a[0], b[0]), a[1] + h)]
    return [(a[0] - h, min(a[1], b[1])), (a[0] + h, min(a[1], b[1])), (a[0] + h, max(a[1], b[1])), (a[0] - h, max(a[1], b[1]))]


def draw_structure(doc, msp, to_dxf, floor):
    """floor: "GF" (everything that starts at the ground) or "FF" (what passes the first floor). to_dxf: CSV point → DXF point.
    Returns the counts drawn."""
    st = query("studies/structure.typ", "dxf-structure")
    for name, (colour, ltype, desc) in STRUCT_LAYERS.items():
        if name not in doc.layers:
            doc.layers.add(name, color=colour, linetype=ltype).description = desc

    def pline(P, layer, name, closed=True):
        e = msp.add_lwpolyline([to_dxf(p) for p in P], close=closed, dxfattribs={"layer": layer})
        e.set_xdata("HOUSE", [(1000, name)])
        return e

    def label(p, text, layer, h=0.09):
        m = msp.add_mtext(text, dxfattribs={"layer": layer, "char_height": h, "attachment_point": 7})
        m.set_location(to_dxf(p))

    n = {"columns": 0, "added": 0, "fins": 0, "rc": 0, "shear": 0}
    added_ids = {a["id"] for a in st["added"]}
    for c in st["columns"]:
        if c["fin"] or c["id"] in added_ids or (floor == "FF" and not c["to-roof"]):
            continue
        x, y = c["x"], c["y"]
        pline(box_pts((x - 0.15, y - 0.15, x + 0.15, y + 0.15)), "STRUCT-COLUMNS", c["id"])
        label((x + 0.17, y - 0.17), c["id"], "STRUCT-COLUMNS")
        n["columns"] += 1
    for a in st["added"]:
        if not a[floor.lower()]:
            continue
        pline(box_pts(a["box"]), "STRUCT-COLUMNS-ADDED", a["id"])
        label((a["box"][2] + 0.03, a["box"][1]), a["id"], "STRUCT-COLUMNS-ADDED", h=0.07)
        n["added"] += 1
    for f in st["fins"]:
        pline(box_pts(f["box"] if floor == "GF" else f["ff-box"]), "STRUCT-FINS", f["id"])
        label((f["box"][0], f["box"][1] - 0.05), f["id"], "STRUCT-FINS")
        n["fins"] += 1
    for w in st["rc-walls"]:
        pline(w["pts"], "STRUCT-RC-WALLS", w["name"], closed=len(w["pts"]) > 2)
        n["rc"] += 1
    for w in st["shear-walls"]:
        if floor == "FF" and w["to"] != "roof":
            continue
        e = pline(wall_pts(w["a"], w["b"], w["t"]), "STRUCT-SHEAR-WALLS", w["id"])
        e.set_xdata("HOUSE", [(1000, w["id"]), (1040, w["t"]), (1000, w["floors"])])
        label(((w["a"][0] + w["b"][0]) / 2 + 0.1, (w["a"][1] + w["b"][1]) / 2 + 0.12), f"{w['id']} · RC {w['t']:.2f} · {w['floors']}", "STRUCT-SHEAR-WALLS")
        n["shear"] += 1
    return n
