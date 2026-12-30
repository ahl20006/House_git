// r8_fins.typ · Taif / Palm House · V11-idea · R-8 (22 Dec 2026, the owner's three decisions): (1) six FIN COLUMNS under the 50 cm projection, (2) the suite bath and dressing enlarged (R-7's option 1), (3) the laundry on N-3a option A with an OPEN opening.
// What this sheet holds: the six fins (READ from studies/structure.typ), the CLASH CHECK of every ground-floor door (READ from studies/g3_escape.typ), window and bench (literal copies of presentation.typ's lists: presentation.typ asserts they agree)
// and of the first-floor doors and windows (READ from studies/ff_family.typ) against the fins and the continued columns, the suite's rooms, the laundry, and the structure's numbers (READ from studies/g2_structure.typ).
// R-8: a clash was REPORTED with its smallest fix, nothing moved (the owner's rule). R-9 (22 Dec 2026, the owner's decision): the seven smallest fixes are APPLIED exactly as proposed (the glass between the fins, the bench arms, two openings, one first-floor window); the check below is re-run on the fixed drawings and the table records what was done.
#import "@preview/cetz:0.4.2"
#import "structure.typ": fins, fin, columns, fin-face, fin-clear, added, col-floors, no-column, shear-walls, sw-dir
#import "ff_family.typ" as fam
#import "g2_structure.typ" as g2
#import "g3_escape.typ" as g3
#import "g4_services.typ" as g4
#import "g5_environment.typ" as g5
#import "r7_projection.typ": clear-wd, room, ax, wd

#let accent = rgb("#2f6b4f"); #let red = rgb("#b5452f"); #let amber = rgb("#c25b00"); #let blue = rgb("#1f4e79"); #let ink = rgb("#3d4a45")
#let f2(v) = { let r = calc.round(v, digits: 2); let s = str(r); if not s.contains(".") { s + ".00" } else if s.split(".").at(1).len() == 1 { s + "0" } else { s } }
#let f3(v) = { let s = str(calc.round(v, digits: 3)); if s.contains(".") { s } else { s + ".0" } }
#let f1(v) = { let s = str(calc.round(v, digits: 1)); if s.contains(".") { s } else { s + ".0" } }
#let tbl(cols, head, rows, size: 6.5pt) = table(columns: cols, inset: 2.6pt, stroke: 0.3pt + luma(180), fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f3f1ea") },
  ..head.map(c => text(size + 0.3pt, weight: "bold", fill: accent, c)), ..rows.map(r => r.map(c => text(size, c))).flatten())
#let EPS = 1e-4

// ---------- 1 · the six fins ----------
#let fin-note = (
  "F-W1": "the north liwan's open edge, west end",
  "F-E1": "the north liwan's open edge, east end",
  "F-W2": "the courtyard / living glass line, west end",
  "F-E2": "the courtyard / living glass line, east end",
  "F-W3": "the back liwan's edge, west end",
  "F-E3": "the back liwan's edge, east end: REPLACES the column C37",
)
#let fin-table(size: 6.5pt) = tbl((auto, auto, auto, auto, auto, 1fr), ([Fin], [Joined to the wall], [At y], [In plan: x · y (m)], [Size (along y × out from the wall)], [Where]),
  fins.map(c => ([*#c.id*], [x #f2(c.wall-x) (#if c.x < 6.6 [west] else [east])], [#f2(c.y)], [#f3(c.box.at(0))–#f3(c.box.at(2)) · #f2(c.box.at(1))–#f2(c.box.at(3))], [#f2(fin.t) × #f2(fin.l)], [#fin-note.at(c.id)])), size: size)
#let fin-text = [*R-10 (23 Dec 2026, the owner's decision): each fin stands #f2(fin.l) m out from the ground-floor wall's face* (was ≈ 0.53), #f2(fin.t) thick: the west faces on *x #f2(fin-face.w)*, the east faces on *x #f2(fin-face.e)*, *#f2(fin-clear) m clear between them* (was 3.45). The fin is cast with the ground-floor wall, NO gap. Its face is now #f3(fin.ff-proud) m PROUD of the first-floor wall's face (x 4.875 west, x 8.325 east) and *continues proud, the same section, to the roof*: a pilaster #f2(fin.t) × #f3(fin.ff-proud) on both floors, one straight face from the ground to the roof (its top drawn at the courtyard kerb's coping, #f2(fin.top): ASSUMED; inside the living, the roof's soffit). The structural column stays ≈ 0.25 × 0.30 INSIDE the first-floor wall on x 4.75 / x 8.45 as before. At y 19.25 (the back liwan's solid south wall) there is no fin: the columns C40 / C41 stand inside that wall.]

// ---------- 2 · the clash check ----------
// a ground-floor fin's box, and the continued column's box at the first floor (inside the wall on x 4.75 / 8.45: 0.25 across, 0.30 along y)
#let gf-boxes = fins.map(c => (c.id, c.box))
#let ff-cols = columns.filter(c => c.at(0).starts-with("F-") or c.at(0) in ("C40", "C41"))
#let ff-boxes = ff-cols.map(c => (c.at(0), (c.at(1) - 0.125, c.at(2) - 0.15, c.at(1) + 0.125, c.at(2) + 0.15))) + fins.map(c => (c.id + " pilaster", c.ff-box))   // R-10 (23 Dec 2026, owner): + the six PILASTERS above +3.60 (from the first-floor wall's face to the fin's face, 0.30 along y)
#assert(ff-boxes.len() == 14, message: "ERROR: six continued fin columns, C40 / C41 and the six pilasters are expected at the first floor")
#assert(fam.pilasters == fins.map(c => c.ff-box), message: "ERROR: the pilasters drawn in studies/ff_family.typ differ from the fins of studies/structure.typ")
// an opening in a wall = its segment widened to the wall (half 0.10); a bench = its own box
#let seg-box(a, b, half: 0.10) = if calc.abs(a.at(0) - b.at(0)) < EPS { (a.at(0) - half, calc.min(a.at(1), b.at(1)), a.at(0) + half, calc.max(a.at(1), b.at(1))) } else { (calc.min(a.at(0), b.at(0)), a.at(1) - half, calc.max(a.at(0), b.at(0)), a.at(1) + half) }
#let along-of(a, b) = if calc.abs(a.at(0) - b.at(0)) < EPS { "y" } else { "x" }
#let test(B, along, boxes) = {
  let hits = (); let gaps = ()
  for (id, F) in boxes {
    let dx = calc.min(B.at(2), F.at(2)) - calc.max(B.at(0), F.at(0)); let dy = calc.min(B.at(3), F.at(3)) - calc.max(B.at(1), F.at(1))
    if dx > EPS and dy > EPS { hits.push((if along == "x" { dx } else if along == "y" { dy } else { calc.min(dx, dy) }, id)) }
    else { gaps.push((calc.sqrt(calc.pow(calc.max(0, -dx), 2) + calc.pow(calc.max(0, -dy), 2)), id)) }
  }
  if hits.len() > 0 { let h = hits.sorted(key: h => -h.at(0)).first(); (clash: h.at(0), gap: 0.0, id: hits.map(h => h.at(1)).join(" / ")) } else { let g = gaps.sorted(key: g => g.at(0)).first(); (clash: 0.0, gap: g.at(0), id: g.at(1)) }
}
// the ground floor's windows and the back liwan's benches: LITERAL COPIES of presentation.typ's gf-windows and gf-furniture (asserted there)
#let gf-windows = (
  ((14.3, 7.9), (14.3, 9.04)), ((14.3, 6.6), (14.3, 7.15)),
  ((14.3, 4.6), (14.3, 5.1)),
  ((14.3, 13.2), (14.3, 14.4)),
  ((8.95, 8.9), (8.95, 10.2)),
  ((9.4, -1.0), (10.3, -1.0)),
  ((8.95, 11.0), (8.95, 12.4)),
  ((4.6, 5.1), (6.35, 5.1)), ((6.85, 5.1), (8.6, 5.1)),
  ((5.07, 13.0), (5.55, 13.0)), ((6.05, 13.0), (8.13, 13.0)),   // R-9 (22 Dec 2026, owner): glazed between the fins only · before: ((4.45, 13.0), (5.55, 13.0)), ((6.05, 13.0), (8.75, 13.0))
  ((4.25, 10.7), (4.25, 12.7)),
  ((0, 3.5), (0, 4.4)), ((1.55, -1.0), (2.25, -1.0)), ((0, 11.2), (0, 12.4)), ((0, 15.0), (0, 16.2)),
  ((4.6, -1.0), (6.35, -1.0)), ((6.85, -1.0), (8.6, -1.0)), ((4.6, 24.25), (8.6, 24.25)),
)
#let u-bench = ((4.35, 18.43, 8.85, 19.15, "Back liwan's U bench · south side"), (4.35, 16.8, 5.07, 18.43, "Back liwan's U bench · west arm"), (8.13, 16.8, 8.85, 18.43, "Back liwan's U bench · east arm"), (4.35, 5.2, 8.65, 5.92, "North liwan's bench · north side (R-15)"), (4.35, 5.92, 5.07, 7.75, "North liwan's bench · west arm (R-15)"), (7.93, 5.92, 8.65, 6.6, "North liwan's bench · short east arm (R-15b)"), (5.9, 16.5, 7.3, 16.9, "Back liwan's TV-lift cabinet (R-15)"))   // R-9 (22 Dec 2026, owner): the west and east arms start at y 16.80 · before: y 16.75
#let win-name(a, b) = {
  let on-y(v) = calc.abs(a.at(1) - v) < EPS and calc.abs(b.at(1) - v) < EPS; let on-x(v) = calc.abs(a.at(0) - v) < EPS and calc.abs(b.at(0) - v) < EPS
  if on-y(13.0) { "Living's glass wall on y 13.0 · pane x " + f2(a.at(0)) + "–" + f2(b.at(0)) } else if on-x(4.25) { "Riwaq window onto the courtyard (x 4.25, y " + f2(a.at(1)) + "–" + f2(b.at(1)) + ")" } else if on-x(8.95) { "Kitchen window onto the courtyard (x 8.95, y " + f2(a.at(1)) + "–" + f2(b.at(1)) + ")" } else if on-y(5.1) { "Women's majlis pane onto the north liwan (y 5.1, x " + f2(a.at(0)) + "–" + f2(b.at(0)) + ")" } else { "Window (" + f2(a.at(0)) + ", " + f2(a.at(1)) + ")–(" + f2(b.at(0)) + ", " + f2(b.at(1)) + ")" }
}
#let item(fl, kind, name, B, along, boxes, seg: none) = (fl: fl, kind: kind, name: name, box: B, seg: seg, ..test(B, along, boxes))
#let items = (
  g3.gf-doors.map(d => item("GF", "door", d.name, seg-box(d.a, d.b), along-of(d.a, d.b), gf-boxes, seg: (d.a, d.b)))
  + gf-windows.map(((a, b)) => item("GF", "window", win-name(a, b), seg-box(a, b), along-of(a, b), gf-boxes, seg: (a, b)))
  + u-bench.map(((x0, y0, x1, y1, n)) => item("GF", "bench", n, (x0, y0, x1, y1), "min", gf-boxes))
  + (item("GF", "courtyard", "Olive's planter (courtyard)", g5.olive.slice(0, 4), "min", gf-boxes), item("GF", "courtyard", "Water trough (courtyard)", g5.trough.slice(0, 4), "min", gf-boxes),
     item("GF", "outlet", "Malqaf outlet (x 8.95, y 5.6–6.4)", seg-box((8.95, 5.6), (8.95, 6.4)), "y", gf-boxes, seg: ((8.95, 5.6), (8.95, 6.4))))
  + fam.doors.map(d => item("FF", "door", "First floor · " + (if d.a.at(1) == 16.65 and d.b.at(1) == 16.65 { "the loggia's glazed FOLDING DOORS (y 16.65, x " + f2(d.a.at(0)) + "–" + f2(d.b.at(0)) + ")" } else { d.room + " door / opening (" + f2(d.a.at(0)) + ", " + f2(d.a.at(1)) + ")–(" + f2(d.b.at(0)) + ", " + f2(d.b.at(1)) + ")" }), seg-box(d.a, d.b, half: 0.125), along-of(d.a, d.b), ff-boxes, seg: (d.a, d.b)))
  + fam.windows.map(((a, b)) => item("FF", "window", "First floor · window (" + f2(a.at(0)) + ", " + f2(a.at(1)) + ")–(" + f2(b.at(0)) + ", " + f2(b.at(1)) + ")", seg-box(a, b, half: 0.125), along-of(a, b), ff-boxes, seg: (a, b)))
)
// the smallest fix, typed per clash; "same" = the fin stands where the column C37 already stood. R-9: the other seven are applied (fixed-r9 below); a NEW clash without a typed fix stops the build// the smallest fix, typed per clash (nothing is applied); "same" = the fin stands where the column C37 already stood
#let fixes = (
  ("Dining ← double height", [NONE NEEDED: the fin F-E3 stands where C37 stood (the opening is drawn to the axis y 16.65): ≈ 1.40 m clear as before]),
)
#let fix-of(n) = { let f = fixes.find(f => n.contains(f.at(0))); if f == none { none } else { f.at(1) } }
#let clashes = items.filter(i => i.clash > EPS)
#let real-clashes = clashes.filter(i => not i.name.contains("Dining ← double height"))
#assert(clashes.all(i => fix-of(i.name) != none), message: "ERROR: a clash has no typed smallest fix: " + clashes.filter(i => fix-of(i.name) == none).map(i => i.name).join("; "))
#let near = items.filter(i => i.clash <= EPS and i.gap < 0.30)
#let far = items.filter(i => i.clash <= EPS and i.gap >= 0.30)
#let far-gf = far.filter(i => i.fl == "GF"); #let far-ff = far.filter(i => i.fl == "FF")
// R-9 (22 Dec 2026, the owner's decision): the seven smallest fixes APPLIED. Each row: how to find the item as it is drawn now, its name, the fin, the R-8 overlap (m), what was done
#let fixed-r9 = (
  (i => i.name.contains("Living's glass wall") and i.box.at(0) < 5.6, "Living's glass wall on y 13.0 · west pane", "F-W2", 0.425, [R-9: glazed between the fins only, the pane from x 4.875 (was 4.45); *R-10: from x 5.07*]),
  (i => i.name.contains("Living's glass wall") and i.box.at(0) > 5.6, "Living's glass wall on y 13.0 · east pane", "F-E2", 0.425, [R-9: the pane to x 8.325 (was 8.75); *R-10: to x 8.13*]),
  (i => i.name.contains("U bench · west arm"), "Back liwan's U bench · west arm", "F-W3", 0.05, [R-9: the arm starts at y 16.80 (was 16.75); R-10: 1.63 m long, 0.72 deep]),
  (i => i.name.contains("U bench · east arm"), "Back liwan's U bench · east arm", "F-E3", 0.05, [R-9: the arm starts at y 16.80 (was 16.75); R-10: 1.63 m long, 0.72 deep]),
  (i => i.name.contains("North liwan ↔ service passage"), "North liwan ↔ service passage (opening)", "F-E1", 0.05, [the south jamb at y 7.75 (was 7.80): 1.15 m wide]),
  (i => i.name.contains("Living ← riwaq (arched opening)"), "Living ← riwaq (arched opening)", "F-W2", 0.05, [the north jamb at y 13.15 (was 13.10): 1.35 m wide]),
  (i => i.fl == "FF" and i.kind == "window" and calc.abs(i.seg.at(0).at(0) - 4.75) < EPS and calc.abs(i.seg.at(1).at(1) - 17.25) < EPS, "First floor · window on x 4.75 (y 16.80–17.25)", "F-W3", 0.05, [the window starts at y 16.80 (was 16.75): 0.45 m wide, clear of the continued column]),
)
#let fixed-now = fixed-r9.map(r => (name: r.at(1), fin: r.at(2), was: r.at(3), did: r.at(4), item: items.find(r.at(0))))
#assert(fixed-now.all(r => r.item != none), message: "ERROR: an item fixed in R-9 is not found in the drawings")
#let fixed-names = fixed-now.map(r => r.item.name)
// R-10 (23 Dec 2026, the owner's decision): the fins 0.72 m out, proud to the roof. The clash check re-run: five items met the new faces; each is fitted to the fin's / the pilaster's face. Each row: how to find the item now, its name, the fin, the overlap found, the move of each jamb, what was done.
#let fixed-r10 = (
  (i => i.name.contains("Living's glass wall") and i.box.at(0) < 5.6, "Living's glass wall on y 13.0 · west pane", "F-W2", 0.195, 0.195, [the pane starts at x 5.07, the fin's new face (was 4.875): 0.48 m wide (was 0.675)]),
  (i => i.name.contains("Living's glass wall") and i.box.at(0) > 5.6, "Living's glass wall on y 13.0 · east pane (with the sliding leaf)", "F-E2", 0.195, 0.195, [the pane ends at x 8.13 (was 8.325): 2.08 m wide (was 2.275); *the glass wall is 3.06 m between the fins* (was 3.45), the 0.50 m pier kept]),
  (i => i.fl == "FF" and i.kind == "window" and calc.abs(i.seg.at(0).at(1) - 7.9) < EPS and i.seg.at(0).at(0) < 6.0, "First floor · north gallery's west window onto the courtyard (y 7.9)", "F-W1 pilaster", 0.12, 0.12, [the window starts at x 5.07, the pilaster's face (was 4.95): 1.28 m wide (was 1.40)]),
  (i => i.fl == "FF" and i.kind == "window" and calc.abs(i.seg.at(0).at(1) - 7.9) < EPS and i.seg.at(0).at(0) > 6.0, "First floor · north gallery's east window onto the courtyard (y 7.9)", "F-E1 pilaster", 0.12, 0.12, [the window ends at x 8.13 (was 8.25): 1.28 m wide (was 1.40)]),
  (i => i.fl == "FF" and i.name.contains("FOLDING DOORS"), "First floor · the loggia's glazed folding doors (y 16.65)", "F-W3 / F-E3 pilasters", 0.07, 0.07, [the doors stand between the pilasters, x 5.07–8.13 (was 5.00–8.20): *3.06 m wide* (was 3.20); the fixed guard +1.10 with them]),
)
#let fixed-r10-now = fixed-r10.map(r => (name: r.at(1), fin: r.at(2), was: r.at(3), move: r.at(4), did: r.at(5), item: items.find(r.at(0))))
#assert(fixed-r10-now.all(r => r.item != none), message: "ERROR: an item fitted in R-10 is not found in the drawings")
#let fixed-names = fixed-names + fixed-r10-now.map(r => r.item.name)
#let bench-r10 = [*The back liwan's U bench (the owner's item 2): 0.72 deep* (was 0.75): the south side y 18.43–19.15, the arms x 4.35–5.07 and x 8.13–8.85 from y 16.80 (1.63 m long): the arms' front edges are on the fins' faces x 5.07 / x 8.13. *R-15 (29 Dec 2026, owner): the north liwan's bench, 0.72 deep like this one:* the north side y 5.20–5.92 and the west arm x 4.35–5.07 to y 7.75 (the face of the fin F-W1); *R-15b (30 Dec 2026): a short east arm* x 7.93–8.65, y 5.92–6.60 (0.68 m), the bench 0.20 m off the east wall (the malqaf's outlet y 5.6–6.4), the passage's opening y 6.6–7.75 free. The back liwan's TV-lift cabinet (x 5.90–7.30, y 16.50–16.90) stands between the fins F-W3 / F-E3, 0.83 m from each.]
#let clash-table(size: 6.3pt) = tbl((auto, 1.25fr, auto, auto, 1.5fr), ([], [Checked against the fins (ground floor) / the continued columns (first floor)], [Fin], [Result], [What was done (R-10, 23 Dec 2026 · R-9, 22 Dec 2026)]),
  fixed-r10-now.map(r => ([#text(fill: blue, weight: "bold")[R-10]], [*#r.name*], [#r.fin], [#f3(r.was) m over the new face → #if r.item.clash > EPS [#text(fill: red, weight: "bold")[STILL #f3(r.item.clash) m over]] else [*0.00: it touches the face*] (each jamb #f3(r.move) m)], [#r.did]))
  + (([#text(fill: blue, weight: "bold")[R-10]], [*Back liwan's U bench*], [F-W3 / F-E3], [no clash: in line with the fins' faces], [#bench-r10]),)
  + fixed-now.map(r => ([#text(fill: accent, weight: "bold")[R-9]], [*#r.name*], [#r.fin], [R-8: #f3(r.was) m over → #if r.item.clash > EPS [#text(fill: red, weight: "bold")[STILL #f3(r.item.clash) m over]] else [*0.00: it touches the fin's face*]], [#r.did]))
  + clashes.sorted(key: i => -i.clash).map(i => ([#text(fill: if i.name.contains("Dining ←") { amber } else { red }, weight: "bold")[#if i.name.contains("Dining ←") [as C37] else [CLASH]]], [*#i.name*], [#i.id], [#text(fill: if i.name.contains("Dining ←") { amber } else { red }, weight: "bold")[#f2(i.clash) m #if i.name.contains("Dining ←") [(as C37)] else [over]]], [#fix-of(i.name)]))
  + (([#text(fill: accent, weight: "bold")[clear]], [*Near, no clash (< 0.30 m):* #near.filter(i => i.name not in fixed-names).sorted(key: i => i.gap).map(i => i.name.replace("door / opening ", "") + ": " + (if i.gap < 0.005 { "0.00 (touches " + i.id + ")" } else { f3(i.gap) + " (" + i.id + ")" })).join("; ")], [—], [no clash], [—]),)
  + (
    ([#text(fill: accent, weight: "bold")[clear]], [The north liwan's open edge (y 7.9) and the back liwan's edge (y 16.65)], [F-W1 / F-E1 · F-W3 / F-E3], [by design], [a fin at each end: #f2(g2.wall-clear) m between the walls, *#f2(g2.fin-clear) m between the fins*; the liwans' edge beams B2′ / B3′ bear on them]),
    ([#text(fill: accent, weight: "bold")[clear]], [The other #far-gf.len() ground-floor doors, windows, benches and courtyard pieces (≥ #f2(calc.min(..far-gf.map(i => i.gap))) m from a fin) and the other #far-ff.len() first-floor doors and windows (≥ #f2(calc.min(..far-ff.map(i => i.gap))) m from a column)], [—], [no clash], [—]),
  ), size: size)
#let clash-line = [#items.len() items checked against the #f2(fin.l) m fins and, at the first floor, the continued columns and the six pilasters (#g3.gf-doors.len() ground-floor doors, #gf-windows.len() windows, the U bench, the olive, the trough, the outlet; #fam.doors.len() first-floor doors and #fam.windows.len() windows): *#real-clashes.len() clashes after R-10.* R-10 found five items over the new faces: the living's two glass panes (0.195 m each), the north gallery's two courtyard windows (0.12 m each) and the loggia's folding doors (0.07 m at each end); each is fitted to the face it met and now touches it. *The living's glass wall is #f2(g2.fin-clear) m between the fins* (panes 0.48 + 2.08 m, the 0.50 m pier between them kept; R-9: 3.45). The seven R-9 fixes stand. The dining's opening is unchanged: the fin F-E3 stands where C37 stood (≈ 1.40 m clear).]

// ---------- R-11 (24 Dec 2026, owner) · the ADDED columns (studies/structure.typ `added`) against every door, opening, window and bench of the floors they stand on ----------
// a column that stops under the first-floor slab is tested on the ground floor only; a tie column on the first floor only; a column to the roof on both.
// ground-floor openings that are not doors (typed from presentation.typ's plan: open sides and openings without a leaf)
#let gf-open = (
  ("Stair's side, open to the lobby (x 2.75, y 0.375–4.60)", (2.75, 0.375), (2.75, 4.6)), ("Laundry's opening (x 10.775, y 4.475–5.375)", (10.775, 4.475), (10.775, 5.375)),
  ("Guest passage ↔ the foyer, open (y 21.4, x 0.10–1.40)", (0.1, 21.4), (1.4, 21.4)), ("Foyer → men's majlis opening (x 2.75, y 22.15–23.95)", (2.75, 22.15), (2.75, 23.95)),
)
#let add-items = items.filter(i => i.kind in ("door", "window", "bench", "outlet")) + gf-open.filter(((n, a, b)) => not items.any(i => i.fl == "GF" and i.seg != none and calc.abs(i.seg.at(0).at(0) - a.at(0)) + calc.abs(i.seg.at(0).at(1) - a.at(1)) + calc.abs(i.seg.at(1).at(0) - b.at(0)) + calc.abs(i.seg.at(1).at(1) - b.at(1)) < 0.2)).map(((n, a, b)) => (fl: "GF", kind: "opening", name: n, box: seg-box(a, b), seg: (a, b)))
#let add-on(fl) = added.filter(a => if fl == "GF" { a.floors != col-floors.ff } else { a.floors != col-floors.gf }).map(a => (a.id, a.box))
#let add-test = add-items.map(i => (name: i.name, fl: i.fl, ..test(i.box, if i.seg == none { "min" } else { along-of(..i.seg) }, add-on(i.fl))))
#let add-clashes = add-test.filter(t => t.clash > EPS)
#let add-near = add-test.filter(t => t.clash <= EPS and t.gap < 0.105).sorted(key: t => t.gap)
#assert(add-clashes.len() == 0, message: "ERROR: R-11: an added column stands in an opening (move the column along its wall, never the opening): " + add-clashes.map(t => t.name + " × " + t.id).join("; "))
// the men's majlis's high south window against the columns of its wall (the existing C20 / C29, 0.25 × 0.50 along the wall, and the added M-S)
#let mw = gf-windows.find(((a, b)) => a.at(1) == 24.25 and b.at(1) == 24.25)
#let mw-gap = (c20: mw.at(0).at(0) - (4.25 + 0.25), c29: (8.95 - 0.25) - mw.at(1).at(0), ms: added.find(a => a.id == "M-S").box.at(0) - mw.at(1).at(0))
#assert(calc.min(mw-gap.c20, mw-gap.c29, mw-gap.ms) >= 0.10 - EPS, message: "ERROR: R-11: the men's majlis's high south window is closer than 0.10 m to a column of its wall")
// ---------- R-12 (24 Dec 2026, owner) · the EXISTING columns C1–C41 against every door, opening and window (X28: never checked before) ----------
// worst = the column's long side ALONG the tested opening's wall; best = a 0.25 × 0.25 square at its centre (the least any orientation takes). A REAL clash: best > 0.03 m.
// a column that stops under the first-floor slab is tested on the ground floor only
#let c-size(s) = { let m = s.match(regex("(\d\.\d+)×(\d\.\d+)")); (float(m.captures.at(0)), float(m.captures.at(1))) }
#let c-cols = columns.filter(c => c.at(0).starts-with("C"))
#let c-boxes(fl, along, long) = c-cols.filter(c => fl == "GF" or c.at(5) == "roof").map(c => { let (w, d) = c-size(c.at(4)); let h = if long { d / 2 } else { w / 2 }; let (hx, hy) = if along == "y" { (w / 2, h) } else { (h, w / 2) }; (c.at(0), (c.at(1) - hx, c.at(2) - hy, c.at(1) + hx, c.at(2) + hy)) })
#let c-test = add-items.filter(i => i.seg != none).map(i => { let al = along-of(..i.seg); let W = test(i.box, al, c-boxes(i.fl, al, true)); let B = test(i.box, al, c-boxes(i.fl, al, false)); (name: i.name, fl: i.fl, id: W.id, worst: W.clash, best: B.clash, gap: W.gap) })
#let c-real = c-test.filter(t => t.best > 0.03)
#let c-touch = c-test.filter(t => t.worst > EPS and t.best <= 0.03)
// the real clashes that remain: REPORTED with the smallest fix, NOT applied (the owner's rule: do not move a door or a window yourself); the brief of R-12 named C5 only
#let c-fixes = (   // R-14 (28 Dec 2026, owner): empty: C8's side light W-G15 is removed and C14's window W-F25 is 2.00 m wide in the bay C7–C14
)
#let c-fix-of(t) = { let f = c-fixes.find(f => t.id.contains(f.at(0)) and t.name.contains(f.at(1))); if f == none { none } else { f.at(2) } }
#assert(c-real.all(t => c-fix-of(t) != none), message: "ERROR: R-12: an existing column stands in an opening and has no typed smallest fix: " + c-real.filter(t => c-fix-of(t) == none).map(t => t.id + " × " + t.name).join("; "))
#assert(not c-real.any(t => t.id.contains("C5")), message: "ERROR: R-12: C5 still stands in a window")
#assert(c-real.len() == 0, message: "ERROR: R-14: an existing column stands in an opening again: " + c-real.map(t => t.id + " × " + t.name).join("; "))
#let wf13 = fam.windows.find(((a, b)) => a.at(0) == 0 and b.at(0) == 0 and a.at(1) > 14.5 and a.at(1) < 16)
#let wf13-gap = wf13.at(0).at(1) - (14.4 + c-size(c-cols.find(c => c.at(0) == "C5").at(4)).at(1) / 2)
#assert(wf13-gap >= 0.10 - EPS, message: "ERROR: R-12: the suite bedroom's west window is closer than 0.10 m to C5")
// ---------- R-12 (owner) · the RC SHEAR WALLS of the south half (studies/structure.typ `shear-walls`): no door, window or opening in any of them on the floors it passes ----------
#let sw-items = (items + add-items.filter(i => i.kind == "opening")).filter(i => i.seg != none)
#let sw-hits = shear-walls.map(w => { let d = sw-dir(w); let c = if d == "y" { w.a.at(0) } else { w.a.at(1) }; let lo = if d == "y" { calc.min(w.a.at(1), w.b.at(1)) } else { calc.min(w.a.at(0), w.b.at(0)) }; let hi = if d == "y" { calc.max(w.a.at(1), w.b.at(1)) } else { calc.max(w.a.at(0), w.b.at(0)) }
  let fls = if w.to == "roof" { ("GF", "FF") } else { ("GF",) }
  (id: w.id, hits: sw-items.filter(i => fls.contains(i.fl) and along-of(..i.seg) == d and calc.abs((if d == "y" { i.seg.at(0).at(0) } else { i.seg.at(0).at(1) }) - c) < 0.13 and calc.min(hi, if d == "y" { calc.max(i.seg.at(0).at(1), i.seg.at(1).at(1)) } else { calc.max(i.seg.at(0).at(0), i.seg.at(1).at(0)) }) - calc.max(lo, if d == "y" { calc.min(i.seg.at(0).at(1), i.seg.at(1).at(1)) } else { calc.min(i.seg.at(0).at(0), i.seg.at(1).at(0)) }) > EPS).map(i => i.fl + " " + i.name)) })
#assert(sw-hits.all(h => h.hits.len() == 0), message: "ERROR: R-12: an RC shear wall has an opening in it (pick another wall, never cut the opening): " + sw-hits.filter(h => h.hits.len() > 0).map(h => h.id + ": " + h.hits.join(" / ")).join("; "))
#let c-line = [*R-12 (24 Dec 2026, owner): the EXISTING columns C1–C41* checked against the #c-test.len() doors, openings and windows: *C5 stood in the suite bedroom's west window: the window moved 0.80 m south (y #f2(wf13.at(0).at(1))–#f2(wf13.at(1).at(1)), the same size, #f2(wf13-gap) m clear of the column).* Two more stood in a window (C8 in the family entrance's side light W-G15, C14 in the free room's south window W-F25): settled by the owner in R-14 (below); #c-real.len() left. #c-touch.len() jambs only touch a column's face (≤ 25 mm with a 0.25 column in a 0.20 wall: the plaster's). *The #shear-walls.len() RC shear walls of the south half:* no door, window or opening in any of them.]
#metadata((real: c-real, touch: c-touch, items: c-test.len(), cols: c-cols.len(), wf13: wf13, gap: wf13-gap, sw: sw-hits)) <r12-columns>
// ---------- R-13 (28 Dec 2026, owner) · THE GENERAL RULE: every window against every column (existing, J- / M- / P-, fins / pilasters, shear walls) ----------
// A clash = the window's length overlaps a column's (or a shear wall's) length along the window's wall. The rule: shift the window along its wall by the smallest distance that clears the column with ≥ 0.10 m of wall; the same size; never split; if the shift hits a wall corner, another window or a door: REPORT it instead.
// The existing C columns are taken with their LONG side along the window's wall (the worst case: their orientation is the engineer's).
#let w-rule = 0.10
#let win-all = csv("../data/windows_idea.csv", row-type: dictionary); #let win-csv = win-all.filter(r => not r.id.starts-with("W-R")); #let roof-lights = win-all.filter(r => r.id.starts-with("W-R"))   // W-R01 = the kids' roof light: a box in the roof slab, tested apart
#let w-row(fl, seg) = win-csv.find(r => r.floor == fl and calc.abs(float(r.x0) - seg.at(0).at(0)) + calc.abs(float(r.y0) - seg.at(0).at(1)) + calc.abs(float(r.x1) - seg.at(1).at(0)) + calc.abs(float(r.y1) - seg.at(1).at(1)) < 1e-3)
#let w-items = items.filter(i => i.kind == "window")
#assert(w-items.len() == win-csv.len() and w-items.all(i => w-row(i.fl, i.seg) != none), message: "ERROR: R-13: the windows drawn differ from data/windows_idea.csv (run tools/window_schedule.py): " + str(w-items.len()) + " drawn, " + str(win-csv.len()) + " listed; not found: " + w-items.filter(i => w-row(i.fl, i.seg) == none).map(i => i.name).join("; "))
#let sw-boxes(fl) = shear-walls.filter(w => fl == "GF" or w.to == "roof").map(w => (w.id, seg-box(w.a, w.b, half: w.t / 2)))
#let w-cols(fl, al) = c-boxes(fl, al, true) + add-on(fl) + (if fl == "GF" { gf-boxes } else { ff-boxes.filter(b => not b.at(0).starts-with("C")) }) + sw-boxes(fl)
#let w-k(al) = if al == "y" { 1 } else { 0 }
#let w-span(seg) = { let k = w-k(along-of(..seg)); (calc.min(seg.at(0).at(k), seg.at(1).at(k)), calc.max(seg.at(0).at(k), seg.at(1).at(k))) }
#let w-on-line(i) = { let al = along-of(..i.seg); let k = w-k(al); let j = 1 - k; w-cols(i.fl, al).filter(((id, F)) => calc.min(i.box.at(j + 2), F.at(j + 2)) - calc.max(i.box.at(j), F.at(j)) > EPS).map(((id, F)) => (id: id, lo: F.at(k), hi: F.at(k + 2))) }
#let w-gap(lo, hi, c) = calc.max(c.lo - hi, lo - c.hi)
#let w-test = w-items.map(i => { let (lo, hi) = w-span(i.seg); let L = w-on-line(i); let r = w-row(i.fl, i.seg); (id: r.id, room: r.room, fl: i.fl, seg: i.seg, al: along-of(..i.seg), lo: lo, hi: hi, line: L, clash: L.filter(c => w-gap(lo, hi, c) < -EPS), near: L.filter(c => w-gap(lo, hi, c) >= -EPS and w-gap(lo, hi, c) < w-rule - EPS)) })
#let w-clash = w-test.filter(t => t.clash.len() > 0)
#let w-near = w-test.filter(t => t.clash.len() == 0 and t.near.len() > 0)
// the other doors, openings and windows on the same wall line and floor
#let w-others(t) = { let k = w-k(t.al); let j = 1 - k; add-items.filter(i => i.seg != none and i.fl == t.fl and along-of(..i.seg) == t.al and calc.abs(i.seg.at(0).at(j) - t.seg.at(0).at(j)) < 0.13).map(i => { let (lo, hi) = w-span(i.seg); let r = if i.kind == "window" { w-row(i.fl, i.seg) } else { none }; (id: if r != none { r.id + " (" + r.room + ")" } else { i.name }, lo: lo, hi: hi) }).filter(o => calc.abs(o.lo - t.lo) + calc.abs(o.hi - t.hi) > EPS) }
// the free wall on each side of the clashing column: from the column's face + 0.10 to the next column (− 0.10), door, opening or window
#let w-bays(t) = { let obs = t.line.filter(c => not t.clash.any(x => x.id == c.id)).map(c => (id: c.id, lo: c.lo - w-rule, hi: c.hi + w-rule)) + w-others(t)
  let c0 = calc.min(..t.clash.map(c => c.lo)) - w-rule; let c1 = calc.max(..t.clash.map(c => c.hi)) + w-rule
  let below = obs.filter(o => o.lo < c0 - EPS).sorted(key: o => -o.hi); let above = obs.filter(o => o.hi > c1 + EPS).sorted(key: o => o.lo)
  assert(below.len() > 0 and above.len() > 0, message: "ERROR: R-13: no column, corner or opening found beside the clashing window " + t.id)
  (w: t.hi - t.lo, c0: c0, c1: c1, down: (by: below.first().id, free: calc.max(0, c0 - below.first().hi), shift: t.hi - c0), up: (by: above.first().id, free: calc.max(0, above.first().lo - c1), shift: c1 - t.lo)) }
#let w-rep = w-clash.map(t => (: ..t, ..w-bays(t)))
#let w-fits(r) = r.down.free >= r.w - EPS or r.up.free >= r.w - EPS
#assert(w-rep.all(r => not w-fits(r)), message: "ERROR: R-13 (the owner's rule): a window that clashes with a column has room beside it: SHIFT it along its wall: " + w-rep.filter(w-fits).map(r => r.id).join(", "))
#let w-moved = ()   // R-13: no window could be shifted under the rule; none moved (R-14: the owner's decisions on the two, below)
// the roof light(s): a box in the roof slab against every column that reaches the roof (either orientation of the C columns)
#let rl-test = roof-lights.map(r => { let Bx = (float(r.x0), float(r.y0), float(r.x1), float(r.y1)); let T = test(Bx, "min", w-cols("FF", "x") + w-cols("FF", "y")); (id: r.id, clash: T.clash, gap: T.gap, col: T.id) })
#assert(rl-test.all(t => t.clash <= EPS and t.gap >= w-rule - EPS), message: "ERROR: R-13: a roof light stands on a column")
// R-13: the two that could not be shifted were reported with the owner's options. R-14 (28 Dec 2026, THE OWNER'S DECISIONS): (1) W-G15, the family entrance's side light
// on C8, REMOVED: the entrance door has a glazed leaf instead; (2) W-F25, the free room's south window on C14, 2.00 m wide, centred in the bay C7–C14 with ≥ 0.10 m of wall to each column.
#assert(w-clash.len() == 0, message: "ERROR: R-14: a window clashes with a column: " + w-clash.map(t => t.id + " × " + t.clash.map(c => c.id).join(" / ")).join("; "))
#assert(win-all.all(r => r.id != "W-G15") and not gf-windows.any(((a, b)) => a.at(1) == -1.0 and a.at(0) > 2.3 and a.at(0) < 3.0), message: "ERROR: R-14: the family entrance's side light W-G15 is still drawn")
#let wf25 = w-test.find(t => t.id == "W-F25")
#let wf25-gap = (c7: w-gap(wf25.lo, wf25.hi, wf25.line.find(c => c.id == "C7")), c14: w-gap(wf25.lo, wf25.hi, wf25.line.find(c => c.id == "C14")))
#assert(calc.abs(wf25.hi - wf25.lo - 2.0) < EPS and wf25-gap.c7 >= w-rule - EPS and wf25-gap.c14 >= w-rule - EPS and calc.abs(wf25-gap.c7 - wf25-gap.c14) < EPS, message: "ERROR: R-14: the free room's south window W-F25 is not 2.00 m wide, centred in the bay C7–C14 with 0.10 m of wall to each column")
#let entry-door = g3.gf-doors.find(d => d.name.starts-with("Family entry"))
#assert(entry-door.note.contains("GLAZED LEAF") and calc.abs(calc.abs(entry-door.b.at(0) - entry-door.a.at(0)) - 1.0) < EPS, message: "ERROR: R-14: the family entrance door's glazed leaf is not recorded in studies/g3_escape.typ, or its width changed")
#let r14-changes = ((id: "W-G15", was: "x 2.40–2.90 (0.50 m side light, on C8)", now: "REMOVED: the family entrance door (x 3.00–4.00) has a glazed leaf, obscure safety glass"), (id: "W-F25", was: "x 1.00–3.50 (2.50 m, on C14)", now: "x " + f2(wf25.lo) + "–" + f2(wf25.hi) + " (2.00 m, centred in the bay C7–C14)"))
#let w-options = (:
)
#assert(w-rep.all(r => r.id in w-options), message: "ERROR: R-13: a window that cannot be shifted has no typed note: " + w-rep.filter(r => not (r.id in w-options)).map(r => r.id).join(", "))
#let w-pos(t) = (if t.al == "x" { "x " } else { "y " }) + f2(t.lo) + "–" + f2(t.hi)
#let w-line = [*R-13 · R-14 (28 Dec 2026, the owner's rule and decisions): EVERY window (#w-test.len()) against EVERY column:* the existing columns (their long side taken along the window's wall), the #added.len() added J- / M- / P- columns, the six fins and their pilasters, the #shear-walls.len() RC shear walls, on the floors each stands on: *#w-clash.len() clashes.* R-13 found two that could not be shifted along their wall; *R-14 (the owner's decisions) settles both. W-G15, the family entrance's side light on C8, is REMOVED: the entrance door (x #f2(entry-door.a.at(0))–#f2(entry-door.b.at(0)), the same 1.00 m) has a GLAZED LEAF instead: an obscure safety-glass panel, privacy kept. W-F25, the free room's south window on C14, is 2.00 m wide (was 2.50): x #f2(wf25.lo)–#f2(wf25.hi), centred in the bay C7–C14, #f2(wf25-gap.c7) m of wall to C7's face and #f2(wf25-gap.c14) m to C14's; the same height and type.* #w-near.len() windows have a jamb at the face of a column, a fin or a shear wall (less than #f2(w-rule) m of wall, no clash: not moved; the engineer confirms the jamb): #w-near.map(t => t.id).join(", "). The roof light #rl-test.map(t => [#t.id is #f2(t.gap) m from the nearest column (#t.col)]).join([; ]).]
#metadata((windows: w-test.len(), clash: w-rep.map(r => (id: r.id, room: r.room, fl: r.fl, lo: r.lo, hi: r.hi, cols: r.clash.map(c => c.id), down: r.down, up: r.up)), near: w-near.map(t => (id: t.id, cols: t.near.map(c => (c.id, calc.round(w-gap(t.lo, t.hi, c), digits: 3))))), moved: w-moved, roof-lights: rl-test, r14: r14-changes, wf25: (lo: wf25.lo, hi: wf25.hi, c7: calc.round(wf25-gap.c7, digits: 3), c14: calc.round(wf25-gap.c14, digits: 3)))) <r13-windows>
#let add-line = [*R-11 (24 Dec 2026, owner): the #added.len() ADDED columns* (every wall junction, the men's majlis's walls, the tie columns) checked against the #add-items.len() doors, openings, windows and benches of the floors each stands on: *#add-clashes.len() clashes*; no opening was moved. Two columns were moved along their walls by this check: J17 0.20 m south (serving door 2), J26 0.10 m north (the dining's opening); #add-near.len() openings have a jamb at or within 0.10 m of a column. *The men's majlis's high south window (R-11: x #f2(mw.at(0).at(0))–#f2(mw.at(1).at(0)))* is #f2(mw-gap.c20) m from C20's and C29's faces and #f2(mw-gap.ms) m from M-S. ]

// ---------- 3 · the suite, the linen store, the laundry ----------
#let cw(n) = clear-wd(room(n).pts)
#let m2(v) = f2(v.at(0) * v.at(1))
#let suite-table(size: 6.5pt) = tbl((auto, 0.9fr, 0.75fr, 0.75fr, 2.2fr), ([Room (first floor)], [On axes], [Clear], [Was (R-7), clear], [Note]), (
  ([*Suite bath*], [x 0–3.525 × y 7.9–10.4 · #wd(ax("Suite bath"))], [*#wd(cw("Suite bath"))* (#m2(cw("Suite bath")) m²)], [2.53 × 2.80 (7.07 m²)], [0.775 wider, 0.50 SHORTER north–south (*R-9: 0.025 narrower than R-8's 3.33 × 2.30: smaller, left*); the stack kept, the fixtures re-planned; #f1(g4.sb.powder) m² over the powder room, #f1(g4.sb.dry) m² over the office and the riwaq: full waterproofing + a leak-safe floor]),
  ([*Suite dressing*], [x 0–3.525 × y 10.4–12.9 · #wd(ax("Suite dressing"))], [*#wd(cw("Suite dressing"))* (#m2(cw("Suite dressing")) m²)], [2.53 × 2.80 (7.07 m²)], [the same size as the bath (R-9: 0.025 narrower with it); open to the passage (0.90, no leaf)]),
  ([*Linen store*], [x 0–2.75 × y 6.9–7.9 · #wd(ax("Linen store"))], [*#wd(cw("Linen store"))* (#m2(cw("Linen store")) m²)], [— (it was the bath's north end)], [a 0.80 door on x 2.75 off the hall]),
  ([*Suite passage*], [x 3.525–4.75 · #wd(ax("Suite passage"))], [*#wd(cw("Suite passage"))*], [1.78 × 4.80 (interim 2.00 on axes; 1.28 before R-7)], [#text(fill: red, weight: "bold")[SMALLER.] *R-9 (owner): the wall moved from x 3.55 to x 3.525:* 1.225 on axes = 1.00 m between the wall faces, so its two end doors (the suite door y 7.9, the suite bedroom door y 12.9) are normal HINGED doors, 1.00 openings / 0.90 leaves = *0.85 m clear: E-05 PASS* (R-8: 1.20 on axes, 0.825 clear, FAIL by 0.025 m); no sliding leaf]),
  ([*Hall at the top of the stair*], [x 2.75–4.25 · 1.50], [*1.30*], [1.30], [unchanged (≥ 1.20)]),
), size: size)
#let laundry-table(size: 6.5pt) = tbl((auto, 1fr), ([Laundry · N-3a option A, an open opening (ground floor)], [Applied]), (
  ([*Opening*], [*0.90 m, OPEN, no door leaf* on x 10.775 (y 4.475–5.375); #f2(g4.A.gap) m between the wall faces: E-05 PASS for the laundry]),
  ([*Chamber*], [*#f2(g4.A.cham) m² clear* (1.625 × #f3(g4.A.depth)): a DRY equipment room (#f2(g4.need-dry) m² needed); its wall on y 5.5, 0.15 thick, its 0.80 door from the laundry]),
  ([*Outlet · cooler*], [0.8 wide × 1.4 high (#f2(g4.idea-br.v) m/s, limit #f1(g4.v-limit)); the evaporative cooler at the malqaf head on the roof (not drawn: S-3)]),
  ([*Laundry · fan*], [#f3(g4.A.laundry.at(0)) × #f2(g4.A.laundry.at(1)) clear; the fan #g4.fan-q m³/h (the next size up) for #g4.f0(g4.q-boost * 3.6) m³/h: #f1(g4.fan-margin * 100) % spare]),
  ([*M-03*], [#g4.chk-n("PASS") PASS · #g4.chk-n("FAIL") FAIL · #g4.chk-n("CHECK") CHECK (checks 1 and 3 pass as the DRY room, not by V11's 2.3 m² chamber)]),
), size: size)

// R-9 (22 Dec 2026, owner): the LPG cabinet moved (M-09); read from studies/g4_services.typ
#let lpg-line = [*R-9 · the LPG cabinet (M-09):* moved 0.25 m east with its yard screen (the screen x #f2(g4.screen.at(0))–#f2(g4.screen.at(2))): the cabinet *x #f2(g4.lpg.at(0))–#f2(g4.lpg.at(2)), y #f2(g4.lpg.at(1))–#f2(g4.lpg.at(3))*, outdoors on the screen's outer face, open to the air: *#f2(g4.lpg-min.at(1)) m* from #g4.lpg-min.at(0) (≥ #f1(g4.lpg-rule) m; was 1.39 m), #f2(g4.lpg-lane) m from the lane boundary (≥ 1.5); R-13: the grill and the outdoor counter are removed from the design: #text(fill: accent, weight: "bold")[#if g4.lpg-ok [PASS] else [FAIL]].]

// ---------- 4 · the structure's numbers (read from studies/g2_structure.typ; R-7 typed there) ----------
#let on-beam-pct = g2.pct(g2.sup-len("wall") + g2.sup-len("beam"))
#let t01 = g2.winners.at("T-01")
#let structure-table(size: 6.5pt) = tbl((1.15fr, auto, 1fr), ([Structure (the engineer confirms)], [R-7 (cantilever)], [R-8 (fins) · R-10 (0.72 m out, proud to the roof)]), (
  ([First-floor walls on ground-floor walls], [#f1(g2.r7.on-wall) of #f1(g2.r7.walls) m: #f1(100 * g2.r7.on-wall / g2.r7.walls) %], [*#f1(g2.sup-len("wall")) of #f1(g2.ff-total) m: #g2.pct(g2.sup-len("wall")) %* (the suite's walls y 7.9 / y 10.4 / x 3.525 are on beams now)]),
  ([On a wall or a beam], [#f1(100 * (g2.r7.on-wall + g2.r7.on-beam) / g2.r7.walls) % (#f1(g2.r7.on-cant) m on the cantilever)], [*#on-beam-pct %* (#f1(g2.sup-len("beam")) m on beams, #f2(g2.sup-len("cant")) on a cantilever, #f2(g2.sup-len("none")) on neither)]),
  ([T-01 · columns and roof beams], [#text(fill: red, weight: "bold")[FAIL] (C18, C27, C37 stop under the slab; a #f2(g2.r7.roof-max) m roof bay)], [#text(fill: accent, weight: "bold")[#if g2.fails.len() == 0 [PASS] else [FAIL]] · winner #t01 · #columns.len() columns, #columns.filter(c => c.at(5) == "roof").len() to the roof]),
  ([Largest roof span (limit #f1(g2.r7.max-span) m)], [#f2(g2.r7.roof-max) m], [*#f2(g2.roof-max) m*]),
  ([Edge beams under the first-floor walls], [none: a 0.50 m cantilever slab], [x 4.75 and x 8.45, fin to fin: 5.10 / 3.65 / 2.60 m: NO cantilever]),
  ([Ground-floor courtyard and living, clear width], [#f2(g2.wall-clear) m], [#f2(g2.wall-clear) m between the walls · *#f2(g2.fin-clear) m between the fins* (R-10; R-8: 3.45)]),
  ([First-floor opening / void, clear width], [#f2(g2.void-clear-ff) m], [#f2(g2.void-clear-ff) m between the walls (unchanged) · *#f2(fin-clear) m between the pilasters* (R-10)]),
  ([Under the projection], [soffit lights, drip edge], [the 0.50 strip between the fins OPEN, the same floor finish (easy to sweep); recessed warm lights IP65 2700 K in the soffit; a drip edge on the outer edge]),
), size: size)

// ---------- the ground-floor plan of the central bay with the fins and the clashes ----------
#let plan(length: 0.62cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let q(p) = (p.at(0), -p.at(1))
  let T(p, body, size: 4.6pt, fill: ink, anchor: "center") = content(q(p), anchor: anchor, text(size, fill: fill, body))
  let wall = 1.6pt + ink
  // floors
  rect(q((4.25, 5.1)), q((8.95, 7.9)), fill: rgb("#f6e3c0"), stroke: none); rect(q((4.25, 7.9)), q((8.95, 13.0)), fill: rgb("#e4eedb"), stroke: none)
  rect(q((4.25, 13.0)), q((8.95, 16.65)), fill: rgb("#fbf2e2"), stroke: none); rect(q((4.25, 16.65)), q((8.95, 19.25)), fill: rgb("#f6e3c0"), stroke: none)
  // the 0.50 strips under the projection (open, the same floor) and the first-floor lines
  for (x0, x1) in ((4.25, 4.75), (8.45, 8.95)) { rect(q((x0, 7.9)), q((x1, 19.25)), fill: amber.transparentize(88%), stroke: none) }
  for x in (4.75, 8.45) { line(q((x, 7.9)), q((x, 19.25)), stroke: (paint: amber, thickness: 0.6pt, dash: "dashed")) }
  // walls (centre lines), then the openings cut white and drawn
  for (a, b) in (((4.25, 5.1), (4.25, 19.25)), ((8.95, 5.1), (8.95, 19.25)), ((4.25, 5.1), (8.95, 5.1)), ((4.25, 19.25), (8.95, 19.25)), ((8.95, 7.9), (10.6, 7.9)), ((2.9, 13.0), (4.25, 13.0)), ((8.95, 15.0), (10.6, 15.0))) { line(q(a), q(b), stroke: wall) }
  for y in (7.9, 16.65) { line(q((4.25, y)), q((8.95, y)), stroke: (paint: ink, thickness: 0.5pt, dash: "dotted")) }
  let shown = items.filter(i => i.fl == "GF" and i.seg != none and i.box.at(2) > 4.0 and i.box.at(0) < 9.2 and i.box.at(3) > 5.0 and i.box.at(1) < 19.4)
  for i in shown { line(q(i.seg.at(0)), q(i.seg.at(1)), stroke: 2.2pt + white); line(q(i.seg.at(0)), q(i.seg.at(1)), stroke: (if i.kind == "window" { 1.4pt } else { 0.9pt }) + (if i.clash > EPS and not i.name.contains("Dining ←") { red } else { rgb("#5b9bd5") })) }
  for (x0, y0, x1, y1, n) in u-bench { rect(q((x0, y0)), q((x1, y1)), stroke: (paint: ink, thickness: 0.4pt, dash: "dashed")) }
  rect(q((g5.olive.at(0), g5.olive.at(1))), q((g5.olive.at(2), g5.olive.at(3))), stroke: 0.4pt + accent); rect(q((g5.trough.at(0), g5.trough.at(1))), q((g5.trough.at(2), g5.trough.at(3))), stroke: 0.4pt + blue, fill: rgb("#d9e8f5"))
  // the fins
  for c in fins { rect(q((c.box.at(0), c.box.at(1))), q((c.box.at(2), c.box.at(3))), fill: amber, stroke: 0.4pt + ink); T((if c.x < 6.6 { c.box.at(2) + 0.12 } else { c.box.at(0) - 0.12 }, c.y - 0.32), [*#c.id*], size: 4.4pt, fill: amber, anchor: if c.x < 6.6 { "west" } else { "east" }) }
  for c in columns.filter(c => c.at(0) in ("C40", "C41")) { rect(q((c.at(1) - 0.125, c.at(2) - 0.15)), q((c.at(1) + 0.125, c.at(2) + 0.15)), fill: ink, stroke: none); T((c.at(1), c.at(2) + 0.42), [#c.at(0) in the wall], size: 3.8pt) }
  // the clashes, numbered as in the table's order
  for (k, i) in real-clashes.filter(i => i.fl == "GF").sorted(key: i => -i.clash).enumerate() {
    let F = fins.find(c => i.id.split(" / ").first() == c.id); let p = ((calc.max(i.box.at(0), F.box.at(0)) + calc.min(i.box.at(2), F.box.at(2))) / 2, (calc.max(i.box.at(1), F.box.at(1)) + calc.min(i.box.at(3), F.box.at(3))) / 2)
    circle(q(p), radius: 0.34, stroke: 0.8pt + red); T((p.at(0) + (if p.at(0) < 6.6 { 0.5 } else { -0.5 }), p.at(1) + (if i.kind == "bench" or (i.kind == "door" and i.name.contains("riwaq")) { 0.5 } else { -0.45 })), [*#f3(i.clash)*], size: 4.6pt, fill: red, anchor: if p.at(0) < 6.6 { "west" } else { "east" })
  }
  // dimensions and names
  let dimh(x0, x1, y, t, col) = { line(q((x0, y)), q((x1, y)), stroke: 0.4pt + col, mark: (start: "|", end: "|", scale: 0.35)); T(((x0 + x1) / 2, y - 0.22), t, size: 4.4pt, fill: col) }
  dimh(4.35, 8.85, 9.0, [#f2(g2.wall-clear) clear between the walls], ink); dimh(fin-face.w, fin-face.e, 8.25, [*#f2(g2.fin-clear) between the fins*], amber)
  dimh(4.25, 4.75, 14.9, [0.50], amber); dimh(8.45, 8.95, 14.9, [0.50], amber)
  T((6.6, 6.3), [NORTH LIWAN]); T((6.6, 10.6), [COURTYARD\ (open to the sky)], fill: accent); T((6.6, 14.3), [LIVING\ (double height)]); T((6.6, 17.5), [BACK LIWAN])
  T((3.5, 10.2), [riwaq]); T((9.9, 10.2), [kitchen]); T((9.9, 16.0), [dining]); T((9.9, 6.9), [service\ passage], size: 4pt); T((3.5, 16.0), [riwaq])
  T((6.6, 4.65), [*Ground floor · the central bay* · amber: the six fins (R-10: 0.72 out) and the 0.50 m strips under the first floor (dashed: x 4.75 / x 8.45) · red: a clash (none after R-10) · blue: doors, openings, glass], size: 4.4pt)
})

// ================= PAGE =================
#set page(paper: "a3", flipped: true, margin: 10mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial"), size: 7pt)
#text(14pt, weight: "bold", fill: accent)[R-11: the added columns checked · R-10 (23 Dec 2026, owner): the fins 0.72 m out, proud to the roof · the bench 0.72 · the clash check re-run / R-8 · R-9]
#h(8pt) #text(8pt, fill: gray)[Taif / Palm House · branch idea-ne-corner · R-8 on idea-frozen-4, R-9 on idea-frozen-5 · rooms that got smaller are left and listed · R-9: the seven smallest fixes applied · R-10 on idea-studied-1: the five items at the new faces fitted, nothing else moved]
#v(3pt)
#grid(columns: (0.82fr, 1fr), column-gutter: 12pt,
  [
    #align(center, plan(length: 1.0cm))
    #v(3pt)
    #text(9pt, weight: "bold", fill: accent)[4 · The suite (first floor)]
    #v(2pt)
    #suite-table(size: 5.9pt)
    #v(3pt)
    #text(9pt, weight: "bold", fill: accent)[5 · The laundry (ground floor)]
    #v(2pt)
    #laundry-table(size: 5.9pt)
    #v(3pt)
    #text(6.5pt)[#lpg-line]
  ],
  [
    #text(9pt, weight: "bold", fill: accent)[1 · The six fins]
    #v(2pt)
    #fin-table(size: 6pt)
    #v(2pt)
    #text(6.1pt)[#fin-text]
    #v(4pt)
    #text(9pt, weight: "bold", fill: accent)[2 · The clash check]
    #v(2pt)
    #clash-table(size: 5.2pt)
    #v(2pt)
    #text(5.9pt)[#clash-line]
    #v(2pt)
    #text(5.8pt)[#add-line]
    #v(4pt)
    #text(9pt, weight: "bold", fill: accent)[3 · The structure]
    #v(2pt)
    #structure-table(size: 5.6pt)
    #v(3pt)
    #text(6.8pt, weight: "bold")[#g5.running-line]
  ],
)
#metadata((clashes: clashes.map(i => (name: i.name, fin: i.id, over: calc.round(i.clash, digits: 3))), near: near.map(i => (name: i.name, fin: i.id, gap: calc.round(i.gap, digits: 3))), items: items.len(), on-beam-pct: on-beam-pct, real: real-clashes.len(), fixed: fixed-now.map(r => (name: r.name, fin: r.fin, was: r.was, now: calc.round(r.item.clash, digits: 3))), r10: fixed-r10-now.map(r => (name: r.name, fin: r.fin, over: r.was, move: r.move, now: calc.round(r.item.clash, digits: 3), seg: r.item.seg)), fin-l: fin.l, face: fin-face, clear: fin-clear, proud: fin.ff-proud)) <r8>
#metadata((clashes: add-clashes, near: add-near.map(t => (name: t.name, col: t.id, gap: calc.round(t.gap, digits: 3))), items: add-items.len(), cols: added.len(), mw: mw-gap)) <r11-columns>
