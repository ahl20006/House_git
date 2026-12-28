"""make_dxf_roof.py · Taif / Palm House · V11-idea (R-12, 24 Dec 2026) · writes the DXF of the IDEA's roof plan (outline, the holes, the attic line,
the hatch and its ladder, the kids' room's roof light, the malqaf head, the service zones, the outlets, the walkways and gates, the fins' pilasters).

Run from anywhere:   python taif_house/tools/make_dxf_roof.py
Output:              taif_house/output/taif_roof_V11.0.dxf   (units: metres, north up, the same site frame as the floor DXFs)

Nothing is typed in twice: the geometry is the <roof-data> metadata of studies/g7_roof.typ (the idea's roof study, group 7; read with `typst query`),
placed on the site with the shift of design_gf.typ; the site from base.typ. (R-12: until now this tool drew V11's roof from studies/roof.typ.)
Every position on the roof is PROPOSED by the study. Coordinates: the Typst frame has y pointing south; the DXF uses y up, so (x, y) becomes (x, -y).
Needs: typst on PATH, pip install ezdxf
"""
import ast
import re
import sys
from pathlib import Path

import ezdxf

from dxf_common import STATE, out_dir, shown, query

ROOT = Path(__file__).resolve().parent.parent          # taif_house
OUT = (out_dir() or ROOT / "output") / "taif_roof_V11.0.dxf"   # TAIF_DXF_DIR: another folder (tools/check_idea.py builds there and compares)
data = query("studies/g7_roof.typ", "roof-data")


def grab(text, name):
    m = re.search(r"#let\s+" + re.escape(name) + r"\s*=\s*\(", text)
    i, depth = m.end() - 1, 0
    for j in range(i, len(text)):
        depth += {"(": 1, ")": -1}.get(text[j], 0)
        if depth == 0:
            return ast.literal_eval(text[i:j + 1])


base = (ROOT / "base.typ").read_text(encoding="utf-8")
site = {k: grab(base, k) for k in ("land", "env", "drv", "lane", "nwall", "south", "T1", "T2")}
SHIFT = grab((ROOT / "design_gf.typ").read_text(encoding="utf-8"), "shift")


def place(p):
    return (p[0] + SHIFT[0], p[1] + SHIFT[1])


def dxf(p):
    return (p[0], -p[1])


def centroid(P):
    return (sum(p[0] for p in P) / len(P), sum(p[1] for p in P) / len(P))


doc = ezdxf.new("R2010", setup=True)
doc.units = ezdxf.units.M
doc.header["$INSUNITS"] = 6
doc.header["$MEASUREMENT"] = 1
doc.appids.add("HOUSE")
msp = doc.modelspace()
LAYERS = {
    "SITE-LAND": (8, "CONTINUOUS", "plot boundary"), "SITE-ENVELOPE": (3, "CONTINUOUS", "buildable envelope (setback lines)"), "SITE-DRIVEWAY": (5, "CONTINUOUS", "driveway"),
    "SITE-LANE": (7, "CONTINUOUS", "lane edge and north wall"), "SITE-SOUTH": (3, "DASHED", "south line of the plot"), "SITE-PALMS": (94, "CONTINUOUS", "palm trunks and 1 m clear circles"),
    "ROOF-OUTLINE": (1, "CONTINUOUS", "the outer walls, wall centre lines (the main cornice on their outer face)"),
    "ROOF-STEP": (1, "DASHED", "the north block / south wing line y 19.25: the attic's south wall, the parapet step"),
    "ROOF-HOLES": (150, "CONTINUOUS", "open to the sky: the courtyard, the south court (a first-floor terrace over the men's majlis)"),
    "ROOF-PARTS": (9, "DASHED", "the roofs over the double-height living and the loggia, the free room's and the gym's roofs"),
    "ROOF-ATTIC": (30, "CONTINUOUS", "the attic screen wall's outer face, set back 1.0 m from the facade face"),
    "ROOF-ACCESS": (252, "CONTINUOUS", "the roof hatch, its kerb and the steel ladder below it (maintenance only: no stair room on the roof)"),
    "ROOF-LIGHT": (4, "CONTINUOUS", "the kids' room's openable roof light (R-11): glass and kerb"),
    "ROOF-MALQAF": (5, "CONTINUOUS", "the malqaf head (north-east) and its shaft"),
    "ROOF-ZONES": (40, "DASHED", "service zones: AC outdoor units, water tank, water heater, the cooler"),
    "ROOF-DRAINS": (4, "CONTINUOUS", "roof outlets (proposed)"),
    "ROOF-WALKWAYS": (1, "DASHDOT", "0.9 m maintenance walkways and the gates G1 … G5"),
    "STRUCT-FINS": (5, "CONTINUOUS", "the six fins' pilasters, proud of the first-floor walls to the roof (R-10)"),
    "LABELS": (7, "CONTINUOUS", "labels"), "ANNOTATION": (7, "CONTINUOUS", "title, scale bar"),
}
for name, (colour, ltype, desc) in LAYERS.items():
    doc.layers.add(name, color=colour, linetype=ltype).description = desc


def pline(P, layer, closed=True, placed=False):
    pts = [dxf(p if placed else place(p)) for p in P]
    return msp.add_lwpolyline(pts, close=closed, dxfattribs={"layer": layer})


def label(p, text, layer="LABELS", h=0.15, attach=5):
    m = msp.add_mtext(text, dxfattribs={"layer": layer, "char_height": h, "attachment_point": attach})
    m.set_location(dxf(place(p)))


pline(site["land"], "SITE-LAND", placed=True)
pline(site["env"], "SITE-ENVELOPE", placed=True)
pline(site["drv"], "SITE-DRIVEWAY", placed=True)
for k in ("lane", "nwall"):
    pline(site[k], "SITE-LANE", closed=False, placed=True)
pline(site["south"], "SITE-SOUTH", closed=False, placed=True)
for T in (site["T1"], site["T2"]):
    msp.add_circle(dxf(T), 0.265, dxfattribs={"layer": "SITE-PALMS"})
    msp.add_circle(dxf(T), 1.0, dxfattribs={"layer": "SITE-PALMS"})

lv = data["levels"]
pline(data["outline"], "ROOF-OUTLINE")
pline(data["block-n"], "ROOF-STEP")
for h in data["holes"]:
    pline(h["pts"], "ROOF-HOLES").set_xdata("HOUSE", [(1000, h["name"])])
    label(centroid(h["pts"]), h["name"], h=0.14)
for r in data["roofs"]:
    pline(r["pts"], "ROOF-PARTS").set_xdata("HOUSE", [(1000, r["name"])])
    label(centroid(r["pts"]), r["name"], h=0.11)
e = pline(data["attic"], "ROOF-ATTIC")
e.set_xdata("HOUSE", [(1000, "attic line"), (1040, lv["attic-top"])])
label((6.6, 1.5), f"attic screen · set back {lv['setback']:.1f} m · coping +{lv['attic-top']:.2f} · the facade coping +{lv['coping']:.2f} · south wing parapet +{lv['south']:.2f}", h=0.14)
pline(data["tower-out"], "ROOF-MALQAF").set_xdata("HOUSE", [(1000, "malqaf head"), (1040, lv["malqaf"])])
pline(data["shaft"], "ROOF-MALQAF")
label(centroid(data["tower-out"]), f"malqaf head +{lv['malqaf']:.2f}", h=0.12)
pline(data["kerb"], "ROOF-ACCESS")
pline(data["hatch"], "ROOF-ACCESS").set_xdata("HOUSE", [(1000, "roof hatch"), (1040, lv["kerb"])])
s0, s1 = data["ladder"]["stiles"]
pline([(s0, data["ladder"]["rung-y"]), (s1, data["ladder"]["rung-y"])], "ROOF-ACCESS", closed=False)
label(centroid(data["hatch"]), f"hatch 0.90 × 0.90 · kerb +{lv['kerb']:.2f} · steel ladder below", h=0.09)
pline(data["roof-light"]["kerb"], "ROOF-LIGHT")
pline(data["roof-light"]["glass"], "ROOF-LIGHT").set_xdata("HOUSE", [(1000, "roof light W-R01"), (1040, lv["light"])])
label(centroid(data["roof-light"]["glass"]), f"roof light W-R01 (kids' room) · kerb +{lv['light']:.2f}", h=0.09)
for z in data["zones"]:
    e = pline(z["pts"], "ROOF-ZONES")
    e.set_xdata("HOUSE", [(1000, z["name"]), (1040, round(z["area"], 4))])
    label(centroid(z["pts"]), f"{z['name']}\\P{z['area']:.1f} m²", h=0.13)
for o in data["outlets"]:
    msp.add_circle(dxf(place((o["x"], o["y"]))), 0.15, dxfattribs={"layer": "ROOF-DRAINS"})
for w in data["walkways"]:
    pline(w, "ROOF-WALKWAYS", closed=False)
for g in data["gates"]:
    msp.add_circle(dxf(place(g["at"])), 0.25, dxfattribs={"layer": "ROOF-WALKWAYS"})
    label((g["at"][0] + 0.3, g["at"][1] - 0.3), g["name"], "ROOF-WALKWAYS", h=0.14)
for f in data["fins"]:
    b = f["box"]
    pline([(b[0], b[1]), (b[2], b[1]), (b[2], b[3]), (b[0], b[3])], "STRUCT-FINS").set_xdata("HOUSE", [(1000, f["id"])])
msp.add_line((18, -42), (28, -42), dxfattribs={"layer": "ANNOTATION"})
msp.add_mtext("10 m", dxfattribs={"layer": "ANNOTATION", "char_height": 0.35, "attachment_point": 8}).set_location((23, -41.7))
title = (f"Taif / Palm House · Roof plan · {STATE} (services only: hatch and ladder, the set-back attic, the malqaf head, the kids' roof light, the service zones)\\P"
         "Units: metres. Origin = peg M1; x east, square to the M line; y along the M line (drawn north up). The outline on wall centre lines; "
         f"roof slab +{lv['roof']:.2f}, finish +{lv['roof-fin']:.2f}; the main cornice +{lv['cornice'][0]:.2f} … +{lv['cornice'][1]:.2f}. "
         "Generated by tools/make_dxf_roof.py from studies/g7_roof.typ and base.typ. Every position PROPOSED; all sizes assumed.")
msp.add_mtext(title, dxfattribs={"layer": "ANNOTATION", "char_height": 0.45, "width": 30}).set_location((0, -44))

doc.saveas(OUT)
print(f"wrote {shown(OUT)}  · {len(data['zones'])} zones · {len(data['outlets'])} outlets · {len(data['walkways'])} walkways · {len(data['gates'])} gates · "
      f"attic line {len(data['attic'])} points · hatch · roof light")
sys.exit(0)
