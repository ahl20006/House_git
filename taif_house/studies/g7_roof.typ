// g7_roof.typ · Taif / Palm House · V11-idea · GROUP 7 · THE ROOF, THE ELEVATIONS, THE SECTIONS (S-3, 23 Dec 2026, branch idea-ne-corner, on the tag idea-frozen-6) · STUDY only.
// The group-7 rows of data/study_register.csv (F-01 … F-05) redone on the idea with V11's own method (studies/roof.typ: V11's record, left as it is).
// THE OWNER'S DECISIONS FOR THIS STAGE: (1) roof access by a STEEL LADDER + ROOF HATCH, maintenance only, no stair room on the roof; (2) the roof for SERVICES ONLY (AC units, the water
// heater, the tank, the malqaf head with its cooler); the south court over the men's majlis stays a first-floor terrace; (3) the facades in V11's language (docs/DESIGN_LANGUAGE.md).
// READ from the files: the six fins and the roof beams (studies/structure.typ), the windows (data/windows_idea.csv, written by tools/window_schedule.py: heights ASSUMED by type).
// TYPED by hand (each marked): the roofline's sizes (V11's, studies/roof.typ), the outline, the holes and the first-floor walls (data/rooms_ff.csv), the three outside doors
// (studies/g3_escape.typ), the sight distances. EVERY POSITION ON THE ROOF IS PROPOSED by this study: nothing here is in the plans yet, nothing in the plans is changed.
// CSV frame: x east, y south, wall centre lines; levels above the finished ground floor ±0.00.
#import "@preview/cetz:0.4.2"
#import "structure.typ": fins, fin, beams-roof, fin-face, fin-clear, roof-light   // R-10 (23 Dec 2026, owner): the fins 0.72 m out, pilasters proud to the roof (fin.top)

#let ink = rgb("#3d4a45"); #let accent = rgb("#2f6b4f"); #let sky = rgb("#2f5f8a"); #let red = rgb("#b5452f"); #let amber = rgb("#c25b00")
#let sand = rgb("#f3ead6"); #let sand-d = rgb("#e6dabd"); #let honey = rgb("#d8b47a"); #let steel = rgb("#1f2a30"); #let glass = rgb("#9fcbe0"); #let timber = rgb("#6b4a2b")
#let r2(v) = str(calc.round(v, digits: 2))
#let r1(v) = str(calc.round(v, digits: 1))
#let f2(v) = { let s = str(calc.round(v, digits: 2)); if not s.contains(".") { s + ".00" } else if s.split(".").at(1).len() == 1 { s + "0" } else { s } }
#let f1(v) = { let s = str(calc.round(v, digits: 1)); if s.contains(".") { s } else { s + ".0" } }
#let lv(v) = { let s = f2(calc.abs(v)); if v < 0 { "−" + s } else { "+" + s } }
#let H(body) = text(9pt, weight: "bold", fill: accent, body)
#let area(P) = calc.abs(range(P.len()).map(i => { let a = P.at(i); let b = P.at(calc.rem(i + 1, P.len())); a.at(0) * b.at(1) - b.at(0) * a.at(1) }).sum()) / 2
#let rect-pts(x0, y0, x1, y1) = ((x0, y0), (x1, y0), (x1, y1), (x0, y1))
#let barea(b) = (b.at(2) - b.at(0)) * (b.at(3) - b.at(1))
#let deg(v) = calc.atan(v).deg()
#let inside(pt, P) = {
  let (x, y) = pt
  let c = false
  for i in range(P.len()) {
    let (xi, yi) = P.at(i); let (xj, yj) = P.at(calc.rem(i + 1, P.len()))
    if (yi > y) != (yj > y) and x < (xj - xi) * (y - yi) / (yj - yi) + xi { c = not c }
  }
  c
}
#let in-box(pt, b) = pt.at(0) > b.at(0) and pt.at(0) < b.at(2) and pt.at(1) > b.at(1) and pt.at(1) < b.at(3)
#let box-in(b, P) = rect-pts(..b).all(pt => { let cx = (b.at(0) + b.at(2)) / 2; let cy = (b.at(1) + b.at(3)) / 2; inside((cx + 0.98 * (pt.at(0) - cx), cy + 0.98 * (pt.at(1) - cy)), P) })
#let boxes-apart(a, b) = a.at(2) <= b.at(0) + 1e-9 or b.at(2) <= a.at(0) + 1e-9 or a.at(3) <= b.at(1) + 1e-9 or b.at(3) <= a.at(1) + 1e-9
#let box-dist(b, p) = { let dx = calc.max(b.at(0) - p.at(0), 0, p.at(0) - b.at(2)); let dy = calc.max(b.at(1) - p.at(1), 0, p.at(1) - b.at(3)); calc.sqrt(dx * dx + dy * dy) }
#let tbl(cols, head, rows, size: 6.2pt) = table(columns: cols, inset: 2.4pt, stroke: 0.3pt + luma(180), fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f3f1ea") },
  ..head.map(c => text(size + 0.3pt, weight: "bold", fill: accent, c)), ..rows.map(r => r.map(c => text(size, c))).flatten())
#let pf(ok) = if ok { text(fill: accent, weight: "bold")[PASS] } else { text(fill: red, weight: "bold")[FAIL] }

// ---------- Levels and the roofline: V11's sizes (studies/roof.typ, typed), applied to the idea's form ----------
#let ff = 3.6
#let roof = 7.2
#let roof-slab = 0.20
#let roof-fin = 7.3
#let ground = -0.30
#let eye = ground + 1.6
#let cornice = (z0: 6.90, h: 0.45, proj: 0.30)
#let coping-top = 7.65
#let setback = 1.0
#let attic-vis = 1.38
#let attic-top = roof-fin + attic-vis
#let parapet-vis = 0.70
#let south-top = roof-fin + parapet-vis
#let rail-h = 1.10
#let band = (z0: 3.40, h: 0.12, proj: 0.08)
#let step = attic-top - south-top
#let plinth = 0.60

// ---------- The idea's outline, the roof's blocks and holes (typed from data/rooms_ff.csv and studies/structure.typ's voids-roof) ----------
#let outline = ((0, -1.0), (10.775, -1.0), (10.775, 4.3), (14.3, 4.3), (14.3, 24.25), (0, 24.25))
#let y-step = 19.25
#let block-n = ((0, -1.0), (10.775, -1.0), (10.775, 4.3), (14.3, 4.3), (14.3, y-step), (0, y-step))
#let wing-w = (0, y-step, 4.25, 24.25)
#let wing-e = (8.95, y-step, 14.3, 24.25)
#let sky-hole = (4.75, 7.9, 8.45, 13.0)
#let s-court = (4.25, y-step, 8.95, 24.25)
#let void-roof = (4.75, 13.0, 8.45, 16.65)
#let loggia-roof = (4.75, 16.65, 8.45, y-step)
#let in-off = setback - 0.125
#let attic = ((in-off, -1.0 + in-off), (10.775 - in-off, -1.0 + in-off), (10.775 - in-off, 4.3 + in-off), (14.3 - in-off, 4.3 + in-off), (14.3 - in-off, y-step), (in-off, y-step))
#let strip-area = area(block-n) - area(attic)
// the malqaf head: V11's head (L5, 1.6 × 2.4 outside, top +13.20), ASSUMED unchanged, over the idea's shaft (x 8.95–10.35 · y 5.5–6.5) and 1.2 m of the roof south of it
#let shaft = (8.95, 5.5, 10.35, 6.5)
#let tower = (8.95, 5.5, 10.35, 7.7)
#let tower-out = (tower.at(0) - 0.1, tower.at(1) - 0.1, tower.at(2) + 0.1, tower.at(3) + 0.1)
#let tower-top = 13.2
#let slot = (sill: 11.2, head: 12.6)
#let cooler = (10.55, 6.0, 11.35, 6.7)

// ---------- F-02 · the hatch and the ladder: in the hall's north end (the dead-end pocket beside the stair's arrival) ----------
#let hall = (x0: 2.75, x1: 4.25, y0: 2.3, arr: 3.375)
#let lad = (
  wall-face: hall.y0 + 0.10,
  rung-y: hall.y0 + 0.10 + 0.20,
  stiles: (3.25, 3.75),
  pitch: 0.28, n: 13,
  foot: ff, rung-top: roof-fin, post-top: roof-fin + 1.10,
  front: 0.76, side: 0.38,
)
#let hatch = (3.05, 2.45, 3.95, 3.35)
#let kerb = (hatch.at(0) - 0.10, hatch.at(1) - 0.10, hatch.at(2) + 0.10, hatch.at(3) + 0.10)
#let kerb-h = 0.20
#let lad-climb = lad.rung-top - lad.foot
#let lad-rungs = range(lad.n).map(i => lad.rung-top - i * lad.pitch)
#let lad-cx = (lad.stiles.at(0) + lad.stiles.at(1)) / 2
#let hatch-edge = (north: kerb.at(1) + 1.125, west: kerb.at(0) + 0.125)
#let edge-rule = 3.05

// ---------- R-11 (24 Dec 2026, owner) · the kids' room's OPENABLE ROOF LIGHT (structure.typ `roof-light`; data/windows_idea.csv W-R01) ----------
#let rl = roof-light.glass
#let rl-kerb = (rl.at(0) - roof-light.kerb-w, rl.at(1) - roof-light.kerb-w, rl.at(2) + roof-light.kerb-w, rl.at(3) + roof-light.kerb-w)
#let rl-room = (4.25, 2.3, 7.75, 6.5)
#let rl-top = roof-fin + roof-light.kerb-h
#let rl-open-top = rl-top + 0.06 + (rl-kerb.at(2) - rl-kerb.at(0)) * calc.sin(17deg)
#let box-gap(a, b) = { let dx = calc.max(a.at(0) - b.at(2), b.at(0) - a.at(2), 0); let dy = calc.max(a.at(1) - b.at(3), b.at(1) - a.at(3), 0); calc.sqrt(dx * dx + dy * dy) }

// ---------- F-04 · the service zones (owner: services only), all inside the attic ----------
#let cond-h = 1.2
#let cond-top = roof-fin + 0.1 + cond-h
#let tank-top = roof-fin + 1.0
#let equip-max = attic-top - roof-fin - 0.1
#let z-ac = (10.4, 15.4, 13.0, 18.6)
#let z-tank = (1.0, 6.5, 2.6, 9.1)
#let z-heater = (1.0, 9.5, 2.6, 11.0)
#let equip = (("AC outdoor units", z-ac), ("water tank", z-tank), ("water heater", z-heater), ("the cooler", cooler))
#let walk = (
  ((3.6, 3.7), (3.6, 14.8), (9.4, 14.8), (9.4, 17.0), (10.4, 17.0)),
  ((3.6, 7.2), (8.6, 7.2)),
  ((3.6, 10.2), (2.6, 10.2)),
  ((9.4, 14.8), (9.4, 8.45), (10.95, 8.45), (10.95, 6.7)),
)
#let walk-len = walk.map(P => range(P.len() - 1).map(i => calc.abs(P.at(i + 1).at(0) - P.at(i).at(0)) + calc.abs(P.at(i + 1).at(1) - P.at(i).at(1))).sum()).sum()
#let gates = (((2.0, y-step), [G1 · to the free room's roof]), ((11.6, y-step), [G2 · to the gym's roof]), ((5.6, -1.0 + in-off), [G3 · to the north strip]), ((14.3 - in-off, 11.0), [G4 · to the east strip]), ((in-off, 12.0), [G5 · to the west strip]))
// roof outlets (proposed; falls 1.5 % as V11; the downpipes inside, in chases: to coordinate with group 4): (x, y, area)
#let outlets = (
  (1.25, 4.6, "in"), (1.25, 12.2, "in"), (1.25, 18.3, "in"), (6.6, 0.4, "in"), (7.3, 5.9, "in"), (12.95, 8.2, "in"), (12.95, 13.6, "in"), (13.1, 18.95, "in"), (8.15, 18.9, "in"),
  (5.0, -0.6, "strip"), (10.35, 1.6, "strip"), (0.4, 9.3, "strip"), (13.85, 11.8, "strip"), (12.2, 4.72, "strip"),
  (0.6, 23.7, "wing-w"), (3.7, 19.9, "wing-w"), (13.7, 23.7, "wing-e"), (9.5, 19.9, "wing-e"),
)
#let n-out(k) = outlets.filter(o => o.at(2) == k).len()
#let in-area = area(attic) - barea(sky-hole) - barea(tower-out)
#let drain = (
  ([the service roof inside the attic (over the first floor, the double-height living and the loggia)], in-area, n-out("in")),
  ([the 1.0 m strip behind the cornice (a box gutter all round the north block)], strip-area, n-out("strip")),
  ([the free room's roof (south wing, west)], barea(wing-w), n-out("wing-w")),
  ([the gym's roof (south wing, east)], barea(wing-e), n-out("wing-e")),
)
#let roof-area = drain.map(d => d.at(1)).sum()
#let per-outlet = roof-area / outlets.len()
#let v11-per-outlet = (13.311 * 24.0 - 3.15 * 6.5 - 29.34) / 11
#let free-roof = in-area - equip.map(e => barea(e.at(1))).sum() - barea(kerb) - barea(rl-kerb) - walk-len * 0.9
// terminals on the roof (proposed): the two stacks' vents and the three bath extracts, each ≥ 3.05 m from the malqaf head (group 4, M-03 check 6: "not placed yet")
#let terminals = (
  ("stack vent 1 (the chase x 10.3–10.7 · y 3.8–4.2), offset in the strip", (10.3, 0.6)),
  ("stack vent 2 (the west baths)", (0.45, 8.6)),
  ("extract: bath 3 + the family WC", (9.45, 0.6)),
  ("extract: bedroom 1's bath", (13.85, 4.9)),
  ("extract: the suite bath", (0.45, 10.0)),
)
#let term-rule = 3.05
#let term-d = terminals.map(t => (t.at(0), t.at(1), box-dist(tower-out, t.at(1))))
#let ac-head = box-dist(tower-out, (z-ac.at(0), z-ac.at(1)))
// R-11: the roof light's clear distances (its kerb's outside) to everything else on the roof
#let rl-clear = (
  hatch: box-gap(rl-kerb, kerb), head: box-gap(rl-kerb, tower-out),
  zones: calc.min(..equip.map(e => box-gap(rl-kerb, e.at(1)))),
  walk: calc.min(..walk.map(P => range(P.len() - 1).map(i => box-gap(rl-kerb, (calc.min(P.at(i).at(0), P.at(i + 1).at(0)), calc.min(P.at(i).at(1), P.at(i + 1).at(1)), calc.max(P.at(i).at(0), P.at(i + 1).at(0)), calc.max(P.at(i).at(1), P.at(i + 1).at(1)))))).flatten()) - 0.45,
  term: calc.min(..terminals.map(t => box-dist(rl-kerb, t.at(1)))),
  outlet: calc.min(..outlets.map(o => box-dist(rl-kerb, (o.at(0), o.at(1))))),
  wall: calc.min(rl-kerb.at(0) - rl-room.at(0), rl-room.at(2) - rl-kerb.at(2), rl-kerb.at(1) - rl-room.at(1), rl-room.at(3) - rl-kerb.at(3)),
)

// ---------- Sight lines (V11's method): an object `s` behind the facade face, top at `z`, seen from an eye at distance D in front of the facade ----------
#let ang(D, s, z) = deg((z - eye) / (D + s))
#let hidden(D, s-obj, z-obj, s-scr, z-scr) = ang(D, s-obj, z-obj) <= ang(D, s-scr, z-scr) + 1e-9
#let D-north = 5.09
#let D-north-min = 3.29
#let D-lane = 1.5
#let attic-peek = attic-top - (eye + (coping-top - eye) * (D-north + setback) / D-north)
#let head-s-north = tower-out.at(1) + 1.125
#let head-s-east = 14.425 - tower-out.at(2)
#let head-line-n = eye + (coping-top - eye) * (D-north + head-s-north) / D-north
#let head-line-e = eye + (coping-top - eye) * (D-lane + head-s-east) / D-lane
#let observers = ((D-north, [north boundary (the same point as V11's 6.09 m: the north wall is 1.0 m nearer since N-1)]), (10.0, [north street, 10 m from the facade]), (25.0, [north street, 25 m (the far side)]))
#let lift-avail = roof - roof-slab - ff
// the courtyard's sky: the attic walls against the hole's own edges, from the far points of the courtyard floor (angles above the horizon)
#let court-view = (
  ([attic south wall (y 19.25) from the floor's north edge (y 5.2)], deg(roof / (13.0 - 5.2)), deg(attic-top / (y-step - 5.2))),
  ([attic north wall (y −0.125) from the floor's south edge (y 12.9)], deg(roof / (12.9 - 7.9)), deg(attic-top / (12.9 + 0.125))),
  ([attic east wall (x 13.425) from the floor's west edge (x 4.35)], deg(roof / (8.45 - 4.35)), deg(attic-top / (13.425 - 4.35))),
  ([attic west wall (x 0.875) from the floor's east edge (x 8.85)], deg(roof / (8.85 - 4.75)), deg(attic-top / (8.85 - 0.875))),
)

// ---------- F-01 · V11's checks (studies/roof.typ's list: the 14 of the register and the 5 added in V10.0), each on the idea's roof ----------
#let walk-pts = walk.join()
#let holes = (sky-hole, s-court)
#let checks = (
  ("1", [the attic is hidden by the cornice from the north boundary], [its coping #calc.round(-attic-peek * 1000) mm below the sight line at D = #r2(D-north) m (V11: 162 mm at 6.09 m); at the tightest point (#r2(D-north-min) m, group 1) more], hidden(D-north, setback, attic-top, 0, coping-top) and hidden(D-north-min, setback, attic-top, 0, coping-top)),
  ("2", [the attic #r2(attic-vis) m above the finish hides 1.2 m condensers on 0.10 pads from every distance], [top #lv(cond-top) ≤ coping #lv(attic-top): the same roofline], cond-top <= attic-top + 1e-9),
  ("3", [the condensers are hidden from the lane boundary], [the AC zone is #r1(14.425 - z-ac.at(2)) m behind the east face, the attic #r2(setback) m: hidden (D ≈ #r1(D-lane) m: the east wall is 0.99 m nearer the lane than V11's; to verify with the survey)], hidden(D-lane, 14.425 - z-ac.at(2), cond-top, setback, attic-top)),
  ("4", [the tank (1.0 m) is hidden from every distance], [top #lv(tank-top); the water heater and the cooler likewise if ≤ #r2(equip-max) m high on a 0.10 pad (a condition for the supplier)], tank-top <= attic-top + 1e-9),
  ("5", [the roofline step attic → south parapet is ≈ 0.70 m], [#r2(step) m at y #r2(y-step): the same], calc.abs(step - 0.7) < 0.05 + 1e-9),
  ("6", [the ladder's stile tops stay below the attic coping], [the hatch's safety post #lv(lad.post-top) (1.10 above the finish) and the open lid (#lv(roof-fin + kerb-h + 0.9)) < #lv(attic-top): hidden], lad.post-top <= 8.40 + 1e-9 and lad.post-top < attic-top and roof-fin + kerb-h + 0.9 < attic-top),
  ("7", [the ladder: toe clearance ≥ 0.18 behind the rungs, rungs 0.40 clear, pitch 0.25–0.30, the top rung at the roof finish, the lowest ≤ 0.40 above the floor (EN ISO 14122-4, as V11)], [toe #r2(lad.rung-y - lad.wall-face) · rungs #r2(lad.stiles.at(1) - lad.stiles.at(0) - 0.10) clear · pitch #r2(lad.pitch) · #lad.n rungs · lowest #r2(lad-rungs.last() - lad.foot) above the hall floor · climb #r2(lad-climb) m (V11: 3.70)], lad.rung-y - lad.wall-face >= 0.18 - 1e-9 and lad.stiles.at(1) - lad.stiles.at(0) - 0.10 >= 0.40 - 1e-9 and lad.pitch >= 0.25 and lad.pitch <= 0.30 and calc.abs(lad.rung-top - roof-fin) < 1e-9 and lad-rungs.last() - lad.foot <= 0.40 + 1e-9),
  ("8", [V11: the recess is in an added pilaster, the structural wall is not cut · here: the hatch cuts no beam], [the kerb x #r2(kerb.at(0))–#r2(kerb.at(2)) · y #r2(kerb.at(1))–#r2(kerb.at(3)) lies in the hall's roof bay (solid 0.20, 1.5 m span) between R10 (x 2.75) and the wall x 4.25, south of the wall y 2.3; R3 (x 4.25, from y 3.0) is not touched; trimmers round the opening: the engineer], kerb.at(0) >= hall.x0 + 0.125 - 1e-9 and kerb.at(2) <= hall.x1 - 0.125 + 1e-9 and kerb.at(1) >= hall.y0 - 1e-9),
  ("9", [V11: the recess, the panel and the gate stay clear of the court's movement strip · here: clear of the hall's passage], [a person on the ladder needs y ≤ #r2(lad.rung-y + lad.front) (0.76 in front of the rungs): north of the stair's arrival opening (y #r2(hall.arr)–4.60); #r2(calc.min(lad-cx - hall.x0 - 0.10, hall.x1 - 0.10 - lad-cx)) m each side of the ladder's axis (≥ 0.38)], lad.rung-y + lad.front <= hall.arr + 1e-9 and calc.min(lad-cx - hall.x0 - 0.10, hall.x1 - 0.10 - lad-cx) >= lad.side - 1e-9),
  ("10", [V11: the gym roof zone is closed by guards, the rail and the attic wall · here: the service zone is closed], [the service zone IS the attic's inside: every edge is the attic wall (#r2(attic-vis) ≥ 1.10); the courtyard's hole is ringed by a 1.10 guard on all four sides; five locked gates to the no-go strips], attic-vis >= rail-h - 1e-9 and box-in(sky-hole, attic)),
  ("11", [V11: the office roof zone is closed · here: the south wing's two roofs carry nothing], [no equipment and no walkway south of y #r2(y-step): the free room's and the gym's roofs are NO-GO roofs behind the locked gates G1 / G2 (parapet 0.70; outlets reached on a harness): V11's set-back guardrail is not needed], equip.all(e => e.at(1).at(3) <= y-step) and walk-pts.all(p => p.at(1) <= y-step)),
  ("12", [V11: the ladder's landing pad lies inside the guarded zone · here: the hatch], [the hatch opens inside the attic, #r2(hatch-edge.north) m from the north face and #r2(hatch-edge.west) m from the west face (≥ #r2(edge-rule): no guard asked at the hatch by the 10 ft rule, IMC 304.11 (b); the attic is one anyway)], box-in(kerb, attic) and hatch-edge.north >= edge-rule and hatch-edge.west >= edge-rule),
  ("13", [the attic wall (#r2(attic-vis) m above the finish) is itself a guard ≥ 1.10 m], [the same wall], attic-vis >= rail-h - 1e-9),
  ("14", [every piece of equipment is inside a protected zone], [the AC units, the tank, the water heater and the cooler inside the attic, off the hole and off each other], equip.all(e => box-in(e.at(1), attic) and holes.all(h => boxes-apart(e.at(1), h)) and boxes-apart(e.at(1), tower-out))),
  ("15", [the malqaf head stands inside the attic, on the shaft's lines, clear of the courtyard sky hole], [on the shaft x #r2(shaft.at(0))–#r2(shaft.at(2)) and 1.2 m of roof south of it; #r2(tower-out.at(0) - sky-hole.at(2)) m east of the hole; its north wall #r2(tower-out.at(1) - (4.3 + in-off + 0.1)) m behind the attic's stepped wall (one wall there: detail)], box-in(tower, attic) and tower.at(0) >= sky-hole.at(2) and calc.abs(tower.at(0) - shaft.at(0)) < 1e-9 and calc.abs(tower.at(2) - shaft.at(2)) < 1e-9),
  ("16", [every walkway lies inside the protected zone (none in the no-go strips)], [#r1(walk-len) m of 0.9 m walkway from the hatch to the tank, the heater, the head's west face, the cooler and the AC zone; none crosses a hole or a zone], walk-pts.all(p => inside(p, attic) and holes.all(h => not in-box(p, h)) and not in-box(p, tower-out))),
  ("17", [the lift's typical 3.4 m headroom fits under the roof slab], [#r2(lift-avail) m: the same levels], lift-avail >= 3.4 - 1e-9),
  ("18", [the attic is below the courtyard hole's own edges from every point of the courtyard floor], [the four attic walls at #court-view.map(c => r1(c.at(2)) + "°").join(" · ") against the hole's edges at #court-view.map(c => r1(c.at(1)) + "°").join(" · ")], court-view.all(c => c.at(2) < c.at(1))),
  ("19", [V11: the PV zones stay outside the clerestory windows' south sector], [NOT APPLICABLE: the owner's list has no PV (services only) and the idea has no clerestory; #r1(free-roof) m² of the service roof stay free if PV is wanted later (V11 reserved 30 m²)], none),
)
#let n-pass = checks.filter(c => c.at(3) == true).len()
#let n-fail = checks.filter(c => c.at(3) == false).len()
#let n-na = checks.filter(c => c.at(3) == none).len()
// the idea's own checks (not in V11's list)
#let own = (
  ("a", [every vent and extract terminal ≥ #r2(term-rule) m from the malqaf head (an air intake: IMC 401.4 / IPC 903.5 (b), SBC 501 / 701 to verify)], [#term-d.map(t => r1(t.at(2)) + " m").join(" · ")], term-d.all(t => t.at(2) >= term-rule)),
  ("b", [the condensers away from the head and below its openings (V11: 3.7 m, 2.6 m below)], [#r1(ac-head) m, #r1(slot.sill - cond-top) m below the slots' sill; leeward (east) of the head in the west wind], ac-head >= 3.7 and slot.sill - cond-top >= 2.6 - 1e-9),
  ("c", [every outlet on the roof (none in a hole or under equipment); each closed roof area has ≥ 2 outlets], [#outlets.len() outlets: #drain.map(d => str(d.at(2))).join(" + "); one per #r1(per-outlet) m² (V11: 11 outlets, one per #r1(v11-per-outlet) m²)], outlets.all(o => holes.all(h => not in-box((o.at(0), o.at(1)), h)) and equip.all(e => not in-box((o.at(0), o.at(1)), e.at(1)))) and drain.all(d => d.at(2) >= 2)),
  ("d", [the hatch's clear opening], [#r2(hatch.at(2) - hatch.at(0)) × #r2(hatch.at(3) - hatch.at(1)) m clear (≥ 0.61 the least side of a roof hatch, IBC 1011.12.2 (b); that clause's 1.5 m² is for a hatch that replaces a required stair to the roof: not this house; SBC 201 to verify)], calc.min(hatch.at(2) - hatch.at(0), hatch.at(3) - hatch.at(1)) >= 0.61),
  ("e", [the cooler and the head's hatch reached by a walkway; 0.6 m service space round each unit], [the cooler's pad #r2(cooler.at(2) - cooler.at(0)) × #r2(cooler.at(3) - cooler.at(1)) at the head's east face; the walkway ends at it and at the head's west face], walk.at(3).last().at(1) <= cooler.at(3) + 1e-9 and walk.at(1).last().at(0) <= tower-out.at(0)),
  ("f", [R-11 (owner): the kids' room's openable roof light stands inside the attic, over its room, clear of the ladder hatch, the malqaf head, the service zones and the walkways (≥ 0.6 m), ≥ #r2(term-rule) m from every vent and extract terminal (an openable light is an opening into a room: IPC 903.5 (b), SBC 701 to verify), on a kerb ≥ 0.15 above the finish, its open leaf below the attic's coping], [glass #r2(rl.at(2) - rl.at(0)) × #r2(rl.at(3) - rl.at(1)) m on a #r2(roof-light.kerb-h) kerb (#lv(rl-top)); #r2(rl-clear.hatch) m from the hatch's kerb, #r2(rl-clear.head) m from the head, #r1(rl-clear.zones) m from the nearest zone, #r2(rl-clear.walk) m from the walkway's edge, #r1(rl-clear.term) m from the nearest terminal, #r2(rl-clear.outlet) m from the nearest outlet, #r2(rl-clear.wall) m inside its room's walls; open leaf ≈ #lv(rl-open-top) < #lv(attic-top)], box-in(rl-kerb, attic) and rl-clear.wall >= 0.5 and calc.min(rl-clear.hatch, rl-clear.head, rl-clear.zones, rl-clear.walk) >= 0.6 and rl-clear.term >= term-rule and rl-clear.outlet >= 0.3 and roof-light.kerb-h >= 0.15 and rl-open-top < attic-top),
)
#let all-ok = n-fail == 0 and own.all(c => c.at(3))

// ---------- the windows (the idea's schedule) and the three outside doors (typed from studies/g3_escape.typ) ----------
#let W = csv("../data/windows_idea.csv", row-type: dictionary).map(r => (id: r.id, fl: r.floor, room: r.room, faces: r.faces, a: (float(r.x0), float(r.y0)), b: (float(r.x1), float(r.y1)), sill: float(r.sill), head: float(r.head), type: r.type))
#let on-x(w, x) = calc.abs(w.a.at(0) - x) < 1e-6 and calc.abs(w.b.at(0) - x) < 1e-6
#let on-y(w, y) = calc.abs(w.a.at(1) - y) < 1e-6 and calc.abs(w.b.at(1) - y) < 1e-6
#let zb(w) = if w.fl == "FF" { ff } else { 0 }
#let doors-out = (
  (name: [family entry · glazed leaf (R-14)], a: (3.0, -1.0), b: (4.0, -1.0), h: 2.4),
  (name: [guest entrance], a: (0, 21.5), b: (0, 22.9), h: 2.4),
  (name: [service door], a: (10.95, 4.3), b: (11.95, 4.3), h: 2.1),
)
#let court-blank = W.filter(w => on-x(w, 4.75) and w.a.at(1) < 13.0).len() == 0
#let upper-glass = W.filter(w => w.fl == "FF" and on-y(w, 13.0)).len() == 0

// ====================================================================================== DRAWINGS
#let plan(length: 0.62cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let q(p) = (p.at(0), -p.at(1))
  let T(p, body, size: 4.4pt, fill: ink, anchor: "center", angle: 0deg) = content(q(p), anchor: anchor, angle: angle, text(size, fill: fill, body))
  let poly(P, fill: none, stroke: none) = line(..P.map(q), close: true, fill: fill, stroke: stroke)
  let R(b, fill: none, stroke: none) = rect(q((b.at(0), b.at(1))), q((b.at(2), b.at(3))), fill: fill, stroke: stroke)
  let faces = ((-0.125, -1.125), (10.9, -1.125), (10.9, 4.175), (14.425, 4.175), (14.425, 24.375), (-0.125, 24.375))
  // the cornice's outer edge (0.30 beyond the faces) with its drip, the roof, the wing roofs
  poly(((-0.425, -1.425), (11.2, -1.425), (11.2, 3.875), (14.725, 3.875), (14.725, 24.675), (-0.425, 24.675)), stroke: (paint: honey.darken(20%), thickness: 0.5pt, dash: "dashed"))
  poly(faces, fill: rgb("#ece8dd"), stroke: 1.1pt + ink)
  R(wing-w, fill: rgb("#e2ddd0")); R(wing-e, fill: rgb("#e2ddd0"))
  // the holes
  R(sky-hole, fill: rgb("#dbe9f4"), stroke: 0.6pt + sky); T((6.6, 10.3), [COURTYARD SKY\ #r2(sky-hole.at(2) - sky-hole.at(0)) × #r2(sky-hole.at(3) - sky-hole.at(1)) (axes)\ kerb + guard 1.10\ coping with drips], fill: sky)
  R(s-court, fill: rgb("#dbe9f4"), stroke: 0.6pt + sky); T((6.6, 21.6), [SOUTH COURT · R-11: #r2(s-court.at(2) - s-court.at(0)) × #r2(s-court.at(3) - s-court.at(1)) (axes)\ open: the first-floor\ terrace over the\ men's majlis #lv(ff)\ 2 floor drains\ + overflow], fill: sky)
  line(q((s-court.at(0), 24.25)), q((s-court.at(2), 24.25)), stroke: 1.6pt + ink); T((6.6, 24.75), [frame beam R8 over the court], size: 3.4pt)
  // the roof over the double-height living and the loggia (one flat slab 0.22)
  R(void-roof, stroke: (paint: ink, thickness: 0.4pt, dash: "dotted")); T((6.6, 14.2), [roof over the\ double-height living\ (flat slab 0.22)], size: 3.6pt, fill: gray)
  R(loggia-roof, stroke: (paint: ink, thickness: 0.4pt, dash: "dotted")); T((6.6, 17.6), [roof over the loggia], size: 3.6pt, fill: gray)
  // the attic (set back 1.0 m) and the no-go strip
  poly(attic, stroke: 2pt + ink)
  T((5.2, -0.62), [1.0 m STRIP behind the cornice: a box gutter, NO-GO (harness)], size: 3.4pt, fill: red)
  T((0.38, 15.0), [strip · no-go], size: 3.4pt, fill: red, angle: 90deg); T((13.9, 15.0), [strip · no-go], size: 3.4pt, fill: red, angle: 90deg)
  T((2.4, 21.9), [FREE ROOM'S ROOF\ NO-GO roof\ parapet #r2(parapet-vis) (#lv(south-top))\ nothing on it], size: 3.6pt, fill: red)
  T((11.4, 21.9), [GYM'S ROOF\ NO-GO roof\ parapet #r2(parapet-vis) (#lv(south-top))\ nothing on it], size: 3.6pt, fill: red)
  T((7.4, 19.0), [attic screen #lv(attic-top) (#r2(attic-vis) above the finish) = the guard], size: 3.4pt)
  // the guard round the courtyard's hole
  R((sky-hole.at(0) - 0.12, sky-hole.at(1) - 0.12, sky-hole.at(2) + 0.12, sky-hole.at(3) + 0.12), stroke: (paint: steel, thickness: 1pt, dash: "dashed"))
  // R-10: the four pilasters' tops in the courtyard hole (F-W1 / F-E1 / F-W2 / F-E2: 0.195 proud of the wall faces, up to the kerb's coping)
  for c in fins.filter(c => c.y <= 13.0) { R(c.ff-box, fill: amber, stroke: 0.3pt + ink) }; T((6.6, 12.55), [■ R-10: pilasters to #lv(fin.top) · #r2(fin-clear) between them], size: 2.8pt, fill: amber)
  // walkways
  for P in walk { line(..P.map(q), stroke: (paint: rgb("#b9b39f"), thickness: 0.9 * length * 0.55, cap: "butt")) }
  for P in walk { line(..P.map(q), stroke: (paint: white, thickness: 0.4pt, dash: "dashed")) }
  // equipment zones
  R(z-ac, fill: rgb("#f4d7cf"), stroke: 0.6pt + red); T(((z-ac.at(0) + z-ac.at(2)) / 2, (z-ac.at(1) + z-ac.at(3)) / 2), [Z2 · AC units\ #r1(barea(z-ac)) m²\ ≤ 1.2 m high\ over the family living], size: 3.6pt, fill: red)
  R(z-tank, fill: rgb("#d6e6f2"), stroke: 0.6pt + sky); T((1.8, 7.8), [Z3 · tank\ #r1(barea(z-tank)) m²], size: 3.6pt, fill: sky)
  R(z-heater, fill: rgb("#f6e3c0"), stroke: 0.6pt + amber); T((1.8, 10.25), [Z4 · water\ heater], size: 3.4pt, fill: amber)
  // the malqaf head and the cooler
  R(tower-out, fill: rgb("#efe3c8"), stroke: 1pt + ink); R(shaft, stroke: (paint: ink, thickness: 0.4pt, dash: "dotted"))
  T((9.65, 6.9), [Z5\ MALQAF\ HEAD\ #lv(tower-top)], size: 3.6pt)
  R(cooler, fill: rgb("#cfe7dc"), stroke: 0.6pt + accent); T((11.45, 6.35), [the cooler\ (water · drain · power)], size: 3.2pt, fill: accent, anchor: "west")
  line(q((tower-out.at(0), 6.9)), q((tower-out.at(0), 7.5)), stroke: 1.6pt + amber); T((8.7, 6.35), [head's\ hatch], size: 3pt, fill: amber, anchor: "east")
  // the roof hatch and the ladder
  R(kerb, fill: white, stroke: 0.9pt + red); R(hatch, stroke: 0.4pt + red); line(q((hatch.at(0), hatch.at(1))), q((hatch.at(2), hatch.at(3))), stroke: 0.4pt + red); line(q((hatch.at(0), hatch.at(3))), q((hatch.at(2), hatch.at(1))), stroke: 0.4pt + red)
  T((4.2, 2.2), [Z1 · ROOF HATCH #r2(hatch.at(2) - hatch.at(0)) × #r2(hatch.at(3) - hatch.at(1)) · the steel ladder below, in the hall's north end], size: 3.6pt, fill: red, anchor: "west")
  // R-11 (owner): the kids' room's openable roof light (Z8): the room below dotted, the kerb, the glass
  R(rl-room, stroke: (paint: sky, thickness: 0.35pt, dash: "dotted")); T((6.0, 6.25), [the kids' room below], size: 2.8pt, fill: sky)
  R(rl-kerb, fill: white, stroke: 0.9pt + sky); R(rl, fill: glass, stroke: 0.4pt + steel); line(q((rl.at(0), rl.at(1))), q((rl.at(2), rl.at(3))), stroke: 0.3pt + steel)
  T((6.0, 3.4), [Z8 · ROOF LIGHT #r2(rl.at(2) - rl.at(0)) × #r2(rl.at(3) - rl.at(1)) · openable · kerb #r2(roof-light.kerb-h)], size: 3.2pt, fill: sky)
  // gates, outlets, terminals
  for (g, l) in gates { circle(q(g), radius: 0.16, fill: amber, stroke: none) }
  for o in outlets { circle(q((o.at(0), o.at(1))), radius: 0.13, fill: white, stroke: 0.6pt + sky); line(q((o.at(0) - 0.13, o.at(1))), q((o.at(0) + 0.13, o.at(1))), stroke: 0.3pt + sky) }
  for t in terminals { let p = t.at(1); line(q((p.at(0) - 0.12, p.at(1) - 0.12)), q((p.at(0) + 0.12, p.at(1) + 0.12)), stroke: 0.7pt + red); line(q((p.at(0) - 0.12, p.at(1) + 0.12)), q((p.at(0) + 0.12, p.at(1) - 0.12)), stroke: 0.7pt + red) }
  // falls
  let arrow(a, b) = line(q(a), q(b), stroke: 0.4pt + sky, mark: (end: "stealth", fill: sky, scale: 0.35))
  for (a, b) in (((2.6, 3.2), (1.5, 4.4)), ((2.6, 13.6), (1.5, 12.5)), ((2.6, 16.8), (1.5, 18.0)), ((5.5, 2.0), (6.4, 0.7)), ((6.95, 4.2), (7.25, 5.55)), ((11.6, 9.6), (12.7, 8.5)), ((11.6, 12.3), (12.7, 13.4)), ((6.0, 15.6), (7.9, 18.6)), ((2.0, 20.4), (0.8, 23.4)), ((12.0, 20.4), (13.5, 23.4)), ((4.4, 9.0), (1.6, 11.9)), ((9.1, 10.5), (12.6, 13.2))) { arrow(a, b) }
  T((3.2, 12.9), [falls 1.5 %\ away from the hole], size: 3.2pt, fill: sky)
  // the stepped corner, the projection's edges
  T((12.6, 3.75), [the step (x 10.775 · y 4.3)], size: 3.4pt, fill: gray)
  line(q((4.75, 7.9)), q((4.75, y-step)), stroke: (paint: amber, thickness: 0.6pt, dash: "dash-dotted")); line(q((8.45, 7.9)), q((8.45, y-step)), stroke: (paint: amber, thickness: 0.6pt, dash: "dash-dotted")); line(q((4.25, y-step)), q((4.25, 24.25)), stroke: (paint: amber, thickness: 0.6pt, dash: "dash-dotted")); line(q((8.95, y-step)), q((8.95, 24.25)), stroke: (paint: amber, thickness: 0.6pt, dash: "dash-dotted")); T((4.05, 22.9), [R-11: R15 · x 4.25], size: 3pt, fill: amber, angle: 90deg); T((9.15, 22.9), [R-11: R16 · x 8.95], size: 3pt, fill: amber, angle: 90deg)
  T((4.62, 15.0), [roof edge on the projection line x 4.75 (R13)], size: 3pt, fill: amber, angle: 90deg); T((8.58, 15.6), [x 8.45 (R14)], size: 3pt, fill: amber, angle: 90deg)
  for (z, l) in (((-0.6, -1.7), [N]),) { T(z, l, size: 6pt, fill: accent) }
  line(q((-1.0, -1.2)), q((-1.0, -2.0)), stroke: 0.8pt + accent, mark: (end: "stealth", fill: accent, scale: 0.5))
  T((7.0, 25.5), [ROOF PLAN · the idea · roof slab #lv(roof), finish #lv(roof-fin) · ○ outlet · × vent / extract terminal · ● gate · dashed honey line: the cornice's drip edge · 1 m = #r2(length / 1cm) cm], size: 4.2pt, fill: accent)
})

// the ladder and the hatch: a section looking west (y → right), FF floor to the roof
#let ladder-detail(length: 1.05cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let T(p, body, size: 4.2pt, fill: ink, anchor: "center") = content(p, anchor: anchor, text(size, fill: fill, body))
  let y0 = 1.7; let y1 = 5.0
  rect((y0, ff - 0.2), (y1, ff), fill: luma(170), stroke: none); T((4.2, ff - 0.38), [first floor #lv(ff)], size: 3.8pt, anchor: "west")
  rect((hall.y0 - 0.1, ff), (hall.y0 + 0.1, roof - roof-slab), fill: ink, stroke: none); T((hall.y0 - 0.2, 5.2), [bedroom 3's\ wall y 2.30], size: 3.4pt, anchor: "east")
  // the roof slab with the opening, the kerb, the finish
  rect((y0, roof - roof-slab), (hatch.at(1), roof), fill: luma(120), stroke: none); rect((hatch.at(3), roof - roof-slab), (y1, roof), fill: luma(120), stroke: none)
  rect((y0, roof), (kerb.at(1), roof-fin), fill: rgb("#d9cfb6"), stroke: none); rect((kerb.at(3), roof), (y1, roof-fin), fill: rgb("#d9cfb6"), stroke: none)
  rect((kerb.at(1), roof), (hatch.at(1), roof-fin + kerb-h), fill: red, stroke: none); rect((hatch.at(3), roof), (kerb.at(3), roof-fin + kerb-h), fill: red, stroke: none)
  line((kerb.at(1), roof-fin + kerb-h), (kerb.at(1), roof-fin + kerb-h + 0.9), stroke: 1.6pt + red); T((kerb.at(1) - 0.1, roof-fin + 0.75), [lid open\ #lv(roof-fin + kerb-h + 0.9)], size: 3.4pt, fill: red, anchor: "east")
  T((4.05, roof-fin + 0.12), [roof finish #lv(roof-fin) · kerb #r2(kerb-h) above it (#lv(roof-fin + kerb-h))], size: 3.6pt, anchor: "west")
  // the ladder
  line((lad.rung-y, ff), (lad.rung-y, lad.post-top), stroke: 1.2pt + steel)
  for z in lad-rungs { circle((lad.rung-y, z), radius: 0.035, fill: steel, stroke: none) }
  line((lad.rung-y, roof-fin), (lad.rung-y, lad.post-top), stroke: (paint: amber, thickness: 1.6pt)); T((lad.rung-y + 0.12, lad.post-top + 0.15), [safety post #lv(lad.post-top)\ (1.10 above the finish)], size: 3.4pt, fill: amber, anchor: "west")
  T((lad.rung-y + lad.front + 0.1, 6.2), [#lad.n rungs · pitch #r2(lad.pitch)\ toe #r2(lad.rung-y - lad.wall-face) · 0.40 clear\ climb #r2(lad-climb) m], size: 3.6pt, anchor: "west")
  // the climbing space and the locked panel
  rect((lad.rung-y, ff), (lad.rung-y + lad.front, roof - roof-slab), fill: accent.transparentize(88%), stroke: (paint: accent, thickness: 0.4pt, dash: "dotted")); T((lad.rung-y + lad.front / 2, 4.3), [climbing\ space 0.76], size: 3.4pt, fill: accent)
  line((hall.arr, ff), (hall.arr, ff + 2.2), stroke: (paint: timber, thickness: 1.2pt, dash: "dashed")); T((hall.arr + 0.1, ff + 1.1), [a locked panel on the line of the\ stair's arrival opening (y #r2(hall.arr)–4.60):\ the ladder is not seen from the hall], size: 3.4pt, fill: timber, anchor: "west")
  // attic line for reference
  line((y0, attic-top), (y1, attic-top), stroke: (paint: gray, thickness: 0.4pt, dash: "dashed")); T((y1, attic-top + 0.12), [attic coping #lv(attic-top)], size: 3.4pt, fill: gray, anchor: "east")
  T(((y0 + y1) / 2, ff - 0.75), [THE LADDER AND THE HATCH · section looking west at x #r2(lad-cx) · N ← → S], size: 4pt, fill: accent)
})

// one outside window or door in an elevation: black steel, divided lights
#let opening(u0, u1, z0, z1, paint: glass) = {
  import cetz.draw: *
  let a = calc.min(u0, u1); let b = calc.max(u0, u1)
  rect((a, z0), (b, z1), fill: paint, stroke: 0.5pt + steel)
  let n = calc.max(1, int(calc.round((b - a) / 0.6)))
  for k in range(1, n) { line((a + (b - a) * k / n, z0), (a + (b - a) * k / n, z1), stroke: 0.25pt + steel) }
  if z1 - z0 > 1.25 { line((a, z0 + (z1 - z0) * 0.62), (b, z0 + (z1 - z0) * 0.62), stroke: 0.25pt + steel) }
}
// R-11 (owner): the kids' room's roof light: a section looking north (x → right), the ceiling to above the kerb
#let rooflight-detail(length: 1.6cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let T(p, body, size: 3.6pt, fill: ink, anchor: "center") = content(p, anchor: anchor, text(size, fill: fill, body))
  let x0 = rl-room.at(0); let x1 = rl-room.at(2); let s0 = roof - roof-slab
  for x in (x0, x1) { rect((x - 0.1, s0 - 0.45), (x + 0.1, s0), fill: ink, stroke: none) }
  rect((x0 - 0.1, s0), (rl.at(0), roof), fill: luma(120), stroke: none); rect((rl.at(2), s0), (x1 + 0.1, roof), fill: luma(120), stroke: none)
  rect((x0 - 0.1, roof), (rl-kerb.at(0), roof-fin), fill: rgb("#d9cfb6"), stroke: none); rect((rl-kerb.at(2), roof), (x1 + 0.1, roof-fin), fill: rgb("#d9cfb6"), stroke: none)
  rect((rl-kerb.at(0), roof), (rl.at(0), rl-top), fill: luma(120), stroke: none); rect((rl.at(2), roof), (rl-kerb.at(2), rl-top), fill: luma(120), stroke: none)
  // the flashing up the kerb (membrane + metal cap under the frame's skirt)
  line((rl-kerb.at(0) - 0.3, roof-fin + 0.015), (rl-kerb.at(0) - 0.015, roof-fin + 0.015), (rl-kerb.at(0) - 0.015, rl-top + 0.015), (rl.at(0), rl-top + 0.015), stroke: 0.9pt + amber)
  line((rl-kerb.at(2) + 0.3, roof-fin + 0.015), (rl-kerb.at(2) + 0.015, roof-fin + 0.015), (rl-kerb.at(2) + 0.015, rl-top + 0.015), (rl.at(2), rl-top + 0.015), stroke: 0.9pt + amber)
  // the leaf closed, and open (top-hung on the west side)
  rect((rl-kerb.at(0) - 0.03, rl-top + 0.03), (rl-kerb.at(2) + 0.03, rl-top + 0.09), fill: glass, stroke: 0.5pt + steel)
  line((rl-kerb.at(0), rl-top + 0.09), (rl-kerb.at(0) + (rl-kerb.at(2) - rl-kerb.at(0)) * calc.cos(17deg), rl-open-top + 0.03), stroke: (paint: steel, thickness: 0.7pt, dash: "dashed"))
  // the insect screen and the shade
  line((rl.at(0), rl-top - 0.04), (rl.at(2), rl-top - 0.04), stroke: (paint: accent, thickness: 0.6pt, dash: "densely-dotted"))
  line((rl.at(0), s0 - 0.03), (rl.at(2), s0 - 0.03), stroke: (paint: timber, thickness: 0.8pt, dash: "dashed"))
  T((rl-kerb.at(2) + 0.1, rl-top + 0.3), [open (top-hung, motorised,\ rain sensor) ≈ #lv(rl-open-top)], size: 3pt, fill: steel, anchor: "west")
  T((rl-kerb.at(2) + 0.36, roof-fin + 0.13), [flashing up the #r2(roof-light.kerb-h) kerb (#lv(rl-top))], size: 3pt, fill: amber, anchor: "west")
  T((rl-kerb.at(0) - 0.36, roof-fin + 0.13), [roof finish #lv(roof-fin)], size: 3pt, anchor: "east")
  T(((rl.at(0) + rl.at(2)) / 2, rl-top - 0.16), [insect screen], size: 3pt, fill: accent)
  T(((rl.at(0) + rl.at(2)) / 2, s0 - 0.17), [shade (blind) at the ceiling · #r2(rl.at(2) - rl.at(0)) clear], size: 3pt, fill: timber)
  T((x0 + 0.05, s0 - 0.3), [wall\ x 4.25], size: 2.8pt, anchor: "west"); T((x1 - 0.05, s0 - 0.3), [wall\ x 7.75], size: 2.8pt, anchor: "east")
  T(((x0 + x1) / 2, s0 - 0.62), [R-11 · THE KIDS' ROOM'S ROOF LIGHT · section looking north · solar-control double glazing, the inner pane laminated · 1 m = #r2(length / 1cm) cm], size: 3.2pt, fill: accent)
})
#let head-elev(u0, u1, n) = {
  import cetz.draw: *
  let a = calc.min(u0, u1); let b = calc.max(u0, u1)
  rect((a, attic-top), (b, 10.6), fill: rgb("#efe3c8"), stroke: 0.5pt + ink); rect((a - 0.06, 10.6), (b + 0.06, 10.75), fill: honey, stroke: 0.4pt + ink); rect((a, 10.75), (b, 12.9), fill: rgb("#efe3c8"), stroke: 0.5pt + ink)
  for k in range(n) { let cx = a + (b - a) * (k + 0.5) / n; rect((cx - 0.1, slot.sill), (cx + 0.1, 12.5), fill: steel, stroke: none); circle((cx, 12.5), radius: 0.1, fill: steel, stroke: none) }
  rect((a - 0.1, 12.9), (b + 0.1, tower-top), fill: honey, stroke: 0.4pt + ink)
}
// the four elevations (true views): N looks south (E ← → W), S looks north (W ← → E), E looks west (S ← → N), W looks east (N ← → S)
#let elev(side, length: 0.42cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let T(p, t, size: 3.6pt, fill: ink, anchor: "center", angle: 0deg) = content(p, anchor: anchor, angle: angle, text(size, fill: fill, t))
  let ns = side in ("N", "S")
  let U(p) = if side == "N" { 14.3 - p.at(0) } else if side == "S" { p.at(0) } else if side == "E" { 24.25 - p.at(1) } else { p.at(1) + 1.0 }
  let ux(x) = U((x, 0)); let uy(y) = U((0, y))
  let u0 = if ns { calc.min(ux(-0.125), ux(14.425)) } else { calc.min(uy(-1.125), uy(24.375)) }
  let u1 = if ns { calc.max(ux(-0.125), ux(14.425)) } else { calc.max(uy(-1.125), uy(24.375)) }
  let span(a, b) = (calc.min(a, b), calc.max(a, b))
  let body(a, b, shade: 0%, top: cornice.z0) = { let (p, q) = span(a, b); rect((p, ground), (q, top), fill: sand.darken(shade), stroke: 0.6pt + ink); rect((p, ground), (q, plinth), fill: sand-d.darken(shade), stroke: 0.3pt + ink) }
  let cap(a, b, top) = { let (p, q) = span(a, b); rect((p - band.proj, band.z0), (q + band.proj, band.z0 + band.h), fill: sand-d, stroke: 0.3pt + ink); rect((p - cornice.proj, cornice.z0), (q + cornice.proj, cornice.z0 + cornice.h), fill: sand-d, stroke: 0.4pt + ink); rect((p, cornice.z0 + cornice.h), (q, top), fill: sand, stroke: 0.4pt + ink) }
  let attic-behind(a, b) = { let (p, q) = span(a, b); rect((p, coping-top), (q, attic-top), fill: sand.darken(8%), stroke: 0.5pt + ink) }
  line((u0 - 0.8, ground), (u1 + 0.8, ground), stroke: 0.8pt + ink)
  if side == "N" {
    attic-behind(ux(in-off), ux(14.3 - in-off)); head-elev(ux(tower-out.at(0)), ux(tower-out.at(2)), 3)
    body(ux(10.9), ux(14.425), shade: 7%); cap(ux(10.9), ux(14.425), coping-top)
    body(ux(-0.125), ux(10.9)); cap(ux(-0.125), ux(10.9), coping-top)
    T((ux(12.7), 5.3), [the step: this wall is\ 5.30 m behind (y 4.30)], size: 3pt, fill: gray)
    T((ux(6.0), attic-top + 0.3), [attic screen #lv(attic-top), set back 1.0], size: 3.2pt)
  } else if side == "S" {
    attic-behind(ux(in-off), ux(14.3 - in-off)); head-elev(ux(tower-out.at(0)), ux(tower-out.at(2)), 3)
    // beyond the open court: the loggia's opening (y 19.25) under the attic's south wall
    rect((ux(4.375), ff), (ux(8.825), cornice.z0), fill: sand.darken(14%), stroke: 0.4pt + ink); line((ux(4.875), ff), (ux(4.875), cornice.z0), stroke: 0.3pt + ink); line((ux(8.325), ff), (ux(8.325), cornice.z0), stroke: 0.3pt + ink); rect((ux(5.0), ff), (ux(8.2), ff + 2.9), fill: rgb("#8b8f86"), stroke: 0.4pt + ink); T((ux(6.6), ff + 1.6), [the loggia\ beyond], size: 3pt, fill: white)
    body(ux(-0.125), ux(14.425), top: ff)
    rect((ux(-0.125), ff), (ux(4.375), cornice.z0), fill: sand, stroke: 0.6pt + ink); rect((ux(8.825), ff), (ux(14.425), cornice.z0), fill: sand, stroke: 0.6pt + ink)
    cap(ux(-0.125), ux(14.425), south-top)
    rect((ux(4.375), cornice.z0 - 0.3), (ux(8.825), cornice.z0), fill: sand-d, stroke: 0.4pt + ink)
    for k in range(17) { let x = 4.375 + (8.825 - 4.375) * k / 16; line((ux(x), ff), (ux(x), ff + rail-h), stroke: 0.3pt + steel) }; line((ux(4.375), ff + rail-h), (ux(8.825), ff + rail-h), stroke: 0.8pt + steel)
    T((ux(6.6), ff + 3.05), [the south court: open, 4.70 wide (R-11) · guard 1.10 · the frame R8 above · the loggia 3.70 behind (a 0.50 step each side)], size: 2.8pt)
    T((ux(2.4), south-top + 0.3), [parapet #lv(south-top)], size: 3.2pt); T((ux(11.4), attic-top + 0.3), [attic #lv(attic-top) behind (y 19.25)], size: 3.2pt)
  } else {
    let east = side == "E"
    attic-behind(uy(-1.0 + in-off), uy(y-step)); head-elev(uy(tower-out.at(1)), uy(tower-out.at(3)), 5)
    if east { body(uy(-1.125), uy(4.175), shade: 7%); cap(uy(-1.125), uy(4.175), coping-top); T((uy(1.5), 5.3), [the north part:\ 3.53 m behind\ (x 10.775)], size: 3pt, fill: gray) }
    let n0 = if east { 4.175 } else { -1.125 }
    body(uy(n0), uy(24.375))
    cap(uy(n0), uy(y-step), coping-top); cap(uy(y-step), uy(24.375), south-top)
    line((uy(y-step), ground - 0.2), (uy(y-step), attic-top + 0.3), stroke: (paint: red, thickness: 0.4pt, dash: "dashed")); T((uy(y-step), attic-top + 0.55), [the step in the roofline: #r2(step) m at y #r2(y-step)], size: 3pt, fill: red)
    T((uy(21.8), south-top + 0.3), [parapet #lv(south-top)], size: 3.2pt); T((uy(12.0), attic-top + 0.3), [attic screen #lv(attic-top), set back 1.0], size: 3.2pt)
    if east { rect((uy(10.1), ground), (uy(8.3), 0.9), fill: sand-d.darken(10%), stroke: 0.4pt + ink); T((uy(9.2), 0.3), [counter], size: 2.6pt) }
  }
  // windows and doors on the front planes (and on the step's wall in the north view)
  let wall-of(w) = if side == "N" { on-y(w, -1.0) or on-y(w, 4.3) } else if side == "S" { on-y(w, 24.25) } else if side == "E" { on-x(w, 14.3) or on-x(w, 10.775) } else { on-x(w, 0) }
  for w in W.filter(wall-of) { opening(U(w.a), U(w.b), zb(w) + w.sill, zb(w) + w.head) }
  for d in doors-out.filter(d => wall-of((a: d.a, b: d.b))) { opening(U(d.a), U(d.b), 0, d.h, paint: timber); T(((U(d.a) + U(d.b)) / 2, -0.55), d.name, size: 2.8pt) }
  for (z, l) in ((0, [±0.00]), (band.z0, [band #lv(band.z0)]), (cornice.z0, [cornice #lv(cornice.z0)]), (coping-top, [coping #lv(coping-top)]), (attic-top, [attic #lv(attic-top)]), (tower-top, [malqaf #lv(tower-top)])) { T((u1 + 0.6, z), l, size: 2.9pt, fill: gray, anchor: "west") }
  let (name, ends) = if side == "N" { ([NORTH ELEVATION (from the street)], [E ← → W]) } else if side == "S" { ([SOUTH ELEVATION (from the garden)], [W ← → E]) } else if side == "E" { ([EAST ELEVATION (from the lane)], [S ← → N]) } else { ([WEST ELEVATION (from the driveway, the M line)], [N ← → S]) }
  T(((u0 + u1) / 2, ground - 1.0), [#name · #ends · 1 m = #r2(length / 1cm) cm], size: 4pt, fill: accent)
})

// the courtyard's four inner elevations: "E" looks east (N ← → S), "W" looks west (S ← → N), "S" looks south at the living's glass wall (E ← → W), "N" looks north at the liwan (W ← → E)
#let court-elev(side, length: 0.42cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let T(p, t, size: 3.2pt, fill: ink, anchor: "center") = content(p, anchor: anchor, text(size, fill: fill, t))
  let long = side in ("E", "W")
  let U(p) = if side == "E" { p.at(1) - 5.1 } else if side == "W" { 13.0 - p.at(1) } else if side == "S" { 8.95 - p.at(0) } else { p.at(0) - 4.25 }
  let L = if long { 13.0 - 5.1 } else { 8.95 - 4.25 }
  let eb = ff - 0.5
  let guard-top = roof-fin + rail-h
  line((-0.4, 0), (L + 0.4, 0), stroke: 0.8pt + ink)
  if long {
    let gx = if side == "E" { 8.95 } else { 4.25 }; let fx = if side == "E" { 8.45 } else { 4.75 }
    let uy(y) = U((0, y)); let (c0, c1) = (calc.min(uy(7.9), uy(13.0)), calc.max(uy(7.9), uy(13.0))); let (l0, l1) = (calc.min(uy(5.1), uy(7.9)), calc.max(uy(5.1), uy(7.9)))
    // the north liwan in section (covered: the north gallery above), the ground-floor wall behind the projection, the first-floor wall on the projection line
    rect((l0, 0), (l1, ff - 0.2), fill: rgb("#e9e4d6"), stroke: 0.4pt + ink); rect((l0, ff - 0.2), (l1, ff), fill: luma(150), stroke: none); rect((l0, ff), (l1, roof - roof-slab), fill: rgb("#f2efe8"), stroke: 0.4pt + ink); rect((l0, roof - roof-slab), (l1, roof), fill: luma(150), stroke: none)
    T(((l0 + l1) / 2, 1.7), [north liwan\ (covered)], size: 2.8pt); T(((l0 + l1) / 2, 5.3), [north\ gallery], size: 2.8pt)
    rect((c0, 0), (c1, eb), fill: sand.darken(10%), stroke: 0.5pt + ink)
    rect((c0, eb), (c1, ff), fill: sand-d, stroke: 0.5pt + ink); line((c0, eb), (c1, eb), stroke: 0.9pt + amber)
    rect((c0, ff), (c1, roof), fill: sand, stroke: 0.6pt + ink)
    rect((c0, roof), (c1, roof-fin + 0.35), fill: sand-d, stroke: 0.4pt + ink); for k in range(18) { let u = c0 + (c1 - c0) * k / 17; line((u, roof-fin + 0.35), (u, guard-top), stroke: 0.25pt + steel) }; line((c0, guard-top), (c1, guard-top), stroke: 0.8pt + steel)
    for w in W.filter(w => (on-x(w, gx) or on-x(w, fx)) and w.a.at(1) >= 5.1 and w.b.at(1) <= 13.0) { opening(U(w.a), U(w.b), zb(w) + w.sill, zb(w) + w.head) }
    if side == "W" { opening(uy(9.1), uy(10.5), 0, 2.4); T((uy(9.8), 2.6), [glass door], size: 2.6pt) } else { rect((uy(6.6), 0), (uy(7.75), 2.4), fill: rgb("#8b8f86"), stroke: 0.4pt + ink) }
    for c in fins.filter(c => (c.x > 6.6) == (side == "E") and c.y <= 13.0) { rect((uy(c.y) - fin.t / 2, 0), (uy(c.y) + fin.t / 2, fin.top), fill: amber.transparentize(55%), stroke: 0.7pt + amber); T((uy(c.y), -0.35), c.id, size: 2.8pt, fill: amber) }   // R-10: the pilaster's face, one straight face from the ground to the kerb's coping
    T(((c0 + c1) / 2, eb + 0.25), [edge beam · the 0.50 m projection's soffit with a DRIP GROOVE], size: 2.6pt, fill: amber)
    if side == "W" and court-blank { T(((c0 + c1) / 2, 5.3), [the suite passage's wall:\ NO WINDOW in the plans\ (a blank wall #r2(13.0 - 7.9) × 3.40)], size: 3pt, fill: red) }
    T(((c0 + c1) / 2, guard-top + 0.3), [roof edge: kerb + guard 1.10 (#lv(guard-top)), coping with drips], size: 2.8pt)
  } else if side == "S" {
    let ux(x) = U((x, 0))
    rect((0, 0), (L, roof), fill: sand.darken(10%), stroke: 0.5pt + ink)
    rect((ux(fin-face.e), 0), (ux(fin-face.w), eb), fill: sand, stroke: 0.5pt + ink)
    for w in W.filter(w => on-y(w, 13.0)) { opening(U(w.a), U(w.b), zb(w) + w.sill, zb(w) + w.head) }
    rect((ux(8.45), eb), (ux(4.75), ff), fill: sand-d, stroke: 0.5pt + ink)
    rect((ux(fin-face.e), ff), (ux(fin-face.w), roof - 0.45), fill: sand.darken(4%), stroke: 0.5pt + ink); for w in W.filter(w => w.fl == "FF" and on-y(w, 13.0)) { opening(U(w.a), U(w.b), zb(w) + w.sill, zb(w) + w.head) }; rect((ux(fin-face.e), eb), (ux(fin-face.w), ff + 0.15), fill: luma(35), stroke: 0.4pt + ink); for w in W.filter(w => w.fl == "FF" and on-y(w, 13.0)) { for p in (w.a, w.b) { line((U(p), 0), (U(p), eb), stroke: 0.6pt + luma(35)) } }; T((L / 2, (eb + ff + 0.15) / 2), [R-16: black spandrel panel on the edge beam], size: 2.3pt, fill: white); T((L / 2, 5.6), [R-15: three tall windows 0.45 × 3.00], size: 2.4pt)   // R-16 (30 Dec 2026, the owner's decision): the edge beam band between the lower glazing (to +3.32) and the tall windows' sills (+3.75) clad with a BLACK glass / black metal spandrel panel, the frames' colour; the lower glazing ONE FIXED screen whose mullions stand under the tall windows' jambs: one tall glazed composition · R-15 (29 Dec 2026, owner): the upper part of the living's north wall is decided (before: glass assumed, dashed red)
    rect((ux(8.45), roof - 0.45), (ux(4.75), roof), fill: sand-d, stroke: 0.4pt + ink)
    for c in fins.filter(c => c.y == 13.0) { rect((ux(c.box.at(2)), 0), (ux(c.box.at(0)), eb), fill: amber.transparentize(55%), stroke: 0.7pt + amber); rect((ux(c.ff-box.at(2)), eb), (ux(c.ff-box.at(0)), fin.top), fill: amber.transparentize(55%), stroke: 0.7pt + amber); T((ux(c.x), -0.35), c.id, size: 2.8pt, fill: amber) }
    T((L / 2, 0.35), [#r2(fin-clear) between the fins], size: 2.6pt, fill: amber)
    rect((ux(8.45), roof), (ux(4.75), roof-fin + 0.35), fill: sand-d, stroke: 0.4pt + ink); line((ux(8.45), guard-top), (ux(4.75), guard-top), stroke: 0.8pt + steel)
    T((L / 2, 1.6), [R-16: ONE FIXED glazed screen (y 13.0)\ mullions under the tall windows' jambs], size: 2.6pt)
  } else {
    let ux(x) = U((x, 0))
    rect((0, 0), (L, roof), fill: sand.darken(10%), stroke: 0.5pt + ink)
    rect((ux(fin-face.w), 0), (ux(fin-face.e), eb), fill: rgb("#cfc9b8"), stroke: 0.5pt + ink); T((L / 2, 2.2), [the north liwan: open\ (the women's majlis glass beyond, y 5.1)], size: 2.8pt)
    for w in W.filter(w => on-y(w, 5.1)) { opening(U(w.a), U(w.b), w.sill, calc.min(w.head, eb - 0.1)) }
    rect((ux(4.75), eb), (ux(8.45), ff), fill: sand-d, stroke: 0.5pt + ink)
    rect((ux(4.75), ff), (ux(8.45), roof), fill: sand, stroke: 0.6pt + ink)
    for w in W.filter(w => on-y(w, 7.9)) { opening(U(w.a), U(w.b), zb(w) + w.sill, zb(w) + w.head) }
    for c in fins.filter(c => c.y == 7.9) { rect((ux(c.box.at(0)), 0), (ux(c.box.at(2)), eb), fill: amber.transparentize(55%), stroke: 0.7pt + amber); rect((ux(c.ff-box.at(0)), eb), (ux(c.ff-box.at(2)), fin.top), fill: amber.transparentize(55%), stroke: 0.7pt + amber); T((ux(c.x), -0.35), c.id, size: 2.8pt, fill: amber) }
    rect((ux(4.75), roof), (ux(8.45), roof-fin + 0.35), fill: sand-d, stroke: 0.4pt + ink); line((ux(4.75), guard-top), (ux(8.45), guard-top), stroke: 0.8pt + steel)
  }
  for (z, l) in ((ff, lv(ff)), (roof, lv(roof))) { T((L + 0.5, z), l, size: 2.8pt, fill: gray, anchor: "west") }
  let name = if side == "E" { [EAST SIDE (looking east) · N ← → S] } else if side == "W" { [WEST SIDE (looking west) · S ← → N] } else if side == "S" { [SOUTH SIDE (looking south) · E ← → W] } else { [NORTH SIDE (looking north) · W ← → E] }
  T((L / 2, -0.95), [COURTYARD · #name], size: 3.6pt, fill: accent)
})

// north–south section on the courtyard's axis (x ≈ 6.6), looking east, with the sight lines from the north boundary
#let sec-ns(length: 0.5cm, sight: true) = cetz.canvas(length: length, {
  import cetz.draw: *
  let T(p, t, size: 4pt, fill: ink, anchor: "center") = content(p, anchor: anchor, text(size, fill: fill, t))
  let room(y0, y1, z0, z1, l, fill: rgb("#fbf2e2"), size: 3.6pt) = { rect((y0, z0), (y1, z1), fill: fill, stroke: 0.5pt + ink); T(((y0 + y1) / 2, (z0 + z1) / 2), l, size: size) }
  let yN = -1.125; let yS = 24.375
  let far = if sight { yN - D-north - 1.5 } else { yN - 1.0 }
  line((far, ground), (yS + 1.2, ground), stroke: 0.8pt + ink)
  rect((yN, ground), (yS, 0), fill: luma(200), stroke: none)
  room(-1.0, 5.1, 0, ff - 0.2, [women's majlis]); room(5.1, 7.9, 0, ff - 0.2, [north liwan\ (covered)], fill: rgb("#f2efe8"))
  room(13.0, 16.65, 0, roof - 0.22, [LIVING\ double height]); room(16.65, y-step, 0, ff - 0.2, [back liwan], fill: rgb("#f2efe8")); room(y-step, 24.25, 0, ff - 0.35, [men's majlis], fill: rgb("#e9d9c4"))
  room(-1.0, 2.3, ff, roof - roof-slab, [bedroom 3]); room(2.3, 6.5, ff, roof - roof-slab, [kids' room]); room(6.5, 7.9, ff, roof - roof-slab, [north\ gallery], fill: rgb("#f2efe8"), size: 3pt)
  room(16.65, y-step, ff, roof - 0.22, [loggia], fill: rgb("#e3efe0"))
  T((21.75, ff + 1.9), [SOUTH COURT · first-floor terrace · open], fill: sky, size: 3.6pt)
  // slabs
  for (a, b) in ((-1.125, 7.9), (16.65, y-step)) { rect((a, ff - 0.2), (b, ff), fill: luma(120), stroke: none) }
  rect((y-step, ff - 0.35), (yS, ff), fill: luma(120), stroke: none)
  rect((-1.125, roof - roof-slab), (7.9, roof), fill: luma(120), stroke: none); rect((13.0, roof - 0.22), (y-step, roof), fill: luma(120), stroke: none)
  // the east side beyond: the first-floor wall on x 8.45 with its windows, the fins, the kitchen windows
  rect((7.9, ff), (13.0, roof), fill: sand, stroke: 0.4pt + ink); rect((7.9, 0), (13.0, ff - 0.5), fill: sand.darken(10%), stroke: 0.4pt + ink); rect((7.9, ff - 0.5), (13.0, ff), fill: sand-d, stroke: 0.4pt + ink)
  for w in W.filter(w => (on-x(w, 8.45) or on-x(w, 8.95)) and w.a.at(1) >= 7.9 and w.b.at(1) <= 13.0) { opening(w.a.at(1), w.b.at(1), zb(w) + w.sill, zb(w) + w.head) }
  for c in fins.filter(c => c.x > 6.6) { rect((c.y - fin.t / 2, 0), (c.y + fin.t / 2, if c.y < 16 { fin.top } else { roof - 0.22 }), fill: amber.transparentize(60%), stroke: 0.6pt + amber) }   // R-10: proud to the roof (the kerb's coping in the courtyard; the roof's soffit inside the living)
  T((10.45, ff - 0.25), [COURTYARD · the east side beyond], size: 3pt, fill: sky)
  // the glass wall on y 13.0 and the folding doors on y 16.65 (cut)
  line((13.0, 0), (13.0, 3.32), stroke: 2.4pt + rgb("#7fb8d0")); rect((12.875, 3.32), (13.125, ff + 0.15), fill: luma(35), stroke: none); T((12.8, 3.5), [R-16: black spandrel], size: 2.4pt, anchor: "east"); line((13.0, ff + 0.15), (13.0, roof - 0.45), stroke: 2.4pt + rgb("#7fb8d0")); T((13.15, 5.9), [R-15: tall window\ 0.45 × 3.00\ (one of three)], size: 2.8pt, anchor: "west")
  line((16.65, ff), (16.65, ff + 2.4), stroke: 2pt + rgb("#7fb8d0"))
  // the roofline: cornice, coping, attic walls, the hole's guards, the south wing's frame and parapet, the head beyond
  rect((yN - cornice.proj, cornice.z0), (yN + 0.25, cornice.z0 + cornice.h), fill: sand-d, stroke: 0.3pt + ink); rect((yN, cornice.z0 + cornice.h), (yN + 0.25, coping-top), fill: sand, stroke: 0.3pt + ink)
  rect((-1.0 + in-off - 0.1, roof), (-1.0 + in-off + 0.1, attic-top), fill: ink, stroke: none); rect((y-step - 0.1, roof), (y-step + 0.1, attic-top), fill: ink, stroke: none)
  T((0.3, attic-top + 0.3), [attic #lv(attic-top)], size: 3.2pt, anchor: "west"); T((y-step - 0.3, attic-top + 0.3), [attic #lv(attic-top)], size: 3.2pt, anchor: "east")
  for y in (7.9, 13.0) { line((y, roof), (y, roof-fin + rail-h), stroke: (paint: steel, thickness: 0.9pt, dash: "dotted")) }
  rect((yS - 0.25, ff), (yS, ff + rail-h), fill: steel, stroke: none); rect((yS - 0.25, roof - 0.6), (yS, south-top), fill: ink, stroke: none); rect((yS, cornice.z0), (yS + cornice.proj, cornice.z0 + cornice.h), fill: sand-d, stroke: 0.3pt + ink)
  T((yS - 0.4, south-top + 0.3), [frame R8 · parapet #lv(south-top)], size: 3.2pt, anchor: "east")
  rect((tower-out.at(1), roof), (tower-out.at(3), tower-top), fill: rgb("#efe3c8").transparentize(30%), stroke: (paint: ink, thickness: 0.5pt, dash: "dashed")); T((6.6, 11.6), [malqaf head\ beyond\ #lv(tower-top)], size: 3.2pt)
  rect((z-ac.at(1), roof-fin), (z-ac.at(3), cond-top), fill: none, stroke: (paint: red, thickness: 0.5pt, dash: "dotted")); T((17.0, roof-fin + 0.65), [AC units beyond\ #lv(cond-top)], size: 2.8pt, fill: red)
  if sight {
    for (D, col) in ((D-north, red), (10.0, sky)) {
      let y0 = yN - D
      if y0 >= far - 0.01 or D == D-north {
        circle((y0, eye), radius: 0.12, fill: col, stroke: none); T((y0, eye - 0.5), [eye · D #r2(D)], size: 3pt, fill: col)
        let ray(yt, zt) = { let k = (zt - eye) / (yt - y0); let ye = calc.min(y0 + (9.4 - eye) / k, 12.0); line((y0, eye), (ye, eye + k * (ye - y0)), stroke: (paint: col, thickness: 0.5pt)) }
        ray(yN - cornice.proj, coping-top)
      }
    }
    T((yN - D-north / 2, ground + 0.3), [#r2(D-north)], size: 3pt, fill: red)
  }
  for (z, l) in ((0, [±0.00]), (ff, lv(ff)), (roof, lv(roof)), (attic-top, lv(attic-top)), (tower-top, lv(tower-top))) { T((yS + 1.3, z), l, size: 3.2pt, fill: gray, anchor: "west") }
  T((yN, ground - 0.6), [N], size: 4.4pt); T((yS, ground - 0.6), [S], size: 4.4pt)
  T((11.5, ground - 1.0), [SECTION A–A · north–south on the courtyard's axis (x ≈ 6.6), looking east · 1 m = #r2(length / 1cm) cm], size: 4pt, fill: accent)
})

// east–west section through the courtyard (y ≈ 10.5), looking north
#let sec-ew(length: 0.62cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let T(p, t, size: 4pt, fill: ink, anchor: "center") = content(p, anchor: anchor, text(size, fill: fill, t))
  let room(x0, x1, z0, z1, l, fill: rgb("#fbf2e2"), size: 3.6pt) = { rect((x0, z0), (x1, z1), fill: fill, stroke: 0.5pt + ink); T(((x0 + x1) / 2, (z0 + z1) / 2), l, size: size) }
  let xW = -0.125; let xE = 14.425
  line((xW - 1.6, ground), (xE + 1.2, ground), stroke: 0.8pt + ink); rect((xW, ground), (xE, 0), fill: luma(200), stroke: none)
  line((-0.91, ground - 0.3), (-0.91, 9.4), stroke: (paint: red, thickness: 0.6pt, dash: "dash-dotted")); T((-1.0, 9.6), [M line], size: 3.2pt, fill: red, anchor: "east")
  room(0, 2.75, 0, ff - 0.2, [office]); room(2.75, 4.25, 0, ff - 0.2, [riwaq], fill: rgb("#f2efe8")); room(8.95, 14.3, 0, ff - 0.3, [kitchen], fill: rgb("#d9e6ec"))
  room(0, 3.525, ff, roof - roof-slab, [suite dressing]); room(3.525, 4.75, ff, roof - roof-slab, [suite\ passage], fill: rgb("#f2efe8"), size: 3pt); room(8.45, 9.65, ff, roof - 0.3, [east\ gallery], fill: rgb("#f2efe8"), size: 3pt); room(9.65, 14.3, ff, roof - 0.3, [bedroom 2])
  T((6.6, 1.3), [COURTYARD\ open to the sky], fill: sky)
  // beyond (north of the cut): the north liwan's open edge between the fins F-W1 / F-E1, the north gallery's wall with its windows, the malqaf head, the tank
  rect((4.75, ff), (8.45, roof), fill: sand, stroke: 0.4pt + ink)
  for w in W.filter(w => on-y(w, 7.9)) { opening(w.a.at(0), w.b.at(0), zb(w) + w.sill, zb(w) + w.head) }
  for c in fins.filter(c => c.y == 7.9) { rect((c.box.at(0), 0), (c.box.at(2), ff - 0.5), fill: amber.transparentize(60%), stroke: 0.6pt + amber); rect((c.ff-box.at(0), ff - 0.5), (c.ff-box.at(2), fin.top), fill: amber.transparentize(60%), stroke: 0.6pt + amber); T(((c.box.at(0) + c.box.at(2)) / 2, 2.0), c.id, size: 2.8pt, fill: amber) }
  rect((4.25, ff - 0.5), (8.95, ff - 0.2), fill: sand-d, stroke: 0.4pt + ink)
  rect((tower-out.at(0), roof), (tower-out.at(2), tower-top), fill: rgb("#efe3c8").transparentize(20%), stroke: (paint: ink, thickness: 0.5pt, dash: "dashed"))
  for k in range(3) { let cx = tower-out.at(0) + 1.6 * (k + 0.5) / 3; rect((cx - 0.1, slot.sill), (cx + 0.1, 12.5), fill: steel, stroke: none) }
  T((11.6, 11.8), [malqaf head beyond #lv(tower-top)\ slots #lv(slot.sill) … #lv(slot.head)], size: 3.2pt, anchor: "west")
  rect((z-tank.at(0), roof-fin), (z-tank.at(2), tank-top), fill: none, stroke: (paint: sky, thickness: 0.5pt, dash: "dotted")); T((1.8, tank-top + 0.2), [tank beyond #lv(tank-top)], size: 2.8pt, fill: sky)
  // slabs: the first floor (the 0.50 m projections on both sides), the roof
  rect((xW, ff - 0.2), (4.75, ff), fill: luma(120), stroke: none); rect((8.45, ff - 0.3), (xE, ff), fill: luma(120), stroke: none)
  rect((xW, roof - roof-slab), (4.75, roof), fill: luma(120), stroke: none); rect((8.45, roof - 0.3), (xE, roof), fill: luma(120), stroke: none)
  rect((4.625, ff - 0.5), (4.875, ff), fill: ink, stroke: none); rect((8.325, ff - 0.5), (8.575, ff), fill: ink, stroke: none)
  for x in (4.75, 8.45) { rect((x - 0.125, ff), (x + 0.125, roof), fill: none, stroke: 0.5pt + ink); rect((x - 0.125, roof), (x + 0.125, roof-fin + 0.35), fill: ink, stroke: none); line((x, roof-fin + 0.35), (x, roof-fin + rail-h), stroke: 0.9pt + steel) }
  for (x, s) in ((4.875, -1), (8.325, 1)) { circle((x + s * 0.03, ff - 0.5), radius: 0.05, fill: red, stroke: none) }
  T((6.6, ff - 0.75), [drip groove at each soffit edge · R-10: #r2(fin-clear) m between the fins, pilasters #r2(fin.ff-proud) proud to #lv(fin.top)], size: 3pt, fill: red)
  T((6.6, roof + 0.55), [sky #r2(8.45 - 4.75) m (axes) · kerb 0.35 + rail = guard 1.10], size: 3.2pt, fill: sky)
  // outer walls, cornices, copings, attic walls
  for (x, s) in ((xW, -1), (xE, 1)) {
    rect((calc.min(x, x - s * 0.25), ground), (calc.max(x, x - s * 0.25), coping-top), fill: ink, stroke: none)
    rect((calc.min(x, x + s * cornice.proj), cornice.z0), (calc.max(x, x + s * cornice.proj), cornice.z0 + cornice.h), fill: sand-d, stroke: 0.3pt + ink)
    rect((calc.min(x, x + s * band.proj), band.z0), (calc.max(x, x + s * band.proj), band.z0 + band.h), fill: sand-d, stroke: 0.3pt + ink)
  }
  for x in (in-off, 14.3 - in-off) { rect((x - 0.1, roof), (x + 0.1, attic-top), fill: ink, stroke: none) }
  T((in-off + 0.2, attic-top + 0.3), [attic #lv(attic-top)], size: 3.2pt, anchor: "west"); T((14.3 - in-off - 0.2, attic-top + 0.3), [attic #lv(attic-top)], size: 3.2pt, anchor: "east")
  T((xW - 0.4, coping-top + 0.2), [coping #lv(coping-top)], size: 3pt, anchor: "east")
  for (z, l) in ((0, [±0.00]), (ff, lv(ff)), (roof, lv(roof))) { T((xE + 1.3, z), l, size: 3.2pt, fill: gray, anchor: "west") }
  T((xW, ground - 0.6), [W], size: 4.4pt); T((xE, ground - 0.6), [E], size: 4.4pt)
  T((7.1, ground - 1.0), [SECTION B–B · east–west through the courtyard (y ≈ 10.5), looking north · 1 m = #r2(length / 1cm) cm], size: 4pt, fill: accent)
})

// ====================================================================================== TABLES, VERDICTS, THE REGISTER
#let zones = (
  ([Z1 · the roof hatch and the steel ladder], barea(kerb), [in the first-floor hall's north end, beside the stair's arrival: #r2(lad-climb) m climb, #lad.n rungs, behind a locked panel; the hatch #r2(hatch.at(2) - hatch.at(0)) × #r2(hatch.at(3) - hatch.at(1)) clear on a #r2(kerb-h) kerb, a safety post 1.10; it opens INSIDE the guarded zone]),
  ([Z2 · AC outdoor units], barea(z-ac), [over the family living (no bedroom below), #r1(ac-head) m leeward of the malqaf head, #r1(14.425 - z-ac.at(2)) m behind the east face; units ≤ 1.2 m on 0.10 pads, 0.6 m service space; anti-vibration mounts]),
  ([Z3 · the water tank(s)], barea(z-tank), [≈ 2 × 1.5 m³, 1.0 m high, over the linen store / suite bath wall (y 7.9, columns C3 – C10, beam R10): the load to the engineer]),
  ([Z4 · the water heater], barea(z-heater), [beside the tank, over the suite's wet rooms; the type (electric / heat pump / solar) is the owner's and the MEP engineer's: ≤ #r2(equip-max) m high to stay hidden]),
  ([Z5 · the malqaf head with its cooler], barea(tower-out) + barea(cooler), [V11's head (1.6 × 2.4, #lv(tower-top), slots #lv(slot.sill) … #lv(slot.head)) assumed over the idea's shaft; the evaporative cooler on a pad at its east face: a water point (backflow-protected), a drain to the outlet, an isolator]),
  ([Z6 · the 1.0 m strip in front of the attic], strip-area, [the roof behind the cornice and its coping: a box gutter with its own #n-out("strip") outlets; NO-GO (the coping is 0.35 above the finish): three locked gates, a harness on anchor eyes]),
  ([Z7 · the south wing's two roofs], barea(wing-w) + barea(wing-e), [the free room's and the gym's roofs: nothing on them (the owner: services only), parapet #r2(parapet-vis); NO-GO roofs behind the gates G1 / G2, #(n-out("wing-w") + n-out("wing-e")) outlets]),
  ([Z8 · the kids' room's roof light (R-11, owner)], barea(rl-kerb), [an OPENABLE roof light #r2(rl.at(2) - rl.at(0)) × #r2(rl.at(3) - rl.at(1)) m of clear glass (W-R01) over the kids' room's middle (x #r2(rl.at(0))–#r2(rl.at(2)) · y #r2(rl.at(1))–#r2(rl.at(3))): an RC upstand kerb #r2(roof-light.kerb-w) wide to #r2(roof-light.kerb-h) above the finish (#lv(rl-top)) with the membrane turned up it and a metal flashing under the frame's skirt (rain-tight); top-hung, motorised, a rain sensor; an insect screen; solar-control double glazing (the inner pane laminated: a person cannot fall through) and a blind at the ceiling; #r2(rl-clear.hatch) m from the hatch, #r2(rl-clear.head) m from the malqaf head, off every zone and walkway]),
)
#let zone-table(size: 6.2pt) = tbl((auto, auto, 1fr), ([Zone], [m²], [What and where (proposed)]), zones.map(((n, a, t)) => (n, [#r1(a)], t)), size: size)
#let check-table(size: 5.8pt) = tbl((auto, 1.25fr, 1.6fr, auto), ([№], [V11's check (studies/roof.typ)], [On the idea's roof], [Result]),
  checks.map(c => ([#c.at(0)], c.at(1), c.at(2), if c.at(3) == none { text(fill: amber, weight: "bold")[n/a] } else { pf(c.at(3)) })) + own.map(c => ([#c.at(0)], [*the idea's own:* #c.at(1)], c.at(2), pf(c.at(3)))), size: size)
#let drain-table(size: 6.2pt) = tbl((1fr, auto, auto, auto), ([Roof area], [m²], [Outlets], [m² each]), drain.map(d => (d.at(0), [#r1(d.at(1))], [#d.at(2)], [#r1(d.at(1) / d.at(2))])) + (([*All roofs*], [*#r1(roof-area)*], [*#outlets.len()*], [*#r1(per-outlet)*]),), size: size)
#let observer-table(size: 6.2pt) = tbl((1.5fr, auto, auto, auto), ([Observer (north)], [cornice coping], [attic], [condensers (2.0 m behind the attic)]),
  observers.map(((D, l)) => (l, [#r1(ang(D, 0, coping-top))°], [#r1(ang(D, setback, attic-top))°#if ang(D, setback, attic-top) <= ang(D, 0, coping-top) [ (hidden)]], [#r1(ang(D, setback + 2.0, cond-top))°#if ang(D, setback + 2.0, cond-top) <= calc.max(ang(D, setback, attic-top), ang(D, 0, coping-top)) [ hidden] else [ *shows*]])), size: size)
// F-02 · the three places a ladder could stand (typed judgement on the plans' own numbers)
#let positions = (
  ([*A · the hall's north end (CHOSEN)*: a steel ladder on bedroom 3's wall (y 2.30) under a hatch in the hall's roof], [the family stair → 1 m → the ladder: no bedroom, no suite, no terrace crossed], [inside the attic, ≥ #r2(edge-rule) m from every edge], [the pocket x 2.85–4.15 · y 2.40–3.375 is a dead end beside the stair's arrival: nothing moves; the hatch between R10 and the wall x 4.25 (trimmers)], [a roof opening over the hall: kerb #r2(kerb-h), an insulated lid; parts larger than the hatch are lifted from outside]),
  ([B · the loggia: a ladder on its west wall, a hatch in the loggia's roof], [through the family living or the owner's bedroom, across the loggia], [inside the attic], [the wall pieces are 0.60–0.85 m: the ladder's climbing space takes the bench's west end], [a hatch over a terrace (a leak does less harm), but the ladder stands in the family's sitting place]),
  ([C · the south court: an outside ladder on the gym's west wall to the gym's roof, no hatch (V11's kind)], [across the loggia and the terrace], [on a 0.70 parapet roof: needs V11's set-back guardrail, a gate and a pad, then the gate G2], [as V11's pilaster and recess], [no roof opening; but it is not the owner's "ladder + hatch", and the gym's roof stops being a no-go roof]),
)
#let position-table(size: 6pt) = tbl((1.3fr, 1fr, 0.9fr, 1.2fr, 1.2fr), ([Position], [Route of the maintenance man], [Arrives], [Fits the plan?], [Price / risk]), positions, size: size)

// findings of the new drawings (reported, nothing changed)
#let findings = (
  ([F-03 · the suite passage's wall onto the courtyard (x 4.75, y 7.9–12.9) has NO window in the plans], [the courtyard's west side is a blank wall #r2(13.0 - 7.9) × 3.40 above the fins; V11's gallery had arched windows all round], [two windows like the east gallery's (1.5 and 2.0 wide, sill 1.10): the owner's choice with the facades]),
  ([F-01 / M-03 · the malqaf head's south 1.2 m stands on the roof over the gallery's corner and bedroom 1's entry (x 8.95–10.35 · y 6.5–7.7)], [V11's head stood on the shaft and the gallery roof the same way; here no wall is under its east side south of y 6.5], [two short roof beams (x 10.35 and y 7.7, from R4): the engineer]),
  ([F-01 · the head's north wall is #r2(tower-out.at(1) - (4.3 + in-off + 0.1)) m behind the attic's stepped wall (y 5.175) for x 9.9–10.45], [a slot too narrow to waterproof], [one wall there (the attic screen ends at the head): detail design]),
  ([F-03 · the malqaf head is seen from the north-east above the step], [over the main north front it is hidden (the sight line passes at #lv(head-line-n) > #lv(tower-top)); over the step's lower sight line and from the lane (#lv(head-line-e) at the head) it shows, as V11's did from 14 m], [none: it is the house's symbol (docs/DESIGN_LANGUAGE.md)]),
)
#let finding-table(size: 6pt) = tbl((1.3fr, 1.2fr, 1.1fr), ([Finding (reported, not changed)], [What it means], [Smallest fix]), findings, size: size)

// what the roofline settles for rows of other groups (noted in the register; those rows are NOT re-scored here)
#let kerb-top = roof-fin + 0.35
#let l04 = (edge: 43.8, par-v11: 43.0, par: deg((kerb-top - 1.10) / (13.0 - 5.6)))
#let consequences = (
  [*M-03 (group 4), checks 4–6:* the head (V11's, assumed), the cooler, the two stack vents and the three bath extracts are placed here: every terminal ≥ #r2(term-rule) m from the head, the AC units #r1(ac-head) m from it. The three CHECKs are answered as proposals; M-03 is not re-scored (its winner was V11 for the chamber).],
  [*L-04 (group 5), the sky from the north liwan's bench:* the hole's south edge is a solid kerb to #lv(kerb-top) with an open rail above (group 5 assumed a solid parapet #lv(south-top)): the line over it is #r1(l04.par)° against #r1(l04.edge)° under the soffit: the sky by #r1(l04.edge - l04.par)° (was #r1(l04.edge - l04.par-v11)°). Idea-only, not scored.],
  [*L-06 (group 5):* the elevations and the roofline it was waiting for are drawn here.],
  [*E-01 of the design review (R-12):* answered by the roof plan (docs/review/review\_idea.typ).],
)
#let winners = ("F-01": "tie", "F-02": "idea", "F-03": "tie", "F-04": "tie")
#let fails = ()
#let fail-ids = fails.map(x => x.at(0))
#let score = (idea: winners.values().filter(v => v == "idea").len(), v11: winners.values().filter(v => v == "V11").len(), tie: winners.values().filter(v => v == "tie").len())
#let score-line = "Group 7 (S-3, 23 Dec 2026): " + str(winners.len()) + " scored rows: idea " + str(score.idea) + " · V11 " + str(score.v11) + " · tie " + str(score.tie) + " (F-05, the roof DXF and the 3D roof: redone in R-12, not scored); open FAILs " + str(fails.len())
#let to-verify = (
  [SBC 501 (IMC 306.5 (b)): a permanent ladder to roof equipment more than 4.9 m above grade: rungs ≤ 0.356 apart, ≥ 0.457 between the rails, toe ≥ 0.152, side rails 0.76 above the hatch or parapet, 0.76 climbing space: the SBC clause numbers and values to verify; the ladder here follows EN ISO 14122-4 as V11's (pitch 0.28, 0.40 clear, toe 0.20): its clear width 0.40 is BELOW the IMC's 0.457: widen the stiles to 0.56 apart if SBC 501 asks it (the pocket has the room)],
  [SBC 501 (IMC 304.11 (b)): a guard 1.07 m where equipment or a roof hatch is within 3.05 m of a roof edge: met by the attic (1.38) and the 1.10 guard round the courtyard's hole (the AC zone is #r1(z-ac.at(0) - sky-hole.at(2)) m from the hole); number and value to verify],
  [SBC 201 (IBC 1011.12.2 (b)) roof hatch size; SBC 201 / 1101 guards (1.07 / 0.91 m): to verify. EN ISO 14122-4 (ladders) and -3 (guard-rails 1.10): the values are V11's study's, not re-read here],
  [SBC 701 §1106 (b) roof drain sizing by the rainfall rate, §1108 (b) secondary (overflow) drains or scuppers where a parapet can pond water: the rainfall rate for Taif, the outlet sizes and the overflow scuppers through each parapet are the plumbing engineer's],
  [SBC 701 (IPC 903.5 (b)) and SBC 501 (IMC 401.4 / 501.3.1 (b)): vent and exhaust terminals 3.05 m from an air intake: the terminals' places here are proposed; the malqaf head as an "air intake" is this study's reading],
  [the sight distances: D north #r2(D-north) m is V11's 6.09 m less the 1.0 m of N-1; D lane ≈ #r1(D-lane) m is V11's 2.5 m less the 0.99 m the east wall moved: the survey],
  [R-11: the roof light: that SBC 1101 §303.1 counts an openable roof light as glazing and as an opening to outside air; the kerb's height (0.30 here; a figure from practice, no clause read); the glazing's safety class overhead and against a fall from the roof; the U-value and the solar factor against SBC 602 (the envelope is not designed); the slab opening's trimmers: all to verify],
  [the structure of everything proposed here (the hatch's trimmers, the tank's and the heater's loads, the head's two beams, the AC pads on the ribbed slab): the engineer],
)
#let register-rows = (
  "F-01": (idea_result: "R-11 (24 Dec 2026, owner): the south wing's two roofs end at x 4.25 / 8.95 (the south court 4.70 wide; the roof beams R15 / R16), their outlets moved 0.50 m; an openable roof light over the kids' room (Z8) with its own check (f): " + r2(rl-clear.hatch) + " m from the hatch, " + r2(rl-clear.head) + " m from the malqaf head, " + r1(rl-clear.term) + " m from the nearest terminal, its open leaf below the attic's coping: PASS. S-3 (23 Dec 2026): the roof study redone on the idea (studies/g7_roof.typ), V11's roofline unchanged (cornice +6.90 … +7.35, coping +7.65, the attic 1.38 m above the finish set back 1.0 m, the south wing's parapet 0.70). V11's list (the register's 14 checks and the 5 added in V10.0) on the idea's roof: " + str(n-pass) + " PASS · " + str(n-fail) + " FAIL · " + str(n-na) + " not applicable (the PV sector check: the owner's list has no PV); the idea's own " + str(own.len()) + " checks (R-11: the kids' roof light's place; the vent and extract terminals " + str(term-rule) + " m from the head, the condensers " + r1(ac-head) + " m from it, " + str(outlets.len()) + " outlets, the hatch, the cooler's access): all PASS. The attic's coping is " + str(calc.round(-attic-peek * 1000)) + " mm below the sight line from the north boundary (" + r2(D-north) + " m; V11 162 mm at 6.09 m). To the engineer: the head's two roof beams, the hatch's trimmers, the tank's load", verdict: (if all-ok { "PASS" } else { "FAIL" }) + " (" + str(n-pass) + " / " + str(n-pass + n-fail) + " of V11's checks that apply; the idea's own " + str(own.len()) + " pass); WINNER: tie (the same roofline, the same result)"),
  "F-02": (idea_result: "S-3 (owner: a steel ladder + a roof hatch, maintenance only, no stair room): PROPOSED in the first-floor hall's north end, the dead-end pocket beside the stair's arrival (x 2.85–4.15 · y 2.40–3.375): a fixed steel ladder on bedroom 3's wall, " + r2(lad-climb) + " m climb, " + str(lad.n) + " rungs at " + r2(lad.pitch) + ", behind a locked panel; a hatch " + r2(hatch.at(2) - hatch.at(0)) + " × " + r2(hatch.at(3) - hatch.at(1)) + " m clear on a " + r2(kerb-h) + " kerb in the hall's roof bay between R10 and the wall x 4.25 (no beam cut). It opens INSIDE the attic, " + r2(hatch-edge.north) + " / " + r2(hatch-edge.west) + " m from the roof's edges; the route is the family stair only (V11: an outside ladder in the suite's court, through the owner's suite, onto the gym's parapet roof). Two other places compared (the loggia, the south court). Open: the trimmers (engineer); SBC 501's ladder width (IMC 0.457 m: to verify)", verdict: "PASS (the ladder's and the hatch's geometry; the trimmers and SBC 501's ladder width to verify); WINNER: idea (a shorter route that crosses no private room and arrives inside the guarded zone; its price is a roof opening over the hall)"),
  "F-03": (idea_result: "R-16 (30 Dec 2026, owner): the living's face on the courtyard (y 13.0, between the fins) is ONE glazed composition: a FIXED glazed screen to +3.32 (no door leaf), the edge beam band +3.32 … +3.75 clad with a black glass / black metal spandrel panel (the frames' colour), then the three tall windows of R-15; the screen's mullions stand under the windows' jambs: drawn in the courtyard's south side and in section A–A. R-11 (24 Dec 2026, owner): the south elevation redrawn: the south court's gap 4.70 m (x 4.25–8.95) with the loggia's 3.70 m opening behind it (a 0.50 m step each side), the men's majlis's high window 4.00 m long (x 4.60–8.60) under the court; the kids' roof light does not show (its open leaf below the attic's coping). R-10 (23 Dec 2026, owner): the fins redrawn 0.72 m out from the wall faces and as pilasters 0.195 m proud of the first-floor walls up to the courtyard kerb's coping (+7.65, assumed) in the courtyard's elevations, the two sections and the roof plan; 3.06 m between them. S-3: the four elevations, the courtyard's four inner elevations (with the six fins and the 0.50 m projection) and two sections drawn for the idea in V11's language (render and paint, the main cornice, the band, the plinth, the attic and the low parapet, black steel divided windows from data/windows_idea.csv). Sight lines: the attic hidden from the north boundary (" + str(calc.round(-attic-peek * 1000)) + " mm under the line), the condensers and the tank hidden from every distance; the malqaf head hidden over the main north front, seen above the step from the north-east. FOUND (reported, not changed): the suite passage's wall onto the courtyard has no window (a blank wall 5.1 × 3.4). R-15 (29 Dec 2026, owner): the upper part of the living's north wall (y 13.0), which was not defined, is a SOLID WALL with three tall narrow windows 0.45 × 3.00 (W-F28 … W-F30, +3.75 … +6.75, top-hung) above the glazed doors: drawn in the courtyard's south side and in section A–A. R-14 (28 Dec 2026, owner): the side light W-G15, which crossed the wall line x 2.75, is REMOVED (the family entrance door has a glazed leaf); the free room's south window is 2.00 m wide (x 0.40–2.40): the north and south elevations redrawn", verdict: "PASS (the attic hidden from the north boundary); WINNER: tie (the same language and the same result; one facade item open for the owner)"),
  "F-04": (idea_result: "R-11 (24 Dec 2026, owner): Z8 added: the kids' room's openable roof light " + r2(rl.at(2) - rl.at(0)) + " × " + r2(rl.at(3) - rl.at(1)) + " m on a " + r2(roof-light.kerb-h) + " m kerb with flashing, an insect screen, solar-control glass and a shade, clear of the service zones, the malqaf head, the ladder hatch and the walkways; Z7's two roofs now " + r1(barea(wing-w) + barea(wing-e)) + " m² (the south court 4.70 wide). S-3 (owner: the roof for services only): eight zones with Z8, all equipment inside the attic (a guard ≥ 1.10 m) and off the courtyard's guarded hole: Z1 the hatch, Z2 the AC units " + r1(barea(z-ac)) + " m² over the family living, Z3 the tank " + r1(barea(z-tank)) + " m², Z4 the water heater " + r1(barea(z-heater)) + " m², Z5 the malqaf head with its cooler, Z6 the 1.0 m strip (no-go), Z7 the south wing's two roofs (no-go, nothing on them: V11's set-back guardrail is not needed). " + r1(walk-len) + " m of walkway, five locked gates. No PV zone (the owner's list): " + r1(free-roof) + " m² of the service roof stay free (V11 reserved 30 m²)", verdict: "PASS (every zone closed by guards); WINNER: tie (V11 reserved 30 m² of PV; the idea's roof is simpler: one guarded zone, no equipment on the wing roofs)"),
  "F-05": (idea_result: "R-12 (24 Dec 2026, owner): REDONE: the roof DXF (tools/make_dxf_roof.py now reads this study's roof data) and the 3D roof (3d/build_3d.py) show the idea's roof: the holes, the attic, the hatch, the kids' room's roof light, the malqaf head, the service zones; both run and checked by tools/check_idea.py", verdict: "— (redone in R-12; not scored: a tool's output)"),
)

// ====================================================================================== THE DOCUMENT
#set page(paper: "a4", flipped: true, margin: 9mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 7pt)
#set par(leading: 0.5em)
#text(14pt, weight: "bold", fill: accent)[Group 7 · the roof, the elevations, the sections · V11.0 against the idea (S-3, 23 Dec 2026 · R-10: the fins 0.72 m out, proud to the roof · R-11: the south court 4.70, the kids' roof light)]
#v(1pt)
#text(7.6pt, fill: gray)[Study only: nothing in the design is changed. The owner's decisions: a steel ladder + a roof hatch (maintenance only, no stair room) · the roof for services only · V11's facade language on the idea's form. Every position on the roof is PROPOSED here; V11's own record stays in studies/roof.typ. #score-line.]
#v(3pt)
#grid(columns: (auto, 1fr), gutter: 10pt,
  plan(length: 0.60cm),
  [
    #H[1 · The roof plan (F-01, F-04)]
    - *Roofline (V11's, unchanged):* the main cornice #r2(cornice.h) × #r2(cornice.proj) m at #lv(cornice.z0) … #lv(cornice.z0 + cornice.h) all round, with a drip under its nose; on the north block (y −1.0 … #r2(y-step)) a coped upstand to #lv(coping-top) and the *attic screen* #r2(attic-vis) m above the finish (#lv(attic-top)) set back #r2(setback) m; the south wing (the free room and the gym) a low parapet #r2(parapet-vis) m (#lv(south-top)): the roofline steps #r2(step) m at y #r2(y-step).
    - *Parapets and guards:* the attic is the guard of the whole service roof; the courtyard's hole (#r2(sky-hole.at(2) - sky-hole.at(0)) × #r2(sky-hole.at(3) - sky-hole.at(1)) m on the projection lines x 4.75 / 8.45 and the beams R1 / R2) has a 0.35 kerb and a black steel rail to 1.10 m on all four sides; the south court's north edge is the attic's south wall.
    - *Falls and drains:* 1.5 % screed falls AWAY from the courtyard's hole and from the hatch; #outlets.len() outlets (one per #r1(per-outlet) m²; V11: one per #r1(v11-per-outlet) m²), the downpipes inside in chases (to coordinate with group 4); the 1.0 m strip is the box gutter of the north block; an overflow scupper through each parapet (to size).
    - *The roof over the double-height living and the loggia:* one flat slab 0.22 (x 4.75–8.45 · y 13.0–#r2(y-step)), part of the service roof: no outlet over the void (its water falls to the outlet over the loggia's south-east corner and to the east band).
    - *The courtyard's edges and the projection:* the roof's edge stands on the first-floor projection lines (0.50 m inside the ground floor's walls): a coping with a drip on both sides, nothing falls into the courtyard; under the projection a *drip groove* along each soffit edge (y 7.9–13.0), so rain does not run back to the ground-floor wall and the fins; drips under the band and every sill.
    - *The south court* stays a first-floor terrace (#lv(ff)), open to the sky, under the frame beam R8; *R-11 (owner): #r2(s-court.at(2) - s-court.at(0)) m wide* (x #r2(s-court.at(0))–#r2(s-court.at(2)), on the men's majlis column lines; the wing roofs end on the roof beams R15 / R16): two floor drains and an overflow through the south guard; it is not part of the roof.
    - *The kids' room's roof light (R-11, owner; Z8):* #r2(rl.at(2) - rl.at(0)) × #r2(rl.at(3) - rl.at(1)) m of glass, openable, on a kerb #r2(roof-light.kerb-h) above the finish with flashing; the screed falls away from it on all sides (a cricket on its high side); the slab opening's trimmers: the engineer.
    #v(2pt)
    #zone-table()
    #v(2pt)
    #drain-table()
  ],
)
#pagebreak()
#text(12pt, weight: "bold", fill: accent)[F-01 · V11's roof checks on the idea's roof · F-02 · the ladder and the hatch]
#v(2pt)
#grid(columns: (1.7fr, 1fr), gutter: 10pt,
  [
    #check-table(size: 5.5pt)
    #v(1pt)
    #text(6.2pt)[*F-01: #n-pass PASS · #n-fail FAIL · #n-na not applicable* of V11's #checks.len() checks (the register counts the 14 of V8.2; five were added with the malqaf head in V10.0); the idea's own #own.len() (f: the kids' roof light, R-11): #own.filter(c => c.at(3)).len() PASS. *Winner: #winners.at("F-01")* (the same roofline gives the same result; the north wall 1.0 m nearer the boundary hides the attic a little better up close).]
  ],
  [
    #align(center, ladder-detail(length: 0.8cm))
    #v(1pt)
    #align(center, rooflight-detail(length: 1.55cm))
    #v(1pt)
    #set text(6pt)
    *F-02 · where the ladder stands.* The owner's decision is a steel ladder under a roof hatch. Three places were tried on the plans (route · where it arrives · does it fit · price):
    #for p in positions [- #p.at(0): #p.at(1); arrives #p.at(2); #p.at(3); #p.at(4).]
    *Verdict: position A.* V11 reached the roof by an outside ladder in the suite's court (through the owner's suite), landing on the gym's 0.70 m parapet roof behind a set-back guardrail. The idea's ladder is one metre from the family stair's top, crosses no private room, and its hatch opens inside the attic: no guardrail, no pad and no gate on the wing roofs. Its price is a roof opening over the hall (a kerb, an insulated lid, trimmers) and the hatch's size as the limit for spare parts. *Winner: #winners.at("F-02").*
  ],
)
#pagebreak()
#text(12pt, weight: "bold", fill: accent)[F-03 · the four elevations · V11's language on the idea's form (detail design later) · windows from data/windows\_idea.csv (heights assumed by type)]
#v(2pt)
#grid(columns: (auto, auto), column-gutter: 16pt, row-gutter: 6pt,
  elev("N", length: 0.52cm), elev("S", length: 0.52cm),
  elev("E", length: 0.43cm), elev("W", length: 0.43cm),
)
#v(2pt)
#text(6.6pt)[Render and paint in a light sand tone (no stone outside since V10.0), the plinth to #lv(plinth), the thin band at the first-floor slab (#r2(band.h) m, projecting #r2(band.proj)), the main cornice (#r2(cornice.h) m, projecting #r2(cornice.proj)), the attic set back behind it, the low parapet on the south wing, black steel divided windows, walnut doors, the malqaf head (#lv(tower-top)) as the house's symbol. *What is new against V11:* the east wall is one straight plane on x 14.3 from the step to the south (V11: x 13.311), the north front is 1.0 m further north with the step 5.30 m behind it, and the south front has the open first-floor court between the free room and the gym. Arched heads, the door canopies and the garden walls are detail design.]
#pagebreak()
#text(12pt, weight: "bold", fill: accent)[F-03 · the courtyard's four inner elevations (the six fins, the 0.50 m projection) · the two sections · the sight lines]
#v(2pt)
#grid(columns: (auto, auto, auto, auto), column-gutter: 14pt, align: bottom,
  court-elev("E", length: 0.36cm), court-elev("W", length: 0.36cm), court-elev("S", length: 0.36cm), court-elev("N", length: 0.36cm),
)
#v(3pt)
#grid(columns: (auto, auto), column-gutter: 12pt, align: bottom,
  sec-ns(length: 0.38cm), sec-ew(length: 0.46cm),
)
#v(2pt)
#grid(columns: (1fr, 1.25fr), gutter: 10pt,
  [
    #observer-table(size: 5.8pt)
    #text(6.2pt, fill: gray)[Angles above the horizon from an eye 1.6 m above the ground (#lv(eye)). The attic's coping lies #calc.round(-attic-peek * 1000) mm under the line from the north boundary over the cornice's coping; from further away it shows as a low set-back wall, as in V11. The equipment (≤ #lv(cond-top)) is below the attic's coping from every distance.]
  ],
  [
    #finding-table(size: 5.6pt)
  ],
)
#pagebreak()
#text(12pt, weight: "bold", fill: accent)[Group 7 · the register rows, the winners, what is to verify]
#v(2pt)
#tbl((auto, 2.4fr, 1.2fr, auto), ([Id], [The idea's result], [Verdict], [Winner]), ("F-01", "F-02", "F-03", "F-04", "F-05").map(k => ([*#k*], register-rows.at(k).idea_result, register-rows.at(k).verdict, [*#winners.at(k, default: "—")*])), size: 6.4pt)
#v(3pt)
#grid(columns: (1.3fr, 1fr), gutter: 12pt,
  [
    #H[To verify (never taken as settled)]
    #set text(6.6pt)
    #for t in to-verify [- #t]
    #text(6.2pt, fill: gray)[(b) = the figure read only in the base model code (IBC / IMC / IPC 2015), from memory in this study: the SBC number and value are to verify, as in the group 4 study's legend. No SBC clause was opened for this group.]
  ],
  [
    #H[The score]
    #text(7pt)[#score-line. \ F-01 tie · F-02 idea · F-03 tie · F-04 tie · F-05 redone in R-12 (not scored).]
    #v(2pt)
    #H[What the roofline settles in other groups]
    #text(6.4pt)[#for c in consequences [- #c]]
    #v(2pt)
    #H[الخلاصة]

    #set text(lang: "ar", dir: rtl, font: ("Segoe UI", "Arial"), size: 7.2pt)
    السطح للخدمات فقط حسب قرار المالك: وحدات التكييف فوق جلسة العائلة، الخزان والسخان فوق حمام الجناح، ورأس الملقف مع مبرّده فوق عموده. الصعود بسلّم حديدي ثابت تحت فتحة سطح في نهاية صالة الدور الأول الشمالية بجانب وصول الدرج، فيصل عامل الصيانة إلى داخل حاجز السطح مباشرة دون المرور بغرفة خاصة. خط السطح كما في V11: كورنيش رئيسي، حاجز سطح مرتدّ مترًا واحدًا بارتفاع 1.38 م على الكتلة الشمالية، ودروة 0.70 م على الجناح الجنوبي بلا معدات. فحوص V11 كلها ناجحة على سطح الفكرة عدا فحص الألواح الشمسية غير المنطبق. رُسمت الواجهات الأربع وواجهات الفناء الداخلية والمقطعان. وُجدت ثلاث ملاحظات للواجهات دون تغيير: جدار ممر الجناح على الفناء بلا نافذة، والجزء العلوي من جدار الصالة الشمالي غير محدد، ونافذة الدرج الجانبية تتقاطع مع خط الجدار. النتيجة: الفكرة 1 · V11 0 · تعادل 3.
  ],
)
// ---------- page 6 · the idea's window schedule (data/windows_idea.csv, written by tools/window_schedule.py) ----------
#let WS = csv("../data/windows_idea.csv", row-type: dictionary)
#let ws-sum(k) = WS.map(r => float(r.at(k))).sum()
#let window-table(size: 5.5pt) = tbl((auto, auto, 1fr, 1fr, auto, auto, auto, auto, auto, auto, 1.1fr, auto, auto, auto, auto, 2.4fr),
  ([Id], [Floor], [Room], [Faces], [From x · y], [To x · y], [Width], [Sill], [Head], [Height], [Type], [Openable], [Glass m²], [Open m²], [Escape], [Basis of the height (assumed by type)]),
  WS.map(r => ([*#r.id*], [#r.floor], [#r.room], [#r.faces], [#r.x0 · #r.y0], [#r.x1 · #r.y1], [#f2(float(r.width))], [#f2(float(r.sill))], [#f2(float(r.head))], [#f2(float(r.height))], [#r.type], [#r.openable], [#f2(float(r.glass_m2))], [#f2(float(r.open_m2))], [#if r.escape != "" { text(fill: accent, weight: "bold", r.escape) }], [#r.basis])), size: size)
#pagebreak()
#H[The idea's window schedule · #WS.len() windows · glass #f2(ws-sum("glass_m2")) m², openable #f2(ws-sum("open_m2")) m²]
#v(1pt)
#text(6.4pt, fill: luma(90))[data/windows\_idea.csv, written by tools/window\_schedule.py from the plans (the positions and the widths are the plans'; CSV frame, wall centre lines, metres). *Every sill, head and height is ASSUMED by the window's type* (V11's defaults and its escape window): to confirm with the facades. E-03 (studies/g3\_escape.typ) and R-11 (studies/g6\_rooms.typ) read this file; the elevations above draw it.]
#v(2pt)
#window-table(size: 5.2pt)
#metadata(register-rows) <register-rows>
#metadata((group7: score, winners: winners, line: score-line, fails: fail-ids)) <scores>

// ---------- R-12 (24 Dec 2026): data for tools/make_dxf_roof.py (typst query studies/g7_roof.typ "<roof-data>") · the IDEA's roof · CSV frame · no page ----------
#let box-pts(b) = ((b.at(0), b.at(1)), (b.at(2), b.at(1)), (b.at(2), b.at(3)), (b.at(0), b.at(3)))
#metadata((
  outline: outline, block-n: block-n, attic: attic, y-step: y-step,
  holes: (("the courtyard's sky (open)", box-pts(sky-hole)), ("the south court (open first-floor terrace over the men's majlis)", box-pts(s-court))).map(((n, P)) => (name: n, pts: P)),
  roofs: (("roof over the double-height living", box-pts(void-roof)), ("roof over the loggia", box-pts(loggia-roof)), ("the free room's roof (south wing, west)", box-pts(wing-w)), ("the gym's roof (south wing, east)", box-pts(wing-e))).map(((n, P)) => (name: n, pts: P)),
  tower: box-pts(tower), tower-out: box-pts(tower-out), shaft: box-pts(shaft),
  hatch: box-pts(hatch), kerb: box-pts(kerb), ladder: (stiles: lad.stiles, rung-y: lad.rung-y),
  roof-light: (glass: box-pts(rl), kerb: box-pts(rl-kerb)),
  zones: equip.map(((n, b)) => (name: n, pts: box-pts(b), area: barea(b))),
  walkways: walk, gates: gates.enumerate().map(((i, g)) => (at: g.at(0), name: "G" + str(i + 1))),
  outlets: outlets.map(o => (x: o.at(0), y: o.at(1), zone: o.at(2))),
  fins: fins.map(f => (id: f.id, box: f.ff-box)),
  levels: (roof: roof, roof-fin: roof-fin, attic-top: attic-top, coping: coping-top, south: south-top, malqaf: tower-top, cornice: (cornice.z0, cornice.z0 + cornice.h), setback: setback, kerb: roof-fin + kerb-h, light: rl-top, rail: rail-h),
)) <roof-data>
