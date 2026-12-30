"""character_3d.py · Taif / Palm House · THE IDEA (final-4, R-16) · the CHARACTER STUDY (STYLE STUDY, PROVISIONAL).
Ported from V11's character study (30 Dec 2026): the same palette and language (cream plaster, the honey-tone render of the bands, the copings
and the plinth, sand outdoor porcelain, light marble-look porcelain inside, walnut timber, black steel divided-lite windows, the sun and its
shadows), on the idea's model. Called by build_3d.py after the model is built; reads 3d/character.yaml and the model's own data and adds the
character meshes, named chr_<group>_<material>_<label>, which 3d/viewer.html colours and shows only while "character" is on:
  group base    the floors (porcelain inside, sand outside), the plinth, the band, the main cornice, the copings and the quoins (honey), the
                courtyard's kerb and the south court's parapets, the black steel window frames and divided lites, the outer windows' glass set
                back in a deep reveal, the walnut door leaves, the malqaf head's timber louvres, its band and cap, the roof guards
  group props   the idea's own furnishing, simple blocks: the two liwan benches with cushions and back cushions, the rug and the low table of
                the double height, the closed TV-lift cabinet, the back liwan's low table, the olive in its pot, the water trough
  group light   the hanging chandelier of the double height (a point light in the night view)
  group site    the driveway, the two entrance paths, the garden and the existing farm (V11's site frame: the same placement)
DROPPED with V11's house (they no longer exist): the projection's colonnade, its arcade and timber soffit, the arched enclosure windows and W3,
the suite court (its furniture, guards and mashrabiya screen), the pergola, the sunken seating and the courtyard's movable furniture, the
outdoor TV, the enclosure on the kitchen wall, the outdoor kitchen, the TV wall, the mashrabiya screens and the feature walls (their walls moved),
the coat cupboard, the yard screen, the gas cabinet, the bins and the workers' path.
Existing meshes are not changed: the viewer re-colours them by name (character.yaml `assign`) and hides the few that are replaced (the outer
windows' centre-line glass). Nothing here is a design decision and no design file is read for writing: the fins and the pilasters are the
model's own (re-coloured honey); the benches, the cabinet, the low table, the trough and the olive's pot are READ from the plans
(presentation.typ gf-furniture, design_gf.typ inner-boxes); the levels of the plinth, the band, the cornice and the malqaf's openings from
studies/g7_roof.typ. Everything else (heights of the loose items, the cushions, the rug, the table, the chandelier, the tree) is in character.yaml.
"""
import math
import re
from pathlib import Path

import numpy as np
import trimesh
import yaml
from shapely.geometry import LineString, Point, Polygon, box
from shapely.ops import unary_union

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
EPS = 1e-6
SNAP = 0.02
NUM = r"(-?\d+(?:\.\d+)?)"


def boxes_with(src, name, word):
    """The (x0, y0, x1, y1, [label]) entries of a typst list whose label holds `word` (as 3d/viewer/build_viewer.py reads them)."""
    block = src[src.index(f"#let {name} = ("):]
    block = block[:block.index("\n)")]
    out = []
    for m in re.finditer(r"\(\s*" + NUM + r",\s*" + NUM + r",\s*" + NUM + r",\s*" + NUM + r",\s*\[([^\]]*)\]\)", block):
        if word in m.group(5):
            out.append([float(m.group(i)) for i in range(1, 5)])
    return out


def let_numbers(src, name):
    """`#let name = (k: 1.0, …)` or `#let name = 1.0` on one line → dict / float."""
    m = re.search(r"^#let " + re.escape(name) + r"\s*=\s*(.+)$", src, re.M)
    if not m:
        raise SystemExit(f"ERROR: '#let {name}' not found")
    body = m.group(1).split("//")[0].strip()
    pairs = re.findall(r"([\w-]+):\s*" + NUM, body)
    return {k: float(v) for k, v in pairs} if pairs else float(re.match(NUM, body).group(1))


def build(g):
    """g: the namespace of build_3d.py. Adds the character meshes to its scene; returns the viewer block (palette, assign, lights, views)."""
    C = yaml.safe_load((HERE / "character.yaml").read_text(encoding="utf-8"))
    summary, P, scene, polys, TO_GLTF = g["summary"], g["P"], g["scene"], g["polys"], g["TO_GLTF"]
    FINISHED, STRUCT_TOP, STOREY, T_OUT, T_IN = g["FINISHED"], g["STRUCT_TOP"], g["STOREY"], g["T_OUT"], g["T_IN"]
    OUTLINE, outline_poly, outer_face, RF, RLV = g["OUTLINE"], g["outline_poly"], g["outer_face"], g["RF"], g["RLV"]
    rec = {"note": C["note"], "meshes": [], "recessed_windows": 0, "frames": 0, "lites": 0, "door_leaves": 0, "flags": []}
    if not C.get("enabled", True):
        summary["character"] = {**rec, "enabled": False}
        return {"enabled": False, "bookmarks": {}}
    pal = {k: (list(v) + [255])[:4] for k, v in C["palette"].items()}
    hide = []
    gf, ff = FINISHED["GF"], FINISHED["FF"]
    g7 = (ROOT / P["sources"]["roof"]).read_text(encoding="utf-8")
    ground, plinth_h = let_numbers(g7, "ground"), let_numbers(g7, "plinth")
    band, cornice, slot = let_numbers(g7, "band"), let_numbers(g7, "cornice"), let_numbers(g7, "slot")

    # ---------- helpers ----------
    def parts(poly, z0, z1):
        out = []
        for p in polys(poly):
            if p.area < 1e-9 or z1 - z0 < 1e-6:
                continue
            m = trimesh.creation.extrude_polygon(p, z1 - z0)
            m.apply_translation([0, 0, z0])
            out.append(m)
        return out

    def emit(group, material, label, meshes, **info):
        meshes = [m for m in meshes if m is not None]
        if not meshes:
            return None
        m = trimesh.util.concatenate(meshes) if len(meshes) > 1 else meshes[0]
        m.visual.vertex_colors = pal[material]
        name = f"chr_{group}_{material}_{label}"
        assert "_" not in group and "_" not in material and name not in {r["name"] for r in rec["meshes"]}, name
        b = [round(float(v), 4) for v in m.bounds.flatten()]
        rec["meshes"].append({"name": name, "group": group, "material": material, "bounds": b, **info})
        m.apply_transform(TO_GLTF)
        scene.add_geometry(m, node_name=name, geom_name=name)
        return name

    def unit(a, b):
        d = (b[0] - a[0], b[1] - a[1])
        n = math.hypot(*d)
        return (d[0] / n, d[1] / n), n

    def shift(p, n, d):
        return (p[0] + n[0] * d, p[1] + n[1] * d)

    def seg_box(a, b, t):
        return LineString([a, b]).buffer(t / 2, cap_style=2)

    def outward(a, b):
        (ux, uy), _ = unit(a, b)
        n = (uy, -ux)
        mid = ((a[0] + b[0]) / 2, (a[1] + b[1]) / 2)
        return n if not outline_poly.contains(Point(shift(mid, n, 0.3))) else (-n[0], -n[1])

    def rect(b):
        return box(min(b[0], b[2]), min(b[1], b[3]), max(b[0], b[2]), max(b[1], b[3]))

    def ring_of(poly, out, inn):
        return poly.buffer(out, join_style=2).difference(poly.buffer(-inn, join_style=2))

    def disc(c, r, res=8):
        return Point(c).buffer(r, resolution=res)

    def is_outer(o):
        return bool(o.get("wall")) and "_outer_" in o["wall"]

    # ---------- the floors: marble-look porcelain inside, sand outdoor porcelain in the courtyard, the north liwan, the loggia and the south court ----------
    def room_union(rooms, pick):
        return unary_union([Polygon(r["pts"]) for r in rooms if pick(r)] or [Polygon()])

    out_gf = room_union(g["GF"], lambda r: r["colour"] in ("court", "open", "void"))
    out_ff = room_union(g["FF"], lambda r: r["colour"] in ("court", "open", "void"))
    emit("base", "porcelain", "floor_gf", parts(outline_poly.difference(out_gf), STRUCT_TOP["GF"], gf), level=gf)
    emit("base", "sand", "floor_gf_outdoor", parts(out_gf, STRUCT_TOP["GF"], gf), level=gf)
    emit("base", "porcelain", "floor_ff", parts(outline_poly.difference(g["ff_holes"]).difference(out_ff), STRUCT_TOP["FF"], ff), level=ff)
    emit("base", "sand", "floor_ff_outdoor", parts(out_ff.difference(g["ff_holes"]), STRUCT_TOP["FF"], ff), level=ff)

    # ---------- the honey-tone render: plinth, band, main cornice, quoins (levels from studies/g7_roof.typ) ----------
    pl, qn = C["plinth"], C["quoins"]
    skin = lambda d: outer_face.buffer(d, join_style=2).difference(outer_face)
    holes = [Polygon(h["pts"]) for h in RF["holes"]]
    sky = [h for h in holes if h.bounds[3] <= RF["y-step"] + EPS]                       # the courtyard's sky
    courts = [h for h in holes if h.bounds[3] > RF["y-step"] + EPS]                     # the south court (open on the south facade)
    court_gap = unary_union([box(h.bounds[0], h.bounds[3] - 0.6, h.bounds[2], h.bounds[3] + 1.0) for h in courts] or [Polygon()])
    plinth = skin(pl["thickness"])
    for o in summary["openings"]:
        if o["kind"] != "window" and o["floor"] == "GF" and is_outer(o):
            plinth = plinth.difference(seg_box(o["a"], o["b"], T_OUT + 2 * pl["thickness"] + 0.04))
    emit("base", "honey", "plinth", parts(plinth, ground, gf + plinth_h), height=plinth_h)
    emit("base", "honey", "band", parts(skin(band["proj"]), band["z0"], band["z0"] + band["h"]), z=[band["z0"], band["z0"] + band["h"]], proj=band["proj"])
    emit("base", "honey", "cornice", parts(skin(cornice["proj"]).difference(court_gap), cornice["z0"], cornice["z0"] + cornice["h"]), z=[cornice["z0"], cornice["z0"] + cornice["h"]], proj=cornice["proj"])
    quoins = []
    for a, b in zip(OUTLINE, OUTLINE[1:] + OUTLINE[:1]):
        (ux, uy), _ = unit(a, b)
        n = outward(a, b)
        for p, sgn in ((a, 1), (b, -1)):
            q0 = shift(p, n, T_OUT / 2)
            quoins += parts(seg_box(q0, shift(q0, (ux, uy), sgn * qn["width"]), qn["thickness"] * 2).intersection(skin(qn["thickness"])), gf + plinth_h, band["z0"])
            quoins += parts(seg_box(q0, shift(q0, (ux, uy), sgn * qn["width"]), qn["thickness"] * 2).intersection(skin(qn["thickness"])), band["z0"] + band["h"], cornice["z0"])
    emit("base", "honey", "quoins", quoins, corners=len(OUTLINE))

    # ---------- the roofline: copings (honey) on the parapets and the attic, the courtyard's kerb and the south court's parapets, black steel guards ----------
    cp = C["coping"]
    ring = outer_face.difference(outline_poly.buffer(-T_OUT / 2, join_style=2))
    north = box(-50, -50, 80, RF["y-step"])
    cap = lambda shape, top: parts(shape.buffer(cp["overhang"], join_style=2), top, top + cp["height"])
    copings = cap(ring.intersection(north), RLV["coping"]) + cap(ring.difference(north).difference(unary_union([h.buffer(0.01) for h in courts] or [Polygon()])), RLV["south"])
    attic = Polygon(RF["attic"])
    copings += cap(attic.difference(attic.buffer(-P["roof"]["attic_wall"], join_style=2)), RLV["attic-top"])
    kerbs, rails = [], []
    gd = C["guard"]

    def guard(line_pts, z0, top):
        out = []
        for p, q in zip(line_pts, line_pts[1:]):
            strip = seg_box(p, q, gd["bar"])
            out += parts(strip, top - gd["bar"], top) + parts(strip, (z0 + top) / 2 - gd["bar"] / 2, (z0 + top) / 2 + gd["bar"] / 2)
            (ux, uy), L = unit(p, q)
            n = max(1, math.ceil(L / gd["post_spacing"]))
            for k in range(n + 1):
                c = (p[0] + ux * L * k / n, p[1] + uy * L * k / n)
                out += parts(box(c[0] - gd["bar"] / 2, c[1] - gd["bar"] / 2, c[0] + gd["bar"] / 2, c[1] + gd["bar"] / 2), z0, top)
        return out

    for s in sky:                                           # the courtyard's sky: a kerb to the coping level (the pilasters stop there), a steel guard above
        kerb = ring_of(s, T_OUT / 2, T_OUT / 2)
        kerbs += parts(kerb, STOREY["FF"][1], RLV["coping"])
        copings += cap(kerb, RLV["coping"])
        x0, y0, x1, y1 = s.bounds
        rails += guard([(x0, y0), (x1, y0), (x1, y1), (x0, y1), (x0, y0)], RLV["coping"] + cp["height"], RLV["roof-fin"] + RLV["rail"])
    for c in courts:                                        # the south court: parapets on its three inner sides at the south wings' level (ASSUMED, as in 3d/viewer)
        x0, y0, x1, y1 = c.bounds
        three = unary_union([seg_box((x0, y0), (x1, y0), T_IN), seg_box((x0, y0), (x0, y1), T_IN), seg_box((x1, y0), (x1, y1), T_IN)]).difference(ring)
        kerbs += parts(three, STRUCT_TOP["roof"], RLV["south"])
        copings += cap(three, RLV["south"])
    emit("base", "plaster", "roof_kerbs", kerbs, note="the courtyard's kerb to the coping; the south court's three inner parapets (assumed)")
    emit("base", "honey", "copings", copings, height=cp["height"], overhang=cp["overhang"])
    emit("base", "steel", "roof_guards", rails, top=RLV["roof-fin"] + RLV["rail"])

    # ---------- the windows: black steel frames and divided lites on every window; the outer walls' glass set back into a deep reveal ----------
    fr, reveal, dl = C["frame"], C["reveal"], C["lites"]
    frames, panes, lites = [], [], []
    for o in summary["openings"]:
        if o["kind"] != "window" or not o.get("wall"):
            continue
        base = FINISHED[o["floor"]]
        z0, z1 = base + o["sill"], min(base + o["head"], STOREY[o["floor"]][1])
        a, b = tuple(o["a"]), tuple(o["b"])
        (ux, uy), L = unit(a, b)
        if is_outer(o):
            n = outward(a, b)
            off = T_OUT / 2 - reveal                       # the glass plane from the wall's centre line (negative = inside)
            a, b = shift(a, n, off), shift(b, n, off)
            panes += parts(seg_box(a, b, P["openings"]["glass"]), z0, z1)
            hide.append(f"{o['floor'].lower()}_glass_{o['id']}")
            rec["recessed_windows"] += 1
        frames += parts(seg_box(a, b, fr), z1 - fr, z1) + parts(seg_box(a, b, fr), z0, z0 + fr)
        frames += parts(seg_box(a, shift(a, (ux, uy), fr), fr), z0, z1) + parts(seg_box(shift(b, (ux, uy), -fr), b, fr), z0, z1)
        rec["frames"] += 1
        n_m, n_t = max(1, round(L / dl["pitch"])), max(1, round((z1 - z0) / dl["row"]))
        for k in range(1, n_m):
            s = L * k / n_m
            lites += parts(seg_box(shift(a, (ux, uy), s - dl["bar"] / 2), shift(a, (ux, uy), s + dl["bar"] / 2), dl["bar"]), z0 + fr, z1 - fr)
        for k in range(1, n_t):
            z = z0 + (z1 - z0) * k / n_t
            lites += parts(seg_box(a, b, dl["bar"]), z - dl["bar"] / 2, z + dl["bar"] / 2)
        rec["lites"] += (n_m - 1) + (n_t - 1)
    emit("base", "glass", "recessed_glazing", panes, windows=rec["recessed_windows"])
    emit("base", "steel", "window_frames", frames, windows=rec["frames"])
    emit("base", "steel", "window_lites", lites, bars=rec["lites"])

    # ---------- the doors: walnut leaves (closed); the sliding doors and the glazed entrance door in black steel and glass ----------
    dr = C["doors"]
    glazed = [[float(v) for v in s.split()] for s in dr.get("glazed", [])]
    leaves, d_glass, d_steel = [], [], []
    for o in summary["openings"]:
        if o["kind"] != "door" or not o.get("wall"):
            continue
        base = FINISHED[o["floor"]]
        a, b = tuple(o["a"]), tuple(o["b"])
        (ux, uy), L = unit(a, b)
        z1 = base + o["head"]
        is_glazed = o["id"] == "sliding" or any(all(abs(p - q) < 0.01 for p, q in zip((*a, *b), w)) for w in glazed)
        if is_glazed:
            st = dr["stile"]
            d_glass += parts(seg_box(shift(a, (ux, uy), st), shift(b, (ux, uy), -st), P["openings"]["glass"]), base + st, z1 - st)
            d_steel += parts(seg_box(a, shift(a, (ux, uy), st), dr["leaf"]), base, z1) + parts(seg_box(shift(b, (ux, uy), -st), b, dr["leaf"]), base, z1)
            d_steel += parts(seg_box(a, b, dr["leaf"]), z1 - st, z1) + parts(seg_box(a, b, dr["leaf"]), base, base + st)
            if L > 1.2:
                d_steel += parts(seg_box(shift(a, (ux, uy), L / 2 - st / 2), shift(a, (ux, uy), L / 2 + st / 2), dr["leaf"]), base, z1)
        else:
            leaves += parts(seg_box(a, b, dr["leaf"]), base, z1)
        rec["door_leaves"] += 1
    emit("base", "timber", "door_leaves", leaves, doors=rec["door_leaves"])
    emit("base", "glass", "door_glass", d_glass)
    emit("base", "steel", "door_frames", d_steel)

    # ---------- the malqaf head: a honey band and cap, timber louvres in its openings (studies/g7_roof.typ: slot sill / head) ----------
    mq = C["malqaf"]
    tower = Polygon(RF["tower-out"])
    tx0, ty0, tx1, ty1 = tower.bounds
    louvres, backs = [], []
    for a, b, n in (((tx0, ty0), (tx1, ty0), (0, -1)), ((tx1, ty0), (tx1, ty1), (1, 0)), ((tx1, ty1), (tx0, ty1), (0, 1)), ((tx0, ty1), (tx0, ty0), (-1, 0))):
        (ux, uy), L = unit(a, b)
        a2, b2 = shift(shift(a, (ux, uy), mq["inset"]), n, 0.0), shift(shift(b, (ux, uy), -mq["inset"]), n, 0.0)
        backs += parts(seg_box(shift(a2, n, 0.005), shift(b2, n, 0.005), 0.01), slot["sill"], slot["head"])
        z = slot["sill"] + mq["pitch"] / 2
        while z < slot["head"] - mq["slat"] / 2:
            louvres += parts(seg_box(shift(a2, n, mq["proj"] / 2), shift(b2, n, mq["proj"] / 2), mq["proj"]), z - mq["slat"] / 2, z + mq["slat"] / 2)
            z += mq["pitch"]
    emit("base", "bronze", "malqaf_openings", backs, z=[slot["sill"], slot["head"]])
    emit("base", "timber", "malqaf_louvres", louvres, z=[slot["sill"], slot["head"]], pitch=mq["pitch"])
    emit("base", "honey", "malqaf_bands", parts(ring_of(tower, mq["band_proj"], 0.0), slot["sill"] - 0.25 - mq["band"], slot["sill"] - 0.25)
         + parts(tower.buffer(mq["band_proj"], join_style=2), RLV["malqaf"], RLV["malqaf"] + mq["cap"]), top=RLV["malqaf"] + mq["cap"])

    # ---------- the idea's furnishing (simple blocks): the benches and the cabinet READ from the plans ----------
    pres = (ROOT / P["sources"]["gf_openings"]).read_text(encoding="utf-8")
    gft = (ROOT / P["sources"]["outline"]).read_text(encoding="utf-8")
    fu = C["furnishing"]
    benches = boxes_with(pres, "gf-furniture", "bench")
    if len(benches) != 3:   # R-16 (30 Dec 2026, owner): the back liwan's built-in U bench is removed (loose furniture); the north liwan's near-U stays
        raise SystemExit(f"ERROR: the liwans' benches: {len(benches)} boxes in gf-furniture, 3 expected (the north liwan's near-U; none in the back liwan since R-16)")
    bh, cu = fu["bench_height"], fu["cushion"]
    seats, backs_c, bases = [], [], []
    for x0, y0, x1, y1 in benches:
        bx = rect((x0, y0, x1, y1))
        bases += parts(bx, gf, gf + bh)
        along_x = (x1 - x0) > (y1 - y0)
        L = (x1 - x0) if along_x else (y1 - y0)
        n = max(1, round(L / cu["length"]))
        liwan_c = (6.6, 18.0) if y0 > 12 else (6.6, 6.9)   # the open middle of the liwan the piece belongs to: the back cushions stand on the far side from it
        for k in range(n):
            s0, s1 = k * L / n + cu["gap"], (k + 1) * L / n - cu["gap"]
            seat = box(x0 + s0, y0 + cu["gap"], x0 + s1, y1 - cu["gap"]) if along_x else box(x0 + cu["gap"], y0 + s0, x1 - cu["gap"], y0 + s1)
            seats += parts(seat, gf + bh, gf + bh + cu["seat"])
            if along_x:
                far_y0 = abs(y0 - liwan_c[1]) > abs(y1 - liwan_c[1])
                bk = box(x0 + s0, y0, x0 + s1, y0 + cu["back_t"]) if far_y0 else box(x0 + s0, y1 - cu["back_t"], x0 + s1, y1)
            else:
                far_x0 = abs(x0 - liwan_c[0]) > abs(x1 - liwan_c[0])
                bk = box(x0, y0 + s0, x0 + cu["back_t"], y0 + s1) if far_x0 else box(x1 - cu["back_t"], y0 + s0, x1, y0 + s1)
            backs_c += parts(bk, gf + bh + cu["seat"], gf + bh + cu["seat"] + cu["back_h"])
    emit("props", "honey", "liwan_benches", bases, boxes=len(benches), height=bh)
    emit("props", "sand", "bench_seat_cushions", seats)
    emit("props", "cushion", "bench_back_cushions", backs_c)
    # R-16 (30 Dec 2026, owner): NO TV-lift cabinet, no built-in bench and no low table in the back liwan: LOOSE furniture, READ from presentation.typ `gf-loose`
    # (a curved sofa, a round marble table, two armchairs, one rug over both zones); simple blocks, heights assumed (character.yaml furnishing.loose)
    lm = re.search(r"^#let gf-loose = (.*)$", pres, re.M)
    if not lm:
        raise SystemExit("ERROR: presentation.typ gf-loose (the loose furniture, R-16) not found")
    num = lambda pat: [float(v) for v in re.search(pat, lm.group(1)).groups()]
    sx, sy, sr, sri = num(r"sofa: \(c: \(([\d.]+), ([\d.]+)\), r: ([\d.]+), ri: ([\d.]+)\)")
    tx, ty, tr_ = num(r"table: \(c: \(([\d.]+), ([\d.]+)\), r: ([\d.]+)\)")
    chs = num(r"chairs: \(\(([\d.]+), ([\d.]+), ([\d.]+), ([\d.]+)\), \(([\d.]+), ([\d.]+), ([\d.]+), ([\d.]+)\)\)")
    rug = num(r"rug: \(([\d.]+), ([\d.]+), ([\d.]+), ([\d.]+)\)")
    lo = fu["loose"]
    south = box(sx - sr - 0.1, sy, sx + sr + 0.1, sy + sr + 0.1)                      # the sofa is the SOUTH half of the ring: open to the north, to the double height
    ring_ = lambda r0, r1: disc((sx, sy), r1, 12).difference(disc((sx, sy), r0, 12)).intersection(south)
    emit("props", "sand", "curved_sofa", parts(ring_(sri, sr), gf, gf + lo["seat"] - 0.12), centre=[sx, sy], radius=[sri, sr], note="loose furniture (R-16), indicative")
    emit("props", "cushion", "curved_sofa_cushions", parts(ring_(sri + 0.03, sr - lo["back_t"]), gf + lo["seat"] - 0.12, gf + lo["seat"]) + parts(ring_(sr - lo["back_t"], sr), gf + lo["seat"] - 0.12, gf + lo["back"]))
    emit("props", "porcelain", "round_table", parts(disc((tx, ty), tr_, 12), gf + lo["table"] - 0.04, gf + lo["table"]) + parts(disc((tx, ty), tr_ * 0.4, 8), gf, gf + lo["table"] - 0.04), centre=[tx, ty], radius=tr_, note="marble (R-16)")
    seats_l, cush_l = [], []
    for x0, y0, x1, y1 in (chs[0:4], chs[4:8]):                                        # the two armchairs face SOUTH (the back liwan): the back on the north side, an arm each side
        seats_l += parts(box(x0, y0, x1, y1), gf, gf + lo["seat"] - 0.12) + parts(box(x0, y0, x0 + 0.16, y1), gf + lo["seat"] - 0.12, gf + lo["arm"]) + parts(box(x1 - 0.16, y0, x1, y1), gf + lo["seat"] - 0.12, gf + lo["arm"])
        cush_l += parts(box(x0 + 0.16, y0 + lo["back_t"], x1 - 0.16, y1 - 0.02), gf + lo["seat"] - 0.12, gf + lo["seat"]) + parts(box(x0 + 0.16, y0, x1 - 0.16, y0 + lo["back_t"]), gf + lo["seat"] - 0.12, gf + lo["back"])
    emit("props", "sand", "armchairs", seats_l, boxes=[chs[0:4], chs[4:8]])
    emit("props", "cushion", "armchair_cushions", cush_l)
    # the double height: one large rug joining both zones (gf-loose), the chandelier
    dh = next(r for r in g["GF"] if r["name"].startswith("Living (double height)"))
    dpoly = Polygon(dh["pts"])
    cx, cy = dpoly.centroid.x, dpoly.centroid.y
    rg, ch = fu["rug"], fu["chandelier"]
    emit("props", "rug", "double_height_rug", parts(box(*rug), gf, gf + 0.015), box=rug)
    emit("props", "sand", "double_height_rug_field", parts(box(rug[0] + rg["border"], rug[1] + rg["border"], rug[2] - rg["border"], rug[3] - rg["border"]), gf + 0.015, gf + 0.02))
    # R-16 (owner): the living's face on the courtyard (y 13.0) as ONE glazed composition: a BLACK spandrel panel on the edge beam between the lower glazing's head and the
    # tall windows' sill, and the fixed screen's mullions under the tall windows' jambs (data/windows_idea.csv)
    import csv as _csv
    wrows = list(_csv.DictReader((ROOT / "data" / "windows_idea.csv").open(encoding="utf-8-sig", newline="")))
    low = next(r for r in wrows if r["floor"] == "GF" and r["y0"] == "13.0" and r["y1"] == "13.0")
    talls = [r for r in wrows if r["floor"] == "FF" and r["y0"] == "13.0" and r["y1"] == "13.0"]
    if len(talls) != 3:
        raise SystemExit(f"ERROR: the living's tall windows: {len(talls)} in data/windows_idea.csv, 3 expected")
    x_a, x_b, head = float(low["x0"]), float(low["x1"]), float(low["head"])
    sill_t = min(float(r["sill"]) for r in talls) + STOREY["FF"][0] + 0.08            # the tall windows' sill above ±0.00 (the schedule gives it above the first floor +3.60)
    emit("base", "steel", "spandrel_panel", parts(box(x_a, 13.0 - 0.125 - 0.03, x_b, 13.0 - 0.125), head, sill_t), x=[x_a, x_b], z=[head, round(sill_t, 3)], note="black glass / black metal, the frames' colour (R-16)")
    emit("base", "steel", "screen_mullions", [m for r in talls for x in (float(r["x0"]), float(r["x1"])) for m in parts(box(x - 0.025, 13.0 - 0.05, x + 0.025, 13.0 + 0.05), gf, head)], n=2 * len(talls))
    soffit = STOREY["FF"][1]
    zc = gf + ch["height"]
    rods = parts(disc((cx, cy), 0.012, 4), zc, soffit)
    lamps = []
    for k in range(ch["lamps"]):
        a_ = 2 * math.pi * k / ch["lamps"]
        px, py = cx + ch["radius"] * math.cos(a_), cy + ch["radius"] * math.sin(a_)
        lamps += parts(box(px - ch["lamp"][0] / 2, py - ch["lamp"][0] / 2, px + ch["lamp"][0] / 2, py + ch["lamp"][0] / 2), zc - ch["lamp"][1], zc)
        rods += parts(LineString([(cx, cy), (px, py)]).buffer(0.01, cap_style=2), zc, zc + 0.02)
    lamps += parts(box(cx - ch["lamp"][0] * 0.8, cy - ch["lamp"][0] * 0.8, cx + ch["lamp"][0] * 0.8, cy + ch["lamp"][0] * 0.8), zc - ch["lamp"][1] * 1.4, zc)
    emit("light", "brass", "chandelier_frame", rods)
    emit("light", "lantern", "chandelier", lamps, at=[round(cx, 3), round(cy, 3)], height=ch["height"], lamps=ch["lamps"] + 1)
    lights = [[round(cx, 3), round(cy, 3), round(zc - ch["lamp"][1] / 2, 3)]]
    # the courtyard: the water trough and the olive in its pot (design_gf.typ inner-boxes)
    tr, ol = fu["trough"], fu["olive"]
    for k, b_ in enumerate(boxes_with(gft, "inner-boxes", "water trough")):
        emit("props", "honey", f"water_trough_{k}", parts(ring_of(rect(b_), 0, tr["wall"]), gf, gf + tr["height"]) + parts(rect(b_).buffer(-tr["wall"], join_style=2), gf, gf + tr["height"] - tr["water_below_rim"] - 0.05), box=b_, height=tr["height"])
        emit("props", "water", f"water_{k}", parts(rect(b_).buffer(-tr["wall"], join_style=2), gf + tr["height"] - tr["water_below_rim"] - 0.05, gf + tr["height"] - tr["water_below_rim"]))
    for k, b_ in enumerate(boxes_with(gft, "inner-boxes", "olive")):
        ox, oy, rad = (b_[0] + b_[2]) / 2, (b_[1] + b_[3]) / 2, (b_[2] - b_[0]) / 2
        emit("props", "honey", f"olive_pot_{k}", parts(disc((ox, oy), rad, 6).difference(disc((ox, oy), rad - 0.08, 6)), gf, gf + ol["pot"]) + parts(disc((ox, oy), rad - 0.08, 6), gf, gf + ol["pot"] - 0.12), radius=rad, height=ol["pot"])
        emit("props", "trunk", f"olive_trunk_{k}", parts(disc((ox, oy), rad - 0.08, 6), gf + ol["pot"] - 0.12, gf + ol["pot"] - 0.08) + parts(disc((ox, oy), ol["stem_radius"], 4), gf + ol["pot"] - 0.08, gf + ol["stem"]))
        crowns = []
        for dx, dy, dz, r_ in ol["crown"]:
            s_ = trimesh.creation.icosphere(subdivisions=1, radius=r_)
            s_.apply_translation([ox + dx, oy + dy, gf + dz])
            crowns.append(s_)
        emit("props", "foliage", f"olive_crown_{k}", crowns, at=[round(ox, 3), round(oy, 3)])
    rec["furnishing"] = {"benches": benches, "loose": {"sofa": [sx, sy, sr, sri], "table": [tx, ty, tr_], "chairs": [chs[0:4], chs[4:8]], "rug": rug}, "double_height_centre": [round(cx, 3), round(cy, 3)], "chandelier": lights[0]}

    # ---------- the site (V11's site frame: origin peg M1, the house = CSV + shift; the placement is unchanged): the existing farm, the driveway, the paths, the garden ----------
    st_site = C.get("site")
    if st_site:
        shx, shy = st_site["shift"]
        if abs(shx - g["SHIFT"][0]) > 0.002 or abs(shy - g["SHIFT"][1]) > 0.002:
            raise SystemExit(f"ERROR: character.yaml site.shift {st_site['shift']} is not the plans' placement {g['SHIFT']}")
        c_ = lambda p: (p[0] - shx, p[1] - shy)
        house = outer_face.buffer(0.05, join_style=2)
        rec["site"] = []
        for el in st_site["elements"]:
            kind, lab, mat = el["kind"], el["label"].replace("_", "-"), el["material"]
            if kind == "path":
                pts_ = [c_(p) for p in el["pts"]]
                poly_ = unary_union([seg_box(p, q, el["width"]) for p, q in zip(pts_, pts_[1:])] + [Point(p).buffer(el["width"] / 2, resolution=6) for p in pts_[1:-1]])
                meshes_ = parts(poly_.difference(house), ground - 0.005, ground + 0.03)
            elif kind == "slab":
                meshes_ = parts(Polygon([c_(p) for p in el["pts"]]).difference(house), ground - 0.01, ground + 0.012)
            elif kind in ("wall", "hedge"):
                pts_ = [c_(p) for p in el["pts"]]
                meshes_ = parts(unary_union([seg_box(p, q, el["width"]) for p, q in zip(pts_, pts_[1:])]).difference(house), ground, ground + el["height"])
            elif kind == "block":
                meshes_ = parts(Polygon([c_(p) for p in el["pts"]]), ground, ground + el["height"])
            elif kind == "canopy":
                x0_, y0_, x1_, y1_ = el["box"][0] - shx, el["box"][1] - shy, el["box"][2] - shx, el["box"][3] - shy
                meshes_ = parts(box(x0_, y0_, x1_, y1_), ground + el["height"] - 0.12, ground + el["height"])
                for px_, py_ in ((x0_, y0_), (x1_ - 0.12, y0_), (x0_, y1_ - 0.12), (x1_ - 0.12, y1_ - 0.12)):
                    meshes_ += parts(box(px_, py_, px_ + 0.12, py_ + 0.12), ground, ground + el["height"] - 0.12)
            elif kind == "palm":
                px_, py_ = c_(el["at"])
                meshes_ = parts(Point(px_, py_).buffer(el["radius"], resolution=8), ground, ground + el["height"])
                crown_ = trimesh.creation.icosphere(subdivisions=1, radius=el["crown"])
                crown_.apply_scale([1.0, 1.0, 0.45])
                crown_.apply_translation([px_, py_, ground + el["height"]])
                emit("site", "foliage", lab + "-crown", [crown_], kind="palm_crown", existing=True)
            else:
                meshes_ = parts(box(el["box"][0] - shx, el["box"][1] - shy, el["box"][2] - shx, el["box"][3] - shy).difference(house), ground, ground + el["height"])
            n_ = emit("site", mat, lab, meshes_, kind=kind, note=el.get("note", ""), existing=bool(el.get("existing")))
            rec["site"].append({"name": n_, "label": lab, "kind": kind, "existing": bool(el.get("existing"))})

    rec["flags"] = [
        "Character study (3d/character.yaml), THE IDEA: a STYLE STUDY, PROVISIONAL: V11's palette and language on the idea's model (cream plaster; the honey-tone render of the plinth, "
        "the band, the main cornice, the copings, the quoins, the fins and the pilasters; sand outdoor porcelain; marble-look porcelain inside; walnut; black steel divided-lite windows); flat colours, the sun and its shadows",
        "Character study: simple blocks for the north liwan's bench with its cushions, the LOOSE furniture of R-16 (the back liwan's curved sofa and round table, the double height's two armchairs, the rug, the chandelier), the black spandrel panel and the screen's mullions on y 13.0, the olive and the water trough, "
        "the malqaf head's timber louvres; heights and loose items are in character.yaml (assumed, not design decisions)",
        "Character study: the site's elements are V11's (the same placement on the site): the existing farm approximate, the paths and the garden proposals of studies/site_plan.typ",
    ]
    summary["character"] = {**rec, "enabled": True, "hide": hide, "palette": pal, "assign": C["assign"], "views": list(C["views"])}
    summary["flags"] += rec["flags"]

    # ---------- the viewer block ----------
    bm = {k: {"title": v["title"], "eye": [v["eye"][0], v["eye"][2], v["eye"][1]], "target": [v["target"][0], v["target"][2], v["target"][1]], "night": bool(v.get("night"))}
          for k, v in C["views"].items()}
    return {"enabled": True, "note": C["note"], "palette": pal, "assign": C["assign"], "hide": hide, "hide_when_sunken": [], "sun": C.get("sun", ""),
            "defaults": {"pergola": False, "sunken": False},
            "lights": [[x, z, y] for x, y, z in lights],
            "night": {"background": C["night"]["background"], "lights": [[x, z, y, i] for x, y, z, i in C["night"]["point_lights"]]},
            "bookmarks": bm}
