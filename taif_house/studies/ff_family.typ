// ff_family.typ · Taif / Palm House · V11-idea · FF-4 (1 Dec 2026, branch idea-ne-corner): the FIRST VERSION of the new first floor (compile THIS file)
// ONE study for the whole first floor (the old family-part study and studies/ff_suite.typ are replaced). Rooms in data/rooms_ff.csv (kept in step: design_ff.typ checks them room for room).
// The first floor stands ONLY on the buildable area of studies/ff_buildable.typ (FF-3): the ground floor's outline (0, 0) → (10.775, 0) → (10.775, 3.975) → (14.3, 3.975) → (14.3, 24) → (0, 24)
// less the courtyard (x 4.25–8.95 × y 7.9–13), the double-height void (y 13–16.65) and (FF-22) the SOUTH COURT open to the sky over the men's majlis (x 4.25–8.95 × y 19.25–24); the men's majlis band is buildable either side of it (the gym west, the office east). The malqaf shaft is kept.
// NORTH = shared, by the stair · WEST = the owner's suite · EAST = the children · SOUTH = the loggia. A first version: sizes later. Coordinates: CSV frame (x east, y south), wall centre lines.
#import "@preview/cetz:0.4.2"
#set page(paper: "a4", flipped: true, margin: 10mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 7.2pt)
#let rect-pts(x0, y0, x1, y1) = ((x0, y0), (x1, y0), (x1, y1), (x0, y1))

// ---------- The zone: the buildable area + the two shafts and the stair / lift (fixed) ----------
#let zone = ((0, -1.0), (10.775, -1.0), (10.775, 4.3), (14.3, 4.3), (14.3, 24.0), (0, 24.0))   // N-2 (3 Dec 2026): the step wall y 4.30 on both floors   // N-1 (3 Dec 2026): the north wall 1.0 m north (y −1.0) on both floors · FF-22: to the south wall y 24 (the men's majlis band buildable) · the outer boundary; the courtyard + void (x 4.25–8.95 × y 7.9–16.65) is a hole in it
#let zone-hole = ((4.25, 7.9), (8.95, 7.9), (8.95, 16.65), (4.25, 16.65))
#let zone-parts = (rect-pts(0, -1.0, 10.775, 7.9), rect-pts(10.775, 4.3, 14.3, 7.9), rect-pts(0, 7.9, 4.25, 19.25), rect-pts(8.95, 7.9, 14.3, 19.25), rect-pts(4.25, 16.65, 8.95, 19.25), rect-pts(0, 19.25, 4.25, 24.0), rect-pts(4.25, 19.25, 8.95, 24.0), rect-pts(8.95, 19.25, 14.3, 24.0))   // convex pieces for the inside test (FF-22: + the men's majlis band)
#let plan-scale = 0.6cm
#let proj-x = 4.25   // FF-4 / FF-2: NO projection: nothing beyond the riwaq line x 4.25 over the courtyard or the void (sections.typ asserts this against the CSV)
#let columns = ()    // no edge beam over the void, no columns (FF-12: no new column either: every new beam bears on a GF wall or on another beam)
// FF-12 (2 Dec 2026): the BEAMS under the first-floor walls that have no ground-floor wall under them (RC downstands in the GF ceiling; studies/structure.typ B-A … B-M); presentation.typ draws them dashed on both plans
#let beams = (((8.95, 3.975), (10.775, 3.975)), ((8.95, 5.5), (10.775, 5.5)), ((10.35, 3.975), (10.35, 6.5)), ((8.95, 10.2), (14.3, 10.2)), ((10.15, 6.5), (10.15, 15.0)), ((8.95, 19.25), (8.95, 24.0)), ((4.25, 19.25), (4.25, 24.0)), ((8.95, 15.0), (8.95, 16.65)), ((4.25, 3.975), (8.95, 3.975)), ((7.75, 3.975), (7.75, 6.5)), ((8.95, 2.3), (10.775, 2.3)), ((4.25, 6.5), (8.95, 6.5)), ((10.775, 6.5), (14.3, 6.5)), ((12.2, 4.3), (12.2, 6.5)))   // N-2: B-S from the step wall y 4.3 · FF-22 (3 Dec 2026): B-U x 8.95 (y 19.25 → 24, the office's west wall over the men's majlis) and the existing B19 x 4.25 (the gym's east wall) · FF-21 (3 Dec 2026): B-E shortened to y 6.5 (the GF chamber's south wall), B-G extended north to y 6.5 under bedroom 1's straight west wall x 10.15 · FF-19 (3 Dec 2026): B-F y 10.2 (x 8.95 → 14.3, the bedroom 1 / 2 wall, it props B-G); B-H and B-K removed with bath 2 · FF-17 (3 Dec 2026): B-P back to y 3.975 → 6.5 (no cantilever), B-T y 2.3 only between the laundry walls x 8.95 → 10.775 (the bath 3 / WC wall) · FF-15 (3 Dec 2026): B-B, B-C (to x 10.775), B-E (x 10.35, y 3.975 → 7.9), B-F … B-K, B-M, B-O (y 3.975), B-P (x 7.75), B-Q (y 6.5 upstand over the liwan), B-R (y 6.5 east), B-S (x 12.2); B-A, B-D, B-N removed; B1 (y 3.0) carries no wall now

// ---------- Fixed inside the zone (rising from the ground floor) ----------
#let fixed = (
  (name: "Stair (arrives at its north end · flipped)", pts: rect-pts(0, 2.2, 2.75, 7.9)),
  (name: "Lift shaft", pts: rect-pts(0, 0, 2.25, 2.2)),
  // FF-5 (1 Dec 2026): the west service shaft (x 0–1.5 × y 9.2–10.4) REMOVED on both floors: its area joins the suite dressing
  (name: "Air tower", pts: rect-pts(8.95, 5.5, 10.35, 6.5)),   // the MALQAF SHAFT over its GF chamber (1.4 × 1.0 on axes = 1.2 × 0.8 clear, the smallest L5 section); the east hall wraps round it
)

// ---------- Ground floor below (dotted) and the not-buildable areas (grey) ----------
#let below = (
  ([GF women's majlis], rect-pts(4.25, -1.0, 8.95, 5.1)), ([GF north liwan (slab +3.6, B2′)], rect-pts(4.25, 5.1, 8.95, 7.9)),
  ([GF laundry], rect-pts(8.95, -1.0, 10.775, 5.1)), ([GF malqaf chamber], rect-pts(8.95, 5.1, 10.775, 6.5)), ([GF service passage], rect-pts(10.775, 4.3, 14.3, 7.9)),
  ([GF hospitality kitchen], rect-pts(0, 10.4, 2.75, 12.9)), ([GF family lobby + riwaq], rect-pts(2.75, -1.0, 4.25, 19.25)), ([GF lobby strip north of the lift], rect-pts(0, -1.0, 2.25, 0)),
  ([GF kitchen], rect-pts(8.95, 7.9, 14.3, 15.0)), ([GF dining], rect-pts(8.95, 15.0, 14.3, 19.25)), ([GF back liwan (slab +3.6, B3′)], rect-pts(4.25, 16.65, 8.95, 19.25)),
  ([GF men's majlis], rect-pts(2.75, 19.25, 14.3, 24.0)), ([GF guest basins + passage], rect-pts(0, 19.25, 2.75, 21.4)), ([GF foyer], rect-pts(0, 21.4, 2.75, 24.0)),   // FF-22: the band is built on
)
#let not-buildable = (
  ("Courtyard · open to the sky", rect-pts(4.25, 7.9, 8.95, 13.0)), ("Double-height void", rect-pts(4.25, 13.0, 8.95, 16.65)),   // FF-22: the men's majlis band is buildable (the gym west, the office east); the south court between them is a room of its own (open to the sky)
)

// ---------- Rooms: (name, pts, colour, parts = convex pieces) · NORTH shared · WEST suite · EAST children · SOUTH loggia ----------
#let R(name, pts, col, parts: none) = (name: name, pts: pts, col: col, parts: if parts == none { (pts,) } else { parts })
#let rooms = (
  // NORTH = shared, by the stair
  R("Hall (top of the stair)", ((0, -1.0), (4.25, -1.0), (4.25, 7.9), (2.75, 7.9), (2.75, 2.2), (2.25, 2.2), (2.25, 0), (0, 0)), "circ",   // N-1: the hall grows 1.0 m north with the wall; the strip north of the lift (x 0–2.25 × y −1–0) joins it · over the riwaq; the stair arrives on it (x 2.75, y 2.3–3.75), the lift door at x 2.25
    parts: (rect-pts(0, -1.0, 4.25, 0), rect-pts(2.25, 0, 2.75, 2.2), rect-pts(2.75, 0, 4.25, 7.9))),
  R("North gallery", ((4.25, 6.5), (7.75, 6.5), (7.75, 3.975), (8.95, 3.975), (8.95, 6.5), (10.15, 6.5), (10.15, 7.9), (4.25, 7.9)), "circ", parts: (rect-pts(4.25, 6.5, 10.15, 7.9), rect-pts(7.75, 3.975, 8.95, 6.5))),   // FF-21: its east end (the hall piece south of the malqaf) x 8.95–10.15, ≈ 1.0 clear like the east gallery (bedroom 1's west wall straight on x 10.15) · FF-17: the L back to its FF-15 extent · FF-15: the GALLERY along the courtyard + its LEG west of the malqaf
  R("Bedroom 3", rect-pts(4.25, -1.0, 8.95, 3.975), "family"),   // N-1: 1.0 m deeper north (x 4.25–8.95 × y −1.0–3.975, 4.5 × 4.75 clear); its north windows on the new wall, door unchanged · FF-17: the full width
  R("Bedroom 3 bath", rect-pts(8.95, -1.0, 10.775, 2.3), "wet"),   // N-1: the bath column grows 1.0 m north with the wall (y −1.0–2.3, 1.625 × 3.075 clear: room for a separate shower and a linen cupboard; a store niche instead is the alternative) · FF-16: WC, basin, shower; door from inside room 3
  R("Family WC basin", rect-pts(8.95, 3.975, 10.35, 5.5), "wet"),   // FF-17: the BASIN AREA on the malqaf's north face (1.3 × 1.3 clear), open to the leg (no door): the family WC's basin counter with a mirror on the shaft's wall, clear of the WC door's swing and of the route up the leg; the WC's door opens from here (its south wall y 3.975)
  R("Bedroom 1 bath", ((10.35, 3.975), (10.775, 3.975), (10.775, 4.3), (12.2, 4.3), (12.2, 6.5), (10.35, 6.5)), "wet", parts: (rect-pts(10.35, 3.975, 10.775, 6.5), rect-pts(10.775, 4.3, 12.2, 6.5))),   // N-2: its north wall follows the step wall y 4.30 east of x 10.775 (the outline); west of it the y 3.975 line (B-B) against the family WC stays: a 0.425 × 0.325 corner at the shower · FF-15: on the malqaf's EAST face, door from inside room 1
  R("Kids' room", rect-pts(4.25, 3.975, 7.75, 6.5), "family"),   // FF-15: the PLAYROOM (computer, PlayStation, study; no bath) x 4.25–7.75 × y 3.975–6.5 (3.3 × 2.325 clear) west of the leg; a wide opening 1.40 from the gallery (it can open generously onto the gallery and, through its glazing, the courtyard)
  // FF-8: the family WC removed from the north-east (bedroom 3 and its bath take the space); the NEW family WC is beside the family living, below
  R("Bedroom 1", ((12.2, 4.3), (14.3, 4.3), (14.3, 10.2), (10.15, 10.2), (10.15, 6.5), (12.2, 6.5)), "family", parts: (rect-pts(12.2, 4.3, 14.3, 6.5), rect-pts(10.15, 6.5, 14.3, 10.2))),   // N-2: its north arm from the step wall y 4.30 (0.325 shorter) · FF-21: its west wall ONE straight line on x 10.15 · FF-19: south wall y 10.2
  // WEST = the owner's suite, entered only from the hall's south end (y 7.9): dressing → passage → bedroom, the bath off the dressing
  R("Suite passage", rect-pts(2.75, 7.9, 4.25, 12.9), "circ"),   // FF-8: on the x 2.75 line (over the GF riwaq wall), continuing the hall's line from the hall's south end to the bedroom; 1.3 clear
  R("Suite bath", rect-pts(0, 7.9, 2.75, 10.4), "wet"),   // FF-8: at the suite's NORTH end, door from the passage; its pipes down into the GF utility room below
  R("Suite dressing", rect-pts(0, 2.75 * 0 + 10.4, 2.75, 12.9), "suite"),   // FF-8: south of the bath, open to the passage
  R("Suite bedroom", rect-pts(0, 12.9, 4.25, 19.25), "suite"),   // its east wall x 4.25: windows onto the void (y 13–16.65) and the loggia (y 16.65–19.25), NO door to the loggia; small west windows
  // EAST = the children: the gallery 1.0 clear along the courtyard wall, three bedrooms east of it, each with its own bath on the gallery wall (one wet wall x 10.15)
  R("East gallery", rect-pts(8.95, 10.15 - 1.2 + 0.0, 10.15, 19.25), "circ"),   // placeholder, replaced below
  // FF-19: bedroom 2's bath REMOVED (no bath for bedroom 2); its area joins the bedrooms
  R("Bedroom 2", rect-pts(10.15, 10.2, 14.3, 15.0), "family"),   // FF-19: ONE CLEAN RECTANGLE x 10.15–14.3 × y 10.2–15.0 (3.925 × 4.6 clear), no bath; door from the east gallery; east windows
  R("Family WC", rect-pts(8.95, 2.3, 10.775, 3.975), "wet"),   // FF-17: the TOILET compartment stays pushed north in the column (y 2.3–3.975, 1.625 × 1.475 clear); its door now on its SOUTH wall y 3.975 (x 9.1–9.8) from the basin area below it, the x 8.95 door closed; the pipe chase 0.3 × 0.4 in its south-east corner against the laundry wall x 10.775
  // FF-18: the free east space removed: bedrooms 1 and 2 take it
  // FF-9: the family WC by the living (x 10.15–11.55 × y 15.5–17.5) REMOVED: its area back to the family living
  R("Family living", rect-pts(8.95, 15.0, 14.3, 19.25), "family"),   // FF-12: its north wall y 15.5 → 15.0, onto the GF kitchen / dining wall · FF-9: one clean rectangle east of the loggia
  // SOUTH = shared
  R("Loggia (covered terrace)", rect-pts(4.25, 16.65, 8.95, 19.25), "open"),   // over the GF back liwan (slab +3.6 on B3′): glazed folding doors to the void on its north side, open on its south side to the south court (FF-22); entered from the suite bedroom and the family living
  // FF-22 (3 Dec 2026): OVER THE MEN'S MAJLIS (the band y 19.25–24 buildable now)
  R("Gym", rect-pts(0, 19.25, 4.25, 24.0), "gym"),   // FF-22: WEST, south of the owner's bedroom (4.0 × 4.525 clear); its door on its east wall from the court, right beside the bedroom's loggia door; windows west and south; slab ≈ 5 kN/m²
  R("Office", rect-pts(8.95, 19.25, 14.3, 24.0), "office"),   // FF-22: EAST, south of the family living (5.125 × 4.525 clear); its door on its west wall from the court, right beside the living's loggia door; windows east and south; its west wall on the new beam B-U
  R("South court (open to the sky)", rect-pts(4.25, 19.25, 8.95, 24.0), "open"),   // FF-22: the COURT in the middle, OPEN TO THE SKY, south of the loggia (which keeps its open south side; the winter sun still reaches it): a roof terrace over the men's majlis, waterproofed, falls to drains, a parapet / railing on y 24; an optional light pergola over the strip from the loggia to the two doors (dashed)
).map(r => if r.name == "East gallery" { R("East gallery", rect-pts(8.95, 7.9, 10.15, 15.0), "circ") } else { r })   // FF-12: to y 15.0 (the GF kitchen / dining wall) · FF-5: the east gallery from the east hall to the family living
#let room(n) = rooms.find(r => r.name == n)

// ---------- Doors: a, b, label, room it serves, into = unit vector into that room, from = "circ" or a room name, open = no leaf ----------
#let D(a, b, label, room, into, from: "circ", open: false) = (a: a, b: b, label: label, room: room, into: into, from: from, open: open)
#let doors = (
  D((2.25, 0.9), (2.25, 1.9), [lift (sliding)], "Lift shaft", (-1, 0), open: true),
  D((2.75, 2.3), (2.75, 3.75), [the stair's arrival strip, open onto the hall], "Stair", (-1, 0), open: true),
  D((4.25, 1.0), (4.25, 1.9), [bedroom 3 0.90, from the hall], "Bedroom 3", (1, 0)),   // FF-7: on the hall's north part · FF-5: y 4.0–5.0
  D((3.0, 7.9), (3.9, 7.9), [the suite 0.90: the hall's south end → the suite passage], "Suite passage", (0, 1)),   // FF-8
  D((8.95, 1.2), (8.95, 1.9), [bath 3 0.70, from inside room 3 (on x 8.95, its north part)], "Bedroom 3 bath", (1, 0), from: "Bedroom 3"),   // FF-16 · FF-15
  D((12.2, 5.2), (12.2, 5.9), [bath 1 0.70, from inside room 1 (on the bath's east wall x 12.2)], "Bedroom 1 bath", (-1, 0), from: "Bedroom 1"),   // FF-15
  D((10.15, 6.7), (10.15, 7.6), [room 1 0.90, from the north gallery's east end], "Bedroom 1", (1, 0)),   // FF-21: on x 10.15 · FF-15: 1.20 → 0.90
  D((4.25, 6.6), (4.25, 7.8), [the hall opens into the north gallery (no leaf)], "North gallery", (1, 0), open: true),   // FF-15
  D((5.0, 6.5), (6.4, 6.5), [kids' room: a wide opening 1.40 from the gallery (no leaf; a door later if wanted)], "Kids' room", (0, -1), open: true),   // FF-15
  D((9.2, 7.9), (10.0, 7.9), [north gallery → east gallery: an opening 0.80, no leaf], "East gallery", (0, 1), open: true),   // FF-15
  D((2.75, 8.5), (2.75, 9.2), [suite bath 0.70, from the passage], "Suite bath", (-1, 0)),   // FF-15: 0.80 → 0.70 · FF-8
  D((2.75, 11.0), (2.75, 11.8), [suite dressing: open to the passage (an opening 0.80, no leaf)], "Suite dressing", (-1, 0), open: true),   // FF-8
  D((3.2, 12.9), (4.1, 12.9), [suite bedroom 0.90, from the passage], "Suite bedroom", (0, 1)),   // FF-15: 0.80 → 0.90
  D((9.1, 3.975), (9.8, 3.975), [family WC (the toilet) 0.70, on its south wall from the basin area], "Family WC", (0, -1), from: "Family WC basin"),   // FF-17
  D((8.95, 4.1), (8.95, 5.4), [the basin area open to the leg (no leaf, 1.30)], "Family WC basin", (1, 0), open: true),   // FF-17
  D((10.15, 12.0), (10.15, 12.9), [bedroom 2 0.90, from the east gallery], "Bedroom 2", (1, 0)),   // FF-18: south of its bath
  D((9.1, 15.0), (10.0, 15.0), [the gallery opens straight into the family living (an opening 0.90, no leaf)], "Family living", (0, 1), open: true),   // FF-12: on y 15.0 · FF-5
  D((8.95, 17.4), (8.95, 18.3), [loggia 0.90, from the family living (its east side)], "Loggia (covered terrace)", (-1, 0), from: "Family living"),   // FF-5
  D((4.25, 17.4), (4.25, 18.3), [loggia 0.90, from the owner's suite bedroom (its west side)], "Loggia (covered terrace)", (1, 0), from: "Suite bedroom"),   // FF-5
  D((4.5, 16.65), (8.7, 16.65), [glazed folding doors onto the double-height void (the loggia's north side)], "Loggia (covered terrace)", (0, -1), from: "Loggia (covered terrace)", open: true),
  D((4.5, 19.25), (8.7, 19.25), [the loggia's south side open onto the south court (FF-22: the roof terrace over the men's majlis)], "South court (open to the sky)", (0, 1), from: "Loggia (covered terrace)", open: true),
  D((4.25, 19.5), (4.25, 20.4), [gym 0.90, on its east wall from the south court, right beside the suite bedroom's loggia door], "Gym", (-1, 0), from: "South court (open to the sky)"),   // FF-22
  D((8.95, 19.5), (8.95, 20.4), [office 0.90, on its west wall from the south court, right beside the family living's loggia door], "Office", (1, 0), from: "South court (open to the sky)"),   // FF-22
)

// ---------- Furniture (x0, y0, x1, y1, label): simple only, sizes later ----------
#let furniture = (
  (4.4, 2.3, 6.4, 3.7, [bed 1.4 × 2.0]), (6.6, -0.85, 7.8, -0.25, [desk · under the window]), (6.6, 3.3, 7.65, 3.875, [wardrobe]), (4.4, -0.85, 5.6, -0.25, [wardrobe 2]),   // room 3 (N-1: the desk under the north window on the new wall, a second wardrobe beside it)
  (9.05, -0.85, 9.95, 0.05, [shower]), (10.2, 1.4, 10.65, 2.05, [WC]), (10.15, 0.3, 10.65, 0.8, [basin]), (10.15, -0.85, 10.65, -0.25, [linen]),   // bath 3 (N-1: y −1.0–2.3; the shower against the new north wall, a linen cupboard beside it)
  (4.4, 4.15, 6.6, 4.75, [desk · computers]), (6.65, 5.3, 7.6, 6.3, [sofa · PlayStation]), (4.4, 5.6, 4.7, 6.3, [TV]),   // kids' room (FF-15)
  (10.45, 5.45, 11.35, 6.4, [shower]), (10.85, 4.45, 11.35, 5.1, [WC]), (11.5, 4.45, 12.05, 4.9, [basin]),   // bath 1 (N-2: the WC and the basin against the step wall y 4.3)
  (0.15, 10.5, 0.75, 12.8, [wardrobe]), (1.9, 10.5, 2.6, 12.0, [wardrobe]), (1.0, 12.2, 2.0, 12.8, [make-up]),   // suite dressing (FF-8: south of the bath)
  (0.15, 8.0, 1.05, 8.9, [shower]), (1.3, 8.0, 1.8, 8.65, [WC]), (0.15, 9.4, 1.65, 10.3, [tub]), (1.9, 9.75, 2.6, 10.3, [basin]),   // suite bath (FF-8: at the north end)
  (1.2, 14.6, 3.0, 16.6, [king bed 1.8 × 2.0]), (0.15, 14.9, 0.65, 15.4, []), (3.2, 14.9, 3.7, 15.4, []), (0.15, 17.3, 1.75, 18.0, [sofa · sitting]),   // suite bedroom
  (10.2, 2.45, 10.65, 3.1, [WC]), (10.3, 3.5, 10.7, 3.9, [pipe chase 0.3 × 0.4 · GF → roof]),   // family WC (FF-16: the toilet compartment in the column) + the wet group's pipe chase in its south-east corner
  (9.05, 4.95, 10.25, 5.4, [basin counter + mirror]),   // the family WC's basin outside, in the basin area on the malqaf's north face against the shaft's wall (FF-17): off the WC door's front (x 9.1–9.8, y 3.975–4.675) and off the leg
  (12.5, 4.5, 13.9, 6.5, [bed 1.4 × 2.0]), (12.9, 6.9, 14.1, 7.5, [desk]), (12.5, 9.3, 14.1, 9.9, [wardrobe]),   // room 1 (N-2: the bed from the step wall y 4.3)
  (12.6, 10.5, 14.0, 12.5, [bed 1.4 × 2.0]), (11.0, 14.2, 12.4, 14.8, [desk]), (13.0, 13.4, 14.1, 14.0, [wardrobe]),   // bedroom 2 (FF-19: y 10.2–15.0, one rectangle)
  (11.5, 16.3, 13.9, 17.2, [sofa · faces the loggia]), (11.8, 17.5, 13.3, 18.2, [table]), (9.05, 15.7, 9.6, 17.2, [TV wall]),   // family living (FF-9: whole again)
  (4.5, 18.3, 8.6, 19.0, [bench · faces the void and the courtyard]),   // loggia
  (0.3, 19.6, 1.3, 21.4, [treadmill]), (1.8, 19.6, 2.6, 21.0, [bike]), (0.3, 22.0, 2.3, 22.8, [bench · weights]), (2.8, 21.0, 3.9, 23.6, [mat]),   // gym (FF-22)
  (12.8, 20.3, 14.1, 21.9, [desk]), (9.1, 21.5, 9.6, 23.6, [bookcase]), (10.5, 23.0, 12.5, 23.8, [sofa]),   // office (FF-22)
)

// ---------- Windows (provisional marks: the owner sets the windows with the facades) ----------
#let windows = (
  // FF-6: the office's north window and the gym's east window removed with the rooms (free areas)
  ((9.4, -1.0), (10.3, -1.0)),   // N-1: on the new north wall · bath 3's north window (FF-15: kept as a high window; the bath has an extract anyway)
  ((4.6, 7.9), (6.2, 7.9)), ((6.7, 7.9), (8.6, 7.9)),   // the north gallery (FF-15): glazed to the courtyard on the liwan's edge beam y 7.9
  ((4.8, -1.0), (6.3, -1.0)), ((6.8, -1.0), (8.3, -1.0)),   // N-1: on the new north wall y −1.0 · bedroom 3 (FF-7): its two windows on the NORTH wall only (the west one its escape casement); no window toward the courtyard (the W2 panes on y 7.9 removed: the free area is there)
  ((0, 8.2), (0, 8.8)), ((0, 11.2), (0, 11.8)),   // suite dressing and bath: small west windows (high)
  ((4.25, 13.5), (4.25, 16.2)), ((4.25, 16.75), (4.25, 17.25)),   // suite bedroom: onto the void and (FF-5: a small one beside its loggia door) onto the loggia
  ((0, 14.0), (0, 14.8)), ((0, 17.0), (0, 17.8)),   // suite bedroom: small west windows (afternoon sun)
  ((8.95, 8.5), (8.95, 10.0)), ((8.95, 10.5), (8.95, 12.5)), ((8.95, 13.3), (8.95, 14.8)),   // east gallery: over the courtyard and the void (FF-12: the gallery ends at y 15.0)
  ((8.95, 15.7), (8.95, 16.5)), ((14.3, 16.9), (14.3, 18.5)), ((11.0, 19.25), (13.0, 19.25)),   // family living (FF-5): onto the void, east, and south over the men's majlis roof
  ((14.3, 5.2), (14.3, 6.8)), ((14.3, 10.6), (14.3, 12.2)), ((14.3, 12.8), (14.3, 14.4)),   // bedrooms 1 and 2 (FF-19): east (the escape casements), bedroom 2 a second one
  ((0, 20.0), (0, 21.5)), ((1.0, 24.0), (3.5, 24.0)),   // gym (FF-22): west and south
  ((14.3, 20.5), (14.3, 22.5)), ((10.0, 24.0), (13.0, 24.0)),   // office (FF-22): east and south
)
#let escape-windows = (("Bedroom 1", (14.3, 5.2), (14.3, 6.8)), ("Bedroom 2", (14.3, 10.6), (14.3, 12.2)), ("Bedroom 3", (4.8, -1.0), (6.3, -1.0)), ("Suite bedroom", (0, 17.0), (0, 17.8)))

// ---------- Walking routes: (name, rect, wall allowance across it) ≥ 1.0 m clear ----------
#let routes = (
  ("Hall", rect-pts(2.75, -1.0, 4.25, 7.9), 0.2), ("North gallery along the courtyard (FF-15; FF-21: to x 10.15)", rect-pts(4.25, 6.5, 10.15, 7.9), 0.2),   // 1.2 clear, from the hall to the east gallery and room 1's door
  ("The gallery's leg west of the malqaf (FF-17: back to y 3.975)", rect-pts(7.75, 3.975, 8.95, 6.5), 0.2), ("East gallery", rect-pts(8.95, 7.9, 10.15, 15.0), 0.2), ("Suite passage", rect-pts(2.75, 7.9, 4.25, 12.9), 0.2),
)

// ---------- Helpers ----------
#let q(p) = (p.at(0), -p.at(1))
#let r2(v) = str(calc.round(v, digits: 2))
#let area(P) = calc.abs(range(P.len()).map(i => { let a = P.at(i); let b = P.at(calc.rem(i + 1, P.len())); a.at(0) * b.at(1) - b.at(0) * a.at(1) }).sum()) / 2
#let zone-area = area(zone) - area(zone-hole)
#let bbox(P) = (calc.min(..P.map(p => p.at(0))), calc.min(..P.map(p => p.at(1))), calc.max(..P.map(p => p.at(0))), calc.max(..P.map(p => p.at(1))))
#let mid(a, b) = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
#let dist(a, b) = calc.sqrt(calc.pow(b.at(0) - a.at(0), 2) + calc.pow(b.at(1) - a.at(1), 2))
#let inside-convex(p, P) = range(P.len()).all(i => { let a = P.at(i); let b = P.at(calc.rem(i + 1, P.len())); (b.at(0) - a.at(0)) * (p.at(1) - a.at(1)) - (b.at(1) - a.at(1)) * (p.at(0) - a.at(0)) >= -0.001 })
#let inside-cw(p, P) = range(P.len()).all(i => { let a = P.at(i); let b = P.at(calc.rem(i + 1, P.len())); (b.at(0) - a.at(0)) * (p.at(1) - a.at(1)) - (b.at(1) - a.at(1)) * (p.at(0) - a.at(0)) <= 0.001 })
#let inside-rect(p, P) = inside-convex(p, P) or inside-cw(p, P)   // the rectangles are written clockwise in the y-south frame
#let inside-room(p, r) = r.parts.any(P => inside-rect(p, P))
#let inside-zone(p) = zone-parts.any(P => inside-rect(p, P))
#let box-overlap(a, b, eps: 0.001) = calc.min(a.at(2), b.at(2)) - calc.max(a.at(0), b.at(0)) > eps and calc.min(a.at(3), b.at(3)) - calc.max(a.at(1), b.at(1)) > eps
#let is-rect(P) = P.len() == 4 and calc.abs(P.at(0).at(1) - P.at(1).at(1)) < 1e-6 and calc.abs(P.at(1).at(0) - P.at(2).at(0)) < 1e-6
// clear area ≈ axes minus half a wall along every edge: 0.125 on the outer walls (the outline and the walls onto the courtyard, the void and the open roof), 0.10 inside, 0 on an open edge
#let outer-edges = (((0, -1.0), (0, 24.0)), ((0, -1.0), (10.775, -1.0)), ((10.775, -1.0), (10.775, 4.3)), ((10.775, 4.3), (14.3, 4.3)), ((14.3, 4.3), (14.3, 24.0)), ((0, 24.0), (4.25, 24.0)), ((8.95, 24.0), (14.3, 24.0)), ((4.25, 19.25), (4.25, 24.0)), ((8.95, 19.25), (8.95, 24.0)), ((4.25, 24.0), (8.95, 24.0)),   // FF-22: to y 24; the walls onto the south court are outside walls
  ((4.25, 7.9), (4.25, 16.65)), ((8.95, 7.9), (8.95, 16.65)), ((4.25, 7.9), (8.95, 7.9)), ((4.25, 16.65), (8.95, 16.65)))
#let open-edges = (((2.75, 2.2), (2.75, 3.75)), ((4.25, 19.25), (8.95, 19.25)), ((2.75, 11.0), (2.75, 11.8)), ((8.95, 15.0), (10.15, 15.0)), ((4.25, 6.6), (4.25, 7.8)), ((5.0, 6.5), (6.4, 6.5)), ((8.95, 4.1), (8.95, 5.4)))   // FF-17: the basin area open to the leg · FF-15: the hall → the north gallery, the kids' room's opening · FF-5: the gallery open into the family living
#let on-seg(p, a, b) = calc.abs(dist(a, p) + dist(p, b) - dist(a, b)) < 1e-6
#let edge-t(a, b) = { if open-edges.any(((c, d)) => on-seg(a, c, d) and on-seg(b, c, d)) { 0.0 } else if outer-edges.any(((c, d)) => on-seg(a, c, d) and on-seg(b, c, d)) { 0.125 } else { 0.10 } }
#let clear-approx(P) = area(P) - range(P.len()).map(i => { let a = P.at(i); let b = P.at(calc.rem(i + 1, P.len())); dist(a, b) * edge-t(a, b) / 2 }).sum()
#let colours = (circ: rgb("#f2efe8"), family: rgb("#f6e3c0"), suite: rgb("#efe0cf"), wet: rgb("#cfe6ef"), gym: rgb("#d9e4f2"), office: rgb("#e3e8d4"), open: rgb("#e4eedb"), free: rgb("#f4f1ea"))
#let green = rgb("#2f6b4f")
#let red = rgb("#b5452f")

// ---------- Checks ----------
#let issues = {
  let out = ()
  for r in rooms { if not r.pts.all(p => inside-zone(p)) { out.push(r.name + " leaves the buildable zone") } }
  let parts = ()
  for r in rooms + fixed { for P in r.at("parts", default: (r.pts,)) { parts.push((r.name, P)) } }
  for i in range(parts.len()) { for j in range(i + 1, parts.len()) { let (na, A) = parts.at(i); let (nb, B) = parts.at(j); if na != nb and box-overlap(bbox(A), bbox(B)) { out.push(na + " overlaps " + nb) } } }
  let free = zone-area - (rooms + fixed).map(r => area(r.pts)).sum()
  if calc.abs(free) > 0.01 { out.push("unassigned area " + r2(free) + " m²") }
  for (i, f) in furniture.enumerate() {
    let fb = (f.at(0), f.at(1), f.at(2), f.at(3)); let c = ((f.at(0) + f.at(2)) / 2, (f.at(1) + f.at(3)) / 2)
    if not rooms.any(r => r.col != "circ" and inside-room(c, r)) { out.push("furniture " + repr(f.at(4)) + " not in a room") }
    for g in furniture.slice(i + 1) { if box-overlap(fb, (g.at(0), g.at(1), g.at(2), g.at(3))) { out.push("furniture " + repr(f.at(4)) + " overlaps " + repr(g.at(4))) } }
    for (n, P, w) in routes { if box-overlap(fb, bbox(P)) { out.push("furniture " + repr(f.at(4)) + " in the route " + n) } }
  }
  for d in doors.filter(d => not d.open) {
    let w = dist(d.a, d.b); let (ix, iy) = d.into
    let sq = (d.a, d.b, (d.b.at(0) + ix * w, d.b.at(1) + iy * w), (d.a.at(0) + ix * w, d.a.at(1) + iy * w))
    for f in furniture { if box-overlap(bbox(sq), (f.at(0), f.at(1), f.at(2), f.at(3))) { out.push("door " + repr(d.label) + " swing hits " + repr(f.at(4))) } }
  }
  for r in rooms.filter(r => r.col != "circ" and r.col != "free") { if not doors.any(d => d.room == r.name) { out.push(r.name + " has no door") } }   // FF-6: the free areas have no door
  for d in doors {
    let m = mid(d.a, d.b); let p = (m.at(0) - d.into.at(0) * 0.3, m.at(1) - d.into.at(1) * 0.3)
    let ok = if d.from == "circ" { rooms.filter(r => r.col == "circ").any(r => inside-room(p, r)) } else { inside-room(p, room(d.from)) }
    if not ok { out.push("door " + repr(d.label) + " not reached from " + d.from) }
  }
  for (n, P, w) in routes { let (x0, y0, x1, y1) = bbox(P); if calc.min(x1 - x0, y1 - y0) - w < 1.0 - 1e-6 { out.push("route " + n + " under 1.0 m clear") } }
  out
}
#let circ-area = rooms.filter(r => r.col == "circ").map(r => area(r.pts)).sum()
#let H(t) = text(9.5pt, weight: "bold", fill: green, t)

// ================= PAGE · plan + rooms + checks =================
#text(15pt, weight: "bold", fill: green)[First floor · N-2 · the step wall y 4.30 on both floors: the set-out test passes (0.44 m from the lane wall as built)]
#h(8pt) #text(8pt, fill: gray)[Taif / Palm House · V11-idea (branch idea-ne-corner, 1 Dec 2026, DRAFT) · ONLY on the buildable area of studies/ff_buildable.typ · CSV coordinates (x east, y south) · wall centre lines · north up]
#v(-2pt)
#text(9.5pt, weight: "bold")[N-2 (3 Dec 2026): the STEP WALL y 3.975 → 4.30 (x 10.775–14.3) on both floors, Group 1's fix (b): the step corner (14.3, 4.3) 1.07 / 0.44 m; the tightest point now the north wall's east end (10.775, −1.0): 1.03 / 0.40 m (PASS by 4 mm); bedroom 1's north arm y 4.3–6.5, its bath's north wall on the step wall east of x 10.775 (a 0.425 × 0.325 corner at the shower where the y 3.975 line against the family WC stays), beam B-S from y 4.3; on the GF the passage's north part, the outside door and the maid bath follow; the laundry's door no longer fits (reported) · N-1 (3 Dec 2026): the WHOLE NORTH WALL 1.0 m NORTH on both floors (y 0 → −1.0 along x 0–10.775, the step's wall x 10.775 extended; negative y, the frame unchanged; Group 1: north 3.29 m deed / 4.29 m as built, the car test 0.99 ≥ 0.5, no projection): the HALL grows north and takes the strip north of the lift (x 0–2.25 × y −1–0), BEDROOM 3 x 4.25–8.95 × y −1.0–3.975 (4.5 × 4.75 clear) with its two north windows on the new wall, its BATH column y −1.0–2.3 (1.625 × 3.075 clear: the shower on the new wall, a linen cupboard; a store niche is the alternative); the lift, the stair, the courtyard, the liwans, the malqaf, the step wall and the east band unchanged · FF-22 (3 Dec 2026): the MEN'S MAJLIS BAND (y 19.25–24) BUILT ON: the GYM west x 0–4.25 (4.0 × 4.525 clear, door on its east wall from the court beside the suite bedroom's loggia door, windows west / south, slab ≈ 5 kN/m²), the OFFICE east x 8.95–14.3 (5.125 × 4.525 clear, door on its west wall from the court beside the family living's loggia door, windows east / south, its west wall on the new beam B-U over the open majlis), the SOUTH COURT x 4.25–8.95 OPEN TO THE SKY between them (a roof terrace: waterproofing, falls to drains, parapet / railing on y 24; the loggia keeps its open south side, the winter sun still reaches it; an optional light pergola dashed); on the GF the serving / guest line y 17.5 → 17.8 (the guest WC 2.8 × 1.25 clear) · FF-21 (3 Dec 2026): BEDROOM 1's west wall ONE straight line on x 10.15 from y 6.5 to 10.2 (the 0.2 jog gone, in line with the east gallery's wall; 20.66 m² on axes); the hall piece south of the malqaf x 8.95–10.15 (≈ 1.0 clear like the gallery); beams: B-E shortened to y 6.5, B-G extended north to y 6.5; on the GF (design_gf.typ, studies/guest_wing.typ): the guest WC ONE rectangle x 1.25–4.25 × y 17.5–19.25 on the y 17.5 and y 19.25 lines, the riwaq ends at y 17.5 with a decorative tree; the owner's suite NOT touched · FF-19 (3 Dec 2026): BEDROOM 2's BATH REMOVED (no bath for bedroom 2, its area joins the bedrooms); the bedroom 1 / 2 wall y 9.3 → 10.2, the BALANCE line (clear areas by the study's rule: bedroom 1 ≈ 19.2, bedroom 2 ≈ 19.0 m²; the owner's ≈ 10.3 would give 19.6 / 18.6): bedroom 1 = its north arm east of its bath + x 10.15/10.35–14.3 × y 6.5–10.2, bedroom 2 = x 10.15–14.3 × y 10.2–15.0, ONE CLEAN RECTANGLE (3.925 × 4.6 clear), door from the east gallery, two east windows; bedroom 1's bath, door and east windows unchanged; beams: B-F to y 10.2 (x 8.95 → 14.3 over B-G, it props B-G), B-H and B-K removed · FF-18 (3 Dec 2026): BEDROOM 1 extends south, y 8.2 → 9.3 (the GF maid room's south wall line; bath, door, east windows unchanged); BEDROOM 2 shifts south and takes the free east space, y 9.3–15.0 (its south wall on the GF kitchen / dining wall), its BATH KEPT and moved with it to the room's north end on the wet wall x 10.15 (y 9.3–11.5, door from inside), its door from the east gallery (y 12.0–12.9), east windows; the free east space removed; beams: B-F to y 9.3 (x 10.15 → 11.975), B-H to y 11.5 (x 8.95 → 14.3, it props B-G), B-K x 11.975 y 9.3 → 11.5; B-I removed · FF-17 (3 Dec 2026, a correction): the L gallery was right: the LEG back to x 7.75–8.95 × y 3.975–6.5 (no extension, the basin bay removed), ROOM 3 whole again (x 4.25–8.95 × y 0–3.975); the FAMILY WC's toilet compartment stays north in the column (y 2.3–3.975) with its DOOR on its SOUTH wall y 3.975 (x 9.1–9.8) from the BASIN AREA below it on the malqaf's north face (x 8.95–10.35 × y 3.975–5.5, open to the leg, no door: the basin counter with a mirror on the shaft's wall, clear of the door's swing and the leg); the x 8.95 door closed; beams: B-P back to y 3.975 → 6.5 (no cantilever), B-T only x 8.95 → 10.775 · FF-16 (3 Dec 2026): ROOM 3's BATH COLUMN SPLIT in two: bath 3 in the NORTH part (x 8.95–10.775 × y 0–2.3: WC, basin, shower; door from inside room 3), the FAMILY WC's TOILET compartment in the SOUTH part (y 2.3–3.975, the toilet only; door on x 8.95 at y 3.1–3.8 straight off the LEG, which is extended north to y 3.0 out of room 3's south-east corner); the family WC's BASIN OUTSIDE: a bay x 7.75–8.95 × y 2.3–3.0 at the head of the leg, on the wall you face walking up it (a counter with a mirror), open to the leg; the old WC space on the malqaf's north face JOINS THE LEG (a nook x 8.95–10.35 × y 3.975–5.5); the pipe chase in the toilet compartment's south-east corner; beams: B-P extended north to y 2.3 (on B1 at y 3.0, 0.7 m cantilever), B-T y 2.3 (x 7.75 → 10.775) added · FF-15 (3 Dec 2026): the NORTH ZONE re-planned round the malqaf (no outline change, sizes later): the NORTH GALLERY along the courtyard x 4.25–10.35 × y 6.5–7.9 (1.2 clear, its south edge on the liwan's edge beam y 7.9, glazed to the courtyard) from the stair hall to the east gallery and room 1's door, with a LEG north on the malqaf's west side x 7.75–8.95 × y 3.975–6.5 (1.0 clear) ending at the family WC; ROOM 3 the full width x 4.25–8.95 × y 0–3.975 (north windows only), its BATH the column north of the malqaf x 8.95–10.775 × y 0–3.975 (door from inside room 3); the FAMILY WC on the malqaf's north face x 8.95–10.35 × y 3.975–5.5 (door from the leg); the KIDS' ROOM (playroom, no bath) x 4.25–7.75 × y 3.975–6.5 with a wide opening from the gallery; ROOM 1's BATH on the malqaf's east face x 10.35–12.2 × y 3.975–6.5 (door from inside room 1), room 1 keeps the rest; no bath / WC window (mechanical extract ducted up beside the malqaf), one pipe chase 0.3 × 0.4 in the WC's corner, GF → roof; doors: rooms 0.90, baths / WC 0.70; beams B-O, B-P, B-Q (upstand), B-R, B-S added, B-E extended, B-C shortened, B-A / B-D / B-N removed · FF-14 (2 Dec 2026): the FAMILY WC moves into BEDROOM 3's SOUTH-EAST CORNER, x 7.25–8.95 × y 3.0–5.1 (1.5 × 1.9 clear: WC + small basin), back to back with bath 3 on x 8.95 (pipes down that wall to the GF laundry, wet over wet), its door on its south wall y 5.1 from the free area / the route (not from bedroom 3); its north wall on the EXISTING beam B1 (y 3.0) instead of y ≈ 3.3 on a new 4.7 m one, so only one new beam, B-N (x 7.25, y 3.0 → 5.1, on B1 and the GF wall y 5.1); B-L removed. No outside wall: a mechanical extract (a duct in the x 8.95 wall to the roof, or to the malqaf service shaft later). Bedroom 3 keeps the rest (an L round the WC). The old WC place joins the free east space: one clean rectangle x 10.15–14.3 × y 12.4–15.0 · FF-13 (2 Dec 2026): BEDROOMS 1 and 2 at least 4.0 m CLEAR deep, taking from the free east space: bedroom 1's south wall y 7.9 → 8.2, bedroom 2 y 8.2–12.4 with its bath (y 8.2–10.4) on the wet wall, the family WC below it (y 12.4–15.0: lengthened to the GF wall so that no sliver is left), the free east space x 11.975–14.3 × y 12.4–15.0; the beams B-F (now x 10.15 → 14.3 on y 8.2), B-H (y 10.4), B-I (y 12.4), B-K (to y 10.4), B-L (y 12.4 → 15.0) moved, B-J gone · FF-12 (2 Dec 2026, a STRONG building): WALLS ALIGNED onto the ground floor's walls: bedroom 3's south wall y 4.9 → 5.1 (the free area by the courtyard y 5.1–7.9), the family living's north wall y 15.5 → 15.0 (the gallery and the free east area end at y 15.0), the bath 2 / family WC east wall x 11.95 → 11.975; a BEAM (RC downstand in the GF ceiling, B-A … B-M, studies/structure.typ) under every other first-floor wall that has no ground-floor wall under it; no new column (every beam bears on a GF wall or on another beam); the dashed lines on the plan · FF-11 (2 Dec 2026): BEDROOM 2 NORTH right next to bedroom 1 (x 10.15–14.3 × y 7.9–11.7, its north wall on y 7.9; east windows; door from the gallery), its BATH in the family WC's place (x 10.15–11.95 × y 7.9–10.1, door from inside bedroom 2), the FAMILY WC one step south in bedroom 2's old bath's place (x 10.15–11.95 × y 11.7–13.9, door from the gallery, the same wet wall x 10.15), bedroom 2's old place FREE (to design), left empty; nothing else moves · FF-10 (2 Dec 2026): BEDROOM 1 NORTH (x 10.35–14.3 × y 3.975–7.9: the free east area + the east hall's band; east windows; door on x 10.35 at its south end from the hall piece south of the malqaf), its BATH in the family WC's place extended east to x 11.55 (x 8.95–11.55 × y 3.975–5.5, 2.4 × 1.325 clear, door from inside bedroom 1 on y 5.5), the FAMILY WC in bedroom 1's old bath's place off the gallery (x 10.15–11.95 × y 7.9–10.1), the ROUTE from the stair hall to the gallery SOUTH of the malqaf through the free area by the courtyard (its west side open to the hall) and the hall piece x 8.95–10.35 × y 6.5–7.9, 1.2 clear; bedroom 1's old place FREE (to design) · FF-9: the wet rooms gather round the MALQAF (a shared service shaft there later): BEDROOM 3's BATH south within its strip, on the room's south wall (x 8.95–10.775 × y 1.775–3.975, over the GF laundry, door from inside the room; the strip north of it joins the room with its north window); the FAMILY WC between bedroom 3 and the malqaf (x 8.95–10.35 × y 3.975–5.5, 1.2 × 1.325 clear: WC + a small basin, back to back with the bath on y 3.975, door from the east hall's band x 10.35); the east hall keeps its 1.0 m route east of the shaft to the gallery; the family WC by the living removed, the family living one clean rectangle again · FF-8 (1 Dec 2026): the FAMILY WC removed from the north-east: BEDROOM 3's BATH there (x 8.95–10.775 × y 0–2.2, over the GF laundry, door from inside the room), the rest a nook of bedroom 3 (its old bath corner joins the room: a clean 4.7 × 4.9 + the nook); a NEW FAMILY WC beside the family living's north-west part at the gallery's end (x 10.15–11.55 × y 15.5–17.5, 1.2 × 1.8 clear, its wet wall x 10.15, door from the living); the OWNER'S SUITE re-ordered: the PASSAGE on the x 2.75 line (x 2.75–4.25 × y 7.9–12.9), the BATH at the north end (x 0–2.75 × y 7.9–10.4, pipes into the GF utility room), the DRESSING south of it (y 10.4–12.9, open to the passage), the bedroom unchanged · FF-7 (1 Dec 2026): BEDROOM 3 moved NORTH against the north wall (x 4.25–8.95 × y 0–4.9, the same size): its windows and the escape casement on the north wall only, NO window toward the courtyard, door from the hall, its bath on its east wall at the south end (pipes down the x 8.95 wall into the GF laundry); the FREE area south of it beside the courtyard (x 4.25–8.95 × y 4.9–7.9, its south face on y 7.9); nothing else moves · FF-6: the OFFICE (x 4.25–8.95 × y 0–3) and the GYM (x 11.55–14.3 × y 3.975–7.9) REMOVED from the first floor (later on top of the men's majlis, still not buildable for now): their areas FREE, to design: no rooms, no doors, no furniture, hatched light; nothing else moves · FF-5: the WEST SERVICE SHAFT removed on both floors (its area to the suite dressing / the GF utility room); the LOGGIA with two doors (west from the owner's bedroom, east from the family living) and its glazed doors to the void; the FAMILY LIVING east of the loggia (x 8.95–14.3 × y 15.5–19.25, the gallery opens straight into it; windows east and south); BEDROOM 3 north in the family living's old place (x 4.25–8.95 × y 3–7.9, door from the hall, windows south over the courtyard, its bath on its east wall at the north end, pipes down the x 8.95 wall into the GF laundry). Everything else as FF-4; sizes later]
#v(2pt)
#grid(columns: (auto, 1fr), column-gutter: 14pt,
  cetz.canvas(length: plan-scale, {
    import cetz.draw: *
    let poly(P, ..args) = line(..P.map(q), close: true, ..args)
    for (n, P) in not-buildable { poly(P, fill: luma(238), stroke: (paint: luma(185), dash: "dashed")); let (x0, y0, x1, y1) = bbox(P); content(q(((x0 + x1) / 2, (y0 + y1) / 2)), text(5pt, fill: gray, n)) }
    for (l, P) in below { poly(P, stroke: (paint: rgb("#8a5a2b"), dash: "dotted", thickness: 0.6pt)) }
    for r in rooms { poly(r.pts, fill: colours.at(r.col), stroke: 0.6pt + rgb("#3d4a45")); if r.col == "free" { let (x0, y0, x1, y1) = bbox(r.pts); let k = 0.4; while k < (x1 - x0) + (y1 - y0) { line(q((calc.min(x0 + k, x1), y0 + calc.max(0, k - (x1 - x0)))), q((x0 + calc.max(0, k - (y1 - y0)), calc.min(y0 + k, y1))), stroke: 0.3pt + luma(170)); k += 0.4 } } }   // FF-6: the free areas hatched light
    for f in fixed { poly(f.pts, fill: luma(205), stroke: 0.6pt + rgb("#3d4a45")); let (x0, y0, x1, y1) = bbox(f.pts); content(q(((x0 + x1) / 2, (y0 + y1) / 2)), box(width: (x1 - x0) * plan-scale * 0.95, align(center, text(4.6pt, f.name)))) }
    for (x0, y0, x1, y1, l) in furniture { rect(q((x0, y0)), q((x1, y1)), fill: white.transparentize(25%), stroke: (paint: luma(110), thickness: 0.4pt, dash: "dashed")); content(q(((x0 + x1) / 2, (y0 + y1) / 2)), angle: if (y1 - y0) > (x1 - x0) * 1.3 { 90deg } else { 0deg }, text(4pt, fill: luma(80), l)) }
    for (a, b) in windows { line(q(a), q(b), stroke: 2.4pt + rgb("#1f7a99")) }
    for d in doors { line(q(d.a), q(d.b), stroke: (paint: red, thickness: if d.open { 1.2pt } else { 3pt })); if not d.open { let w = dist(d.a, d.b); let (ix, iy) = d.into; line(q(d.a), q((d.a.at(0) + ix * w, d.a.at(1) + iy * w)), stroke: (paint: red, thickness: 0.4pt)) } }
    for (n, P, w) in routes { poly(P, stroke: (paint: green, thickness: 0.5pt, dash: "dotted")) }
    for (a, b) in beams { line(q(a), q(b), stroke: (paint: rgb("#c46a1f"), thickness: 1.4pt, dash: "dashed")) }
    rect(q((4.5, 19.25)), q((8.7, 20.6)), stroke: (paint: gray, thickness: 0.6pt, dash: "dashed")); content(q((6.6, 19.95)), text(4.6pt, fill: gray)[optional light pergola · loggia → the two doors (FF-22)])   // FF-22   // FF-12: the beams in the GF ceiling under the FF walls
    poly(zone, stroke: 1.8pt + rgb("#3d4a45")); poly(zone-hole, stroke: 1.8pt + rgb("#3d4a45"))
    for r in rooms { let (x0, y0, x1, y1) = bbox(r.pts); let c = if r.name == "East hall" { (10.95, 5.9) } else if r.name == "Hall (top of the stair)" { (3.5, 5.0) } else if r.name == "Suite dressing" { (2.9, 8.5) } else if r.name.starts-with("Bedroom") and not r.name.contains("bath") { (13.1, (y0 + y1) / 2 + 0.3) } else { ((x0 + x1) / 2, (y0 + y1) / 2) }; content(q(c), box(width: 2.6cm, align(center, text(5.6pt, weight: "bold")[#r.name\ #text(weight: "regular")[#r2(area(r.pts)) · ≈ #r2(clear-approx(r.pts)) clear]]))) }
    line(q((0, 25.2)), q((5, 25.2)), stroke: 1.2pt); content(q((2.5, 25.6)), text(5.5pt)[0 — 5 m])
  }),
  [
    #set text(6.4pt)
    #H[Rooms (on axes · ≈ clear, wall centre lines)]
    #table(columns: (auto, auto, auto, auto), stroke: none, inset: 2pt, fill: (_, y) => if calc.even(y) { rgb("#efece4") },
      [*Room*], [*w × d (m)*], [*m² axes*], [*≈ clear*],
      ..rooms.map(r => ([#r.name], [#if is-rect(r.pts) { let (x0, y0, x1, y1) = bbox(r.pts); r2(x1 - x0) + " × " + r2(y1 - y0) } else { "polygon" }], [#r2(area(r.pts))], [#r2(clear-approx(r.pts))])).flatten(),
      [*Rooms (indoor + the loggia), the free areas included*], [], [*#r2(rooms.map(r => area(r.pts)).sum())*], [],
      [of which free, to design], [], [#r2(rooms.filter(r => r.col == "free").map(r => area(r.pts)).sum(default: 0))], [#r2(rooms.filter(r => r.col == "free").map(r => clear-approx(r.pts)).sum(default: 0))],   // FF-18: no free room left
      [Stair, lift, the two shafts], [], [#r2(fixed.map(f => area(f.pts)).sum())], [],
      [*Buildable zone*], [], [*#r2(zone-area)*], [],
    )
    #v(4pt)
    #if issues.len() == 0 { text(fill: green, weight: "bold")[✓ Every room inside the buildable zone · no overlaps · no unassigned area · furniture inside its room, not overlapping, out of the routes · door swings clear · every room has a door reached from circulation · routes ≥ 1.0 m clear] } else { block(fill: rgb("#fbe3dd"), inset: 5pt, radius: 2pt)[#text(fill: red, weight: "bold")[WARNING]\ #issues.map(i => [• #i]).join(linebreak())] }
    #v(4pt)
    #H[What moved to fit, and what to look at]
    - *The hall ↔ the east* (FF-15): the hall opens (x 4.25, y 6.6–7.8, no leaf) into the NORTH GALLERY along the courtyard (x 4.25–10.35 × y 6.5–7.9, 1.2 clear, its south edge on the liwan's edge beam y 7.9, glazed to the courtyard), which runs on into the east gallery at y 7.9 and ends at room 1's door (x 10.15, 0.90; FF-21: its east end x 8.95–10.15, 1.0 clear); its LEG turns north on the malqaf's west side (x 7.75–8.95 × y 3.975–6.5, 1.0 clear; FF-17: back to its FF-15 extent) to the basin area on the malqaf's north face, which opens off it (x 8.95, y 4.1–5.4, no leaf); it does not reach the north wall.
    - *Round the malqaf* (FF-15 … FF-17): the bath column north of the malqaf x 8.95–10.775 split in two: *bath 3* north (y 0–2.3, 1.625 × 2.075 clear: WC, basin, shower; door from inside room 3 at y 1.2–1.9; its north window kept high), the *family WC's toilet* south (y 2.3–3.975, 1.625 × 1.475 clear; its door on its south wall y 3.975, x 9.1–9.8, from the basin area); the *basin area* on the malqaf's north face (x 8.95–10.35 × y 3.975–5.5, 1.3 × 1.3 clear, open to the leg, no door; the counter with a mirror on the shaft's wall, clear of the WC door's swing and of the leg); *room 1's bath* on the malqaf's east face (x 10.35–12.2 × y 3.975–6.5, 1.65 × 2.3 clear, door from inside room 1). No bath or WC window: a mechanical extract ducted up beside the malqaf; the *pipe chase* 0.3 × 0.4 in the toilet compartment's south-east corner against the laundry wall x 10.775, GF → roof, outside the shaft. *Room 3* whole, x 4.25–8.95 × y −1.0–3.975 (N-1: 1.0 m deeper north, 4.5 × 4.75 clear; north windows only, door from the hall); its *bath* y −1.0–2.3 (1.625 × 3.075 clear). *The kids' room* (playroom, no bath) x 4.25–7.75 × y 3.975–6.5, a wide opening 1.40 from the gallery.
    - *Room 1* (FF-10 … FF-19): x 10.35–14.3 × y 3.975–10.2 less its bath (20.38 m² on axes, ≈ 19.2 clear: 1.975 × 2.425 clear east of the bath, the full width 3.925 south of it, 6.0 m deep in all); east windows kept; its door 0.90 from the gallery's east end; FF-21: its west wall one straight line on x 10.15 (20.66 m² on axes). *Room 2* (FF-19): one clean rectangle x 10.15–14.3 × y 10.2–15.0 (19.92 m² on axes, 3.925 × 4.6 ≈ 19.0 clear), no bath, its door from the east gallery (y 12.0–12.9), two east windows. The dividing wall y 10.2 is the balance line (equal clear areas to 0.3 m²).
    - *Structure* (FF-12 … FF-22): every first-floor wall stands on a ground-floor wall or on a beam (the orange dashed lines; studies/structure.typ). FF-21: B-E shortened to y 3.975 → 6.5 (it ends on the GF malqaf chamber's south wall), B-G extended north to y 6.5 (1.4 m over the service passage, on the chamber's south wall and the kitchen's north wall) under bedroom 1's straight west wall. FF-19: B-F to y 10.2 (x 8.95 → 14.3 over B-G: the bedroom 1 / 2 wall across the GF kitchen ceiling; it props B-G at y 10.2); B-H and B-K removed with bath 2. FF-18: B-F to y 9.3 (x 10.15 → 11.975, bedroom 1's south wall over the kitchen; east of x 11.975 it stands on the GF maid room's wall), B-H to y 11.5 (bath 2's south wall; x 8.95 → 14.3 over B-G so that it still props B-G, and it carries B-K), B-K x 11.975 y 9.3 → 11.5 (bath 2's east wall, on the GF maid suite's corner and B-H); B-I removed (no wall on y 12.4 any more). FF-17: B-P back to x 7.75, y 3.975 → 6.5 (on B-O, the GF wall y 5.1 and B-Q, no cantilever); B-T y 2.3 only x 8.95 → 10.775 (the bath 3 / WC split wall, on the laundry walls); B1 carries nothing from the FF again. FF-15: B-O y 3.975 (room 3's south line, hidden by the women's majlis ceiling like B1), B-Q y 6.5 (the gallery's north wall over the liwan: an UPSTAND, flush soffit, the liwan's sky view kept), B-R y 6.5 x 10.775–14.3 and B-S x 12.2 (bath 1's walls), B-E extended to y 3.975 (the whole x 10.35 line), B-C shortened to x 10.775 (no cantilever); B-A, B-D and B-N removed; B1 carries no wall now. The long one is still B-G (7.1 m, propped by B-I); no new column.
    - *Doors* (FF-15): rooms 0.90 (room 1 1.20 → 0.90, the suite bedroom 0.80 → 0.90), baths and the WC 0.70 (the suite bath 0.80 → 0.70). *The suite* (FF-8): the passage on the x 2.75 line, the bath north, the dressing south. The east gallery, the family living, the loggia and the suite: unchanged; the men's majlis band is built on (FF-22): the gym west, the office east, the south court open to the sky between them.
    - *Over the men's majlis* (FF-22): the *gym* x 0–4.25 × y 19.25–24 (4.0 × 4.525 clear, 20.19 m² on axes) south of the owner's bedroom, its door 0.90 on its east wall from the court (y 19.5–20.4) right beside the bedroom's loggia door, windows west and south; the *office* x 8.95–14.3 (5.125 × 4.525 clear, 25.41 m²) south of the family living, its door 0.90 on its west wall from the court right beside the living's loggia door, windows east and south; the *south court* x 4.25–8.95 (4.5 × 4.525 clear, 22.33 m²) between them open to the sky: a roof terrace over the men's majlis (waterproofing, falls to drains, a parapet / railing on y 24), the loggia's south side open onto it, an optional light pergola over the strip from the loggia to the two doors. Structure: the gym's east wall on the existing beam B19 (C19 → C20), the office's west wall on the new B-U (x 8.95, y 19.25 → 24, on the majlis north wall and the south wall), the other walls on the GF walls; the gym slab ≈ 5 kN/m².
    - Windows, furniture and the escape casements (bedrooms 1–2 east, bedroom 3 the east W2 pane, the suite's west window) are provisional; sizes later.
  ],
)
