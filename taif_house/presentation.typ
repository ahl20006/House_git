// presentation.typ · Taif / Palm House V11.0 (17 Nov 2026: the north-east corner as one step and the house 1.3 m south, the twin bedrooms, the 3D rebuilt) · presentation set, A3, 12 sheets (ground floor, first floor, roof, elevations) · compile THIS file
//   typst compile --root taif_house taif_house/presentation.typ taif_house/output/Taif_House_V11.0_presentation.pdf
// Every number comes from the project files: data/rooms_gf.csv, data/rooms_ff.csv, data/decisions.csv, data/open_items.csv, the design files
// (placement, gaps) and the studies (doors, windows, furniture, fixtures, the treadmill, the sections and the light check). Walls are drawn with
// thickness from the room outlines (250 mm outer, 200 mm inner, 100 mm dry partitions, the steel windows W1 / W2 on the courtyard edges since V7.0). Ground-floor doors and
// windows outside the two studied blocks are indicative.
#import "@preview/cetz:0.4.2"
#import "base.typ": land, env, drv, lane, nwall, south, T1, T2, Ms, north, accent, edges, seg-dist, sample
#import "design_gf.typ": shift, env-gap, outline-csv-gf, outline-csv-gf-floor, outline-gf, tower-csv, shaft-csv
#import "studies/ff_family.typ" as fam
#import "studies/east_wing.typ" as ew
#import "studies/guest_wing.typ" as gw
#import "studies/sections.typ" as sec
#import "studies/roof.typ" as rf
#import "studies/g6_rooms.typ" as g6
#import "studies/g7_roof.typ" as rfi   // S-3 (23 Dec 2026): the idea's roof, elevations and sections (group 7); roof.typ stays V11's record
#import "docs/review/review_idea.typ" as rv   // S-3 (R-12): the design review re-scored on the idea
#import "studies/final_comparison.typ" as fc   // S-3: the final comparison, groups 1–7 (read from data/study_register.csv)
#import "studies/ff_buildable.typ" as bl   // FF-3: the first floor's buildable area (areas only)
#import "studies/n3a_laundry_door.typ" as n3a   // N-3a (5 Dec 2026): the laundry door options, check only
#import "studies/r4a_review.typ" as r4a   // R-4a (9 Dec 2026): the owner's review part 4, study only (nothing applied)
#import "studies/g2_structure.typ" as g2   // S-1 (10 Dec 2026): group 2 (structure) redone on the frozen idea, check and report only
#import "studies/g4_services.typ" as g4   // S-2 (21 Dec 2026): group 4 (services) on idea-frozen-3 and N-3a options K / L / A, study only
#import "studies/g5_environment.typ" as g5   // S-2 (21 Dec 2026): group 5 (environment) on idea-frozen-3 and the running score of groups 2–5, study only
#import "studies/r7_projection.typ" as r7   // R-7 (22 Dec 2026): the 50 cm inward first-floor projection, rooms before / after, the suite bath options
#import "studies/r8_fins.typ" as r8   // R-8 (22 Dec 2026): the six fin columns, the clash check, the suite bath / dressing (option 1), the laundry open (N-3a option A)
#import "studies/structure.typ": added as st-added, col-floors as st-floors, roof-light as st-rl, no-column as st-no-column, core as st-core, shear-walls as st-sw, sw-floors as st-sw-floors, sw-dir as st-sw-dir, sw-len as st-sw-len, sw-total as st-sw-total, close-pairs as st-pairs, col-of as st-col-of, rc-walls as st-rc   // R-12 (24 Dec 2026, owner): the RC shear walls of the south half, the close column pairs ·  R-11 (24 Dec 2026, owner): the added columns (every wall junction, the majlis walls, tie columns) and the kids' roof light
#import "studies/g3_escape.typ" as g3   // S-1 (10 Dec 2026): group 3 (stair / lift / escape) redone on the frozen idea, check and report only
#import "studies/g1_site.typ" as g1   // Group 1 (3 Dec 2026): site & setback redone on the idea, the setback on every side, the maximum envelope
#import "studies/register.typ" as reg   // Stage 0 (3 Dec 2026): the study register and the space opportunities (data/study_register.csv, data/space_opportunities.csv)
#import "studies/site_plan.typ" as sp   // V8.2: the site and services plan (study: every position proposed, to confirm with the survey and the engineers)

// ================= sheet look (A3 landscape) =================
#let dark = rgb("#22352e")
#let paper = rgb("#f9f8f4")
#let soft = luma(120)
#let orange = rgb("#c25b00")
#let sheets-total = 31   // S-3 (23 Dec 2026): + sheets 26–29 (group 6, group 7, the design review re-scored, the final comparison)   // R-8: + sheet 25 (the fin columns, the clash check, the suite, the laundry)
#set page(paper: "a3", flipped: true, margin: (x: 16mm, top: 14mm, bottom: 18mm), fill: paper,
  footer: context {
    line(length: 100%, stroke: 0.5pt + luma(200))
    v(-4pt)
    grid(columns: (1fr, auto),
      text(8pt, fill: soft)[DESIGN DEVELOPMENT STUDY | NOT FOR CONSTRUCTION | All dimensions in metres unless stated | wall centre lines (axes) unless "clear"],
      text(9pt, weight: "bold", fill: accent)[#{ let pad(n) = (if n < 10 { "0" } else { "" }) + str(n); pad(counter(page).get().first()) + " / " + pad(sheets-total) }])
  })
#set text(font: ("Segoe UI", "Arial"), size: 10pt, fill: dark)

#let sheet-head(title, subtitle) = {
  grid(columns: (1fr, auto), text(11pt, weight: "bold", fill: accent)[TAIF / PALM HOUSE], text(9pt, fill: soft)[V11-idea · R-16 (30 Dec 2026, owner): loose furniture in the back liwan and the double height, no TV cabinet, the office one door, one glazed face on the courtyard · THE DESIGN FROZEN])
  v(1pt)
  text(24pt, weight: "bold")[#title]
  linebreak()
  text(9pt, fill: soft)[#subtitle]
  v(-3pt)
  line(length: 100%, stroke: 0.5pt + luma(200))
  v(2pt)
}
#let ah(t) = block(above: 10pt, below: 4pt, text(12pt, weight: "bold", fill: accent, t))
// English notes, then the Arabic notes (right to left)
#let en(body) = block(width: 100%, fill: rgb("#eef2ea"), inset: 8pt, radius: 2pt, { set text(9.5pt); set par(leading: 0.55em, spacing: 0.75em); body })
#let ar(body) = block(width: 100%, {
  set text(lang: "ar", dir: rtl, font: ("Segoe UI", "Arial"), size: 10.5pt)
  set par(leading: 0.7em, justify: false, spacing: 0.9em)
  set align(right)
  body
})

// ================= geometry helpers (CSV frame: x east, y south, metres) =================
#let q(p) = (p.at(0), -p.at(1))
#let rect-pts(x0, y0, x1, y1) = ((x0, y0), (x1, y0), (x1, y1), (x0, y1))
#let dist(a, b) = calc.sqrt(calc.pow(b.at(0) - a.at(0), 2) + calc.pow(b.at(1) - a.at(1), 2))
#let on-seg(p, a, b) = calc.abs(dist(a, p) + dist(p, b) - dist(a, b)) < 1e-5
#let sarea(P) = range(P.len()).map(i => { let a = P.at(i); let b = P.at(calc.rem(i + 1, P.len())); a.at(0) * b.at(1) - b.at(0) * a.at(1) }).sum() / 2
#let area(P) = calc.abs(sarea(P))
#let pcentroid(P) = {
  let A = sarea(P); let n = P.len()
  let cx = range(n).map(i => { let a = P.at(i); let b = P.at(calc.rem(i + 1, n)); (a.at(0) + b.at(0)) * (a.at(0) * b.at(1) - b.at(0) * a.at(1)) }).sum()
  let cy = range(n).map(i => { let a = P.at(i); let b = P.at(calc.rem(i + 1, n)); (a.at(1) + b.at(1)) * (a.at(0) * b.at(1) - b.at(0) * a.at(1)) }).sum()
  (cx / (6 * A), cy / (6 * A))
}
#let bbox(P) = (calc.min(..P.map(p => p.at(0))), calc.min(..P.map(p => p.at(1))), calc.max(..P.map(p => p.at(0))), calc.max(..P.map(p => p.at(1))))
#let is-rect(P) = P.len() == 4 and calc.abs(P.at(0).at(1) - P.at(1).at(1)) < 1e-6 and calc.abs(P.at(1).at(0) - P.at(2).at(0)) < 1e-6
#let n2(v) = str(calc.round(v, digits: 2))
#let n3(v) = str(calc.round(v, digits: 3))
// offset a polygon edge by edge: ds.at(i) > 0 moves edge i (P[i] → P[i+1]) inwards, < 0 outwards
#let offset-poly(P, ds) = {
  let n = P.len(); let s = if sarea(P) > 0 { 1 } else { -1 }
  let L(i) = {
    let a = P.at(i); let b = P.at(calc.rem(i + 1, n))
    let dx = b.at(0) - a.at(0); let dy = b.at(1) - a.at(1); let l = calc.sqrt(dx * dx + dy * dy)
    let nx = -dy / l * s; let ny = dx / l * s
    ((a.at(0) + nx * ds.at(i), a.at(1) + ny * ds.at(i)), (dx, dy), (nx, ny))
  }
  let out = ()
  for i in range(n) {
    let j = calc.rem(i - 1 + n, n)
    let (p1, d1, n1) = L(j)
    let (p2, d2, n2) = L(i)
    let cr = d1.at(0) * d2.at(1) - d1.at(1) * d2.at(0)
    let v = P.at(i)
    if calc.abs(cr) < 1e-9 {
      out.push((v.at(0) + n1.at(0) * ds.at(j), v.at(1) + n1.at(1) * ds.at(j)))
      if calc.abs(ds.at(j) - ds.at(i)) > 1e-9 { out.push((v.at(0) + n2.at(0) * ds.at(i), v.at(1) + n2.at(1) * ds.at(i))) }
    } else {
      let w = (p2.at(0) - p1.at(0), p2.at(1) - p1.at(1))
      let t = (w.at(0) * d2.at(1) - w.at(1) * d2.at(0)) / cr
      out.push((p1.at(0) + d1.at(0) * t, p1.at(1) + d1.at(1) * t))
    }
  }
  out
}
// 17 Nov 2026: the two setback readings of SITE_SETOUT.md § 5 from the OUTER FACES (the centre line offset 0.125 outward, every face sampled at 5 cm): (A) to the deed setback line, (B) to the lane wall as built (the model's lane line less 0.62) less the 2.0 m rule
#let faces-gf = offset-poly(outline-gf, range(outline-gf.len()).map(i => -0.125))
#let deed-gap = calc.min(..sample(faces-gf, step: 0.05).map(p => calc.min(..edges(env).filter(e => not (calc.abs(e.at(0).at(0)) < 0.01 and calc.abs(e.at(1).at(0)) < 0.01)).map(e => seg-dist(p, ..e)))))
#let built-gap = calc.min(..sample(faces-gf, step: 0.05).map(p => calc.min(..range(lane.len() - 1).map(i => seg-dist(p, lane.at(i), lane.at(i + 1)))))) - 0.62 - 2.0
#let poly-of(r) = if r.pts.trim() != "" { sec.parse-pts(r.pts) } else {
  let x = float(r.x); let y = float(r.y); let w = float(r.w); let d = float(r.d)
  rect-pts(x - w / 2, y - d / 2, x + w / 2, y + d / 2)
}
#let segs(P) = range(P.len()).map(i => (P.at(i), P.at(calc.rem(i + 1, P.len()))))
#let ff-outline-2 = ((0, -1.0), (10.775, -1.0), (10.775, 4.3), (14.3, 4.3), (14.3, 24.25), (0, 24.25))   // R-1 (6 Dec 2026): the south facade +0.25 m (y 24.25) on both floors   // N-2: the step wall y 4.30   // N-1 (3 Dec 2026): the north wall at y −1.0 on both floors   // FF-2 (1 Dec 2026): the first floor on the ground floor's roofed area only (no cantilever, bedroom 1 to the GF corner); the roof keeps outline-csv-gf
#let outer-segs = segs(ff-outline-2)   // the first floor's outline
#let outer-segs-gf = outer-segs + segs(outline-csv-gf-floor)   // idea-ne-corner: the ground floor's outside walls (the corner out: x 8.95 and y 6.5 are outside walls now)

// ================= colours by use =================
#let fills = (
  court: rgb("#dfe9d3"), family: rgb("#f1e3c8"), guest: rgb("#e6d3b6"), service: rgb("#dbe7ec"), wet: rgb("#d3e6ee"),
  core: rgb("#dfe0db"), circ: rgb("#f3efe6"), suite: rgb("#efdcc3"), gym: rgb("#d6e4f1"), office: rgb("#e2e8d2"),
  store: rgb("#e6e1d6"), void: rgb("#ffffff"), open: rgb("#e4eedb"), tower: rgb("#d4e9f1"), free: rgb("#f4f1ea"),
)
#let kind-of(name, col) = {
  let n = lower(name)
  if col == "court" { "court" } else if col == "free" { "free" } else if col == "open" or col == "terrace" { "open" }
  else if n.contains("void") or n.contains("sky") { "void" }
  else if n.contains("bath") or n.contains("wc") or n.contains("basins") { "wet" }
  else if n.contains("office") { "office" } else if n.contains("linen") or n.contains("niche") or n.contains("cupboard") { "store" }
  else if col == "tower" { "gym" } else if n.contains("air tower") { "tower" }
  else if col == "guest" and n.starts-with("suite") { "suite" }
  else { col }
}

// ================= the two floors as data (room numbers G.. and F.. in CSV order) =================
#let gf-csv = csv("data/rooms_gf.csv", row-type: dictionary).filter(r => r.name != "" and not r.name.starts-with("#"))
#let ff-csv = csv("data/rooms_ff.csv", row-type: dictionary).filter(r => r.name != "" and not r.name.starts-with("#"))
#let short = (
  "Lift (shaft placeholder)": "Lift", "Utility room": "Utility", "Stair (arrives at its south end)": "Stair · arrives south","Family lobby + riwaq": "Riwaq",
  "Living (normal height) · dining": "Dining", "Guest basins (trough · 3 taps)": "Basins (3)",
  "Serving passage (2 doors)": "Serving", "Family powder room (WC · 2 basins)": "Powder room", "Upper gallery (on the west projection)": "Gallery",
  "Kids' room (study + gaming)": "Kids' room", "Suite court (open to the sky)": "Suite court", "Wardrobe niche (bedroom 2)": "niche",
  "Bedroom 1 bath": "Bath 1", "Bedroom 2 bath": "Bath 2", "Bedroom 3 bath": "Bath 3", "Family WC basin": "basin", "South court (open to the sky)": "South court · open to the sky", "Hall (top of the stair)": "Hall", "Loggia (covered terrace)": "Loggia", "Small entry": "Entry", "Service passage": "Passage", "Air tower": "malqaf", "Malqaf tower": "malqaf",
)
#let mk(prefix, rows, extra) = rows.enumerate().map(((i, r)) => (id: prefix + (if i < 9 { "0" } else { "" }) + str(i + 1), name: r.name, kind: kind-of(r.name, r.colour), P: poly-of(r))) + extra
// step 7: no FF air tower (the malqaf moved east in GF step 6; its shaft to follow)
#let gf-rooms = mk("G", gf-csv, ((id: "", name: "Malqaf tower", kind: "tower", P: tower-csv),))   // GF step 12: the tower in the courtyard from design_gf.typ (the FF shaft is `tower`)
#let ff-rooms = mk("F", ff-csv, fam.fixed.map(f => (id: "", name: f.name, kind: if f.name == "Air tower" { "tower" } else { "core" }, P: f.pts)) + (
  (id: "", name: "Courtyard (open to the sky)", kind: "void", P: rect-pts(sec.x-sky, 7.9, sec.x-east-ff, 13.0)),   // FF-1: from y 7.9 (the family living over the north liwan) · step 7: from the riwaq line
  (id: "", name: "Double-height living (void)", kind: "void", P: rect-pts(sec.pj-edge, 13.0, sec.x-east-ff, 16.65)),   // FF-1: the void ends at B3′ (the owner's loggia over the back liwan)
))
#let room-of(rooms, n) = rooms.find(r => r.name == n)
// wall types along the room outlines: open (no wall), balustrade, light partition; everything else 200 mm, outline 250 mm
#let gf-walls = (
  open: (((sec.x-east, 15.0), (sec.x-east, 16.65)), ((4.25, 16.65), (8.95, 16.65))),   // R-15 (29 Dec 2026, the owner's decision): the BACK LIWAN OPEN to the double-height living: NO wall on y 16.65 (x 4.25–8.95); only the upstand edge beam B3′ at +3.60 stays, on the fins F-W3 / F-E3 · R-4b (9 Dec 2026, owner): back to y 16.65: the 0.20 wall x 8.95, y 16.65–19.25 between the back liwan and the dining is BACK (C37 and B-V kept) · R-1 (6 Dec 2026): to y 19.25: the back liwan open to the dining (the wall x 8.95, y 16.65–19.25 removed; column C37 + upstand beam B-V)             // living ↔ dining: one room, ceiling change only · GF step 24: from y 15 only (the maid room and her bath sit on x 8.95 between y 10.3 and 15: a solid 0.20 acoustic wall there, the bath's wet wall tiled on its side)
  rail: (),
  outer: outer-segs-gf,
  light: (((1.5, 19.25), (4.25, 19.25)),),   // FF-21: the WC / basins partition on the y 19.25 line   // FF-5: the west shaft's partitions gone   // 100 mm partitions: the maid's wing (layout D, 10 Nov 2026; 17 Nov 2026: the bath's west wall x 11.275 at the step); the shaft's own walls
)
#let gf-added = st-added.filter(a => a.floors != st-floors.ff).map(a => a.box)   // R-11: the added columns that stand on the ground floor (to the roof, or to the first-floor slab)
#let ff-added = st-added.filter(a => a.floors != st-floors.gf).map(a => a.box)   // R-11: those in the first-floor walls (from the ground, or tie columns on beams)
#let ff-walls = (
  open: (((2.75, 3.375), (2.75, 4.6)), ((3.525, 11.2), (3.525, 12.1)), ((sec.pj-edge, 19.25), (sec.x-east-ff, 19.25))),   // R-15 (29 Dec 2026, the owner's decision): the courtyard / void line y 13.0 is NO LONGER open: above the living's glazed doors a SOLID WALL with three tall narrow windows (W-F28 … W-F30) · R-4b: the arrival strip y 3.375–4.6 (the going 0.30) · FF-4: the stair's arrival strip onto the hall, the dressing → the suite passage, the loggia's south side open to the men's majlis roof, the courtyard / void line
  rail: (((sec.s-court-x.at(0), 24.25), (sec.s-court-x.at(1), 24.25)),),   // FF-22: the south court's parapet / railing on y 24 · V7.0: the gallery edge and the family living edge are walls with the steel windows W1 / W2 (enclosure A)ard edge
  outer: outer-segs + (((4.75, 7.9), (4.75, 16.65)), ((8.45, 7.9), (8.45, 16.65)), ((4.75, 7.9), (8.45, 7.9)), ((4.75, 13.0), (8.45, 13.0)), ((4.75, 16.65), (8.45, 16.65)), ((4.25, 19.25), (4.25, 24.25)), ((8.95, 19.25), (8.95, 24.25)), ((4.25, 19.25), (4.75, 19.25)), ((8.45, 19.25), (8.95, 19.25))),   // FF-22: the walls onto the south court are outside walls · FF-4: the walls onto the courtyard and the void are outside walls
  light: (),
)
#let wall-t(a, b, spec) = {
  let hit(list) = list.any(s => on-seg(a, ..s) and on-seg(b, ..s))
  if hit(spec.open) { 0.0 } else if hit(spec.at("outer", default: outer-segs)) { 0.25 } else if hit(spec.rail) { 0.06 } else if hit(spec.light) { 0.1 } else { 0.2 }
}
#let half-ts(P, spec) = range(P.len()).map(i => wall-t(P.at(i), P.at(calc.rem(i + 1, P.len())), spec) / 2)
#let clear-poly(r, spec) = offset-poly(r.P, half-ts(r.P, spec))
#let wd(rooms, n) = { let (x0, y0, x1, y1) = bbox(room-of(rooms, n).P); n2(x1 - x0) + " × " + n2(y1 - y0) }
#let clear-wd(rooms, spec, n) = { let (x0, y0, x1, y1) = bbox(clear-poly(room-of(rooms, n), spec)); n2(x1 - x0) + " × " + n2(y1 - y0) }
#let gfa(n) = n2(area(room-of(gf-rooms, n).P))
#let ffa(n) = n2(area(room-of(ff-rooms, n).P))

// ground-floor doors (the studies fix the wash block and the east block; the others are indicative)
#let G(a, b, into, kind) = (a: a, b: b, into: into, kind: kind)
#let gf-doors = (
  G((3.0, -1.0), (4.0, -1.0), (0, 1), "hinged"),   // R-14 (28 Dec 2026, the owner's decision): the family entrance door has a GLAZED LEAF (an obscure safety-glass panel, privacy kept), the same 1.00 m door; the side light W-G15 (x 2.40–2.90, it clashed with the column C8) is REMOVED from gf-windows         // family entry (N-1: on the new north wall y −1.0)
  G((2.25, 5.3), (2.25, 6.3), (-1, 0), "sliding"),       // lift landing door (the lift is installed at construction, V6.3)
  G((4.25, 0.6), (4.25, 1.6), (1, 0), "hinged"),         // women's majlis (indicative)
  G((2.75, 0.375), (2.75, 4.6), (-1, 0), "open"),         // R-4b: the start strip y 3.375–4.6 (the going 0.30) · R-2 (6 Dec 2026): the open stair FLIPPED: the start strip (y 3.175–4.6, beside the lift) and the lower flight's balustrade on the riwaq
  G((2.75, -0.775), (2.75, 0.275), (1, 0), "sliding"),         // R-2: the coat / shoe cupboard under the half landing (1.65 m high), its doors on the riwaq beside the family entry
  G((1.3875, 3.45), (1.3875, 4.35), (-1, 0), "hinged"),        // R-4b: 0.15 south with the first riser (y 3.45–4.35) · R-2: the ONE door of the utility + storage room under the stair, in the start strip, from the riwaq
  // FF-5: the west shaft's maintenance door removed with the shaft
  G((0.15, 8.5), (1.05, 8.5), (0, -1), "hinged"),       // R-6 (21 Dec 2026, owner): NO sliding door: a HINGED door, a 0.80 leaf in a 0.90 opening, opening OUT (north) into the powder room, hinged at its west end (x 0.15): the open leaf lies on the west wall; the compartment unchanged (x 0–1.8 × y 8.5–9.9) · R-5 (20 Dec 2026, E-05, owner; was G((0.95, 8.5), (1.75, 8.5), (0, -1), "sliding")): a MAIN bath: the WC compartment's sliding door 0.70 → 0.80 (x 0.95–1.75); the compartment 0.20 wider (x 0–1.8) so that the leaf parks west · R-4b (9 Dec 2026, owner): the WC compartment (x 0–1.6 × y 8.5–9.9): its 0.70 door kept in its NORTH partition as a SLIDING leaf (it parks west on the north face) · R-3 (8 Dec 2026): the powder room's small WC compartment (x 0–1.4 × y 8.65–10.4): its door 0.70 in its north partition, opening in
  G((4.25, 9.1), (4.25, 10.5), (1, 0), "sliding"),       // courtyard glass door (indicative)
  G((2.75, 8.3), (2.75, 9.65), (-1, 0), "open"),         // R-4b: kept, no screen · R-3: the family powder room right south of the lift: its 1.35 m opening onto the riwaq (no door), between the columns at y 7.9 and y 10.4 · the hospitality kitchen removed
  // R-16 (30 Dec 2026, the owner's decision): the office's FAMILY DOOR from the riwaq REMOVED: a solid wall (free for full-length bookshelves on the riwaq side); the office keeps ONE door, from the serving passage · before: G((2.75, 10.8), (2.75, 11.8), (-1, 0), "hinged")      // R-5 (E-05): a 1.00 opening / 0.90 leaf · R-3: the office's family door 0.90 from the riwaq
  G((0.2, 16.6), (1.2, 16.6), (0, -1), "hinged"),        // R-5 (E-05): a 1.00 opening / 0.90 leaf · R-3: the office's guest door 0.90 from the serving passage, opposite serving door 2
  G((2.75, 16.75), (2.75, 17.75), (-1, 0), "hinged"),    // R-5 (E-05): a 1.00 opening / 0.90 leaf · serving door 1
  G((0.1, 18.0), (1.15, 18.0), (0, -1), "hinged"),   // FF-22: the serving / guest line y 17.8       // serving door 2
  G((1.65, 19.25), (2.55, 19.25), (0, -1), "hinged"),   // FF-21: on y 19.25      // guest WC, 0.90 door from the basins room (11 Nov 2026, owner: back on the south wall; hinged west, opens in; only the WC and a shower mixer inside)
  G((1.5, 19.5), (1.5, 21.3), (1, 0), "open"),         // guest passage ↔ the three basins, a 1.8 m opening
  G((0.1, 21.4), (1.4, 21.4), (0, 1), "open"),          // guest passage ↔ foyer
  G((0, 21.5), (0, 22.9), (1, 0), "double"),             // guest entrance, two leaves
  G((2.75, 22.15), (2.75, 23.95), (1, 0), "open"),       // foyer → men's majlis
  G((4.25, 13.15), (4.25, 14.5), (1, 0), "open"),         // R-9 (22 Dec 2026, owner): the arch's north jamb at y 13.15 (clear of the fin F-W2) · before: (4.25, 13.1) · living entrance (GF step 37: into the double-height part)
  G((8.95, 15.0), (8.95, 16.65), (-1, 0), "open"),       // GF step 37: the dining's opening to the double height, y 15 to the back liwan's edge-beam line (1.65 on axes, ≈ 1.45 clear); south of it the 0.20 wall x 8.95
  G((5.07, 16.65), (8.13, 16.65), (0, 1), "open"),   // R-15 (29 Dec 2026, the owner's decision): the back liwan OPEN to the double-height living: 3.06 m between the faces of the fins F-W3 / F-E3, no wall, no door (the upstand edge beam B3′ above at +3.60)
  G((14.05, 15.0), (12.95, 15.0), (0, -1), "hinged"),    // R-16 (30 Dec 2026): the owner's item 6 (the kitchen's south wall from y 15.0 to y 14.0) is NOT applied: the y 15.0 line carries the column J15 (to the roof, beam B-G on it), the first-floor wall bedroom 2 / family living and the RC shear wall SW4 (to the roof); no nearer line works (reported); this door stays · R-4b (9 Dec 2026, owner): moved EAST to x 12.95–14.05, hinged at its east jamb, the leaf into the kitchen flat on the east wall (was x 11.45–12.55) · GF step 23: 0.05 west, its swing clear of the east counter · GF step 21: kitchen ↔ dining on y 15 back east (the maid bath west of it) · GF step 20: x 9.5–10.6
  // GF step 1 (idea-ne-corner): the kitchen's east service door and the y 6.5 door removed; the distribution lobby's four doors:
  // GF step 12: the courtyard door (x 8.95, y 6.8–7.7) REMOVED: the malqaf tower stands in front of it (options listed in studies/east_wing.typ)
  // GF step 5: the inner doors of the service area (the maid room's, the laundry's, the bath's) removed: one open space
  G((9.05, 7.9), (10.05, 7.9), (0, 1), "hinged"),          // R-5 (E-05): a 1.00 opening / 0.90 leaf (x 9.05–10.05) · GF step 28: passage → kitchen on y 7.9 · GF step 26: on y 6.5
  G((11.975, 6.2), (11.975, 7.1), (1, 0), "hinged"),     // R-5 (E-05, owner): the maid room 0.80 → 0.90 (y 6.2–7.1) · R-4b (9 Dec 2026, owner): the maid room's door moved NORTH (y 6.2–7.0; was y 7.0–7.8), opening in flat against her north wall · GF step 35: the suite 0.20 west (the passage 1.00 clear) · GF step 34: maid room ← the passage, on her west wall x 12.175
  G((10.95, 4.3), (11.95, 4.3), (0, -1), "hinged"),        // R-5 (E-05): a 1.00 opening / 0.90 leaf (x 10.95–11.95) · N-2: on the step wall y 4.30 · GF step 34: the one outside door back on the step wall (the east wall there is the bath's) · GF step 33: ((13.961, 4.4), (13.961, 5.3)) on the east wall
  // (idea-ne-corner) G((9.7, 4.7), (10.55, 4.7), (0, -1), "hinged"),       // laundry ↔ maid room 0.90 (layout D; 11 Nov 2026: 0.35 m east; her only door, from the laundry)  → removed with the rooms
  // (idea-ne-corner) G((11.275, 3.7), (11.275, 4.4), (1, 0), "hinged"),   // maid room ↔ maid bath 0.70 on the bath's west wall (17 Nov 2026, the step; from her room only)  → removed with the rooms
  G((9.75, 5.5), (10.55, 5.5), (0, 1), "hinged"),   // R-8 (N-3a option A): the dry equipment room's door on the new wall y 5.5 · before: G((9.75, 5.1), (10.55, 5.1), (0, 1), "hinged")
  G((8.95, 6.6), (8.95, 7.75), (-1, 0), "open"),          // R-9 (22 Dec 2026, owner): the opening's south jamb at y 7.75 (clear of the fin F-E1) · before: (8.95, 7.8) · GF step 28: the passage OPEN west into the liwan's south part, 1.2 clear, no door · GF step 19: y 5.2–6.4
  G((10.775, 4.475), (10.775, 5.375), (-1, 0), "open"),   // R-8 (owner): the laundry: an OPEN opening 0.90, no door leaf · before: G((10.775, 4.45), (10.775, 5.0), (-1, 0), "hinged")
  G((13.2, 6.0), (13.9, 6.0), (0, 1), "hinged"),         // GF step 35: 0.20 west with the suite · GF step 34: the bath north of her room: its door on y 6.0, opening into the room
  // GF step 6 (superseded): the malqaf chamber's maintenance door from the open space (the L5 door at y 8.667 removed with the chamber)
)
#assert(g3.gf-doors.all(d => gf-doors.any(p => (dist(p.a, d.a) < 1e-6 and dist(p.b, d.b) < 1e-6) or (dist(p.a, d.b) < 1e-6 and dist(p.b, d.a) < 1e-6))), message: "ERROR: a ground-floor door of studies/g3_escape.typ (its literal copy, gf-doors) is not in the list here: " + g3.gf-doors.filter(d => not gf-doors.any(p => (dist(p.a, d.a) < 1e-6 and dist(p.b, d.b) < 1e-6) or (dist(p.a, d.b) < 1e-6 and dist(p.b, d.a) < 1e-6))).map(d => d.name).join("; "))   // R-5: every door the group-3 check measures is a door drawn here, end for end
#let dw(p) = { let d = gf-doors.find(d => dist(d.a, p) < 1e-6); n2(dist(d.a, d.b)) }   // door width, by its first point
#let gf-windows = (
  // GF step 23 (clean-up): the list rewritten one window per line; four windows that had slipped behind a // comment in earlier steps are drawn again
  ((14.3, 7.9), (14.3, 9.04)), ((14.3, 6.6), (14.3, 7.15)),   // GF step 35: on the straight east wall x 14.3 · GF step 34: the maid room's escape casement and window on x 14.5
  ((14.3, 4.6), (14.3, 5.1)),        // GF step 35: x 14.3 · GF step 34: the maid bath's small east window on x 14.5
  ((14.3, 13.2), (14.3, 14.4)),      // GF step 35: the kitchen's east window out onto the straight east wall x 14.3 · GF step 25: on x 13.961, south of the hob on the blank wall
  ((8.95, 8.9), (8.95, 10.2)),       // GF step 25: the sink window on the courtyard wall south of the lengthwise chamber
  ((9.4, -1.0), (10.3, -1.0)),       // N-1: on the new north wall · GF step 30: the laundry's window on the north facade · GF step 20: ((11.275, 2.0), (11.275, 3.14)) on the east wall onto the notch
  ((8.95, 11.0), (8.95, 12.4)),      // GF step 25: a clear-glass kitchen window onto the courtyard (the old maid room's opening)
  ((4.6, 5.1), (6.35, 5.1)), ((6.85, 5.1), (8.6, 5.1)),   // GF step 19: the women's majlis's two panes onto the liwan in the wall y 5.1
  ((5.07, 13.0), (8.13, 13.0)),   // R-16 (30 Dec 2026, the owner's decision): ONE FIXED glazed screen fin to fin (3.06 m; the 0.50 pier x 5.55–6.05, the place of V11's column 2, is gone: no column stands there), its mullions on the jamb lines of the three tall windows above; no door leaf (the courtyard is entered from the riwaq) · before: ((5.07, 13.0), (5.55, 13.0)), ((6.05, 13.0), (8.13, 13.0)) · R-10 (23 Dec 2026, owner): the living's glass between the fins' new faces x 5.07–8.13 (3.06) · before (R-9): ((4.875, 13.0), (5.55, 13.0)), ((6.05, 13.0), (8.325, 13.0)) · R-9 (22 Dec 2026, owner): the living's glass wall glazed BETWEEN THE FINS only (x 4.875–8.325 = 3.45 m) · before: ((4.45, 13.0), (5.55, 13.0)), ((6.05, 13.0), (8.75, 13.0)) · the living's courtyard glass on y 13 (fixed), either side of column 2
  ((4.25, 10.7), (4.25, 12.7)),      // the riwaq's window onto the courtyard (south of its sliding door)
  ((0, 3.5), (0, 4.4)), ((1.55, -1.0), (2.25, -1.0)), ((0, 11.2), (0, 12.4)), ((0, 15.0), (0, 16.2)),   // R-3: the office's two west windows (the hospitality kitchen's window removed) · R-2: + the hospitality kitchen's west window; the stair's north window lights the half landing now, the west one is the utility room's high window ·   // N-1: the side light on the new north wall · the stair's half-landing window (west, small, obscured) and the entrance side light (obscured), flip 2 Nov 2026
  ((4.6, -1.0), (6.35, -1.0)), ((6.85, -1.0), (8.6, -1.0)), ((4.6, 24.25), (8.6, 24.25)),   // N-1: on the new north wall y −1.0 · GF step 30: the majlis's two north windows 1.75 on its liwan panes' axes (the room x 4.25–8.95) · GF step 20: ((4.6, 0), (6.6, 0)), ((7.3, 0), (9.3, 0)) · the majlis's two north windows (x 4.25–9.65) · GF step 2: the majlis's north window shifted 1.0 m west (the maid bath takes x 6.6–8.95) ((7.2, 24), (9.8, 24)), ((10.8, 24), (12.6, 24)), ((13.311, 16.0), (13.311, 18.5)),          // outer (indicative)
)
// R-4b (9 Dec 2026, owner; studies/r4a_review.typ item 6): NO central manifold: a main valve set inside each bathroom and the kitchen (7 GF, 4 FF) and the house's main valve on the west wall where the supply enters: (x, y, label, label side)
#let gf-valves = ((0.3, 7.27, "V1", "w"), (3.0, 18.2, "V2", "e"), (2.55, 21.15, "V3", "e"), (13.1, 5.3, "V4", "w"), (9.15, 1.85, "V5", "e"), (9.2, 9.5, "V6", "e"), (14.1, 9.7, "V7", "w"))
#let ff-valves = ((3.1, 8.15, "V8", "w"), (10.55, 0.55, "V9", "w"), (9.55, 3.2, "V10", "w"), (11.5, 5.3, "V11", "e"))
#let main-valve = (0.0, 9.05)
#let valve-col = rgb("#1f6f9c")
#let draw-valves(vs, main: none) = {
  import cetz.draw: *
  for (x, y, l, side) in vs { circle(q((x, y)), radius: 0.13, fill: valve-col, stroke: 0.3pt + white); content(q((x + (if side == "e" { 0.2 } else { -0.2 }), y)), anchor: if side == "e" { "west" } else { "east" }, box(fill: white.transparentize(20%), inset: 0.3pt, text(3.2pt, fill: valve-col, weight: "bold", l))) }
  if main != none { circle(q(main), radius: 0.19, fill: rgb("#b5452f"), stroke: 0.3pt + white); content(q((main.at(0) - 0.3, main.at(1))), anchor: "east", text(3.6pt, fill: rgb("#b5452f"), weight: "bold")[MV · main valve]) }
}
#let gf-lowwalls = ()   // V6.3: the living's west wall is solid and full height (the TV wall); no low partition
// R-16 (30 Dec 2026, the owner's decision): LOOSE FURNITURE (not built in; drawn dashed, indicative) in the back liwan and the double-height living. sofa: a semi-circular sofa 4.00 × 2.00, open to the north (centre, outer radius, inner radius); table: a round marble coffee table Ø 1.00; chairs: two large armchairs 0.95 × 0.95 facing the back liwan; rug: one large rug joining both zones (3.00 × 3.70, between the fins' faces); chandelier: a note only (the centre of the double height); box: the floor box (power + HDMI + data), a spare, under the rug; route: the clear strip kept along the EAST side (x 7.80 → the wall's face 8.85)
#let gf-loose = (sofa: (c: (6.6, 17.05), r: 2.0, ri: 1.05), table: (c: (6.6, 17.15), r: 0.5), chairs: ((5.40, 14.75, 6.35, 15.70), (6.85, 14.75, 7.80, 15.70)), rug: (5.1, 14.5, 8.1, 18.2), chandelier: (6.6, 14.825), box: (6.6, 16.7), route: (7.80, 13.1, 8.85, 16.65))
#assert(gf-loose.route.at(2) - calc.max(..gf-loose.chairs.map(c => c.at(2))) >= 1.0 - 1e-6 and gf-loose.sofa.c.at(1) >= 16.8, message: "ERROR: R-16: the clear route along the east side of the double height is under 1.00 m")
#let gf-furniture = (
  ew.fixtures.map(((a, b, c, d, l)) => (a + 8.95, b, c + 8.95, d, l))
  + gw.fixtures.map(((a, b, c, d, l)) => (a, b + 10.4, c, d + 10.4, l))
  + (
    (5.1, -0.8, 8.1, -0.1, [majlis seating]), (8.1, -0.1, 8.8, 4.7, [majlis seating]), (4.4, 1.0, 5.1, 4.7, [majlis seating]),   // N-1: the north seating on the new wall, the side seats longer (6.0, 2.3, 7.2, 3.5, [table]),   // GF step 30: re-placed in x 4.25–8.95 (4.5 clear): seating on three walls, the door's corner free · GF step 20: the majlis x 4.25–9.65 × y 0–5.1 · GF step 13: the majlis 4.5 clear wide, seating on three walls                 // women's majlis (indicative) · GF step 11: inside the majlis x 4.25–7.55 (the old seating ran across the strip and cut the wall x 7.55)
    (3.3, 23.45, 13.89, 24.13, [majlis seating]), (3.6, 19.37, 13.89, 20.05, [majlis seating]),   // GF step 35: to the straight east wall x 14.3 (+0.34) (6.3, 21.15, 10.3, 22.0, [table]),   // GF step 25: stretched 0.65 east       // men's majlis (indicative)
    (4.35, 5.2, 8.65, 5.92, [U bench 0.72 · north]), (4.35, 5.92, 5.07, 7.75, [bench · west]), (7.93, 5.92, 8.65, 6.6, [bench · short east arm]),   // R-16 (30 Dec 2026, the owner's decision): the BACK LIWAN's built-in U bench, its low table and the TV-LIFT CABINET REMOVED (were (4.35, 18.43, 8.85, 19.15), (4.35, 16.8, 5.07, 18.43), (8.13, 16.8, 8.85, 18.43), (5.9, 17.2, 7.3, 18.1), (5.9, 16.5, 7.3, 16.9)): a LOOSE-FURNITURE zone (gf-loose, drawn dashed); the floor box stays as a spare, under the rug; the north liwan's near-U bench stays · R-15 (29 Dec 2026, the owner's decision): (a) a FLOOR BOX (power + HDMI + data) at the middle of the back liwan's north edge (6.60, 16.70) for a TV-LIFT CABINET 1.40 wide × 0.75 high (0.40 deep ASSUMED, y 16.50–16.90: its north face on the fins' north faces; the TV hidden inside) · (b) the NORTH LIWAN's bench like the back liwan's: 0.72 deep, the north piece on the women's majlis wall, the west arm's front edge on the fin face x 5.07, to y 7.75 (the fin F-W1) · R-15b (30 Dec 2026, owner): a NEAR-U: a SHORT EAST ARM x 7.93–8.65, y 5.92–6.60 (0.68 m long, 0.72 deep; it ends at the north jamb of the passage's opening y 6.60–7.75, whose full width stays free); the bench stands 0.20 m off the east wall (the north piece ends at x 8.65), so the malqaf's outlet (y 5.60–6.40) has 0.20 m clear in front of it; the arm's front edge x 7.93, 0.20 m inside the fin face (0.72 deep and 0.20 clear cannot both hold on x 8.13) · R-15: no east arm (it would stand in front of the outlet and close the opening) · R-10 (23 Dec 2026, owner): the U bench 0.72 deep, its arms' front edges on the fins' faces x 5.07 / 8.13 · before: 0.75 (south y 18.4–19.15, arms x 4.35–5.1 / 8.1–8.85) · R-9 (22 Dec 2026, owner): the U bench's west and east arms start at y 16.80 (clear of the fins F-W3 / F-E3) · before: y 16.75 · R-4b (9 Dec 2026, owner): the bench back to a U (the east arm on the wall that is back on x 8.95) · GF step 37: the back liwan's U bench facing north and its low table (furniture, not built); the sofa, the TV cabinet, the TV, the pier and the shelves of V6.3 removed (TV later)
    (10.4, 16.0, 12.0, 18.0, [dining table]), (9.85, 16.25, 10.3, 16.7, []), (9.85, 17.3, 10.3, 17.75, []), (12.1, 16.25, 12.55, 16.7, []), (12.1, 17.3, 12.55, 17.75, []),   // GF step 9: moved south of the laundry
  )
)
// R-8: the clash check (studies/r8_fins.typ) uses literal copies of the ground floor's windows and of the back liwan's benches: they must agree with the lists drawn here
#assert(r8.gf-windows == gf-windows, message: "ERROR: gf-windows in studies/r8_fins.typ (the clash check's literal copy) differs from the list here")
#assert(r8.u-bench.all(b => gf-furniture.any(g => range(4).all(i => calc.abs(g.at(i) - b.at(i)) < 1e-6))), message: "ERROR: the back liwan's benches in studies/r8_fins.typ (the clash check's literal copy) differ from gf-furniture here")
#let ff-doors = fam.doors.map(d => (a: d.a, b: d.b, into: d.into,
  kind: if not d.open { "hinged" } else if lower(repr(d.label)).contains("sliding") { "sliding" } else { "open" }))
#let ff-windows = fam.windows
#let ff-furniture = fam.furniture
// the projection's edge beam (orange dashed) on the three columns (dark squares, drawn on the ground floor)
#let beam = fam.beams   // FF-12: the beams in the GF ceiling under the first-floor walls (studies/ff_family.typ, studies/structure.typ B-A … B-M), dashed on the GF plan (the ceiling) and the FF plans · FF-2: no first-floor edge beam over the void

// ================= drawing =================
#let floor-c = rgb("#f7f2e8")
#let furn-fill = rgb("#fbf4e6")
#let furn-line = rgb("#b48a5a")
#let fix-line = rgb("#5f8fa3")
// a door / opening / window cut across the wall line a–b
#let cut(a, b, half: 0.14) = {
  let l = dist(a, b); let u = ((b.at(0) - a.at(0)) / l, (b.at(1) - a.at(1)) / l); let n = (-u.at(1), u.at(0))
  ((a.at(0) + n.at(0) * half, a.at(1) + n.at(1) * half), (b.at(0) + n.at(0) * half, b.at(1) + n.at(1) * half),
   (b.at(0) - n.at(0) * half, b.at(1) - n.at(1) * half), (a.at(0) - n.at(0) * half, a.at(1) - n.at(1) * half))
}
#let lbl-of(l) = lower(repr(l))
#let draw-floor(rooms, spec, doors, windows, furniture, lowwalls: (), dashed: (), columns: (), fins: (), added: (), shear: (), acoustic: (), focus: none, labels: true, label-at: (:), shift: (0, 0), mini: false, lsize: 6.8pt) = {
  import cetz.draw: *
  let S(p) = q((p.at(0) + shift.at(0), p.at(1) + shift.at(1)))
  let poly(P, ..args) = line(..P.map(S), close: true, ..args)
  let infocus(r) = focus == none or focus.contains(r.name)
  // walls: every room pushed out by half its wall thickness, in wall colour; then the rooms pulled in, in their colour
  for r in rooms { poly(offset-poly(r.P, half-ts(r.P, spec).map(d => -d)), fill: if infocus(r) { dark } else { luma(150) }, stroke: none) }
  for r in rooms {
    let c = fills.at(r.kind, default: luma(235))
    poly(clear-poly(r, spec), fill: if infocus(r) { c } else { c.mix((luma(235), 70%)) }, stroke: none)
    if (r.kind == "void" or r.kind == "free") and not mini {   // FF-6: the free areas hatched like the voids
      let (x0, y0, x1, y1) = bbox(clear-poly(r, spec))
      let k = 0.0
      while k < (x1 - x0) + (y1 - y0) {
        let p0 = (calc.min(x0 + k, x1), y0 + calc.max(0, k - (x1 - x0)))
        let p1 = (x0 + calc.max(0, k - (y1 - y0)), calc.min(y0 + k, y1))
        line(S(p0), S(p1), stroke: 0.25pt + rgb("#b9cfd8"))
        k += 0.6
      }
    }
  }
  for (a, b) in lowwalls { poly(cut(a, b, half: 0.1), fill: rgb("#c8a77e"), stroke: none) }
  if mini { return }
  // furniture and fixtures
  for (x0, y0, x1, y1, l) in furniture {
    let t = lbl-of(l)
    let wet = t.contains("wc") or t.contains("basin") or t.contains("shower") or t.contains("tub") or t.contains("vanity") or t.contains("trough") or t.contains("sink") or t.contains("washer") or t.contains("dryer")
    let st = 0.5pt + (if wet { fix-line } else { furn-line })
    rect(S((x0, y0)), S((x1, y1)), fill: if wet { white } else { furn-fill }, stroke: st)
    let w = x1 - x0; let h = y1 - y0; let cx = (x0 + x1) / 2; let cy = (y0 + y1) / 2
    if t.contains("wc") {
      let r = calc.min(w, h) * 0.36
      if h >= w { rect(S((x0 + 0.05, y0)), S((x1 - 0.05, y0 + 0.16)), stroke: st); circle(S((cx, y1 - r - 0.05)), radius: r, stroke: st) }
      else { rect(S((x0, y0 + 0.05)), S((x0 + 0.16, y1 - 0.05)), stroke: st); circle(S((x1 - r - 0.05, cy)), radius: r, stroke: st) }
    } else if t.contains("tub") {
      rect(S((x0 + 0.07, y0 + 0.07)), S((x1 - 0.07, y1 - 0.07)), stroke: st)
    } else if t.contains("shower") {
      line(S((x0, y0)), S((x1, y1)), stroke: 0.3pt + fix-line); line(S((x0, y1)), S((x1, y0)), stroke: 0.3pt + fix-line)
      circle(S((cx, cy)), radius: 0.05, fill: fix-line, stroke: none)
    } else if t.contains("basin") or t.contains("vanity") or t.contains("trough") or (t.contains("sink") and not t.contains("counter")) {
      let n = calc.max(1, calc.min(3, calc.round(calc.max(w, h) / 0.7)))
      for k in range(int(n)) {
        let p = if w >= h { (x0 + w * (k + 0.5) / n, cy) } else { (cx, y0 + h * (k + 0.5) / n) }
        circle(S(p), radius: calc.min(w, h) * 0.3, stroke: st)
      }
    } else if t.contains("washer") or t.contains("dryer") {
      circle(S((cx, cy)), radius: calc.min(w, h) * 0.36, stroke: st)
    } else if t.contains("bed") {
      if w >= h { rect(S((x0 + 0.05, y0 + 0.07)), S((x0 + 0.3, y1 - 0.07)), stroke: 0.35pt + furn-line) }
      else { rect(S((x0 + 0.07, y0 + 0.05)), S((x1 - 0.07, y0 + 0.3)), stroke: 0.35pt + furn-line) }
    } else if t.contains("treadmill") {
      rect(S((x0 + 0.12, y0 + 0.12)), S((x1 - 0.35, y1 - 0.12)), stroke: 0.35pt + furn-line)
    }
  }
  // doors and openings, windows
  for d in doors {
    poly(cut(d.a, d.b), fill: floor-c, stroke: none)
    let w = dist(d.a, d.b); let (ix, iy) = d.into
    let u = ((d.b.at(0) - d.a.at(0)) / w, (d.b.at(1) - d.a.at(1)) / w)
    let leaf(h, uu, ww) = {
      let tip = (h.at(0) + ix * ww, h.at(1) + iy * ww)
      line(S(h), S(tip), stroke: 0.9pt + furn-line)
      line(..range(0, 11).map(k => { let th = k * 9deg; S((h.at(0) + ww * (calc.cos(th) * uu.at(0) + calc.sin(th) * ix), h.at(1) + ww * (calc.cos(th) * uu.at(1) + calc.sin(th) * iy))) }), stroke: 0.4pt + furn-line)
    }
    if d.kind == "hinged" { leaf(d.a, u, w) }
    else if d.kind == "double" { leaf(d.a, u, w / 2); leaf(d.b, (-u.at(0), -u.at(1)), w / 2) }
    else if d.kind == "sliding" {
      let o(p, s) = (p.at(0) + ix * s, p.at(1) + iy * s)
      line(S(o(d.a, 0.03)), S(o((d.a.at(0) + u.at(0) * w * 0.6, d.a.at(1) + u.at(1) * w * 0.6), 0.03)), stroke: 1.1pt + furn-line)
      line(S(o((d.a.at(0) + u.at(0) * w * 0.4, d.a.at(1) + u.at(1) * w * 0.4), -0.03)), S(o(d.b, -0.03)), stroke: 1.1pt + furn-line)
    }
  }
  for (a, b) in windows {
    poly(cut(a, b, half: 0.13), fill: white, stroke: 0.4pt + fix-line)
    line(S(a), S(b), stroke: 0.4pt + fix-line)
  }
  for (a, b) in dashed { line(S(a), S(b), stroke: (paint: orange, thickness: 1pt, dash: "dashed")) }
  for (a, b) in acoustic { line(S(a), S(b), stroke: 2.6pt + rgb("#b5452f")) }
  for c in columns { rect(S((c.at(0) - sec.col-half, c.at(1) - sec.col-half)), S((c.at(0) + sec.col-half, c.at(1) + sec.col-half)), fill: dark, stroke: none) }
  for b in fins { rect(S((b.at(0), b.at(1))), S((b.at(2), b.at(3))), fill: orange, stroke: 0.3pt + dark) }   // R-8: the six fin columns (their real boxes)
  for b in added { rect(S((b.at(0), b.at(1))), S((b.at(2), b.at(3))), fill: rgb("#8e2f1f"), stroke: none) }; for w in shear { let ns = calc.abs(w.a.at(0) - w.b.at(0)) < 1e-6; line(S(w.a), S(w.b), stroke: 2.4pt + rgb("#5b2a86")); if not mini { content(S(((w.a.at(0) + w.b.at(0)) / 2 + (if ns { if w.a.at(0) > 7 { -0.36 } else { 0.36 } } else { 0 }), (w.a.at(1) + w.b.at(1)) / 2 + (if ns { 0 } else { 0.27 }))), box(fill: white, inset: 0.6pt, text(4.6pt, weight: "bold", fill: rgb("#5b2a86"), w.id))) } }   // R-12 (24 Dec 2026, owner): the RC shear walls of the south half, purple   // R-11: the added columns' footprints, inside the walls
  if labels {
    for r in rooms.filter(r => infocus(r) and (r.kind != "core" or r.name.starts-with("Stair") or r.name.starts-with("Utility"))) {
      let cp = clear-poly(r, spec)
      let c = label-at.at(r.name, default: pcentroid(cp))
      let small = area(r.P) < 4
      let nm = short.at(r.name, default: r.name)
      content(S(c), box(align(center, text(if small { lsize * 0.8 } else { lsize }, fill: dark)[#if r.id != "" [*#r.id*\ ]#nm#if not small and r.kind != "void" [\ #text(fill: soft)[#n2(area(r.P)) m²]]])))
    }
  }
}
// dimension line between a and b (CSV), drawn off by the vector o
#let dim(a, b, o, label) = {
  import cetz.draw: *
  let A = (a.at(0) + o.at(0), a.at(1) + o.at(1)); let B = (b.at(0) + o.at(0), b.at(1) + o.at(1))
  line(q(a), q(A), stroke: 0.3pt + soft); line(q(b), q(B), stroke: 0.3pt + soft)
  line(q(A), q(B), stroke: 0.6pt + dark)
  for p in (A, B) { line(q((p.at(0) - 0.18, p.at(1) + 0.18)), q((p.at(0) + 0.18, p.at(1) - 0.18)), stroke: 0.7pt + dark) }
  let m = ((A.at(0) + B.at(0)) / 2, (A.at(1) + B.at(1)) / 2)
  let vertical = calc.abs(a.at(0) - b.at(0)) < 1e-6
  content(q(m), angle: if vertical { 90deg } else { 0deg }, anchor: "south", padding: 0.08, text(7pt, fill: dark, label))
}
#let north-arrow(p) = {
  import cetz.draw: *
  line(q(p), (p.at(0) + 1.6 * north.at(0), -p.at(1) + 1.6 * north.at(1)), stroke: 1pt + accent, mark: (end: "stealth", fill: accent, scale: 0.7))
  content((p.at(0) + 2.05 * north.at(0), -p.at(1) + 2.05 * north.at(1)), text(8pt, weight: "bold", fill: accent)[TRUE N])
}
#let scale-bar(p, m: 5) = {
  import cetz.draw: *
  for k in range(m) { rect(q((p.at(0) + k, p.at(1))), q((p.at(0) + k + 1, p.at(1) + 0.18)), fill: if calc.even(k) { dark } else { white }, stroke: 0.4pt + dark) }
  content(q((p.at(0), p.at(1) + 0.55)), text(7pt)[0]); content(q((p.at(0) + m, p.at(1) + 0.55)), text(7pt)[#m m])
}
#let kpi(v, l) = box(fill: rgb("#e4eedf"), inset: 9pt, radius: 2pt, width: 100%)[#text(16pt, weight: "bold", fill: accent)[#v]\ #text(8pt, fill: soft)[#l]]

// ================= numbers =================
#let footprint = area(offset-poly(outline-csv-gf-floor, (-sec.outer-half,) * outline-csv-gf-floor.len()))   // step 7: the ground floor's footprint (the FF cantilever is not on the ground)
#let gf-real = gf-rooms.filter(r => r.kind != "court" and r.name != "Malqaf tower")
#let ff-real = ff-rooms.filter(r => r.id != "" and r.kind != "open")
#let gf-area = gf-real.map(r => area(r.P)).sum()
#let ff-area = ff-real.map(r => area(r.P)).sum()
#let suite-names = ("Suite dressing", "Suite bath", "Suite passage", "Suite bedroom")   // FF-4
#let suite-area = ff-rooms.filter(r => r.name in suite-names).map(r => area(r.P)).sum()
#let suite-bath = area(room-of(ff-rooms, "Suite bath").P)   // FF-4: one suite bath
#let court-r = gf-rooms.find(r => r.kind == "court")
#let trunk = 0.265                                                       // palm trunk radius (base.typ draws the same)
#let palm-gap(T) = calc.min(..edges(outline-gf).map(e => seg-dist(T, ..e))) - sec.outer-half - trunk   // outer wall face to the trunk face
#let court-clear = clear-wd(gf-rooms, gf-walls, court-r.name)
#let (gx0, gy0, gx1, gy1) = bbox(outline-csv-gf-floor)
#let (fx0, fy0, fx1, fy1) = bbox(ff-outline-2)   // FF-2: no cantilever
// the values the decisions log and the open items quote ({key} in data/decisions.csv and data/open_items.csv)
#let vals = (
  "m-gap": n3(shift.at(0) - sec.outer-half), "env-gap": n2(env-gap), "depth": n2(sec.pj.depth), "col-x": n2(sec.pj.col-x), "spans": sec.pj.spans.map(n2).join(" and ", default: "none (FF-2)"),
  "sky": n3(sec.pj.sky-court), "ff-level": sec.f2(sec.ff-level), "cant-wall": n2(sec.split.cant-wall), "split-m-gap": n2(sec.split.m-gap),
  "tm-clear": "2.00", "tm-side": "0.50", "arm-x": "10.000", "court": "25.30",   // FF-4: the old south wing's values kept as the decisions log's record "winter": sec.pc(sec.light.winter), "maid-clear": "removed (idea-ne-corner)",
)
#let fill-in(s) = { let t = s; for (k, v) in vals { t = t.replace("{" + k + "}", v) }; t }
#let ff-label-at = (
  "Hall (top of the stair)": (3.5, 5.0), "North gallery": (5.2, 7.2), "Kids' room": (6.1, 4.4), "Bedroom 1": (12.9, 8.5), "East gallery": (9.55, 11.7), "Bedroom 2": (12.5, 13.2), 
  "Bedroom 3": (6.0, 0.75), "Family living": (11.8, 17.3), "Courtyard (open to the sky)": (6.6, 10.4), "Double-height living (void)": (6.6, 14.8), "Loggia (covered terrace)": (6.6, 17.6), "Free room": (2.1, 21.6), "Gym": (11.7, 22.6), "South court (open to the sky)": (6.6, 22.2), "Suite bedroom": (2.1, 16.0), "Suite bath": (1.4, 9.22), "Suite passage": (4.15, 10.95), "Suite dressing": (1.9, 11.65), "Linen store": (1.4, 7.55), "Family WC": (9.6, 3.4), "Bedroom 1 bath": (11.3, 5.0), "Bedroom 3 bath": (9.85, 1.0), "Family WC basin": (9.65, 4.7),
)   // FF-4
#let gf-label-at = ("Laundry": (9.85, 3.3), "Maid bath": (13.6, 5.0), "Maid room": (13.15, 8.6), "Service passage": (11.8, 4.9), "Courtyard": (7.8, 11.0), "Family lobby + riwaq": (3.5, 4.0), "Living (double height)": (6.6, 14.3), "Back liwan (indoor)": (6.6, 17.6), "Living (normal height) · dining": (11.6, 17.0), "Men's majlis": (8.3, 22.6), "Women's majlis": (6.6, 4.2), "Kitchen": (11.6, 13.4), "Stair": (2.03, 1.9), "Malqaf tower": (9.85, 5.8), "Family powder room (WC · 2 basins)": (1.375, 7.72), "Office": (1.6, 12.1), "Guest WC": (2.9, 18.62))
#let plan-len = 0.8cm
// R-13 (28 Dec 2026, the owner's decision): the outdoor counter and the grill are REMOVED from the design: draw-okit and its yaml block are gone

// ===================================================================================== SHEET 01 · site
#sheet-head([The house on its site · the site and services plan], [Site option Z4 | shift (#n2(shift.at(0)), #n3(shift.at(1))) m, rotation 0° | the first floor stands on the same outline | 250 mm outer / 200 mm inner walls | 17 Nov 2026: the house 1.3 m further south (B1 7.29 m from M1) and the north-east corner as one orthogonal step; V9.1: B1 6.00 m (the owner's car test); the site plan `studies/site_plan.typ` and the whole farm `studies/whole_farm.typ` (the existing buildings approximate, to be measured)])
#grid(columns: (auto, 1fr), column-gutter: 20pt,
  cetz.canvas(length: 0.52cm, {
    import cetz.draw: *
    line(..land.map(q), close: true, fill: rgb("#eef3e6"), stroke: 0.7pt + accent)
    line(..env.map(q), close: true, fill: rgb("#e3eedb"), stroke: (paint: accent, dash: "dashed", thickness: 0.7pt))
    line(..drv.map(q), close: true, fill: rgb("#d6e2ea"), stroke: 0.6pt + rgb("#2f5f8a"))
    line(..lane.map(q), stroke: 1.4pt + dark); line(..nwall.map(q), stroke: 1.4pt + dark)
    // V8.2 · the site plan (study): the garden, the parking bay, the paths, the garden wall, the hedge, the yard screen and the gas cabinet, the foul chambers and the rain chamber
    line(..sp.garden.map(q), close: true, fill: rgb("#d5e8c8"), stroke: (paint: rgb("#2f7a3f"), thickness: 0.6pt, dash: "dashed"))
    rect(q((sp.park-opt.at(0), sp.park-opt.at(1))), q((sp.park-opt.at(2), sp.park-opt.at(3))), fill: rgb("#d6e2ee"), stroke: 0.6pt + rgb("#2f5f8a"))
    line(..sp.path-family.map(q), stroke: (paint: rgb("#b5452f"), thickness: 1.2pt, dash: "dashed"), mark: (end: "stealth", fill: rgb("#b5452f"), scale: 0.5))
    line(..sp.path-guest.map(q), stroke: 2.2pt + rgb("#c9a86a"), mark: (end: "stealth", fill: rgb("#c9a86a"), scale: 0.5))
    line(..sp.path-workers.map(q), stroke: (paint: luma(110), thickness: 1pt, dash: "dash-dotted"), mark: (end: "stealth", fill: luma(110), scale: 0.5))
    line(q(sp.lowwall.at(0)), q(sp.lowwall.at(1)), stroke: 2.6pt + rgb("#c9a86a"))
    line(q(sp.hedge.at(0)), q(sp.hedge.at(1)), stroke: 2.6pt + rgb("#2f7a3f"))
    line(q(sp.screen.at(0)), q(sp.screen.at(1)), stroke: 2pt + dark)
    rect(q((sp.gas-box.at(0), sp.gas-box.at(1))), q((sp.gas-box.at(2), sp.gas-box.at(3))), fill: rgb("#ffe08a"), stroke: 0.6pt + rgb("#b5452f"))
    for P in sp.sewer { line(..P.map(q), stroke: (paint: rgb("#8a5a2b"), thickness: 0.9pt, dash: "dashed")) }
    for c in (sp.manhole-e, sp.ch-ne, sp.ch-n, sp.ch-w, sp.ch-gate) { circle(q(c), radius: 0.3, fill: white, stroke: 0.7pt + rgb("#8a5a2b")) }
    circle(q(sp.rain-ch), radius: 0.3, fill: white, stroke: 0.7pt + rgb("#1f7a99"))
    content(q((7.7, 3.0)), text(5.5pt, fill: rgb("#2f5f8a"))[family car (kept)])
    content(q((9.0, 34.0)), text(7pt, fill: rgb("#2f7a3f"))[FAMILY GARDEN])
    content(q((-2.0, 30.0)), angle: 90deg, text(6pt, fill: rgb("#8a5a2b"))[guest path])
    content(q((18.5, 18.4)), text(5.5pt, fill: rgb("#2f7a3f"))[hedge 1.8 m])
    content(q((17.0, 13.8)), anchor: "west", text(5.5pt, fill: rgb("#b5452f"))[LPG])
    content(q((-2.6, 2.4)), anchor: "east", text(5.5pt, fill: rgb("#8a5a2b"))[→ septic (outside the wall near C1)])
    draw-floor(gf-rooms, gf-walls, (), (), (), shift: shift, labels: false, mini: true)
    for (T, n) in ((T1, [P1]), (T2, [P2])) {
      circle(q(T), radius: 1.0, fill: rgb("#cfdfc3"), stroke: 0.5pt + accent)
      circle(q(T), radius: 0.27, fill: accent, stroke: none)
      content(q((T.at(0) + 1.5, T.at(1))), anchor: "west", text(8pt, fill: accent, n))
    }
    for (p, n) in Ms.zip(([M1], [M2], [M3], [M4])) { circle(q(p), radius: 0.2, fill: accent, stroke: none); content(q((p.at(0) - 0.7, p.at(1))), anchor: "east", text(7pt, fill: rgb("#b5452f"), n)) }
    content(q((-2.0, 18)), angle: 90deg, text(8pt, fill: rgb("#2f5f8a"))[DRIVEWAY])
    content(q((3.5, -2.2)), text(8pt, weight: "bold")[NORTH STREET / GATE])
    content(q((7.6, 15.7)), text(8pt, weight: "bold", fill: white)[HOUSE])
    north-arrow((22.0, 2.0))
    scale-bar((0, 41.0), m: 10)
  }),
  [
    #grid(columns: (1fr, 1fr, 1fr), column-gutter: 8pt, row-gutter: 8pt,
      kpi[#n2(footprint) m²][outside footprint (incl. courtyard)], kpi[#n2(gf-area) m²][ground floor rooms (axes)], kpi[#n2(ff-area) m²][first floor rooms (axes)],
      kpi[#court-clear m][courtyard, clear · sky #n3(sec.pj.sky-court) m axes above], kpi[#n2(suite-area) m²][master suite (indoors)], kpi[#n3(shift.at(0) - sec.outer-half) / #n3(0 - sec.m-line - sec.outer-half) m][west face to the M line: FF (step 7, over the driveway) / GF],
      kpi[#n2(deed-gap) / #n2(built-gap) m][nearest wall face to the setback: deed line / beyond the 2.0 m from the wall as built (17 Nov 2026: the step)], kpi[#n2(palm-gap(T1)) / #n2(palm-gap(T2)) m][palms P1 / P2 to the outer walls], kpi[#n2(sec.ff-level) m][floor to floor (to confirm)],
    )
    #v(6pt)
    #en[
      *The house.* A compact courtyard house on site option Z4: a #n3(gx1 - gx0) × #n2(gy1 - gy0) m outline on wall centre lines, its north-east corner stepped back once, square (one orthogonal step instead of the slanted cut wall; the idea: the step at x 10.775 / y 4.3, the north wall at y −1.0), square to the M line and as far north as the setbacks allow. The courtyard is the cool heart; the rooms look in, not out. A west service band and an east service block frame the middle band (women's majlis, courtyard, double-height living); the men's majlis takes the full width on the south.

      *First floor (the idea, as R-11).* Shared on the north by the stair (the hall, bedroom 3, the family WC); the owner's suite west; bedrooms 1–2 and the family living east; the loggia over the back liwan; the free room and the gym over the men's majlis on its column lines, the south court 4.70 m between them (R-11); a 0.50 m inward projection east and west on six fin columns.

      *Roof access (S-3, the owner's decision):* a steel ladder and a roof hatch at the north end of the first-floor hall, maintenance only; no stair room; the roof for services only (sheets 11, 27). One entry to the site: the farm's 4 m main gate.   // S-3 (23 Dec 2026): the owner's ladder + hatch (before: V8.1's ladder in a recess of the gym's east wall in the suite court)

      *Site position (17 Nov 2026):* the house 1.3 m further south along the M line, B1 #n2(calc.sqrt(calc.pow(shift.at(0) - 0.125, 2) + calc.pow(shift.at(1) - 0.125, 2))) m from M1 (V9.1: 6.00 m after the owner's car test), and the north-east corner as one orthogonal step: #n2(deed-gap) m from the deed setback line, #n2(built-gap) m beyond the 2.0 m from the wall as built (the slant had 0.91 / 0.42; the official survey confirms); the car's north strip 1.3 m deeper. Set out again from M1 and D with the six corners of the set-out sheet. The levels (the floor, the plinth, the entrance steps or ramps, the garden, the sewer falls) are set from the survey. *The farm (owner; approximate, to be measured):* the old house with its majlis west of the driveway, its covered parking and the ground tank south of it near peg R, the septic outside the north wall near C1 serving both houses.

      *Site plan (a study):* one 4 m gate; one family car in the north strip; the guest path along the driveway; the service yard reached along the farm's wall; the family garden on the south only; rain separate. *S-3:* redrawn for the idea. *R-13 (28 Dec 2026, owner): the outdoor counter and the grill are removed from the design (can be added later); the site plan's checks all pass (#sp.checks.len()): sheet 15.*
    ]
    #ar[
      #ah[المنزل]
      منزل فناء مدمج على خيار الموقع Z4: مخمس #n3(gx1 - gx0) × #n2(gy1 - gy0) م على محاور الجدران، ركنه الشمالي الشرقي مُدرَّج بدرجة واحدة متعامدة (17 نوفمبر 2026) بدل القطع المائل، متعامد مع خط M ومدفوع شمالا قدر ما تسمح الارتدادات. الفناء هو القلب البارد، والغرف تطل إلى الداخل لا إلى الخارج.
      #ah[الدور الأول]
      الدرج والصالة وغرفة 3 شمالًا، جناح المالك غربًا، غرفتا 1 و2 ومعيشة العائلة شرقًا، واللوجيا فوق الليوان الخلفي؛ الغرفة الحرة غربًا والنادي شرقًا فوق مجلس الرجال وبينهما الفناء الجنوبي المكشوف. بروز 0.50 م إلى الداخل شرقًا وغربًا على ستة أعمدة.
      #ah[الوصول إلى السطح (S-3، قرار المالك)]
      سلم حديدي وفتحة سطح في الطرف الشمالي لصالة الدور الأول، للصيانة فقط، بلا غرفة درج؛ السطح للخدمات فقط. مدخل واحد للموقع: البوابة الرئيسية للمزرعة بعرض 4 م.
      #ah[موضع البيت والمزرعة (17 نوفمبر 2026)]
      أُزيح البيت 1.3 م أخرى جنوبًا على خط M (الركن B1 على #n2(calc.sqrt(calc.pow(shift.at(0) - 0.125, 2) + calc.pow(shift.at(1) - 0.125, 2))) م من M1) وصار الركن الشمالي الشرقي درجة واحدة متعامدة بدل جدار القطع المائل: الهامش #n2(deed-gap) م من خط الصك و#n2(built-gap) م زيادة على 2.0 م من الجدار القائم (كانا 0.91 / 0.42)؛ الشريط الشمالي للسيارة أعمق بـ1.3 م. المناسيب تُحدَّد من الرفع المساحي الرسمي. البيت القديم غرب الممر، ومظلته والخزان جنوبه، وخزان الصرف قرب C1 للبيتين (تقريبي، يقاس). بوابة واحدة؛ ممر الضيوف؛ حديقة العائلة جنوبا.
    ]
  ],
)

// ===================================================================================== SHEET 02 · ground floor
#pagebreak()
#sheet-head([Ground floor], [Room numbers G.. | orange dashed = beams | *R-8: orange = fin columns* | *R-11: dark red = #gf-added.len() added columns, RC lift core* | *R-12: purple = shear walls* | *R-16: loose furniture (dashed), office one door* | doors / windows outside the two studied blocks: indicative])
#grid(columns: (auto, 1fr), column-gutter: 18pt,
  cetz.canvas(length: plan-len, {
    import cetz.draw: *
    draw-floor(gf-rooms, gf-walls, gf-doors, gf-windows, gf-furniture, lowwalls: gf-lowwalls, dashed: beam, columns: sec.columns, fins: r8.fins.map(c => c.box), added: gf-added, shear: st-sw, label-at: gf-label-at)   // R-1: the new column C37 at the back liwan's corner
    // 10 Nov 2026 (the owner's review): the utility room's low part under the half landing, the shaft drawn black, the malqaf chamber and its courtyard outlet labelled
    // R-4b (9 Dec 2026): the door at y 3.45–4.35; the electrical panel on the west wall under the arrival strip; storage in the low part (no batteries, no inverter); the valve marks
    // R-2 (6 Dec 2026): the utility + storage room UNDER the stair: its partition on the split line (the one door at y 3.3–4.2), the half landing's edge above, labels
    line(q((1.3875, 0.375)), q((1.3875, 3.45)), stroke: 0.5pt + dark); line(q((1.3875, 4.35)), q((1.3875, 4.6)), stroke: 0.5pt + dark)
    rect(q((0.125, 3.5)), q((0.24, 4.2)), fill: rgb("#b5452f"), stroke: none); content(q((0.62, 3.85)), text(3pt, fill: rgb("#b5452f"))[panel])
    draw-valves(gf-valves, main: main-valve)
    line(q((0.125, 0.375)), q((2.65, 0.375)), stroke: (paint: soft, thickness: 0.4pt, dash: "dashed")); line(q((2.05, -0.875)), q((2.05, 0.375)), stroke: 0.4pt + soft)
    content(q((0.76, 2.2)), text(3.8pt, fill: soft)[utility +\ storage\ under\ the stair])
    content(q((1.1, -0.25)), text(3.2pt, fill: soft)[storage\ (low, 1.65 m)]); content(q((2.36, -0.25)), angle: 90deg, text(3pt, fill: soft)[coats])
    // FF-5: the west service shaft removed (the utility room whole)
    // 10 Nov 2026 (owner): the core's east wall 0.30 on the column line (faces x 5.65–5.95, flush with the columns under the edge beam): drawn over the 0.20 wall and the window cut; the outlet opening inside it
    // GF step 6 (draft): the chamber's courtyard wall 0.30 (y 6.35–6.65) with the outlet in it, facing south
    // GF step 12: the tower's outlet in its WEST wall facing the liwan; the alcove to the courtyard wall
    // GF step 16: the chamber inside at the liwan's east end, its outlet in its west wall x 8.95 straight onto the liwan (drawn after the liwan, below)
    content(q((12.5, 20.5)), align(center, text(3.6pt, fill: rgb("#b5452f"))[FF east wall above (x 13.311):\ GF 0.99 m wider (step 35), first floor to follow]))   // GF step 21: the maid room's only window
    content(q((16.4, 4.9)), align(center, text(3.3pt, fill: rgb("#b5452f"))[malqaf chamber to its roof head:\ FF and roof to follow]))   // GF step 29: the note in the east yard (the garden is a room now)
    content(q((2.1, 18.3)), text(3.4pt, fill: soft)[mixer])
    for (a, b) in (((0.0, 8.5), (0.15, 8.5)), ((1.05, 8.5), (1.85, 8.5)), ((1.8, 8.5), (1.8, 9.9))) {   // R-6 (21 Dec 2026): the hinged door 0.90 (a 0.80 leaf) at x 0.15–1.05 · R-5: x 0–1.8 × y 8.5–9.9, the sliding door 0.80 at x 0.95–1.75 · R-4b: x 0–1.6 × y 8.5–9.9, the sliding door at x 0.85–1.55 · R-3: the small WC compartment in the powder room's south-west corner
    line(..cut(a, b, half: 0.05).map(q), close: true, fill: dark, stroke: none) }   // the WC compartment's partitions, the shower wall, the WC screen wall (100 mm)
    dim((gx0 - sec.outer-half, 0), (gx1 + sec.outer-half, 0), (0, -1.0), [#n3(gx1 - gx0 + 2 * sec.outer-half) m outside])
    dim((0, gy0 - sec.outer-half), (0, gy1 + sec.outer-half), (-1.6, 0), [#n2(gy1 - gy0 + 2 * sec.outer-half) m outside])
    // GF step 12: the NORTH LIWAN across the courtyard's north end (x 4.25–7.55 × y 6.5–8.3), the bench +0.40 on the majlis wall facing south, the edge beam on y 8.3 spanning to the tower; the east liwan, the free seating and the covered pocket removed
    // GF step 14: the liwan across the courtyard's FULL width (x 4.25–8.95), the edge beam 4.7 m to the service wall
    rect(q((4.35, 5.2)), q((8.85, 7.9)), fill: rgb("#e9d6b8"), stroke: 0.6pt + rgb("#9c6b3c")); for k in range(1, 9) { line(q((4.35 + k * 0.5, 5.2)), q((4.35 + k * 0.5, 7.9)), stroke: 0.25pt + rgb("#9c6b3c")) }   // GF step 28: the liwan full again · GF step 26: minus the chamber's corner
    for (x0, y0, x1, y1) in ((4.35, 5.2, 8.65, 5.92), (4.35, 5.92, 5.07, 7.75), (7.93, 5.92, 8.65, 6.6)) { rect(q((x0, y0)), q((x1, y1)), fill: rgb("#c9a86a"), stroke: 0.5pt + dark) }; content(q((6.5, 5.56)), text(3.8pt)[near-U bench 0.72 (R-15b)])   // R-15b (30 Dec 2026, owner): + a short east arm 0.68 m, the bench 0.20 m off the east wall (the outlet), the passage's opening free · R-15 (29 Dec 2026, the owner's decision): the north liwan's bench (north piece + west arm); no east arm   // GF step 19: the bench removed
    line(q((4.25, 7.9)), q((8.95, 7.9)), stroke: 1.6pt + dark)   // GF step 36: the UPSTAND edge beam on the y 7.9 line (flush soffit) · GF step 28: the edge beam across the whole width again on y 8.3
    content(q((6.6, 6.85)), align(center, text(4.2pt, fill: dark)[*NORTH LIWAN* · 4.5 × 2.7 clear\ upstand edge beam on y 7.9 · flush soffit\ open to the passage (south-east)]))
    line(q((8.95, 5.6)), q((8.95, 6.4)), stroke: 2.2pt + rgb("#9c6b3c")); content(q((8.05, 5.95)), align(center, text(3.3pt, fill: rgb("#9c6b3c"))[outlet 0.8 × 1.4 high\ (R-8) → liwan]))   // GF step 28: in the chamber's west wall, the courtyard wall
    content(q((6.3, 8.65)), align(center, text(3.6pt, fill: dark)[edge beam on the two fins (R-8)\ 3.06 m between them (R-10)]))
    // H2 (the courtyard haven study, adopted 10 Nov 2026): the water trough on the kitchen wall, the olive in its fixed pot, five seats facing the water (studies/courtyard_layout.typ)
    // 11 Nov 2026 (owner): the order outlet → olive → water: the trough under the sink window, the olive in the jet's path; six seats, the zone extended under the projection
    rect(q((4.95, 11.4)), q((7.05, 12.35)), fill: rgb("#c9a86a"), stroke: 0.5pt + dark); rect(q((5.1, 11.55)), q((6.9, 12.2)), fill: rgb("#bcd9ea"), stroke: none); content(q((6.0, 11.88)), text(4.6pt)[water trough])   // GF step 12: on the view from the liwan, south of the olive · GF step 6: under the women's majlis window

    circle(q((6.0, 9.9)), radius: 1.0, fill: rgb("#7fa25a").transparentize(70%), stroke: (paint: rgb("#5a7d2a"), thickness: 0.4pt, dash: "dashed")); circle(q((6.0, 9.9)), radius: 0.5, fill: rgb("#e9d6b8"), stroke: 0.5pt + rgb("#9c6b3c")); content(q((6.0, 9.9)), text(4.4pt)[olive])   // GF step 12: on the view from the liwan southward (liwan → olive → water → the living's glass); the west seating removed
    { let lf = gf-loose; let dsh = (paint: dark, thickness: 0.45pt, dash: "dashed"); let arc(c, r, n: 24) = range(n + 1).map(k => q((c.at(0) + r * calc.cos(k * 180deg / n), c.at(1) + r * calc.sin(k * 180deg / n)))); rect(q(lf.rug.slice(0, 2)), q(lf.rug.slice(2, 4)), stroke: (paint: rgb("#9c6b3c"), thickness: 0.35pt, dash: "dotted")); line(..arc(lf.sofa.c, lf.sofa.r), ..arc(lf.sofa.c, lf.sofa.ri).rev(), close: true, stroke: dsh); circle(q(lf.table.c), radius: lf.table.r, stroke: dsh); for c in lf.chairs { rect(q(c.slice(0, 2)), q(c.slice(2, 4)), stroke: dsh) }; rect(q((lf.box.at(0) - 0.08, lf.box.at(1) - 0.08)), q((lf.box.at(0) + 0.08, lf.box.at(1) + 0.08)), fill: dark, stroke: none); line(q((lf.chandelier.at(0) - 0.25, lf.chandelier.at(1))), q((lf.chandelier.at(0) + 0.25, lf.chandelier.at(1))), stroke: 0.4pt + dark); line(q((lf.chandelier.at(0), lf.chandelier.at(1) - 0.25)), q((lf.chandelier.at(0), lf.chandelier.at(1) + 0.25)), stroke: 0.4pt + dark); content(q((6.6, 18.55)), text(3.3pt, fill: dark)[curved sofa ≈ 4.0 × 2.0 (loose)]); content(q((6.6, 17.3)), text(2.9pt, fill: dark)[table Ø 1.0]); content(q((6.6, 16.42)), text(2.7pt, fill: dark)[floor box (spare, under the rug)]); content(q((5.875, 15.22)), text(2.9pt, fill: dark)[armchair]); content(q((7.325, 15.22)), text(2.9pt, fill: dark)[armchair]); content(q((6.6, 14.45)), text(2.7pt, fill: dark)[chandelier above · rug 3.0 × 3.7 (dotted)]); content(q((8.33, 14.3)), text(2.7pt, fill: dark)[1.05 clear], angle: 90deg) }   // R-16 (30 Dec 2026, the owner's decision): the back liwan and the double height are LOOSE-FURNITURE zones (gf-loose): drawn dashed, indicative, nothing built in
    // idea-ne-corner: the first floor's outline dashed over the open ground of the north-east corner, with the note
    line(q((10.775, 0)), q((11.275, 0)), q((11.275, 3.2)), q((13.311, 3.2)), q((13.311, 3.975)), stroke: (paint: dark, thickness: 0.9pt, dash: "dashed"))   // GF step 32: the first floor's unchanged corner over the notch (its walls x 11.275, y 3.2, x 13.311) · GF step 30: the first floor's unchanged north-east corner above the notch strip x 10.775–11.275
    line(q((13.311, 3.2)), q((13.311, 24.0)), stroke: (paint: dark, thickness: 0.9pt, dash: "dashed"))   // GF step 29: the first floor's east wall above; its north-east walls coincide with the ground floor's now (the back garden enclosed) · GF step 25: the FF east wall over the wider GF
    content(q((12.3, 1.6)), align(center, text(4.6pt, fill: soft)[the step notch\ (outside both floors)]))
    north-arrow((17.4, 1.0))
    scale-bar((0, 25.6))
  }),
  [
    #en[
      *Middle band:* the women's majlis #wd(gf-rooms, "Women's majlis") m, the courtyard (#n2(area(court-r.P)) m² on axes with the liwan, open to the sky) and the living room in two heights: double height on the courtyard, normal height with the dining to the east. The living is entered from the riwaq through a #dw((4.25, 13.15)) m arched opening; its west wall solid; at its south end the *back liwan* (step 37).

      *R-1 … R-4b (6–9 Dec 2026), the owner's review:* the wash block's lines y 16.6 / y 18.0, the guest passage #clear-wd(gf-rooms, gf-walls, "Guest passage") m clear; the men's majlis #wd(gf-rooms, "Men's majlis") m (the south facade +0.25). *Straight walls (owner, 11 Nov 2026):* no jogs between rooms unless structural. *West band (R-2):* the open stair by the family entry, *flipped: it starts at its south end beside the lift* (the half landing north); the lift (installed at construction); *a utility + storage room under the stair, one door* (*R-4b:* the electrical panel, one empty conduit from the roof, storage; no batteries, inverter, manifold or heater; a low coat cupboard on the riwaq); the stair's going 0.30; the *family powder room* right south of the lift (#wd(gf-rooms, "Family powder room (WC · 2 basins)") m, open to the riwaq; *R-4b:* two basins on the lift wall, the WC compartment south-west with a *sliding door north*: the pan never seen from the riwaq; under the suite bath); the *office* #wd(gf-rooms, "Office") m (#gfa("Office") m², one room; *R-16: ONE door, from the serving passage*; west windows); the hospitality kitchen removed; then the west wash block (sheet 06): the *guest WC* (R-1: one rectangle on the y 18.0 and y 19.25 lines) and the *guest basins* (a 3-tap trough) beside it on the guest passage; all drains into the west run. *Water (R-4b):* a main valve set in each wet room and the kitchen (V1–V7, blue), the house's main valve on the west wall (MV, red); no manifold. The riwaq 2 × 19.25 m runs along the courtyard.

      *Step 37 (30 Nov 2026): south liwan.* A *back (indoor) liwan* at the south end of the double-height living: x 4.25–8.95, *4.5 × 2.5 clear* (#gfa("Back liwan (indoor)") m² on axes), under a slab at +3.6 with an *upstand edge beam B3′* on y 16.65 (soffit +3.40); *R-4b: the wall to the dining is back* (x 8.95; the dining's opening ≈ 1.40 clear); *R-15: open to the double height. R-16: loose furniture, dashed (sofa, table, armchairs, rug); no bench, no TV cabinet.* The *double height* x 4.25–8.95 × y 13–16.65 (#gfa("Living (double height)") m², *4.5 × 3.55 clear*; *R-16: one glazed face, fixed below*, sheet 03). Over it: the loggia.

      *Steps 16–36:* the *women's majlis* on the liwan's width (#gfa("Women's majlis") m²); the *laundry* 1.63 clear (#gfa("Laundry") m²; *R-8: an open opening 0.90, no door*); the *malqaf* in line with the laundry's wall x 10.775; the *step wall* on y 4.30 (N-2); the *maid suite* lengthwise on the east wall (#gfa("Maid room") + #gfa("Maid bath") m²; R-4b: her door north, a single bed south), the *passage* beside it 1.00 clear (#gfa("Service passage") m²); the *east wall one straight line x 14.3*: the *kitchen* #gfa("Kitchen") m² (R-4b: its dining door by the east wall), the *dining* #gfa("Living (normal height) · dining") m², the *men's majlis* #gfa("Men's majlis") m²; the *north liwan* 4.5 × 2.7 clear, its upstand edge beam on y 7.9. *Setback:* the tightest point (14.3, 4.3), #n2(deed-gap) / #n2(built-gap) m (N-2: the set-out test passes).

      *R-10: six fin columns 0.72 m out, proud to the roof: 3.06 m between the fins*, the living's glass between them only (sheet 25). *Courtyard:* level, *no TV*; *R-15b: the north liwan's near-U bench*; the open sky x 4.25–8.95 × y 7.9–13 (4.7 × 5.1); the breeze from the chamber's outlet across the liwan, then the *olive* (x 6.0, y 9.9) and the *water trough* 2.1 × 0.95 (y 11.4–12.35). *Outside:* the yard screen, the gas cabinet, the bins; *R-13: no outdoor counter, no grill.*
    ]
    #ar[
      #ah[الوسط: مجلس النساء والفناء والصالة]
      الفناء (#n2(area(court-r.P)) م² على المحاور مع الليوان) مفتوح للسماء. الصالة بسقفين: ارتفاع مزدوج على الفناء وارتفاع عادي مع الطعام شرقا، وتُدخل من الرواق عبر فتحة مقوسة #dw((4.25, 13.15)) م؛ جدارها الغربي مصمت؛ وفي طرفها الجنوبي الليوان الخلفي (الخطوة 37).
      #ah[الشريط الغربي والرواق]
      R-1 … R-4b (6–9 ديسمبر 2026): الدرج شمالًا عند مدخل العائلة وقد عُكس: يبدأ من طرفه الجنوبي بجانب المصعد (البسطة شمالًا)؛ غرفة الخدمات والمخزن غرفة واحدة تحت الدرج بباب واحد من جهة الرواق (R-4b: لوحة الكهرباء وماسورة فارغة من السطح ومخزن؛ بلا بطاريات أو عاكس أو مجمّع أو سخان)؛ قائمة الدرج 0.30؛ مغاسل العائلة جنوب المصعد (#wd(gf-rooms, "Family powder room (WC · 2 basins)") م؛ R-4b: المغسلتان على جدار المصعد، وحجرة المرحاض جنوب غرب ببابها المفصلي (ضلفة 0.80 تفتح للخارج شمالًا، R-6) فلا يُرى المرحاض؛ تحت حمام الجناح)، والمكتب #wd(gf-rooms, "Office") م (#gfa("Office") م²) بباب واحد من ممر التقديم (R-16)؛ أُلغي مطبخ الضيافة؛ خطّا المغاسل y 16.6 وy 18.0 وممر الضيوف #clear-wd(gf-rooms, gf-walls, "Guest passage") م صافية؛ مجلس الرجال #wd(gf-rooms, "Men's majlis") م. وفي كتلة المغاسل: دورة مياه الضيوف وثلاث مغاسل في صف واحد على ممر الضيوف. المياه (R-4b): محبس لكل حمام والمطبخ (V1–V7) ومحبس البيت غربًا (MV). الرواق 2 × 19.25 م على طول الفناء.
      #ah[الكتلة الشرقية ومجلس الرجال]
      الخطوة 37 (30 نوفمبر 2026): الليوان الجنوبي. ليوان خلفي (داخلي) في الطرف الجنوبي للصالة ذات الارتفاع المزدوج: x 4.25–8.95، 4.5 × 2.5 صافية (#gfa("Back liwan (indoor)") م²)، تحت بلاطة على +3.6 بجسر حافة صاعد B3′ على y 16.65؛ R-4b: عاد الجدار بينه وبين الطعام (x 8.95)؛ R-15: مفتوح على الصالة. R-16: أثاث متحرك بخط متقطع؛ بلا دكة ولا خزانة تلفاز. الارتفاع المزدوج x 4.25–8.95 × y 13–16.65 (#gfa("Living (double height)") م²، 4.5 × 3.55 صافية؛ R-16: واجهة زجاجية واحدة، ثابتة من الأسفل). وفوقه اللوجيا.
      الخطوات 16–36: مجلس النساء بعرض الليوان (#gfa("Women's majlis") م²)؛ الغسيل 1.63 صافٍ (#gfa("Laundry") م²)؛ الملقف على خط الغسيل x 10.775؛ جدار الدرجة على y 4.30 (N-2)؛ جناح الخادمة بالطول على الجدار الشرقي (R-4b: بابها شمالًا وسرير مفرد) والممر بجانبه 1.00 صافية (#gfa("Service passage") م²)؛ الجدار الشرقي خط واحد x 14.3: المطبخ #gfa("Kitchen") م² (R-4b: بابه إلى الطعام شرقًا)، والطعام #gfa("Living (normal height) · dining") م²، ومجلس الرجال #gfa("Men's majlis") م²؛ الليوان الشمالي 4.5 × 2.7 صافية بجسر حافة صاعد على y 7.9. الارتداد: أضيق نقطة (14.3, 4.3): #n2(deed-gap) / #n2(built-gap) م (N-2: اختبار التوقيع ناجح).
      #ah[الفناء والأعمدة (معدل V8.3)]
      R-10: ستة أعمدة زعنفية 0.30 × 0.72 حتى السطح، 3.06 م بينها. أرضية مستوية بلا تلفاز؛ R-15: دكة لليوان الشمالي؛ السماء المفتوحة 4.7 × 5.1؛ الزيتونة وحوض الماء 2.1 × 0.95.
    ]
  ],
)

// ===================================================================================== SHEET 03 · first floor
#pagebreak()
#sheet-head([First floor], [*R-15: three tall windows 0.45 × 3.00 on y 13.0 (W-F28–30), in a solid wall.* *R-14: W-F25 2.00 m.* *R-12 (owner): the suite bedroom's west window 0.80 m south (y 14.80–15.60), clear of C5; purple = the RC shear walls that reach the roof (sheet 31).* *R-11: the free room and the gym on x 4.25 / 8.95, the south court 4.70; dark red = the added columns (sheet 30); a roof light over the kids' room (dashed).* *R-8 … R-10: the fin columns in the walls x 4.75 / x 8.45, pilasters to the roof (orange; sheet 25).* R-7: the first floor 0.50 m IN on both sides of the central bay (sheet 24). Room numbers F.. | only on the buildable area (sheet 13); the FF east wall on x 14.3 | hatched = open below / to the sky | furniture from studies/ff_family.typ (simple, sizes later)])
#grid(columns: (auto, 1fr), column-gutter: 18pt,
  cetz.canvas(length: plan-len, {
    import cetz.draw: *
    draw-floor(ff-rooms, ff-walls, ff-doors, ff-windows, ff-furniture, dashed: beam, fins: r8.fins.map(c => c.ff-box), added: ff-added, shear: st-sw.filter(w => w.to == "roof"), label-at: ff-label-at)
    rect(q((st-rl.glass.at(0), st-rl.glass.at(1))), q((st-rl.glass.at(2), st-rl.glass.at(3))), stroke: (paint: rgb("#2f5f8a"), thickness: 0.7pt, dash: "dashed")); content(q((6.0, 5.25)), text(4.6pt, fill: rgb("#2f5f8a"))[R-11: roof light above])
    draw-valves(ff-valves)   // R-4b: a valve set in each wet room
    dim((fx0 - sec.outer-half, 0), (fx1 + sec.outer-half, 0), (0, -1.0), [#n3(fx1 - fx0 + 2 * sec.outer-half) m outside])
    dim((0, gy0 - sec.outer-half), (0, gy1 + sec.outer-half), (-1.6, 0), [#n2(gy1 - gy0 + 2 * sec.outer-half) m outside])
    dim((sec.x-sky, 11.6), (sec.x-east-ff, 11.6), (0, 0), [#n3(sec.pj.sky-court) m sky (R-7)])
    dim((0, 20.9), (4.25, 20.9), (0, 0), [#n2(4.25) m]); dim((4.25, 20.9), (8.95, 20.9), (0, 0), [the south court #n2(4.7) m (R-11)]); dim((8.95, 20.9), (14.3, 20.9), (0, 0), [#n2(14.3 - 8.95) m])

    north-arrow((17.4, 1.0))
    scale-bar((0, 25.6))
  }),
  [
    #en[
      *R-2 / R-3 (6–8 Dec 2026), the owner's review:* the stair arrives at its south end beside the lift; the hall only y 2.3–7.9; room 3 wider (x 2.75–8.95, to y 2.3) with an entry passage from its door at the leg's head; the kids' room x 4.25–7.75 × y 2.3–6.5, its door east; the step line y 4.30 in one piece (the family WC, the basins, bath 1; beam B-O), B-W under the room 3 / kids' wall. *R-8 / R-9:* the suite bath and the dressing to x 3.525 (sheet 25); *R-4b:* the family WC basin on the *east* wall of its area (the malqaf's wall bare); the stair's going 0.30; a valve set in each wet room (V8–V11, blue), no manifold; the gym east, a free room west.

      *R-1 / N-1 / N-2 (3–6 Dec 2026):* the stair and the lift north; the south facade +0.25 m (the south rooms and the court 5.0 m deep; B-V on the new GF column); the north wall 1.0 m north on both floors (y −1.0; north 3.29 / 4.29 m); the step wall y 3.975 → 4.30 (the tightest point the north wall's east end 1.03 / 0.40 m: PASS by 4 mm); the laundry: an open opening (R-8).

      *FF-15 … FF-22 (3 Dec 2026):* the north zone round the malqaf (the L gallery with its leg, bath 3 and the family WC in one column, room 1's bath on the malqaf's east face); bedrooms 1 and 2 balanced on y 10.2, bedroom 2 without a bath; the guest WC one rectangle; the free room west and the gym east (R-3) over the men's majlis, the south court open between them (#ffa("Free room") / #ffa("Gym") / #ffa("South court (open to the sky)") m²); doors: rooms 0.90, baths 0.70.

      *FF-5 … FF-14 (1–2 Dec 2026):* the west shaft removed; the suite re-ordered; every first-floor wall on a ground-floor wall or on a beam (orange dashed; studies/structure.typ).

      *North = shared, by the stair:* the *hall* over the riwaq (#ffa("Hall (top of the stair)") m²; the stair arrives at its south end beside the lift; the suite's door at its south end), the *north gallery* along the courtyard (#ffa("North gallery") m², 1.2 clear, with its leg west of the malqaf), *room 3* x 2.75–8.95 (#ffa("Bedroom 3") m², north windows only; its door at the leg's head, an entry passage inside) with its *bath* north of the malqaf (door from inside), the *family WC* (its toilet in the bath column, its basin outside on the malqaf's north face), the *kids' room* (#ffa("Kids' room") m², its door on its east wall facing the basins), *room 1* north-east (#ffa("Bedroom 1") m², east windows, its door from the gallery's east end) with its *bath* on the malqaf's east face.

      *West = the owner's suite* (#n2(suite-area) m²), entered only from the hall's south end: the *passage* 1.225 on axes (x 3.525–4.75, R-9: its doors 0.85 clear), the *bath* #wd(ff-rooms, "Suite bath") m, the *dressing* #wd(ff-rooms, "Suite dressing") m south of it next to the bedroom (R-9: both 3.30 × 2.30 clear), a *linen store* off the hall, the *bedroom* #wd(ff-rooms, "Suite bedroom") m (a window onto the void, a door onto the loggia, small west windows).

      *East = the children:* the *east gallery* 1.0 clear along the courtyard wall from the north gallery to the family living, *bedroom 2* south of bedroom 1 (x 9.65–14.3 × y 10.2–15.0, #ffa("Bedroom 2") m², one clean rectangle, no bath, FF-19), its door from the gallery, two east windows.

      *South = shared:* the *loggia* #wd(ff-rooms, "Loggia (covered terrace)") m over the back liwan between the owner's bedroom and the family living, glazed folding doors to the double-height void on its north side, open on its south side onto the *south court* (FF-22: a roof terrace over the men's majlis, open to the sky), with the *free room* west of the court and the *gym* east of it (R-3); the *family living* beside the loggia.

    ]
    #ar[
      #ah[R-2 / R-3 (6–8 ديسمبر 2026): مراجعة المالك]
      الدرج يصل من طرفه الجنوبي بجانب المصعد؛ الصالة y 2.3–7.9 فقط؛ الغرفة 3 أعرض (x 2.75–8.95 حتى y 2.3) بممر دخول من بابها عند رأس الذراع؛ غرفة الأطفال x 4.25–7.75 × y 2.3–6.5 وبابها شرقًا؛ خط الدرجة y 4.30 قطعة واحدة (دورة مياه العائلة والمغاسل وحمام 1؛ الجسر B-O) وجسر B-W تحت جدار الغرفة 3 / الأطفال. R-8 / R-9: حمام الجناح والملابس حتى x 3.525 بالمقاس نفسه؛ مغسلة دورة مياه العائلة على الجدار الشرقي (جدار الملقف خالٍ)؛ قائمة الدرج 0.30؛ محبس داخل كل حمام (V8–V11)؛ النادي شرقًا وغرفة حرة غربًا.
      #ah[R-1 / N-1 / N-2 (3–6 ديسمبر 2026)]
      الدرج والمصعد شمالًا؛ الواجهة الجنوبية +0.25 م (الغرف الجنوبية والفناء بعمق 5.0 م؛ جسر B-V على عمود جديد)؛ الجدار الشمالي متر شمالًا في الدورين (y −1.0؛ الشمال 3.29 / 4.29 م)؛ جدار الدرجة y 3.975 → 4.30 (أضيق نقطة طرف الجدار الشمالي الشرقي 1.03 / 0.40 م: ناجح بـ 4 مم)؛ الغسيل: فتحة مفتوحة (R-8).
      #ah[FF-15 … FF-22 (3 ديسمبر 2026)]
      المنطقة الشمالية حول الملقف (الممر على شكل L وذراعه، حمام 3 ودورة مياه العائلة في عمود واحد، حمام الغرفة 1 على وجه الملقف الشرقي)؛ غرفتا النوم 1 و2 متوازنتان على y 10.2 وغرفة النوم 2 بلا حمام؛ دورة مياه الضيوف مستطيل واحد؛ الغرفة الحرة غربًا والنادي شرقًا (R-3) فوق مجلس الرجال والفناء الجنوبي مفتوح بينهما (#ffa("Free room") / #ffa("Gym") / #ffa("South court (open to the sky)") م²)؛ الأبواب: الغرف 0.90 والحمامات 0.70.
      #ah[FF-5 … FF-14 (1–2 ديسمبر 2026)]
      أُزيل الشفت الغربي؛ الجناح أُعيد ترتيبه؛ كل جدار في الدور الأول على جدار في الأرضي أو على جسر (المتقطعة البرتقالية).
      #ah[الشمال والغرب والشرق والجنوب]
      الصالة فوق الرواق (#ffa("Hall (top of the stair)") م²) والممر الشمالي على الفناء (#ffa("North gallery") م²) وذراعه غرب الملقف، والغرفة 3 (#ffa("Bedroom 3") م²) وحمامها شمال الملقف، ودورة مياه العائلة (مرحاضها في العمود ومغسلتها خارجه)، وغرفة الأطفال (#ffa("Kids' room") م²)، والغرفة 1 (#ffa("Bedroom 1") م²، نوافذها شرقًا) وحمامها على وجه الملقف الشرقي؛ جناح المالك #n2(suite-area) م² (الممر 1.20 م على المحاور، الحمام شمالًا، الملابس جنوبه بجوار غرفة النوم، غرفة النوم بباب على اللوجيا)؛ الممر الشرقي 1.0 م صافية إلى جلسة العائلة، وغرفة النوم 2 جنوب غرفة النوم 1 (x 9.65–14.3 × y 10.2–15.0، #ffa("Bedroom 2") م²، مستطيل واحد بلا حمام، FF-19) بباب من الممر ونافذتين شرقًا؛ واللوجيا #wd(ff-rooms, "Loggia (covered terrace)") م فوق الليوان الخلفي بين غرفة نوم المالك وجلسة العائلة، مفتوحة جنوبًا على الفناء الجنوبي (FF-22: سطح فوق مجلس الرجال مفتوح للسماء) والغرفة الحرة غربه والنادي شرقه.

    ]
  ],
)

// ===================================================================================== SHEET 04 · the shared north and the children's east (FF-4)
#pagebreak()
#sheet-head([First floor / the shared north, the children's east and the family living], [*R-11: an openable roof light 1.20 × 1.20 over the kids' room (light and air #g6.pc(g6.kids-l.g / g6.kids-l.A) of its floor).* R-7: the east lines x 8.45 / x 9.65 · FF-15 (3 Dec 2026): the north zone round the malqaf: the north gallery along the courtyard with its leg west of the malqaf, room 3 full width with its bath north of the malqaf, the family WC's toilet in the south of the bath column with its door from the basin area on the malqaf's north face, open to the leg (FF-17), the kids' room, room 1 with its bath on the malqaf's east face; bedroom 2's bath removed and bedrooms 1 and 2 balanced on y 10.2, bedroom 2 one clean rectangle (FF-19) | furnished test from studies/ff_family.typ, sizes later])
#let fam-focus = ("Hall (top of the stair)", "North gallery", "Kids' room", "Bedroom 3", "Bedroom 3 bath", "Family WC", "Family WC basin", "East gallery", "Bedroom 1 bath", "Bedroom 1", "Bedroom 2", "Family living")
#grid(columns: (auto, 1fr), column-gutter: 18pt,
  cetz.canvas(length: 0.9cm, {
    import cetz.draw: *
    draw-floor(ff-rooms, ff-walls, ff-doors, ff-windows, ff-furniture, dashed: beam, fins: r8.fins.map(c => c.ff-box), added: ff-added, shear: st-sw.filter(w => w.to == "roof"), focus: fam-focus, label-at: ff-label-at)
    rect(q((st-rl.glass.at(0), st-rl.glass.at(1))), q((st-rl.glass.at(2), st-rl.glass.at(3))), stroke: (paint: rgb("#2f5f8a"), thickness: 0.7pt, dash: "dashed")); content(q((6.0, 5.25)), text(5pt, fill: rgb("#2f5f8a"))[R-11: openable roof light 1.20 × 1.20 above])
    dim((4.25, 7.4), (9.65, 7.4), (0, -0.45), [#n2(5.4) m · 1.2 clear]); dim((9.65, 7.4), (14.3, 7.4), (0, -0.45), [#n2(14.3 - 9.65) m · room 1])   // FF-21
    dim((14.3, 4.3), (14.3, 10.2), (1.0, 0), [#n2(5.9) · bedroom 1]); dim((14.3, 10.2), (14.3, 15.0), (1.0, 0), [#n2(4.8) · bedroom 2 · 4.6 clear]); dim((14.3, 15.0), (14.3, 19.25), (1.0, 0), [#n2(4.25) · living])   // FF-18
    scale-bar((5.6, 23.3), m: 2)   // R-3: in the open south court (it lay across the south-west room)
  }),
  [
    #en[
      *The hall* #ffa("Hall (top of the stair)") m² over the riwaq (R-2): x 2.75–4.25 × y 2.3–7.9 plus the strip beside the lift (x 2.25–2.75 × y 4.7–6.9): the stair (x 0–2.75 × y −1.0–4.7) arrives on it at its SOUTH end (the arrival strip y 3.375–4.6, R-4b: the going 0.30), right beside the lift door (x 2.25, y 5.3–6.3); the *owner's suite* door at its south end (y 7.9); its old north part went to room 3; and it opens (x 4.25, y 6.6–7.8, no leaf) into the *north gallery* #ffa("North gallery") m² (FF-15): x 4.25–10.35 × y 6.5–7.9, 1.2 clear, its south edge on the liwan's edge beam y 7.9 and glazed to the courtyard, its north wall on the malqaf's south line y 6.5; it runs on into the east gallery (an opening at y 7.9) and ends at room 1's door (x 9.65; FF-21: its east end x 8.95–9.65, 1.0 clear like the gallery); its *leg* turns north on the malqaf's west side, x 7.75–8.95 × y 4.3–6.5 (1.0 clear), and stops on the step line y 4.30 at *room 3's door*; the *kids' room's door* (x 7.75) faces the *basin area* #wd(ff-rooms, "Family WC basin") m on the malqaf's north face (x 8.95–10.35 × y 4.3–5.5), which opens off the leg with no door (x 8.95, y 4.4–5.4): the family WC's basin counter with its mirror on the area's *east* wall (x 10.35, back to back with bath 1; R-4b: the malqaf shaft's wall left bare), clear of the WC door's swing and of the route up the leg.

      *Room 3* (R-2) #ffa("Bedroom 3") m² over the women's majlis and the riwaq: WIDER, x 2.75–8.95 × y −1.0–2.3 (6.0 × 3.075 clear) plus its *entry passage* x 7.75–8.95 × y 2.3–4.3 (1.0 clear) from its door 1.00 at the head of the leg (on the step line y 4.30): the bed on the west wall is out of the door's view; its two windows and the escape casement on the north wall only, NO window toward the courtyard; its *bath* #wd(ff-rooms, "Bedroom 3 bath") m the north part of the column north of the malqaf (FF-16), x 8.95–10.775 × y −1.0–2.3 over the GF laundry (wet over wet; N-1: 1.625 × 3.075 clear, the shower on the new north wall and a linen cupboard): WC, basin, shower; its door from inside the room on x 8.95 (y 1.2–1.9), its north window kept as a high one. *The family WC* #wd(ff-rooms, "Family WC") m is the south part of that column (y 2.3–4.3, R-2: 1.625 × 1.8 clear): the toilet only, its door on its south wall y 4.30 (x 9.1–9.8) from the basin area below it; its *basin* outside in that area; the wet group's *pipe chase* 0.3 × 0.4 in the compartment's south-east corner against the laundry wall, GF → roof, outside the malqaf shaft; no window: a mechanical extract ducted up beside the malqaf. *The kids' room* (playroom, no bath; R-2) #ffa("Kids' room") m², x 4.25–7.75 × y 2.3–6.5 (3.3 × 4.0 clear) west of the leg: its door 1.00 on its east wall (x 7.75, y 4.45–5.45) facing the basins across the leg; the PC desk on its west wall, the TV + PlayStation on its north wall; its old opening on y 6.5 a fixed glazed panel (borrowed light from the courtyard glazing). The office and the gym are over the men's majlis (FF-22, sheet 05).

      *Room 1* (FF-10 … FF-19; N-2: its north arm from the step wall y 4.3) #ffa("Bedroom 1") m², x 9.65–14.3 × y 4.3–10.2 less its bath (FF-19: its south wall on y 10.2, the balance line with bedroom 2, ≈ 21.0 m² clear): east windows with the escape casement, a bed and a desk; its door 1.00 on x 9.65 (y 6.7–7.7) from the north gallery's east end; FF-21: its west wall one straight line on x 9.65 from y 6.5 to 10.2 (the 0.2 jog gone). Its *bath* #wd(ff-rooms, "Bedroom 1 bath") m on the malqaf's EAST face, x 10.35–12.2 × y 4.3–6.5 (R-2: a clean rectangle, its north wall all on the step line y 4.30), inside (no window: mechanical extract), its door from inside room 1 on x 12.2 (y 5.2–5.9); its old place by the laundry went to the family WC and this bath. *Doors* (FF-15): rooms 0.90, baths and the WC 0.70 (room 1 1.20 → 0.90, the suite bedroom 0.80 → 0.90, the suite bath 0.80 → 0.70).

      *East gallery* 1.2 on axes (1.0 clear) along the courtyard wall x 8.45, y 7.9–15.0, from the north gallery (an opening at y 7.9) straight into the family living (an opening at y 15.0), windows over the courtyard and the void. *Bedroom 2* (FF-19) south of bedroom 1, ONE CLEAN RECTANGLE x 9.65–14.3 × y 10.2–15.0 (#ffa("Bedroom 2") m², 4.43 × 4.6 = 20.4 m² clear; its north wall y 10.2 = bedroom 1's south wall, the balance line, its south wall on the GF kitchen / dining wall y 15.0): NO bath (removed, FF-19); its door from the gallery (x 9.65, y 12.0–12.9); a bed, a desk, a wardrobe and two east windows (the north one the escape casement).

      *Family living* (FF-5) #ffa("Family living") m² east of the loggia, x 8.45–14.3 × y 15.0–19.25, one clean rectangle again (FF-9: the WC by the living removed): the gallery opens straight into it; its door west into the loggia (x 8.45, y 17.4–18.3); windows onto the void (x 8.45), east (x 14.3) and south over the men's majlis roof (y 19.25).

    ]
    #ar[
      #ah[الصالة والممر الشمالي والغرفة 3 وغرفة الأطفال]
      الصالة #ffa("Hall (top of the stair)") م² فوق الرواق: يصل إليها الدرج من طرفه الجنوبي بجانب المصعد (R-2: x 2.75–4.25 × y 2.3–7.9)، ومنها باب جناح المالك وفتحة بلا ضلفة (x 4.25) إلى الممر الشمالي #ffa("North gallery") م² (FF-15) على الفناء x 4.25–10.35 × y 6.5–7.9 (1.2 م صافية، مزجّج على الفناء)، يمتد إلى الممر الشرقي وينتهي عند باب الغرفة 1؛ وذراعه يلتفّ شمالًا غرب الملقف x 7.75–8.95 × y 4.3–6.5 (1.0 م صافية) ويتوقف عند خط الدرجة y 4.30 عند باب الغرفة 3 (R-2)؛ وباب غرفة الأطفال (x 7.75) يقابل منطقة المغسلة #wd(ff-rooms, "Family WC basin") م على وجه الملقف الشمالي (x 8.95–10.35 × y 4.3–5.5) مفتوحة عليه بلا باب: كاونتر ومرآة على جدار المنور. الغرفة 3 #ffa("Bedroom 3") م² (R-2) أعرض: x 2.75–8.95 × y −1.0–2.3 (6.0 × 3.075 صافية) مع ممر دخول x 7.75–8.95 × y 2.3–4.3 من بابها عند رأس الذراع (السرير خارج مجال النظر)، نوافذها على الجدار الشمالي فقط، وحمامها #wd(ff-rooms, "Bedroom 3 bath") م شمال عمود الحمام x 8.95–10.775 × y −1.0–2.3 فوق الغسيل بباب من داخل الغرفة؛ ودورة مياه العائلة #wd(ff-rooms, "Family WC") م جنوب العمود (y 2.3–4.3، المرحاض فقط، 1.625 × 1.8 صافية) بباب على جدارها الجنوبي y 4.30 من منطقة المغسلة تحتها ومغسلتها خارجها هناك، ومجرى المواسير 0.3 × 0.4 في زاويتها الجنوبية الشرقية من الأرضي إلى السطح، وشفط ميكانيكي بلا نافذة؛ وغرفة الأطفال (لعب ودراسة، بلا حمام) #ffa("Kids' room") م² x 4.25–7.75 × y 2.3–6.5 غرب الذراع، بابها على جدارها الشرقي مقابل المغاسل، مكتب الحاسب على جدارها الغربي والتلفاز على الشمالي. المكتب والنادي فوق مجلس الرجال (FF-22، اللوحة 05).
      #ah[الغرفة 1 وحمامها على وجه الملقف الشرقي]
      الغرفة 1 #ffa("Bedroom 1") م² في x 9.65–14.3 × y 4.3–10.2 عدا حمامها (FF-19: جدارها الجنوبي على y 10.2، خط التوازن مع غرفة النوم 2، ≈ 21.0 م² صافية): نوافذها شرقًا، وبابها 0.90 على x 9.65 من طرف الممر الشمالي الشرقي؛ FF-21: جدارها الغربي خط مستقيم واحد على x 9.65 من y 6.5 إلى 10.2. حمامها #wd(ff-rooms, "Bedroom 1 bath") م على وجه الملقف الشرقي x 10.35–12.2 × y 3.975–6.5 داخلي بلا نافذة (شفط ميكانيكي) وبابه من داخل الغرفة على x 12.2؛ مكانه القديم بجانب الغسيل ذهب إلى دورة مياه العائلة وهذا الحمام. الأبواب (FF-15): الغرف 0.90، الحمامات ودورة المياه 0.70.
      #ah[الأبناء وجلسة العائلة]
      الممر الشرقي 1.0 م صافية على جدار الفناء y 7.9–15.0 من الممر الشمالي مباشرة إلى جلسة العائلة، وغرفة النوم 2 (FF-19) جنوب غرفة النوم 1 مستطيل نظيف واحد x 9.65–14.3 × y 10.2–15.0 (#ffa("Bedroom 2") م²، 4.43 × 4.6 = 20.4 م² صافية؛ جدارها الشمالي y 10.2 خط التوازن وجدارها الجنوبي على جدار المطبخ / الطعام y 15.0) بلا حمام (أُزيل)، وبابها من الممر (y 12.0–12.9)، ونافذتان شرقًا؛ وجلسة العائلة (FF-5) #ffa("Family living") م² شرق اللوجيا x 8.45–14.3 × y 15.0–19.25 مستطيل نظيف: يفتح الممر عليها مباشرة، وبابها غربًا إلى اللوجيا، ونوافذها على الفراغ وشرقًا وجنوبًا على سطح مجلس الرجال.

    ]
  ],
)

// ===================================================================================== SHEET 05 · the owner's suite and the loggia (FF-4)
#pagebreak()
#sheet-head([First floor / the owner's suite and the loggia], [*R-9 (22 Dec 2026, owner): the suite's wall at x 3.525: the bath and the dressing 3.30 × 2.30 clear each (0.025 narrower), the passage 1.225 on axes, the suite door and the suite bedroom door hinged, 0.85 clear. R-8 (option 1): the two rooms the same size; a linen store off the hall (sheet 25).* *R-11 (24 Dec 2026, owner): the free room on x 4.25, the gym on x 8.95 (the majlis column lines), the south court 4.70.* R-7: the suite bedroom to x 4.75, the loggia 3.70 wide, the folding doors 3.06 (R-10: between the pilasters; R-7: 3.20). | furnished test from studies/ff_family.typ, sizes later])
#let l-focus = ("Suite dressing", "Suite bath", "Linen store", "Suite passage", "Suite bedroom", "Loggia (covered terrace)", "Free room", "Gym", "South court (open to the sky)")   // FF-22
#grid(columns: (auto, 1fr), column-gutter: 18pt,
  cetz.canvas(length: 0.9cm, {
    import cetz.draw: *
    draw-floor(ff-rooms, ff-walls, ff-doors, ff-windows, ff-furniture, dashed: beam, fins: r8.fins.map(c => c.ff-box), added: ff-added, shear: st-sw.filter(w => w.to == "roof"), focus: l-focus, label-at: ff-label-at)
    dim((0, 6.9), (0, 7.9), (-1.0, 0), [#n2(1.0)]); dim((0, 7.9), (0, 10.4), (-1.0, 0), [#n2(2.5)]); dim((0, 10.4), (0, 12.9), (-1.0, 0), [#n2(2.5)]); dim((0, 13.6), (3.525, 13.6), (0, 0), [3.525]); dim((3.525, 13.6), (4.75, 13.6), (0, 0), [1.225]); dim((0, 12.9), (0, 19.25), (-1.0, 0), [#n2(19.25 - 12.9)])
    dim((4.75, 18.9), (8.45, 18.9), (0, 0), [#n2(3.7) m · the loggia (R-7)]); dim((4.25, 20.9), (8.95, 20.9), (0, 0), [#n2(4.7) m · the south court (R-11)]); dim((4.75, 16.65), (4.75, 19.25), (-0.5, 0), [#n2(2.6)])
    scale-bar((5.6, 23.3), m: 2)   // R-3: in the open south court (it lay across the south-west room)
  }),
  [
    #en[
      *The owner's suite* #n2(suite-area) m² on the west band x 0–4.75 (R-7), the private end of the floor, entered only from the *hall's south end* (the door on y 7.9, x 3.63–4.63); *R-8 / R-9 (owner):* the bath and the dressing to x 3.525, the same size, their walls on the beams B12 (y 7.9), B13 (y 10.4), B-Z (x 3.525) and B-X (y 12.9):

      *Passage* x 3.525–4.75 × y 7.9–12.9 (*R-9: 1.225 on axes, 1.00 clear: SMALLER than before R-8*; its two end doors are normal hinged doors, 1.00 openings = *0.85 m clear: E-05 PASS*; R-8: 0.825, FAIL), from the hall's south end to the bedroom. *Bath* #wd(ff-rooms, "Suite bath") m (*R-9:* x 0–3.525 × y 7.9–10.4, 3.30 × 2.30 clear, *the same size as the dressing*), its door 0.80 from the passage; the tub 1.70 and the shower on its north wall, the WC on the west wall by the kept stack, the basins on the south wall; over the GF powder room and, for #g4.f1(g4.sb.dry) m², the office's north end and the riwaq: *full waterproofing + a leak-safe floor* (sheet 25); a small west window. *Linen store* 2.53 × 0.80 clear north of the bath (y 6.9–7.9), its door 0.80 off the hall. *Dressing* #ffa("Suite dressing") m² south of it, next to the bedroom (y 10.4–12.9, 3.30 × 2.30 clear), open to the passage; wardrobes on its north and south walls with a 1.10 aisle, the make-up table under the west window. *Bedroom* #wd(ff-rooms, "Suite bedroom") m (#ffa("Suite bedroom") m², y 12.9–19.25): its east wall on x 4.75 (R-7) with a window onto the double-height void (y 13.5–16.2), its *door into the loggia* (FF-5, y 17.4–18.3) and a small window beside it; small west windows (the afternoon sun); the king bed on the north wall, a sitting corner south-west.

      *The loggia* #wd(ff-rooms, "Loggia (covered terrace)") m (#ffa("Loggia (covered terrace)") m²) over the back liwan (its slab +3.6 on the upstand edge beam B3′): a covered terrace between the owner's bedroom (its west door, x 4.75) and the family living (its east door, x 8.45); glazed folding doors to the double-height void on its north side; its south side open onto the *south court* (FF-22).

      *Over the men's majlis* (FF-22; R-3, 8 Dec 2026): the *free room* #wd(ff-rooms, "Free room") m (#ffa("Free room") m², x 0–4.25 × y 19.25–24, R-11) south of the owner's bedroom, its door 1.00 on its east wall (x 4.25, y 19.5–20.5) from the court right beside the bedroom's loggia door, windows west and south; the *gym* (R-3: the east room, the bigger one) #wd(ff-rooms, "Gym") m (#ffa("Gym") m², x 8.95–14.3) south of the family living, its door 1.00 on its west wall (x 8.95) from the court right beside the living's loggia door, windows east and south, its west wall on the beam B-U over the open majlis (the free room's east wall on B19); the slab under BOTH rooms for the gym load (≈ 5 kN/m², extra reinforcement): either room can take the gym (*R-6, owner:* the majlis roof 0.35 deep, no drop beam in the majlis; the gym: 5 kN/m² + equipment loads + impact, a 15–20 mm rubber / acoustic floating floor, heavy equipment over the wall / beam lines: the structural engineer confirms); the *south court* #ffa("South court (open to the sky)") m² (x 4.25–8.95, R-11: 4.70 wide) between them, OPEN TO THE SKY south of the loggia, which keeps its open south side (the winter sun still reaches it): a roof terrace over the men's majlis with waterproofing, falls to drains and a parapet / railing on its south edge (y 24.25, R-1); an optional light pergola over the strip from the loggia to the two doors (dashed on the study).

    ]
    #ar[
      #ah[جناح المالك · #n2(suite-area) م²]
      على الشريط الغربي x 0–4.75 (R-7)، يُدخل من طرف الصالة الجنوبي فقط؛ R-9: الممر x 3.525–4.75 (1.225 م على المحاور، بابان 0.85 م صافي) من طرف الصالة الجنوبي إلى غرفة النوم، والحمام #wd(ff-rooms, "Suite bath") م (x 0–3.525 × y 7.9–10.4، 3.30 × 2.30 صافية، فوق مغاسل العائلة وجزء من المكتب والرواق: عزل مائي كامل) بباب من الممر، ومخزن بياضات شمال الحمام يفتح على الصالة، وغرفة الملابس بالمقاس نفسه جنوبه بجوار غرفة النوم مفتوحة على الممر، ثم غرفة النوم #wd(ff-rooms, "Suite bedroom") م (جدارها الشرقي x 4.75 بنافذة على الفراغ وبابها إلى اللوجيا ونافذة صغيرة بجانبه؛ نوافذ غربية صغيرة).
      #ah[اللوجيا]
      #wd(ff-rooms, "Loggia (covered terrace)") م فوق الليوان الخلفي بين غرفة نوم المالك (بابها الغربي) وجلسة العائلة (بابها الشرقي)، بأبواب زجاجية قابلة للطي نحو الفراغ المزدوج شمالًا، ومفتوحة جنوبًا على الفناء الجنوبي (FF-22).
      #ah[فوق مجلس الرجال (FF-22)]
      الغرفة الحرة #wd(ff-rooms, "Free room") م (#ffa("Free room") م²، x 0–4.25 × y 19.25–24) جنوب غرفة نوم المالك، بابها 0.90 على جدارها الشرقي من الفناء بجانب باب اللوجيا، نوافذها غربًا وجنوبًا؛ والنادي (R-3) #wd(ff-rooms, "Gym") م (#ffa("Gym") م²، x 8.95–14.3) جنوب جلسة العائلة، بابه 0.90 على جداره الغربي من الفناء بجانب باب اللوجيا، نوافذه شرقًا وجنوبًا، جداره الغربي على الجسر B-U (وجدار الغرفة الحرة الشرقي على B19)؛ البلاطة تحت الغرفتين لحمل النادي ≈ 5 كن/م²؛ والفناء الجنوبي #ffa("South court (open to the sky)") م² (x 4.25–8.95) بينهما مفتوح للسماء جنوب اللوجيا (تبقى مفتوحة من جنوبها وتصلها شمس الشتاء): سطح فوق مجلس الرجال بعزل وميول إلى المصارف وسور على حافته الجنوبية (y 24.25)، وبرجولة خفيفة اختيارية من اللوجيا إلى البابين (متقطعة في الدراسة).

    ]
  ],
)

// ===================================================================================== SHEET 06 · ground-floor blocks
#pagebreak()
#sheet-head([Ground floor / the west wash block and the east service block], [Room studies studies/guest_wing.typ and studies/east_wing.typ | doors, fixtures and walls as studied])
#let in-west(P) = { let (x0, y0, x1, y1) = bbox(P); x1 <= 2.75 + 1e-6 and y0 >= 6.9 - 1e-6 }   // R-3: from the family powder room's north wall y 6.9 (the lift's wall) · R-2: from the hospitality kitchen's north wall y 6.9 (R-1: y 8.9)
#let in-east(P) = { let (x0, y0, x1, y1) = bbox(P); x0 >= 8.95 - 1e-6 and y1 <= 13.0 + 1e-6 }
#let blk(test) = (
  rooms: gf-rooms.filter(r => test(r.P)), doors: gf-doors.filter(d => test((d.a, d.b))), windows: gf-windows.filter(w => test(w)),
  furniture: gf-furniture.filter(f => test(((f.at(0), f.at(1)), (f.at(2), f.at(3))))))
#let wb = blk(in-west)
#let eb = blk(in-east)
#grid(columns: (auto, auto, 1fr), column-gutter: 18pt,
  cetz.canvas(length: 1.19cm, {   // R-2: the west block is 2 m longer (from y 6.9): drawn a little smaller so the sheet keeps its page
    import cetz.draw: *
    draw-floor(wb.rooms, gf-walls, wb.doors, wb.windows, wb.furniture, lsize: 7.5pt, label-at: gf-label-at)
    for (a, b) in (((0.0, 8.5), (0.15, 8.5)), ((1.05, 8.5), (1.85, 8.5)), ((1.8, 8.5), (1.8, 9.9))) { line(..cut(a, b, half: 0.05).map(q), close: true, fill: dark, stroke: none) }   // R-4b · R-3: the powder room's small WC compartment (100 mm partitions)
    let (x0, y0, x1, y1) = bbox(wb.rooms.map(r => r.P).join())
    dim((x0, y0), (x0, y1), (-0.6, 0), [#n2(y1 - y0) m])
    dim((x0, y0), (x1, y0), (0, -0.5), [#n2(x1 - x0) m])
    scale-bar((0, y1 + 0.8), m: 2)
  }),
  cetz.canvas(length: 1.35cm, {
    import cetz.draw: *
    draw-floor(eb.rooms, gf-walls, eb.doors, eb.windows, eb.furniture, lsize: 7.5pt)
    let (x0, y0, x1, y1) = bbox(eb.rooms.map(r => r.P).join())
    dim((x0, y1), (x1, y1), (0, 0.5), [#n3(x1 - x0) m])
    scale-bar((x0, y1 + 0.9), m: 2)
  }),
  [
    #let (wx0, wy0, wx1, wy1) = bbox(wb.rooms.map(r => r.P).join())
    #en[
      *West wash block* (#n2(wx1 - wx0) × #n2(wy1 - wy0) m): one strip of wet rooms on one drain run. Family side (R-4b, 9 Dec 2026): the family powder room #wd(gf-rooms, "Family powder room (WC · 2 basins)") m (≈ 2.53 × 2.80 clear) right south of the lift, open to the riwaq (a 1.35 m opening, no door, no screen): two basins in one counter on the north (lift) wall, the WC compartment in the south-west corner (≈ 1.63 × 1.25 clear; *R-6: a normal hinged door, a 0.80 leaf in a #dw((0.15, 8.5)) m opening, opening OUT into the powder room* at the west end of its north partition, the open leaf on the west wall; the pan is never seen from the riwaq) on the y 9.9 wall under the suite bath; the *office* #wd(gf-rooms, "Office") m (#clear-wd(gf-rooms, gf-walls, "Office") m clear), one room; *R-16 (30 Dec 2026, owner): ONE door*, #dw((0.2, 16.6)) m from the serving passage (visitors come from the guest side, the family through serving door 1); the door from the riwaq is removed: that wall is solid, free for full-length bookshelves; the hospitality kitchen is removed.

      The *serving passage* #wd(gf-rooms, "Serving passage (2 doors)") m (#clear-wd(gf-rooms, gf-walls, "Serving passage (2 doors)") m clear) is the family / guest link for serving: door 1 (#dw((2.75, 16.75)) m) from the riwaq and door 2 (#dw((0.1, 18.0)) m) from the guest side are never open together and both lock from the family side; R-3: the office's guest door opens off it (the office's riwaq door locks from the family side).

      *R-1 (6 Dec 2026): the two lines south, the guest passage wider.* The serving passage's north wall y 16.1 → 16.6 (door 1 0.5 south) and the whole serving / guest line y 17.8 → 18.0 from x 0 to x 4.25; the guest passage's east wall x 1.25 → 1.5 (#clear-wd(gf-rooms, gf-walls, "Guest passage") m clear). *The guest WC one rectangle* x 1.5–4.25 × y 18.0–19.25 (#clear-wd(gf-rooms, gf-walls, "Guest WC") m clear); the basins room x 1.5–2.75 × y 19.25–21.4 with its 3-tap trough on its SOUTH wall (1.05 m), so the WC's door has a clear landing 1.5 m deep; the riwaq ends at y 18.0, its decorative tree at its end. Guest side (owner, 11 Nov 2026): the guest WC with its 0.90 door from the basins room, back on its south wall as before the redraw (inside only the WC and a shower mixer on the wall: no shower zone, no floor marking), and next to it the basins room with the 3-tap trough on its south wall, open to the guest passage through a 1.8 m opening; the guest passage and the foyer with a #dw((0, 21.5)) m double door and a #dw((2.75, 22.15)) m opening into the men's majlis (a bent entry, partial).

      *East service block (R-4b):* the *maid room's* door north on her west wall (y 6.2–7.0), her wardrobe beside it, a single bed 1.0 × 2.0 across the south end (the room 2.10 × 3.10 clear, unchanged); the *kitchen's* door to the dining by the east wall (x 12.95–14.05), its south wall continuous for counters. Kitchen #wd(gf-rooms, "Kitchen") m on the courtyard lines (no island, door to the dining only); the sink under its courtyard window (y 7.3–8.9, V8.0) with the dishwasher south of it, the outdoor TV on the other face of the wall further south; *V11-idea · NE corner out, 23 Nov 2026: the north-east corner (the maid room, the maid bath and the laundry) is outside the ground floor: open ground 21.83 m² on axes under the first floor, which stands on the corner columns (the slab's underside insulated); the kitchen's north wall and the women's majlis east wall are outside walls; the kitchen's open entrance on y 6.5 is a closed 0.90 door to the open ground.* *The malqaf (V10.0, L5)* is no longer in this block: its core stands at the courtyard's north-west corner (the breeze outlet in the first arch, the filtered supply fan in the foot chamber, the head 1.6 × 2.4 on the roof).
    ]
    #ar[
      #ah[كتلة المغاسل الغربية]
      خط واحد من الغرف الرطبة على خط صرف واحد. جهة العائلة (R-4b): مغاسل العائلة جنوب المصعد مفتوحة على الرواق (مغسلتان على جدار المصعد شمالًا، وحجرة مرحاض في الركن الجنوبي الغربي بباب مفصلي شمالي ضلفته 0.80 يفتح للخارج (R-6)، على جدار y 9.9)، ثم المكتب #wd(gf-rooms, "Office") م غرفة واحدة ببابين (من الرواق ومن ممر التقديم للزوار)؛ أُلغي مطبخ الضيافة.
      #ah[ممر التقديم]
      #wd(gf-rooms, "Serving passage (2 doors)") م (#clear-wd(gf-rooms, gf-walls, "Serving passage (2 doors)") م صافي) هو صلة التقديم بين العائلة والضيوف (وباب المكتب للزوار يفتح عليه، R-3): الباب 1 (#dw((2.75, 16.75)) م) من الرواق والباب 2 (#dw((0.1, 18.0)) م) من جهة الضيوف لا يفتحان معا ويقفلان من جهة العائلة.
      #ah[جهة الضيوف]
      دورة الضيوف بابها من غرفة المغاسل كما كان (قرار المالك 11 نوفمبر 2026؛ داخلها المرحاض وخلاط دش على الجدار فقط، بلا منطقة دش)، وبجوارها غرفة المغاسل بحوض بثلاثة صنابير على جدارها الجنوبي مفتوحة على الممر بفتحة 1.8 م (R-1: الخطان على y 16.6 وy 18.0، وممر الضيوف #clear-wd(gf-rooms, gf-walls, "Guest passage") م صافية، ودورة الضيوف x 1.5–4.25)، وممر الضيوف، والبهو بباب مزدوج #dw((0, 21.5)) م وفتحة #dw((2.75, 22.15)) م إلى المجلس (مدخل منكسر جزئي).
      #ah[الكتلة الشرقية]
      R-4b: باب غرفة الخادمة شمالًا على جدارها الغربي (y 6.2–7.0) والدولاب بجانبه وسرير مفرد جنوبًا؛ وباب المطبخ إلى الطعام عند الجدار الشرقي (x 12.95–14.05) وجداره الجنوبي كله خزائن. المطبخ #wd(gf-rooms, "Kitchen") م على خطوط الفناء بلا جزيرة وبابه إلى الطعام فقط، والحوض تحت نافذته على الفناء (y 7.3–8.9) وغسالة الصحون جنوبه؛ وفكرة 23 نوفمبر 2026: الركن الشمالي الشرقي (غرفة الخادمة وحمامها والغسيل) خارج الدور الأرضي: أرض مكشوفة 21.83 م² تحت الدور الأول القائم على أعمدة الركن، وجدار المطبخ الشمالي وجدار مجلس النساء الشرقي جداران خارجيان، ومدخل المطبخ على y 6.5 باب مغلق 0.90 م؛ والملقف (V10.0) انتقل إلى الركن الشمالي الغربي للفناء: غرفة قاعدته داخل الممر المسقوف، وفتحة النسيم في أول قوس من الرواق مقابل الجلسة، ورأسه 1.6 × 2.4 م فوق السطح.
    ]
  ],
)

// ===================================================================================== SHEET 07 · sections (S-3, 23 Dec 2026: redrawn for the idea from studies/g7_roof.typ; V11's sections stay in studies/sections.typ and design_ff.typ)
#pagebreak()
#sheet-head([Sections / the courtyard, the projection, the roofline], [S-3 (23 Dec 2026): the two sections REDRAWN FOR THE IDEA (studies/g7\_roof.typ) | schematic, levels to confirm: GF ±0.00 · FF +#rfi.f2(rfi.ff) · roof +#rfi.f2(rfi.roof) · attic #rfi.lv(rfi.attic-top) | the fin columns 0.30 × 0.72 (amber; R-10: proud to the roof) under the 0.50 m projection | the windows from the idea's schedule (heights assumed by type)])
#grid(columns: (1.5fr, 1fr), column-gutter: 18pt,
  [
    #text(10pt, weight: "bold", fill: accent)[A–A · north–south on the courtyard's axis (x ≈ 6.6), looking east]
    #rfi.sec-ns(length: 0.62cm)
    #v(4pt)
    #text(10pt, weight: "bold", fill: accent)[B–B · east–west through the courtyard (y ≈ 10.5), looking north]
    #rfi.sec-ew(length: 0.72cm)
  ],
  [
    #en[
      *A–A:* the women's majlis, the covered north liwan, the courtyard open to the sky (5.10 m of sky, y 7.9–13.0), the double-height living behind one glazed face (y 13.0, R-16: fixed screen, black spandrel, three tall windows), the back liwan under the loggia, the men's majlis under the south court (a first-floor terrace, open). Above: bedroom 3, the kids' room, the north gallery; the roof's two attic walls (#rfi.lv(rfi.attic-top)) and the south frame (#rfi.lv(rfi.south-top)). The sight line from the north boundary (#n2(rfi.D-north) m) passes #calc.round(-rfi.attic-peek * 1000) mm over the attic's coping: hidden.

      *B–B:* the first floor stands 0.50 m inside the ground floor's courtyard walls on both sides (x 4.75 / 8.45), on edge beams between the fin columns: #n2(rfi.fin-clear) m between the fins (R-10: 0.72 m out, pilasters proud to the roof), #n2(8.45 - 4.75) m of sky on axes; a drip groove at each soffit edge; the roof's edge with a 0.35 kerb and a rail to 1.10 m. Beyond: the north gallery's windows, the malqaf head (#rfi.lv(rfi.tower-top)), the tank.

      *R-15 (owner): the upper part of the living's north wall is decided: solid, with three tall windows (+3.75 … +6.75).* *Open (reported, not changed):* the suite passage's wall onto the courtyard has no window. The older V11 sections and the clerestory light check stay in design\_ff.typ as history: the idea has no clerestory (group 5, L-01).
    ]
    #ar[
      #ah[المقطعان]
      A–A شمال–جنوب على محور الفناء: مجلس النساء، الليوان الشمالي المسقوف، الفناء المفتوح للسماء، الصالة بارتفاعين خلف أبوابها الزجاجية وفوقها جدار مصمت بثلاث نوافذ طولية (R-15)، الليوان الخلفي تحت اللوجيا، ومجلس الرجال تحت الفناء الجنوبي (سطح الدور الأول). خط النظر من الحد الشمالي يمر فوق حاجز السطح فلا يُرى.
      B–B شرق–غرب عبر الفناء: الدور الأول بارز 0.50 م إلى الداخل من الجهتين على أعمدة زعنفية وجسور حافة، مع مجرى تنقيط عند حافة كل بطنية، وحاجز 1.10 م حول فتحة السطح.
      #ah[مفتوح]
      R-15: الجزء العلوي من جدار الصالة الشمالي جدار مصمت بثلاث نوافذ طولية. جدار ممر الجناح على الفناء بلا نافذة.
    ]
  ],
)

// ===================================================================================== SHEET 08 · area schedules
#pagebreak()
#sheet-head([Areas / room schedules], [Axes = wall centre lines | clear = inside the walls as drawn (250 mm outer, 200 mm inner, 100 mm partitions, the steel windows on the courtyard edges), furniture and thresholds not deducted])
#let sched(rooms, spec) = table(columns: (auto, 1fr, auto, auto, auto), stroke: none, inset: 2.8pt, fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f1efe8") },
  ..([No.], [Space], [Axis size], [Axis area], [≈ Clear]).map(c => text(8pt, weight: "bold", fill: accent, c)),
  ..rooms.map(r => {
    let (x0, y0, x1, y1) = bbox(r.P)
    (text(8pt)[#r.id], text(8pt)[#r.name], text(8pt)[#if is-rect(r.P) [#n2(x1 - x0) × #n2(y1 - y0) m] else [polygon]], text(8pt)[#n2(area(r.P)) m²], text(8pt)[#if r.kind in ("open", "court") [–] else [#n2(area(clear-poly(r, spec))) m²]])
  }).flatten())
#grid(columns: (1fr, 1fr), column-gutter: 18pt,
  [#text(12pt, weight: "bold")[Ground floor] #sched(gf-rooms.filter(r => r.id != ""), gf-walls)
    #v(3pt)
    #text(6.8pt, fill: soft)[The owner's review, 10 Nov 2026: R-4b (9 Dec 2026): under the stair ONE utility + storage room (in the stair's footprint, not a schedule row): the electrical panel on its west wall, one empty conduit from the roof and a reserved wall space beside it; the rest storage; no batteries, inverter, manifold or heater; one door from the riwaq side. The family powder room right south of the lift (≈ 2.53 × 2.80 clear): two basins in one counter on the lift wall, a WC compartment (≈ 1.63 × 1.25 clear since R-5, a sliding door 0.80) with only the WC and a hand basin; the office one room with two doors (≈ 2.53 × 6.50 clear); the hospitality kitchen removed (R-3). A main valve set in each wet room; the house's main valve on the west wall. G17 1.5 × 1.9 with only the WC and a shower mixer on the wall, its door from the basins room (11 Nov 2026); G18 1.5 × 2.0 next to it, the three basins in one straight row behind a 1.8 m opening. *The maid's wing, layout D (`studies/maid_wing.typ`, adopted):* G07 the laundry across the whole width (y 4.7–6.5, 1.8 m deep since 11 Nov 2026: its kitchen wall on the structural line y 6.5, no jog with the majlis wall; the machines on the kitchen wall, the table on the majlis wall), G05 the maid bath east of the maid room under the step's wall (2.036 × 1.5 on axes, 1.86 × 1.28 clear), G06 the maid room a clean rectangle 2.325 × 4.7 (2.13 × 4.48 clear, ≥ 2.10 wide, V6.4); G21 the store removed. *17 Nov 2026:* the slanted cut wall replaced by one orthogonal step at x 11.275 / y 3.2 and the house 1.3 m further south (`studies/step_corner.typ` option 6): F11 bedroom 1 16.39 m² clear with its bath F20 and the suite's closet untouched. The malqaf chamber (#n2(area(tower-csv)) m² on axes) is not a room.]],
  [#text(12pt, weight: "bold")[First floor] #sched(ff-rooms.filter(r => r.id != ""), ff-walls)
    #v(3pt)
    #text(6.8pt, fill: soft)[*The east wing, 14 Nov 2026 (M3 adopted with the owner's adjustments, `studies/east_wing_ff.typ` page 7):* F20 bedroom 1's own compact bath (1.811 × 2.40 on axes, ≈ 1.6 × 2.2 clear) in the corner x 11.5–13.311 × y 5.6–8.0, half from F11's entry strip and half from the suite's old WC closet; F11 keeps its shape otherwise, its door on the link's east wall, two built-in wardrobes (1.15 × 0.60 and 2.40 × 0.60 clear). F17 the suite's WC closet re-made 1.2 × 1.5 on axes (1.0 × 1.3 clear) on the shared wall; F16 the suite bath 3.011 × 2.45 (shower north, basins east, tub south). F15, F18, F20 unchanged. *The west band, 15 Nov 2026 (twins, `studies/west_wing_ff.typ` adopted as drawn):* F05 bedroom 2 and F07 bedroom 3 each with an entry strip (2.55 clear wide; F05's beside the shaft, F07's taken from the gym) and an equal main room (4.03 × 3.5 clear, 14.44 m²); F04 / F06 the bath pair back to back at y 14.13–15.53 on one stack into the GF powder room's WC compartment; F13 the gym without the strip and the nib (a pocket for the dumbbell rack), its door from the court; F01 the gallery to y 20.55 with a glass door onto the court.]
    #v(3pt)
    #grid(columns: (1fr, 1fr), column-gutter: 8pt, row-gutter: 8pt,
      kpi[#n2(footprint) m²][outside footprint, incl. courtyard], kpi[#n2(area(court-r.P)) m²][courtyard on axes (#court-clear clear)],
      kpi[#n2(gf-area) m²][ground floor rooms (axes)], kpi[#n2(ff-area) m²][first floor rooms (axes), + suite court #n2(area(ff-rooms.find(r => r.kind == "open").P)) m²],
    )
  ],
)

// ===================================================================================== SHEET 09 · decisions log
#pagebreak()
#sheet-head([Decisions log], [One line per key decision with its reason | from data/decisions.csv | the version is the one in which the decision was made])
#let decisions = csv("data/decisions.csv", row-type: dictionary)
#{ set par(leading: 0.28em) }
#show table: set par(leading: 0.28em)   // V9.0: tighter lines so the 12 sheets hold every decision
#table(columns: (auto, auto, 1.3fr, 1fr, 1.15fr), stroke: none, inset: 0.4pt, fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f1efe8") },
  ..([Ver.], [Topic], [Decision], [Reason], align(right, text(lang: "ar", dir: rtl)[القرار والسبب])).map(c => text(8.5pt, weight: "bold", fill: accent, c)),
  ..decisions.map(d => (text(3.4pt)[#d.version], text(3.4pt, weight: "bold")[#d.topic], text(3.4pt)[#fill-in(d.decision)], text(3.4pt)[#fill-in(d.reason)], align(right, text(3.75pt, lang: "ar", dir: rtl)[#fill-in(d.ar)]))).flatten())   // R-16 (30 Dec 2026): 3.5 / 3.85 pt → 3.4 / 3.75 pt (one more row: the R-16 entry) · R-12 (24 Dec 2026): 3.7 / 4.1 pt → 3.5 / 3.85 pt (the 24 marked rows are longer; the log stays on one sheet) · R-8: 3.8 / 4.2 pt → 3.7 / 4.1 pt (the R-8 entry: the log must stay on one sheet)   // R-6 (21 Dec 2026): 3.8 / 4.2 pt so the sheet still holds the rows with the R-6 records · 17 Nov 2026: 3.9 / 4.3 pt, inset 0.4 so the 12 sheets hold the 71 rows (3 Nov 2026: 4.0 / 4.4 pt for 57)

// ===================================================================================== SHEET 10 · open items
#pagebreak()
#sheet-head([Open items / for the owner and the engineers], [From data/open_items.csv (the same list as docs/OPEN_LIST.md) | orange = the edge beam and its columns (V11's record; FF-2: gone), red = the acoustic wall gym ↔ bedroom 3 | the roof ladder in the suite court])
#let items = csv("data/open_items.csv", row-type: dictionary)
#let item-no(key) = items.position(o => o.key == key) + 1
#grid(columns: (auto, 1fr), column-gutter: 18pt,
  cetz.canvas(length: 0.55cm, {
    import cetz.draw: *
    draw-floor(ff-rooms, ff-walls, (), (), (), labels: false, mini: true)
    line(q((sec.pj-edge, 13.0)), q((sec.pj-edge, 16.65)), stroke: (paint: orange, thickness: 1.6pt, dash: "dashed"))   // step 7
    for c in sec.columns { rect(q((c.at(0) - 0.25, c.at(1) - 0.25)), q((c.at(0) + 0.25, c.at(1) + 0.25)), fill: orange, stroke: none) }
    // FF-4: the gym ↔ bedroom 3 acoustic wall of V11 is gone (the men's majlis roof is not buildable for now)
    line(q((sec.m-line, -0.5)), q((sec.m-line, gy1 + 0.5)), stroke: (paint: rgb("#b5452f"), thickness: 0.8pt, dash: "dash-dotted"))
    content(q((sec.m-line - 0.25, 6.0)), angle: 90deg, text(7pt, fill: rgb("#b5452f"))[M line · #n3(shift.at(0) - sec.outer-half) m])
    let tag(p, key) = { circle(q(p), radius: 0.6, fill: white, stroke: 0.9pt + accent); content(q(p), text(8pt, weight: "bold", fill: accent)[#item-no(key)]) }
    tag((6.9, 10.0), "edge beam and columns"); tag((7.1, 22.6), "men's majlis"); tag((7.1, 24.9), "suite court south side")
    tag((6.6, 3.0), "off ground-floor lines"); tag((14.3, 7.0), "east-wall stack"); tag((7.3, 19.9), "clerestory privacy"); tag((2.1, 18.6), "acoustic wall"); tag((3.6, 21.3), "roof ladder"); tag((1.1, 1.1), "lift shaft size"); tag((9.8, 2.2), "main ventilation system")
  }),
  table(columns: (auto, auto, 1.1fr, 1fr, 1fr), stroke: none, inset: 2.1pt, fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f1efe8") },
    ..([No.], [For], [Item], [Action], align(right, text(lang: "ar", dir: rtl)[البند])).map(c => text(8.5pt, weight: "bold", fill: accent, c)),
    ..items.enumerate().map(((i, o)) => (text(6.6pt, weight: "bold")[#(i + 1)], text(6.6pt)[#o.group], text(6.6pt)[#fill-in(o.item)], text(6.6pt)[#fill-in(o.action)], align(right, text(7.0pt, lang: "ar", dir: rtl)[#fill-in(o.ar)]))).flatten()),   // V10.0: 22 items
)

// ===================================================================================== SHEET 11 · roof plan (S-3, 23 Dec 2026: the idea's roof from studies/g7_roof.typ; V11's roof stays in studies/roof.typ)
#pagebreak()
#sheet-head([Roof plan / services only, the hatch and the ladder, the attic, the zones], [*R-11 (24 Dec 2026, owner): Z8, an openable roof light 1.20 × 1.20 m over the kids' room (kerb 0.30, flashing, insect screen, solar-control glass, a blind); the south court 4.70 wide: the wing roofs end at x 4.25 / 8.95.* S-3 (23 Dec 2026): REDRAWN FOR THE IDEA (studies/g7\_roof.typ) on the owner's decisions: a steel ladder + a roof hatch (maintenance only, no stair room), the roof for services only, the south court a first-floor terrace | every position proposed | V11's roof: studies/roof.typ])
#grid(columns: (auto, 1fr), column-gutter: 18pt,
  rfi.plan(length: 0.84cm),
  [
    #en[
      *Access:* a fixed *steel ladder under a roof hatch* in the first-floor hall's north end, the dead-end pocket beside the stair's arrival: #n2(rfi.lad-climb) m climb, #rfi.lad.n rungs, behind a locked panel; the hatch #n2(rfi.hatch.at(2) - rfi.hatch.at(0)) × #n2(rfi.hatch.at(3) - rfi.hatch.at(1)) m clear on a #n2(rfi.kerb-h) m kerb opens INSIDE the attic, #n2(rfi.hatch-edge.north) / #n2(rfi.hatch-edge.west) m from the roof's edges. The route is the family stair only (V11: an outside ladder in the suite's court). The lift stops at the first floor (#n2(rfi.lift-avail) m headroom).

      *Roofline (V11's, unchanged):* the main cornice #n2(rfi.cornice.h) × #n2(rfi.cornice.proj) m at #rfi.lv(rfi.cornice.z0) all round with a drip; on the north block the coping #rfi.lv(rfi.coping-top) and the *attic screen* #n2(rfi.attic-vis) m above the finish (#rfi.lv(rfi.attic-top)) set back #n2(rfi.setback) m: it is the guard of the service roof; the south wing a parapet #n2(rfi.parapet-vis) m (#rfi.lv(rfi.south-top)), its two roofs NO-GO roofs with nothing on them; a 1.10 m guard round the courtyard's hole. Above the attic only the *malqaf head* (#rfi.lv(rfi.tower-top)) with its cooler.

      *Drainage:* falls 1.5 % away from the hole and the hatch; #rfi.outlets.len() outlets (one per #rfi.r1(rfi.per-outlet) m²); the 1.0 m strip is the box gutter; drip edges at the cornice, the hole's coping and the projection's soffit. *Checks:* #rfi.n-pass of V11's #rfi.checks.len() pass, #rfi.n-fail fail, #rfi.n-na not applicable (PV); sheet 27.
    ]
    #rfi.zone-table(size: 7.6pt)
    #ar[
      #ah[السطح]
      السطح للخدمات فقط: وحدات التكييف فوق جلسة العائلة، الخزان والسخان فوق حمام الجناح، ورأس الملقف مع مبرّده. الصعود بسلّم حديدي ثابت تحت فتحة سطح في نهاية صالة الدور الأول الشمالية بجانب وصول الدرج، خلف لوح مقفل، وتفتح الفتحة داخل حاجز السطح. خط السطح كما في V11: كورنيش رئيسي وحاجز مرتد 1.0 م بارتفاع #n2(rfi.attic-vis) م، ودروة 0.70 م على الجناح الجنوبي بلا معدات. الميول 1.5٪ بعيدًا عن فتحة الفناء، و#rfi.outlets.len() مصرفًا.
    ]
  ],
)

// ===================================================================================== SHEET 12 · elevations (S-3, 23 Dec 2026: the idea's elevations from studies/g7_roof.typ)
#pagebreak()
#sheet-head([Elevations / the four fronts and the courtyard's four sides], [*R-11 (24 Dec 2026, owner): the south elevation with the 4.70 m south court and the men's majlis's high window 4.00 m long.* S-3 (23 Dec 2026): DRAWN FOR THE IDEA in V11's language (studies/g7\_roof.typ): light sand render, the plinth, the band, the main cornice, the attic set back, the low parapet on the south wing, black steel divided windows, the malqaf head | windows from data/windows\_idea.csv (heights assumed by type) | detail design later])
#grid(columns: (auto, auto), column-gutter: 22pt, row-gutter: 8pt,
  rfi.elev("N", length: 0.66cm), rfi.elev("S", length: 0.66cm),
  rfi.elev("E", length: 0.56cm), rfi.elev("W", length: 0.56cm),
)
#v(4pt)
#grid(columns: (auto, 1fr), column-gutter: 16pt,
  grid(columns: (auto, auto, auto, auto), column-gutter: 12pt, align: bottom, rfi.court-elev("E", length: 0.44cm), rfi.court-elev("W", length: 0.44cm), rfi.court-elev("S", length: 0.44cm), rfi.court-elev("N", length: 0.44cm)),
  [
    #en[
      *New against V11:* the east wall is one straight plane on x 14.3 from the step southwards; the north front is 1.0 m further north with the step 5.30 m behind it; the south front has the open first-floor court between the free room and the gym. *Sight lines:* from the north boundary (#n2(rfi.D-north) m) the attic is hidden (#calc.round(-rfi.attic-peek * 1000) mm under the line); the equipment is below the attic's coping from every distance; the malqaf head is hidden over the main north front and seen above the step from the north-east.

      *Courtyard:* the six fins (R-10: 0.72 m out, pilasters to the kerb's coping) and the 0.50 m projection. *Found (not changed):* the suite passage's wall is blank on the courtyard's west side. *R-16:* one glazed face on y 13.0: fixed screen, black spandrel, the three tall windows (R-15). *R-14:* no W-G15.
    ]
    #ar[
      #ah[الواجهات]
      الواجهات الأربع وواجهات الفناء الداخلية الأربع بلغة V11 نفسها: لياسة ودهان بلون رملي فاتح، كورنيش رئيسي، حاجز سطح مرتد، نوافذ حديد أسود مقسمة، ورأس الملقف. من الحد الشمالي لا يُرى حاجز السطح ولا المعدات. ملاحظة دون تغيير: جدار ممر الجناح على الفناء بلا نافذة. R-15: فوق أبواب الصالة الزجاجية جدار مصمت بثلاث نوافذ طولية.
    ]
  ],
)

// ===================================================================================== SHEET 13 · the first floor's buildable area (FF-3, 1 Dec 2026)
#pagebreak()
#sheet-head([First floor / buildable area], [studies/ff_buildable.typ (V11-idea · FF-3, 1 Dec 2026) | NO rooms, NO walls: only areas | the first floor stands ONLY on the ground floor's roofed area (FF-2) | hatched = buildable; the shafts, the courtyard, the double-height void and the south court over the men's majlis (FF-22) are not | the stair and the lift as outlines | areas on axes, wall centre lines])
#grid(columns: (auto, 1fr), column-gutter: 18pt,
  bl.plan(length: 0.78cm),
  [
    #en[
      *Buildable (hatched):* everything under the ground floor's outline (0, −1) → (10.775, −1) → (10.775, 4.3) → (14.3, 4.3) → (14.3, 24.25) → (0, 24.25) (N-1: the north wall at y −1.0; N-2: the step wall y 4.30; R-1: the south wall y 24.25) except the areas below: the north band to y 7.9 (the north liwan's roof included), the west band x 0–4.25 and the east band x 8.95–14.3 down to the south wall y 24.25 (FF-22: the gym and the office over the men's majlis), and the south liwan's roof x 4.25–8.95 × y 16.65–19.25.

      *Not buildable:* the *malqaf shaft* (1.4 × 1.0 over its chamber) and the *west service shaft* (1.5 × 1.2); the *courtyard open to the sky* (x 4.25–8.95 × y 7.9–13); the *double-height void* (y 13–16.65, to the south liwan's edge beam B3′); and the *south court* over the men's majlis x 4.25–8.95 × y 19.25–24, open to the sky (FF-22: the band is buildable either side of it: the gym west, the office east).

      *Clear widths* (outside wall face → courtyard wall face): the west band #bl.r2(bl.x-court - bl.wall-o - bl.wall-i) m, the east band #bl.r2(14.3 - bl.x-east - bl.wall-o - bl.wall-i) m; the north band #bl.r2(bl.y-north + 1.0 - bl.wall-o - bl.wall-i) m deep (N-1). The stair and the lift (x 0–2.75 × y −1.0–6.9) are outlines only, inside the buildable area. The ground floor, the first-floor plan and the roof are unchanged by this sheet.
    ]
    #table(columns: (1fr, auto), inset: 3.5pt, stroke: 0.4pt + luma(170), fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f1efe8") },
      ..([Area (on axes)], [m²]).map(c => text(8.5pt, weight: "bold", fill: accent, c)),
      ..bl.rows.map(((n, a)) => (text(8pt, n), text(8pt)[#bl.r2(a)])).flatten())
    #ar[
      #ah[الدور الأول: المساحة القابلة للبناء]
      FF-3 (1 ديسمبر 2026): لا غرف ولا جدران، مساحات فقط. الدور الأول يقف على المساحة المسقوفة من الدور الأرضي فقط: كل ما تحت حدود الدور الأرضي قابل للبناء (المظلل: #bl.r2(bl.buildable) م² على المحاور، وسطحا الليوانين الشمالي والجنوبي منه)، ما عدا منور الملقف (#bl.r2(1.4) م²) والشفت الغربي (#bl.r2(1.8) م²) والفناء المفتوح للسماء (#bl.r2(23.97) م²) والفراغ المزدوج الارتفاع (#bl.r2(17.155) م²)، والفناء الجنوبي فوق مجلس الرجال x 4.25–8.95 × y 19.25–24 (#bl.r2(22.325) م²) مفتوح للسماء (FF-22: الشريط قابل للبناء على جانبيه، النادي غربًا والمكتب شرقًا). المجموع #bl.r2(bl.total) م². الدرج والمصعد بخطوطهما فقط. العرض الصافي: الشريط الغربي #bl.r2(bl.x-court - bl.wall-o - bl.wall-i) م، والشرقي #bl.r2(14.3 - bl.x-east - bl.wall-o - bl.wall-i) م، وعمق الشريط الشمالي #bl.r2(bl.y-north - bl.wall-o - bl.wall-i) م.
    ]
  ],
)

// ===================================================================================== SHEET 14 · the study register (Stage 0, 3 Dec 2026)
#pagebreak()
#sheet-head([Study register / what the idea design must pass], [Stage 0 (3 Dec 2026): NO design change · every study, check, verification, validation and A / B comparison of V11 (branches work and archive), with the same criteria and thresholds (data/study_register.csv, studies/register.typ: #reg.rows.len() rows) | REDO = depends on the layout, same criteria · RE-COMPARE = an A / B choice the idea changes · CARRY OVER = independent of the layout, V11's result stands · HISTORY ONLY = built into the site / the design | #reg.n-3d 3D items excluded for now | the space opportunities WITHOUT a projection ranked by gain (data/space_opportunities.csv)])
#grid(columns: (1fr, 1.75fr), column-gutter: 10pt,
  [
    #text(9pt, weight: "bold", fill: accent)[Counts per group × status]
    #v(2pt)
    #reg.counts-table(size: 6.8pt)
    #v(3pt)
    #text(6.3pt)[*Groups:* 1 site & setback · 2 structure · 3 stair / lift / escape · 4 services (plumbing, malqaf, AC, water) · 5 environment (sun, sky, light, sections, climate, courtyard) · 6 rooms (bedroom test, furniture, wet rooms, doors) · 7 roof. *Types:* #reg.n-type("CHECK") checks, #reg.n-type("STUDY") studies, #reg.n-type("A-B COMPARISON") A / B comparisons. *First to redo:* S-02 (the setback: today 0.91 / 0.28 m, below the 0.40 m rule from the wall as built), L-02 (the open liwans against the closed-house principle), E-05 (the 0.70 bath doors against the ≥ 0.85 clear rule), T-01, M-01, E-03.]
  ],
  [
    #text(9pt, weight: "bold", fill: accent)[Space without projection · ranked by gain (m², both floors unless stated)]
    #v(2pt)
    #reg.opps-table(size: 5.2pt)
  ],
)
#v(4pt)
#text(9pt, weight: "bold", fill: accent)[The full register] #text(6.3pt, fill: soft)[(compact: id · name and source · criterion → V11's result · status; what each one checks, its type and the note for the idea: studies/register.typ → output/register.pdf, data/study_register.csv)]
#v(2pt)
#columns(2, gutter: 8pt)[#reg.register-compact(size: 4.4pt)]   // the full columns (what it checks, type, notes): studies/register.typ → output/register.pdf

// ===================================================================================== SHEET 15 · Group 1 · site & setback (3 Dec 2026)
#pagebreak()
#sheet-head([Group 1 · site & setback / V11.0 against the idea], [Re-run after N-1 (the north wall y −1.0), R-1 (6 Dec 2026: the south wall y 24.25: south A #g1.f2(g1.I.south.at(0)) m, was 4.46; the south soakaway 0.45 m south: #g1.f2(g1.soak-s-gap) m from the wall, 1.01 m inside the deed line) and N-2 (the step wall y 4.30: the step corner 1.07 / 0.44 m; the tightest point now the north wall's east end 1.03 / 0.40 m: the set-out test PASSES by 4 mm): the north readings 3.29 / 4.29 m, the car test 0.99 m (studies/g1_site.typ, data/study_register.csv group 1) | the same method and thresholds as V11: the OUTER faces (+0.125) sampled at 5 cm; A = the deed setback line (setout.typ: ≥ 0.50 m spare), B = 2.0 m from the lane wall AS BUILT (the model's lane line − 0.62 m; the owner's rule ≥ 0.40 m) | V11.0: A 1.06 / B 0.44 m · the idea: A #g1.f2(g1.I.lane.at(0)) / B #g1.f2(g1.I.lane-b.at(0)) m at the north wall's east end (N-2: PASS by 4 mm; the step corner 1.07 / 0.44) · the lane fix (b) applied in N-2; the alternatives and the maximum envelope without projection below for the record])
#grid(columns: (0.8fr, 1.9fr), column-gutter: 10pt,
  [
    #g1.diagram(length: 0.36cm)
    #v(2pt)
    #text(8pt, weight: "bold", fill: accent)[The six corners, both readings (outer faces, CSV)]
    #v(1pt)
    #g1.corner-table(size: 5.2pt)
  ],
  [
    #text(8pt, weight: "bold", fill: accent)[Study by study (the group-1 rows of the register)]
    #v(1pt)
    #g1.study-table(size: 5.0pt)
    #v(3pt)
    #text(8pt, weight: "bold", fill: accent)[The setback on every side, both readings]
    #v(1pt)
    #g1.side-table(size: 5.0pt)
    #v(3pt)
    #text(8pt, weight: "bold", fill: accent)[The fixes for the lane FAIL (reported, NOT applied)]
    #v(1pt)
    #g1.fix-table(size: 5.0pt)
    #v(3pt)
    #text(8pt, weight: "bold", fill: accent)[The maximum envelope without projection (each side alone; both readings; the site-plan clearances to confirm)]
    #v(1pt)
    #g1.env-table(size: 5.0pt)
  ],
)


// ===================================================================================== SHEET 16 · N-3a · the laundry door options (5 Dec 2026, check only)
#pagebreak()
#sheet-head([N-3a · laundry door options / DECIDED in R-8: option A, open], [*R-8 (22 Dec 2026): the owner chose option A with an OPEN opening (no door leaf): applied (sheets 21 and 25).* The record of the check: after N-2 (the step wall y 4.30) the laundry's door on x 10.775 has only 0.575 m between the step wall's inner face (y 4.425) and the malqaf chamber's wall (y 5.0): the 0.80 door no longer fits. Four options against V11's rules (data/study_register.csv: E-05 doors ≥ 0.85 clear · E-06 routes ≥ 1.0 · M-03 the foot chamber ≥ 2.3 m², the outlet ≤ 2.5 m/s at ≈ 1.88 m³/s · M-02 / M-05 the breeze onto the liwan · S-02 the step wall on y 4.30 · R-03 no slivers · R-02 the first floor unchanged) | studies/n3a_laundry_door.typ · the four rows N3A-A … N3A-C5 added to the register as RE-COMPARE])
#n3a.sketches(length: 0.98cm)
#v(5pt)
#n3a.option-table(size: 5.2pt)
#v(4pt)
#text(6.8pt)[#n3a.recommendation]

// ===================================================================================== SHEET 17 · R-4a · the owner's review, part 4 (9 Dec 2026): the study's record; APPLIED in R-4b
#pagebreak()
#sheet-head([R-4a · the owner's review, part 4 / the study (APPLIED in R-4b)], [*R-4b (9 Dec 2026): all ten are applied; the plans in this set show them.* Variants taken: items 1 + 8 with 8b (the WC's door kept north as a sliding leaf; the compartment 1.43 × 1.25, 0.20 wider than sketched so the leaf can park); item 5 without batteries or inverter (the panel + storage; one empty conduit); the stair option A. This sheet is the study's record: "today" below = R-3. Ten proposals: ground floor 1–6 and 8, first floor 7 and 9, the stair 10. Each proposal is drawn before / after (amber = what changes) and checked: walls on walls or beams, doors and swings, fixtures, dead corners, routes ≥ 1.0 m | studies/r4a\_review.typ · the full blocks (sketch, checks, side effects, variants) in output/r4a\_review.pdf · register E-02])
#r4a.summary-table(size: 5.3pt)
#v(3pt)
#r4a.stair-table(size: 5.3pt)
#v(4pt)
#r4a.thumbs(w: 7.5cm, h: 5.6cm)

// ===================================================================================== SHEET 18 · Group 2 · structure (S-1, 10 Dec 2026; R-5, 20 Dec 2026: the fixes applied and re-checked)
#pagebreak()
#sheet-head([Group 2 · structure / V11.0 against the idea (R-12)], [*R-12 (24 Dec 2026, owner): #st-sw.len() RC shear walls in the south half, in both directions (sheet 31); the lateral balance is a count of wall lengths, not a calculation.* *R-11 (24 Dec 2026, owner): #st-added.len() added columns, all hidden in the walls (a column at every wall junction, four in the men's majlis's walls, #g2.planted.len() tie columns; #st-no-column.len() junctions keep none); the lift shaft an RC core, foundation → roof; the free room's and the gym's court walls on the majlis column lines; no roof beam bay over #g2.f2(g2.roof-max) m; every size: engineer to confirm.* *R-8 (22 Dec 2026): six FIN columns under the 0.50 m projection, edge beams fin to fin: #g2.f2(g2.sup-len("cant")) m of wall on a cantilever; walls on walls #g2.pct(g2.sup-len("wall")) %, on a wall or a beam #r8.on-beam-pct %; T-01 PASS (the largest roof span #g2.f2(g2.roof-max) m); the suite bath / dressing walls on beams.* R-7: #g2.f1(g2.r7.on-cant) m on the cantilever, T-01 FAIL. R-6: the kitchen ceiling +2.95, the majlis roof 0.35 deep. Every check run again, with the Saudi Building Code reference and the winner per row | the same method and thresholds as V11 (data/study_register.csv group 2; docs/STRUCTURE_STUDY.md): consistent drawings · every first-floor wall on a ground-floor wall or a beam · spans ≤ 6.5 m · V11's rules of thumb (drop beams ≈ span / 12, solid slabs 0.20 up to 5 m, ribbed 0.30 for 4–6 m, a drop beam in a finished room above the ≈ +3.05 gypsum ceiling) | every size ASSUMED, NOTHING calculated: strength, deflection and vibration are the engineer's | studies/g2_structure.typ → output/g2_structure.pdf (with every beam of the idea, its spans, size and bearings)])
#grid(columns: (0.62fr, 1.5fr), column-gutter: 10pt,
  [
    #g2.diagram(length: 0.46cm)
    #v(2pt)
    #text(8pt, weight: "bold", fill: accent)[The three S-1 FAILs of this group and what R-5 did]
    #v(1pt)
    #g2.stale-table(size: 4.8pt)
    #v(2pt)
    #text(8pt, weight: "bold", fill: accent)[Open FAILs]
    #v(1pt)
    #g2.fail-table(size: 4.9pt)
    #v(2pt)
    #text(5.0pt)[#g2.sbc-note]
  ],
  [
    #text(8pt, weight: "bold", fill: accent)[Study by study (the group-2 rows of the register)]
    #v(1pt)
    #g2.study-table(size: 4.8pt)
    #v(2pt)
    #text(7pt, fill: soft)[For the engineer (every size is assumed) and the list of the R-11 added columns: sheet 30.]
  ],
)

// ===================================================================================== SHEET 19 · Group 3 · stair / lift / escape (S-1, 10 Dec 2026; R-5, 20 Dec 2026: the fixes applied and re-checked)
#pagebreak()
#sheet-head([Group 3 · stair / lift / escape / V11.0 against the idea (R-9)], [*R-9 (22 Dec 2026): the suite's wall at x 3.525: the passage 1.00 between the wall faces, its two end doors hinged, 0.85 m clear: E-05 PASS (R-8: 0.825, FAIL).* R-5: the three S-1 FAILs of this group fixed; every check run again, with the Saudi Building Code reference and the winner per row · #g3.score-line | the same criteria and thresholds as V11 (data/study_register.csv E-01 … E-07; the archived studies/fire_escape.typ; decisions V6.3: a 1.00 opening / 0.90 leaf = ≥ 0.85 m clear; R-07) | the door rule here: the drawn length is the wall opening (hinged: − 0.15; sliding: − 0.10; no leaf: as drawn) | \* = the window's height is not listed for the idea (3d/params.yaml): the default sill 0.90 / head 2.10 | studies/g3_escape.typ → output/g3_escape.pdf (page 2: every door and every room's way out, the lift and the stair)])
#grid(columns: (172mm, 1fr), column-gutter: 8pt,
  [
    #g3.diagram(length: 0.46cm)
    #v(1pt)
    #text(8pt, weight: "bold", fill: accent)[The routes' clear widths (E-06)]
    #v(1pt)
    #g3.route-table(size: 5.2pt)
  ],
  [
    #text(8pt, weight: "bold", fill: accent)[Study by study (the group-3 rows of the register)]
    #v(1pt)
    #g3.study-table(size: 4.6pt)
    #v(2pt)
    #text(8pt, weight: "bold", fill: accent)[The three S-1 FAILs of this group and what R-5 did · the open FAIL · the group 2–3 score (R-6)]
    #v(1pt)
    #g3.fixed-table(size: 4.5pt)
    #v(-4pt)
    #g3.fail-table(size: 4.7pt)
    #v(-4pt)
    #g3.score-table(size: 4.7pt)
    #v(2pt)
    #text(8pt, weight: "bold", fill: accent)[Escape casements (E-03 · R310, V11's method: one side-hung sash ≤ 1.2 m, a 50 mm frame all round)]
    #v(1pt)
    #g3.casement-table(size: 4.5pt)
    #v(2pt)
    #text(8pt, weight: "bold", fill: accent)[Guards at the voids (first floor)]
    #v(1pt)
    #g3.guard-table(size: 4.3pt)
  ],
)

// ===================================================================================== SHEET 20 · Group 4 · services (S-2, 21 Dec 2026, on idea-frozen-3: study only)
#pagebreak()
#sheet-head([Group 4 · services / V11.0 against the idea (S-2 · R-9)], [*R-9 (22 Dec 2026): the LPG cabinet and its yard screen moved 0.25 m east: #g4.f2(g4.lpg-min.at(1)) m from the nearest opening: M-09 PASS, re-scored a tie. R-8: N-3a option A applied with an open opening; M-01 … M-06 re-run.* S-2 (21 Dec 2026): the study. #g4.score-line. V11's own criteria and thresholds; every size and flow is assumed, for the MEP / plumbing engineer. The Saudi Building Code beside each row: how far each reference was verified is in the note on the next sheet. Full sheets: output/g4_services.pdf.])
#grid(columns: (0.44fr, 1.5fr), column-gutter: 10pt,
  [
    #g4.plan(length: 0.42cm)
    #v(3pt)
    #g4.ar-summary(size: 6.6pt)
  ],
  [
    #text(8pt, weight: "bold", fill: accent)[Study by study (the group-4 rows of the register)]
    #v(1pt)
    #g4.study-table(size: 5.5pt)
    #v(3pt)
    #text(8pt, weight: "bold", fill: accent)[FAILs (#g4.open-fails rows#if g4.open-fails > 0 [: #g4.fail-ids.join(", ")])]
    #v(1pt)
    #g4.fail-table(size: 5.6pt)
  ],
)

// ===================================================================================== SHEET 21 · N-3a · the malqaf chamber and the laundry door: K / L / A (S-2: nothing applied)
#pagebreak()
#sheet-head([N-3a · malqaf chamber and laundry door / option A APPLIED (R-8)], [*R-8 (22 Dec 2026): the owner chose A with an OPEN opening (no door leaf): applied.* Compared with the re-sized air rate (M-06: #g4.f0(g4.q-boost * 3.6) m³/h with 24 guests; the filter cabinet does not grow, so the chamber rule stays #g4.f1(g4.need-full) m² with the cooler and #g4.f2(g4.need-dry) m² without it). The door widths use the E-05 measure (the wall opening less 0.15 m); the outlet's air speed is taken at the louvres' free area with the loss chain run again for each outlet.])
#grid(columns: (1fr, 1fr), column-gutter: 10pt,
  [
    #g4.panels(len: 1.12cm)
    #v(2pt)
    #g4.option-table(size: 5.8pt)
    #v(3pt)
    #block(inset: 4pt, stroke: 0.4pt + accent, radius: 2pt, text(6.8pt, g4.recommendation))
  ],
  [
    #text(8pt, weight: "bold", fill: accent)[M-03 · the nine checks of the air system on the idea]
    #v(1pt)
    #g4.checks-table(size: 5.6pt)
    #v(3pt)
    #text(8pt, weight: "bold", fill: accent)[M-06 · the air rate re-sized]
    #v(1pt)
    #g4.rate-table(size: 5.6pt)
    #v(3pt)
    #text(8pt, weight: "bold", fill: accent)[For the MEP / plumbing engineer]
    #v(1pt)
    #g4.flag-table(size: 5.4pt)
    #v(2pt)
    #text(5.8pt)[#g4.sbc-note]
  ],
)

// ===================================================================================== SHEET 22 · Group 5 · environment (S-2, 21 Dec 2026, on idea-frozen-3: study only)
#pagebreak()
#sheet-head([Group 5 · environment / V11.0 against the idea (S-2 · R-7 · R-8)], [*R-8 (22 Dec 2026): the fin columns drawn in both sections; the sky opening is unchanged, so the results stand.* R-7: L-01, L-03, L-04 and L-06 re-run on the 3.70 m opening. S-2 (21 Dec 2026): a study only. #g5.score-line. *#g5.running-line.* The parapet tops are V11's roofline values: the idea's roofline is not designed (S-3); nothing is simulated. Full sheets: output/g5_environment.pdf.])
#g5.sections(length: 0.78cm)
#v(2pt)
#g5.study-table(size: 5.6pt)
#v(3pt)
#grid(columns: (1fr, 1fr), column-gutter: 10pt,
  [#g5.fail-table(size: 5.6pt) #v(2pt) #text(5.8pt)[#g5.sbc-note]],
  [#g5.running-table(size: 5.8pt)],
)

// ===================================================================================== SHEET 23 · Group 5 · L-02 the open liwan (the owner's decision) and L-03 the courtyard (S-2)
#pagebreak()
#sheet-head([Group 5 · the open liwan and the courtyard / L-02 · L-03 (S-2)], [*L-02: the liwan open to the courtyard permanently is the owner's deliberate decision: assessed, not scored.* The effect (dust, summer heat, winter cold, insects, rain), where the air / thermal line runs now, and the mitigations that keep the liwan open (proposals: nothing applied). L-03: V11's 22 haven checks and the layout's list run again on the idea's courtyard.])
#grid(columns: (1fr, 1.12fr), column-gutter: 10pt,
  [
    #g5.haven-table(size: 5.3pt)
    #v(2pt)
    #g5.sun-table(size: 5.5pt)
  ],
  [
    #g5.l02-table(size: 5.5pt)
    #v(2pt)
    #text(5.8pt)[#g5.l02-line]
    #v(2pt)
    #g5.mitigation-table(size: 5.5pt)
    #v(2pt)
    #block(width: 100%, inset: 4pt, stroke: 0.3pt + luma(180), fill: rgb("#f3f1ea"), text(7pt)[#g5.ar-summary])
  ],
)

// ===================================================================================== SHEET 24 · R-7 · the 50 cm inward first-floor projection (the owner's decision, 22 Dec 2026)
#pagebreak()
#sheet-head([R-7 · the 50 cm inward projection, east + west / rooms before and after · updated by R-8 / R-9], [*The owner's decision (22 Dec 2026): two straight first-floor lines y 7.9 → 24.25, the west x 4.25 → 4.75 and the east x 8.95 → 8.45; the ground floor plan unchanged.* studies/r7\_projection.typ | clear = axes less half a wall each side | *R-8: the owner chose option 1 (applied) and fin columns in place of the cantilever: sheet 25* | every structural size is assumed (the engineer)])
#grid(columns: (1.3fr, 1fr), column-gutter: 12pt,
  [
    #r7.room-table(size: 6.4pt)
    #v(2pt)
    #text(7.4pt)[*R-8 (22 Dec 2026): the owner chose option 1: applied (sheet 25).* As clean rectangles to x 3.55 from y 6.9 the two rooms would have cut the hall to #r7.f2(r7.hall-left) m on axes (the owner asked ≥ 1.20), so they start at y 7.9; the strip north of the bath is the linen store. R-9: the wall at x 3.525.]
    #v(2pt)
    #v(4pt)
    #r7.options(length: 0.8cm)
  ],
  [
    #r7.option-table(size: 6.4pt)
    #v(8pt)
    #r7.structure-table(size: 6.4pt)
    #v(8pt)
    #r7.sky-table(size: 6.6pt)
    #v(8pt)
    #text(7.4pt, weight: "bold")[#g5.running-line]
  ],
)

// ===================================================================================== SHEET 25 · R-8 · the fin columns, the clash check, the suite bath / dressing, the laundry (the owner's decisions, 22 Dec 2026)
#pagebreak()
#sheet-head([R-10 · the fins 0.72 m out, proud to the roof · R-8 / R-9: the fins, the suite, the laundry / the owner's decisions], [*R-10 (23 Dec 2026, the owner's decision): the fins 0.72 m out from the wall faces, continued as pilasters to the roof; the back liwan's U bench 0.72; the clash check re-run, five items fitted to the new faces.* *The owner's decisions (22 Dec 2026), applied exactly: (1) six fin columns (then ≈ 0.30 × 0.55) under the 50 cm projection, edge beams fin to fin, no cantilever; (2) the suite bath and the dressing the same size, a linen store off the hall; (3) the laundry on N-3a option A with an open opening. R-9: the seven fin clash fixes applied; the suite's wall at x 3.525 (both suite doors 0.85 clear); the LPG cabinet moved.* studies/r8\_fins.typ | rooms that got smaller are left and listed | R-9: only the listed fixes, nothing else moved | every structural size is assumed (the engineer)])
#grid(columns: (0.8fr, 1fr), column-gutter: 12pt,
  [
    #align(center, r8.plan(length: 0.72cm))
    #v(2pt)
    #text(8pt, weight: "bold", fill: accent)[The suite (first floor)]
    #v(1pt)
    #r8.suite-table(size: 5.8pt)
    #v(2pt)
    #text(8pt, weight: "bold", fill: accent)[The laundry (ground floor)]
    #v(1pt)
    #r8.laundry-table(size: 5.8pt)
    #v(2pt)
    #text(6pt)[#r8.lpg-line]
    #v(2pt)
    #text(6pt, weight: "bold")[#g5.running-line]
  ],
  [
    #text(8pt, weight: "bold", fill: accent)[The six fins]
    #v(1pt)
    #r8.fin-table(size: 5.6pt)
    #v(1pt)
    #text(5.8pt)[#r8.fin-text]
    #v(3pt)
    #text(8pt, weight: "bold", fill: accent)[The clash check]
    #v(1pt)
    #r8.clash-table(size: 5pt)
    #v(1pt)
    #text(5.8pt)[#r8.clash-line]
    #v(3pt)
    #text(8pt, weight: "bold", fill: accent)[The structure]
    #v(1pt)
    #r8.structure-table(size: 5.4pt)
  ],
)

// ===================================================================================== SHEET 26 · Group 6 · rooms (S-3, 23 Dec 2026: study only)
#pagebreak()
#sheet-head([Group 6 · rooms / V11.0 against the idea (S-3)], [#g6.score-line | R-12 (the design review) is on sheet 28 | study only: every FAIL is reported with its smallest fix, nothing applied | window heights assumed by type (data/windows\_idea.csv) | full sheets: output/g6\_rooms.pdf])
#g6.study-table(size: 5.3pt)
#v(3pt)
#grid(columns: (1.15fr, 1fr), column-gutter: 12pt,
  [
    #text(8pt, weight: "bold", fill: accent)[Open FAILs and their smallest fixes (not applied)]
    #v(1pt)
    #g6.fail-table(size: 5.8pt)
    #v(3pt)
    #text(8pt, weight: "bold", fill: accent)[R-01 · the bedroom test on the idea's first floor]
    #v(1pt)
    #g6.bt-table(size: 5.8pt)
    #v(3pt)
    #g6.score-table(size: 6pt)
  ],
  [
    #text(8pt, weight: "bold", fill: accent)[R-11 · natural light and air, room by room (≥ 8 % glazing, ≥ 4 % openable)]
    #v(1pt)
    #g6.hab-table(size: 5.4pt)
    #v(3pt)
    #text(8pt, weight: "bold", fill: accent)[R-09 · areas on axes against V11]
    #v(1pt)
    #g6.sched-table(size: 5.3pt)
  ],
)

// ===================================================================================== SHEET 27 · Group 7 · the roof (S-3, 23 Dec 2026: study only)
#pagebreak()
#sheet-head([Group 7 · roof / V11.0 against the idea (S-3)], [#rfi.score-line | V11's roof checks on the idea's roof, the ladder and the hatch, the findings of the new elevations | study only: every position proposed, nothing changed | studies/g7\_roof.typ])
#grid(columns: (1.5fr, 1fr), column-gutter: 14pt,
  [
    #text(8pt, weight: "bold", fill: accent)[F-01 · V11's checks on the idea's roof: #rfi.n-pass PASS · #rfi.n-fail FAIL · #rfi.n-na not applicable; the idea's own five: all PASS]
    #v(1pt)
    #rfi.check-table(size: 6.6pt)
  ],
  [
    #align(center, rfi.ladder-detail(length: 1.0cm))
    #v(2pt)
    #text(8pt, weight: "bold", fill: accent)[F-02 · the ladder and the hatch: three places compared]
    #v(1pt)
    #text(7pt)[#for p in rfi.positions [- #p.at(0): #p.at(1); arrives #p.at(2); #p.at(3); #p.at(4).]]
    #v(2pt)
    #text(8pt, weight: "bold", fill: accent)[Found by the new drawings (reported, not changed)]
    #v(1pt)
    #rfi.finding-table(size: 6.2pt)
    #v(2pt)
    #text(8pt, weight: "bold", fill: accent)[Winners]
    #text(7.4pt)[F-01 #rfi.winners.at("F-01") · F-02 #rfi.winners.at("F-02") · F-03 #rfi.winners.at("F-03") · F-04 #rfi.winners.at("F-04") · F-05 later. To verify: SBC 501 (the ladder's width and the guard near a hatch), SBC 701 (the drains' sizing, the overflows), the sight distances, the structure of everything proposed.]
  ],
)

// ===================================================================================== SHEET 28 · R-12 · the design review re-scored on the idea (S-3, 23 Dec 2026)
#pagebreak()
#sheet-head([R-12 · the design review / every finding re-scored on the idea (S-3)], [All #rv.C.n findings of docs/review/design\_review.typ with the review's own criteria: V11's status (review\_status.typ, V10.0) against the idea's | one point per finding to the better status (resolved over partly over open) | idea #rv.C.winners.idea · V11 #rv.C.winners.v11 · tie #rv.C.winners.tie | the full table: docs/review/review\_idea.typ])
#let rv-short(c) = text(7pt, c)
#grid(columns: (1fr, 1.6fr), column-gutter: 14pt,
  [
    #text(8pt, weight: "bold", fill: accent)[Totals by severity]
    #v(1pt)
    #table(columns: (1.3fr, auto, 1fr, 1.2fr, 1fr), inset: 3pt, stroke: 0.4pt + luma(170), fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f1efe8") },
      ..([Severity], [n], [V11: resolved · partly · open], [Idea: resolved · partly · open · n/a], [Won by idea · V11 · tie]).map(c => text(7.4pt, weight: "bold", fill: accent, c)),
      ..rv.sevs.map(s => { let c = rv.counts(rv.fs.filter(f => f.sev == s)); (rv-short(s), rv-short[#c.n], rv-short[#c.v11.resolved · #c.v11.partly · #c.v11.open], rv-short[#c.idea.resolved · #c.idea.partly · #c.idea.open · #c.idea.na], rv-short[#c.winners.idea · #c.winners.v11 · #c.winners.tie]) }).flatten(),
      ..(rv-short[*All #rv.C.n*], rv-short[*#rv.C.n*], rv-short[*#rv.C.v11.resolved · #rv.C.v11.partly · #rv.C.v11.open*], rv-short[*#rv.C.idea.resolved · #rv.C.idea.partly · #rv.C.idea.open · #rv.C.idea.na*], rv-short[*#rv.C.winners.idea · #rv.C.winners.v11 · #rv.C.winners.tie*]))
    #v(3pt)
    #text(8pt, weight: "bold", fill: accent)[Where the idea is better (#rv.C.winners.idea)]
    #v(1pt)
    #table(columns: (auto, 1fr, 2.2fr), inset: 3pt, stroke: 0.4pt + luma(170), fill: (_, y) => if calc.even(y) { rgb("#f1efe8") },
      ..rv.fs.filter(f => rv.win(f) == "idea").map(f => (rv-short[*#f.id*], rv-short[#f.where (#f.v11 → #f.idea)], text(6.4pt, f.ev))).flatten())
    #v(3pt)
    #en[*R-12 verdict:* #rv.verdict]
  ],
  [
    #text(8pt, weight: "bold", fill: accent)[Where V11 is still better (#rv.C.winners.v11), with the smallest fix for the idea (not applied)]
    #v(1pt)
    #table(columns: (auto, 1fr, 2fr, 1.6fr), inset: 3pt, stroke: 0.4pt + luma(170), fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f1efe8") },
      ..([Id], [Finding (V11 → idea)], [The idea's state], [Smallest fix]).map(c => text(7.4pt, weight: "bold", fill: accent, c)),
      ..rv.fs.filter(f => rv.win(f) == "V11").map(f => (rv-short[*#f.id*], rv-short[#f.where (#f.v11 → #f.idea)], text(6.2pt, f.ev), text(6.2pt, f.fix))).flatten())
  ],
)

// ===================================================================================== SHEET 29 · the final comparison, groups 1–7 (S-3, 23 Dec 2026)
#pagebreak()
#sheet-head([Final comparison / the idea against V11, groups 1–7 (S-3)], [#fc.score-line | read from data/study\_register.csv: one point per scored row to the better design by V11's own criterion | every fix is NOT applied | output/idea\_vs\_v11\_final.pdf has every row])
#grid(columns: (1fr, 1.7fr), column-gutter: 14pt,
  [
    #fc.group-table(size: 8.4pt)
    #v(3pt)
    #box(fill: rgb("#eef3ea"), inset: 7pt, radius: 3pt, width: 100%)[#text(14pt, weight: "bold")[Idea #text(fill: accent)[#fc.tot("idea")] · V11 #text(fill: rgb("#b5452f"))[#fc.tot("V11")] · tie #fc.tot("tie")] #h(8pt) #text(9pt)[open FAILs: *#fc.fail-rows.len()*]]
    #v(3pt)
    #en[#fc.verdict-en]
    #ar[#fc.verdict-ar]
    #v(2pt)
    #text(8pt, weight: "bold", fill: accent)[The five fixes that would most improve the idea's score]
    #text(7.6pt)[#enum(..fc.top5)]
  ],
  [
    #text(8pt, weight: "bold", fill: accent)[(a) Where V11 is still better (#fc.v11-rows.len() rows), with the smallest fix for the idea]
    #v(1pt)
    #fc.v11-table(size: 6.2pt)
    #v(3pt)
    #text(8pt, weight: "bold", fill: accent)[(b) Where the idea is better (#fc.idea-rows.len() rows)]
    #v(1pt)
    #fc.idea-table(size: 6.2pt)
    #v(3pt)
    #text(8pt, weight: "bold", fill: accent)[(c) Open items]
    #set text(6.8pt)
    #grid(columns: (1.5fr, 1fr), column-gutter: 10pt,
      [*For the engineers* #for x in fc.open-engineer [- #x]],
      [*For the survey* #for x in fc.open-survey [- #x]
       *For the owner, with the facades* #for x in fc.open-owner [- #x]])
  ],
)

// ===================================================================================== SHEET 30 · Group 2 continued · R-11: the added columns, the RC lift core, for the engineer (24 Dec 2026)
#pagebreak()
#sheet-head([Group 2 · structure (continued) / R-11: the added columns, the RC lift core, for the engineer], [*R-11 (24 Dec 2026, the owner's decision): a column at every wall junction, four in the men's majlis's walls, the lift shaft an RC core.* All hidden inside the walls, none in a room's floor, none thicker than its wall | studies/structure.typ, studies/g2\_structure.typ | *every size is ASSUMED: the engineer to confirm*])
#grid(columns: (1.25fr, 1fr), column-gutter: 14pt,
  [
    #text(8pt, weight: "bold", fill: accent)[The #st-added.len() added columns (m, on the wall centre lines)]
    #v(1pt)
    #{
      let cell(a) = (text(weight: "bold", a.id), [#a.x], [#a.y], a.size, if a.floors == st-floors.roof [GF → roof] else if a.floors == st-floors.gf [GF → FF slab] else [FF → roof, tie])
      let n = calc.ceil(st-added.len() / 3)
      let part(k) = st-added.slice(k * n, calc.min((k + 1) * n, st-added.len()))
      set text(5.9pt)
      grid(columns: (1fr, 1fr, 1fr), column-gutter: 5pt,
        ..range(3).map(k => table(columns: (auto, auto, auto, auto, 1fr), inset: 2pt, stroke: 0.4pt + luma(170), fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f1efe8") },
          ..([Id], [x], [y], [Size], [Floors]).map(c => text(weight: "bold", fill: accent, c)),
          ..part(k).map(cell).flatten())))
    }
    #v(2pt)
    #text(6.6pt)[*J* = at a wall junction; *M* = in the men's majlis's walls (they stop under the first-floor slab); *P* = a tie column standing on a beam, first floor to roof (it carries nothing down). #st-added.filter(a => a.floors == st-floors.roof).len() run from the ground to the roof, #st-added.filter(a => a.floors == st-floors.gf).len() from the ground to the first-floor slab, #st-added.filter(a => a.floors == st-floors.ff).len() are tie columns. *The clash check:* #r8.add-line]
    #v(2pt)
    #text(8pt, weight: "bold", fill: accent)[Junctions left without a column (#st-no-column.len())]
    #v(1pt)
    #text(6.4pt)[#for (p, why) in st-no-column [- (#p.at(0), #p.at(1)): #why]]
    #v(2pt)
    #text(8pt, weight: "bold", fill: accent)[The lift shaft as an RC core]
    #v(1pt)
    #text(6.8pt)[Shear walls on the shaft's four sides, x #st-core.box.at(0)–#st-core.box.at(2) × y #st-core.box.at(1)–#st-core.box.at(3) on axes: #calc.round(st-core.t * 100) cm thick, the west side in the #calc.round(st-core.t-west * 100) cm outer wall; from #st-core.from to #st-core.to. The inside clear size stays #calc.round(st-core.clear.at(0), digits: 3) × #calc.round(st-core.clear.at(1), digits: 2) m; the door opening y #st-core.door.at(0).at(1)–#st-core.door.at(1).at(1) in the east wall; a 0.50 m wing wall south-east to the column J11. *Lateral stiffness (note, not a calculation):* until R-11 the core and every stiff wall stood north of y 7.9; *R-12 adds #st-sw.len() RC shear walls in the south half (sheet 31)*: the engineer to check torsion and the lateral system.]
  ],
  [
    #text(8pt, weight: "bold", fill: accent)[For the engineer (every size is assumed)]
    #v(1pt)
    #g2.flag-table(size: 5pt)
  ],
)
// ===================================================================================== SHEET 31 · Group 2 continued · R-12 (24 Dec 2026, owner): the RC shear walls in the south half, the close column pairs, the columns against the openings
#pagebreak()
#sheet-head([Group 2 · structure (continued) / R-12: the RC shear walls in the south half, the close column pairs · R-13: every window against every column], [*R-12 (24 Dec 2026, the owner's decision): clean-up before the design freeze.* No opening cut or moved, no column merged | *R-13 · R-14 (28 Dec 2026): every window checked; none on a column* | studies/structure.typ, studies/g2\_structure.typ, studies/r8\_fins.typ | *nothing here is calculated: the engineer to confirm*])
#grid(columns: (1.25fr, 1fr), column-gutter: 14pt,
  [
    #text(8pt, weight: "bold", fill: accent)[The #st-sw.len() RC shear walls in the south half (m, on the wall centre lines)]
    #v(1pt)
    #{
      set text(6.2pt)
      table(columns: (auto, auto, auto, auto, auto, auto, 1fr), inset: 2.4pt, stroke: 0.4pt + luma(170), fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f1efe8") },
        ..([Id], [Runs], [From – to], [Length], [Thick], [Floors], [The wall]).map(c => text(weight: "bold", fill: accent, c)),
        ..st-sw.map(w => (text(weight: "bold", fill: rgb("#5b2a86"), w.id), if st-sw-dir(w) == "x" [east–west] else [north–south], [(#w.a.at(0), #w.a.at(1)) – (#w.b.at(0), #w.b.at(1))], [#n2(st-sw-len(w))], [#n2(w.t)], [#st-sw-floors.at(w.to)], [#w.line · #w.note])).flatten())
    }
    #v(2pt)
    #text(6.8pt)[*Totals:* east–west #n2(st-sw-total("x")) m (#n2(st-sw-total("x", to: "roof")) m of it to the roof), north–south #n2(st-sw-total("y")) m (#n2(st-sw-total("y", to: "roof")) m to the roof). Each one is a solid wall stretch with no door, window or opening on any floor it passes, as thick as the wall drawn (none shows in a room), continuous from the foundation to the highest floor that wall reaches: #st-sw.filter(w => w.to == "roof").len() to the roof, #st-sw.filter(w => w.to == "ff").len() to the first-floor slab (the loggia's open side, the gym's window and the free room's opening stand above those). No pipe chases in them: the guest WC's and the basins' pipes run in a lining in front of SW1 / SW8.]
    #v(2pt)
    #text(8pt, weight: "bold", fill: accent)[The new balance (a count of wall lengths, NOT a calculation)]
    #v(1pt)
    #grid(columns: (auto, 1fr), column-gutter: 10pt,
      cetz.canvas(length: 0.33cm, {
        import cetz.draw: *
        let P(p) = (p.at(0), -p.at(1))
        line(..outline-csv-gf-floor.map(P), close: true, stroke: 0.6pt + dark)
        line(P((0, 7.9)), P((14.3, 7.9)), stroke: (paint: luma(150), thickness: 0.3pt, dash: "dashed"))
        content(P((14.5, 7.9)), anchor: "west", text(5.5pt, fill: luma(110))[y 7.9])
        for (n, pts) in st-rc { line(..pts.map(P), close: pts.len() > 2, stroke: 1.6pt + rgb("#8e2f1f")) }
        for w in st-sw { line(P(w.a), P(w.b), stroke: 1.8pt + rgb("#5b2a86")); let ns = st-sw-dir(w) == "y"; content(P(((w.a.at(0) + w.b.at(0)) / 2 + (if ns { if w.a.at(0) > 7 { -0.85 } else { 0.85 } } else { 0 }), (w.a.at(1) + w.b.at(1)) / 2 + (if ns { 0 } else if w.a.at(1) < 16 { -0.55 } else { 0.55 }))), text(5.4pt, weight: "bold", fill: rgb("#5b2a86"), w.id)) }
        let c = g2.bal.plan; line(P((c.at(0) - 0.5, c.at(1))), P((c.at(0) + 0.5, c.at(1))), stroke: 0.6pt + dark); line(P((c.at(0), c.at(1) - 0.5)), P((c.at(0), c.at(1) + 0.5)), stroke: 0.6pt + dark)
        circle(P(g2.bal.now), radius: 0.3, fill: rgb("#5b2a86"), stroke: none)
        circle(P(g2.bal.before), radius: 0.3, fill: none, stroke: 0.7pt + rgb("#8e2f1f"))
      }),
      text(6.8pt)[Dark red = the RC walls before R-12 (the lift core, W3, W4), all north of y 7.9. Purple = SW1–SW8. The cross = the plan's centre (x #n2(g2.bal.plan.at(0)), y #n2(g2.bal.plan.at(1))). The open ring = the walls' length centre before R-12 (x #n2(g2.bal.before.at(0)), y #n2(g2.bal.before.at(1))): #n2(g2.bal-off("before").at(1)) m north of the plan's centre. The purple dot = the same centre with SW1–SW8 (x #n2(g2.bal.now.at(0)), y #n2(g2.bal.now.at(1))): #n2(g2.bal-off("now").at(0)) m and #n2(g2.bal-off("now").at(1)) m from the plan's centre. \ RC wall lengths at the ground floor: east–west #n2(g2.rc-sum("x", south: false)) m in the north + #n2(g2.rc-sum("x", south: true)) m in the south; north–south #n2(g2.rc-sum("y", south: false)) m + #n2(g2.rc-sum("y", south: true)) m. \ *This counts lengths only* (no stiffness, no mass, no openings' effect, no foundation): *the engineer confirms the lateral system, the walls' thickness and reinforcement, and may move, add or drop any of them.*])
  ],
  [
    #text(8pt, weight: "bold", fill: accent)[Column pairs closer than 1.0 m · #st-pairs.len() · NOT merged · engineer may merge]
    #v(1pt)
    #{
      set text(6.2pt)
      table(columns: (auto, auto, auto, auto, 1fr), inset: 2.4pt, stroke: 0.4pt + luma(170), fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f1efe8") },
        ..([Pair], [First (x, y)], [Second (x, y)], [Apart], [On]).map(c => text(weight: "bold", fill: accent, c)),
        ..st-pairs.map(((a, b, d)) => { let A = st-col-of(a); let B = st-col-of(b); (text(weight: "bold")[#a – #b], [#A.at(1), #A.at(2)], [#B.at(1), #B.at(2)], [#n2(d) m], if calc.abs(A.at(1) - B.at(1)) < 1e-6 [the line x #A.at(1)] else if calc.abs(A.at(2) - B.at(2)) < 1e-6 [the line y #A.at(2)] else [across a corner]) }).flatten())
    }
    #v(2pt)
    #text(6.8pt)[Each pair is an existing column and a column added in R-11 at a wall junction beside it (or two added ones). They stay drawn as two: *the engineer may merge a pair into one wall-column or put both on one footing.*]
    #v(3pt)
    #text(8pt, weight: "bold", fill: accent)[The columns against the doors, openings and windows (R-12 · R-13)]
    #v(1pt)
    #text(6.5pt)[#r8.c-line]
    #v(1.5pt)
    #text(6.5pt)[#r8.w-line]
    #v(3pt)
    #text(8pt, weight: "bold", fill: accent)[Records and tools (R-12) · the outdoor kitchen (R-13)]
    #v(1pt)
    #text(6.8pt)[*data/decisions.csv:* the 24 decisions that the idea changes or reverses and that still read as V11's are marked, each with the step and the reason (sheet 9; register R-13). *studies/air\_system.typ:* the fan 900 m³/h, as decided in R-8 (its power figure is scaled, assumed: the supplier's data). *The three DXFs* (ground floor, first floor, roof) *and the 3D model* are rebuilt for the idea and are now checked by tools/check\_idea.py (register R-14). *R-13 (28 Dec 2026, the owner's decision):* the outdoor counter and the grill are removed from the design (they can be added later); the yard screen and the LPG cabinet stay: the site plan passes its #sp.checks.len() checks (S-04) and the check tool reports no problem (R-14). *The design is frozen at this state.*]
  ],
)
// ---------- the two room schedules as data (typst eval --in presentation.typ "query(<schedules>).first().value"; used for docs/PROJECT_V9.md) ----------
#let sched-data(rooms, spec) = rooms.filter(r => r.id != "").map(r => { let (x0, y0, x1, y1) = bbox(r.P); (id: r.id, name: r.name, size: if is-rect(r.P) { n2(x1 - x0) + " × " + n2(y1 - y0) } else { "polygon" }, axes: n2(area(r.P)), clear: if r.kind in ("open", "court") { "–" } else { n2(area(clear-poly(r, spec))) }) })
#metadata((gf: sched-data(gf-rooms, gf-walls), ff: sched-data(ff-rooms, ff-walls), vals: vals, footprint: n2(footprint), gf-area: n2(gf-area), ff-area: n2(ff-area), suite: n2(suite-area), court-clear: court-clear, palms: (n2(palm-gap(T1)), n2(palm-gap(T2))))) <schedules>
