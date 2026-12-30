// guest_wing.typ · Taif / Palm House · layout study of the WEST WASH BLOCK: the family powder room + the office + the guest wing as one design (compile THIS file) · R-4b (9 Dec 2026): the powder room / office wall on CSV y 9.9, the two basins on the lift wall, a sliding WC door · R-3 (8 Dec 2026): the hospitality kitchen removed
// Ground floor V10.0 (the owner's review of 10 Nov 2026, redrawn: the powder room's WC compartment across the full width; the guest WC and the three basins two rectangles side by side onto the guest passage; 11 Nov 2026: the WC's door back on its south wall from the basins room, the shower a mixer on the wall only). Stand-alone: all data is in this file. Source of truth for the block;
// ../design_gf.typ + ../data/rooms_gf.csv carry the same rooms and doors (main CSV y = local y + 10.4). Keep both in step.
#import "@preview/cetz:0.4.2"
#set page(paper: "a4", margin: 12mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 8pt)

// ---------- The block (local coordinates, metres: origin = NW corner, x east, y SOUTH) ----------
#let W = 2.75            // block width  (main CSV: x 0–2.75)
#let D = 13.85           // block depth: local y 0 = CSV y 10.4, down to the south wall CSV y 24.25 (R-1)
#let Y0 = -3.5           // R-3 (8 Dec 2026): the block still starts at CSV y 6.9 (the family powder room is right south of the lift now) · R-2 (6 Dec 2026): the block starts at CSV y 6.9 (the hospitality kitchen takes the old utility room; its north wall = the lift's south wall) = local y −3.5; the frame not re-based · R-1: CSV y 8.9
#let scale = 1.35cm      // 1 m on paper

// ---------- Doors and openings: ((x1, y1), (x2, y2), label) on the walls ----------
#let doors = (
  // R-3 (8 Dec 2026, owner): the hospitality kitchen and the old powder room (CSV y 12.9–16.6) removed with their openings; the powder room right south of the lift, the office south of it
  ((2.75, -2.1), (2.75, -0.75), [powder room: open 1.35 to the riwaq, no door]),   // R-4b: kept (CSV y 8.3–9.65; a 0.15 nib to the y 9.9 wall's face) · R-3: CSV y 8.3–9.65, between the columns C10 (y 7.9) and C11 (y 10.4); no door, as before
  ((0.15, -1.9), (1.05, -1.9), [WC door 0.80 leaf · opens OUT]),   // R-6 (21 Dec 2026, owner): NO sliding door: a normal HINGED door, a 0.80 leaf in a 0.90 opening (0.75 clear), opening OUTWARD into the powder room; at the WEST end of the north partition (CSV y 8.5, x 0.15–1.05), hinged on the west side, so the open leaf lies flat on the west wall (CSV y 7.65–8.45, 0.10 clear of the counter) and stands in nobody's way; the compartment keeps its size (x 0–1.8 × y 8.5–9.9) · R-5 (20 Dec 2026, E-05, owner; was ((0.95, -1.9), (1.75, -1.9)), a 0.80 SLIDING leaf): a MAIN bath: 0.70 → 0.80 (CSV x 0.95–1.75; 0.70 clear: a recorded exception to the 0.85 rule); so that the 0.80 leaf can still park west (x 0.13–0.95) the compartment is 0.20 wider (its east partition x 1.6 → 1.8) · R-4b (9 Dec 2026, owner): kept in the compartment's NORTH partition (CSV y 8.5, x 0.85–1.55) as a SLIDING leaf: it parks WEST on the partition's north face (x 0.13–0.85), nothing swings into the 1.25 deep compartment; it faces north, so the pan is never seen from the riwaq · R-3 (was a hinged 0.70 at x 0.55–1.25 on CSV y 8.65): in the compartment's NORTH partition, from the basins area; it faces north, so the riwaq sees only its edge
  // R-16 (30 Dec 2026, the owner's decision): the office's family door from the riwaq REMOVED (was ((2.75, 0.4), (2.75, 1.4), [office · family door 1.00 (from the riwaq)]), CSV y 10.8–11.8): a solid wall, free for full-length bookshelves; the office keeps ONE door, from the serving passage   // R-5 (E-05): 0.90 → a 1.00 opening (CSV y 10.8–11.8) · R-3: CSV y 10.8–11.7, clear of the column C11; it opens in
  ((0.2, 6.2), (1.2, 6.2), [office · guest door 1.00]),   // R-5 (E-05): 0.90 → a 1.00 opening (CSV x 0.2–1.2) · R-3: on the office's south wall (CSV y 16.6) from the serving passage, straight opposite door 2: visitors come from the guest side
  ((0.0, 0.8), (0.0, 2.0), [west window 1.20]),   // R-3: the office, CSV y 11.2–12.4
  ((0.0, 4.6), (0.0, 5.8), [west window 1.20]),   // R-3: the office, CSV y 15.0–16.2 (clear of the column at y 14.4)
  ((2.75, 6.35), (2.75, 7.35), [door 1 · 1.00 (to the riwaq)]),   // R-5 (E-05): 0.90 → a 1.00 opening (CSV y 16.75–17.75)
  ((0.1, 7.6), (1.15, 7.6), [door 2 · 1.05]),   // R-1: the serving / guest line local 7.4 → 7.6 (CSV y 18.0)
  ((1.65, 8.85), (2.55, 8.85), [WC door 0.90 (south, from the basins room; hinged west, opens in)]),   // FF-21: on the y 19.25 CSV line (local 8.85)   // 11 Nov 2026 (owner): back where it was before the redraw; its swing (x 1.35–2.25, y 8.1–9.0) clears the WC (x 2.2–2.65)
  ((1.5, 9.1), (1.5, 10.9), [wide opening 1.8 to the basins]),   // R-1: the guest passage's east wall x 1.25 → 1.5
  ((0.0, 11.1), (0.0, 12.5), [guest door 1.40 (2 leaves)]),
  ((2.75, 11.75), (2.75, 13.55), [open 1.80 to majlis]),
)

// ---------- Extra walls and screens: ((x1, y1), (x2, y2), label) ----------
#let walls = (
  // R-3: the kitchen / powder room wall (local 2.5), the old compartment's partition (local 4.15) and the 0.25 service wall with the old stack (local 5.95) removed: the office is ONE room, its south wall (local 6.2) a plain 0.20 wall
  ((0.0, -0.5), (2.75, -0.5), []),   // R-4b (9 Dec 2026, owner): the powder room / office wall on CSV y 9.9 (was y 10.4), full height, 0.20: under the first-floor suite bath / dressing wall, also moved to y 9.9 (wall on wall) · R-3: the powder room / office wall on CSV y 10.4, full height, 0.20: under the first-floor suite bath / dressing wall (wall on wall)
  ((0.0, -1.9), (1.8, -1.9), [100 mm]),   // R-5: x 0–1.8 (≈ 1.63 × 1.25 clear): 0.20 wider for the 0.80 sliding leaf · R-4b: the WC compartment's partitions: x 0–1.6 × CSV y 8.5–9.9 (≈ 1.43 × 1.25 clear), in the south-west corner against the y 9.9 wall; 1.6 wide so the 0.70 sliding leaf can park · R-3 (was x 0–1.4 × y 8.65–10.4): the WC compartment's partitions: x 0–1.4 × CSV y 8.65–10.4 (≈ 1.22 × 1.6 clear), in the south-west corner against the y 10.4 wall
  ((1.8, -1.9), (1.8, -0.5), []),   // R-5: x 1.6 → 1.8
)

// ---------- Fixtures (drawn thin, not counted): (x0, y0, x1, y1, label) ----------
#let fixtures = (
  // R-3 (8 Dec 2026): the hospitality kitchen's counters and the old powder room's fixtures removed
  (0.15, -3.4, 2.6, -2.85, [counter]),   // R-4b (9 Dec 2026, owner): ONE counter 2.45 × 0.55 on the NORTH wall (the lift's wall, CSV y 7.0–7.55) with the two basins and a full-width mirror above; the pipes run inside the counter from the west wall (no chase in the lift's wall)
  (0.5, -3.32, 1.0, -2.93, [basin]), (1.75, -3.32, 2.25, -2.93, [basin]),   // R-4b: exactly two basins, 1.25 m between centres · R-3 (was a 1.45 m vanity on the west wall, CSV y 7.0–8.45): the powder room's two basins under a large mirror on the west wall, in the north part (CSV y 7.0–8.45)
  (0.56, -1.15, 1.11, -0.6, [WC]),   // R-4b: wall-hung, on the y 9.9 wall (the compartment's south wall), 0.70 clear in front of it · R-3: wall-hung, on the y 10.4 wall inside the compartment; the stack in the compartment's south-west corner, shared with the suite bath above (wet over wet)
  (1.3, -0.9, 1.7, -0.6, [basin]),   // R-6 (21 Dec 2026): the small hand basin moved off the west wall (it would stand in the new doorway) to the SOUTH wall east of the pan (CSV x 1.30–1.70 × y 9.50–9.80, on the same wet wall; 0.47 from the pan's centre line) · R-4b (was (0.15, -1.78, 0.45, -1.4), on the west wall): moved with the compartment · R-3: the small hand basin inside the compartment, on the west wall, clear of the door's swing
  (0.2, -0.35, 1.7, 0.0, [bookcase]),   // R-4b: on the office's new north wall (CSV y 9.9) · R-3: the office (indicative): a bookcase on its north wall …
  (0.2, 2.2, 0.95, 3.8, [desk]),   // … the desk on the west wall beside the north window …
  (1.9, 3.9, 2.6, 5.8, [sofa · visitors]),   // … the visitors' sofa on the east wall at the guest end
  (1.95, 7.6, 2.05, 7.7, [shower mixer (on the wall)]),   // 11 Nov 2026 (owner): only a shower mixer on the north wall: no shower zone, no floor marking; a floor drain
  (3.5, 8.0, 4.15, 8.45, [WC · hand spray]),                       // FF-21: the guest WC pan in the room's east part (the riwaq's old dead end), on its east wall, clear of the door's swing
  (1.6, 10.45, 2.65, 10.9, [trough · 3 taps · mirror]),   // R-1 (6 Dec 2026, owner): the 3-tap trough on the room's SOUTH wall (1.05 m long: 3 taps at 0.35 m centres), so the WC's door (local y 8.85) has a clear landing 1.5 m deep in front of it (≥ 0.9)
  (2.25, 11.05, 2.65, 11.7, [shoes · hooks]),                       // foyer: shoe cabinet + bisht / shemagh hooks, wall facing the entrance
)

// ---------- Neighbours (context only, drawn grey) ----------
#let neighbours = (
  // R-2: the utility room (the old neighbour north of the block) is gone: the block's north wall is the lift's south wall (CSV y 6.9), the stair north of the lift
  ((2.75, -3.5), (4.25, 7.6), [Riwaq (ends at y 18.0 CSV, R-1)]),
  ((2.75, 8.85), (5.0, 13.85), [Men's majlis]),
)

// ---------- Rooms: (name, x, y, w, d, colour) · x, y = centre, local metres from the block's NW corner, y south ----------
// put // in front of a line to switch a room off
#let rooms-data = (
  ("Family powder room (WC · 2 basins)", 1.375, -2.0, 2.75, 3.0, "basin"),   // R-4b (9 Dec 2026, owner): CSV y 6.9–9.9 (local −3.5 to −0.5), ≈ 2.53 × 2.80 clear: 0.5 shorter; the basins on the north (lift) wall, the WC compartment south-west · R-3 (8 Dec 2026, owner): RIGHT SOUTH OF THE LIFT, CSV y 6.9–10.4 (local −3.5–0): the basins north, the small WC compartment south against the y 10.4 wall, under the first-floor suite bath · R-2: the hospitality kitchen was here (removed)
  ("Office", 1.375, 2.85, 2.75, 6.7, "office"),   // R-4b (9 Dec 2026, owner): CSV y 9.9–16.6 (local −0.5 to 6.2), ≈ 2.53 × 6.50 clear: 0.5 longer · R-3 (was y 10.4–16.6, ≈ 2.53 × 6.0 clear): ONE long room, CSV y 10.4–16.6 (local 0–6.2), ≈ 2.53 × 6.0 clear; a door from the riwaq and a door from the serving passage; west windows
  ("Serving passage (2 doors)", 1.375, 6.9,   2.75, 1.4,  "pantry"),   // R-1: y 16.6–18.0 CSV (local 6.2–7.6), 1.2 m clear, no shelf, no fixed equipment
  ("Guest WC",                  2.125, 8.225, 1.25, 1.25, "wc"),   // R-1: x 1.5–4.25 × y 18.0–19.25 CSV (local 7.6–8.85), 2.55 × 1.05 clear with the annex
  ("Guest basins (trough · 3 taps)", 2.125, 9.925, 1.25, 2.15, "basin"),   // R-1: x 1.5–2.75; the trough on its south wall
  ("Guest passage",             0.75,  9.3,   1.5,  3.4,  "circ"),   // R-1: x 0–1.5 (1.28 clear) × y 18.0–21.4 CSV
  ("Foyer + entry",             1.375, 12.425, 2.75, 2.85, "foyer"),   // R-1: to the south wall y 24.25 CSV
)
// FF-21 (3 Dec 2026): a room part OUTSIDE the block (drawn, not counted in the block's checks): the guest WC's east part in the riwaq's old dead end (x 2.75–4.25 × y 17.5–19.25 CSV); with the west part ONE rectangle x 1.25–4.25
#let annexes = (("Guest WC · east part (R-1)", 3.5, 8.225, 1.5, 1.25, "wc"),)
#let colours = (pantry: rgb("#efe3c8"), wc: rgb("#d9e6ec"), basin: rgb("#cfe6ef"), circ: rgb("#f2efe8"), foyer: rgb("#e9d9c4"), office: rgb("#e3e8d4"))
#let rows = rooms-data.map(((n, x, y, w, d, c)) => (name: n, x: str(x), y: str(y), w: str(w), d: str(d), colour: c))
#let box(r) = {
  let x = float(r.x); let y = float(r.y); let w = float(r.w); let d = float(r.d)
  (x - w / 2, y - d / 2, x + w / 2, y + d / 2)
}
#let q(x, y) = (x, -y)
#let r2(v) = str(calc.round(v, digits: 2))

// ---------- Checks ----------
#let eps = 0.001
#let issues = ()
#for r in rows {
  let (x0, y0, x1, y1) = box(r)
  if x0 < -eps or y0 < Y0 - eps or x1 > W + eps or y1 > D + eps { issues.push(r.name + " leaves the block") }
}
#for i in range(rows.len()) {
  for j in range(i + 1, rows.len()) {
    let (a0, b0, a1, b1) = box(rows.at(i))
    let (c0, d0, c1, d1) = box(rows.at(j))
    if calc.min(a1, c1) - calc.max(a0, c0) > eps and calc.min(b1, d1) - calc.max(b0, d0) > eps {
      issues.push(rows.at(i).name + " overlaps " + rows.at(j).name)
    }
  }
}
#let used = rows.map(r => float(r.w) * float(r.d)).sum(default: 0)
#let free = W * (D - Y0) - used
#if calc.abs(free) > 0.01 { issues.push("unassigned area inside the block: " + r2(free) + " m²") }

// ---------- Page ----------
#text(16pt, weight: "bold", fill: rgb("#2f6b4f"))[West wash block · family + guest · layout study]\
#text(8pt, fill: gray)[Taif / Palm House · Ground floor V10.0 (the owner's review, 10 Nov 2026) · V11-idea R-4b (9 Dec 2026) · R-5 (20 Dec 2026): the doors (E-05) · block #r2(W) × #r2(D - Y0) m = #r2(W * (D - Y0)) m² (CSV y 6.9–24.25) · scale 1 m = 1.35 cm · north up]
#v(6pt)
#grid(columns: (auto, 1fr), column-gutter: 14pt,
  cetz.canvas(length: scale, {
    import cetz.draw: *
    for ((a, b), (c, d), l) in neighbours {
      rect(q(a, b), q(c, d), fill: luma(240), stroke: (paint: luma(190), dash: "dashed"))
      content(q((a + c) / 2, (b + d) / 2), text(6.5pt, fill: gray, l))
    }
    for r in rows {
      let (x0, y0, x1, y1) = box(r)
      rect(q(x0, y0), q(x1, y1), fill: colours.at(r.colour, default: luma(230)), stroke: 0.6pt + rgb("#3d4a45"))
      let lc = if r.name.starts-with("Family powder") { (1.7, y0 + 0.75) } else { ((x0 + x1) / 2, (y0 + y1) / 2) }   // R-3: the powder room's label in its basins part, off the compartment
      content(q(..lc), align(center, text(6pt)[*#r.name*\ #r2(float(r.w)) × #r2(float(r.d))\ #r2(float(r.w) * float(r.d)) m²]))
    }
    for (n, x, y, w, d, col) in annexes {   // FF-21
      rect(q(x - w / 2, y - d / 2), q(x + w / 2, y + d / 2), fill: colours.at(col, default: luma(230)), stroke: 0.6pt + rgb("#3d4a45"))
      content(q(x, y), align(center, text(6pt)[*#n*\ #r2(w) × #r2(d)\ #r2(w * d) m²]))
    }
    for (x0, y0, x1, y1, l) in fixtures {
      rect(q(x0, y0), q(x1, y1), fill: white.transparentize(30%), stroke: (paint: gray, thickness: 0.4pt, dash: "dashed"))
      content(q((x0 + x1) / 2, (y0 + y1) / 2), angle: if (y1 - y0) > (x1 - x0) { 90deg } else { 0deg }, text(4.6pt, fill: gray, l))
    }
    rect(q(0, Y0), q(W, D), stroke: 2pt + rgb("#3d4a45"))
    // family / guest line: one wall across the block, crossed only through the serving passage
    line(q(0, 7.6), q(4.25, 7.6), stroke: 1.4pt + rgb("#3d4a45"))   // FF-21: one straight wall x 0 → 4.25 (the guest WC's north wall and the riwaq's end)
    for ((a, b), (c, d), l) in walls {
      line(q(a, b), q(c, d), stroke: 2pt + rgb("#3d4a45"))
      content(q(c - 0.08, d + 0.12), anchor: "north-east", text(5.5pt, fill: rgb("#3d4a45"), l))
    }
    for ((a, b), (c, d), l) in doors {
      line(q(a, b), q(c, d), stroke: 4pt + rgb("#b5452f"))
      let vertical = calc.abs(a - c) < 0.01
      if vertical and a > W - 0.01 { content(q(a + 0.15, (b + d) / 2), anchor: "west", text(6pt, fill: rgb("#b5452f"), l)) }
      else if vertical and a < 0.01 { content(q(a - 0.15, (b + d) / 2), anchor: "east", text(6pt, fill: rgb("#b5452f"), l)) }
      else if vertical { content(q(a - 0.1, (b + d) / 2), anchor: "east", text(6pt, fill: rgb("#b5452f"), l)) }
      else { content(q((a + c) / 2, b - 0.12), anchor: "south-west", text(6pt, fill: rgb("#b5452f"), l)) }
    }
    // scale bar
    line(q(0, D + 0.6), q(1, D + 0.6), stroke: 1.2pt)
    content(q(0.5, D + 0.85), text(6pt)[1 m])
  }),
  [
    #set text(6.8pt)
    #text(10pt, weight: "bold", fill: rgb("#2f6b4f"))[Rooms]
    #table(columns: (auto, auto, auto), stroke: none, inset: 2.5pt,
      [*Room*], [*w × d (m)*], [*m²*],
      ..rows.map(r => ([#r.name], [#r2(float(r.w)) × #r2(float(r.d))], [#r2(float(r.w) * float(r.d))])).flatten(),
      [*Block*], [#r2(W) × #r2(D - Y0)], [*#r2(W * (D - Y0))*],
    )
    #v(4pt)
    #if issues.len() == 0 { text(fill: rgb("#2f6b4f"), weight: "bold")[✓ All rooms inside the block, no overlaps, no gaps] } else { block(fill: rgb("#fbe3dd"), inset: 5pt, radius: 2pt)[#text(fill: rgb("#b5452f"), weight: "bold")[WARNING]\ #issues.map(i => [• #i]).join(linebreak())] }
    #v(6pt)
    #text(10pt, weight: "bold", fill: rgb("#2f6b4f"))[Route]
    *Guests:* double door (north end of the foyer's west wall) → foyer: shoes and bisht on the wall opposite → turn south → 1.80 m opening into the men's majlis (south end of the east wall). For washing: foyer → guest passage → the three basins (a wide opening) and the WC (its door from the basins room).\
    *Family:* riwaq → the family *powder room* right south of the lift (open to the riwaq through a 1.35 m opening, no door; the two basins in one counter under the mirror on its north wall, the small WC compartment in its south-west corner with its own hinged door opening out, a WC and a hand basin) · the *office* by its riwaq door.\
    *Office visitors:* foyer → guest passage → door 2 → serving passage → the office's guest door straight ahead; they never enter the family side.\
    *Serving:* main kitchen → riwaq → door 1 → *serving passage* → door 2 → guest passage → foyer → majlis. The two doors are never open together: the family leaves the tray, closes door 1 and calls the host; the host opens door 2 and collects. Door 1 locks from the riwaq side, door 2 from inside the passage, so the family controls both. The guest side has no door onto the riwaq.
    #v(4pt)
    #text(10pt, weight: "bold", fill: rgb("#2f6b4f"))[Rules]
    - *R-6 (21 Dec 2026, owner): the WC door a normal HINGED door, a 0.80 leaf* (0.90 opening, 0.75 clear) *opening OUT into the powder room*, no sliding leaf: at the west end of the north partition (x 0.15–1.05), hinged west; open, it lies on the west wall, 0.10 clear of the counter (it sweeps the west basin's standing place). *The compartment keeps its size, ≈ 1.63 × 1.25 clear*; its hand basin moves to the south wall; *the two counter basins are kept*; the pan stays out of sight.
    - *R-5 (20 Dec 2026), doors (E-05, owner):* the office's two doors and serving door 1 *1.00 / 0.90 leaf*; the WC compartment 0.20 wider (x 0–1.8); the guest WC 0.90 as before.
    - *Family powder room 2.75 × 3.0 (R-4b, 9 Dec 2026, the owner's review part 4): right south of the lift,* x 0–2.75 × y 6.9–9.9 CSV (≈ 2.53 × 2.80 clear, 7.07 m²; R-3: 2.75 × 3.5 to y 10.4), under the first-floor suite bath, which is exactly the same rectangle (wet over wet, wall on wall). *The two basins on the NORTH wall, the lift's wall:* one counter 2.45 × 0.55 with exactly two basins under a full-width mirror; the pipes inside the counter from the west wall, nothing chased into the lift's wall (R-3: a 1.45 m vanity on the west wall). *The WC compartment in the south-west corner against the y 9.9 wall:* x 0–1.6 × y 8.5–9.9 (≈ 1.43 × 1.25 clear, 100 mm partitions) with the wall-hung WC on the south wall (0.70 clear in front) and a small hand basin on the west wall; *its 0.70 door kept in its NORTH partition as a SLIDING leaf* (x 0.85–1.55; it parks west on the partition's north face), so nothing swings in the small compartment. The compartment is 1.6 wide (1.4 in the R-4a sketch) so that the leaf can park. Between the counter and the compartment 0.90 m to stand; east of the compartment 1.00 m. *Open to the riwaq, no door, no screen:* the 1.35 m opening at y 8.3–9.65 as before, between the columns C10 and C11. *Sight line:* through the open sliding door the deepest point seen from the riwaq is y ≈ 8.75 on the west wall; the pan starts at y 9.25: *the pan is never seen from the riwaq.* *No shower*; no window (an extract fan to the west wall). The stack in the compartment's south-west corner, shared with the suite bath above. *A main valve set* for the room on the west wall under the counter (R-4b, item 6); the *house's main valve* enters on this west wall (y ≈ 9.05).
    - *Office 2.75 × 6.7 (R-4b, 9 Dec 2026): ONE long room* x 0–2.75 × y 9.9–16.6 CSV (≈ 2.53 × 6.50 clear, #r2(2.75 * 6.7) m² on axes; R-3: y 10.4–16.6, ≈ 2.53 × 6.0 clear). *R-16 (30 Dec 2026, owner): ONE door*, from the *serving passage* (its south wall y 16.6, x 0.2–1.2, straight opposite door 2: the guest side), so visitors reach it through the guest door, the guest passage and door 2 without entering the family side; the riwaq door is REMOVED (a solid wall: bookshelves). Two west windows 1.20 (y 11.2–12.4 and y 15.0–16.2). Dry: no pipes; nothing wet above it (the suite dressing and the bedroom). *Its north wall y 9.9 is a full 0.20 wall under the first-floor bath / dressing wall (wall on wall, R-4b);* the columns C4 and C11 (y 10.4) stand in its side walls 0.5 m south of that wall, the frame beam B13 between them hidden in the slab; the first-floor dressing / bedroom wall y 12.9 crosses it on the beam B-X (structure).
    - *The hospitality kitchen is removed (R-3):* coffee, tea and trays for the men's majlis come from the main kitchen through the riwaq and door 1. The old 0.25 service wall and its stack on y 16.6 are removed with the old WC.
    - Serving passage 2.75 × 1.4 on axes (R-1: its north wall y 16.1 → 16.6, its south wall y 17.8 → 18.0 CSV), *1.20 m clear*, no shelf and no fixed equipment; door 1 0.90 m to the riwaq (0.5 m south with the passage), door 2 1.05 m to the guest passage; R-3: a third door, the office's guest door 0.90 on its north wall, opposite door 2. Opposite door 1 the living's west wall is solid and full height; privacy rests on the two doors.
    - *Guest WC (R-1, 6 Dec 2026): ONE RECTANGLE 2.75 × 1.25 on axes (≈ 2.55 × 1.05 clear), x 1.5–4.25 × y 18.0–19.25 CSV:* its north wall on the y 18.0 serving / guest line (the whole line moved from y 17.8: one straight wall from x 0 to x 4.25, no jog), its south wall on the y 19.25 men's majlis line, its west wall on the guest passage's new east wall x 1.5; its *0.90 door* on its south wall from the basins room (x 1.65–2.55), with a clear landing in front of it; inside only the WC (on the east wall) and a shower mixer on the north wall.
    - *Guest basins 1.25 × 2.15 (R-1: x 1.5–2.75, ≈ 1.05 × 1.95 clear):* the rectangle right next to the WC (y 19.25–21.4 CSV), open to the guest passage through a *1.8 m wide opening* (y 19.5–21.3); the *3-tap trough on the SOUTH wall* under a mirror (1.05 m long, the taps at 0.35 m centres: tight for three, comfortable for two), so the WC's door has a clear landing 1.5 m deep (≥ 0.9). *Guest passage 1.5 wide (R-1: its east wall x 1.25 → 1.5), 1.28 clear.*
    - Foyer 2.75 × 2.85 (R-1: the south facade y 24 → 24.25): double door 1.40 m (two leaves, opening in) at the north end of the west wall; 1.80 m opening, no door, in the east wall into the men's majlis (5.0 m deep now). The two openings overlap by ≈ 0.75 m along the foyer, so the bent entry is only partial.
    - One strip of wet rooms on one drain run, the west buried run (R-3 / R-4b: the powder room's three basins and WC at the north end, then the guest WC's floor drain and WC and the three guest basins; the office between them is dry), cleanout under the serving passage. The first-floor suite bath stacks over the powder room.
  ],
)
