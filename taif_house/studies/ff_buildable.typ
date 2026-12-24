// ff_buildable.typ · Taif / Palm House · V11-idea · FF-3 (1 Dec 2026, branch idea-ne-corner): the FIRST FLOOR's BUILDABLE AREA (compile THIS file; presentation.typ imports `plan` and the areas)
// NO rooms, NO walls: only areas. The first floor stands ONLY on the ground floor's roofed area (FF-2): everything under the ground floor's outline (wall centre lines, CSV frame:
// x east, y south) is buildable, EXCEPT the two shafts, the courtyard open to the sky, the double-height void and (FF-22, 3 Dec 2026) the SOUTH COURT open to the sky over the men's majlis (x 4.25–8.95 × y 19.25–24); the men's majlis band is buildable either side of it (R-3: the free room west, the gym east; FF-22: the gym west, the office east).
// The roofs of the north liwan (y 5.1–7.9) and the south liwan (y 16.65–19.25) ARE buildable (their slabs at +3.6 on the upstand edge beams B2′ / B3′).
#import "@preview/cetz:0.4.2"
#set page(paper: "a4", flipped: true, margin: 9mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 8pt)

// ---------- Data (CSV frame, wall centre lines) ----------
#let outline = ((0, -1.0), (10.775, -1.0), (10.775, 4.3), (14.3, 4.3), (14.3, 24.25), (0, 24.25))   // N-2 (3 Dec 2026): the step wall y 4.30   // N-1 (3 Dec 2026): the north wall at y −1.0   // the ground floor's outline (step 35: the east wall x 14.3; step 32: the step wall y 3.975)
#let x-court = 4.75   // R-7 (22 Dec 2026, owner): the first floor's WEST line of the central bay, 0.50 m in from the ground floor's riwaq line x 4.25 · before: 4.25 ·     // the courtyard's / voids' west wall line (the riwaq wall)
#let x-east = 8.45   // R-7: the EAST line, 0.50 m in from the ground floor's x 8.95 · before: 8.95 ·      // the courtyard's / voids' east wall line
#let y-north = 7.9      // the north band's south edge (the north liwan's upstand edge beam B2′)
#let y-void = 16.65     // the double-height void's south edge (the south liwan's upstand edge beam B3′)
#let y-majlis = 19.25   // the men's majlis band's north edge
#let not-buildable = (
  // (key, name, rect (x0, y0, x1, y1), colour)
  ("shaft-m", "Malqaf shaft", (8.95, 5.5, 10.35, 6.5), rgb("#8ccbe0")),
  ("shaft-w", "West service shaft", (0, 9.2, 1.5, 10.4), rgb("#b9b4ab")),
  ("court", "Courtyard open to the sky", (x-court, y-north, x-east, 13.0), rgb("#cfe3f0")),
  ("void", "Double-height void", (x-court, 13.0, x-east, y-void), rgb("#f6e6b4")),
  ("court-s", "South court over the men's majlis, open to the sky (FF-22)", (x-court, y-majlis, x-east, 24.25), rgb("#cfe3f0")),   // FF-22: the band buildable except the court
)
#let outlines-only = (("Stair (arrives at its south end, R-2)", (0, -1.0, 2.75, 4.7)), ("Lift shaft", (0, 4.7, 2.25, 6.9)))   // drawn as outlines only, inside the buildable area
#let wall-o = 0.125   // ½ outer wall
#let wall-i = 0.10    // ½ inner wall

// ---------- Areas ----------
#let area(P) = calc.abs(range(P.len()).map(i => { let a = P.at(i); let b = P.at(calc.rem(i + 1, P.len())); a.at(0) * b.at(1) - b.at(0) * a.at(1) }).sum()) / 2
#let rect-area(r) = (r.at(2) - r.at(0)) * (r.at(3) - r.at(1))
#let total = area(outline)
#let nb-sum = not-buildable.map(((k, n, r, c)) => rect-area(r)).sum()
#let buildable = total - nb-sum
#let r2(v) = str(calc.round(v, digits: 2))
#let r1(v) = str(calc.round(v, digits: 1))
#let rows = (("Buildable (hatched)", buildable),) + not-buildable.map(((k, n, r, c)) => (n, rect-area(r))) + (("Total = the ground floor's outline", total),)
// checks: the not-buildable rectangles inside the outline (all are: the outline's notch is x 10.775–14.3 × y 0–3.975 and no rectangle reaches it), and no overlap between them
#let box-overlap(a, b, eps: 0.001) = calc.min(a.at(2), b.at(2)) - calc.max(a.at(0), b.at(0)) > eps and calc.min(a.at(3), b.at(3)) - calc.max(a.at(1), b.at(1)) > eps
#let issues = {
  let out = ()
  for (k, n, r, c) in not-buildable { if r.at(0) < -1e-6 or r.at(1) < -1.0 - 1e-6 or r.at(2) > 14.3 + 1e-6 or r.at(3) > 24.25 + 1e-6 or (r.at(1) < 4.3 and r.at(2) > 10.775) { out.push(n + " leaves the outline") } }
  for i in range(not-buildable.len()) { for j in range(i + 1, not-buildable.len()) { if box-overlap(not-buildable.at(i).at(2), not-buildable.at(j).at(2)) { out.push(not-buildable.at(i).at(1) + " overlaps " + not-buildable.at(j).at(1)) } } }
  out
}

// ---------- Drawing ----------
#let q(p) = (p.at(0), -p.at(1))
#let green = rgb("#2f6b4f")
#let hatch-col = rgb("#7fae8e")
#let plan(length: 0.62cm, labels: true) = cetz.canvas(length: length, {
  import cetz.draw: *
  // the buildable base: the outline filled light, then 45° hatch lines clipped to its two rectangles (the north part x 0–10.775 × y 0–3.975 and the body x 0–14.3 × y 3.975–24)
  line(..outline.map(q), close: true, fill: rgb("#e6f0e3"), stroke: none)
  let hatch(x0, y0, x1, y1, s) = {   // lines x − y = c
    let c = x0 - y1
    while c < x1 - y0 {
      let ya = calc.max(y0, x0 - c); let yb = calc.min(y1, x1 - c)
      if yb > ya { line(q((ya + c, ya)), q((yb + c, yb)), stroke: 0.35pt + hatch-col) }
      c += s
    }
  }
  hatch(0, -1.0, 10.775, 4.3, 0.5); hatch(0, 4.3, 14.3, 24.25, 0.5)   // N-1: from y −1.0
  // the not-buildable areas (opaque over the hatch), labelled with their areas
  for (k, n, r, c) in not-buildable {
    rect(q((r.at(0), r.at(1))), q((r.at(2), r.at(3))), fill: c, stroke: 0.6pt + luma(90))
    if labels {
      let cx = (r.at(0) + r.at(2)) / 2; let cy = (r.at(1) + r.at(3)) / 2
      let small = (r.at(2) - r.at(0)) < 2.0
      content(q((cx, cy)), box(width: if small { 4.2 * length } else { (r.at(2) - r.at(0)) * length * 0.92 }, align(center, text(if small { 4.6pt } else { 6pt }, fill: luma(40))[*#n*\ #r2(rect-area(r)) m²])))
    }
  }
  // the stair and the lift: outlines only
  for (n, r) in outlines-only {
    rect(q((r.at(0), r.at(1))), q((r.at(2), r.at(3))), fill: none, stroke: (paint: luma(70), thickness: 0.6pt, dash: "dashed"))
    content(q(((r.at(0) + r.at(2)) / 2, (r.at(1) + r.at(3)) / 2)), box(width: (r.at(2) - r.at(0)) * length * 0.95, align(center, text(4.6pt, fill: luma(70), n))))
  }
  // the courtyard / void wall lines (x 4.25, x 8.95) and the band edges (y 7.9, y 16.65, y 19.25) as thin reference lines
  for (a, b) in (((x-court, y-north), (x-court, y-void)), ((x-east, y-north), (x-east, y-void)), ((0, y-north), (14.3, y-north)), ((0, y-void), (14.3, y-void))) { line(q(a), q(b), stroke: (paint: luma(120), thickness: 0.4pt, dash: "dotted")) }
  // the outline (wall centre lines)
  line(..outline.map(q), close: true, stroke: 1.6pt + rgb("#3d4a45"))
  // the buildable label
  content(q((2.1, 15.5)), box(width: 4.0 * length, align(center, text(6.5pt, fill: green)[*BUILDABLE*\ hatched · #r2(buildable) m² on axes])))
  content(q((11.6, 15.0)), box(width: 4.8 * length, align(center, text(6.5pt, fill: green)[*BUILDABLE*\ the first floor only on the ground floor's roofed area])))
  content(q((6.6, 4.0)), box(width: 4.4 * length, align(center, text(5.6pt, fill: green)[north band · buildable\ (the north liwan's roof included, y 5.1–7.9)])))
  content(q((6.6, 18.0)), box(width: 4.4 * length, align(center, text(5.6pt, fill: green)[the south liwan's roof · buildable\ (y 16.65–19.25)])))
  content(q((2.1, 21.6)), box(width: 3.8 * length, align(center, text(5.6pt, fill: green)[over the men's majlis · buildable\ (R-11: the free room, x 0–4.25)])))
  content(q((11.6, 21.6)), box(width: 4.6 * length, align(center, text(5.6pt, fill: green)[over the men's majlis · buildable\ (R-11: the gym, x 8.95–14.3)])))
  // dimensions: outside dims of the outline, the bands' clear widths, the north band's depth
  let dim(a, b, off, label, size: 5.5pt) = {
    let (ax, ay) = a; let (bx, by) = b
    let horiz = calc.abs(ay - by) < 1e-6
    let a2 = if horiz { (ax, ay + off) } else { (ax + off, ay) }; let b2 = if horiz { (bx, by + off) } else { (bx + off, by) }
    line(q(a2), q(b2), stroke: 0.5pt + luma(60)); line(q(a), q(a2), stroke: (paint: luma(120), thickness: 0.3pt)); line(q(b), q(b2), stroke: (paint: luma(120), thickness: 0.3pt))
    for p in (a2, b2) { line(q((p.at(0) - 0.12, p.at(1) + 0.12)), q((p.at(0) + 0.12, p.at(1) - 0.12)), stroke: 0.6pt + luma(60)) }
    let m = ((a2.at(0) + b2.at(0)) / 2, (a2.at(1) + b2.at(1)) / 2)
    content(q(m), angle: if horiz { 0deg } else { 90deg }, box(fill: rgb("#fbfaf6"), inset: 1.2pt, text(size, fill: luma(40), label)))
  }
  dim((0, -1.0), (10.775, -1.0), -1.1, [#r2(10.775 + 2 * wall-o) m outside (x 0 → 10.775 + the walls)])
  dim((10.775, 4.3), (14.3, 4.3), -1.1, [#r2(14.3 - 10.775) m])
  dim((0, 24.25), (14.3, 24.25), 1.1, [#r2(14.3 + 2 * wall-o) m outside (x 0 → 14.3 + the walls)])
  dim((14.3, 4.3), (14.3, 24.25), 1.1, [#r2(24.25 - 4.3 + 2 * wall-o) m outside (y 4.3 → 24.25, R-1)])
  dim((0, -1.0), (0, 24.25), -1.1, [#r2(25.25 + 2 * wall-o) m outside (y −1 → 24.25, R-1)])
  dim((0, 11.0), (x-court, 11.0), 0, [west band #r2(x-court) · #r2(x-court - wall-o - wall-i) clear], size: 5pt)
  dim((x-east, 11.0), (14.3, 11.0), 0, [east band #r2(14.3 - x-east) · #r2(14.3 - x-east - wall-o - wall-i) clear], size: 5pt)
  dim((6.6, -1.0), (6.6, y-north), 0, [north band #r2(y-north + 1.0) · #r2(y-north + 1.0 - wall-o - wall-i) clear], size: 5pt)
  // north arrow and scale
  line(q((15.6, 1.6)), q((15.6, 0.4)), stroke: 0.8pt + green, mark: (end: "stealth", fill: green)); content(q((15.6, 0.1)), text(6pt, fill: green)[N])
  line(q((0, 25.9)), q((5, 25.9)), stroke: 1.2pt); for k in range(6) { line(q((k, 25.75)), q((k, 26.05)), stroke: 0.6pt) }; content(q((2.5, 26.4)), text(5.5pt)[0 — 5 m])
})

// ---------- Page ----------
#text(16pt, weight: "bold", fill: green)[First floor · buildable area · V11-idea · R-7 (22 Dec 2026, owner): 0.50 m in over the central bay on both sides, the three openings 3.70 wide · FF-3 (1 Dec 2026), FF-22 (3 Dec 2026): the men's majlis band buildable except the south court · R-1 (6 Dec 2026): the south wall y 24.25]\
#text(8pt, fill: gray)[Taif / Palm House · branch idea-ne-corner · NO rooms, NO walls: only areas · the first floor stands ONLY on the ground floor's roofed area (FF-2) · wall centre lines, CSV frame, north up · areas on axes]
#v(4pt)
#grid(columns: (auto, 1fr), column-gutter: 16pt,
  plan(length: 0.62cm),
  [
    #set text(7.5pt)
    #text(10pt, weight: "bold", fill: green)[Areas (on axes, wall centre lines)]
    #table(columns: (auto, auto), stroke: 0.3pt + luma(190), inset: 3.5pt, fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f1efe8") },
      [*Area*], [*m²*],
      ..rows.map(((n, a)) => ([#n], [#r2(a)])).flatten())
    #v(4pt)
    - *Buildable (hatched):* everything under the ground floor's outline (0, −1) → (10.775, −1) → (10.775, 4.3) → (14.3, 4.3) → (14.3, 24.25) → (0, 24.25) (N-1: the north wall at y −1.0; N-2: the step wall at y 4.30; R-1: the south wall at y 24.25) except the areas below: the north band (the kids' room, the family living over the *north liwan's roof* y 5.1–7.9, bedroom 1 to the step), the west band over the GF west band and the riwaq (x 0–4.25) *plus the 0.50 m projection to x 4.75 (R-7)*, the east band over the service passage, the maid suite, the kitchen and the dining (x 8.95–14.3) *plus the 0.50 m projection from x 8.45 (R-7)*, and the *south liwan's roof* (x 4.25–8.95 × y 16.65–19.25: the loggia, 3.70 wide between the two projections).
    - *Not buildable:* the *malqaf shaft* (1.4 × 1.0 on axes, over its chamber) and the *west service shaft* (1.5 × 1.2); the *courtyard open to the sky* (*3.7* × 5.1 at the first floor, R-7; 4.7 on the ground); the *double-height void* (*3.7* × 3.65, to the south liwan's edge beam B3′); and the *south court* over the men's majlis x 4.25–8.95 × y 19.25–24.25 (R-11, 24 Dec 2026, owner: 4.70 wide again), open to the sky (FF-22: a roof terrace between the free room (west) and the gym (east), R-3; the band buildable either side of it).
    - *Stair and lift:* outlines only, inside the buildable area (R-1 / R-2: x 0–2.75 × y −1.0–6.9: the stair north, arriving at its south end; the lift south of it).
    - *Clear widths* (from the outside wall's face to the courtyard wall's face): the west band #r2(x-court - wall-o - wall-i) m, the east band #r2(14.3 - x-east - wall-o - wall-i) m; the north band #r2(y-north + 1.0 - wall-o - wall-i) m deep (y −1 → 7.9, N-1). Outside dimensions on the drawing (the outline + the 0.25 outer walls).
    #v(4pt)
    #if issues.len() == 0 { text(fill: green, weight: "bold")[✓ Every not-buildable area inside the outline, no overlaps · the areas add up to the outline] } else { text(fill: rgb("#b5452f"), weight: "bold")[WARNING: #issues.join("; ")] }
  ],
)
