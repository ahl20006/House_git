// r4a_review.typ · Taif / Palm House · V11-idea · R-4a (9 Dec 2026, branch idea-ne-corner) · STUDY ONLY: the owner's review, part 4, studied BEFORE applying. NOTHING is applied:
// data/rooms_*.csv, design_gf.typ, design_ff.typ and the GF / FF studies are unchanged (compile THIS file; presentation.typ imports the sketches and the tables).
// Ten proposals, one block each: a before / after sketch, the clear sizes, the checks (walls on walls or beams, doors and swings, fixtures, dead corners, routes ≥ 1.0 m),
// the side effects, a verdict (RECOMMENDED / OK WITH NOTE / NOT RECOMMENDED) and a better variant where one was found. The owner decides; a later step applies the chosen ones.
// Coordinates: the CSV frame (x east, y south, metres, wall centre lines). Wall faces: the outer walls 0.25 (± 0.125), the inner walls 0.20 (± 0.10), the WC partitions 0.10.
// Geometry today (R-3, commit 4f3da7a): data/rooms_gf.csv, data/rooms_ff.csv, studies/guest_wing.typ, studies/east_wing.typ, studies/ff_family.typ, studies/structure.typ (the stair page).
#import "@preview/cetz:0.4.2"
#set page(paper: "a3", flipped: true, margin: 12mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 7pt)

#let accent = rgb("#2f6b4f"); #let red = rgb("#b5452f"); #let amber = rgb("#c25b00"); #let blue = rgb("#1f7a99"); #let dark = rgb("#3d4a45")
#let wet = rgb("#d9e6ec"); #let dry = rgb("#ece6d8"); #let circ = rgb("#f4f1ea"); #let off = rgb("#e3e8d4"); #let kit = rgb("#e6ecdf"); #let out = luma(236); #let shaft = rgb("#8ccbe0"); #let sand = rgb("#ead9bd")
#let r2(v) = { let s = str(calc.round(v + 1e-9, digits: 2)); if not s.contains(".") { s + ".00" } else if s.split(".").at(1).len() == 1 { s + "0" } else { s } }
#let r1(v) = { let s = str(calc.round(v, digits: 1)); if s.contains(".") { s } else { s + ".0" } }

// ---------- the drawing kit (cetz; q = the panel's map from CSV metres to the canvas) ----------
#let ts = 1.5                                                   // the sketches' text scale
#let mk(ox, oy, x0, y0) = p => (ox + p.at(0) - x0, oy - (p.at(1) - y0))
#let T(q, p, body, size: 3.2pt, fill: luma(70), anchor: "center", angle: 0deg) = { let (f, a) = (fill, anchor); import cetz.draw: *; content(q(p), anchor: a, angle: angle, align(center, text(size * ts, fill: f, body))) }
#let room(q, x0, y0, x1, y1, fill, lab: none, size: 3.4pt, at: none) = {
  let f = fill
  import cetz.draw: *
  rect(q((x0, y0)), q((x1, y1)), fill: f, stroke: none)
  if lab != none { T(q, if at == none { ((x0 + x1) / 2, (y0 + y1) / 2) } else { at }, lab, size: size) }
}
#let poly(q, pts, fill) = { let f = fill; import cetz.draw: *; line(..pts.map(q), close: true, fill: f, stroke: none) }
#let wall(q, ..pts, w: 1.7pt, col: dark) = { import cetz.draw: *; line(..pts.pos().map(q), stroke: (paint: col, thickness: w, cap: "butt")) }
#let part(q, ..pts, col: dark) = wall(q, ..pts, w: 0.9pt, col: col)
#let dash(q, ..pts, col: amber, w: 0.7pt) = { import cetz.draw: *; line(..pts.pos().map(q), stroke: (paint: col, thickness: w, dash: "dashed")) }
#let gap(q, a, b, col: blue, w: 2.4pt) = { import cetz.draw: *; line(q(a), q(b), stroke: (paint: white, thickness: w + 0.6pt, cap: "butt")); line(q(a), q(b), stroke: (paint: col, thickness: 0.8pt, cap: "butt")) }
// a door: a = the hinge, b = the closed leaf's end, o = the open leaf's end
#let door(q, a, b, o, col: red) = {
  import cetz.draw: *
  line(q(a), q(b), stroke: (paint: white, thickness: 2.6pt, cap: "butt"))
  line(q(a), q(o), stroke: 0.9pt + col)
  line(..range(13).map(i => { let t = i * 7.5deg; q((a.at(0) + (b.at(0) - a.at(0)) * calc.cos(t) + (o.at(0) - a.at(0)) * calc.sin(t), a.at(1) + (b.at(1) - a.at(1)) * calc.cos(t) + (o.at(1) - a.at(1)) * calc.sin(t))) }), stroke: 0.35pt + col)
}
#let fix(q, x0, y0, x1, y1, lab, new: false, size: 2.8pt, angle: auto) = {
  import cetz.draw: *
  rect(q((x0, y0)), q((x1, y1)), fill: if new { rgb("#fde7c7") } else { white.transparentize(20%) }, stroke: (paint: if new { amber } else { luma(110) }, thickness: if new { 0.7pt } else { 0.35pt }))
  if lab != none { T(q, ((x0 + x1) / 2, (y0 + y1) / 2), lab, size: size, fill: if new { amber.darken(25%) } else { luma(80) }, angle: if angle == auto { if (y1 - y0) > (x1 - x0) * 1.3 { 90deg } else { 0deg } } else { angle }) }
}
#let dim(q, a, b, lab, col: accent, size: 3pt, side: 1) = {
  import cetz.draw: *
  line(q(a), q(b), stroke: 0.4pt + col, mark: (start: "|", end: "|", scale: 0.35))
  let vert = calc.abs(a.at(0) - b.at(0)) < 0.001
  T(q, ((a.at(0) + b.at(0)) / 2 + (if vert { 0.11 * side } else { 0 }), (a.at(1) + b.at(1)) / 2 - (if vert { 0 } else { 0.11 * side })), lab, size: size, fill: col, angle: if vert { 90deg } else { 0deg })
}
#let colm(q, cx, cy, w, d) = { import cetz.draw: *; rect(q((cx - w / 2, cy - d / 2)), q((cx + w / 2, cy + d / 2)), fill: dark, stroke: none) }
#let head(q, p, body, col: accent) = T(q, p, body, size: 4.4pt, fill: col, anchor: "west")
#let bar(p) = { import cetz.draw: *; line(p, (p.at(0) + 1, p.at(1)), stroke: 1pt + dark); content((p.at(0) + 0.5, p.at(1) - 0.2), text(ts * 3.4pt)[1 m]) }

// ---------- the tables ----------
#let st-col(s) = if s == "PASS" { accent } else if s == "NOTE" { amber } else { red }
#let sta(s) = text(fill: st-col(s), weight: "bold", s)
#let verdict-col(v) = if v == "RECOMMENDED" { accent } else if v == "OK WITH NOTE" { amber } else { red }
#let badge(v) = box(fill: verdict-col(v), inset: (x: 3pt, y: 1.6pt), radius: 1.5pt, text(fill: white, weight: "bold", v))
#let tbl(cols, heads, rows, size: 5.6pt) = table(columns: cols, inset: 2.2pt, stroke: 0.3pt + luma(185), fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f3f1ea") },
  ..heads.map(c => text(size + 0.3pt, weight: "bold", fill: accent, c)), ..rows.map(r => r.map(c => text(size, c))).flatten())
#let count(checks) = {
  let n(s) = checks.filter(c => c.at(3) == s).len()
  (n("PASS"), n("NOTE"), n("FAIL"))
}
#let count-text(checks) = { let (p, n, f) = count(checks); [#text(fill: accent, weight: "bold")[#p PASS]#if n > 0 [ · #text(fill: amber, weight: "bold")[#n NOTE]]#if f > 0 [ · #text(fill: red, weight: "bold")[#f FAIL]]] }

// =====================================================================================================================================
// ITEMS 1 and 8 · the ground-floor POWDER ROOM (x 0–2.75 × y 6.9–10.4; the opening on x 2.75, y 8.3–9.65)
// =====================================================================================================================================
#let pr = (x0: 0.125, x1: 2.65, n: 7.0, cd: 0.55)            // the room's clear faces west / east, its north face, the counter's depth
#let pr-w = pr.x1 - pr.x0                                     // 2.525 clear wide
#let comp-w = 1.35 - pr.x0                                    // the WC compartment's clear width: its east partition on x 1.4 (face 1.35)
// item 1: the compartment as today (its north partition on y 8.65, faces 8.6 / 8.7), the south wall y 10.4 (face 10.3)
#let i1 = (stand: 8.6 - (pr.n + pr.cd), comp-d: 10.3 - 8.7, pan: (0.125, 8.92, 0.68, 9.28), door: (9.5, 10.2), front: 1.35 - 0.68)
#let sight(a, b, x) = a.at(1) + (b.at(1) - a.at(1)) * (x - a.at(0)) / (b.at(0) - a.at(0))   // the y of the line a → b at x
#let i1-sight = sight((2.75, 9.65), (1.4, 9.5), 0.68)        // the lowest line through the opening and the door, at the pan's front
// item 8: the south wall y 9.9 (face 9.8); with item 1's counter the compartment must shorten
#let i8 = (s: 9.8, stand-long: 9.8 - 1.6 - 0.1 - (pr.n + pr.cd), comp-d: 1.25, stand: 9.8 - 1.25 - 0.1 - (pr.n + pr.cd), pan: (0.45, 9.25, 1.0, 9.8), door: (8.6, 9.3))
#let i8-sight = sight((2.75, 8.3), (1.4, 9.3), 1.0)          // the steepest line through the opening and the door, at the pan's front
#let west-base(q, south, ymax) = {
  import cetz.draw: *
  room(q, 0, 6.3, 2.25, 6.9, luma(225), lab: [lift])
  room(q, 2.25, 6.3, 4.25, ymax, circ, lab: [riwaq], at: (3.55, 7.3))
  room(q, 0, 6.9, 2.75, south, wet)
  room(q, 0, south, 2.75, ymax, off, lab: [office], at: (1.6, (south + ymax) / 2 + 0.15))
  wall(q, (0, 6.3), (0, ymax), w: 2.2pt); wall(q, (0, 6.9), (2.75, 6.9)); wall(q, (2.25, 6.3), (2.25, 6.9)); wall(q, (4.25, 6.3), (4.25, ymax), w: 0.6pt, col: luma(150))
  wall(q, (2.75, 6.9), (2.75, 8.3)); wall(q, (2.75, 9.65), (2.75, calc.min(10.8, ymax)))
  if ymax > 11.7 { wall(q, (2.75, 11.7), (2.75, ymax)); door(q, (2.75, 11.7), (2.75, 10.8), (1.85, 11.7)) }
  wall(q, (0, south), (2.75, south))
  gap(q, (2.75, 8.3), (2.75, 9.65))
  colm(q, 2.75, 7.9, 0.25, 0.5); colm(q, 2.75, 10.4, 0.25, 0.5); colm(q, 0, 7.9, 0.25, 0.6); colm(q, 0, 10.4, 0.25, 0.6)
  T(q, (2.95, 7.9), [C10], size: 2.6pt, anchor: "west"); T(q, (2.95, 10.4), [C11], size: 2.6pt, anchor: "west")
  T(q, (2.95, 8.97), [open 1.35], size: 2.8pt, fill: blue, anchor: "west")
}
#let pr-today(q) = {   // R-3
  part(q, (0, 8.65), (1.4, 8.65), (1.4, 10.4)); door(q, (0.55, 8.65), (1.25, 8.65), (0.55, 9.35))
  fix(q, 0.15, 7.0, 0.7, 8.45, [vanity · 2 basins 1.45]); fix(q, 0.5, 9.75, 1.05, 10.3, [WC]); fix(q, 0.15, 8.9, 0.45, 9.3, none)
  { import cetz.draw: *; rect(q((1.47, 8.72)), q((2.63, 10.28)), stroke: (paint: red, thickness: 0.5pt, dash: "dashed")) }
  T(q, (2.05, 9.95), [dead corner\ 1.2 × 1.6], size: 2.8pt, fill: red)
}
#let pr-counter(q) = { fix(q, pr.x0, pr.n, pr.x1, pr.n + pr.cd, [counter #r2(pr-w) · 2 basins · mirror], new: true); { import cetz.draw: *; for x in (0.76, 2.02) { circle(q((x, 7.28)), radius: (0.2, 0.14), stroke: 0.35pt + amber) } } }
#let pr-1(q) = {       // item 1: the counter north, the WC door on the compartment's east side at its south end, the pan on the west wall
  pr-counter(q)
  part(q, (0, 8.65), (1.4, 8.65), (1.4, 10.4)); door(q, (1.4, 10.2), (1.4, 9.5), (2.1, 10.2), col: amber)
  fix(q, ..i1.pan, [WC], new: true); fix(q, 0.15, 9.98, 0.5, 10.28, none, new: true)
  dash(q, (4.15, 9.8), (2.75, 9.65), (1.4, 9.5), (0.68, i1-sight), col: luma(90), w: 0.4pt)
  T(q, (3.5, 10.05), [sight line:\ the pan not seen], size: 2.6pt)
  dim(q, (0.8, 7.55), (0.8, 8.6), [#r2(i1.stand)])
  T(q, (2.05, 8.9), [WC lobby], size: 2.8pt, fill: amber.darken(20%))
}
#let pr-8(q) = {       // items 1 + 8: the south wall y 9.9: the compartment 1.25 deep, the pan on the south wall, the door on the east side
  pr-counter(q)
  part(q, (0, 8.5), (1.4, 8.5), (1.4, 9.9)); door(q, (1.4, 9.3), (1.4, 8.6), (2.1, 9.3), col: amber)
  fix(q, ..i8.pan, [WC], new: true)
  dash(q, (4.15, 7.26), (2.75, 8.3), (1.4, 9.3), (1.0, i8-sight), col: red, w: 0.5pt)
  T(q, (3.5, 8.25), [the pan's front\ in view], size: 2.6pt, fill: red)
  dim(q, (0.8, 7.55), (0.8, 8.45), [#r2(i8.stand)])
  dash(q, (0, 10.4), (2.75, 10.4)); T(q, (1.35, 10.62), [B13 · the column line y 10.4: no wall on it], size: 2.6pt, fill: amber.darken(20%))
  wall(q, (0, 9.9), (2.75, 9.9), col: amber)
}
#let sk1(length: 1.7cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let q = mk(0, 0, -0.3, 6.3); west-base(q, 10.4, 10.9); pr-today(q); head(q, (-0.3, 6.1), [TODAY (R-3) · basins west, WC door north])
  let q = mk(5.3, 0, -0.3, 6.3); west-base(q, 10.4, 10.9); pr-1(q); head(q, (-0.3, 6.1), [ITEM 1 · counter north, WC door east], col: amber)
  bar((0, -5.0))
})
#let sk8(length: 1.7cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let q = mk(0, 0, -0.3, 6.3); west-base(q, 10.4, 12.0); pr-today(q); head(q, (-0.3, 6.1), [TODAY (R-3) · the wall on y 10.4])
  dim(q, (-0.18, 7.0), (-0.18, 10.3), [3.30], side: -1); dim(q, (-0.18, 10.5), (-0.18, 12.0), [office 6.00 →], side: -1)
  let q = mk(5.3, 0, -0.3, 6.3); west-base(q, 9.9, 12.0); pr-8(q); head(q, (-0.3, 6.1), [ITEMS 1 + 8 · the wall on y 9.9], col: amber)
  dim(q, (-0.18, 7.0), (-0.18, 9.8), [2.80], side: -1); dim(q, (-0.18, 10.0), (-0.18, 12.0), [office 6.50 →], side: -1)
  bar((0, -6.1))
})
#let checks1 = (
  ([Counter and basins], [a 1.45 m vanity on the west wall], [a #r2(pr-w) m counter on the north (lift) wall, the two basins 1.26 apart, the mirror over it], "PASS"),
  ([Standing depth at the counter (≥ 0.90)], [1.95 to the east wall], [#r2(i1.stand) to the compartment (west half); open to the south (east half)], "PASS"),
  ([WC compartment], [#r2(comp-w) × #r2(i1.comp-d) clear; door 0.70 in its north side, opening in; the pan on the south wall], [the same #r2(comp-w) × #r2(i1.comp-d)\; door 0.70 on its EAST side at the south end (y 9.5–10.2), opening out flat onto the south wall; the pan on the WEST wall: a 0.80 zone, #r2(i1.front) in front (≥ 0.60)], "PASS"),
  ([South-east corner], [1.2 × 1.6 (1.9 m²): only the way round the compartment], [the WC's lobby: no dead corner], "PASS"),
  ([Sight line from the riwaq (opening y 8.3–9.65)], [the door faces north: only its edge is seen], [the door faces the opening. With it open the lowest line reaches y #r2(i1-sight) at the pan's front (the pan ends at y #r2(i1.pan.at(3))): the pan is NOT seen, the compartment's blank south wall is], "NOTE"),
  ([Wet walls], [the basins on the outer west wall], [the basins on the lift's RC wall: the pipes in a 0.10 lining, not chased (the counter then 0.65, standing #r2(i1.stand - 0.1)); the WC's stack in the west wall, under the first-floor suite bath's WC], "PASS"),
  ([Routes (≥ 1.0)], [the opening 1.35], [the opening 1.35; #r2(i1.stand) between the counter and the compartment], "PASS"),
)
#let checks8 = (
  ([Powder room, clear], [#r2(pr-w) × 3.30 = #r2(pr-w * 3.3) m²], [#r2(pr-w) × 2.80 = #r2(pr-w * 2.8) m² (−15 %)], "NOTE"),
  ([Office, clear], [#r2(pr-w) × 6.00 = #r2(pr-w * 6.0) m²], [#r2(pr-w) × 6.50 = #r2(pr-w * 6.5) m² (+#r2(pr-w * 0.5))], "PASS"),
  ([The riwaq opening y 8.3–9.65], [0.65 from the south wall's face], [0.15 from the new wall's face (y 9.8): it still fits], "PASS"),
  ([WC compartment with item 1's counter], [#r2(comp-w) × 1.60], [1.60 deep would leave #r2(i8.stand-long) at the counter (FAIL): so #r2(comp-w) × #r2(i8.comp-d), the pan back on the south wall, the door 0.70 on the east side (y 8.6–9.3) opening out; standing #r2(i8.stand)], "NOTE"),
  ([Sight line from the riwaq], [only the door's edge], [the door straight opposite the opening: with it open the line reaches y #r2(i8-sight) at the pan's front (the pan from y #r2(i8.pan.at(1))): the pan IS in view], "FAIL"),
  ([Walls on walls / beams], [on the column line C4–C11 (beam B13), under the first-floor wall], [0.5 north of the column line: a partition on the ground slab; B13 stays, hidden, in the office's ceiling; the first-floor wall of item 9 stands on this wall (wall on wall) but off the frame line], "NOTE"),
  ([Office door, windows, C11], [door y 10.8–11.7; windows from y 11.2], [unchanged; C11 (0.25 × 0.50) 0.15 south of the new corner, inside the wall's thickness: no jog], "PASS"),
)

// =====================================================================================================================================
// ITEM 9 · the first-floor SUITE BATH and SUITE DRESSING the same size (the wall y 10.4 → 9.9)
// =====================================================================================================================================
#let suite-base(q, mid) = {
  import cetz.draw: *
  room(q, 0, 6.3, 2.25, 6.9, luma(225), lab: [lift])
  room(q, 2.25, 6.3, 4.25, 7.9, circ, lab: [hall], at: (3.5, 7.1)); room(q, 2.75, 7.9, 4.25, 12.9, circ, lab: [suite\ passage], at: (3.5, 11.0))
  room(q, 0, 6.9, 2.75, mid, wet); room(q, 0, mid, 2.75, 12.9, dry); room(q, 0, 12.9, 4.25, 13.3, off, lab: [suite bedroom])
  wall(q, (0, 6.3), (0, 13.3), w: 2.2pt); wall(q, (0, 6.9), (2.75, 6.9)); wall(q, (2.25, 6.3), (2.25, 6.9)); wall(q, (4.25, 6.3), (4.25, 13.3)); wall(q, (2.75, 6.9), (2.75, 12.9))
  wall(q, (2.75, 7.9), (4.25, 7.9)); wall(q, (0, 12.9), (4.25, 12.9)); wall(q, (0, mid), (2.75, mid))
  door(q, (3.0, 7.9), (3.9, 7.9), (3.0, 8.8)); door(q, (4.1, 12.9), (3.2, 12.9), (4.1, 13.3))
  door(q, (2.75, 9.2), (2.75, 8.5), (2.05, 9.2)); gap(q, (2.75, 11.25), (2.75, 12.05))
  gap(q, (0, 8.2), (0, 8.8), w: 1.6pt); gap(q, (0, 11.2), (0, 11.8), w: 1.6pt)
  fix(q, 0.15, 7.0, 1.25, 8.1, [shower]); fix(q, 1.5, 7.0, 2.6, 7.55, [basin])
  fix(q, 0.15, 12.2, 2.6, 12.8, [wardrobe])
}
#let sk9(length: 1.6cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let q = mk(0, 0, -0.3, 6.3); suite-base(q, 10.4); head(q, (-0.3, 6.1), [TODAY (R-3) · bath 3.30 · dressing 2.30])
  fix(q, 0.15, 8.9, 0.8, 9.4, [WC]); fix(q, 0.15, 9.6, 1.85, 10.3, [tub]); fix(q, 0.15, 10.5, 2.6, 11.1, [wardrobe]); fix(q, 0.15, 11.2, 0.6, 12.1, [make-up])
  T(q, (2.0, 7.95), [suite bath], size: 3.2pt); T(q, (2.1, 11.65), [dressing], size: 3.2pt)
  dim(q, (-0.18, 7.0), (-0.18, 10.3), [3.30], side: -1); dim(q, (-0.18, 10.5), (-0.18, 12.8), [2.30], side: -1); dim(q, (1.3, 11.1), (1.3, 12.2), [aisle 1.10])
  let q = mk(5.3, 0, -0.3, 6.3); suite-base(q, 9.9); head(q, (-0.3, 6.1), [ITEM 9 · bath 2.80 · dressing 2.80], col: amber)
  wall(q, (0, 9.9), (2.75, 9.9), col: amber)
  fix(q, 0.15, 8.35, 0.8, 8.85, [WC], new: true); fix(q, 0.15, 9.1, 1.85, 9.8, [tub 1.70], new: true); fix(q, 0.15, 10.0, 2.6, 10.6, [wardrobe], new: true); fix(q, 0.15, 10.95, 0.6, 11.85, [make-up], new: true)
  T(q, (2.0, 7.95), [suite bath], size: 3.2pt); T(q, (2.1, 11.4), [dressing], size: 3.2pt)
  dim(q, (-0.18, 7.0), (-0.18, 9.8), [2.80], side: -1); dim(q, (-0.18, 10.0), (-0.18, 12.8), [2.80], side: -1); dim(q, (1.3, 10.6), (1.3, 12.2), [aisle 1.60])
  T(q, (3.5, 9.75), [on the GF wall\ of item 8], size: 2.6pt, fill: amber.darken(20%))
  bar((0, -7.4))
})
#let checks9 = (
  ([Clear sizes], [bath #r2(pr-w) × 3.30 = #r2(pr-w * 3.3) m²; dressing #r2(pr-w) × 2.30 = #r2(pr-w * 2.3) m²], [both #r2(pr-w) × 2.80 = #r2(pr-w * 2.8) m²: the same size], "PASS"),
  ([Bath fixtures], [shower 1.1 × 1.1, basin 1.1, WC, tub on the south wall], [the same four: the WC moves 0.55 north (a 0.80 zone in the 1.00 between the shower and the tub), the tub 1.70 × 0.70 on the new south wall], "PASS"),
  ([Bath door 0.70 (y 8.5–9.2)], [clear], [its swing 0.10 clear of the tub's end and clear of the basin], "PASS"),
  ([Dressing], [wardrobes on two walls, the aisle 1.10], [the aisle 1.60; the opening y 11.25–12.05 still on the aisle], "PASS"),
  ([Walls on walls / beams], [on the GF wall y 10.4 (the column line, B13)], [on the GF wall y 9.9 ONLY if item 8 is applied; without it: a new beam over the powder room], "NOTE"),
  ([Wet over wet], [the bath over the GF powder room], [the bath y 6.9–9.9 entirely over the powder room (y 6.9–9.9 with item 8), its WC over the GF WC compartment; the dressing over the dry office], "PASS"),
  ([Windows], [bath y 8.2–8.8, dressing y 11.2–11.8], [each stays inside its room], "PASS"),
)

// =====================================================================================================================================
// ITEM 2 · the MAID ROOM (x 11.975–14.3 × y 6.0–9.3): her door north on the west wall, the wardrobe beside it, the bed south
// =====================================================================================================================================
#let maid-base(q) = {
  import cetz.draw: *
  room(q, 10.775, 4.1, 14.5, 4.3, out); room(q, 10.55, 4.1, 10.775, 5.1, wet); room(q, 10.55, 5.1, 10.775, 6.5, shaft)
  poly(q, ((10.55, 6.5), (10.775, 6.5), (10.775, 4.3), (12.875, 4.3), (12.875, 6.0), (11.975, 6.0), (11.975, 7.9), (10.55, 7.9)), circ)
  T(q, (11.8, 5.15), [service passage]); T(q, (11.37, 7.45), [1.00 leg], size: 2.6pt)
  room(q, 12.875, 4.3, 14.3, 6.0, wet, lab: [maid bath], at: (13.75, 5.6)); room(q, 11.975, 6.0, 14.3, 9.3, dry)
  room(q, 10.55, 7.9, 11.975, 9.65, kit, lab: [kitchen]); room(q, 11.975, 9.3, 14.3, 9.65, kit)
  rect(q((10.55, 6.6)), q((11.975, 7.8)), fill: blue.transparentize(85%), stroke: none); T(q, (11.25, 7.05), [view from the\ liwan's opening], size: 2.5pt, fill: blue)
  wall(q, (10.775, 4.3), (14.3, 4.3), w: 2.2pt); wall(q, (14.3, 4.3), (14.3, 9.65), w: 2.2pt); wall(q, (10.775, 4.1), (10.775, 6.5)); wall(q, (10.55, 6.5), (10.775, 6.5))
  wall(q, (12.875, 4.3), (12.875, 6.0)); wall(q, (11.975, 6.0), (14.3, 6.0)); wall(q, (11.975, 6.0), (11.975, 9.3)); wall(q, (11.975, 9.3), (14.3, 9.3)); wall(q, (10.55, 7.9), (11.975, 7.9))
  door(q, (11.0, 4.3), (11.9, 4.3), (11.0, 5.2)); door(q, (13.9, 6.0), (13.2, 6.0), (13.9, 6.7))
  gap(q, (14.3, 4.6), (14.3, 5.1), w: 1.6pt); gap(q, (14.3, 6.6), (14.3, 7.15), w: 1.6pt); gap(q, (14.3, 7.9), (14.3, 9.04), w: 1.6pt)
  fix(q, 13.4, 4.45, 13.8, 5.15, none); fix(q, 13.0, 5.1, 13.45, 5.5, none)
  T(q, (11.45, 4.15), [outside door], size: 2.6pt)
}
#let sk2(length: 1.9cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let q = mk(0, 0, 10.55, 4.1); maid-base(q); head(q, (10.55, 3.9), [TODAY · door y 7.0–7.8])
  door(q, (11.975, 7.8), (11.975, 7.0), (12.775, 7.8))
  fix(q, 12.1, 6.1, 13.1, 6.7, [wardrobe]); fix(q, 12.75, 7.15, 14.15, 9.15, [bed 1.4 × 2.0]); fix(q, 12.1, 8.1, 12.7, 9.15, [desk])
  let q = mk(4.5, 0, 10.55, 4.1); maid-base(q); head(q, (10.55, 3.9), [ITEM 2 · door y 6.2–7.0], col: amber)
  door(q, (11.975, 6.2), (11.975, 7.0), (12.775, 6.2), col: amber)
  fix(q, 12.075, 7.05, 12.675, 8.05, [wardrobe 1.0], new: true); fix(q, 12.175, 8.2, 14.175, 9.2, [bed 1.0 × 2.0], new: true); fix(q, 13.575, 6.9, 14.175, 7.9, [desk], new: true)
  dim(q, (12.675, 7.55), (13.575, 7.55), [0.90])
  bar((0, -5.9))
})
#let checks2 = (
  ([Room, clear], [2.10 × 3.10 = 6.51 m²], [unchanged], "PASS"),
  ([Her door (west wall x 11.975)], [0.80 at y 7.0–7.8, at the end of the passage], [0.80 at y 6.2–7.0: 0.10 from the north wall's face, as far north as it goes; it opens in, flat against the north wall; off the passage's 1.00 leg], "PASS"),
  ([Wardrobe], [1.0 × 0.6 on the north wall (where the leaf now parks)], [1.0 × 0.6 on the west wall right next to the door (y 7.05–8.05), 0.90 clear in front], "PASS"),
  ([Bed, in the freed south part], [1.4 × 2.0 along the east wall], [across the south end: a 1.0 × 2.0 bed fits (0.10 spare in the 2.10 width). A 1.2 bed leaves the wardrobe 0.95; today's 1.4 bed only 0.75], "NOTE"),
  ([Door swings], [—], [her door and the bath's door (y 6.0) 0.33 apart; the desk under the north window clear of both], "PASS"),
  ([Escape casement (y 7.9–9.04)], [over the bed], [over the bed's east end: reached as today], "PASS"),
  ([View from the liwan's opening], [the whole door in the passage's view band (y 6.6–7.8)], [half of it (y 6.6–7.0): better, not hidden], "PASS"),
  ([Walls / beams], [a GF partition, no first-floor wall on it], [the same wall; beam B-R (y 6.5, soffit +3.15) passes over the door's head], "PASS"),
)

// =====================================================================================================================================
// ITEM 3 · the KITCHEN's door to the dining (on y 15): from x 11.5–12.6 to the east wall
// =====================================================================================================================================
#let kdoor = (12.95, 14.05)                                    // 1.10, a 0.125 nib to the east wall's face (14.175)
#let kit-base(q) = {
  import cetz.draw: *
  room(q, 8.8, 9.0, 8.95, 17.3, circ); room(q, 8.95, 9.0, 14.3, 15.0, kit, lab: [kitchen], at: (11.6, 12.3)); room(q, 11.975, 9.0, 14.3, 9.3, dry, lab: [maid room], size: 2.6pt)
  room(q, 8.95, 15.0, 14.3, 17.3, dry, lab: [dining], at: (13.1, 16.9))
  wall(q, (8.95, 9.0), (8.95, 15.0)); wall(q, (14.3, 9.0), (14.3, 17.3), w: 2.2pt); wall(q, (11.975, 9.3), (14.3, 9.3)); wall(q, (11.975, 9.0), (11.975, 9.3)); wall(q, (8.95, 15.0), (14.3, 15.0))
  gap(q, (8.95, 15.1), (8.95, 16.525)); colm(q, 8.95, 16.65, 0.25, 0.25); gap(q, (14.3, 13.2), (14.3, 14.4), w: 1.6pt); gap(q, (8.95, 11.0), (8.95, 12.4), w: 1.6pt)
  dash(q, (10.15, 9.0), (10.15, 15.0), col: luma(120), w: 0.4pt); T(q, (10.32, 11.2), [beam B-G], size: 2.5pt, angle: 90deg)
  fix(q, 9.05, 9.0, 9.65, 10.3, [sink]); fix(q, 9.05, 10.3, 9.65, 14.9, [west run 0.6]); fix(q, 12.45, 9.4, 13.15, 10.1, [fridge]); fix(q, 11.75, 9.4, 12.35, 10.0, [ovens])
  fix(q, 13.575, 10.3, 14.175, 11.0, none); fix(q, 13.575, 11.0, 14.175, 12.0, [hob])
  fix(q, 10.4, 16.0, 12.0, 17.3, [table])
}
#let sk3(length: 1.4cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let q = mk(0, 0, 8.8, 9.0); kit-base(q); head(q, (8.8, 8.75), [TODAY · door x 11.5–12.6])
  fix(q, 13.575, 12.0, 14.175, 14.9, [east run]); door(q, (11.5, 15.0), (12.6, 15.0), (11.5, 13.9))
  dim(q, (9.65, 15.25), (11.5, 15.25), [1.85], side: -1); dim(q, (12.6, 15.25), (13.575, 15.25), [0.98], side: -1)
  let q = mk(6.3, 0, 8.8, 9.0); kit-base(q); head(q, (8.8, 8.75), [ITEM 3 · door x #r2(kdoor.at(0))–#r2(kdoor.at(1))], col: amber)
  fix(q, 13.575, 12.0, 14.175, 13.8, [east run], new: true); fix(q, 9.65, 14.3, 12.85, 14.9, [new south run 3.20], new: true)
  door(q, (kdoor.at(1), 15.0), (kdoor.at(0), 15.0), (kdoor.at(1), 13.9), col: amber)
  dim(q, (9.05, 15.25), (12.85, 15.25), [3.80 free for a sideboard], side: -1)
  bar((0, -8.9))
})
#let checks3 = (
  ([The door, 1.10 on y 15], [x 11.5–12.6, in the middle of the wall], [x #r2(kdoor.at(0))–#r2(kdoor.at(1)): a 0.125 nib to the east wall's face; the leaf opens into the kitchen, flat on the east wall], "PASS"),
  ([Kitchen south wall free for counters], [1.85 + 0.98, cut by the door], [3.20 continuous (x 9.65–12.85), meeting the west run], "PASS"),
  ([East run], [to the south wall (with the hob)], [it ends at y 13.8: −1.10 m, a 1.1 × 1.1 landing at the door. Net counter ≈ +2.1 m], "PASS"),
  ([Kitchen's east window (y 13.2–14.4)], [over the counter], [it stays: half over the counter, half beside the door], "PASS"),
  ([Dining], [its north wall cut 2.45 + 1.58], [3.80 continuous for a sideboard; the door 0.40 clear of the chairs, a 1.6 m way along the east wall], "PASS"),
  ([View from the living], [the door 2.55 from the opening on x 8.95], [4.0 from it: the kitchen less seen from the living], "PASS"),
  ([Walls on walls / beams], [the y 15 wall under the first-floor wall; beam B-G bears on it at x 10.15], [the same wall; the opening moves away from B-G's bearing (1.35 → 2.8 m); its lintel bears on the east wall], "PASS"),
)

// =====================================================================================================================================
// ITEM 4 · the BACK LIWAN: the wall on x 8.95 (y 16.65–19.25) back
// =====================================================================================================================================
#let liwan-base(q) = {
  import cetz.draw: *
  room(q, 4.1, 14.8, 4.25, 19.45, circ); room(q, 4.25, 14.8, 8.95, 16.65, circ, lab: [double-height living]); room(q, 4.25, 16.65, 8.95, 19.25, sand)
  room(q, 8.95, 15.0, 14.3, 19.25, dry, lab: [dining], at: (13.2, 18.6)); room(q, 8.95, 13.8, 14.3, 15.0, kit, lab: [kitchen], at: (10.3, 14.4)); wall(q, (8.95, 13.8), (8.95, 15.0)); wall(q, (14.3, 13.8), (14.3, 15.0), w: 2.2pt); room(q, 4.25, 19.25, 14.3, 19.45, off)
  wall(q, (4.25, 14.8), (4.25, 19.25)); wall(q, (4.25, 19.25), (14.3, 19.25), w: 2.2pt); wall(q, (14.3, 14.8), (14.3, 19.45), w: 2.2pt); wall(q, (8.95, 15.0), (14.3, 15.0)); wall(q, (8.95, 14.8), (8.95, 15.1))
  door(q, (11.5, 15.0), (12.6, 15.0), (11.5, 13.9)); gap(q, (8.95, 15.1), (8.95, 16.525)); colm(q, 8.95, 16.65, 0.25, 0.25)
  dash(q, (4.25, 16.65), (8.825, 16.65)); T(q, (6.6, 16.5), [B3′ · upstand edge beam], size: 2.6pt, fill: amber.darken(20%))
  T(q, (9.3, 16.42), [C37], size: 2.6pt, anchor: "west"); dim(q, (9.25, 15.1), (9.25, 16.525), [1.43 clear])
  fix(q, 10.4, 16.0, 12.0, 18.0, [table]); fix(q, 4.35, 16.75, 5.1, 18.4, [bench])
}
#let sk4(length: 1.2cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let q = mk(0, 0, 4.1, 14.8); liwan-base(q); head(q, (4.1, 14.55), [TODAY (R-1) · open to the dining · L bench])
  dash(q, (8.95, 16.775), (8.95, 19.25)); T(q, (8.78, 17.6), [B-V only], size: 2.6pt, fill: amber.darken(20%), angle: 90deg)
  fix(q, 4.35, 18.4, 8.95, 19.15, [bench 0.75 · L: 6.35 m]); T(q, (6.9, 17.5), [back liwan 4.60 × 2.50])
  let q = mk(0, -6.4, 4.1, 14.8); liwan-base(q); head(q, (4.1, 14.55), [ITEM 4 · the wall back · U bench], col: amber)
  wall(q, (8.95, 16.775), (8.95, 19.25), col: amber, w: 2pt)
  fix(q, 4.35, 18.4, 8.85, 19.15, [bench 0.75 · U: 8.0 m], new: true); fix(q, 8.1, 16.75, 8.85, 18.4, [bench], new: true); T(q, (6.6, 17.5), [back liwan 4.50 × 2.50])
  T(q, (9.15, 17.9), [solid wall 2.5 m:\ sideboard], size: 2.6pt, fill: amber.darken(20%), anchor: "west")
  bar((0, -11.5))
})
#let checks4 = (
  ([The wall x 8.95, y 16.65–19.25], [none (R-1): the column C37 and the upstand beam B-V], [a 0.20 wall, 2.48 long, from C37 to the majlis wall; C37 becomes its end, B-V stays over it], "PASS"),
  ([Back liwan, clear], [4.60 × 2.50 = 11.50 m²], [4.50 × 2.50 = 11.25 m²], "PASS"),
  ([Bench 0.75], [an L on the south and west walls: 6.35 m, ≈ 10 seats], [a U on three walls: 8.0 m, ≈ 13 seats; 3.0 × 1.75 free floor], "PASS"),
  ([Dining's opening to the double height], [1.43 clear (the y 15 wall's face → C37)], [the same 1.43 (≥ 1.40)], "PASS"),
  ([Walls on walls / beams], [the first-floor loggia / family living wall on the beam B-V only], [on B-V AND on a ground-floor wall: wall on wall], "PASS"),
  ([Dining], [open to the liwan over 2.5 m; clear 5.13 × 4.05], [the same size; a 2.5 m solid west wall (sideboard, TV) and the sound separation back], "PASS"),
  ([Routes (≥ 1.0)], [dining → liwan direct], [dining → liwan through the 1.43 opening, round C37], "PASS"),
)

// =====================================================================================================================================
// ITEM 5 · the UTILITY under the stair: the electrical panel, the inverter and the batteries only
// =====================================================================================================================================
#let st = (r: 3.6 / 22, g: 0.28, land-y: 0.375, clear-n: -0.875, clear-s: 4.6, land: 1.25, w: (2.525 - 0.10) / 2)
#let hr(y) = if y < st.land-y { 1.65 } else if y > st.land-y + 10 * st.g { 3.40 } else { 1.80 + (y - st.land-y) * st.r / st.g - 0.15 * calc.sqrt(1 + calc.pow(st.r / st.g, 2)) }   // headroom under the half landing / the upper flight's soffit / the arrival slab
#let y-of(h) = st.land-y + (h - 1.80 + 0.15 * calc.sqrt(1 + calc.pow(st.r / st.g, 2))) * st.g / st.r
#let eq = (panel: (3.45, 4.25), inv: (2.2, 2.9), batt: (1.05, 2.05))                 // along the west wall (y)
#let util-base(q) = {
  import cetz.draw: *
  room(q, 0.125, 0.375, 1.3375, 4.6, rgb("#f6edd2")); room(q, 0.125, -0.875, 2.05, 0.375, rgb("#e8d9b0")); room(q, 2.05, -0.875, 2.65, 0.375, dry)
  room(q, 1.4375, 0.375, 2.65, 3.175, white); room(q, 1.4375, 3.175, 2.65, 4.6, circ, lab: [start\ strip], size: 2.8pt); room(q, 2.75, -1.15, 3.0, 4.85, circ)
  for i in range(11) { line(q((1.4375, 3.175 - i * st.g)), q((2.65, 3.175 - i * st.g)), stroke: 0.3pt + luma(150)) }
  T(q, (2.04, 1.75), [lower flight · UP north], size: 2.6pt, angle: 90deg); T(q, (2.35, -0.25), [coats], size: 2.6pt, angle: 90deg)
  wall(q, (0, -1.0), (0, 4.7), w: 2.2pt); wall(q, (0, -1.0), (2.75, -1.0), w: 2.2pt); wall(q, (0, 4.7), (2.75, 4.7)); wall(q, (2.75, -1.0), (2.75, 0.375), w: 0.9pt)
  part(q, (1.3875, 0.375), (1.3875, 4.6)); part(q, (2.05, -0.875), (2.05, 0.375)); part(q, (1.3875, 0.375), (2.65, 0.375)); part(q, (2.75, 0.375), (2.75, 3.175), col: luma(140))
  door(q, (1.3875, 3.3), (1.3875, 4.2), (2.2875, 3.3))
  for h in (2.0, 2.4, 3.0) { dash(q, (0.125, y-of(h)), (1.3375, y-of(h)), col: accent, w: 0.4pt); T(q, (1.3, y-of(h) - 0.1), [#r1(h) m], size: 2.5pt, fill: accent, anchor: "east") }
  dash(q, (0.125, 3.175), (1.3375, 3.175), col: accent, w: 0.4pt); T(q, (1.3, 3.3), [3.4 m], size: 2.5pt, fill: accent, anchor: "east")
  T(q, (1.08, -0.6), [under the half landing · 1.65 m], size: 2.6pt)
}
#let sk5(length: 1.35cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let q = mk(0, 0, -0.3, -1.15); util-base(q); head(q, (-0.3, -1.65), [TODAY (R-2)])
  T(q, (0.6, 2.4), [panel ·\ heater ·\ manifold], size: 2.8pt); T(q, (1.08, -0.2), [batteries + inverter], size: 2.8pt)
  let q = mk(3.9, 0, -0.3, -1.15); util-base(q); head(q, (-0.3, -1.65), [ITEM 5 · electrical only], col: amber)
  fix(q, 0.125, eq.panel.at(0), 0.33, eq.panel.at(1), none, new: true); T(q, (0.4, 3.85), [panel], size: 2.8pt, fill: amber.darken(25%), anchor: "west"); fix(q, 0.125, eq.inv.at(0), 0.4, eq.inv.at(1), none, new: true); T(q, (0.47, 2.5), [inverter], size: 2.8pt, fill: amber.darken(25%), anchor: "west"); fix(q, 0.125, eq.batt.at(0), 0.425, eq.batt.at(1), none, new: true); T(q, (0.5, 1.82), [batteries], size: 2.8pt, fill: amber.darken(25%), anchor: "west")
  T(q, (1.08, -0.2), [storage only], size: 2.8pt, fill: amber.darken(20%))
  line(q((1.0, -1.3)), q((1.0, -0.8)), stroke: 0.8pt + blue, mark: (end: "stealth", fill: blue, scale: 0.4)); T(q, (1.12, -1.22), [air in (low)], size: 2.6pt, fill: blue, anchor: "west")
  line(q((0.3, 4.43)), q((-0.3, 4.43)), stroke: 0.8pt + blue, mark: (end: "stealth", fill: blue, scale: 0.4)); T(q, (0.36, 4.43), [air out (high)], size: 2.6pt, fill: blue, anchor: "west")
  dim(q, (0.425, 1.4), (1.3375, 1.4), [0.91])
  // the section along the west half, looking west: horizontal = y (north left), vertical = level
  let s(y, z) = (8.3 + y, -6.0 + z * 1.0)
  head(mk(7.15, 0, 0, -1.15), (0, -1.65), [SECTION along the west half (looking west) · the headroom under the upper flight], col: amber)
  line(s(-1.0, 0), s(4.7, 0), stroke: 1pt + dark); line(s(-0.9375, 0), s(-0.9375, 3.7), stroke: 2.2pt + dark); line(s(4.65, 0), s(4.65, 3.7), stroke: 1.7pt + dark)
  rect(s(-0.875, 1.65), s(0.375, 1.80), fill: luma(120), stroke: none); rect(s(3.175, 3.40), s(4.6, 3.60), fill: luma(120), stroke: none); rect(s(3.175, 3.20), s(3.375, 3.40), fill: luma(120), stroke: none)
  line(s(0.375, 1.80), ..range(10).map(i => (s(0.375 + i * st.g, 1.80 + (i + 1) * st.r), s(0.375 + (i + 1) * st.g, 1.80 + (i + 1) * st.r))).join(), s(3.175, 3.60), s(3.175, hr(3.175)), s(0.375, hr(0.375)), close: true, fill: luma(200), stroke: 0.4pt + luma(110))
  rect(s(eq.batt.at(0), 0.15), s(eq.batt.at(1), 1.35), fill: rgb("#fde7c7"), stroke: 0.7pt + amber); content(s(1.55, 0.75), text(ts * 2.8pt, fill: amber.darken(25%))[batteries])
  rect(s(eq.inv.at(0), 1.1), s(eq.inv.at(1), 1.8), fill: rgb("#fde7c7"), stroke: 0.7pt + amber); content(s(2.55, 1.45), text(ts * 2.8pt, fill: amber.darken(25%))[inverter])
  rect(s(eq.panel.at(0) + 0.05, 1.2), s(eq.panel.at(1), 1.9), fill: rgb("#fde7c7"), stroke: 0.7pt + amber); content(s(3.87, 1.55), text(ts * 2.8pt, fill: amber.darken(25%))[panel])
  for y in (eq.batt.at(0), eq.inv.at(0)) { line(s(y, 0), s(y, hr(y)), stroke: (paint: accent, thickness: 0.4pt), mark: (start: "|", end: "|", scale: 0.35)); content(s(y - 0.11, hr(y) - 0.38), angle: 90deg, text(ts * 2.8pt, fill: accent)[#r2(hr(y))]) }
  line(s(3.28, 0), s(3.28, 3.20), stroke: (paint: accent, thickness: 0.4pt), mark: (start: "|", end: "|", scale: 0.35)); content(s(3.17, 2.35), angle: 90deg, text(ts * 2.8pt, fill: accent)[3.20 under B18′])
  line(s(4.47, 0), s(4.47, 3.40), stroke: (paint: accent, thickness: 0.4pt), mark: (start: "|", end: "|", scale: 0.35)); content(s(4.36, 2.3), angle: 90deg, text(ts * 2.8pt, fill: accent)[3.40])
  line(s(0.15, 0), s(0.15, 1.65), stroke: (paint: accent, thickness: 0.4pt), mark: (start: "|", end: "|", scale: 0.35)); content(s(0.04, 0.95), angle: 90deg, text(ts * 2.8pt, fill: accent)[1.65])
  rect(s(-1.0, 0.25), s(-0.875, 0.55), fill: blue, stroke: none); content(s(-0.8, 0.4), anchor: "west", text(ts * 2.6pt, fill: blue)[low louvre])
  rect(s(3.55, 2.8), s(4.35, 3.15), stroke: 0.8pt + blue); content(s(3.95, 2.6), text(ts * 2.6pt, fill: blue)[high louvre + fan])
  content(s(-0.25, 2.2), text(ts * 2.6pt, fill: luma(80))[half landing\ +1.80]); content(s(1.3, 3.1), text(ts * 2.6pt, fill: luma(80))[upper flight]); content(s(3.9, 3.75), text(ts * 2.6pt, fill: luma(80))[arrival +3.60])
  bar((0, -6.5))
})
#let checks5 = (
  ([What is in the room], [the panel, the heater, the manifold; the batteries and the inverter], [the panel, the inverter and the batteries ONLY: no water in the electrical room], "PASS"),
  ([Panel], [in the west half], [on the west wall under the arrival strip (y #r2(eq.panel.at(0))–#r2(eq.panel.at(1))): headroom 3.20–3.40, 1.0 m working space in front], "PASS"),
  ([Inverter], [under the half landing: 1.65 m], [on the west wall, y #r2(eq.inv.at(0))–#r2(eq.inv.at(1)): headroom #r2(hr(eq.inv.at(0)))–#r2(hr(eq.inv.at(1))) (≥ 2.0, 0.3 free above the unit)], "PASS"),
  ([Batteries], [under the half landing: 1.65 m, below a 2.0 m working height], [on the west wall, y #r2(eq.batt.at(0))–#r2(eq.batt.at(1)): headroom #r2(hr(eq.batt.at(0)))–#r2(hr(eq.batt.at(1)))\; slim packs ≤ 0.30 deep keep a 0.91 aisle. NOT under the landing], "NOTE"),
  ([Under the half landing (1.65 m)], [the batteries and the inverter], [storage only, and the low air inlet], "PASS"),
  ([Ventilation for the batteries], [none drawn], [a low louvre in the north wall (under the landing) and a high louvre + thermostat fan at the room's highest point (the west wall under the arrival slab, +2.8…+3.15: the small west window's place); the sloping soffit leads the warm air to it. To size with the supplier], "NOTE"),
  ([Fire: batteries under the only stair], [—], [RC flights and block walls round the room; a fire-rated self-closing door; a heat / smoke alarm inside; the code's capacity limit for a utility closet (IRC R328 as a guide: ≈ 40 kWh; to verify with the Saudi code and the supplier)], "NOTE"),
  ([The one door 0.90 (x 1.39, the start strip)], [y 3.3–4.2], [unchanged], "PASS"),
)

// =====================================================================================================================================
// ITEM 6 · the WATER VALVES: no central manifold; a main valve in each wet room, the house's main valve where the water enters
// =====================================================================================================================================
#let parse-pts(s) = s.split(";").map(t => t.trim()).filter(t => t != "").map(t => { let v = t.split(" ").filter(u => u != ""); (float(v.at(0)), float(v.at(1))) })
#let read-rooms(path) = csv(path, row-type: dictionary).filter(r => r.name != "" and not r.name.starts-with("#")).map(r => {
  let P = if r.pts.trim() != "" { parse-pts(r.pts) } else { let x = float(r.x); let y = float(r.y); let w = float(r.w); let d = float(r.d); ((x - w / 2, y - d / 2), (x + w / 2, y - d / 2), (x + w / 2, y + d / 2), (x - w / 2, y + d / 2)) }
  (name: r.name, P: P) })
#let GF = read-rooms("../data/rooms_gf.csv")
#let FF = read-rooms("../data/rooms_ff.csv")
#let is-wet(n) = ("Family powder", "Guest WC", "Guest basins", "Maid bath", "Laundry", "Kitchen", "Suite bath", "Bedroom 3 bath", "Bedroom 1 bath", "Family WC").any(k => n.starts-with(k))
#let is-open(n) = ("Courtyard", "South court").any(k => n.starts-with(k))
// (number, x, y, what)
#let valves-gf = ((1, 0.3, 7.25, [powder room]), (2, 3.0, 18.2, [guest WC]), (3, 2.55, 21.15, [guest basins]), (4, 13.1, 5.3, [maid bath]), (5, 9.15, 1.85, [laundry]), (6, 9.2, 9.5, [kitchen · under the sink]), (7, 14.1, 9.7, [outdoor counter and garden taps · inside the kitchen's east wall]))
#let valves-ff = ((8, 2.45, 7.15, [suite bath]), (9, 10.55, 0.55, [bath 3]), (10, 9.55, 3.2, [family WC + its basin]), (11, 11.5, 5.3, [bath 1]))
#let main-valve = (0.0, 9.05)                                   // where the site plan's supply pipe reaches the west wall
#let risers = ((0.5, 10.0, [west stack]), (10.5, 4.0, [chase]))
#let key-plan(q, rooms, valves, title, main: false) = {
  import cetz.draw: *
  for r in rooms { line(..r.P.map(q), close: true, fill: if is-wet(r.name) { rgb("#bcdcea") } else if is-open(r.name) { white } else { luma(238) }, stroke: 0.3pt + luma(140)) }
  line(..((0, -1.0), (10.775, -1.0), (10.775, 4.3), (14.3, 4.3), (14.3, 24.25), (0, 24.25)).map(q), close: true, stroke: 1.2pt + dark)
  for (x, y, l) in risers { rect(q((x - 0.25, y - 0.25)), q((x + 0.25, y + 0.25)), fill: blue, stroke: none) }
  if main {
    line(q((-1.6, 24.9)), q((-1.6, main-valve.at(1))), q((0.3, main-valve.at(1))), stroke: (paint: blue, thickness: 0.9pt, dash: "dashed"))
    circle(q(main-valve), radius: 0.55, fill: red, stroke: 0.6pt + white); content(q(main-valve), text(ts * 3.4pt, fill: white, weight: "bold")[M])
    content(q((-1.9, 15.0)), angle: 90deg, text(ts * 3pt, fill: blue)[supply pipe from the tank (site plan)])
  }
  for (n, x, y, l) in valves { circle(q((x, y)), radius: 0.44, fill: amber, stroke: 0.5pt + white); content(q((x, y)), text(ts * 3pt, fill: white, weight: "bold")[#n]) }
  content(q((7.15, -1.9)), text(ts * 4.4pt, weight: "bold", fill: amber)[#title])
}
#let sk6(length: 0.5cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  key-plan(mk(0, 0, -2.6, -2.6), GF, valves-gf, [GROUND FLOOR], main: true)
  key-plan(mk(18.5, 0, -1.4, -2.6), FF, valves-ff, [FIRST FLOOR])
  line((0, -28.2), (5, -28.2), stroke: 1pt + dark); content((2.5, -29.0), text(ts * 3.4pt)[5 m])
  circle((8.5, -28.3), radius: 0.55, fill: red, stroke: none); content((9.4, -28.3), anchor: "west", text(ts * 3.2pt)[the house's main valve])
  circle((20, -28.3), radius: 0.48, fill: amber, stroke: none); content((20.8, -28.3), anchor: "west", text(ts * 3.2pt)[a room's valve set (hot + cold)])
  rect((30.6, -28.6), (31.2, -28.0), fill: blue, stroke: none); content((31.6, -28.3), anchor: "west", text(ts * 3.2pt)[riser])
})
#let checks6 = (
  ([A valve set in each wet room], [one central manifold under the stair], [11 sets (hot + cold), each INSIDE its room on its wet wall, in an access box: ground floor: (1) powder room, (2) guest WC, (3) guest basins, (4) maid bath, (5) laundry, (6) kitchen, (7) outdoor counter and garden taps; first floor: (8) suite bath, (9) bath 3, (10) family WC + basin, (11) bath 1], "PASS"),
  ([The house's main valve], [at the manifold], [where the supply pipe reaches the house: the west wall at the powder room (y ≈ 9.0, the site plan's pipe): a ground box outside + a stop valve inside, in the WC compartment's west wall lining], "PASS"),
  ([No water in the electrical room], [the heater and the manifold beside the panel], [none (item 5)], "PASS"),
  ([Risers], [from the manifold], [two, as drawn today: the west stack (powder room ↔ suite bath) and the chase in the family WC's corner (laundry → roof); 10 and 11 sit back to back at the chase (item 7)], "PASS"),
  ([Heater on the roof], [the heater under the stair], [a valve set at the heater and at the tank; hot water comes DOWN the risers: the longest run (roof → guest basins) ≈ 30 m: a circulation loop, or the wait accepted (the plumbing engineer)], "NOTE"),
  ([Hidden joints], [a manifold has none (one pipe per room)], [a branched system has tees: keep every tee inside a valve box or an accessible ceiling, none in a floor screed], "NOTE"),
)

// =====================================================================================================================================
// ITEM 7 · the first-floor FAMILY WC BASIN (x 8.95–10.35 × y 4.30–5.5): the basin on the east wall
// =====================================================================================================================================
#let wcb-base(q) = {
  import cetz.draw: *
  room(q, 7.6, 2.15, 7.75, 6.65, dry); room(q, 7.75, 2.15, 8.95, 4.3, dry, lab: [room 3's\ entry]); room(q, 7.75, 4.3, 8.95, 6.65, circ, lab: [the leg], at: (8.35, 6.0)); room(q, 8.95, 6.5, 12.35, 6.65, circ)
  room(q, 8.95, 2.15, 10.775, 2.3, wet); room(q, 8.95, 2.3, 10.775, 4.3, wet, lab: [family WC], at: (9.6, 3.0)); room(q, 8.95, 4.3, 10.35, 5.5, rgb("#e8f1f5")); room(q, 8.95, 5.5, 10.35, 6.5, shaft, lab: [malqaf shaft])
  room(q, 10.35, 4.3, 12.2, 6.5, wet, lab: [bath 1], at: (11.75, 5.7)); room(q, 10.775, 2.15, 12.35, 4.3, out, lab: [outside (the step)]); room(q, 12.2, 4.3, 12.35, 6.5, dry)
  wall(q, (7.75, 2.15), (7.75, 6.5)); wall(q, (7.75, 4.3), (8.95, 4.3)); wall(q, (8.95, 2.15), (8.95, 4.4)); wall(q, (8.95, 5.4), (8.95, 6.5)); wall(q, (8.95, 2.3), (10.775, 2.3))
  wall(q, (10.775, 2.15), (10.775, 4.3), w: 2.2pt); wall(q, (8.95, 4.3), (10.775, 4.3)); wall(q, (10.775, 4.3), (12.35, 4.3), w: 2.2pt); wall(q, (8.95, 5.5), (10.35, 5.5)); wall(q, (10.35, 4.3), (10.35, 6.5)); wall(q, (8.95, 6.5), (12.2, 6.5)); wall(q, (12.2, 4.3), (12.2, 6.5))
  gap(q, (7.75, 4.45), (7.75, 5.35)); door(q, (7.9, 4.3), (8.8, 4.3), (7.9, 3.4)); door(q, (9.1, 4.3), (9.8, 4.3), (9.1, 3.6)); door(q, (12.2, 5.9), (12.2, 5.2), (11.5, 5.9)); gap(q, (8.95, 4.4), (8.95, 5.4))
  fix(q, 10.2, 2.45, 10.65, 3.1, [WC]); rect(q((10.3, 3.8)), q((10.7, 4.2)), fill: luma(150), stroke: none); T(q, (10.5, 3.6), [chase], size: 2.6pt)
  fix(q, 10.45, 5.45, 11.35, 6.4, [shower]); fix(q, 10.85, 4.45, 11.35, 5.1, [WC]); fix(q, 11.5, 4.45, 12.05, 4.9, none)
  T(q, (7.67, 5.95), [kids' room], size: 2.5pt, angle: 90deg); T(q, (7.95, 4.9), [kids' door], size: 2.5pt, fill: blue, angle: 90deg)
}
#let sk7(length: 1.7cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let q = mk(0, 0, 7.6, 2.15); wcb-base(q); head(q, (7.6, 1.95), [TODAY · the counter on the malqaf's wall])
  fix(q, 9.05, 5.0, 10.25, 5.4, [counter 1.20 · mirror]); dim(q, (9.45, 4.4), (9.45, 5.0), [0.60])
  let q = mk(5.3, 0, 7.6, 2.15); wcb-base(q); head(q, (7.6, 1.95), [ITEM 7 · the counter on the east wall], col: amber)
  fix(q, 9.85, 4.4, 10.25, 5.4, [counter 1.00], new: true); dim(q, (9.05, 5.05), (9.85, 5.05), [0.80]); dash(q, (10.3, 4.65), (10.3, 4.22), w: 0.9pt)
  bar((0, -4.9))
})
#let checks7 = (
  ([Basin area, clear], [1.20 × 1.00], [unchanged], "PASS"),
  ([Counter and mirror], [1.20 × 0.40 on the south wall = the malqaf shaft's wall], [1.00 × 0.40 on the east wall x 10.35 (one basin either way)], "PASS"),
  ([Standing depth], [0.60, right in front of the WC's door], [0.80, beside the WC door's opening], "PASS"),
  ([The malqaf shaft's wall], [the mirror, the fixings and the pipes on it], [nothing on it: no fixing or pipe into the air shaft], "PASS"),
  ([Wet wall / walls on beams], [—], [the x 10.35 wall (on beam B-E), back to back with bath 1; 0.2–1.2 m to the chase in the family WC's corner], "PASS"),
  ([The opening to the leg 1.00, the WC's door 0.70], [clear], [unchanged, clear of the counter (0.05 from the door's jamb)], "PASS"),
  ([View from the leg], [the user seen from the side], [the user's back; the mirror faces the leg and the kids' room door], "NOTE"),
)

// =====================================================================================================================================
// ITEM 10 · the STAIR (x 0–2.75 × y −1.0–4.7, flipped in R-2) against the comfort targets
// =====================================================================================================================================
#let sr = (H: 3.6, n: 22, clear: 4.6 + 0.875, beam: 3.20, finish: 0.08, g-new: 0.30)
#let comfort = (rise: 0.165, going: 0.30, sum: (0.60, 0.65), width: 1.10, head: 2.10)
#let strip(g) = sr.clear - st.land - 10 * g                     // the start / arrival strip left in the same well
#let head6 = sr.beam - 6 * st.r                                 // tread 6 under the trimmer B16′
#let lengthen = 10 * (sr.g-new - st.g)                          // the well's lengthening if the strip is to stay as it is
#let stair-plan(q, g, col) = {
  import cetz.draw: *
  let y1 = st.land-y + 10 * g
  room(q, 0.125, -0.875, 2.65, 0.375, sand, lab: [half landing +1.80 · #r2(st.land)]); room(q, 0.125, 0.375, 2.65, y1, white); room(q, 0.125, y1, 2.65, 4.6, circ, lab: [strip #r2(strip(g))], at: (1.39, (y1 + 4.6) / 2))
  for i in range(11) { line(q((1.4375, y1 - i * g)), q((2.65, y1 - i * g)), stroke: 0.3pt + luma(120)); line(q((0.125, 0.375 + i * g)), q((1.3375, 0.375 + i * g)), stroke: 0.3pt + luma(120)) }
  line(q((1.3375, 0.375)), q((1.3375, y1)), q((1.4375, y1)), q((1.4375, 0.375)), close: true, fill: luma(170), stroke: none)
  wall(q, (0, -1.0), (0, 4.7), w: 2.2pt); wall(q, (0, -1.0), (2.75, -1.0), w: 2.2pt); wall(q, (0, 4.7), (2.75, 4.7)); wall(q, (2.75, -1.0), (2.75, 0.375), w: 0.9pt); part(q, (2.75, 0.375), (2.75, y1), col: luma(140))
  line(q((2.04, y1 - 0.15)), q((2.04, 0.6)), stroke: 0.7pt + red, mark: (end: "stealth", fill: red, scale: 0.4)); line(q((0.73, 0.6)), q((0.73, y1 - 0.15)), stroke: 0.7pt + red, mark: (end: "stealth", fill: red, scale: 0.4))
  T(q, (2.33, 2.5), [lower flight · UP], size: 2.8pt, fill: red, angle: 90deg); T(q, (0.44, 2.5), [upper flight · UP], size: 2.8pt, fill: red, angle: 90deg)
  dash(q, (1.4375, 1.675), (2.65, 1.675), col: accent, w: 0.6pt); T(q, (2.85, 1.675), [B16′], size: 2.5pt, fill: accent, anchor: "west")
  dim(q, (3.8, 0.375), (3.8, y1), [10 × #r2(g) = #r2(10 * g)], col: col); dim(q, (3.8, y1), (3.8, 4.6), [#r2(strip(g))], col: col); dim(q, (3.8, -0.875), (3.8, 0.375), [#r2(st.land)], col: col)
  dim(q, (0.125, 4.95), (1.3375, 4.95), [#r2(st.w)], col: col, side: -1)
  T(q, (3.0, 4.05), [riwaq /\ hall], size: 2.5pt, anchor: "west")
}
#let sk10(length: 1.8cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let q = mk(0, 0, -0.3, -1.15); stair-plan(q, st.g, accent); head(q, (-0.3, -1.4), [TODAY · going #r2(st.g)])
  let q = mk(5.0, 0, -0.3, -1.15); stair-plan(q, sr.g-new, amber); head(q, (-0.3, -1.4), [OPTION A · going #r2(sr.g-new), same well], col: amber)
  bar((0, -6.6))
})
#let ok(b) = if b { sta("PASS") } else { sta("FAIL") }
#let stair-rows(g) = (
  (sr.H / sr.n <= comfort.rise, g >= comfort.going, 2 * sr.H / sr.n + g >= comfort.sum.at(0) and 2 * sr.H / sr.n + g <= comfort.sum.at(1), st.w >= comfort.width, head6 - sr.finish >= comfort.head, strip(g) >= st.w and st.land >= st.w)
)
#let stair-table(size: 5.8pt) = {
  let a = stair-rows(st.g); let b = stair-rows(sr.g-new)
  tbl((auto, auto, 1fr, 1fr, 1fr), ([Stair], [Comfort target], [Today (R-2)], [Option A · going 0.30 in the SAME well], [Option B · the well #r2(lengthen) m longer]), (
    ([Risers], [≤ #str(comfort.rise)], [#sr.n × #str(calc.round(sr.H / sr.n, digits: 4)) (3.60 m, 11 per flight) #ok(a.at(0))], [the same #ok(b.at(0))], [the same #ok(b.at(0))]),
    ([Going], [≥ #r2(comfort.going)], [#r2(st.g) (10 per flight = #r2(10 * st.g)) #ok(a.at(1))], [#r2(sr.g-new) (10 = #r2(10 * sr.g-new)) #ok(b.at(1))], [#r2(sr.g-new) #ok(b.at(1))]),
    ([2R + G], [#r2(comfort.sum.at(0))–#r2(comfort.sum.at(1))], [#str(calc.round(2 * sr.H / sr.n + st.g, digits: 3)) #ok(a.at(2))], [#str(calc.round(2 * sr.H / sr.n + sr.g-new, digits: 3)) #ok(b.at(2))], [the same #ok(b.at(2))]),
    ([Flight width], [≥ #r2(comfort.width)], [#r2(st.w) clear (1.13 between the handrails) #ok(a.at(3))], [the same #ok(b.at(3))], [the same #ok(b.at(3))]),
    ([Headroom], [≥ #r2(comfort.head)], [#r2(head6) structural, #r2(head6 - sr.finish) with the finish (tread 6 under the trimmer B16′; open above the rest) #ok(a.at(4))], [the same: tread 6 still ends under B16′, which does not move #ok(b.at(4))], [the same #ok(b.at(4))]),
    ([Landings (≥ the flight's width)], [≥ #r2(st.w)], [half landing #r2(st.land), start / arrival strip #r2(strip(st.g)) #ok(a.at(5))], [half landing #r2(st.land), strip #r2(strip(sr.g-new)): #r2(strip(sr.g-new) - st.w) spare #ok(b.at(5))], [half landing #r2(st.land), strip #r2(strip(st.g)) #ok(true)]),
    ([Pitch], [—], [#r1(calc.atan(st.r / st.g).deg())°], [#r1(calc.atan(st.r / sr.g-new).deg())°], [#r1(calc.atan(st.r / sr.g-new).deg())°]),
    ([Effect], [—], [—], [NOTHING moves outside the well: the lift, the powder room and the office as they are. Inside: the first / top riser 0.20 south (y 3.175 → 3.375), the trimmer B18′ with it, B17′ 0.20 longer, the opening to the hall 1.43 → 1.23, the utility's door y 3.45–4.35], [the stair's south wall y 4.7 → 4.9: the lift 0.20 south, the powder room 3.30 → 3.10 clear (2.60 with item 8) or the office 0.20 shorter; the columns C2 / C9 and beam B11 move; on the first floor the suite bath 0.20 shorter]),
  ), size: size)
}

// =====================================================================================================================================
// THE ITEMS as data, the blocks and the summary
// =====================================================================================================================================
#let items = (
  (n: "1", floor: "GF", title: [Powder room: the basins on the north wall, the WC door on the east side], sk: sk1, checks: checks1, verdict: "OK WITH NOTE",
    key: [vanity 1.45 m (west) → counter #r2(pr-w) m (north); the WC door north → east; the dead corner 1.9 m² → the WC's lobby],
    why: [The counter and the lobby work, but the WC's door then faces the riwaq opening: put it at the compartment's south end with the pan on the west wall, so the pan is never seen.],
    side: [First floor: none (the suite bath's WC is already on the west wall, over the new pan: one stack). The lift's RC wall takes a 0.10 lining for the pipes.],
    variant: [*1b (keeps the sight-line rule in full):* the counter north as asked, the WC door left in the north partition, and a full-height linen cupboard 1.2 × 0.6 in the south-east corner.]),
  (n: "2", floor: "GF", title: [Maid room: the door north on her west wall, the wardrobe beside it, the bed south], sk: sk2, checks: checks2, verdict: "RECOMMENDED",
    key: [her door y 7.0–7.8 → y 6.2–7.0; the wardrobe north wall → west wall; the bed along the east wall → across the south end; the room 2.10 × 3.10 unchanged],
    why: [Everything fits and her door half leaves the view from the liwan; the bed across the south end must be a single (1.0 × 2.0) to keep a 1.0 m wardrobe.],
    side: [None on the kitchen (the fridge and the ovens on her south wall stay), the bath, the passage or the first floor.],
    variant: none),
  (n: "3", floor: "GF", title: [Kitchen: the door to the dining next to the east wall], sk: sk3, checks: checks3, verdict: "RECOMMENDED",
    key: [the door x 11.5–12.6 → x #r2(kdoor.at(0))–#r2(kdoor.at(1))\; the south wall free for counters 1.85 + 0.98 → 3.20 m continuous],
    why: [About 2.1 m more counter net, a continuous dining wall for a sideboard, and the opening moves away from beam B-G's bearing.],
    side: [The east run stops 1.1 m short of the south wall. Dining: the door in its north-east corner, clear of the table. First floor: none.],
    variant: none),
  (n: "4", floor: "GF", title: [Back liwan: the wall to the dining back, the bench a U], sk: sk4, checks: checks4, verdict: "RECOMMENDED",
    key: [no wall on x 8.95 (R-1) → a 0.20 wall y 16.65–19.25; the liwan 4.60 → 4.50 × 2.50; the bench L 6.35 m → U 8.0 m; the dining's opening 1.43 clear],
    why: [The first-floor wall stands on a wall again (and on B-V), the U bench seats about 13, and the dining gets its west wall and its quiet back.],
    side: [The column C37 and the beam B-V stay as built in R-1 (B-V may become a plain beam). The dining and the liwan are no longer one space.],
    variant: none),
  (n: "5", floor: "GF", title: [Utility under the stair: the panel, the inverter and the batteries only], sk: sk5, checks: checks5, verdict: "OK WITH NOTE",
    key: [panel + heater + manifold + batteries + inverter → the panel, the inverter, the batteries; headroom at each #r2(hr(eq.batt.at(0))) / #r2(hr(eq.inv.at(0))) / 3.40 m],
    why: [A dry electrical room is right; but the batteries go on the west wall where the headroom is ≥ 2.0 m (not under the 1.65 m landing), with a low and a high louvre and a fire-rated door.],
    side: [The small west window at the arrival strip (y 3.5–4.4) becomes the high louvre. The heater on the roof: items 6 and the roof study.],
    variant: [*5b (the safest):* the batteries in a weatherproof cabinet outside, on the north wall beside the stair; only the panel and the inverter under the stair.]),
  (n: "6", floor: "GF + FF", title: [Water valves: one valve set in each wet room, the house's main valve at the entry], sk: sk6, checks: checks6, verdict: "RECOMMENDED",
    key: [one central manifold → 11 room valve sets (7 on the ground floor, 4 on the first) + the house's main valve on the west wall at the powder room],
    why: [Each room can be shut off from inside it and the electrical room stays dry; keep every tee accessible and decide the hot-water wait from the roof heater.],
    side: [The site plan's supply pipe already ends at this wall (it was drawn to the old utility room): no change outside.],
    variant: none),
  (n: "8", floor: "GF", title: [Powder room / office wall from y 10.4 to y 9.9], sk: sk8, checks: checks8, verdict: "OK WITH NOTE",
    key: [powder room #r2(pr-w) × 3.30 → 2.80 clear (#r2(pr-w * 3.3) → #r2(pr-w * 2.8) m²); office 6.00 → 6.50 long (#r2(pr-w * 6.0) → #r2(pr-w * 6.5) m²)],
    why: [It fits (the opening keeps a 0.15 nib), but the powder room loses 15 % and the wall leaves the column line; with item 1 the WC compartment drops to 1.25 and its pan comes into view (unless its door stays north: 8b). Worth it only together with item 9.],
    side: [First floor: it is the base of item 9 (wall on wall). Structure: B13 stays on the column line, hidden in the office's ceiling.],
    variant: [*8b (if 8 and 9 are applied):* keep the WC's door in the north partition as a sliding leaf (the pan on the south wall, the compartment 1.22 × 1.25): the sight-line FAIL goes; the south-east corner takes a cupboard.]),
  (n: "7", floor: "FF", title: [Family WC basin: on the east wall, not on the malqaf's wall], sk: sk7, checks: checks7, verdict: "RECOMMENDED",
    key: [the counter 1.20 on the south (malqaf) wall → 1.00 on the east wall x 10.35; the standing depth 0.60 → 0.80],
    why: [The air shaft's wall stays untouched, the basin shares one wet wall with bath 1 right beside the chase, and the standing place is deeper.],
    side: [Ground floor: none (the basin stays over the laundry / the chamber's north edge). Bath 1: unchanged.],
    variant: none),
  (n: "9", floor: "FF", title: [Suite bath and suite dressing the same size (the wall y 10.4 → 9.9)], sk: sk9, checks: checks9, verdict: "OK WITH NOTE",
    key: [bath #r2(pr-w) × 3.30 → 2.80; dressing #r2(pr-w) × 2.30 → 2.80 (both #r2(pr-w * 2.8) m²); the dressing's aisle 1.10 → 1.60],
    why: [Both rooms work at 2.53 × 2.80 and every fixture fits; it is wall on wall only if item 8 is applied on the ground floor.],
    side: [Ground floor: needs item 8 (and its price in the powder room). The dressing / bedroom wall y 12.9 and beam B-X: unchanged.],
    variant: none),
)
#let item(n) = items.find(i => i.n == n)
#let item-block(n, length: auto, size: 6.4pt) = {
  let it = item(n)
  block(breakable: false, width: 100%, stroke: 0.4pt + luma(190), radius: 2pt, inset: 5pt, fill: white.transparentize(40%), {
    text(9pt, weight: "bold", fill: accent)[#it.n · #it.title] + h(4pt) + text(6pt, fill: luma(110))[#it.floor]
    v(2pt)
    align(center, if length == auto { (it.sk)() } else { (it.sk)(length: length) })
    v(2pt)
    tbl((0.9fr, 1.1fr, 2fr, auto), ([Check], [Before], [After], []), it.checks.map(c => (c.at(0), c.at(1), c.at(2), sta(c.at(3)))), size: size)
    v(1pt)
    text(size + 0.4pt)[*Side effects:* #it.side]
    if it.variant != none { linebreak(); text(size + 0.4pt)[#it.variant] }
    v(1pt)
    text(size + 0.8pt)[#badge(it.verdict) #h(3pt) #it.why]
  })
}
#let stair-verdict = "OK WITH NOTE"
#let stair-why = [Four of the five targets pass; the going (#r2(st.g)) is below #r2(comfort.going). Option A reaches #r2(sr.g-new) inside the same well by taking #r2(lengthen) m from the start / arrival strip (#r2(strip(st.g)) → #r2(strip(sr.g-new)), still ≥ the flight's #r2(st.w)): no lengthening is needed.]
#let stair-block(length: auto, size: 6.4pt) = block(breakable: false, width: 100%, stroke: 0.4pt + luma(190), radius: 2pt, inset: 5pt, fill: white.transparentize(40%), {
  text(9pt, weight: "bold", fill: accent)[10 · The stair against the comfort targets] + h(4pt) + text(6pt, fill: luma(110))[GF + FF]
  v(2pt)
  align(center, if length == auto { sk10() } else { sk10(length: length) })
  v(2pt)
  stair-table(size: size)
  v(1pt)
  text(size + 0.8pt)[#badge(stair-verdict) #h(3pt) #stair-why]
})
#let summary-table(size: 6pt) = tbl((auto, 1.25fr, 2.2fr, auto, auto, 2.6fr),
  ([Item], [Proposal], [Before → after (key size)], [Checks], [Verdict], [Why]),
  ("1", "2", "3", "4", "5", "6", "8", "7", "9").map(n => { let it = item(n); ([*#it.n* #text(fill: luma(120))[#it.floor]], it.title, it.key, count-text(it.checks), badge(it.verdict), it.why) })
  + (([*10* #text(fill: luma(120))[stair]], [The stair against the comfort targets], [going #r2(st.g) → #r2(sr.g-new) (option A, the same well); the strip #r2(strip(st.g)) → #r2(strip(sr.g-new))], [#text(fill: accent, weight: "bold")[4 PASS] · #text(fill: red, weight: "bold")[1 FAIL] today], badge(stair-verdict), stair-why),),
  size: size)
#let intro = [*Nothing is applied.* The design files (data/rooms\_\*.csv, design\_gf.typ, design\_ff.typ, the ground- and first-floor studies) are as R-3 left them. Each proposal is drawn before / after and checked: walls on walls or beams, door clearances and swings, fixture clearances, no dead corners, routes ≥ 1.0 m. *Amber = what changes.* The owner decides; a later step applies the chosen ones. Items 8 and 9 go together (one wall on both floors); item 1 and item 8 pull against each other in the powder room.]

#let hang = [
  #text(10pt, weight: "bold", fill: accent)[How the items hang together]
  #set text(7.5pt)
  - *Free-standing, recommended:* 2 (maid room), 3 (kitchen door), 4 (back liwan wall), 6 (valves), 7 (family WC basin). None of them touches another room's size or the other floor.
  - *5 (utility)* depends on 6 (no manifold, no heater under the stair) and on where the batteries finally go: on the west wall under the upper flight (drawn), or outside (5b).
  - *8 and 9 are one decision:* one wall on both floors, y 10.4 → 9.9. It gives the first floor two equal rooms (2.53 × 2.80) and the office 0.5 m; it costs the powder room 0.5 m and takes the wall off the column line C4–C11 (still wall on wall).
  - *1 and 8 pull against each other:* the 2.5 m counter on the north wall needs ≥ 0.90 m in front of it, so with the wall on y 9.9 the WC compartment drops from 1.60 to 1.25 deep; with its door on the east side the pan is then in view from the riwaq. Either apply 1 alone (the wall stays on y 10.4), or apply 8 + 9 with the WC's door kept north (8b).
  - *10 (stair):* option A needs no room outside the well, so it does not interact with 1, 5, 8 or 9; only the utility's door shifts 0.15 south inside the start strip.
]
// the ten sketches as thumbnails for the presentation's sheet (each scaled to fit w × h)
#let thumb(n, w: 7.4cm, h: 5.4cm) = {
  let sk = if n == "10" { sk10 } else { item(n).sk }
  let vd = if n == "10" { stair-verdict } else { item(n).verdict }
  block(width: w, breakable: false, {
    text(5.6pt, weight: "bold", fill: verdict-col(vd))[#n · #vd]
    v(1pt)
    context { let m = measure(sk()); let f = calc.min(w / m.width, h / m.height); align(center, scale(f * 100%, reflow: true, sk())) }
  })
}
#let thumbs(w: 7.4cm, h: 5.4cm) = grid(columns: 5, column-gutter: 4pt, row-gutter: 5pt, ..("1", "8", "9", "2", "3", "4", "5", "6", "7", "10").map(n => thumb(n, w: w, h: h)))
// ====================================================================================== the study's own pages
#text(15pt, weight: "bold", fill: accent)[R-4a · the owner's review, part 4 · STUDY ONLY, nothing applied (9 Dec 2026)]\
#text(7.5pt, fill: gray)[Taif / Palm House · V11-idea · branch idea-ne-corner · after R-3 (4f3da7a) · ten proposals: ground floor 1–6 and 8, first floor 7 and 9, the stair 10 · metres, CSV frame (x east, y south), clear sizes between wall faces]
#v(4pt)
#text(7.5pt)[#intro]
#v(4pt)
#text(10pt, weight: "bold", fill: accent)[Summary]
#v(1pt)
#summary-table(size: 6.4pt)
#v(5pt)
#text(10pt, weight: "bold", fill: accent)[The stair's numbers against the comfort targets]
#v(1pt)
#stair-table(size: 6.4pt)

#let two(a, b) = { pagebreak(); grid(columns: (1fr, 1fr), column-gutter: 6pt, a, b) }
#two(item-block("1"), item-block("8"))
#two(item-block("9"), item-block("2"))
#two(item-block("3"), item-block("4"))
#two(item-block("5"), item-block("6"))
#two(stack(spacing: 6pt, item-block("7"), block(width: 100%, inset: 6pt, hang)), stair-block())
