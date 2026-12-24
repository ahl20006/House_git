// r7_projection.typ · Taif / Palm House · V11-idea · R-7 (22 Dec 2026, the owner's decision): the 50 cm INWARD first-floor projection on the EAST and the WEST side of the central bay, the full length y 7.9–24.25
// What this sheet holds: every room before / after (the state before = the tag idea-frozen-3, TYPED here as a record; the state after is READ from studies/ff_family.typ), the suite bath / dressing result with the TWO OPTIONS for the owner (sketches; NOTHING of them is applied),
// the structure record (read from studies/g2_structure.typ), the courtyard's sky and sun (read from studies/g5_environment.typ) and the running score. The design itself is in data/rooms_ff.csv and studies/ff_family.typ.
#import "@preview/cetz:0.4.2"
#import "ff_family.typ" as fam
#import "g2_structure.typ" as g2
#import "g3_escape.typ" as g3
#import "g5_environment.typ" as g5

#let accent = rgb("#2f6b4f"); #let red = rgb("#b5452f"); #let amber = rgb("#c25b00"); #let blue = rgb("#1f4e79"); #let ink = rgb("#3d4a45")
#let f2(v) = { let r = calc.round(v, digits: 2); let s = str(r); if not s.contains(".") { s + ".00" } else if s.split(".").at(1).len() == 1 { s + "0" } else { s } }
#let f1(v) = { let s = str(calc.round(v, digits: 1)); if s.contains(".") { s } else { s + ".0" } }
#let tbl(cols, head, rows, size: 6.5pt) = table(columns: cols, inset: 2.6pt, stroke: 0.3pt + luma(180), fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f3f1ea") },
  ..head.map(c => text(size + 0.3pt, weight: "bold", fill: accent, c)), ..rows.map(r => r.map(c => text(size, c))).flatten())

// ---------- clear sizes: axes less half a wall on each side (0.125 on an outside wall or a wall onto the courtyard / the void / the court, 0.10 on an inner wall, 0 on an open side): fam.edge-t ----------
#let clear-wd(P) = { let (x0, y0, x1, y1) = fam.bbox(P)
  let t(a, b) = if fam.open-edges.any(((c, d)) => fam.on-seg(a, c, d) and fam.on-seg(b, c, d)) { 0.0 } else if fam.outer-edges.any(((c, d)) => fam.on-seg(a, c, d) and fam.on-seg(b, c, d)) or (calc.abs(a.at(0) - b.at(0)) < 1e-6 and (calc.abs(a.at(0) - fam.proj-x) < 1e-6 or calc.abs(a.at(0) - fam.proj-x-east) < 1e-6)) { 0.125 } else { 0.10 }
  (x1 - x0 - t((x0, y0), (x0, y1)) - t((x1, y0), (x1, y1)), y1 - y0 - t((x0, y0), (x1, y0)) - t((x0, y1), (x1, y1))) }
#let room(n) = fam.rooms.find(r => r.name == n)
#let ax(n) = { let (x0, y0, x1, y1) = fam.bbox(room(n).pts); (x1 - x0, y1 - y0) }
#let wd(v) = f2(v.at(0)) + " × " + f2(v.at(1))
// the state before R-7 (idea-frozen-3): (room, axes w × d, clear w × d, m² on axes, note) · typed record
#let before = (
  ("Bedroom 1", "main part 4.15 × 3.70", (3.925, 3.50), 19.97, "its north arm (x 12.2–14.3) unchanged"),
  ("Bedroom 2", "4.15 × 4.80", (3.925, 4.60), 19.92, ""),
  ("Family living", "5.35 × 4.25", (5.10, 4.05), 22.74, ""),
  ("Gym", "5.35 × 5.00", (5.10, 4.775), 26.75, "R-11 (24 Dec 2026, owner): back on the men's majlis column line x 8.95, as before R-7 (R-7 … R-10: 5.85 × 5.00, 29.25 m²)"),
  ("Suite bedroom", "4.25 × 6.35", (4.00, 6.15), 26.99, ""),
  ("Free room", "4.25 × 5.00", (4.00, 4.775), 21.25, "R-11 (24 Dec 2026, owner): back on the men's majlis column line x 4.25, as before R-7 (R-7 … R-10: 4.75 × 5.00, 23.75 m²)"),
  ("East gallery", "1.20 × 7.10", (0.975, 7.00), 8.52, "the same width, moved 0.50 m west (x 8.45–9.65)"),
  ("Suite passage", "1.50 × 5.00", (1.275, 4.80), 7.50, "SMALLER · R-9: 1.225 on axes, 1.00 between the wall faces (R-8: 1.20, option 1 applied; R-7 left it 2.00 wide)"),
  ("Suite bath", "2.75 × 3.00", (2.525, 2.80), 8.25, "R-8: option 1 applied; R-9: x 0–3.525 × y 7.9–10.4: 0.775 wider, 0.50 shorter"),
  ("Suite dressing", "2.75 × 3.00", (2.525, 2.80), 8.25, "R-8: option 1 applied; R-9: x 0–3.525 × y 10.4–12.9: the same size as the bath"),
  ("North gallery", "5.90 long × 1.40", (5.70, 1.175), 10.90, "SMALLER: its east end x 10.15 → 9.65"),
  ("Loggia (covered terrace)", "4.70 × 2.60", (4.45, 2.475), 12.22, "SMALLER: 3.70 wide"),
  ("South court (open to the sky)", "4.70 × 5.00", (4.45, 4.875), 23.50, "R-11 (24 Dec 2026, owner): 4.70 wide again (x 4.25–8.95), as before R-7 (R-7 … R-10: 3.70 wide, 18.50 m²)"),
)
#let after-clear(n) = if n == "Bedroom 1" { clear-wd(room(n).parts.at(1)) } else if n == "North gallery" { let (x0, y0, x1, y1) = fam.bbox(room(n).parts.at(0)); (x1 - x0 - 0.2, y1 - y0 - 0.225) } else { clear-wd(room(n).pts) }
#let after-ax(n) = if n == "Bedroom 1" { let (x0, y0, x1, y1) = fam.bbox(room(n).parts.at(1)); "main part " + wd((x1 - x0, y1 - y0)) } else if n == "North gallery" { let (x0, y0, x1, y1) = fam.bbox(room(n).parts.at(0)); f2(x1 - x0) + " long × " + f2(y1 - y0) } else { wd(ax(n)) }
#let room-table(size: 6.5pt) = tbl((auto, auto, auto, auto, auto, auto, auto, 1fr), ([Room], [Before R-7 · axes], [Before · clear], [After R-7 + R-8 · axes], [After · clear], [m² axes before → after], [Change], [Note]),
  before.map(((n, a0, c0, m0, note)) => { let m1 = fam.area(room(n).pts); let d = m1 - m0
    ([*#n*], [#a0], [#wd(c0)], [#after-ax(n)], [*#wd(after-clear(n))*], [#f2(m0) → #f2(m1)], [#if calc.abs(d) < 0.005 [—] else if d > 0 { text(fill: accent, weight: "bold", "+ " + f2(d)) } else { text(fill: red, weight: "bold", "− " + f2(-d)) }], [#note]) })
  + (
    ([*Courtyard · the opening at the first floor*], [4.70 × 5.10], [—], [3.70 × 5.10], [—], [23.97 → #f2(g5.sky-area)], [#text(fill: red, weight: "bold")[− #f2(23.97 - g5.sky-area)]], [SMALLER above +3.40; the courtyard's floor keeps 4.70 × 5.10]),
    ([*Double-height void above +3.60*], [4.70 × 3.65], [—], [3.70 × 3.65], [—], [17.16 → #f2(3.7 * 3.65)], [#text(fill: red, weight: "bold")[− 3.65]], [SMALLER above +3.60; the living's floor keeps 4.70]),
    ([*Linen store (R-8)*], [—], [—], [#wd(ax("Linen store"))], [*#wd(clear-wd(room("Linen store").pts))*], [0 → #f2(fam.area(room("Linen store").pts))], [#text(fill: accent, weight: "bold")[+ #f2(fam.area(room("Linen store").pts))]], [NEW, off the hall: the strip x 0–2.75 × y 6.9–7.9 that was the bath's north end]),
    ([Hall, bedroom 3, the kids' room, the baths and the family WC], [—], [—], [—], [—], [unchanged], [—], [no wall moved]),
  ), size: size)
#let indoor(rs) = rs.filter(r => r.col != "open").map(r => fam.area(r.pts)).sum()

// ---------- the suite bath / dressing: why the brief's rectangle cannot be built, and the two options (sketches; nothing applied) ----------
#let hall-left = 4.25 - 3.55
#let opt(n, length: 0.62cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let q(p) = (p.at(0), -p.at(1))
  let R(x0, y0, x1, y1, fill, body, size: 4.6pt, stroke: 0.6pt + ink) = { rect(q((x0, y0)), q((x1, y1)), fill: fill, stroke: stroke); content(q(((x0 + x1) / 2, (y0 + y1) / 2)), box(width: (x1 - x0) * length * 0.94, align(center, text(size, body)))) }
  let door(a, b) = line(q(a), q(b), stroke: 2.6pt + red)
  let dimh(x0, x1, y, t) = { line(q((x0, y)), q((x1, y)), stroke: 0.4pt + blue, mark: (start: "|", end: "|", scale: 0.35)); content(q(((x0 + x1) / 2, y - 0.22)), text(4.2pt, fill: blue, t)) }
  let wet = rgb("#cfe6ef"); let suite = rgb("#efe0cf"); let circ = rgb("#f2efe8"); let store = rgb("#e6dcc3")
  // fixed around the suite's north end
  R(0, 4.7, 2.25, 6.9, luma(205), [lift]); R(2.25, 4.7, 4.25, 6.6, circ, [hall\ 1.50 on axes], size: 4.2pt, stroke: none); rect(q((2.75, 6.6)), q((4.25, 7.9)), fill: circ, stroke: none); rect(q((2.75, 6.9)), q((4.25, 7.9)), stroke: none)
  line(q((2.25, 4.7)), q((2.25, 6.9)), q((2.75, 6.9)), stroke: 0.6pt + ink); line(q((4.25, 4.7)), q((4.25, 6.5)), stroke: 0.6pt + ink)
  R(4.25, 6.5, 6.1, 7.9, circ, [north gallery →], size: 4pt)
  R(4.75, 7.9, 6.1, 13.3, white, [courtyard\ (open)], size: 4pt, stroke: (paint: luma(150), dash: "dashed"))
  R(0, 12.9, 4.75, 13.3, suite, [suite bedroom], size: 4pt)
  if n == 0 {
    // the brief's rectangle: it cuts the hall
    R(0, 6.9, 3.55, 9.9, wet, [bath to x 3.55\ (the brief)]); R(0, 9.9, 3.55, 12.9, suite, [dressing to x 3.55]); R(3.55, 7.9, 4.75, 12.9, circ, [passage\ 1.20], size: 4.2pt)
    rect(q((2.75, 6.9)), q((3.55, 7.9)), fill: red.transparentize(55%), stroke: 0.8pt + red)
    dimh(3.55, 4.25, 7.55, [#f2(hall-left)]); content(q((2.4, 13.75)), text(4.6pt, weight: "bold", fill: red)[the hall is cut to #f2(hall-left) m on axes (< 1.20)])
  } else if n == 1 {
    R(0, 6.9, 2.75, 7.9, store, [linen / luggage store 2.75 × 1.00], size: 4.2pt); R(0, 7.9, 3.55, 10.4, wet, [*bath*\ 3.55 × 2.50\ (3.33 × 2.30 clear)]); R(0, 10.4, 3.55, 12.9, suite, [*dressing*\ 3.55 × 2.50\ (3.33 × 2.30 clear)]); R(3.55, 7.9, 4.75, 12.9, circ, [passage\ 1.20\ (0.98\ clear)], size: 4.2pt)
    door((2.75, 7.0), (2.75, 7.8)); door((3.55, 9.1), (3.55, 9.9)); door((3.55, 11.2), (3.55, 12.1)); door((3.65, 7.9), (4.625, 7.9)); door((3.65, 12.9), (4.625, 12.9))
    line(q((0, 9.9)), q((2.75, 9.9)), stroke: (paint: amber, thickness: 0.8pt, dash: "dashed")); content(q((3.45, 10.12)), anchor: "east", text(3.8pt, fill: amber)[GF wall y 9.9 below])
    circle(q((0.3, 9.7)), radius: 0.12, fill: blue, stroke: none); content(q((0.5, 9.7)), anchor: "west", text(3.8pt, fill: blue)[stack kept])
    dimh(0, 3.55, 13.75, [3.55]); dimh(3.55, 4.75, 13.75, [1.20])
  } else {
    R(0, 6.9, 2.75, 9.9, wet, [*bath*\ 2.75 × 3.00\ (2.53 × 2.80 clear)\ as now]); R(0, 9.9, 2.75, 12.9, suite, [*dressing*\ 2.75 × 3.00\ (2.53 × 2.80 clear)\ as now]); R(3.55, 7.9, 4.75, 12.9, circ, [passage\ 1.20\ (1.08\ clear)], size: 4.2pt, stroke: none)
    line(q((2.75, 7.9)), q((4.75, 7.9)), q((4.75, 12.9)), q((2.75, 12.9)), stroke: 0.6pt + ink)
    for (y0, y1) in ((7.95, 8.35), (9.25, 11.15), (12.15, 12.85)) { rect(q((2.8, y0)), q((3.5, y1)), fill: store, stroke: 0.5pt + ink) }
    content(q((3.15, 10.2)), angle: 90deg, text(4pt)[wardrobes 0.70])
    door((2.75, 8.4), (2.75, 9.2)); door((2.75, 11.2), (2.75, 12.1)); door((3.0, 7.9), (4.0, 7.9)); door((3.1, 12.9), (4.1, 12.9))
    circle(q((0.3, 9.6)), radius: 0.12, fill: blue, stroke: none); content(q((0.5, 9.6)), anchor: "west", text(3.8pt, fill: blue)[stack kept])
    dimh(0, 2.75, 13.75, [2.75]); dimh(2.75, 3.55, 13.75, [0.80]); dimh(3.55, 4.75, 13.75, [1.20])
  }
  content(q((2.4, 4.35)), text(5.4pt, weight: "bold", fill: if n == 0 { red } else { accent }, if n == 0 [The brief's rectangle · not possible] else if n == 1 [Option 1 · APPLIED in R-8 (the owner's choice)] else [Option 2 · the rooms as now + a wardrobe wall]))
})
#let options(length: 0.62cm) = grid(columns: 3, column-gutter: 10pt, opt(0, length: length), opt(1, length: length), opt(2, length: length))
#let option-table(size: 6.3pt) = tbl((auto, 1fr, 1fr), ([], [Option 1 · both rooms to x 3.55, shifted south · *CHOSEN: applied in R-8*], [Option 2 · the rooms as they were + a wardrobe wall on the passage (not chosen)]), (
  ([*Bath / dressing*], [each 3.55 × 2.50 on axes = 3.33 × 2.30 clear (7.65 m²; now 7.07): the same size, clean rectangles, y 7.9–10.4 and y 10.4–12.9], [each 2.75 × 3.00 = 2.53 × 2.80 clear (7.07 m²): unchanged, the same size]),
  ([*Hall*], [untouched (1.50 on axes); the strip x 0–2.75 × y 6.9–7.9 north of the bath becomes a linen / luggage store off the hall (2.5 × 0.8 clear)], [untouched]),
  ([*Passage*], [1.20 on axes, 0.98 clear between two walls, 5.0 m long], [1.20 on axes, 1.08 clear between the wardrobe fronts and the east wall; two 0.80-deep recesses at the bath door and the dressing opening]),
  ([*The 0.80 m strip*], [inside the two rooms], [≈ 3.1 m of wardrobe / linen 0.70 deep (joinery, no masonry)]),
  ([*Plumbing*], [the stack stays inside the bath; the shower and the basin move south out of the y 6.9–7.9 strip; the bath is 2.0 m over the GF powder room, 0.5 m over the office and 0.8 m over the riwaq], [nothing moves: wet over wet as now]),
  ([*Structure*], [the y 9.9 wall leaves the GF wall and goes back to the beam B13 (y 10.4); a new wall y 7.9 on B12; a NEW band / beam under x 3.55 (5.0 m over the riwaq)], [no change (no wall on x 3.55, so no beam)]),
  ([*Cost / risk*], [three walls move, one new beam, the bath re-plumbed], [joinery only]),
  ([*Decision*], [*the owner's choice (22 Dec 2026): APPLIED in R-8* (studies/r8\_fins.typ). Recorded with it: full waterproofing + a leak-safe floor under the bath; the two passage doors 0.825 m clear (E-05 FAIL by 0.025 m): *closed in R-9, the wall at x 3.525: both 0.85 clear*], [not chosen (it was the study's recommendation: no structural or plumbing change)]),
), size: size)

// ---------- the structure, the guards, the courtyard and the score (read from the studies) ----------
#let structure-table(size: 6.3pt) = tbl((auto, 1fr, 1fr), ([Structure (the engineer confirms)], [Before R-7 (idea-frozen-3)], [After R-7, then R-8 (fin columns: studies/r8\_fins.typ)]), (
  ([*First-floor walls on walls*], [#f1(g2.before.walls) m: #f1(g2.before.on-wall) on GF walls (#calc.round(100 * g2.before.on-wall / g2.before.walls, digits: 1) %), #f1(g2.before.on-beam) on beams, 0 on neither], [R-7: #f1(g2.r7.walls) m: #f1(g2.r7.on-wall) on GF walls (#f1(100 * g2.r7.on-wall / g2.r7.walls) %), #f1(g2.r7.on-beam) on beams, #f1(g2.r7.on-cant) m on the 0.50 m cantilever. *R-8: #f1(g2.ff-total) m: #f1(g2.sup-len("wall")) on GF walls (#g2.pct(g2.sup-len("wall")) %), #f1(g2.sup-len("beam")) on beams, #f2(g2.sup-len("cant")) on a cantilever*, #f2(g2.sup-len("none")) on neither]),
  ([*Engineered exceptions*], [none (every wall on a wall or a beam)], [R-7: the two first-floor lines on a 0.50 m cantilever slab. *R-8: none*: edge beams B-H / B-J on x 4.75 / x 8.45 from fin to fin (5.10 / 3.65 / 2.60 m) carry those walls]),
  ([*New / moved beams*], [B-G on x 10.15; B-V an upstand on x 8.95; B19 / B-U on x 4.25 / 8.95], [*B-G → x 9.65* (0.30 × 0.60, the same supports); *B-Y new* (x 4.75, y 16.65–19.25) and *B-V → x 8.45*: hidden bands 0.60 × 0.20 over the back liwan; *B19 → x 4.75, B-U → x 8.45*: hidden bands 0.60 × 0.35 over the majlis, now 0.50 m off their column lines; R-8: *B-H / B-J* (the edge beams), B-Y / B-V onto the new columns C40 / C41, *B-Z new under the wall x 3.55* (5.0 m, on B12 and B-X), B13 under y 10.4]),
  ([*Columns · the roof*], [33 of 34 columns to the roof; the roof's courtyard-line beams ≤ 6.5 m], [R-7: #text(fill: red, weight: "bold")[FAIL (T-01)]: C18, C27, C37 stopped under the first-floor slab, a #f2(g2.r7.roof-max) m roof bay. *R-8: #text(fill: accent)[PASS]*: six fin columns (R-8: 0.30 × 0.55; R-10: 0.30 × 0.72, proud to the roof; y 7.9 · 13.0 · 16.65 on both sides) and C40 / C41 run to the roof inside the first-floor walls; the roof beams R13 / R14 on them; the largest roof span #f2(g2.roof-max) m (limit 6.5)]),
  ([*Guards*], [the loggia's fixed guard +1.10; five heights to state], [+1.10 at every first-floor edge onto the courtyard, the void and the south court (#g3.guards.filter(g => g.at(5) == "ok").len() edges)]),
  ([*Under the projection*], [—], [recessed warm lighting IP65, 2700 K in the soffit facing the courtyard; a drip edge on the outer edge; the courtyard's walls light-coloured · R-8: the 0.50 strip between the fins open, the same floor finish]),
), size: size)
#let sky-table(size: 6.3pt) = tbl((1fr, auto, auto, auto), ([The courtyard's sky and sun (studies/g5\_environment.typ)], [Before], [After], [V11]), (
  ([Sky opening], [4.70 × 5.10 = 24.0 m²], [*#f1(g5.sky-w) × #f1(g5.sky-d) = #f1(g5.sky-area) m²*], [3.15 × 6.5 = 20.5 m²]),
  ([Width : height (7.3 m walls)], [1 : 1.55], [*1 : #f2(g5.prop-idea)*], [1 : 2.3]),
  ([Sky factor from the centre · the sky patch east–west], [0.08 · 40°], [*#f2(g5.svf-idea) · #calc.round(g5.patch.ew)°*], [0.07]),
  ([Direct sun on the liwan's bench, 21 Dec / 21 Jan], [0.8 h / 1.8 h], [*#f1(g5.sun-rows.at(0).hours.at(0)) h / #f1(g5.sun-rows.at(0).hours.at(1)) h*], [none]),
  ([Direct sun at the liwan's open edge, 21 Feb / 21 Mar], [2.0 h / 2.2 h], [*#f1(g5.sun-rows.at(2).hours.at(2)) h / #f1(g5.sun-rows.at(2).hours.at(3)) h*], [—]),
  ([The living's folding doors (L-01) · the south court], [4.20 m · 4.70 m], [*#f2(g5.fold-w) m · #f1(g5.sky-w) m*], [—]),
  ([The liwan bench's sky margin (L-04, on the axis)], [0.8°], [#f1(g5.l04-margin)° (a north–south check: unchanged)], [—]),
), size: size)

// ================= PAGE =================
#set page(paper: "a3", flipped: true, margin: 10mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial"), size: 7pt)
#text(16pt, weight: "bold", fill: accent)[R-7 · the 50 cm inward first-floor projection, east + west (22 Dec 2026) · the record, updated by R-8 (fin columns, option 1 applied)]
#h(8pt) #text(8pt, fill: gray)[Taif / Palm House · branch idea-ne-corner · two straight lines y 7.9 → 24.25: the west line x 4.25 → 4.75, the east line x 8.95 → 8.45 · the opening, the void and the loggia 3.70 wide (were 4.70) · the ground floor plan unchanged · *R-11 (24 Dec 2026, owner): south of y 19.25 the two lines are back on x 4.25 / 8.95: the free room, the gym and the south court (4.70) as before R-7*]
#v(3pt)
#grid(columns: (1.12fr, 1fr), column-gutter: 12pt,
  [
    #text(9pt, weight: "bold", fill: accent)[Every room before and after (clear = inside the walls: axes less half a wall each side)]
    #v(2pt)
    #room-table(size: 6pt)
    #v(2pt)
    #text(6.4pt)[Indoor floor (rooms without the loggia and the court): 243.52 → #f2(indoor(fam.rooms)) m² (#("+ " + f2(indoor(fam.rooms) - 243.52)) m²): 0.50 m × 16.35 m on each side.]
    #v(4pt)
    #text(9pt, weight: "bold", fill: accent)[The suite bath and the dressing: R-7 left them · R-8: the owner chose OPTION 1, applied]
    #v(2pt)
    #text(6.6pt)[As clean rectangles to x 3.55 the two rooms would take x 2.75–3.55 out of the hall at y 6.9–7.9: #f2(hall-left) m on axes left (the owner asked ≥ 1.20; now 1.50); growing only south of y 7.9 makes the bath an L (a jog). So R-7 left them. *R-8 (22 Dec 2026): the owner chose option 1; it is applied:* the bath and the dressing to x 3.55, a linen store north of the bath, the passage 1.20 on axes. *R-9: the wall at x 3.525* (the passage 1.225 on axes, its two doors 0.85 clear).]
    #v(3pt)
    #options(length: 0.78cm)
  ],
  [
    #option-table(size: 6pt)
    #v(4pt)
    #structure-table(size: 6pt)
    #v(4pt)
    #sky-table(size: 6pt)
    #v(4pt)
    #text(7pt, weight: "bold")[#g5.running-line]
  ],
)
