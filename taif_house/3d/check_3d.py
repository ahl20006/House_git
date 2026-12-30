"""check_3d.py · Taif / Palm House · V11-idea (R-12, 24 Dec 2026) · checks the 3D model of THE IDEA that 3d/build_3d.py wrote.

Run from anywhere:   python taif_house/3d/check_3d.py          (after build_3d.py)
R-12: REWRITTEN for the idea with build_3d.py (V11's checks of the colonnade, the suite court, the enclosure, the character study went with V11's model).
It reads the GLB and model_summary.json and compares them with the project's files, read here again and independently of the build:
  1. the rooms: every room of data/rooms_gf.csv and data/rooms_ff.csv has its plate, with the CSV's area;
  2. the slabs: the ground slab = the idea's outline to the outer wall face; the first floor and the roof open where the plans say; each slab's
     mesh has the volume of its area;
  3. the outline and the levels: the model's extent, the floor levels, the copings, the attic, the malqaf head;
  4. the windows: every window of data/windows_idea.csv is an opening in a wall, with the schedule's sill and head, and has its glass;
     the roof light is where the schedule has it;
  5. the doors: every door of the plans is an opening in a wall (the doors in a partition inside a room, which the CSVs do not hold, are listed
     and counted against 3d/params.yaml), no opening is wider than its wall stretch;
  6. the walls: every stretch lies on an edge of a room, of the outline or of the courtyard's sky (R-15); no first-floor wall stands inside an open void;
  7. the structure: the columns, the fins, the added columns and the shear walls of studies/structure.typ, each on its floors; no door, window or
     opening in a shear wall on a floor it passes; the suite bedroom's window W-F13 clear of the column C5 (R-12);
  8. the files: the GLB loads with the meshes of the summary, every mesh has a volume; the viewer's data file embeds the same GLB.
Ends with "ALL 3D CHECKS PASSED (<n> checks)" or a list of problems (exit code 1).
Needs: pip install trimesh shapely numpy pyyaml · typst on PATH
"""
import ast
import base64
import csv
import json
import re
import sys
from pathlib import Path

import trimesh
import yaml
from shapely.geometry import LineString, Point, Polygon, box
from shapely.ops import unary_union

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
sys.path.insert(0, str(ROOT / "tools"))
from dxf_common import query                    # noqa: E402

P = yaml.safe_load((HERE / "params.yaml").read_text(encoding="utf-8"))
S = P["sources"]
TOL = 0.006
problems = []
n_ok = 0


def ok(msg):
    global n_ok
    n_ok += 1
    print("  ok  " + msg)


def bad(msg):
    print("  !!  " + msg)
    problems.append(msg)


def check(cond, good, wrong):
    ok(good) if cond else bad(wrong)


for k in ("glb", "viewer_data", "summary"):
    if not (ROOT / P["output"][k]).exists():
        sys.exit(f"3D CHECKS FAILED: {P['output'][k]} is missing: run 3d/build_3d.py first")
M = json.loads((ROOT / P["output"]["summary"]).read_text(encoding="utf-8"))
scene = trimesh.load(ROOT / P["output"]["glb"])
meshes = {m["name"]: m for m in M["meshes"]}


# ---------- the sources, read again ----------
def grab(text, name):
    m = re.search(r"#let\s+" + re.escape(name) + r"\s*=\s*\(", text)
    i, depth = m.end() - 1, 0
    for j in range(i, len(text)):
        depth += {"(": 1, ")": -1}.get(text[j], 0)
        if depth == 0:
            return text[i:j + 1]


def read_rooms(path):
    out = {}
    with open(ROOT / path, encoding="utf-8", newline="") as f:
        for r in csv.DictReader(f):
            if not r.get("name") or r["name"].startswith("#"):
                continue
            pts = [s.strip() for s in (r.get("pts") or "").split(";") if s.strip()]
            if len(pts) >= 3:
                poly = Polygon([tuple(float(v) for v in s.split()) for s in pts])
            else:
                x, y, w, d = (float(r[k]) for k in ("x", "y", "w", "d"))
                poly = box(x - w / 2, y - d / 2, x + w / 2, y + d / 2)
            out[r["name"]] = poly
    return out


OUTLINE = [tuple(float(v) for v in p) for p in ast.literal_eval(grab((ROOT / S["outline"]).read_text(encoding="utf-8"), "outline-csv-gf-floor"))]
outline = Polygon(OUTLINE)
T_OUT, T_IN, T_SLAB, FIN = P["walls"]["outer"], P["walls"]["inner"], P["slab_thickness"], P["finish"]
outer_face = outline.buffer(T_OUT / 2, join_style=2)
ROOMS = {"GF": read_rooms(S["rooms_gf"]), "FF": read_rooms(S["rooms_ff"])}
with open(ROOT / S["windows"], encoding="utf-8", newline="") as f:
    WINDOWS = [w for w in csv.DictReader(f) if w.get("id")]
ST = query(S["structure"], "dxf-structure")
RF = query(S["roof"], "roof-data")
L = P["levels"]

# ---------- 1: the rooms ----------
print("1. Rooms")
for fl in ("GF", "FF"):
    built = {r["name"]: r for r in M["rooms"][fl]}
    missing = sorted(set(ROOMS[fl]) - set(built))
    extra = sorted(set(built) - set(ROOMS[fl]))
    wrong = [n for n, p in ROOMS[fl].items() if n in built and abs(built[n]["area"] - p.area) > 0.005]
    no_mesh = [n for n, r in built.items() if r["mesh"] not in scene.geometry]
    check(not (missing or extra or wrong or no_mesh), f"{fl}: {len(built)} rooms, every plate has the CSV's area ({sum(p.area for p in ROOMS[fl].values()):.2f} m² on axes)",
          f"{fl} rooms: missing {missing}, not in the CSV {extra}, areas differ {wrong}, no mesh {no_mesh}")

# ---------- 2: the slabs ----------
print("2. Slabs")
slabs = {s["name"]: s for s in M["slabs"]}
check(abs(slabs["gf_slab"]["area"] - outer_face.area) < 0.01, f"ground slab {slabs['gf_slab']['area']:.2f} m² = the idea's outline to the outer wall face",
      f"ground slab {slabs['gf_slab']['area']:.2f} m², the outline's outer face is {outer_face.area:.2f}")
sky = [Polygon(h["pts"]) for h in RF["holes"]]
ff_c, roof_c = slabs["ff_slab"]["area"], slabs["roof_slab"]["area"]
court_sky = next(h for h in sky if h.bounds[3] < RF["y-step"] + TOL)          # the courtyard's sky: open in the first floor and in the roof
south_court = next(h for h in sky if h.bounds[1] > RF["y-step"] - TOL)        # the south court: a terrace on the first-floor slab, open in the roof
ff_poly = scene.geometry["ff_slab"]
roof_poly = scene.geometry["roof_slab"]


def covers(mesh, pt, y):
    """Is there slab at the plan point? (a triangle of the slab's top face over it; no ray library needed)"""
    T = mesh.triangles                                  # glTF: X east, Y up, Z south
    for a, b, c in T[(abs(T[:, :, 1] - y) < 1e-6).all(axis=1)]:
        d = [(q[0] - pt[0]) * (r[2] - pt[1]) - (r[0] - pt[0]) * (q[2] - pt[1]) for q, r in ((a, b), (b, c), (c, a))]
        if all(v >= -1e-9 for v in d) or all(v <= 1e-9 for v in d):
            return True
    return False


c1, c2 = court_sky.representative_point(), south_court.representative_point()
check(not covers(ff_poly, (c1.x, c1.y), L["ff_floor"] - FIN) and covers(ff_poly, (c2.x, c2.y), L["ff_floor"] - FIN),
      "first-floor slab: open over the courtyard, a terrace under the south court", "first-floor slab: the courtyard is not open or the south court has no slab")
check(not covers(roof_poly, (c1.x, c1.y), L["roof"]) and not covers(roof_poly, (c2.x, c2.y), L["roof"]),
      "roof slab: open over the courtyard and over the south court", "roof slab: the courtyard or the south court is roofed")
check(roof_c > ff_c and ff_c < slabs["gf_slab"]["area"], f"slab areas: ground {slabs['gf_slab']['area']:.2f}, first floor {ff_c:.2f}, roof {roof_c:.2f} m²",
      f"slab areas out of order: ground {slabs['gf_slab']['area']:.2f}, first floor {ff_c:.2f}, roof {roof_c:.2f}")
for n, s in slabs.items():
    v = abs(float(scene.geometry[n].volume))
    check(abs(v - s["area"] * T_SLAB) < 0.02, f"{n}: the mesh's volume {v:.2f} m³ = its area × {T_SLAB:.2f}", f"{n}: the mesh's volume {v:.2f} m³, the area gives {s['area'] * T_SLAB:.2f}")

# ---------- 3: the outline and the levels ----------
print("3. Outline and levels")
import numpy as np   # noqa: E402
plain = [g_.bounds for n_, g_ in scene.geometry.items() if not n_.startswith("chr_")]   # the plain model only: the character study adds the plinth, the site and the malqaf's cap around it
(x0, y0, z0), (x1, y1, z1) = np.min([b[0] for b in plain], axis=0), np.max([b[1] for b in plain], axis=0)          # glTF: X east, Y up, Z south
ob = outer_face.bounds
check(abs(x0 - ob[0]) < 0.02 and abs(x1 - ob[2]) < 0.02 and abs(z0 - ob[1]) < 0.02 and abs(z1 - ob[3]) < 0.02,
      f"the model's plan extent {x1 - x0:.2f} × {z1 - z0:.2f} m = the outline's outer face ({ob[2] - ob[0]:.2f} × {ob[3] - ob[1]:.2f})",
      f"the model's plan extent ({x0:.3f}, {z0:.3f}) – ({x1:.3f}, {z1:.3f}) is not the outline's outer face {tuple(round(v, 3) for v in ob)}")
check(abs(y0 - (L["gf_floor"] - FIN - T_SLAB)) < 1e-3 and abs(y1 - RF["levels"]["malqaf"]) < 1e-3,
      f"heights: from the ground slab's underside {y0:.2f} to the malqaf head +{y1:.2f}", f"heights {y0:.3f} … {y1:.3f}: expected {L['gf_floor'] - FIN - T_SLAB:.3f} … {RF['levels']['malqaf']}")
check(abs(slabs["ff_slab"]["z1"] - (L["ff_floor"] - FIN)) < 1e-6 and abs(slabs["roof_slab"]["z1"] - L["roof"]) < 1e-6,
      f"first-floor slab top +{slabs['ff_slab']['z1']:.2f} (finished +{L['ff_floor']:.2f}), roof slab top +{slabs['roof_slab']['z1']:.2f}", "the first-floor or roof slab is not at its level")
rl = RF["levels"]
for name, top in (("roof_coping_north", rl["coping"]), ("roof_parapet_south", rl["south"]), ("roof_attic_screen", rl["attic-top"]), ("roof_malqaf_head", rl["malqaf"])):
    check(name in meshes and abs(meshes[name]["z1"] - top) < 1e-6, f"{name}: top +{top:.2f} as studies/g7_roof.typ", f"{name}: missing or not at +{top}")

# ---------- 4: the windows ----------
print("4. Windows")
ops = M["openings"]


def same_seg(a, b, c, d):
    return (Point(a).distance(Point(c)) < TOL and Point(b).distance(Point(d)) < TOL) or (Point(a).distance(Point(d)) < TOL and Point(b).distance(Point(c)) < TOL)


for fl in ("GF", "FF"):
    sched = [w for w in WINDOWS if w["floor"] == fl and not w["id"].startswith("W-R")]
    built = {o["id"]: o for o in ops if o["floor"] == fl and o["kind"] == "window"}
    lost, off, loose, no_glass = [], [], [], []
    for w in sched:
        o = built.get(w["id"])
        if o is None or not same_seg(o["a"], o["b"], (float(w["x0"]), float(w["y0"])), (float(w["x1"]), float(w["y1"]))):
            lost.append(w["id"])
            continue
        if abs(o["sill"] - float(w["sill"])) > 1e-6 or abs(o["head"] - float(w["head"])) > 1e-6:
            off.append(w["id"])
        if not o["wall"]:
            loose.append(w["id"])
        if f"{fl.lower()}_glass_{w['id']}" not in scene.geometry:
            no_glass.append(w["id"])
    check(not (lost or off or loose or no_glass) and len(built) == len(sched), f"{fl}: {len(sched)} windows of data/windows_idea.csv, each an opening in a wall with its sill, head and glass",
          f"{fl} windows: not built {lost}, sill / head differ {off}, not in a wall {loose}, no glass {no_glass}, built {len(built)} of {len(sched)}")
for w in [w for w in WINDOWS if w["id"].startswith("W-R")]:
    g = Polygon(M["roof"]["roof_light"]).bounds
    b = (float(w["x0"]), float(w["y0"]), float(w["x1"]), float(w["y1"]))
    check(all(abs(u - v) < TOL for u, v in zip(g, b)) and "roof_glass_light" in scene.geometry, f"the roof light {w['id']} is where the schedule has it, with its kerb and glass",
          f"the roof light {w['id']}: the model has {g}, the schedule {b}")

# ---------- 5: the doors ----------
print("5. Doors and openings")
doors = [o for o in ops if o["kind"] == "door"]
loose = [o for o in doors if not o["wall"]]
allowed = P.get("doors_in_partitions", 0)
check(len(loose) == allowed, f"{len(doors)} doors: {len(doors) - len(loose)} in a wall; {len(loose)} in a partition inside a room that the CSVs do not hold (params.yaml doors_in_partitions = {allowed}): "
      + "; ".join(f"{o['floor']} {tuple(o['a'])}–{tuple(o['b'])}" for o in loose),
      f"{len(loose)} doors are not in a wall (params.yaml allows {allowed}): " + "; ".join(f"{o['floor']} {tuple(o['a'])}–{tuple(o['b'])}" for o in loose))
walls = {w["name"]: w for w in M["walls"]}
wide = []
for o in ops:
    if o["wall"]:
        w = walls[o["wall"]]
        u = sorted((o["a"][1], o["b"][1]) if w["vertical"] else (o["a"][0], o["b"][0]))
        if u[0] < w["from"] - 0.021 or u[1] > w["to"] + 0.021:
            wide.append(o["id"])
check(not wide, f"{sum(1 for o in ops if o['wall'])} openings, each inside its wall stretch", f"openings wider than their wall stretch: {wide}")
n_open = [o for o in ops if o["kind"] == "opening"]
ok(f"{len(n_open)} openings without a door: {sum(1 for o in n_open if o['wall'])} cut in a wall, {sum(1 for o in n_open if not o['wall'])} on an edge the plans leave open (no wall there)")

# ---------- 6: the walls ----------
print("6. Walls")
edges = {"GF": [], "FF": []}
for fl in ("GF", "FF"):
    for poly in list(ROOMS[fl].values()) + [outline]:
        c = list(poly.exterior.coords)
        edges[fl] += [LineString([c[i], c[i + 1]]) for i in range(len(c) - 1)]
# R-15 (29 Dec 2026, owner): the solid wall above the living's glazed doors (y 13.0, three tall windows) stands on the SOUTH EDGE OF THE COURTYARD'S SKY,
# between two open holes (no room on either side): the sky's edges count as edges for the first floor
_c = list(court_sky.exterior.coords); edges["FF"] += [LineString([_c[i], _c[i + 1]]) for i in range(len(_c) - 1)]
stray = []
for w in M["walls"]:
    a, b = ((w["at"], w["from"]), (w["at"], w["to"])) if w["vertical"] else ((w["from"], w["at"]), (w["to"], w["at"]))
    seg = LineString([a, b])
    on = unary_union([e for e in edges[w["floor"]] if e.distance(seg) < TOL])
    if on.is_empty or seg.difference(on.buffer(0.01)).length > 0.02:
        stray.append(w["name"])
check(not stray, f"{len(M['walls'])} wall stretches, each on an edge of a room, of the outline or of the courtyard's sky", f"wall stretches on no room edge: {stray}")
voids = unary_union([court_sky.buffer(-0.3)] + [p.buffer(-0.3) for n, p in ROOMS["FF"].items() if "void" in n.lower()])
inside = [w["name"] for w in M["walls"] if w["floor"] == "FF" and voids.intersects(
    LineString([(w["at"], w["from"]), (w["at"], w["to"])] if w["vertical"] else [(w["from"], w["at"]), (w["to"], w["at"])]))]
check(not inside, "no first-floor wall stands inside the courtyard's sky", f"first-floor walls inside an open void: {inside}")
n_out = sum(1 for w in M["walls"] if w["kind"] == "outer")
check(all(abs(w["t"] - (T_OUT if w["kind"] == "outer" else T_IN)) < 1e-9 for w in M["walls"]), f"{n_out} outer stretches {T_OUT:.2f} thick, {len(M['walls']) - n_out} inner {T_IN:.2f}",
      "a wall has the wrong thickness")

# ---------- 7: the structure ----------
print("7. Structure")
st = M["structure"]
added_ids = {a["id"] for a in ST["added"]}
want_cols = sorted(c["id"] for c in ST["columns"] if not c["fin"] and c["id"] not in added_ids)
check(sorted(c["id"] for c in st["columns"]) == want_cols and all(f"all_col_{i}" in scene.geometry for i in want_cols),
      f"{len(want_cols)} existing columns, {sum(1 for c in st['columns'] if c['to_roof'])} to the roof", "the existing columns differ from studies/structure.typ")
check(sorted(a["id"] for a in st["added"]) == sorted(added_ids) and all(f"all_col_{i}" in scene.geometry for i in added_ids),
      f"{len(added_ids)} added columns (R-11), each on its floors: {sum(1 for a in ST['added'] if a['gf'] and a['ff'])} ground → roof, "
      f"{sum(1 for a in ST['added'] if a['gf'] and not a['ff'])} ground → first-floor slab, {sum(1 for a in ST['added'] if not a['gf'])} tie columns", "the added columns differ from studies/structure.typ")
check(len(st["fins"]) == len(ST["fins"]) == 6 and all(abs(f["top"] - rl["coping"]) < 1e-6 for f in st["fins"]), f"6 fins, their pilasters to +{rl['coping']:.2f}", "the fins differ from studies/structure.typ")
sw = {w["id"]: w for w in st["shear_walls"]}
top_of = {"roof": L["roof"] - T_SLAB, "ff": L["ff_floor"] - FIN - T_SLAB}
check(sorted(sw) == sorted(w["id"] for w in ST["shear-walls"]) and all(abs(sw[w["id"]]["z1"] - top_of[w["to"]]) < 1e-6 for w in ST["shear-walls"]),
      f"{len(sw)} RC shear walls: {sum(1 for w in ST['shear-walls'] if w['to'] == 'roof')} to the roof slab, {sum(1 for w in ST['shear-walls'] if w['to'] == 'ff')} to the first-floor slab",
      "the shear walls differ from studies/structure.typ")
hits = []
for w in ST["shear-walls"]:
    seg = LineString([w["a"], w["b"]])
    for o in ops:
        if o["floor"] == "FF" and w["to"] != "roof":
            continue
        if LineString([o["a"], o["b"]]).intersection(seg).length > 0.01:
            hits.append(f"{w['id']} × {o['floor']} {o['kind']} {o['id']}")
check(not hits, "no door, window or opening in any shear wall on the floors it passes", f"openings in a shear wall: {hits}")
south = [w["id"] for w in ST["shear-walls"] if min(w["a"][1], w["b"][1]) >= 12.0]
dirs = {("y" if abs(w["a"][0] - w["b"][0]) < 1e-6 else "x") for w in ST["shear-walls"]}
check(len(south) == len(ST["shear-walls"]) and dirs == {"x", "y"}, "every shear wall stands in the south half, and they run in both directions", f"shear walls: south {south}, directions {dirs}")
c5 = next(c for c in ST["columns"] if c["id"] == "C5")
wf13 = next(o for o in ops if o["id"] == "W-F13")
gap = min(wf13["a"][1], wf13["b"][1]) - (c5["y"] + 0.30)          # C5 is 0.25 × 0.60 on the west wall: its south face 0.30 from its point
check(abs(wf13["a"][0] - c5["x"]) < TOL and gap >= 0.10 - 1e-6, f"W-F13 (the suite bedroom's west window) starts {gap:.2f} m south of the column C5's face",
      f"W-F13 is {gap:.2f} m from the column C5's face (needs ≥ 0.10)")
check("all_col_core" in scene.geometry and abs(st["core"]["z1"] - top_of["roof"]) < 1e-6, "the RC lift core, ground → roof slab", "the lift core is missing or stops short")

# ---------- 8: the files ----------
print("8. Files")
CHR = M.get("character", {})
chr_meshes = {m["name"]: m for m in CHR.get("meshes", [])}
check(set(meshes) | set(chr_meshes) == set(scene.geometry.keys()) and not set(meshes) & set(chr_meshes), f"the GLB holds the {len(meshes)} meshes of the summary and the {len(chr_meshes)} meshes of the character study",
      f"the GLB has {len(scene.geometry)} meshes, the summary {len(meshes)} + {len(chr_meshes)} (character)")
# the character study (3d/character.yaml): a style study beside the plain model; its meshes are named chr_<group>_<material>_<label> and never replace a model mesh
check(CHR.get("enabled") and all(n.startswith("chr_") and m["material"] in CHR["palette"] and m["group"] in ("base", "props", "light", "site") for n, m in chr_meshes.items())
      and not any(n.startswith("chr_") for n in meshes),
      f"the character study: {len(chr_meshes)} meshes chr_*, each with a material of its palette; the plain model's {len(meshes)} meshes untouched", "the character study's meshes are not as character.yaml names them")
need = ("liwan_benches", "bench_seat_cushions", "bench_back_cushions", "curved_sofa", "round_table", "armchairs", "double_height_rug", "chandelier", "spandrel_panel", "screen_mullions", "olive_crown_0", "water_trough_0", "malqaf_louvres", "window_frames", "window_lites", "plinth", "band", "cornice", "copings")
missing = [k for k in need if not any(n.endswith("_" + k) for n in chr_meshes)]
check(not missing and len(CHR.get("furnishing", {}).get("benches", [])) == 3 and CHR.get("frames") == sum(1 for o in M["openings"] if o["kind"] == "window" and o.get("wall")),
      f"the character study: the three bench boxes of the plans (the north liwan) with their cushions, the loose furniture of R-16 (the curved sofa, the round table, the two armchairs, the rug), the chandelier, the black spandrel panel, the olive, the trough, the malqaf louvres; steel frames on {CHR.get('frames')} windows",
      f"the character study lacks {missing} or its benches / window frames do not match the plans")
hidden = set(CHR.get("hide", []))
check(hidden <= set(meshes) and len(hidden) == CHR.get("recessed_windows"), f"the character study hides only the {len(hidden)} outer windows' centre-line glass it replaces (set back in the reveal)", "the character study hides a mesh that does not exist")
empty = [n for n, g in scene.geometry.items() if abs(float(g.volume)) < 1e-7]
check(not empty, "every mesh has a volume", f"meshes without volume: {empty[:8]}")
js = (ROOT / P["output"]["viewer_data"]).read_text(encoding="utf-8")
data = json.loads(js[js.index("{"):js.rindex("}") + 1])
check(base64.b64decode(data["glb"]) == (ROOT / P["output"]["glb"]).read_bytes() and data["version"] == P["version"] and len(data["rooms"]) == len(ROOMS["GF"]) + len(ROOMS["FF"]),
      f"the viewer's data embeds the same GLB, {len(data['rooms'])} room labels, version {data['version']}", "the viewer's data file is not the current build")

print()
if problems:
    print(f"3D CHECKS FAILED: {len(problems)} problem(s)")
    for p in problems:
        print("  - " + p)
    sys.exit(1)
print(f"ALL 3D CHECKS PASSED ({n_ok} checks)")
