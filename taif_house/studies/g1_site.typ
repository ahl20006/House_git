// g1_site.typ · Taif / Palm House · V11-idea · GROUP 1 · SITE & SETBACK (3 Dec 2026, branch idea-ne-corner) · CHECK and REPORT only, NO design change (compile THIS file; presentation.typ imports the tables)
// The group-1 rows of data/study_register.csv redone on the idea design with V11's method and thresholds: the set-out test (studies/setout.typ's method: the OUTER faces, every face sampled at 5 cm;
// reading A to the deed setback line env, the M line excluded; reading B to the lane wall AS BUILT = the model's lane line less 0.62 m, less the 2.0 m rule; V11's rules: ≥ 0.50 m spare from the deed line
// (setout.typ) and ≥ 0.40 m from the wall as built (the owner, shift_south.typ)), the envelope asserts, the site and services plan (19 checks, compiled on the idea), the palms; the setback on EVERY side,
// the fixes for the FAIL (not applied) and the maximum envelope WITHOUT projection. V11's outline is the record of 17 Nov 2026 (13.311 × 24, the step x 11.275 / y 3.2); the idea's comes from design_gf.typ.
#import "@preview/cetz:0.4.2"
#import "../base.typ": land, env, drv, lane, nwall, south, T1, T2, north, dist, seg-dist, edges, sample, inside, D, R
#import "../design_gf.typ": shift, outline-csv-gf-floor, place

// ---------- the two outlines (CSV, wall centre lines) and their OUTER faces (+0.125) in the design frame ----------
#let v11-csv = ((0, 0), (11.275, 0), (11.275, 3.2), (13.311, 3.2), (13.311, 24.0), (0, 24.0))
#let idea-csv = outline-csv-gf-floor
#let faces(csv) = {   // a rectilinear outline with one re-entrant step: every corner pushed 0.125 outwards
  let n = csv.len()
  let cx = csv.map(p => p.at(0)).sum() / n; let cy = csv.map(p => p.at(1)).sum() / n
  csv.enumerate().map(((i, p)) => {
    let (x, y) = p
    let prev = csv.at(calc.rem(i + n - 1, n)); let next = csv.at(calc.rem(i + 1, n))
    let reentrant = (x > prev.at(0) or x > next.at(0)) and (y > prev.at(1) or y > next.at(1)) and x < cx and y < cy   // the step's inner corner
    let sx = if reentrant or x < cx { -0.125 } else { 0.125 }
    let sy = if reentrant or y < cy { -0.125 } else { 0.125 }
    place((x + sx, y + sy))
  })
}
#let unplace(p) = (p.at(0) - shift.at(0), p.at(1) - shift.at(1))

// ---------- the two readings (presentation.typ / setout.typ method) ----------
#let env-e = edges(env)
#let north-i = (1, 2, 3); #let lane-i = (4, 5, 6, 7, 8, 9); #let south-i = (10,)   // env's edges: 0 = the M line (no setback), 1–3 the north street side, 4–9 the lane side, 10 the south line
#let deed(p, idx) = calc.min(..idx.map(i => seg-dist(p, ..env-e.at(i))))
#let built-lane(p) = calc.min(..range(lane.len() - 1).map(i => seg-dist(p, lane.at(i), lane.at(i + 1)))) - 0.62 - 2.0
#let built-north(p) = seg-dist(p, ..nwall) - 2.0   // the north street wall of the model: no field calibration (the 0.62 is the lane's), 2.0 m assumed
#let tightest(pts, f) = { let best = pts.sorted(key: f).first(); (f(best), best) }
#let readings(csv) = {
  let F = faces(csv); let pts = sample(F, step: 0.05)
  let n = tightest(pts, p => deed(p, north-i)); let nb = tightest(pts, p => built-north(p))
  let l = tightest(pts, p => deed(p, lane-i)); let lb = tightest(pts, p => built-lane(p))
  let s = tightest(pts, p => deed(p, south-i))
  (faces: F, north: n, north-b: nb, lane: l, lane-b: lb, south: s, west: calc.min(..F.map(p => p.at(0))), inside: pts.all(p => inside(p, env)),
   palms: (T1, T2).map(T => calc.min(..edges(F).map(e => seg-dist(T, ..e))) - 0.265),
   corners: F.map(c => (c, deed(c, north-i + lane-i + south-i), built-lane(c), built-north(c))))
}
#let V = readings(v11-csv)
#let I = readings(idea-csv)
#let deed-rule = 0.50; #let built-rule = 0.40
#let f2(v) = { let r = calc.round(v, digits: 2); let s = str(r); if not s.contains(".") { s + ".00" } else if s.split(".").at(1).len() == 1 { s + "0" } else { s } }
#let pt(p) = { let q = unplace(p); [(#f2(q.at(0)), #f2(q.at(1)))] }
#let accent = rgb("#2f6b4f"); #let red = rgb("#b5452f"); #let amber = rgb("#c25b00")
#let verdict(ok) = if ok { text(fill: accent, weight: "bold")[PASS] } else { text(fill: red, weight: "bold")[FAIL] }
#let pass-deed(r) = r.lane.at(0) >= deed-rule - 1e-9 and r.north.at(0) >= deed-rule - 1e-9 and r.south.at(0) >= deed-rule - 1e-9 and r.inside
#let pass-built(r) = r.lane-b.at(0) >= built-rule - 1e-9

// ---------- the fixes for the lane FAIL (scanned, not applied) ----------
#let yN = idea-csv.first().at(1)   // the idea's north wall (N-1: −1.0)
#let east-fix = (14.3, 14.2, 14.15, 14.1, 14.0).map(xe => { let r = readings(((0, yN), (10.775, yN), (10.775, 4.3), (xe, 4.3), (xe, 24.25), (0, 24.25))); (xe, r.lane-b.at(0), r.lane.at(0), (14.3 - xe) * (24.25 - 3.975)) })
#let step-fix = (3.975, 4.3, 4.5).map(ys => { let r = readings(((0, yN), (10.775, yN), (10.775, ys), (14.3, ys), (14.3, 24.25), (0, 24.25))); (ys, r.lane-b.at(0), r.lane.at(0), (ys - 3.975) * (14.3 - 10.775)) })
#let first-pass(rows) = rows.find(r => r.at(1) >= built-rule - 1e-9)

// ---------- the maximum envelope without projection ----------
#let north-max = (0.25, 0.5, 1.0, 1.5).map(dn => { let r = readings(((0, yN - dn), (10.775, yN - dn), (10.775, 4.3), (14.3, 4.3), (14.3, 24.25), (0, 24.25))); (dn, r.north.at(0), r.north-b.at(0), r.inside, dn * 10.775) })   // N-2: with the step wall at y 4.3 · N-1: beyond the north wall as it is now (y −1.0)
#let notch = (4.3, 3.975, 3.5, 3.2, 0.0).map(ys => { let r = readings(if ys > 0 { ((0, yN), (10.775, yN), (10.775, ys), (14.3, ys), (14.3, 24.25), (0, 24.25)) } else { ((0, yN), (14.3, yN), (14.3, 24.25), (0, 24.25)) }); (ys, r.lane.at(0), r.lane-b.at(0), r.inside, (4.3 - ys) * (14.3 - 10.775)) })
#let south-max = (0.25, 0.95, 2.0, 3.5).map(ds => { let r = readings(((0, yN), (10.775, yN), (10.775, 4.3), (14.3, 4.3), (14.3, 24.25 + ds), (0, 24.25 + ds))); (ds, r.south.at(0), r.inside, r.palms, ds * 14.3, ds * (4.25 + 5.35)) })   // R-1 (6 Dec 2026): beyond the south wall as it is now (y 24.25)
#let soak-s-gap = 3.95   // R-1 (6 Dec 2026): the south wall 0.25 m south (y 24.25) and the south soakaway 0.45 m south (studies/site_plan.typ: (2.8, 36.5)): 3.95 m from the south wall, rule ≥ 3.5 m; 1.01 m inside the deed line (rule ≥ 1.0: at 0.50 m it would be 0.96) · before: 3.75 m (17 Nov 2026)
#let car-clear = 0.99    // N-1: the car test's clearance to the house's north wall after the +1.0 m (site_plan check 1, rule ≥ 0.5; was 1.99)

// ---------- tables (the presentation passes its own size) ----------
#let tbl(cols, head, rows, size: 6.5pt) = table(columns: cols, inset: 2.6pt, stroke: 0.3pt + luma(180), fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f3f1ea") },
  ..head.map(c => text(size + 0.3pt, weight: "bold", fill: accent, c)), ..rows.map(r => r.map(c => text(size, c))).flatten())
#let study-table(size: 6.5pt) = tbl((auto, 1.4fr, 1.2fr, 1.2fr, auto, auto), ([Id], [Study / check · the same criterion as V11], [V11.0], [Idea], [PASS / FAIL], [Winner]), (
  ([S-02], [Set-out test (setout.typ's method): the tightest outer-face point, reading A ≥ #f2(deed-rule) m from the deed line, reading B ≥ #f2(built-rule) m from the lane wall as built], [A #f2(V.lane.at(0)) m · B #f2(V.lane-b.at(0)) m at #pt(V.lane-b.at(1)) (the north wall's end B2) · OK], [A #f2(I.lane.at(0)) m · B #f2(I.lane-b.at(0)) m at #pt(I.lane-b.at(1)) (the step's east corner) · #if pass-built(I) [A OK, B OK (N-2: the step wall y 4.30)] else [A OK, B below the rule]], [A #verdict(pass-deed(I)) · B #verdict(pass-built(I))], [#if pass-built(I) [tie (both pass; V11 by 0.15 m deed)] else [V11]]),
  ([S-03], [Envelope asserts in the plans: no outer face crosses the envelope; the west face to the M line], [inside; 0.785 m to the M line], [inside: #if I.inside [yes] else [NO]; #f2(I.west) m to the M line], [#verdict(I.inside)], [tie]),
  ([S-04], [Site and services plan (studies/site_plan.typ, 19 checks compiled on each design): the car test ≥ 0.5 m, the soakaways ≥ 5 / 3.5 m, the gas cabinet, the paths, the tanks, the septic, the fire vehicle, the grill ≥ 3 m from the palms …], [19 / 19 passed], [*S-3 (23 Dec 2026): the site plan redrawn for the idea and re-checked on its real openings: 18 / 19.* Check 15 (the outdoor kitchen) FAILS: the counter is 4.71 m from the service door (now on the step wall; ≤ 2) and stands in front of the maid room's escape casement, its strip to the screen 0.75 m (≥ 1.0); the grill 2.20 m from the kitchen's east window and 2.28 m from the hood outlet (≥ 3), 9.5 m from the malqaf's shaft (≥ 10). The manhole placed: 3.17 m from the LPG cabinet (≥ 3). The other 18 pass (the car test 0.99 m; the south soakaway #f2(soak-s-gap) m from the south wall). Smallest fix, not applied: the counter to the step wall beside the service door, the grill 0.85 m east], [#verdict(false)], [V11]),   // S-3 (23 Dec 2026): the earlier '19 / 19 passed' was run on V11's openings and yard; studies/site_plan.typ now reads the idea's
  ([S-12], [Palms P1 / P2 to the outer walls (trunk face; no threshold, the palms kept; the grill ≥ 3 m from them)], [#f2(V.palms.at(0)) / #f2(V.palms.at(1)) m], [#f2(I.palms.at(0)) / #f2(I.palms.at(1)) m (the east wall 1.0 m nearer)], [— (reported)], [V11]),
  ([S-05], [CARRY OVER · the site baseline v2 (base.typ asserts its literals against data/site_v2.csv)], [holds], [holds: the asserts pass on every compile], [#verdict(true)], [tie]),
  ([S-13], [CARRY OVER · the existing buildings, tanks and septic from the owner's answers (approximate, the survey has the last word)], [placed], [placed, unchanged (the site plan compiles on the idea)], [#verdict(true)], [tie]),
  ([S-01 … S-11], [HISTORY ONLY · the site option, the rotation, the shifts south, the placement steps, the cut wall, the corner and the step studies: their decisions are built into the shift (#f2(shift.at(0)), #f2(shift.at(1))) and the step; not redone], [—], [—], [—], [—]),
), size: size)
#let side-table(size: 6.5pt) = tbl((auto, 1fr, 1fr, 1fr, 1fr), ([Side · reading], [V11.0 tightest], [V11 at (CSV)], [Idea tightest], [Idea at (CSV)]), (
  ([North · A deed line (env edges 1–3)], [#f2(V.north.at(0)) m], [#pt(V.north.at(1))], [#f2(I.north.at(0)) m], [#pt(I.north.at(1))]),
  ([North · B 2.0 m from the north street wall (model line, uncalibrated)], [#f2(V.north-b.at(0)) m], [#pt(V.north-b.at(1))], [#f2(I.north-b.at(0)) m], [#pt(I.north-b.at(1))]),
  ([East / lane · A deed line (env edges 4–9)], [#f2(V.lane.at(0)) m], [#pt(V.lane.at(1))], [#text(fill: amber, weight: "bold")[#f2(I.lane.at(0)) m]], [#pt(I.lane.at(1))]),
  ([East / lane · B 2.0 m from the lane wall as built (−0.62)], [#f2(V.lane-b.at(0)) m], [#pt(V.lane-b.at(1))], [#text(fill: red, weight: "bold")[#f2(I.lane-b.at(0)) m]], [#pt(I.lane-b.at(1))]),
  ([South · A the south line (env edge 10; no wall: one reading)], [#f2(V.south.at(0)) m], [#pt(V.south.at(1))], [#f2(I.south.at(0)) m], [#pt(I.south.at(1))]),
  ([West · the M line (no setback: the gate's line)], [#f2(V.west) m], [the west face], [#f2(I.west) m], [the west face]),
), size: size)
#let corner-table(size: 6.5pt) = tbl((auto, auto, auto, auto, auto, auto, auto, auto), ([Corner (outer face, CSV)], [V11 · A deed], [V11 · B lane], [V11 · B north], [Idea corner], [Idea · A deed], [Idea · B lane], [Idea · B north]),
  range(6).map(i => { let (vc, vd, vl, vn) = V.corners.at(i); let (ic, id, il, inn) = I.corners.at(i); ([#pt(vc)], [#f2(vd)], [#f2(vl)], [#f2(vn)], [#pt(ic)], [#f2(id)], [#if il < built-rule { text(fill: red, weight: "bold")[#f2(il)] } else [#f2(il)]], [#f2(inn)]) }), size: size)
#let fix-table(size: 6.5pt) = tbl((1.6fr, auto, auto, auto, auto), ([The lane fix: N-2 APPLIED (b) the step wall y 4.30; the alternatives kept for the record (the corner (14.3, 4.3))], [B as built], [A deed], [Cost m² / floor], [Both floors]), (
  ..east-fix.map(((xe, b, d, c)) => ([(a) the east wall x 14.3 → #f2(xe) (the whole wall y 4.3–24; with the step at y 4.3)], [#if b >= built-rule - 1e-9 { text(fill: accent, weight: "bold")[#f2(b)] } else [#f2(b)]], [#f2(d)], [#f2(c)], [#f2(2 * c)])),
  ..step-fix.map(((ys, b, d, c)) => ([(b) the step wall y 3.975 → #f2(ys)#if ys == 4.3 [ (N-2: APPLIED)] (the notch deeper)], [#if b >= built-rule - 1e-9 { text(fill: accent, weight: "bold")[#f2(b)] } else [#f2(b)]], [#f2(d)], [#f2(c)], [#f2(2 * c)])),
  ([(c) the survey: the 0.62 m is one field reading (row 25 of SITE_SETOUT.md, a 2 cm cushion); if the wall as built stands 0.50 m inside the deed line instead, B = #f2(I.lane-b.at(0) + 0.12) m], [#f2(I.lane-b.at(0) + 0.12)], [#f2(I.lane.at(0))], [0.00], [0.00]),
), size: size)
#let env-table(size: 6.5pt) = tbl((1.5fr, auto, auto, auto, auto, 1.5fr), ([Maximum envelope without projection (each side alone)], [A deed], [B as built], [Inside], [Gain m² / floor · both], [What it needs confirming]), (
  ..north-max.map(((dn, d, b, ins, g)) => ([North (OP-03): the north wall x 0–10.775 moved a further #f2(dn) m north (N-1 applied the first 1.0 m)], [#f2(d)], [#f2(b)], [#if ins [yes] else [no]], [#f2(g) · #f2(2 * g)], [the car test's clearance #f2(car-clear) − #f2(dn) = #f2(car-clear - dn) m (≥ 0.5: #if car-clear - dn >= 0.5 [OK] else [FAIL]); the parking bay 1.98 − #f2(dn) m off the wall (≥ 0.4); the north street wall as built (no field reading yet)])),
  ..notch.map(((ys, d, b, ins, g)) => ([North-east notch (OP-01 / OP-07): the step wall y 4.3 → #f2(ys)#if ys == 0 [ (the full rectangle)]#if ys == 4.3 [ (as built now, N-2)]], [#if d < deed-rule { text(fill: red)[#f2(d)] } else [#f2(d)]], [#if b < built-rule { text(fill: red)[#f2(b)] } else [#f2(b)]], [#if ins [yes] else [no]], [#f2(g) · #f2(2 * g)], [#if b >= built-rule - 1e-9 [passes both] else if d >= deed-rule - 1e-9 [passes the deed reading only: the municipality's line (deed vs the wall as built) decides] else if ins [inside the envelope but below the 0.50 m spare] else [OUTSIDE the deed setback line]])),
  ..south-max.map(((ds, d, ins, p, g, gb)) => ([South (OP-04): the south wall y 24.25 → #f2(24.25 + ds) (R-1 applied the first 0.25 m; the full width; the two side bands only: #f2(gb) · #f2(2 * gb) m²)], [#f2(d)], [—], [#if ins [yes] else [no]], [#f2(g) · #f2(2 * g)], [the south soakaway #f2(soak-s-gap) − #f2(ds) = #f2(soak-s-gap - ds) m from the wall (≥ 3.5: #if soak-s-gap - ds >= 3.5 [OK] else [move the soakaway]); the garden 6.84 − #f2(ds) m deep at the south-west; the palms #f2(p.at(0)) / #f2(p.at(1)) m (east of the house, unaffected)])),
  ([West: the M line (the gate's line, the driveway beyond)], [—], [—], [—], [0], [none: the west face is 0.785 m from the M line by design]),
), size: size)

// ---------- the setback diagram (design frame, north up) ----------
#let diagram(length: 0.5cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let q(p) = (p.at(0), -p.at(1))
  let poly(pts, ..a) = line(..pts.map(q), close: true, ..a)
  poly(land, fill: rgb("#f3f0e6"), stroke: 0.5pt + luma(150))
  poly(env, fill: rgb("#e3f0dd"), stroke: (paint: accent, thickness: 0.8pt, dash: "dashed"))
  line(..lane.map(q), stroke: 1.6pt + rgb("#8a5a2b")); content(q((23.5, 23.0)), text(5.5pt, fill: rgb("#8a5a2b"))[lane wall (model line; as built −0.62)])
  line(..nwall.map(q), stroke: 1.6pt + rgb("#8a5a2b")); content(q((3.0, -1.6)), text(5.5pt, fill: rgb("#8a5a2b"))[north street wall])
  line(q((0, 0)), q((0, 38.86)), stroke: 1pt + rgb("#2f5f8a")); content(q((-0.6, 19)), angle: 90deg, text(5.5pt, fill: rgb("#2f5f8a"))[M line (the gate's line) · no setback])
  poly(V.faces, stroke: (paint: luma(90), thickness: 0.9pt, dash: "dashed"))
  poly(I.faces, fill: rgb("#f6e3c0").transparentize(40%), stroke: 1.4pt + rgb("#3d4a45"))
  content(q((7.5, 19.0)), text(6.5pt, weight: "bold")[IDEA 14.3 × 25 (solid; N-1 / N-2)\ V11.0 13.311 × 24 (dashed)])
  let mark(r, col, dy) = {
    let (lb, lp) = r.lane-b; let (ld, ldp) = r.lane
    circle(q(lp), radius: 0.18, fill: col, stroke: none)
    content(q((lp.at(0) + 0.5, lp.at(1) + dy)), anchor: "west", text(5.8pt, fill: col, weight: "bold")[A #f2(ld) · B #f2(lb) m])
  }
  mark(V, luma(90), -0.3); mark(I, red, 0.9)
  let (nd, np) = I.north; circle(q(np), radius: 0.18, fill: accent, stroke: none); content(q((np.at(0) + 0.3, np.at(1) - 0.7)), anchor: "west", text(5.8pt, fill: accent)[north A #f2(nd) · B #f2(I.north-b.at(0)) m])
  let (sd, sp) = I.south; circle(q(sp), radius: 0.18, fill: accent, stroke: none); content(q((sp.at(0) - 0.3, sp.at(1) + 0.8)), anchor: "east", text(5.8pt, fill: accent)[south A #f2(sd) m])
  for (T, n) in ((T1, "P1"), (T2, "P2")) { circle(q(T), radius: 0.265, fill: rgb("#8fb37a"), stroke: 0.4pt + accent); content(q((T.at(0) + 0.6, T.at(1))), anchor: "west", text(5.5pt, fill: accent)[#n]) }
  line(q((16.0, 36.5)), q((16.0 + 5 * north.at(0), 36.5 - 5 * north.at(1))), stroke: 0.8pt + accent, mark: (end: "stealth", fill: accent)); content(q((16.0 + 5.6 * north.at(0), 36.5 - 5.6 * north.at(1))), text(6pt, fill: accent)[N])
  line(q((1, 40.5)), q((6, 40.5)), stroke: 1pt); content(q((3.5, 41.3)), text(6pt)[5 m])
})

// ================= PAGE (the study's own sheet) =================
#set page(paper: "a3", flipped: true, margin: 10mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 7pt)
#text(16pt, weight: "bold", fill: accent)[Group 1 · site & setback · V11.0 against the idea (3 Dec 2026; re-run after N-1 (the north wall y −1.0), N-2 (the step wall y 4.30) and R-1 (6 Dec 2026: the south wall y 24.25, south A #f2(I.south.at(0)) m; the south soakaway #f2(soak-s-gap) m from the wall))]
#h(8pt) #text(8pt, fill: gray)[Taif / Palm House · branch idea-ne-corner · CHECK and REPORT only, no design change · the same method and thresholds as V11 (setout.typ, presentation.typ, site_plan.typ) · readings from the OUTER faces (+0.125), every face sampled at 5 cm · A = the deed setback line (≥ #f2(deed-rule) m spare), B = 2.0 m from the lane wall as built (the model's lane line − 0.62 m; ≥ #f2(built-rule) m)]
#v(4pt)
#grid(columns: (1.05fr, 1.5fr), column-gutter: 12pt,
  [
    #diagram(length: 0.5cm)
    #v(4pt)
    #text(9pt, weight: "bold", fill: accent)[The six corners, both readings]
    #v(2pt)
    #corner-table(size: 5.8pt)
  ],
  [
    #text(9pt, weight: "bold", fill: accent)[Study by study (the group-1 rows of the register)]
    #v(2pt)
    #study-table(size: 6pt)
    #v(4pt)
    #text(9pt, weight: "bold", fill: accent)[The setback on every side, both readings]
    #v(2pt)
    #side-table(size: 6pt)
    #v(4pt)
    #text(9pt, weight: "bold", fill: accent)[The fixes for the lane FAIL (reported, not applied)]
    #v(2pt)
    #fix-table(size: 6pt)
  ],
)
#v(4pt)
#text(9pt, weight: "bold", fill: accent)[The maximum envelope without projection]
#v(2pt)
#env-table(size: 6pt)
