// n3a_laundry_door.typ · Taif / Palm House · V11-idea · N-3a (5 Dec 2026, branch idea-ne-corner) · CHECK and REPORT only, NO design change (compile THIS file; presentation.typ imports the sketches and the table)
// The laundry's door problem after N-2: the step wall y 4.30 leaves only 0.575 m on the laundry's east wall x 10.775 between the step wall's inner face (y 4.425) and the
// malqaf chamber's north wall face (y 5.0): the 0.80 door no longer fits (drawn 0.55, flagged). Four options evaluated against V11's rules (data/study_register.csv):
// E-05 door widths (≥ 0.85 m clear: a 1.00 opening / 0.90 leaf; the idea's room rule 0.90 / baths 0.70), E-06 routes (≥ 1.0 clear in the study, R-07 asks 1.2),
// M-03 the foot chamber (≥ 2.3 m² clear for the dust trap 0.8 × 0.7, the filter cabinet + EC fan + silencer 0.45 × 0.6, the cooler's space 0.8 × 0.7 and a standing place;
// the shaft's breeze part ≥ 0.54 m²; the outlet ≤ 2.5 m/s at the summer-evening breeze ≈ 1.88 m³/s), M-02 / M-05 the breeze onto the seating (the north liwan),
// S-02 the step wall stays on y 4.30 (the set-out PASS), R-03 the block tiles with no slivers, R-02 the first floor (the shaft over the chamber, the gallery) unchanged.
// Geometry today (N-2, CSV wall centre lines): laundry x 8.95–10.775 × y −1.0–5.1; malqaf chamber x 8.95–10.775 × y 5.1–6.5 (inner 1.625 × 1.2); the passage's north part
// x 10.775–12.875 × y 4.3–6.0, its leg x 10.775–11.975 × y 6.0–6.5 and its east–west part x 8.95–11.975 × y 6.5–7.9 (open to the liwan at y 6.6–7.8); the maid bath
// x 12.875–14.3 × y 4.3–6.0, her room x 11.975–14.3 × y 6.0–9.3; the kitchen from y 7.9; the north liwan x 4.25–8.95 × y 5.1–7.9; beams in the GF ceiling B-B y 3.975, B-C y 5.5, B-Q y 6.5.
#import "@preview/cetz:0.4.2"
#set page(paper: "a3", flipped: true, margin: 12mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 8pt)

#let accent = rgb("#2f6b4f"); #let red = rgb("#b5452f"); #let amber = rgb("#c25b00"); #let blue = rgb("#1f7a99"); #let dark = rgb("#3d4a45")
#let q-flow = 1.88            // m³/s at the louvres, the summer-evening mean wind (studies/air_system.typ v4, the honest conclusion)
#let chamber-rule = 2.3       // m² clear (air_system.typ check: the trap, the filter cabinet + fan + silencer, the cooler's space, a standing place)
#let l5-inner = (1.2, 1.97)   // L5's chamber inner (m)
#let v-limit = 2.5            // m/s at the louvres
#let door-rule = 0.85         // m clear (E-05, R-07)
#let frame = 0.05             // the frame each side: a wall gap of 1.00 gives a 0.90 leaf and 0.85 clear
#let r2(v) = str(calc.round(v, digits: 2))
#let r1(v) = str(calc.round(v, digits: 1))
#let pf(ok) = if ok { text(fill: accent, weight: "bold")[PASS] } else { text(fill: red, weight: "bold")[FAIL] }
#let pfm(ok, marginal: false) = if ok and marginal { text(fill: amber, weight: "bold")[PASS (margin)] } else { pf(ok) }

// ---------- the options as data (CSV metres) ----------
// each: name, the laundry's door (wall gap), the chamber's inner (w × d), the outlet (w × h), the laundry's clear size, notes
#let today = (door: 0.575 - 2 * frame, chamber: (1.625, 1.2), outlet: (1.2, 1.0), laundry: (1.625, 5.875))
#let A = (door: 0.975 - 2 * frame, chamber: (1.625, 0.80), outlet: (0.80, 1.0), laundry: (1.625, 6.275))      // the chamber's north wall y 5.1 → 5.5 (under beam B-C): the gap 4.425–5.4
#let B = (door: 0.575 - frame, chamber: (1.625, 1.2), outlet: (1.2, 1.0), laundry: (1.625, 5.875))              // a surface-sliding leaf in the 0.575 (no pocket: RC chamber wall south, the step wall north)
#let C1 = (door: 1.0 - 2 * frame, chamber: (1.625, 1.2), outlet: (1.2, 1.0), laundry: (1.625, 5.875))          // the chamber's door from the passage (its east wall), the laundry's door from the chamber (its north wall)
#let C5 = (door: 1.0 - 2 * frame, chamber: (1.2, 1.97), outlet: (1.4, 1.0), laundry: (1.625, 5.875))           // the chamber back to the liwan's south-east corner (x 7.55–8.95 × y 6.5–8.67, step 26); the laundry's door on its south wall
#let area(c) = c.at(0) * c.at(1)
#let vout(o) = q-flow / (o.at(0) * o.at(1))

// ---------- the sketches: five panels of the service corner (x 7.0–14.3 × y 3.6–8.9) ----------
#let panel(ox, title, chamber, passage, laundry-door, chamber-door, outlet, opening, extras: (), note: none) = {
  import cetz.draw: *
  let q(p) = (ox + p.at(0) - 7.0, 8.9 - p.at(1))
  let R(x0, y0, x1, y1, fill, lab: none, size: 3.4pt, stroke: 0.4pt + dark) = { rect(q((x0, y0)), q((x1, y1)), fill: fill, stroke: stroke); if lab != none { content(q(((x0 + x1) / 2, (y0 + y1) / 2)), text(size, lab)) } }
  // the frame of the window
  rect(q((7.0, 3.6)), q((14.3, 8.9)), fill: white, stroke: none)
  // rooms (fills), then walls as the room edges
  R(7.0, 3.6, 8.95, 5.1, rgb("#e8dcc2"), lab: [majlis])
  R(7.0, 5.1, 8.95, 7.9, rgb("#e9d6b8"), lab: [north liwan])
  R(7.0, 7.9, 8.95, 8.9, rgb("#dfe9d3"), lab: [courtyard], size: 3.2pt)
  R(8.95, 3.6, 10.775, 5.1, rgb("#dfe3e6"), lab: [laundry])
  R(12.875, 4.3, 14.3, 6.0, rgb("#d9e6ec"), lab: [bath], size: 3.2pt)
  R(11.975, 6.0, 14.3, 8.9, rgb("#e4e9d6"), lab: [maid room])
  R(8.95, 7.9, 11.975, 8.9, rgb("#d9e6ec"), lab: [kitchen], size: 3.2pt)
  line(..passage.map(p => q(p)), close: true, fill: rgb("#f2efe8"), stroke: 0.4pt + dark); content(q((11.7, 5.1)), text(3.2pt)[passage])
  line(..chamber.map(p => q(p)), close: true, fill: rgb("#8ccbe0"), stroke: 0.9pt + dark); content(q(((chamber.at(0).at(0) + chamber.at(2).at(0)) / 2, (chamber.at(0).at(1) + chamber.at(2).at(1)) / 2)), text(3.2pt)[malqaf])
  // the notch (outside) and the step wall
  R(10.775, 3.6, 14.3, 4.3, luma(236), lab: [the notch (outside)], size: 3pt, stroke: (paint: luma(150), dash: "dashed"))
  line(q((10.775, 3.6)), q((10.775, 4.3)), q((14.3, 4.3)), stroke: 2pt + dark); line(q((14.3, 4.3)), q((14.3, 8.9)), stroke: 2pt + dark)
  // doors: red; the openings: blue; the outlet: brown
  for (a, b, l) in laundry-door { line(q(a), q(b), stroke: 3pt + red); content(q((10.9, 4.75)), anchor: "west", text(3pt, fill: red, l)) }   // the label in the passage's north part
  for (a, b, l) in chamber-door { line(q(a), q(b), stroke: 3pt + red); content(q((9.0, 7.05)), anchor: "west", text(3pt, fill: red, l)) }   // the label in the passage's east–west part, below the chamber
  line(q((11.0, 4.3)), q((11.9, 4.3)), stroke: 3pt + red); content(q((11.45, 4.05)), text(3pt, fill: red)[outside door 0.90])
  for (a, b) in opening { line(q(a), q(b), stroke: 3pt + blue); content(q(((a.at(0) + b.at(0)) / 2 - 0.1, (a.at(1) + b.at(1)) / 2)), anchor: "east", text(3pt, fill: blue)[open]) }
  for (a, b, l) in outlet { line(q(a), q(b), stroke: 3pt + rgb("#9c6b3c")); content(q(((a.at(0) + b.at(0)) / 2 - 0.1, (a.at(1) + b.at(1)) / 2)), anchor: "east", text(3pt, fill: rgb("#9c6b3c"), l)) }
  for e in extras { e(q) }
  content(q((7.1, 3.45)), anchor: "west", text(4.6pt, weight: "bold", fill: accent, title))
  if note != none { content(q((7.1, 9.05)), anchor: "west", text(3.2pt, fill: luma(90), note)) }
}
#let passage-today = ((8.95, 6.5), (10.775, 6.5), (10.775, 4.3), (12.875, 4.3), (12.875, 6.0), (11.975, 6.0), (11.975, 7.9), (8.95, 7.9))
#let passage-c5 = ((8.95, 5.1), (10.775, 5.1), (10.775, 4.3), (12.875, 4.3), (12.875, 6.0), (11.975, 6.0), (11.975, 7.9), (8.95, 7.9))
#let chamber-today = ((8.95, 5.1), (10.775, 5.1), (10.775, 6.5), (8.95, 6.5))
#let chamber-a = ((8.95, 5.5), (10.775, 5.5), (10.775, 6.5), (8.95, 6.5))
#let chamber-c5 = ((7.55, 6.5), (8.95, 6.5), (8.95, 8.67), (7.55, 8.67))
#let sketches(length: 1.0cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  panel(0, [BEFORE R-8 (N-2) · the door 0.55: fails], chamber-today, passage-today,
    (((10.775, 4.45), (10.775, 5.0), [0.55]),), (((9.75, 5.1), (10.55, 5.1), [chamber door 0.80 (from the laundry)]),),
    (((8.95, 5.2), (8.95, 6.4), [outlet 1.2 × 1.0]),), (((8.95, 6.6), (8.95, 7.8)),), note: [chamber inner 1.625 × 1.2 = 1.95 m² (rule ≥ 2.3: FAIL already)])
  panel(7.8, [A · APPLIED (R-8, 22 Dec 2026): the wall y 5.1 → 5.5, an OPEN opening], chamber-a, ((8.95, 6.5), (10.775, 6.5), (10.775, 5.5), (10.775, 4.3), (12.875, 4.3), (12.875, 6.0), (11.975, 6.0), (11.975, 7.9), (8.95, 7.9)),
    (((10.775, 4.475), (10.775, 5.375), [open 0.90, no leaf]),), (((9.75, 5.5), (10.55, 5.5), [dry equipment room: door 0.80 (from the laundry)]),),
    (((8.95, 5.6), (8.95, 6.4), [outlet 0.8 × 1.4]),), (((8.95, 6.6), (8.95, 7.75)),),   // R-9 (22 Dec 2026, owner): the applied option's passage opening to y 7.75 (the fin F-E1) · before: (8.95, 7.8)
    extras: ((q => { import cetz.draw: *; rect(q((8.95, 5.1)), q((10.775, 5.5)), fill: rgb("#dfe3e6"), stroke: 0.4pt + dark); line(q((8.95, 5.5)), q((10.775, 5.5)), stroke: (paint: amber, thickness: 0.8pt, dash: "dashed")); content(q((9.85, 5.3)), text(3pt, fill: amber)[beam B-C y 5.5 · the laundry +0.40]) }),),
    note: [R-8: the laundry 1.625 × 6.30; a 0.15 wall: the chamber 1.625 × 0.825 = 1.34 m², DRY; the cooler at the roof head])
  panel(15.6, [B · a sliding leaf in the 0.575], chamber-today, passage-today,
    (((10.775, 4.45), (10.775, 5.0), [slider 0.55]),), (((9.75, 5.1), (10.55, 5.1), [chamber door 0.80 (from the laundry)]),),
    (((8.95, 5.2), (8.95, 6.4), [outlet 1.2 × 1.0]),), (((8.95, 6.6), (8.95, 7.8)),),
    extras: ((q => { import cetz.draw: *; line(q((10.85, 5.05)), q((10.85, 5.6)), stroke: (paint: red, thickness: 1.2pt, dash: "dashed")); content(q((11.3, 5.35)), text(3pt, fill: red)[the leaf parked on the passage side]) }),),
    note: [no pocket: the chamber's RC wall south, the step wall north; ≈ 0.50 clear])
  panel(23.4, [C1 · the laundry through the chamber], chamber-today, passage-today,
    (((9.75, 5.1), (10.55, 5.1), [laundry door 0.90 (from the chamber)]),), (((10.775, 5.3), (10.775, 6.3), [chamber door 0.90 (from the passage)]),),
    (((8.95, 5.2), (8.95, 6.4), [outlet 1.2 × 1.0]),), (((8.95, 6.6), (8.95, 7.8)),),
    note: [the route passage → chamber (the trap's grating in the floor) → laundry])
  panel(31.2, [C5 · the chamber back to the liwan's corner (step 26)], chamber-c5, passage-c5,
    (((9.6, 5.1), (10.6, 5.1), [laundry door 1.00 on the south wall y 5.1]),), (((8.95, 6.7), (8.95, 7.5), [chamber door 0.80 (from the passage)]),),
    (((7.55, 6.7), (7.55, 8.1), [outlet 1.4 × 1.0]),), (((8.95, 5.2), (8.95, 6.4)),),
    extras: ((q => { import cetz.draw: *; line(q((7.55, 7.9)), q((7.55, 8.67)), q((8.95, 8.67)), stroke: (paint: amber, thickness: 0.8pt)); content(q((8.25, 8.8)), text(3pt, fill: amber)[0.77 proud of the liwan's edge]) }),),
    note: [chamber 1.2 × 1.97 = 2.36 m² (L5): PASS; the liwan −1.96 m²; the FF shaft must move: the gallery])
  line((0, -0.35), (1, -0.35), stroke: 1pt + dark); content((0.5, -0.6), text(4pt)[1 m])
})

// ---------- the PASS / FAIL table ----------
#let tbl(cols, head, rows, size: 6pt) = table(columns: cols, inset: 2.4pt, stroke: 0.3pt + luma(180), fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f3f1ea") },
  ..head.map(c => text(size + 0.3pt, weight: "bold", fill: accent, c)), ..rows.map(r => r.map(c => text(size, c))).flatten())
#let option-table(size: 5.4pt) = tbl((auto, 1.1fr, 1fr, 1.3fr, 1.3fr, 1.6fr, 1.5fr),
  ([Option], [Laundry door · clear width (E-05 ≥ 0.85)], [Laundry · clear size], [Chamber inner vs L5 1.2 × 1.97 (M-03 ≥ 2.3 m²)], [Air path / outlet (M-02, M-03: ≤ 2.5 m/s at ≈ 1.88 m³/s)], [Other effects (rooms, walls, beams, FF)], [PASS / FAIL per rule]), (
  ([*Today* (N-2)], [0.55 gap → #r2(today.door) clear #pf(false)], [#r2(today.laundry.at(0)) × #r2(today.laundry.at(1)) = #r2(area(today.laundry)) m²], [#r2(today.chamber.at(0)) × #r2(today.chamber.at(1)) = #r2(area(today.chamber)) m² (#r1(area(today.chamber) / chamber-rule * 100) %) #pf(false): step 33's shortening already fails the chamber check], [outlet 1.2 × 1.0 onto the north liwan → #r2(vout(today.outlet)) m/s #pf(true); the breeze along the liwan], [—], [E-05 FAIL · E-06 PASS (the leg 1.0) · M-03 FAIL (chamber) · M-02 PASS · S-02 PASS · R-03 PASS · R-02 PASS]),
  ([*A · APPLIED in R-8* (22 Dec 2026, the owner; as refined in S-2: a 0.15 wall, the outlet 0.8 × 1.4, the cooler at the roof head; *an OPEN opening 0.90 with no door leaf* instead of the door: 1.00 between the wall faces, ≥ 0.85 clear #pf(true))], [N-3a's reading (5 Dec 2026): the chamber's north wall y 5.1 → 5.5 (under beam B-C): gap 4.425–5.4 = 0.975 → a 0.95 opening, 0.90 leaf, #r2(A.door) clear #pfm(true, marginal: true); the smallest move with ≥ 0.85], [#r2(A.laundry.at(0)) × #r2(A.laundry.at(1)) = #r2(area(A.laundry)) m² (+0.65)], [#r2(A.chamber.at(0)) × #r2(A.chamber.at(1)) = #r2(area(A.chamber)) m² (#r1(area(A.chamber) / chamber-rule * 100) %) #pf(false): the trap 0.8 × 0.7 and the fan cabinet 0.45 × 0.6 fit side by side (1.25 of 1.625), the cooler's 0.8 × 0.7 and a standing place do not], [the west wall 0.80 inner: outlet 0.8 × 1.0 → #r2(vout(A.outlet)) m/s #pfm(true, marginal: true); the turn over the trap in 0.8 m: the breeze path at risk], [the chamber's north wall sits under beam B-C; the FF shaft (y 5.5–6.5) stays over the chamber: no FF change; nothing else moves; the step wall y 4.30 kept], [E-05 PASS (margin) · E-06 PASS · M-03 FAIL (chamber 57 %, no cooler) · M-02 PASS (margin) · S-02 PASS · R-03 PASS · R-02 PASS]),
  ([*B*], [a surface-sliding leaf in the 0.575: ≈ #r2(B.door) clear #pf(false) (below even the maid bath's 0.70 exception); a laundry basket 0.45–0.55 passes sideways only; no pocket possible (the chamber's RC wall south, the step wall north)], [#r2(area(B.laundry)) m², unchanged], [#r2(area(B.chamber)) m², unchanged #pf(false)], [unchanged, #r2(vout(B.outlet)) m/s #pf(true)], [the parked leaf runs on the passage side over the chamber's east wall (y 5.1–5.65); nothing else], [E-05 FAIL · E-06 PASS · M-03 FAIL (as today) · M-02 PASS · S-02 PASS · R-03 PASS · R-02 PASS]),
  ([*C1*], [the laundry through the chamber: the chamber's door from the passage in its east wall x 10.775 (y 5.3–6.3, a 1.00 opening) and the laundry's door from the chamber in its north wall: both #r2(C1.door) clear #pf(true)], [#r2(area(C1.laundry)) m², unchanged], [#r2(area(C1.chamber)) m², unchanged #pf(false)], [unchanged, #r2(vout(C1.outlet)) m/s; but the laundry route crosses the foot chamber (the dust trap's grating in the floor, the filter cabinet, the cooler; sealed for path (b)'s positive pressure) #pf(false)], [the laundry's 0.55 door removed; the chamber a passage room: dust and lint into the air path, the chamber's door opened daily], [E-05 PASS · E-06 FAIL (the route through an equipment room) · M-03 FAIL (chamber; the trap in the walking line) · M-02 FAIL (the air path crossed) · S-02 PASS · R-03 PASS · R-02 PASS]),
  ([*C5*], [the chamber back to the liwan's south-east corner (x 7.55–8.95 × y 6.5–8.67, step 26): the strip x 8.95–10.775 × y 5.1–6.5 joins the passage and the laundry's door goes on its SOUTH wall y 5.1 (x 9.6–10.6): a 1.00 opening, #r2(C5.door) clear #pf(true)], [#r2(area(C5.laundry)) m², unchanged], [#r2(C5.chamber.at(0)) × #r2(C5.chamber.at(1)) = #r2(area(C5.chamber)) m² = L5 exactly (#r1(area(C5.chamber) / chamber-rule * 100) %) #pf(true)], [outlet 1.4 × 1.0 in its west wall (y 6.7–8.1) along the liwan → #r2(vout(C5.outlet)) m/s #pf(true); the chamber's door from the passage in its east wall x 8.95 (y 6.7–7.5); the opening into the liwan moves north to y 5.2–6.4], [the liwan 4.5 × 2.7 → minus the chamber's corner 1.4 × 1.4: 12.15 → 10.19 m² clear; the courtyard −1.08 m² (the chamber 0.77 proud of the liwan's edge, a visible mass); the passage +2.56 m² on axes; beam B-Q (y 6.5) lands on the chamber, the liwan's upstand beam spans 3.3 m to it; the FF SHAFT must move over the new chamber: it stands under the north gallery (x 4.25–10.15 × y 6.5–7.9, 1.4 clear) and the family WC basin loses the malqaf's north face: FF-15 / FF-17 to redo], [E-05 PASS · E-06 PASS · M-03 PASS · M-02 PASS (as step 26) · S-02 PASS · R-03 PASS · R-02 FAIL (the FF shaft and gallery to redo)]),
))

// ---------- the recommendation ----------
#let recommendation = [
  *DECIDED · R-8 (22 Dec 2026, the owner): OPTION A, with an OPEN opening (no door leaf), APPLIED* in data/rooms\_gf.csv, design\_gf.typ and studies/east\_wing.typ, as refined in S-2 (studies/g4\_services.typ): the chamber's wall on y 5.5 (0.15 thick), the chamber 1.625 × 0.825 = 1.34 m² as a dry equipment room, the outlet 0.8 × 1.4 (2.42 m/s), the cooler at the malqaf head on the roof, the laundry 1.625 × 6.30 clear with a 0.90 opening. E-05 for the laundry: PASS. What follows is the study of 5 Dec 2026, kept as the record. \
  *Ranked:* *1 · C5* (the chamber back to the liwan's corner): the only option that passes the door rule AND the chamber rule on the ground floor; its price is the liwan's corner (−1.96 m²) and a first-floor redo of the shaft and the north gallery. *2 · A* (the wall to y 5.5): the door passes with no first-floor change, but the chamber falls to 1.30 m² (57 % of the rule): only if the owner drops the cooler's space and accepts a trap-and-fan chamber. *3 · C1* and *B*: rejected (a route through the dust-trap chamber; a 0.50 slider). *Note:* today's chamber (1.95 m²) already fails M-03 since step 33 shortened it to the laundry's line: every option but C5 keeps that failure.
]

// ====================================================================================== the study's own page
#text(14pt, weight: "bold", fill: accent)[N-3a · the laundry door options (5 Dec 2026) · DECIDED in R-8 (22 Dec 2026): option A with an open opening, applied]\
#text(7.5pt, fill: gray)[Taif / Palm House · V11-idea · branch idea-ne-corner · after N-2 (the step wall y 4.30) the laundry's door on x 10.775 has only 0.575 m between the step wall's inner face (y 4.425) and the malqaf chamber's wall (y 5.0): four options against V11's rules (E-05 doors ≥ 0.85 clear · E-06 routes ≥ 1.0 · M-03 the foot chamber ≥ 2.3 m², the outlet ≤ 2.5 m/s at ≈ 1.88 m³/s · M-02 / M-05 the breeze onto the liwan · S-02 the step wall on y 4.30 · R-03 no slivers · R-02 the first floor unchanged) · 1 m = 1 cm in the sketches]
#v(6pt)
#sketches(length: 1.0cm)
#v(8pt)
#option-table(size: 5.6pt)
#v(6pt)
#text(7pt)[#recommendation]
