"""build_viewer.py · Taif / Palm House · the idea (final-4, R-16) · writes 3d/viewer/data.js for the interactive viewer 3d/viewer/index.html.

Run from anywhere:   python taif_house/3d/viewer/build_viewer.py
NO DESIGN CHANGE: nothing is typed in twice. The geometry is READ from the frozen files:
  3d/output/model_summary.json            the frozen 3D model (3d/build_3d.py): levels, every wall stretch with its openings, the rooms, the sun
  data/rooms_gf.csv, data/rooms_ff.csv    the rooms' outlines and uses (the tinted floors)
  design_ff.typ <ff-data>                 the first floor's voids (the courtyard's sky, the double-height living), the stair and the lift wells
  studies/g7_roof.typ <roof-data>         the roof: the holes, the attic screen, the malqaf head, the hatch, the roof light, the service zones, the levels
  studies/g7_roof.typ                     the facade language: plinth, band, cornice, the malqaf's slots, the ground level (#let lines)
  studies/structure.typ <dxf-structure>   the six fins and their pilasters, the columns, the RC lift core; `st`: the stair's riser and going
  studies/r4a_review.typ `st`             the stair's place in its well (half landing, first riser)
  presentation.typ gf-furniture           the north liwan's bench; gf-loose: the loose furniture of R-16 (the back liwan's curved sofa and round table, two armchairs)
  design_gf.typ inner-boxes               the courtyard's olive pot and water trough
  base.typ, design_gf.typ                 the site: the land's boundary, the lane, the driveway, the placement of the house (shift)
The viewer's own numbers (colours, assumed heights of the bench, the trough and the pot, the preset views) are in VIEWER below, each marked ASSUMED.
Output: ONE file, data.js (window.TAIF_VIEWER): the solids merged per floor and material (flat triangles, base64), the labels, the presets, the sun.
Frames: built in the CSV frame (x east, y south, z up); written Y-up for three.js: X = x, Y = height, Z = y (south).
Needs: pip install trimesh shapely numpy mapbox_earcut · typst on PATH
"""
import ast
import base64
import csv
import json
import re
import sys
from pathlib import Path

import numpy as np
import trimesh
from shapely.geometry import LineString, MultiPolygon, Polygon, box
from shapely.geometry.polygon import orient
from shapely.ops import unary_union

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
HERE = Path(__file__).resolve().parent          # taif_house/3d/viewer
ROOT = HERE.parent.parent                       # taif_house
sys.path.insert(0, str(ROOT / "tools"))
from dxf_common import query                    # noqa: E402

NUM = r"(-?\d+(?:\.\d+)?)"

# ---------- the viewer's own numbers ----------
VIEWER = {
    "bench_height": 0.45,        # ASSUMED: the liwans' benches (the plans give their depth 0.72 only)
    "loose_height": 0.44,        # ASSUMED: the seat height of the loose sofa and armchairs (R-16); the round table 0.40
    "trough_height": 0.45,       # ASSUMED: the courtyard's water trough (plan size 2.1 × 0.95 from design_gf.typ)
    "pot_height": 0.60,          # ASSUMED: the olive's fixed pot (Ø 1.0 from design_gf.typ); the crown is a plain ball
    "glass_guard": 0.02,
    "proud": {"plinth": 0.02, "slot": 0.01},   # drawn this much proud so that the surfaces do not flicker
    "stair_waist": 0.22,         # ASSUMED: the depth of the stair's stepped slab under each tread
    "court_parapet": True,       # the parapets on the south court's three inner sides: at the south wings' parapet level (ASSUMED)
    "malqaf_slots": {"short": 3, "long": 4},   # studies/g7_roof.typ draws 3 slots on the 1.6 m face; 4 on the 2.4 m face is ASSUMED
    # Edges that the frozen wall lines (and so the plans, the DXF and 3d/build_3d.py) draw as a WALL, but that the design describes as OPEN.
    # The viewer shows them open and says so in its notes; the design files are NOT changed (the owner to confirm).
    "open_edges": [],            # none since R-15 (29 Dec 2026): the owner opened the back liwan to the double height in the plans themselves
}
COLOURS = {   # light and calm, V11's facade language: off-white walls, a light stone base, light grey paving, light blue glass
    "wall": ["#f4f1ea", 1], "slab": ["#eeebe3", 1], "base": ["#e0d6c2", 1], "paving": ["#d2d2ce", 1], "roof": ["#cdcdc8", 1],
    "glass": ["#b7dcf0", 0.38], "core": ["#c9c6bf", 1], "stair": ["#d9cfbb", 1], "bench": ["#c8a77a", 1], "equip": ["#b9bcc0", 1],
    "rail": ["#7d8589", 1], "slot": ["#2f393e", 1], "drive": ["#c8c8c3", 1], "ground": ["#dedbd0", 1], "water": ["#9cc7d8", 1],
    "plant": ["#7d9a6a", 1], "pot": ["#c9a98a", 1], "kerb": ["#a9a79f", 1], "lane": ["#8c6f4d", 1],
    "family": ["#f2dfb6", 1], "suite": ["#ead3d6", 1], "guest": ["#d4e6cf", 1], "service": ["#cfdfea", 1], "circ": ["#ece8dd", 1], "corefloor": ["#d8d2c4", 1],
}
USE = {"family": "family", "guest": "guest", "service": "service", "circ": "circ", "core": "corefloor", "court": "paving", "open": "paving", "void": "paving",
       "tower": "corefloor"}
LEGEND = [["family", "family rooms"], ["suite", "the owner's suite (first floor)"], ["guest", "guest rooms"], ["service", "service rooms"], ["circ", "halls, galleries, passages"],
          ["corefloor", "stair and lift"], ["paving", "courtyard, loggia, south court (paving)"]]


# ---------- reading ----------
def text(rel):
    return (ROOT / rel).read_text(encoding="utf-8")


def grab(src, name):
    m = re.search(r"#let\s+" + re.escape(name) + r"\s*=\s*\(", src)
    if not m:
        raise SystemExit(f"ERROR: '#let {name} = (' not found")
    i, depth = m.end() - 1, 0
    for j in range(i, len(src)):
        depth += {"(": 1, ")": -1}.get(src[j], 0)
        if depth == 0:
            return src[i:j + 1]
    raise SystemExit(f"ERROR: unbalanced value for {name}")


def let_num(src, name):
    m = re.search(r"^#let " + re.escape(name) + r"\s*=\s*" + NUM, src, re.M)
    if not m:
        raise SystemExit(f"ERROR: '#let {name} = <number>' not found")
    return float(m.group(1))


def let_dict(src, name):
    """#let name = (k: number or a / b, …) on one line → dict of floats."""
    body = grab(src, name)[1:-1]
    parts, depth, cur = [], 0, ""
    for ch in body:                              # split at the top-level commas
        depth += {"(": 1, ")": -1}.get(ch, 0)
        if ch == "," and depth == 0:
            parts.append(cur)
            cur = ""
        else:
            cur += ch
    parts.append(cur)
    out = {}
    for part in parts:
        k, _, v = part.partition(":")
        k, v = k.strip(), v.strip()
        if k and re.fullmatch(r"[-\d.\s/*+()]+", v):   # numbers and plain arithmetic only
            out[k] = float(eval(v))
    return out


def boxes_with(src, name, word):
    """The (x0, y0, x1, y1, [label]) entries of a list whose label holds `word`."""
    block = src[src.index(f"#let {name} = ("):]
    block = block[:block.index("\n)")]
    out = []
    for m in re.finditer(r"\(\s*" + NUM + r",\s*" + NUM + r",\s*" + NUM + r",\s*" + NUM + r",\s*\[([^\]]*)\]\)", block):
        if word in m.group(5):
            out.append(([float(m.group(i)) for i in range(1, 5)], m.group(5)))
    return out


def read_rooms(rel):
    out = []
    with open(ROOT / rel, encoding="utf-8", newline="") as f:
        for r in csv.DictReader(f):
            if not r.get("name") or r["name"].startswith("#"):
                continue
            pts = [s.strip() for s in (r.get("pts") or "").split(";") if s.strip()]
            if len(pts) >= 3:
                P_ = [tuple(float(v) for v in s.split()) for s in pts]
            else:
                x, y, w, d = (float(r[k]) for k in ("x", "y", "w", "d"))
                P_ = [(x - w / 2, y - d / 2), (x + w / 2, y - d / 2), (x + w / 2, y + d / 2), (x - w / 2, y + d / 2)]
            out.append({"name": r["name"], "colour": r.get("colour") or "service", "pts": P_})
    return out


M = json.loads((ROOT / "3d/output/model_summary.json").read_text(encoding="utf-8"))
GF, FF = read_rooms("data/rooms_gf.csv"), read_rooms("data/rooms_ff.csv")
ffd = query("design_ff.typ", "ff-data")
RF = query("studies/g7_roof.typ", "roof-data")
ST = query("studies/structure.typ", "dxf-structure")
g7, base_typ, gf_typ = text("studies/g7_roof.typ"), text("base.typ"), text("design_gf.typ")
OUTLINE = [tuple(p) for p in M["outline"]]
SHIFT = tuple(float(v) for v in re.search(r"^#let shift = \(" + NUM + r",\s*" + NUM + r"\)", gf_typ, re.M).groups())
assert abs(ffd["gf-outline"][0][0] - OUTLINE[0][0] - SHIFT[0]) < 1e-6 and abs(ffd["gf-outline"][0][1] - OUTLINE[0][1] - SHIFT[1]) < 1e-6, "the placement (shift) differs"


def unplace(p):
    return (round(p[0] - SHIFT[0], 4), round(p[1] - SHIFT[1], 4))


VOIDS = {v["name"]: [unplace(p) for p in v["pts"]] for v in ffd["voids"]}
FIXED = {f["name"]: [unplace(p) for p in f["pts"]] for f in ffd["fixed"]}
LV, RLV = M["levels"], M["levels"]["roof"]
FIN = {"GF": LV["finished"]["GF"], "FF": LV["finished"]["FF"]}
TOP = LV["structural_top"]                       # GF −0.08, FF 3.52, roof 7.2
STOREY = LV["storey"]                            # wall bottom, wall top of each storey
T_SLAB = M["slabs"][0]["z1"] - M["slabs"][0]["z0"]
T_OUT = max(w["t"] for w in M["walls"])
T_IN = min(w["t"] for w in M["walls"])
GROUND = let_num(g7, "ground")                   # −0.30
PLINTH = let_num(g7, "plinth")                   # +0.60
BAND, CORNICE, SLOT = let_dict(g7, "band"), let_dict(g7, "cornice"), let_dict(g7, "slot")
RAIL = RLV["rail"]
st_s = let_dict(text("studies/structure.typ"), "st")       # r, g, x0, x1, split, gap
st_p = let_dict(text("studies/r4a_review.typ"), "st")      # land-y, clear-n, clear-s (the well in the idea's frame)

# ---------- meshes: merged per (group, material) ----------
BUF = {}
PRISMS = {}
CARVE = {}        # (group, material) → a plan shape taken out of that solid (another solid stands there)
STATS = {"prisms": 0}


def polys(geom):
    if geom.is_empty:
        return []
    if isinstance(geom, Polygon):
        return [geom]
    if isinstance(geom, MultiPolygon):
        return list(geom.geoms)
    return [g for g in getattr(geom, "geoms", []) if isinstance(g, Polygon) and not g.is_empty]


def add(geom, z0, z1, group, mat):
    """A plan shape standing from z0 to z1, for the solid of (group, material). The solids are built at the end (build_solid)."""
    if z1 - z0 < 1e-5:
        return
    for poly in polys(geom):
        if poly.area >= 1e-7:
            PRISMS.setdefault((group, mat), []).append((poly, round(float(z0), 4), round(float(z1), 4)))
            STATS["prisms"] += 1


def build_solid(prisms, carve=None):
    """The OUTER SURFACE of the union of the prisms: no face inside the solid (hidden faces show as hairlines when the picture is smoothed).
    Cut in level bands; in a band the plan is one union; a side face stands on every edge of that union; a top or bottom face only where
    the band above or below has no material."""
    levels = sorted({z for _, a, b in prisms for z in (a, b)})
    bands = []
    for za, zb in zip(levels[:-1], levels[1:]):
        if zb - za < 1e-5:
            continue
        zm = (za + zb) / 2
        foot = unary_union([p for p, a, b in prisms if a < zm < b])
        if carve is not None:
            foot = foot.difference(carve)
        if not foot.is_empty:
            bands.append([za, zb, foot])
    merged = []
    for b in bands:                                   # bands with the same plan, one on the other: one band
        if merged and abs(merged[-1][1] - b[0]) < 1e-6 and merged[-1][2].symmetric_difference(b[2]).area < 1e-7:
            merged[-1][1] = b[1]
        else:
            merged.append(b)
    V, F = [], []

    def tri(a, b, c, n):
        """A triangle in the output frame (X = x, Y = height, Z = y south), turned so that its normal is n."""
        a, b, c = np.array(a), np.array(b), np.array(c)
        if np.dot(np.cross(b - a, c - a), n) < 0:
            b, c = c, b
        k = len(V)
        V.extend([a, b, c])
        F.append((k, k + 1, k + 2))

    def cap(geom, z, up):
        for poly in polys(geom):
            if poly.area < 1e-7:
                continue
            v2, f2 = trimesh.creation.triangulate_polygon(poly)
            for f in f2:
                tri(*[(v2[i][0], z, v2[i][1]) for i in f], np.array([0, 1.0 if up else -1.0, 0]))

    for i, (za, zb, foot) in enumerate(merged):
        for poly in polys(foot):
            poly = orient(poly, 1.0)                  # the outside ring anticlockwise, the holes clockwise: the outward normal is (dy, −dx)
            for ring_ in [poly.exterior, *poly.interiors]:
                c = list(ring_.coords)
                for (x0_, y0_), (x1_, y1_) in zip(c[:-1], c[1:]):
                    n = np.array([y1_ - y0_, 0, -(x1_ - x0_)])
                    if np.linalg.norm(n) < 1e-9:
                        continue
                    tri((x0_, za, y0_), (x1_, za, y1_), (x1_, zb, y1_), n)
                    tri((x0_, za, y0_), (x1_, zb, y1_), (x0_, zb, y0_), n)
        below = merged[i - 1][2] if i > 0 and abs(merged[i - 1][1] - za) < 1e-6 else None
        above = merged[i + 1][2] if i + 1 < len(merged) and abs(merged[i + 1][0] - zb) < 1e-6 else None
        cap(foot.difference(below) if below is not None else foot, za, False)
        cap(foot.difference(above) if above is not None else foot, zb, True)
    return np.array(V, dtype=np.float64), np.array(F, dtype=np.int64)


def add_mesh(m, group, mat):
    """A ready trimesh in the CSV frame (the olive's crown)."""
    v = np.asarray(m.vertices, dtype=np.float64)
    f = np.asarray(m.faces, dtype=np.int64)[:, ::-1]                 # the axis swap mirrors: turn the triangles back
    v = np.column_stack([v[:, 0], v[:, 2], v[:, 1]])[f.reshape(-1)]  # three corners per triangle
    BUF.setdefault((group, mat), []).append(v)


def rect(b):
    return box(min(b[0], b[2]), min(b[1], b[3]), max(b[0], b[2]), max(b[1], b[3]))


def ring(poly, out, inn):
    return poly.buffer(out, join_style=2).difference(poly.buffer(-inn, join_style=2))


outline_poly = Polygon(OUTLINE)
outer_face = outline_poly.buffer(T_OUT / 2, join_style=2)
inner_face = outline_poly.buffer(-T_OUT / 2, join_style=2)
NOTES, ASSUMED = [], []

# ---------- slabs ----------
shaft = rect([RF["shaft"][0][0], RF["shaft"][0][1], RF["shaft"][2][0], RF["shaft"][2][1]]).buffer(-0.1, join_style=2)
stair_well = unary_union([Polygon(p).buffer(-T_IN / 2, join_style=2) for n, p in FIXED.items() if n.lower().startswith(("stair", "lift"))])
ff_holes = unary_union([Polygon(p) for p in VOIDS.values()] + [stair_well, shaft])
roof_holes = unary_union([Polygon(h["pts"]) for h in RF["holes"]] + [shaft, Polygon(RF["hatch"]), Polygon(RF["roof-light"]["glass"])])
add(outer_face, TOP["GF"] - T_SLAB, TOP["GF"], "gf", "base")
add(outer_face.difference(ff_holes), TOP["FF"] - T_SLAB, TOP["FF"], "ff", "slab")
add(outer_face.difference(roof_holes), TOP["roof"] - T_SLAB, TOP["roof"], "roof", "slab")
for name, area in (("ff_slab", outer_face.difference(ff_holes).area), ("roof_slab", outer_face.difference(roof_holes).area)):
    frozen = next(s["area"] for s in M["slabs"] if s["name"] == name)
    assert abs(area - frozen) < 0.01, f"{name}: {area:.3f} m² here, {frozen} in the frozen model"

# ---------- floors tinted by use ----------
LABELS = []
for fl, rooms, grp in (("GF", GF, "gf"), ("FF", FF, "ff")):
    for r in rooms:
        poly = Polygon(r["pts"])
        mat = USE.get(r["colour"], "service")
        if fl == "FF" and r["colour"] == "guest":      # data/rooms_ff.csv gives the owner's suite the plans' "guest" colour: its use is the suite
            assert r["name"].startswith("Suite"), f"first floor: '{r['name']}' has the guest colour and is not the suite"
            mat = "suite"
        add(poly, TOP[fl], FIN[fl], grp, mat)
        c = poly.representative_point()
        c = next((m_["c"] for m_ in M["rooms"][fl] if m_["name"] == r["name"]), [c.x, c.y])
        LABELS.append({"g": grp, "t": r["name"], "p": [round(c[0], 3), round(FIN[fl] + 0.05, 3), round(c[1], 3)], "use": mat})
assert len(GF) == len(M["rooms"]["GF"]) and len(FF) == len(M["rooms"]["FF"]), "the rooms differ from the frozen model"

# ---------- walls, cut at every door, opening and window (as 3d/build_3d.py; from the frozen model's list) ----------
SNAP = 0.02
n_open = {"door": 0, "opening": 0, "window": 0}
wall_fp = {"GF": [], "FF": []}
n_opened = 0
n_lintel = 0
for w in M["walls"]:
    fl, grp = w["floor"], w["floor"].lower()
    z0, z1, t, at, vert, lo, hi = w["z0"], w["z1"], w["t"], w["at"], w["vertical"], w["from"], w["to"]
    if any(e["floor"] == fl and (abs(e["a"][0] - e["b"][0]) < 1e-6) == vert and abs((e["a"][0] if vert else e["a"][1]) - at) < SNAP and
           abs(min(e["a"][1 if vert else 0], e["b"][1 if vert else 0]) - lo) < SNAP and abs(max(e["a"][1 if vert else 0], e["b"][1 if vert else 0]) - hi) < SNAP
           for e in VIEWER["open_edges"]):
        assert not w["openings"], "an open edge with openings in it"
        n_opened += 1
        continue
    mine = [o for o in M["openings"] if o["floor"] == fl and o.get("wall") == w["name"]]

    def piece(u0, u1, w0, w1, mat, tt=t):
        if u1 - u0 < 1e-4 or w1 - w0 < 1e-4:
            return
        add(box(at - tt / 2, u0, at + tt / 2, u1) if vert else box(u0, at - tt / 2, u1, at + tt / 2), w0, w1, grp, mat)

    wall_fp[fl].append(box(at - t / 2, lo - t / 2, at + t / 2, hi + t / 2) if vert else box(lo - t / 2, at - t / 2, hi + t / 2, at + t / 2))
    cuts = []
    for o in mine:
        u = sorted((o["a"][1], o["b"][1]) if vert else (o["a"][0], o["b"][0]))
        cuts.append((max(u[0], lo), min(u[1], hi), o))
    cuts.sort(key=lambda c: c[0])
    cur = lo - t / 2
    for u0, u1, o in cuts:
        piece(cur, u0, z0, z1, "wall")
        sill, head = FIN[fl] + o["sill"], min(FIN[fl] + o["head"], z1)
        if o["sill"] > 0.01:
            piece(u0, u1, z0, sill, "wall")
        else:
            piece(u0, u1, z0, FIN[fl] - 0.004, "wall")                       # the threshold, just under the floor finish
        piece(u0, u1, head, z1, "wall")
        if o["kind"] == "window":
            piece(u0, u1, sill, head, "glass", tt=VIEWER["glass_guard"])
        elif "GUARD" in o["id"]:                                             # the loggia's folding doors onto the void: a fixed guard +1.10
            piece(u0, u1, FIN[fl], FIN[fl] + RAIL, "glass", tt=VIEWER["glass_guard"])
        n_open[o["kind"]] += 1
        cur = max(cur, u1)
    piece(cur, hi + t / 2, z0, z1, "wall")
    if fl == "FF" and not vert and abs(at - 13.0) < SNAP:
        # R-15: the solid wall above the living's glazed doors stands over a void on both sides (no slab edge closes the gap between the
        # ground-floor wall's head and the first-floor wall's foot): the lintel / transfer beam B-N of studies/structure.typ, drawn as wall
        gf_head = next(g_["z1"] for g_ in M["walls"] if g_["floor"] == "GF" and not g_["vertical"] and abs(g_["at"] - at) < SNAP)
        add(box(lo - t / 2, at - t / 2, hi + t / 2, at + t / 2), gf_head, z0, "ff", "wall")
        n_lintel = 1
assert n_lintel == 1, "the wall above the living's glazed doors (y 13.0, first floor) was not found in the frozen model"
assert n_opened == len(VIEWER["open_edges"]), "an open edge of VIEWER was not found among the frozen wall stretches"
loose = [o for o in M["openings"] if not o.get("wall")]
g = M["roof"].get("court_guard")
if g:   # the south court's guard on the south facade
    add(LineString([g["a"], g["b"]]).buffer(T_OUT / 2, cap_style=2), TOP["FF"], FIN["FF"] + RAIL, "ff", "wall")

# ---------- the facade's language (studies/g7_roof.typ): plinth, band, cornice ----------
pp = VIEWER["proud"]["plinth"]
door_gaps = []
for o in M["openings"]:
    if o["floor"] == "GF" and o["kind"] != "window" and o.get("wall", "") and "outer" in (o.get("wall") or ""):
        a, b = o["a"], o["b"]
        door_gaps.append(box(min(a[0], b[0]), min(a[1], b[1]), max(a[0], b[0]), max(a[1], b[1])).buffer(0.4, cap_style=3, join_style=2) if False else
                         (box(a[0] - 0.5, min(a[1], b[1]), a[0] + 0.5, max(a[1], b[1])) if abs(a[0] - b[0]) < 1e-6 else box(min(a[0], b[0]), a[1] - 0.5, max(a[0], b[0]), a[1] + 0.5)))
plinth_ring = outer_face.buffer(pp, join_style=2).difference(outer_face)
add(plinth_ring, GROUND, FIN["GF"], "gf", "base")
add(plinth_ring.difference(unary_union(door_gaps)) if door_gaps else plinth_ring, FIN["GF"], PLINTH, "gf", "base")
add(outer_face.buffer(BAND["proj"], join_style=2).difference(outer_face), BAND["z0"], BAND["z0"] + BAND["h"], "ff", "wall")
courts = [Polygon(h["pts"]) for h in RF["holes"] if max(p[1] for p in h["pts"]) > RF["y-step"] + 1e-6]
court_gap = unary_union([box(c.bounds[0] - 0.01, c.bounds[3] - 0.6, c.bounds[2] + 0.01, c.bounds[3] + 2) for c in courts])
add(outer_face.buffer(CORNICE["proj"], join_style=2).difference(outer_face).difference(court_gap), CORNICE["z0"], CORNICE["z0"] + CORNICE["h"], "roof", "wall")

# ---------- the six fins: 0.72 out at the ground floor, pilasters to the roof (the courtyard kerb's coping) ----------
for f in ST["fins"]:
    gb, fb = f["box"], list(f["ff-box"])
    add(rect(gb), TOP["GF"], STOREY["GF"][1], "gf", "wall")
    if abs(fb[0] - gb[0]) > 1e-6:      # the west side: the first-floor wall is to the west of the pilaster
        fb[0] -= 0.06
    else:
        fb[2] += 0.06
    in_sky = any(Polygon(h["pts"]).buffer(0.2).contains(rect(f["ff-box"]).centroid) for h in RF["holes"])
    add(rect(fb), STOREY["GF"][1], RLV["coping"] if in_sky else STOREY["FF"][1], "ff", "wall")   # to the courtyard kerb's coping; inside the living: to the roof's soffit

# ---------- columns that stand free of the walls (the others are inside the walls: not seen) ----------
half = 0.125
FREE_MIN = 0.03     # m² of a column outside its wall before it is drawn (a 0.25 column in a 0.20 wall shows 0.01: inside the plaster)
n_free = 0
for fl, grp in (("GF", "gf"), ("FF", "ff")):
    walls_u = unary_union(wall_fp[fl]).buffer(0.005)
    fins_u = unary_union([rect(f["box"]) for f in ST["fins"]]).buffer(0.01)
    added = {a["id"] for a in ST["added"]}
    for c in ST["columns"]:
        if c["fin"] or c["id"] in added or (fl == "FF" and not c["to-roof"]):
            continue
        rest = box(c["x"] - half, c["y"] - half, c["x"] + half, c["y"] + half).difference(walls_u).difference(fins_u)
        if rest.area > FREE_MIN:
            add(rest, STOREY[fl][0], STOREY[fl][1], grp, "wall")
            n_free += 1
    for a in ST["added"]:
        if not a["gf" if fl == "GF" else "ff"]:
            continue
        rest = rect(a["box"]).difference(walls_u).difference(fins_u)
        if rest.area > FREE_MIN:
            add(rest, STOREY[fl][0], STOREY[fl][1], grp, "wall")
            n_free += 1

# ---------- the RC lift core: its walls in a grey of their own, the door open on both floors ----------
# The core's walls REPLACE the wall material there (CARVE): one solid beside the other, no hidden face of another colour under a wall's surface.
core = Polygon(ST["rc-walls"][0]["pts"])
core_ring = ring(core, T_IN / 2, T_IN / 2).intersection(inner_face)        # inside the outer wall's inner face: the west facade stays a plain wall
cx0, cy0, cx1, cy1 = core.bounds
for fl, grp in (("GF", "gf"), ("FF", "ff")):
    doors = [o for o in M["openings"] if o["floor"] == fl and o["kind"] != "window" and
             all(cx0 - SNAP <= p[0] <= cx1 + SNAP and cy0 - SNAP <= p[1] <= cy1 + SNAP for p in (o["a"], o["b"]))]
    assert doors, "the lift's door was not found on the core"
    gaps = unary_union([box(min(o["a"][0], o["b"][0]) - 0.3, min(o["a"][1], o["b"][1]), max(o["a"][0], o["b"][0]) + 0.3, max(o["a"][1], o["b"][1])) for o in doors])
    head = FIN[fl] + doors[0]["head"]
    add(core_ring.difference(gaps), STOREY[fl][0], head, grp, "core")
    add(core_ring, head, STOREY[fl][1], grp, "core")
    CARVE[(grp, "wall")] = core_ring
LABELS.append({"g": "ff", "t": "Lift (RC core)", "p": [round((cx0 + cx1) / 2, 3), FIN["FF"] + 0.05, round((cy0 + cy1) / 2, 3)], "use": "corefloor"})

# ---------- the stair: two flights and the half landing (studies/structure.typ `st`, studies/r4a_review.typ `st`) ----------
r_, g_ = st_s["r"], st_s["g"]
n_r = round(FIN["FF"] / r_)                                   # 22 risers
per = n_r // 2                                                # 11 a flight: 10 goings + the landing / the arrival
xw0, xw1 = st_s["x0"], st_s["split"] - st_s["gap"] / 2        # the upper flight: the west half
xe0, xe1 = st_s["split"] + st_s["gap"] / 2, st_s["x1"]        # the lower flight: the east half
y_land, y_north, y_south = st_p["land-y"], st_p["clear-n"], st_p["clear-s"]
y_first = y_land + (per - 1) * g_                             # the first riser = the arrival strip's edge (3.375)
wst = VIEWER["stair_waist"]
for k in range(1, per):                                       # the lower flight rises NORTH from the first riser to the half landing
    add(box(xe0, y_first - k * g_, xe1, y_first - (k - 1) * g_), max(0.0, k * r_ - wst), k * r_, "gf", "stair")
z_land = per * r_
add(box(st_s["x0"], y_north, st_s["x1"], y_land), z_land - wst, z_land, "gf", "stair")
for k in range(1, per):                                       # the upper flight returns SOUTH to the arrival strip on the first floor
    add(box(xw0, y_land + (k - 1) * g_, xw1, y_land + k * g_), z_land + k * r_ - wst, z_land + k * r_, "gf", "stair")
add(box(st_s["x0"], y_first, st_s["x1"], y_south), TOP["FF"] - 0.12, FIN["FF"], "ff", "stair")   # the arrival strip at +3.60
assert abs(z_land + per * r_ - FIN["FF"]) < 1e-6 and abs(y_first - 3.375) < 1e-6, "the stair does not close on the first floor"
LABELS.append({"g": "ff", "t": "Stair (arrival)", "p": [round((st_s["x0"] + st_s["x1"]) / 2, 3), FIN["FF"] + 0.05, round((y_first + y_south) / 2, 3)], "use": "corefloor"})

# ---------- the back liwan's U bench · the courtyard's trough and olive ----------
benches = boxes_with(text("presentation.typ"), "gf-furniture", "bench")
assert len(benches) == 3, f"the liwans' benches: {len(benches)} boxes found, 3 expected (the north liwan's near-U, R-15b; none in the back liwan since R-16)"
# R-16 (30 Dec 2026, owner): no TV-lift cabinet and no built-in bench in the back liwan: LOOSE furniture (presentation.typ gf-loose), plain blocks
_lm = re.search(r"^#let gf-loose = (.*)$", text("presentation.typ"), re.M)
assert _lm, "presentation.typ gf-loose (the loose furniture, R-16) was not found"
_num = lambda pat: [float(v) for v in re.search(pat, _lm.group(1)).groups()]
_sx, _sy, _sr, _sri = _num(r"sofa: \(c: \(([\d.]+), ([\d.]+)\), r: ([\d.]+), ri: ([\d.]+)\)")
_tx, _ty, _tr = _num(r"table: \(c: \(([\d.]+), ([\d.]+)\), r: ([\d.]+)\)")
_ch = _num(r"chairs: \(\(([\d.]+), ([\d.]+), ([\d.]+), ([\d.]+)\), \(([\d.]+), ([\d.]+), ([\d.]+), ([\d.]+)\)\)")
_arc = lambda r: [(_sx + r * np.cos(a), _sy + r * np.sin(a)) for a in np.linspace(0, np.pi, 13)]
add(Polygon(_arc(_sr) + _arc(_sri)[::-1]), FIN["GF"], FIN["GF"] + VIEWER["loose_height"], "gf", "bench")
add(Polygon([(_tx + _tr * np.cos(a), _ty + _tr * np.sin(a)) for a in np.linspace(0, 2 * np.pi, 16, endpoint=False)]), FIN["GF"], FIN["GF"] + 0.40, "gf", "bench")
for k in (0, 4):
    add(box(*_ch[k:k + 4]), FIN["GF"], FIN["GF"] + VIEWER["loose_height"], "gf", "bench")
for b, _ in benches:
    add(rect(b), FIN["GF"], FIN["GF"] + VIEWER["bench_height"], "gf", "bench")
for b, _ in boxes_with(gf_typ, "inner-boxes", "water trough"):
    add(ring(rect(b), 0, 0.1), FIN["GF"], FIN["GF"] + VIEWER["trough_height"], "gf", "base")
    add(rect(b).buffer(-0.1, join_style=2), FIN["GF"], FIN["GF"] + VIEWER["trough_height"] - 0.08, "gf", "water")
for b, _ in boxes_with(gf_typ, "inner-boxes", "olive"):
    cx, cy, rad = (b[0] + b[2]) / 2, (b[1] + b[3]) / 2, (b[2] - b[0]) / 2
    add(Polygon([(cx + rad * np.cos(a), cy + rad * np.sin(a)) for a in np.linspace(0, 2 * np.pi, 12, endpoint=False)]), FIN["GF"], FIN["GF"] + VIEWER["pot_height"], "gf", "pot")
    add(Polygon([(cx + 0.07 * np.cos(a), cy + 0.07 * np.sin(a)) for a in np.linspace(0, 2 * np.pi, 6, endpoint=False)]), FIN["GF"] + VIEWER["pot_height"], FIN["GF"] + 1.7, "gf", "pot")
    crown = trimesh.creation.icosphere(subdivisions=1, radius=0.6)
    crown.apply_translation([cx, cy, FIN["GF"] + 2.1])
    add_mesh(crown, "gf", "plant")
    olive_at = [round(cx, 3), round(cy, 3), round(rad, 3)]
# the loose items as plain boxes (x0, y0, x1, y1, height), for the renders (renders/render_final.py dresses them: cushions, a tree)
FURNITURE = {"benches": [b + [VIEWER["bench_height"]] for b, _ in benches], "loose": {"sofa": [_sx, _sy, _sr, _sri], "table": [_tx, _ty, _tr], "chairs": [_ch[0:4], _ch[4:8]], "height": VIEWER["loose_height"]},
             "trough": [b + [VIEWER["trough_height"]] for b, _ in boxes_with(gf_typ, "inner-boxes", "water trough")], "olive": olive_at}

# ---------- the roof (studies/g7_roof.typ: every position PROPOSED by that study) ----------
north = box(-5, -5, 30, RF["y-step"])
edge = outer_face.difference(inner_face)
courts_u = unary_union([c.buffer(0.01) for c in courts])
add(edge.intersection(north), TOP["roof"], RLV["coping"], "roof", "wall")                      # the north block's coping
add(edge.difference(north).difference(courts_u), TOP["roof"], RLV["south"], "roof", "wall")    # the south wings' parapets
sky = [Polygon(h["pts"]) for h in RF["holes"] if max(p[1] for p in h["pts"]) <= RF["y-step"] + 1e-6]
for s in sky:                                                                                  # the courtyard's sky: kerb to the coping, a guard above
    add(ring(s, T_OUT / 2, T_OUT / 2), STOREY["FF"][1], RLV["coping"], "roof", "wall")
    add(ring(s, 0.02, 0.02), RLV["coping"], RLV["roof-fin"] + RAIL, "roof", "rail")
if VIEWER["court_parapet"]:
    for c in courts:
        add(ring(c, T_IN / 2, T_IN / 2).intersection(inner_face), STOREY["FF"][1], RLV["south"], "roof", "wall")
attic = Polygon(RF["attic"])
add(attic.difference(attic.buffer(-0.20, join_style=2)).difference(unary_union([s.buffer(0.3) for s in sky])), RLV["roof-fin"], RLV["attic-top"], "roof", "wall")
tower_out = Polygon(RF["tower-out"])
finish = inner_face.difference(unary_union([c.buffer(T_IN / 2) for c in courts] + [s.buffer(T_OUT / 2) for s in sky] + [tower_out, Polygon(RF["kerb"]), Polygon(RF["roof-light"]["kerb"])]))
add(finish, TOP["roof"], RLV["roof-fin"], "roof", "roof")
add(tower_out.difference(shaft), TOP["roof"], RLV["malqaf"] - 0.3, "roof", "wall")             # the malqaf head
add(tower_out.buffer(0.1, join_style=2), RLV["malqaf"] - 0.3, RLV["malqaf"], "roof", "wall")   # its cap (studies/g7_roof.typ: 0.1 proud, 0.3 deep)
tx0, ty0, tx1, ty1 = tower_out.bounds
ps = VIEWER["proud"]["slot"]
for (a, b, fixed, horiz) in ((tx0, tx1, ty0, True), (tx0, tx1, ty1, True), (ty0, ty1, tx0, False), (ty0, ty1, tx1, False)):
    n = VIEWER["malqaf_slots"]["short" if b - a < 2 else "long"]
    for k in range(n):
        c = a + (b - a) * (k + 0.5) / n
        add(box(c - 0.1, fixed - ps, c + 0.1, fixed + ps) if horiz else box(fixed - ps, c - 0.1, fixed + ps, c + 0.1), SLOT["sill"], SLOT["head"], "roof", "slot")
add(Polygon(RF["kerb"]).difference(Polygon(RF["hatch"])), RLV["roof-fin"], RLV["kerb"], "roof", "wall")
add(Polygon(RF["hatch"]).buffer(0.05, join_style=2), RLV["kerb"], RLV["kerb"] + 0.04, "roof", "equip")
add(Polygon(RF["roof-light"]["kerb"]).difference(Polygon(RF["roof-light"]["glass"])), TOP["roof"], RLV["light"], "roof", "wall")
add(Polygon(RF["roof-light"]["glass"]), RLV["light"] - 0.02, RLV["light"], "roof", "glass")
EQUIP_H = {"AC outdoor units": 1.2, "water tank": 1.0, "water heater": 1.0, "the cooler": 1.0}  # as 3d/params.yaml roof.equipment_height
for z in RF["zones"]:
    p = Polygon(z["pts"])
    add(p.buffer(-0.05, join_style=2), RLV["roof-fin"], RLV["roof-fin"] + EQUIP_H.get(z["name"], 1.0), "roof", "equip")
    c = p.centroid
    LABELS.append({"g": "roof", "t": z["name"], "p": [round(c.x, 3), RLV["roof-fin"] + EQUIP_H.get(z["name"], 1.0) + 0.05, round(c.y, 3)], "use": "equip"})


def roof_label(t, pts, z):
    c = Polygon(pts).centroid
    LABELS.append({"g": "roof", "t": t, "p": [round(c.x, 3), z, round(c.y, 3)], "use": "equip"})


roof_label("Malqaf head", RF["tower-out"], RLV["malqaf"] + 0.05)
roof_label("Roof light (kids' room)", RF["roof-light"]["glass"], RLV["light"] + 0.05)
roof_label("Hatch + ladder", RF["hatch"], RLV["kerb"] + 0.1)
for h in RF["holes"]:
    roof_label("Courtyard (open to the sky)" if h in [x for x in RF["holes"] if Polygon(x["pts"]) in sky or max(p[1] for p in x["pts"]) <= RF["y-step"] + 1e-6] else "South court (open)", h["pts"], RLV["coping"])

# ---------- the site: the land's boundary, the lane, the driveway (base.typ, placed by design_gf.typ `shift`) ----------
def site(name):
    return [unplace(p) for p in ast.literal_eval(grab(base_typ, name))]


land, lane, drv = site("land"), site("lane"), site("drv")
add(Polygon(land).buffer(60).simplify(2), GROUND - 0.10, GROUND - 0.04, "site", "ground")
add(Polygon(land).difference(outer_face.buffer(pp)), GROUND - 0.04, GROUND, "site", "paving")
add(Polygon(drv), GROUND - 0.04, GROUND - 0.01, "site", "drive")
add(LineString(land + [land[0]]).buffer(0.06, cap_style=2, join_style=2), GROUND, GROUND + 0.20, "site", "kerb")
add(LineString(lane).buffer(0.10, cap_style=2, join_style=2).difference(Polygon(land).buffer(0.061, join_style=2)).union(
    LineString(lane).buffer(0.10, cap_style=2, join_style=2)), GROUND, GROUND + 0.30, "site", "lane")
mid = lane[len(lane) // 2]
LABELS.append({"g": "site", "t": "Lane", "p": [round(mid[0] + 1.5, 3), GROUND + 0.4, round(mid[1], 3)], "use": "site"})
LABELS.append({"g": "site", "t": "Driveway", "p": [round(sum(p[0] for p in drv) / 4, 3), GROUND + 0.1, round(OUTLINE[0][1] + 10, 3)], "use": "site"})
LABELS.append({"g": "site", "t": "Site boundary", "p": [round(land[-1][0] + 6, 3), GROUND + 0.3, round(land[-1][1], 3)], "use": "site"})

# ---------- the sun (Taif) and true north, from the frozen model ----------
tn_deg = M["sun"]["true_north_bearing_from_plan_north"]
tn = [float(np.sin(np.radians(tn_deg))), -float(np.cos(np.radians(tn_deg)))]     # in (x east, y south): plan north is −y
LABELS.append({"g": "site", "t": "N", "p": [round(-6 + 3.4 * tn[0], 3), GROUND + 0.2, round(-4 + 3.4 * tn[1], 3)], "use": "north"})
arrow = Polygon([(-6 + 3.0 * tn[0], -4 + 3.0 * tn[1]), (-6 - 0.5 * tn[1] - 0.2 * tn[0], -4 + 0.5 * tn[0] - 0.2 * tn[1]), (-6, -4), (-6 + 0.5 * tn[1] - 0.2 * tn[0], -4 - 0.5 * tn[0] - 0.2 * tn[1])])
add(arrow, GROUND, GROUND + 0.03, "site", "slot")

# ---------- preset views (CSV frame: x east, y south, height above ±0.00) ----------
x0, y0, x1, y1 = outline_poly.bounds
xm, ym = (x0 + x1) / 2, (y0 + y1) / 2
eye_h = GROUND + 1.6
PRESETS = [
    {"key": "street_north", "title": "North facade, from the street side", "eye": [xm - 1.5, y0 - 17, eye_h], "target": [xm, y0, 4.6]},
    {"key": "street_east", "title": "East facade, from the lane", "eye": [x1 + 23, ym + 1, eye_h], "target": [x1, ym, 4.6]},
    {"key": "street_south", "title": "South facade, from the south", "eye": [xm + 1.5, y1 + 17, eye_h], "target": [xm, y1, 4.6]},
    {"key": "street_west", "title": "West facade, from the driveway side", "eye": [x0 - 23, ym - 1, eye_h], "target": [x0, ym, 4.6]},
    {"key": "court_liwan", "title": "The courtyard from the north liwan", "eye": [7.7, 5.9, 1.6], "target": [6.3, 14.0, 2.2], "inside": True},
    {"key": "court_above", "title": "The courtyard from above", "eye": [6.6, 11.5, 21.0], "target": [6.6, 10.4, 0.0]},
    {"key": "double_height", "title": "The double-height living from the back liwan", "eye": [6.6, 18.3, 1.3], "target": [6.6, 10.0, 4.2], "inside": True},
    {"key": "birds_eye", "title": "Bird's eye, from the north-east", "eye": [x1 + 20, y0 - 20, 25], "target": [xm, ym - 1, 2.5]},
]

# ---------- what could not be modelled from the data · what is assumed ----------
NOTES = [
    "Arches: every door and opening is drawn with a straight head (door heads 2.10, opening heads 2.40: assumed in the frozen model).",
    "Door leaves, window frames and bars, furniture, fixtures, beams, the lift car, handrails: not in the data as 3D, not drawn.",
    "The north liwan's bench (R-15b): a near-U as in the plans: the north piece, the west arm and a short east arm 0.68 m, 0.20 m off the east wall (the malqaf's outlet), the passage's opening free.",
    "R-16: the back liwan's curved sofa and round table and the double height's two armchairs are LOOSE furniture, plain blocks (indicative); the rug, the chandelier and the spare floor box are not drawn; no TV cabinet.",
    "The living's face on the courtyard (R-15 / R-16): plain glass, no frames or mullions; the lintel beam between the fixed screen and the three tall windows is drawn as wall (its black spandrel panel is in the character study only).",
    "The partition and door under the stair (the utility room) and the powder room's WC compartment are not in the rooms' files: not drawn.",
    "Columns inside the walls and the RC shear walls are not seen (the walls cover them); the lift core's walls are tinted grey.",
    "The roof's walkways, outlets, the ladder and the equipment itself: the service zones are plain boxes at the study's heights.",
    "The site: only the land's boundary (a low kerb), the lane's line and the driveway; no boundary walls, gate, palms, old house or yard items.",
]
ASSUMED = [
    f"bench height {VIEWER['bench_height']} m, the loose sofa and armchairs {VIEWER['loose_height']} m (seat), the round table 0.40 m, water trough {VIEWER['trough_height']} m, the olive's pot {VIEWER['pot_height']} m and its crown",
    "the parapets on the south court's three inner sides (at the south wings' parapet level)",
    "the malqaf head's cap and the slots on its four faces (the study draws one face)",
    "window sills and heads: from data/windows_idea.csv (assumed there by window type)",
]

# ---------- write ----------
def b64(a):
    return base64.b64encode(a.tobytes()).decode("ascii")


for key, prisms in PRISMS.items():
    BUF.setdefault(key, []).append(build_solid(prisms, CARVE.get(key))[0])
meshes, tris = [], 0
for (group, mat), parts in sorted(BUF.items()):
    V = np.vstack(parts).astype(np.float32)
    F = V.reshape(-1, 3, 3)
    tris += len(F)
    meshes.append({"g": group, "m": mat, "nv": int(len(V)), "nt": int(len(F)), "v": b64(np.round(V, 4))})
ext = outer_face.bounds
data = {
    "version": M["version"], "title": "Taif / Palm House · the idea (final-4, R-16) · interactive 3D",
    "materials": COLOURS, "legend": LEGEND, "meshes": meshes, "labels": LABELS, "presets": PRESETS,
    "sun": {k: v["dir"] for k, v in M["sun"]["positions"].items()}, "sun_info": {k: [v["azimuth"], v["elevation"]] for k, v in M["sun"]["positions"].items()},
    "latitude": M["sun"]["latitude"], "true_north_deg": tn_deg,
    "extent": {"x": [ext[0], ext[2]], "y": [ext[1], ext[3]], "z": [GROUND, RLV["malqaf"]]},
    "levels": {"GF": FIN["GF"], "FF": FIN["FF"], "roof": RLV["roof-fin"], "ground": GROUND},
    "notes": NOTES, "assumed": ASSUMED, "furniture": FURNITURE,
    "counts": {"walls": len(M["walls"]), "doors": n_open["door"], "openings": n_open["opening"], "windows": n_open["window"],
               "open_edges": len(loose), "rooms": len(GF) + len(FF), "free_columns": n_free, "triangles": tris, "draw_calls": len(meshes)},
}
out = HERE / "data.js"
out.write_text("// generated by 3d/viewer/build_viewer.py from the frozen files · do not edit\nwindow.TAIF_VIEWER = " + json.dumps(data, ensure_ascii=False) + ";\n", encoding="utf-8", newline="\n")
c = data["counts"]
print(f"wrote {out.relative_to(ROOT.parent)} · {out.stat().st_size // 1024} kB · {c['draw_calls']} merged meshes · {c['triangles']} triangles · {c['walls']} wall stretches · "
      f"{c['doors']} doors + {c['openings']} openings + {c['windows']} windows cut · {c['rooms']} room floors · {c['free_columns']} free columns · {len(LABELS)} labels · {M['version']}")
