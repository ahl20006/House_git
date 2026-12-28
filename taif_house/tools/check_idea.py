"""check_idea.py · Taif / Palm House · THE IDEA (branch idea-ne-corner) · one command to check the idea's documents (study row R-14).

A FORK of tools/check.py (V11.0), which stays untouched and still describes V11. Run from anywhere:   python taif_house/tools/check_idea.py [--out DIR]
It
  1. compiles every document of the DOCS list below into a TEMPORARY folder (or into DIR with --out; never into output/), any error is a problem,
     and reads the PDFs (pdftotext or pypdf) for their "all checks passed" lines; a WARNING or CHECKS FAILED block in such a PDF is a problem;
  2. checks the presentation: A3 landscape, PRESENTATION_SHEETS sheets;
  3. compares every room of studies/guest_wing.typ and studies/east_wing.typ with data/rooms_gf.csv (the same corner points);
  4. compares every room of studies/ff_family.typ with data/rooms_ff.csv, both ways (the idea has one first-floor study; V11 had two, compared in design_ff.typ);
  5. checks that every open item of data/open_items.csv is in docs/OPEN_LIST.md, and that the active files carry no old version label (as V11's check;
     data/study_register.csv is left out of the label scan as data/decisions.csv is: both cite the archived studies by their versions).
  6. R-12: rebuilds the three DXFs (tools/make_dxf.py, make_dxf_ff.py, make_dxf_roof.py) in the TEMPORARY folder and reads them back: the same rooms and
     areas as the two CSVs, the same windows as data/windows_idea.csv, the shear walls of studies/structure.typ, the idea's outline on the roof;
     and compares them, entity by entity, with output/*.dxf (a stale DXF in output/ is a problem);
  7. R-12: rebuilds the 3D model of the idea (3d/build_3d.py) and runs its own checks (3d/check_3d.py).
It ends with "ALL CHECKS PASSED" or a list of problems (exit code 1). Needs typst, pdftotext (or pypdf), ezdxf, and the 3D model's packages (3d/README_3D.md).
"""
import ast
import csv
import math
import os
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
ROOT = Path(__file__).resolve().parent.parent          # taif_house

# ---------- THE LIST OF DOCUMENTS: (source, PDF name, lines the PDF must contain) · add the new S-3 files here ----------
# An empty list = compile only (a study sheet whose FAIL / CHECK words are results, not errors).
DOCS = [
    ("design_gf.typ", "design_gf.pdf", ["All checks passed"]),
    ("design_ff.typ", "design_ff.pdf", ["All checks passed", "matches the two studies room for room"]),
    ("studies/ff_family.typ", "ff_family.pdf", ["Every room inside the buildable zone"]),
    ("studies/ff_buildable.typ", "ff_buildable.pdf", []),
    ("studies/east_wing.typ", "east_wing.pdf", ["All rooms inside the block, no overlaps"]),
    ("studies/guest_wing.typ", "guest_wing.pdf", ["All rooms inside the block, no overlaps, no gaps"]),
    ("studies/structure.typ", "structure.pdf", ["Preliminary structural study", "drawing checks passed"]),
    ("studies/sections.typ", "sections.pdf", []),
    ("studies/roof.typ", "roof.pdf", ["Study checks passed"]),
    ("studies/setout.typ", "setout.pdf", ["Set-out sheet checks: status OK"]),
    ("studies/site_plan.typ", "site_plan.pdf", ["Study checks passed"]),
    ("studies/air_system.typ", "air_system.pdf", ["Air system study v4", "checks passed"]),
    ("studies/g1_site.typ", "g1_site.pdf", []),
    ("studies/g2_structure.typ", "g2_structure.pdf", []),
    ("studies/g3_escape.typ", "g3_escape.pdf", []),
    ("studies/g4_services.typ", "g4_services.pdf", []),
    ("studies/g5_environment.typ", "g5_environment.pdf", []),
    ("studies/g6_rooms.typ", "g6_rooms.pdf", []),
    ("studies/g7_roof.typ", "g7_roof.pdf", []),
    ("docs/review/review_idea.typ", "review_idea.pdf", []),
    ("studies/final_comparison.typ", "idea_vs_v11_final.pdf", []),
    ("studies/r7_projection.typ", "r7_projection.pdf", []),
    ("studies/r8_fins.typ", "r8_fins.pdf", []),
    ("studies/n3a_laundry_door.typ", "n3a_laundry_door.pdf", []),
    ("studies/r4a_review.typ", "r4a_review.pdf", []),
    ("studies/register.typ", "register.pdf", []),
    ("docs/review/review_status.typ", "Design_Review_status_V10.0.pdf", ["Review status", "V10.0"]),
    ("docs/review/design_review.typ", "design_review_check.pdf", []),
    ("presentation.typ", "presentation.pdf", []),
]
PRESENTATION = "presentation.pdf"      # the PDF name of the presentation in DOCS
PRESENTATION_SHEETS = 31               # the idea's presentation after R-12 (sheet 31: the shear walls, the close pairs; R-11: 30; S-3: 29; idea-frozen-6: 25; V11: 12)
GF_STUDIES = {"studies/guest_wing.typ": (0.0, 10.4), "studies/east_wing.typ": (8.95, 0.0)}   # local → CSV (dx, dy)
NOT_ROOMS = {"Malqaf chamber"}         # drawn as a block part in east_wing.typ, not a room of data/rooms_gf.csv (a dry equipment chamber, R-8)
FF_STUDY = "studies/ff_family.typ"

problems = []
not_checked = []


def ok(msg):
    print("  ok  " + msg)


def bad(msg):
    print("  !!  " + msg)
    problems.append(msg)


def skip(msg):
    print("  --  NOT CHECKED: " + msg)
    not_checked.append(msg)


def area(P):
    return abs(sum(P[i][0] * P[(i + 1) % len(P)][1] - P[(i + 1) % len(P)][0] * P[i][1] for i in range(len(P)))) / 2


def rect(x, y, w, d):
    return [(x - w / 2, y - d / 2), (x + w / 2, y - d / 2), (x + w / 2, y + d / 2), (x - w / 2, y + d / 2)]


def same_poly(P, Q, tol=0.002):
    return len(P) == len(Q) and all(any(math.dist(p, q) <= tol for q in Q) for p in P)


def bbox(P):
    return (min(p[0] for p in P), min(p[1] for p in P), max(p[0] for p in P), max(p[1] for p in P))


def read_csv(name):
    with open(ROOT / "data" / name, encoding="utf-8", newline="") as f:
        return [r for r in csv.DictReader(f) if r.get("name", "x") and not r.get("name", "").startswith("#")]


def csv_poly(r):
    pts = [s.strip() for s in (r.get("pts") or "").split(";") if s.strip()]
    if len(pts) >= 3:
        return [tuple(float(v) for v in s.split()) for s in pts]
    return rect(*(float(r[k]) for k in ("x", "y", "w", "d")))


# ---------- 1: compile and read the check lines ----------
print("1. Compile (%d documents)" % len(DOCS))
keep = None
if "--out" in sys.argv[1:-1]:
    keep = Path(sys.argv[sys.argv.index("--out") + 1]).resolve()
    if keep == (ROOT / "output").resolve():
        sys.exit("check_idea.py does not write into output/: give another folder")
    keep.mkdir(parents=True, exist_ok=True)
tmp = keep or Path(tempfile.mkdtemp())
typst = shutil.which("typst")
pdftotext = shutil.which("pdftotext")
if not typst:
    bad("typst not found on PATH")
try:
    import pypdf as _pypdf
except ImportError:
    _pypdf = None
if not pdftotext and not _pypdf:
    bad("neither pdftotext (Git for Windows: C:\\Program Files\\Git\\ucrt64\\bin) nor pypdf (pip install pypdf) is available")
pdftotext = pdftotext or (_pypdf and "pypdf")   # either reader lets the text checks run


def pdf_text(path, layout=True):
    """The PDF's text, one form feed per page: pdftotext when it works, else pypdf."""
    if pdftotext and pdftotext != "pypdf":
        r = subprocess.run([pdftotext] + (["-layout"] if layout else []) + [str(path), "-"], capture_output=True, text=True, encoding="utf-8", errors="replace")
        if r.returncode == 0 and r.stdout.strip():
            return r.stdout
    if _pypdf is None:
        return ""
    return "".join((page.extract_text() or "") + "\f" for page in _pypdf.PdfReader(str(path)).pages)


compiled = {}
for src, name, musts in DOCS if typst else []:
    out = tmp / name
    if not (ROOT / src).exists():
        bad(f"{src} is in the DOCS list but not in the repository")
        continue
    r = subprocess.run([typst, "compile", "--root", str(ROOT), str(ROOT / src), str(out)], capture_output=True, text=True, encoding="utf-8")
    errors = [l for l in r.stderr.splitlines() if l.startswith("error")]
    if r.returncode != 0 or errors:
        bad(f"{src} does not compile: {errors[:1] or r.stderr[:200]}")
        continue
    compiled[name] = out
    ok(f"{src} compiles → {name}" + ("" if musts else "  (compile only)"))
    if musts and pdftotext:
        text = pdf_text(out)
        flat = " ".join(text.split())
        for must in musts:
            if must in text or must in flat:
                ok(f"{src}: “{must}”")
            else:
                bad(f"{src}: “{must}” not found")
        for word in ("WARNING", "CHECKS FAILED"):
            if word in text:
                line = next((" ".join(l.split()) for l in text.splitlines() if word in l), word)
                bad(f"{src}: a {word} block is shown: {line[:160]}")

# ---------- 2: the presentation ----------
print("2. Presentation")
if PRESENTATION in compiled and pdftotext:
    p = compiled[PRESENTATION]
    pages = pdf_text(p, layout=False).count("\f")
    a3 = re.search(rb"/MediaBox\s*\[\s*0\s+0\s+(1190\.\d+|1191(\.\d+)?)\s+(841\.\d+|842(\.\d+)?)\s*\]", p.read_bytes()) is not None
    if pages == PRESENTATION_SHEETS and a3:
        ok(f"presentation.typ: {pages} sheets, A3 landscape")
    else:
        bad(f"presentation.typ: {pages} sheets, A3 landscape: {a3} (expected {PRESENTATION_SHEETS} sheets, A3)")
else:
    bad("the presentation was not compiled: its sheets are not checked")

# ---------- 3: ground-floor studies against the CSV ----------
print("3. Ground-floor block studies against data/rooms_gf.csv")
rows = {r["name"]: r for r in read_csv("rooms_gf.csv")}


def grab(text, name):
    m = re.search(r"#let\s+" + re.escape(name) + r"\s*=\s*\(", text)
    if not m:
        return ""
    i, depth = m.end() - 1, 0
    for j in range(i, len(text)):
        depth += {"(": 1, ")": -1}.get(text[j], 0)
        if depth == 0:
            return text[i:j + 1]
    return ""


def live(block):
    return "\n".join(l for l in block.splitlines() if not l.strip().startswith("//"))


def no_comments(text):
    return "\n".join(l.split("//")[0] for l in text.splitlines())


RECT = r'\(\s*"([^"]+)",\s*(-?[\d.]+),\s*(-?[\d.]+),\s*(-?[\d.]+),\s*(-?[\d.]+),\s*"(\w+)"\s*\)'
POLY = r'\(\s*"([^"]+)",\s*(\((?:\s*\(\s*-?[\d.]+\s*,\s*-?[\d.]+\s*\)\s*,?)+\s*\)),\s*"(\w+)"\s*\)'
for src, (dx, dy) in GF_STUDIES.items():
    text = no_comments((ROOT / src).read_text(encoding="utf-8"))
    found = [(n, [rect(float(x) + dx, float(y) + dy, float(w), float(d))]) for n, x, y, w, d, _ in re.findall(RECT, live(grab(text, "rooms-data")))]
    found += [(n, [[(p[0] + dx, p[1] + dy) for p in ast.literal_eval(pts)]]) for n, pts, _ in re.findall(POLY, live(grab(text, "poly-rooms")))]
    for n, x, y, w, d, _ in re.findall(RECT, live(grab(text, "annexes"))):      # a room part drawn outside the block: "Room · part" joins "Room"
        base = n.split(" · ")[0]
        for m, parts in found:
            if m == base:
                parts.append(rect(float(x) + dx, float(y) + dy, float(w), float(d)))
                break
        else:
            bad(f"{src}: the annex “{n}” has no room “{base}”")
    n_rooms, s, s_csv, wrong = 0, 0.0, 0.0, 0
    for n, parts in found:
        a = sum(area(P) for P in parts)
        if n in NOT_ROOMS:
            ok(f"{src}: “{n}” ({a:.2f} m²) is a block part, not a room of the CSV (not compared)")
            continue
        n_rooms += 1
        s += a
        if n not in rows:
            bad(f"{src}: room “{n}” is not in the CSV")
            wrong += 1
            continue
        Q = csv_poly(rows[n])
        s_csv += area(Q)
        if len(parts) == 1:
            same = same_poly(parts[0], Q)
        else:                                   # a room in parts: the same area and the same bounding box as the CSV room
            allp = [p for P in parts for p in P]
            same = abs(a - area(Q)) < 0.005 and all(abs(u - v) <= 0.002 for u, v in zip(bbox(allp), bbox(Q)))
        if not same:
            bad(f"{src}: room “{n}” differs from the CSV (study {a:.2f} m², x {bbox([p for P in parts for p in P])[0]:g}–{bbox([p for P in parts for p in P])[2]:g}, y {bbox([p for P in parts for p in P])[1]:g}–{bbox([p for P in parts for p in P])[3]:g}; CSV {area(Q):.2f} m², x {bbox(Q)[0]:g}–{bbox(Q)[2]:g}, y {bbox(Q)[1]:g}–{bbox(Q)[3]:g})")
            wrong += 1
    if n_rooms and not wrong and abs(s - s_csv) < 0.02:
        ok(f"{src}: {n_rooms} rooms match the CSV, {s:.2f} m²")
    elif not n_rooms:
        bad(f"{src}: no room read from the study")

# ---------- 4: the first-floor study against the CSV ----------
print("4. First-floor study against data/rooms_ff.csv")
ff_rows = {r["name"]: r for r in read_csv("rooms_ff.csv")}
text = no_comments((ROOT / FF_STUDY).read_text(encoding="utf-8"))
block = grab(text, "rooms")
ff_found = {}
for m in re.finditer(r'R\("([^"]+)",\s*', block):
    rest = block[m.end():]
    if rest.startswith("rect-pts("):
        x0, y0, x1, y1 = (float(v) for v in rest[len("rect-pts("):rest.index(")")].split(","))
        P = [(x0, y0), (x1, y0), (x1, y1), (x0, y1)]
    else:
        depth = 0
        for j, ch in enumerate(rest):
            depth += {"(": 1, ")": -1}.get(ch, 0)
            if depth == 0:
                break
        P = [tuple(p) for p in ast.literal_eval(rest[:j + 1])]
    ff_found.setdefault(m.group(1), P)          # the first definition of a name (a later .map() may repeat it)
wrong = 0
for n, P in ff_found.items():
    if n not in ff_rows:
        bad(f"{FF_STUDY}: room “{n}” is not in the CSV")
        wrong += 1
    elif not same_poly(P, csv_poly(ff_rows[n])):
        bad(f"{FF_STUDY}: room “{n}” differs from the CSV")
        wrong += 1
for n in ff_rows:
    if n not in ff_found:
        bad(f"data/rooms_ff.csv: room “{n}” is not in {FF_STUDY}")
        wrong += 1
if ff_found and not wrong:
    ok(f"{FF_STUDY}: {len(ff_found)} rooms match the CSV both ways, {sum(area(P) for P in ff_found.values()):.2f} m²")
elif not ff_found:
    bad(f"{FF_STUDY}: no room read from the study")

# ---------- 5: open items and version labels (as tools/check.py) ----------
print("5. Open items and version labels")
items_md = (ROOT / "docs" / "OPEN_LIST.md").read_text(encoding="utf-8") if (ROOT / "docs" / "OPEN_LIST.md").exists() else ""
items = read_csv("open_items.csv")
lost = [o["key"] for o in items if o["key"].lower() not in items_md.lower()]
if not items_md:
    bad("docs/OPEN_LIST.md is missing")
elif lost:
    bad(f"open items not in docs/OPEN_LIST.md: {lost}")
else:
    ok(f"all {len(items)} open items of data/open_items.csv are in docs/OPEN_LIST.md")
active = [p for p in ROOT.rglob("*") if p.is_file() and p.suffix in (".typ", ".py", ".md", ".csv") and "archive" not in p.parts and p.name not in ("PROJECT_V10.md", "decisions.csv", "review_status.typ", "study_register.csv")]   # the register cites the archived studies by their versions, as decisions.csv does
active.append(ROOT.parent / "README.md")
old = []
for p in active:
    for i, line in enumerate(p.read_text(encoding="utf-8").splitlines(), 1):
        if re.search(r"\bV[345]\.\d", line) and not re.search(r"fallback|tag v5\.0|tag v6\.0|V5\.0 solution|V5\.0 columns|as in V5\.0|split", line, re.I):
            old.append(f"{p.relative_to(ROOT.parent)}:{i}")
if old:
    bad(f"old version labels in active files: {old[:8]}{' …' if len(old) > 8 else ''}")
else:
    ok(f"no old version labels in {len(active)} active files")

# ---------- 6: the three DXFs (R-12: redrawn for the idea) ----------
print("6. DXF (built in the temporary folder, read back, compared with output/)")
try:
    import ezdxf
except ImportError:
    ezdxf = None
    bad("ezdxf not installed (pip install ezdxf)")
sys.path.insert(0, str(ROOT / "tools"))
dxf_dir = tmp / "dxf"
dxf_dir.mkdir(exist_ok=True)
dxf_env = dict(os.environ, TAIF_DXF_DIR=str(dxf_dir), PYTHONIOENCODING="utf-8")
SHIFT = ast.literal_eval(re.search(r"#let\s+shift\s*=\s*(\([^)]*\))", (ROOT / "design_gf.typ").read_text(encoding="utf-8")).group(1))
IDEA_OUTLINE = ast.literal_eval(grab((ROOT / "design_gf.typ").read_text(encoding="utf-8"), "outline-csv-gf-floor"))


def to_csv(p):
    """DXF point → CSV frame (the tools write (x + shift, -(y + shift)); rotation 0)."""
    return (p[0] - SHIFT[0], -p[1] - SHIFT[1])


def signature(path):
    """Every entity of the model space as a sortable tuple: the DXF's content without its handles and dates."""
    out = []
    for e in ezdxf.readfile(path).modelspace():
        k = e.dxftype()
        if k == "LINE":
            g = (tuple(round(v, 4) for v in e.dxf.start)[:2], tuple(round(v, 4) for v in e.dxf.end)[:2])
        elif k == "LWPOLYLINE":
            g = (tuple((round(p[0], 4), round(p[1], 4)) for p in e.get_points("xy")), bool(e.closed))
        elif k == "CIRCLE":
            g = (tuple(round(v, 4) for v in e.dxf.center)[:2], round(e.dxf.radius, 4))
        elif k == "MTEXT":
            g = (e.text, tuple(round(v, 4) for v in e.dxf.insert)[:2])
        else:
            g = ()
        out.append((k, e.dxf.layer, repr(g), repr([(c, v) for c, v in e.get_xdata("HOUSE")]) if e.has_xdata("HOUSE") else ""))
    return sorted(out)


def same_seg(s, q, tol=0.006):
    return all(math.dist(a, b) <= tol for a, b in zip(s, q)) or all(math.dist(a, b) <= tol for a, b in zip(s, q[::-1]))


with open(ROOT / "data" / "windows_idea.csv", encoding="utf-8", newline="") as f:
    WINDOWS = [r for r in csv.DictReader(f) if r.get("id")]
try:
    from dxf_common import query as _query
    SHEAR = _query("studies/structure.typ", "dxf-structure")["shear-walls"]
except SystemExit as e:
    SHEAR = None
    bad(f"studies/structure.typ <dxf-structure> not read: {e}")
for tool, out, csv_name, floor in (("make_dxf.py", "taif_ground_floor_V11.0.dxf", "rooms_gf.csv", "GF"), ("make_dxf_ff.py", "taif_first_floor_V11.0.dxf", "rooms_ff.csv", "FF"),
                                   ("make_dxf_roof.py", "taif_roof_V11.0.dxf", None, "roof")):
    r = subprocess.run([sys.executable, str(ROOT / "tools" / tool)], capture_output=True, text=True, encoding="utf-8", errors="replace", env=dxf_env)
    if r.returncode != 0:
        bad(f"{tool} failed: " + (r.stderr.strip() or r.stdout.strip())[-300:])
        continue
    ok(f"{tool}: " + r.stdout.strip().split("  · ", 1)[-1])
    if ezdxf is None:
        continue
    ms = ezdxf.readfile(dxf_dir / out).modelspace()
    if csv_name:
        want = {r["name"]: area(csv_poly(r)) for r in read_csv(csv_name)}
        seen = {}
        for e in ms.query("LWPOLYLINE"):
            if e.has_xdata("HOUSE") and not e.dxf.layer.startswith("STRUCT-"):
                seen[e.get_xdata("HOUSE")[0].value] = area([(p[0], -p[1]) for p in e.get_points("xy")])
        missing = set(want) - set(seen)
        wrong = [n for n in seen if n in want and abs(seen[n] - want[n]) > 0.005]
        if missing:
            bad(f"{out}: rooms missing: {sorted(missing)}")
        if wrong:
            bad(f"{out}: areas differ from {csv_name}: {wrong}")
        if not missing and not wrong:
            ok(f"{out}: {len(want)} rooms, every area equals {csv_name} ({sum(want.values()):.2f} m²)")
        # the windows: the schedule's rows of this floor (the roof light is a row of the first floor: it is on the roof DXF)
        sched = [(w["id"], ((float(w["x0"]), float(w["y0"])), (float(w["x1"]), float(w["y1"])))) for w in WINDOWS if w["floor"] == floor and not w["id"].startswith("W-R")]
        drawn = [(to_csv(e.dxf.start), to_csv(e.dxf.end)) for e in ms.query('LINE[layer=="WINDOWS"]')]
        lost = [i for i, s in sched if not any(same_seg(s, d) for d in drawn)]
        extra = [d for d in drawn if not any(same_seg(s, d) for i, s in sched)]
        if lost or extra:
            bad(f"{out}: windows differ from data/windows_idea.csv: missing {lost}, not in the schedule {[tuple((round(a, 3), round(b, 3)) for a, b in d) for d in extra]}")
        else:
            ok(f"{out}: {len(drawn)} windows, the same as data/windows_idea.csv ({floor})")
        if SHEAR is not None:
            want_sw = sorted(w["id"] for w in SHEAR if floor == "GF" or w["to"] == "roof")
            got_sw = sorted(e.get_xdata("HOUSE")[0].value for e in ms.query('LWPOLYLINE[layer=="STRUCT-SHEAR-WALLS"]'))
            if want_sw != got_sw:
                bad(f"{out}: shear walls {got_sw}, studies/structure.typ has {want_sw} on this floor")
            else:
                ok(f"{out}: {len(got_sw)} RC shear walls ({', '.join(got_sw)}), as studies/structure.typ")
    else:
        o = [[to_csv(p) for p in e.get_points("xy")] for e in ms.query('LWPOLYLINE[layer=="ROOF-OUTLINE"]')]
        if len(o) == 1 and same_poly(o[0], IDEA_OUTLINE):
            ok(f"{out}: the roof's outline is the idea's ({area(o[0]):.2f} m² on axes)")
        else:
            bad(f"{out}: the roof's outline is not the idea's outline (design_gf.typ outline-csv-gf-floor)")
        lights = [w for w in WINDOWS if w["id"].startswith("W-R")]
        glass = [bbox([to_csv(p) for p in e.get_points("xy")]) for e in ms.query('LWPOLYLINE[layer=="ROOF-LIGHT"]') if e.has_xdata("HOUSE")]
        for w in lights:
            b = (float(w["x0"]), float(w["y0"]), float(w["x1"]), float(w["y1"]))
            if any(all(abs(u - v) < 0.006 for u, v in zip(b, g)) for g in glass):
                ok(f"{out}: the roof light {w['id']} is where data/windows_idea.csv has it")
            else:
                bad(f"{out}: the roof light {w['id']} of data/windows_idea.csv is not drawn there")
    kept = ROOT / "output" / out
    if not kept.exists():
        bad(f"output/{out} is missing: run tools/{tool}")
    elif signature(kept) != signature(dxf_dir / out):
        bad(f"output/{out} is not the current drawing: run tools/{tool}")
    else:
        ok(f"output/{out}: the same entities as the fresh build")

# ---------- 7: the 3D model (R-12: rebuilt for the idea) ----------
print("7. 3D model")
for tool in ("build_3d.py", "check_3d.py"):
    r = subprocess.run([sys.executable, str(ROOT / "3d" / tool)], capture_output=True, text=True, encoding="utf-8", errors="replace", env=dict(os.environ, PYTHONIOENCODING="utf-8"))
    last = (r.stdout.strip().splitlines() or [""])[-1]
    if r.returncode != 0:
        bad(f"3d/{tool}: {last or r.stderr.strip()[-300:]}")
        break
    ok(f"3d/{tool}: {last}")

if not keep:
    shutil.rmtree(tmp, ignore_errors=True)
print()
if problems:
    print(f"{len(problems)} PROBLEM(S)" + (f" · {len(not_checked)} part(s) not checked" if not_checked else "") + f" · {len(DOCS)} documents, the DXFs and the 3D model checked")
    for p in problems:
        print("  - " + p)
    sys.exit(1)
print(f"ALL CHECKS PASSED · {len(DOCS)} documents, the three DXFs and the 3D model")
