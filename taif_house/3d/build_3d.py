"""build_3d.py · Taif / Palm House · V11-idea (R-12, 24 Dec 2026) · builds the 3D model of THE IDEA from the project's files.

Run from anywhere:   python taif_house/3d/build_3d.py
Writes (3d/params.yaml `output`): the GLB, the viewer's data file (the same GLB as base64, for 3d/viewer.html) and model_summary.json (for 3d/check_3d.py).

R-12 (24 Dec 2026, owner): REWRITTEN for the idea. Until now this folder held V11's model (the 1.55 m projection on a colonnade, the suite court and
its ladder, the enclosure W3, the outdoor kitchen, the character study): that model is V11's record (branches work / main, the V11 tags).
Nothing is typed in twice: the geometry is READ from the same sources as the plans and the DXFs (3d/params.yaml `sources`):
  data/rooms_gf.csv, data/rooms_ff.csv      the rooms (the coloured plates of the plan views)
  design_gf.typ                             the idea's outline (outline-csv-gf-floor), both floors
  studies/g2_structure.typ <wall-lines>     the walls of both floors (room edges and the outline, minus the open edges)
  presentation.typ                          the ground floor's doors, openings and windows (gf-doors, gf-windows)
  design_ff.typ <ff-data>                   the first floor's doors, the voids, the stair and the lift (studies/ff_family.typ)
  data/windows_idea.csv                     every window's sill and head (the first floor's windows are placed from it too)
  studies/structure.typ <dxf-structure>     columns C1 … C41, the six fins, the columns added in R-11, the RC lift core, the shear walls SW1 … SW8 (R-12)
  studies/g7_roof.typ <roof-data>           the roof: the holes, the attic, the hatch, the roof light, the malqaf head, the service zones
  studies/sections.typ, base.typ            the latitude and true north (the sun)
MODELLED: slabs, walls with their door / window openings and glass, room plates, the structure (columns, fins and pilasters, added columns, the core,
the shear walls), the roofline (copings, the south wings' parapets, the attic screen, the malqaf head, the hatch kerb, the roof light, the zones).
NOT MODELLED (said in the summary's flags): the stair's flights and the lift car (their wells are open in the first-floor slab), door leaves, arches,
furniture and fixtures, beams, the site and the yard (R-13: the outdoor counter and the grill are removed from the design), the facade's finishes.
THE CHARACTER STUDY (30 Dec 2026): 3d/character_3d.py adds the style study's meshes (chr_*, from 3d/character.yaml: V11's palette and language on the
idea's model, simple furnishing blocks, the site); the viewer shows them only with "character" on, so the plain model stays what it was.
Frames: built in the CSV frame (x east, y south, z up); the GLB is Y-up: X = x, Y = height, Z = y (south). Mesh names: <floor>_<kind>_<id>,
floor = gf | ff | roof | all (structure); the viewer groups the meshes by these names.
Needs: pip install trimesh shapely numpy pyyaml mapbox_earcut · typst on PATH
"""
import ast
import base64
import csv
import json
import math
import re
import sys
from pathlib import Path

import numpy as np
import trimesh
import yaml
from shapely.geometry import LineString, MultiPolygon, Polygon, box
from shapely.ops import unary_union

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
HERE = Path(__file__).resolve().parent          # taif_house/3d
ROOT = HERE.parent                              # taif_house
sys.path.insert(0, str(ROOT / "tools"))
from dxf_common import query                    # noqa: E402  (the `typst query` reader the DXF tools use)

P = yaml.safe_load((HERE / "params.yaml").read_text(encoding="utf-8"))
S = P["sources"]
EPS, SNAP = 1e-6, 0.02
NUM = r"(-?\d+(?:\.\d+)?)"


# ---------- reading the project files ----------
def grab(text, name):
    m = re.search(r"#let\s+" + re.escape(name) + r"\s*=\s*\(", text)
    if not m:
        raise SystemExit(f"ERROR: '#let {name} = (' not found")
    i, depth = m.end() - 1, 0
    for j in range(i, len(text)):
        depth += {"(": 1, ")": -1}.get(text[j], 0)
        if depth == 0:
            return text[i:j + 1]
    raise SystemExit(f"ERROR: unbalanced value for {name}")


def read_rooms(path):
    out = []
    with open(ROOT / path, encoding="utf-8", newline="") as f:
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


def pres_block(name):
    """The lines of `#let name = (` … `)` in presentation.typ, comments stripped."""
    L = (ROOT / S["gf_openings"]).read_text(encoding="utf-8").splitlines()
    k = next(i for i, l in enumerate(L) if l.startswith(f"#let {name} = ("))
    out = []
    for l in L[k + 1:]:
        if l.startswith(")"):
            return "\n".join(out)
        out.append(l.split("//")[0])
    raise SystemExit(f"ERROR: presentation.typ {name}: no closing line")


PAIR = r"\(\s*" + NUM + r"\s*,\s*" + NUM + r"\s*\)"
OUTLINE = [tuple(float(v) for v in p) for p in ast.literal_eval(grab((ROOT / S["outline"]).read_text(encoding="utf-8"), "outline-csv-gf-floor"))]
GF, FF = read_rooms(S["rooms_gf"]), read_rooms(S["rooms_ff"])
with open(ROOT / S["windows"], encoding="utf-8", newline="") as f:
    WINDOWS = [w for w in csv.DictReader(f) if w.get("id")]
GF_DOORS = [{"a": (float(a), float(b)), "b": (float(c), float(d)), "kind": k} for a, b, c, d, k in
            re.findall(r"G\(" + PAIR + r",\s*" + PAIR + r",\s*\([^)]*\),\s*\"(\w+)\"\)", pres_block("gf-doors"))]
ffd = query(S["ff_data"], "ff-data")
SHIFT = (ffd["gf-outline"][0][0] - OUTLINE[0][0], ffd["gf-outline"][0][1] - OUTLINE[0][1])   # the plans' placement on the site: taken off again


def unplace(p):
    return (round(p[0] - SHIFT[0], 4), round(p[1] - SHIFT[1], 4))


FF_DOORS = [{"a": unplace(d["a"]), "b": unplace(d["b"]), "kind": "open" if d["open"] else "hinged", "name": d["label"]} for d in ffd["doors"]]
VOIDS = {v["name"]: [unplace(p) for p in v["pts"]] for v in ffd["voids"]}
FIXED = {f["name"]: [unplace(p) for p in f["pts"]] for f in ffd["fixed"]}
LINES = query(S["wall_lines"], "wall-lines")
ST = query(S["structure"], "dxf-structure")
RF = query(S["roof"], "roof-data")
LATITUDE = float(re.search(r"^#let latitude\s*=\s*" + NUM, (ROOT / S["sections"]).read_text(encoding="utf-8"), re.M).group(1))
NORTH = tuple(float(v) for v in re.search(r"^#let north\s*=\s*\(\s*" + NUM + r"\s*,\s*" + NUM + r"\s*\)", (ROOT / S["north"]).read_text(encoding="utf-8"), re.M).groups())

# ---------- levels ----------
L = P["levels"]
FIN, T_SLAB = P["finish"], P["slab_thickness"]
T_OUT, T_IN = P["walls"]["outer"], P["walls"]["inner"]
FINISHED = {"GF": L["gf_floor"], "FF": L["ff_floor"]}
STRUCT_TOP = {"GF": L["gf_floor"] - FIN, "FF": L["ff_floor"] - FIN, "roof": L["roof"]}
STOREY = {"GF": (STRUCT_TOP["GF"], STRUCT_TOP["FF"] - T_SLAB), "FF": (STRUCT_TOP["FF"], STRUCT_TOP["roof"] - T_SLAB)}   # wall bottom, wall top (slab underside)
RLV = RF["levels"]

# ---------- meshes ----------
COLOURS = {"slab": [205, 200, 190, 255], "outer": [120, 112, 100, 255], "wall": [190, 182, 170, 255], "low": [200, 167, 126, 255],
           "glass": [120, 185, 225, 110], "col": [150, 150, 150, 255], "added": [235, 150, 50, 255], "fin": [224, 124, 40, 255],
           "shear": [91, 42, 134, 255], "core": [142, 47, 31, 255], "roof": [176, 168, 152, 255], "zone": [210, 190, 120, 255],
           "room": {"court": [185, 220, 235, 255], "family": [246, 227, 192, 255], "guest": [233, 215, 190, 255], "service": [214, 228, 236, 255],
                    "core": [226, 220, 208, 255], "circ": [240, 237, 229, 255], "tower": [214, 226, 206, 255], "open": [250, 250, 250, 255]}}
TO_GLTF = np.array([[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]], dtype=float)   # (x, y south, z up) -> (X east, Y up, Z south)
scene = trimesh.Scene()
summary = {"version": P["version"], "outline": OUTLINE, "levels": {"finished": FINISHED, "structural_top": STRUCT_TOP, "storey": STOREY, "roof": RLV},
           "meshes": [], "slabs": [], "walls": [], "openings": [], "rooms": {"GF": [], "FF": []},
           "structure": {"columns": [], "added": [], "fins": [], "shear_walls": [], "core": None}, "roof": {}, "flags": []}
outline_poly = Polygon(OUTLINE)
outer_face = outline_poly.buffer(T_OUT / 2, join_style=2)          # the outer face of the outer walls
OUTLINE_EDGES = [(OUTLINE[i], OUTLINE[(i + 1) % len(OUTLINE)]) for i in range(len(OUTLINE))]


def polys(geom):
    if geom.is_empty:
        return []
    if isinstance(geom, Polygon):
        return [geom]
    if isinstance(geom, MultiPolygon):
        return list(geom.geoms)
    return [g for g in getattr(geom, "geoms", []) if isinstance(g, Polygon) and not g.is_empty]


def add(geom, z0, z1, colour, name):
    parts = []
    for poly in polys(geom):
        if poly.area < 1e-8 or z1 - z0 < 1e-6:
            continue
        m = trimesh.creation.extrude_polygon(poly, z1 - z0)
        m.apply_translation([0, 0, z0])
        parts.append(m)
    if not parts:
        return False
    m = trimesh.util.concatenate(parts) if len(parts) > 1 else parts[0]
    vol = float(sum(p.area for p in polys(geom)) * (z1 - z0))
    m.visual.vertex_colors = colour
    m.apply_transform(TO_GLTF)
    scene.add_geometry(m, node_name=name, geom_name=name)
    summary["meshes"].append({"name": name, "z0": round(z0, 4), "z1": round(z1, 4), "volume": round(vol, 5)})
    return True


def rect(b):
    return box(min(b[0], b[2]), min(b[1], b[3]), max(b[0], b[2]), max(b[1], b[3]))


# ---------- slabs: to the outer face of the outer walls; the first floor open over the courtyard, the double-height living, the stair and the lift ----------
def inset(pts, d=T_IN / 2):
    return Polygon(pts).buffer(-d, join_style=2)


shaft = rect([RF["shaft"][0][0], RF["shaft"][0][1], RF["shaft"][2][0], RF["shaft"][2][1]]).buffer(-0.1, join_style=2)   # the malqaf's shaft, inside its walls
stair_well = unary_union([inset(pts) for name, pts in FIXED.items() if name.lower().startswith(("stair", "lift"))])
ff_holes = unary_union([Polygon(p) for p in VOIDS.values()] + [stair_well, shaft])
roof_holes = unary_union([Polygon(h["pts"]) for h in RF["holes"]] + [shaft, Polygon(RF["hatch"]), Polygon(RF["roof-light"]["glass"])])
for name, poly, top, level, note in (
        ("gf_slab", outer_face, STRUCT_TOP["GF"], "gf", "ground slab"),
        ("ff_slab", outer_face.difference(ff_holes), STRUCT_TOP["FF"], "ff", "first-floor slab: open over the courtyard, the double-height living, the stair, the lift and the malqaf shaft; the south court is a terrace on it"),
        ("roof_slab", outer_face.difference(roof_holes), STRUCT_TOP["roof"], "roof", "roof slab: open over the courtyard and the south court; the hatch, the roof light and the malqaf shaft cut out")):
    add(poly, top - T_SLAB, top, COLOURS["slab"], name)
    summary["slabs"].append({"name": name, "level": level, "area": round(poly.area, 4), "z0": round(top - T_SLAB, 4), "z1": round(top, 4), "note": note})

# ---------- room plates (colour by room type, for the plan views) ----------
for fl, rooms in (("GF", GF), ("FF", FF)):
    for i, r in enumerate(rooms):
        poly = Polygon(r["pts"])
        add(poly.buffer(-0.02, join_style=2), FINISHED[fl], FINISHED[fl] + 0.01, COLOURS["room"].get(r["colour"], COLOURS["room"]["service"]), f"{fl.lower()}_room_{i:02d}")
        c = poly.representative_point()
        summary["rooms"][fl].append({"name": r["name"], "colour": r["colour"], "area": round(poly.area, 4), "mesh": f"{fl.lower()}_room_{i:02d}", "c": [round(c.x, 3), round(c.y, 3)]})


# ---------- walls: the wall lines of each floor, cut at the doors, the openings and the windows ----------
def on_outline(vert, at, lo, hi):
    """Does the stretch lie on an edge of the outline? (then it is an outer wall)"""
    mid = (lo + hi) / 2
    for a, b in OUTLINE_EDGES:
        if vert and abs(a[0] - at) < SNAP and abs(b[0] - at) < SNAP and min(a[1], b[1]) - SNAP <= mid <= max(a[1], b[1]) + SNAP:
            return True
        if not vert and abs(a[1] - at) < SNAP and abs(b[1] - at) < SNAP and min(a[0], b[0]) - SNAP <= mid <= max(a[0], b[0]) + SNAP:
            return True
    return False


def merge(ivs):
    out = []
    for lo, hi in sorted(ivs):
        if out and lo <= out[-1][1] + EPS:
            out[-1][1] = max(out[-1][1], hi)
        else:
            out.append([lo, hi])
    return out


def floor_lines(fl):
    """{(vert, at): [stretches]}: the study's wall lines, plus the outline where the study has no room (the stair and the lift on the first floor),
    minus the south court's edge on the south facade (a guard there, not a wall)."""
    D = {}
    for l in LINES[fl.lower()]:
        D.setdefault((l["dir"] == "V", round(l["at"], 4)), []).extend([list(v) for v in l["iv"]])
    for a, b in OUTLINE_EDGES:
        vert = abs(a[0] - b[0]) < EPS
        key = (vert, round(a[0] if vert else a[1], 4))
        D.setdefault(key, []).append(sorted([a[1], b[1]] if vert else [a[0], b[0]]))
    out = {}
    for key, ivs in D.items():
        ivs = merge(ivs)
        if fl == "FF":
            for h in RF["holes"]:                      # an open court on the facade line: no wall on its edge
                hx = [p[0] for p in h["pts"]]
                hy = [p[1] for p in h["pts"]]
                if not key[0] and abs(key[1] - max(hy)) < SNAP and on_outline(False, key[1], min(hx), max(hx)):
                    cut = []
                    for lo, hi in ivs:
                        if min(hx) > lo + EPS:
                            cut.append([lo, min(hi, min(hx))])
                        if max(hx) < hi - EPS:
                            cut.append([max(lo, max(hx)), hi])
                    ivs = [v for v in cut if v[1] - v[0] > EPS]
                    summary["roof"]["court_guard"] = {"a": [min(hx), key[1]], "b": [max(hx), key[1]]}
        out[key] = ivs
    return out


def openings_of(fl):
    """Every door, opening and window of the floor: a, b on a wall line, sill and head above the finished floor."""
    O = P["openings"]
    out = []
    for d in (GF_DOORS if fl == "GF" else FF_DOORS):
        out.append({"floor": fl, "kind": "opening" if d["kind"] == "open" else "door", "id": d.get("name", d["kind"]), "a": d["a"], "b": d["b"], "sill": 0.0,
                    "head": O["open_head"] if d["kind"] == "open" else O["door_head"]})
    for w in WINDOWS:
        if w["floor"] == fl and not w["id"].startswith("W-R"):
            out.append({"floor": fl, "kind": "window", "id": w["id"], "a": (float(w["x0"]), float(w["y0"])), "b": (float(w["x1"]), float(w["y1"])),
                        "sill": float(w["sill"]), "head": float(w["head"])})
    return out


n_walls = 0
for fl in ("GF", "FF"):
    z0, z1 = STOREY[fl]
    lines = floor_lines(fl)
    ops = openings_of(fl)
    for o in ops:
        o["wall"] = None
    k = 0
    for (vert, at), ivs in sorted(lines.items()):
        mine = [o for o in ops if all(abs((p[0] if vert else p[1]) - at) < SNAP for p in (o["a"], o["b"]))]
        for lo, hi in ivs:
            outer = on_outline(vert, at, lo, hi)
            t = T_OUT if outer else T_IN
            kind = "outer" if outer else "wall"
            name = f"{fl.lower()}_{kind}_{k:03d}"
            k += 1

            def piece(u0, u1, w0, w1, colour, nm, tt=t):
                if u1 - u0 < 1e-4 or w1 - w0 < 1e-4:
                    return
                g = box(at - tt / 2, u0, at + tt / 2, u1) if vert else box(u0, at - tt / 2, u1, at + tt / 2)
                add(g, w0, w1, colour, nm)

            cuts = []
            for o in mine:
                u = sorted((o["a"][1], o["b"][1]) if vert else (o["a"][0], o["b"][0]))
                if u[0] >= lo - SNAP and u[1] <= hi + SNAP:
                    cuts.append((max(u[0], lo), min(u[1], hi), o))
                    o["wall"] = name
            cuts.sort(key=lambda c: c[0])
            cur, j = lo - t / 2, 0                          # the stretch runs half a thickness past its ends: the corners close
            for u0, u1, o in cuts:
                piece(cur, u0, z0, z1, COLOURS[kind], f"{name}_s{j}")
                j += 1
                base, sill, head = FINISHED[fl], FINISHED[fl] + o["sill"], min(FINISHED[fl] + o["head"], z1)
                if o["sill"] > 0.01:
                    piece(u0, u1, z0, sill, COLOURS[kind], f"{name}_u{j}")
                else:
                    piece(u0, u1, z0, base, COLOURS[kind], f"{name}_u{j}")      # the finish's depth under a door
                piece(u0, u1, head, z1, COLOURS[kind], f"{name}_h{j}")
                if o["kind"] == "window":
                    piece(u0, u1, sill, head, COLOURS["glass"], f"{fl.lower()}_glass_{o['id']}", tt=P["openings"]["glass"])
                cur = max(cur, u1)
            piece(cur, hi + t / 2, z0, z1, COLOURS[kind], f"{name}_s{j}")
            summary["walls"].append({"floor": fl, "kind": kind, "name": name, "vertical": vert, "at": at, "from": round(lo, 4), "to": round(hi, 4), "t": t,
                                     "z0": round(z0, 4), "z1": round(z1, 4), "openings": [c[2]["id"] for c in cuts]})
            n_walls += 1
    for o in ops:
        summary["openings"].append({k_: (list(v) if isinstance(v, tuple) else v) for k_, v in o.items()})

# the south court's guard on the south facade (first floor, a terrace open to the sky)
g = summary["roof"].get("court_guard")
if g:
    add(LineString([g["a"], g["b"]]).buffer(T_OUT / 2, cap_style=2), STRUCT_TOP["FF"], FINISHED["FF"] + P["guard_height"], COLOURS["low"], "ff_low_court_guard")

# ---------- the structure (studies/structure.typ): all ASSUMED, the engineer's ----------
c_half = P["columns"]["existing"] / 2
added_ids = {a["id"] for a in ST["added"]}
for c in ST["columns"]:
    if c["fin"] or c["id"] in added_ids:
        continue
    top = STOREY["FF"][1] if c["to-roof"] else STOREY["GF"][1]
    add(box(c["x"] - c_half, c["y"] - c_half, c["x"] + c_half, c["y"] + c_half), STRUCT_TOP["GF"], top, COLOURS["col"], f"all_col_{c['id']}")
    summary["structure"]["columns"].append({"id": c["id"], "x": c["x"], "y": c["y"], "z0": STRUCT_TOP["GF"], "z1": top, "to_roof": c["to-roof"]})
for a in ST["added"]:
    zb = STRUCT_TOP["GF"] if a["gf"] else STRUCT_TOP["FF"]
    zt = STOREY["FF"][1] if a["ff"] else STOREY["GF"][1]
    add(rect(a["box"]), zb, zt, COLOURS["added"], f"all_col_{a['id']}")
    summary["structure"]["added"].append({"id": a["id"], "box": a["box"], "z0": zb, "z1": zt, "floors": a["floors"]})
for f in ST["fins"]:
    add(rect(f["box"]), STRUCT_TOP["GF"], STOREY["GF"][1], COLOURS["fin"], f"all_col_{f['id']}_gf")
    add(rect(f["ff-box"]), STOREY["GF"][1], RLV["coping"], COLOURS["fin"], f"all_col_{f['id']}_pilaster")
    summary["structure"]["fins"].append({"id": f["id"], "box": f["box"], "ff_box": f["ff-box"], "top": RLV["coping"]})
for w in ST["shear-walls"]:
    top = STOREY["FF"][1] if w["to"] == "roof" else STOREY["GF"][1]
    add(LineString([w["a"], w["b"]]).buffer(w["t"] / 2 + 0.01, cap_style=2), STRUCT_TOP["GF"], top, COLOURS["shear"], f"all_col_{w['id']}")   # 10 mm proud of the wall each side so that it shows
    summary["structure"]["shear_walls"].append({"id": w["id"], "a": w["a"], "b": w["b"], "t": w["t"], "to": w["to"], "z0": STRUCT_TOP["GF"], "z1": top})
core = Polygon(ST["rc-walls"][0]["pts"])
add(core.buffer(0.11, join_style=2).difference(core.buffer(-0.11, join_style=2)), STRUCT_TOP["GF"], STOREY["FF"][1], COLOURS["core"], "all_col_core")
summary["structure"]["core"] = {"box": ST["core"], "z0": STRUCT_TOP["GF"], "z1": STOREY["FF"][1]}

# ---------- the roofline (studies/g7_roof.typ: every position PROPOSED by that study) ----------
ring = outer_face.difference(outline_poly.buffer(-T_OUT / 2, join_style=2))
north = box(-5, -5, 30, RF["y-step"])
courts = unary_union([Polygon(h["pts"]).buffer(0.01) for h in RF["holes"] if max(p[1] for p in h["pts"]) > RF["y-step"] + EPS])
add(ring.intersection(north), STRUCT_TOP["roof"], RLV["coping"], COLOURS["outer"], "roof_coping_north")
add(ring.difference(north).difference(courts), STRUCT_TOP["roof"], RLV["south"], COLOURS["outer"], "roof_parapet_south")
attic = Polygon(RF["attic"])
ta = P["roof"]["attic_wall"]
add(attic.difference(attic.buffer(-ta, join_style=2)), RLV["roof-fin"], RLV["attic-top"], COLOURS["wall"], "roof_attic_screen")
tower = Polygon(RF["tower-out"])
add(tower.difference(shaft), STRUCT_TOP["roof"], RLV["malqaf"], COLOURS["roof"], "roof_malqaf_head")
add(Polygon(RF["kerb"]).difference(Polygon(RF["hatch"])), RLV["roof-fin"], RLV["kerb"], COLOURS["roof"], "roof_hatch_kerb")
add(Polygon(RF["roof-light"]["kerb"]).difference(Polygon(RF["roof-light"]["glass"])), STRUCT_TOP["roof"], RLV["light"], COLOURS["roof"], "roof_light_kerb")
add(Polygon(RF["roof-light"]["glass"]), RLV["light"] - 0.02, RLV["light"], COLOURS["glass"], "roof_glass_light")
for i, z in enumerate(RF["zones"]):
    add(Polygon(z["pts"]).buffer(-0.05, join_style=2), RLV["roof-fin"], RLV["roof-fin"] + P["roof"]["equipment_height"].get(z["name"], 1.0), COLOURS["zone"], f"roof_zone_{i}")
summary["roof"].update({"attic_top": RLV["attic-top"], "coping": RLV["coping"], "south_parapet": RLV["south"], "malqaf_top": RLV["malqaf"], "hatch": RF["hatch"],
                        "roof_light": RF["roof-light"]["glass"], "zones": [z["name"] for z in RF["zones"]], "holes": [h["name"] for h in RF["holes"]]})

# ---------- flags: what the model does not show, what is assumed ----------
summary["flags"] = [
    "The idea's model (R-12): built from the plans' own files; every structural size is ASSUMED (the engineer's), nothing here is calculated",
    "Purple = the RC shear walls SW1–SW8 of the south half (drawn 10 mm proud of their walls so that they show); dark red = the RC lift core; orange = the fins and the added columns",
    "Existing columns C1 … C41 are drawn as 0.25 × 0.25 squares on their points: size and direction in studies/structure.typ",
    "NOT modelled: the stair's flights and the lift car (their wells are open in the first-floor slab), door leaves, arches, beams, furniture, the site and the yard (R-13, 28 Dec 2026: the outdoor counter and the grill are removed from the design)",
    "Door heads 2.10 and opening heads 2.40 are assumed; window sills and heads are those of data/windows_idea.csv (assumed by window type)",
    "The roof's hatch, zones, walkways and outlets are PROPOSED by studies/g7_roof.typ; the walkways, the outlets and the ladder are not modelled",
]

# ---------- the sun (Taif) in the model frame ----------
nx, ny = NORTH
north_m = (nx, -ny)
east_m = (-north_m[1], north_m[0])
north_bearing = math.degrees(math.atan2(nx, ny))


def sun(day, hour):
    lat, decl = math.radians(LATITUDE), math.radians(23.44 * math.sin(math.radians(360 * (284 + day) / 365)))
    H = math.radians(15 * (hour - 12))
    el = math.asin(math.sin(lat) * math.sin(decl) + math.cos(lat) * math.cos(decl) * math.cos(H))
    cos_az = (math.sin(decl) - math.sin(lat) * math.sin(el)) / (math.cos(lat) * math.cos(el))
    az = math.degrees(math.acos(max(-1, min(1, cos_az))))
    if hour > 12:
        az = 360 - az
    a, h = math.radians(az), el
    d = (math.cos(h) * (north_m[0] * math.cos(a) + east_m[0] * math.sin(a)), math.sin(h), math.cos(h) * (north_m[1] * math.cos(a) + east_m[1] * math.sin(a)))
    return {"azimuth": round(az, 1), "elevation": round(math.degrees(el), 1), "dir": [round(v, 4) for v in d]}


SUN = {f"{season}-{hour:02d}": sun(day, hour) for season, day in P["sun"]["days"].items() for hour in P["sun"]["hours"]}
summary["sun"] = {"latitude": LATITUDE, "true_north_bearing_from_plan_north": round(north_bearing, 1), "positions": SUN}

# ---------- the character study (3d/character_3d.py, character.yaml): a STYLE STUDY, its meshes chr_* beside the plain model ----------
import character_3d   # noqa: E402
CHARACTER = character_3d.build(globals())

# ---------- write ----------
out = ROOT / P["output"]["glb"]
out.parent.mkdir(parents=True, exist_ok=True)
scene.export(out)
glb = out.read_bytes()
rooms_js = [{"floor": fl, "name": r["name"], "colour": r["colour"], "c": r["c"]} for fl in ("GF", "FF") for r in summary["rooms"][fl]]
bm = {k: {"title": v["title"], "eye": [v["eye"][0], v["eye"][2], v["eye"][1]], "target": [v["target"][0], v["target"][2], v["target"][1]]} for k, v in P["views"]["bookmarks"].items()}
bm.update(CHARACTER.get("bookmarks", {}))
data = {"version": P["version"], "levels": {"finished": FINISHED, "structural_top": STRUCT_TOP, "finish": FIN}, "rooms": rooms_js, "flags": summary["flags"],
        "sun": SUN, "true_north": [north_m[0], north_m[1]], "north_bearing": round(north_bearing, 1), "bookmarks": bm, "extent": [list(outer_face.bounds)],
        "character": CHARACTER, "glb": base64.b64encode(glb).decode("ascii")}
(ROOT / P["output"]["viewer_data"]).write_text("// generated by 3d/build_3d.py · do not edit\nwindow.TAIF_HOUSE = " + json.dumps(data) + ";\n", encoding="utf-8")
(ROOT / P["output"]["summary"]).write_text(json.dumps(summary, indent=1, default=str), encoding="utf-8")
n_doors = sum(1 for o in summary["openings"] if o["kind"] != "window")
n_win = sum(1 for o in summary["openings"] if o["kind"] == "window")
st = summary["structure"]
print(f"wrote {out.relative_to(ROOT.parent)}  · {len(glb) // 1024} kB · {len(summary['meshes'])} meshes + {len(summary.get('character', {}).get('meshes', []))} character meshes · 3 slabs · {n_walls} wall stretches · {n_doors} doors / openings · {n_win} windows · "
      f"{len(st['columns'])} columns + {len(st['added'])} added + {len(st['fins'])} fins · {len(st['shear_walls'])} shear walls · the idea ({P['version']})")
sys.exit(0)
