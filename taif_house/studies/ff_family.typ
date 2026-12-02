// ff_family.typ · Taif / Palm House · V11-idea · FF-4 (1 Dec 2026, branch idea-ne-corner): the FIRST VERSION of the new first floor (compile THIS file)
// ONE study for the whole first floor (the old family-part study and studies/ff_suite.typ are replaced). Rooms in data/rooms_ff.csv (kept in step: design_ff.typ checks them room for room).
// The first floor stands ONLY on the buildable area of studies/ff_buildable.typ (FF-3): the ground floor's outline (0, 0) → (10.775, 0) → (10.775, 3.975) → (14.3, 3.975) → (14.3, 24) → (0, 24)
// less the courtyard (x 4.25–8.95 × y 7.9–13), the double-height void (y 13–16.65) and, for now, the men's majlis band (y 19.25–24). The malqaf shaft and the west service shaft are kept.
// NORTH = shared, by the stair · WEST = the owner's suite · EAST = the children · SOUTH = the loggia. A first version: sizes later. Coordinates: CSV frame (x east, y south), wall centre lines.
#import "@preview/cetz:0.4.2"
#set page(paper: "a4", flipped: true, margin: 10mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 7.2pt)
#let rect-pts(x0, y0, x1, y1) = ((x0, y0), (x1, y0), (x1, y1), (x0, y1))

// ---------- The zone: the buildable area + the two shafts and the stair / lift (fixed) ----------
#let zone = ((0, 0), (10.775, 0), (10.775, 3.975), (14.3, 3.975), (14.3, 19.25), (0, 19.25))   // the outer boundary; the courtyard + void (x 4.25–8.95 × y 7.9–16.65) is a hole in it
#let zone-hole = ((4.25, 7.9), (8.95, 7.9), (8.95, 16.65), (4.25, 16.65))
#let zone-parts = (rect-pts(0, 0, 10.775, 7.9), rect-pts(10.775, 3.975, 14.3, 7.9), rect-pts(0, 7.9, 4.25, 19.25), rect-pts(8.95, 7.9, 14.3, 19.25), rect-pts(4.25, 16.65, 8.95, 19.25))   // convex pieces for the inside test
#let plan-scale = 0.6cm
#let proj-x = 4.25   // FF-4 / FF-2: NO projection: nothing beyond the riwaq line x 4.25 over the courtyard or the void (sections.typ asserts this against the CSV)
#let columns = ()    // no edge beam over the void, no columns (FF-12: no new column either: every new beam bears on a GF wall or on another beam)
// FF-12 (2 Dec 2026): the BEAMS under the first-floor walls that have no ground-floor wall under them (RC downstands in the GF ceiling; studies/structure.typ B-A … B-M); presentation.typ draws them dashed on both plans
#let beams = (((8.95, 1.775), (10.775, 1.775)), ((8.95, 3.975), (10.775, 3.975)), ((8.95, 5.5), (11.55, 5.5)), ((11.55, 3.975), (11.55, 5.5)), ((10.35, 5.5), (10.35, 7.9)), ((10.15, 8.2), (14.3, 8.2)), ((10.15, 7.9), (10.15, 15.0)), ((10.15, 10.4), (14.3, 10.4)), ((8.95, 12.4), (14.3, 12.4)), ((11.975, 9.3), (11.975, 10.4)), ((8.95, 15.0), (8.95, 16.65)), ((4.25, 3.0), (8.95, 3.0)), ((7.25, 3.0), (7.25, 5.1)))   // FF-14: B-L removed (no wall on it any more); B1 (y 3.0, the existing women's majlis ceiling beam) and the new B-N (x 7.25) under the family WC's walls · FF-13: B-F on y 8.2, B-H y 10.4, B-I y 12.4, B-K to y 10.4; B-J gone

// ---------- Fixed inside the zone (rising from the ground floor) ----------
#let fixed = (
  (name: "Stair (arrives at its north end · flipped)", pts: rect-pts(0, 2.2, 2.75, 7.9)),
  (name: "Lift shaft", pts: rect-pts(0, 0, 2.25, 2.2)),
  // FF-5 (1 Dec 2026): the west service shaft (x 0–1.5 × y 9.2–10.4) REMOVED on both floors: its area joins the suite dressing
  (name: "Air tower", pts: rect-pts(8.95, 5.5, 10.35, 6.5)),   // the MALQAF SHAFT over its GF chamber (1.4 × 1.0 on axes = 1.2 × 0.8 clear, the smallest L5 section); the east hall wraps round it
)

// ---------- Ground floor below (dotted) and the not-buildable areas (grey) ----------
#let below = (
  ([GF women's majlis], rect-pts(4.25, 0, 8.95, 5.1)), ([GF north liwan (slab +3.6, B2′)], rect-pts(4.25, 5.1, 8.95, 7.9)),
  ([GF laundry], rect-pts(8.95, 0, 10.775, 5.1)), ([GF malqaf chamber], rect-pts(8.95, 5.1, 10.775, 6.5)), ([GF service passage], rect-pts(8.95, 3.975, 14.3, 7.9)),
  ([GF hospitality kitchen], rect-pts(0, 10.4, 2.75, 12.9)), ([GF riwaq], rect-pts(2.75, 0, 4.25, 19.25)),
  ([GF kitchen], rect-pts(8.95, 7.9, 14.3, 15.0)), ([GF dining], rect-pts(8.95, 15.0, 14.3, 19.25)), ([GF back liwan (slab +3.6, B3′)], rect-pts(4.25, 16.65, 8.95, 19.25)),
)
#let not-buildable = (
  ("Courtyard · open to the sky", rect-pts(4.25, 7.9, 8.95, 13.0)), ("Double-height void", rect-pts(4.25, 13.0, 8.95, 16.65)), ("Men's majlis roof · not buildable for now", rect-pts(0, 19.25, 14.3, 24.0)),
)

// ---------- Rooms: (name, pts, colour, parts = convex pieces) · NORTH shared · WEST suite · EAST children · SOUTH loggia ----------
#let R(name, pts, col, parts: none) = (name: name, pts: pts, col: col, parts: if parts == none { (pts,) } else { parts })
#let rooms = (
  // NORTH = shared, by the stair
  R("Hall (top of the stair)", ((2.25, 0), (4.25, 0), (4.25, 7.9), (2.75, 7.9), (2.75, 2.2), (2.25, 2.2)), "circ",   // over the riwaq; the stair arrives on it (x 2.75, y 2.3–3.75), the lift door at x 2.25; doors: the office, the family living, the suite (its south end, y 7.9), the strip in front of the lift
    parts: (rect-pts(2.25, 0, 2.75, 2.2), rect-pts(2.75, 0, 4.25, 7.9))),
  R("Free (to design) · by the courtyard", rect-pts(4.25, 5.1, 8.95, 7.9), "free"),   // FF-12: y 5.1–7.9 (bedroom 3's wall on the GF line y 5.1) · FF-7: the free area beside the courtyard, its south face on the north liwan's edge beam
  R("Bedroom 3", ((4.25, 0), (10.775, 0), (10.775, 1.775), (8.95, 1.775), (8.95, 3.0), (7.25, 3.0), (7.25, 5.1), (4.25, 5.1)), "family", parts: (rect-pts(4.25, 0, 8.95, 3.0), rect-pts(4.25, 3.0, 7.25, 5.1), rect-pts(8.95, 0, 10.775, 1.775))),   // FF-14: an L round the family WC in its south-east corner (x 7.25–8.95 × y 3.0–5.1); its door, windows and bath unchanged · FF-12: its south wall on the GF line y 5.1 · FF-7: against the north wall
  R("Bedroom 3 bath", rect-pts(8.95, 1.775, 10.775, 3.975), "wet"),   // FF-9: SOUTH within its strip, on bedroom 3's south wall (the y 3.975 line), still over the GF laundry; door from inside bedroom 3 only (its strip); back to back with the family WC on y 3.975
  R("Bedroom 1 bath", rect-pts(8.95, 3.975, 11.55, 5.5), "wet"),   // FF-10: BEDROOM 1's BATH in the family WC's place, extended east to x 11.55 (2.4 × 1.325 clear: 1.2 × 1.3 was too small for WC + basin + shower), back to back with bedroom 3's bath on y 3.975, over the GF laundry (wet over wet), beside the malqaf shaft; door from inside bedroom 1 only, on its south wall y 5.5 (the x 10.35 wall is inside the bath now)
  R("East hall", rect-pts(8.95, 6.5, 10.35, 7.9), "circ"),   // FF-10: the hall piece SOUTH of the malqaf shaft only (1.2 × 1.2 clear): the route from the stair hall comes through the free area by the courtyard and goes on to the gallery; bedroom 1's door on its east side
  // FF-8: the family WC removed from the north-east (bedroom 3 and its bath take the space); the NEW family WC is beside the family living, below
  R("Bedroom 1", ((11.55, 3.975), (14.3, 3.975), (14.3, 8.2), (10.15, 8.2), (10.15, 7.9), (10.35, 7.9), (10.35, 5.5), (11.55, 5.5)), "family", parts: (rect-pts(11.55, 3.975, 14.3, 5.5), rect-pts(10.35, 5.5, 14.3, 7.9), rect-pts(10.15, 7.9, 14.3, 8.2))),   // FF-13: its south wall y 7.9 → 8.2 (4.0 clear from the step wall), on B-F; its last 0.3 m west of x 10.35 on the gallery's wet-wall line x 10.15 (B-G) · FF-10: BEDROOM 1 NORTH, east windows, its door on x 10.35 at its south end
  // WEST = the owner's suite, entered only from the hall's south end (y 7.9): dressing → passage → bedroom, the bath off the dressing
  R("Suite passage", rect-pts(2.75, 7.9, 4.25, 12.9), "circ"),   // FF-8: on the x 2.75 line (over the GF riwaq wall), continuing the hall's line from the hall's south end to the bedroom; 1.3 clear
  R("Suite bath", rect-pts(0, 7.9, 2.75, 10.4), "wet"),   // FF-8: at the suite's NORTH end, door from the passage; its pipes down into the GF utility room below
  R("Suite dressing", rect-pts(0, 2.75 * 0 + 10.4, 2.75, 12.9), "suite"),   // FF-8: south of the bath, open to the passage
  R("Suite bedroom", rect-pts(0, 12.9, 4.25, 19.25), "suite"),   // its east wall x 4.25: windows onto the void (y 13–16.65) and the loggia (y 16.65–19.25), NO door to the loggia; small west windows
  // EAST = the children: the gallery 1.0 clear along the courtyard wall, three bedrooms east of it, each with its own bath on the gallery wall (one wet wall x 10.15)
  R("East gallery", rect-pts(8.95, 10.15 - 1.2 + 0.0, 10.15, 19.25), "circ"),   // placeholder, replaced below
  R("Bedroom 2 bath", rect-pts(10.15, 8.2, 11.975, 10.4), "wet"),   // FF-13: shifted south with bedroom 2 (y 8.2–10.4), on the gallery's wet wall x 10.15; door from inside bedroom 2 only
  R("Bedroom 2", ((11.975, 8.2), (14.3, 8.2), (14.3, 12.4), (10.15, 12.4), (10.15, 10.4), (11.975, 10.4)), "family", parts: (rect-pts(11.975, 8.2, 14.3, 10.4), rect-pts(10.15, 10.4, 14.3, 12.4))),   // FF-13: y 8.2–12.4 (4.0 clear), right next to bedroom 1; door from the gallery
  R("Family WC", rect-pts(7.25, 3.0, 8.95, 5.1), "wet"),   // FF-14: in bedroom 3's south-east corner, 1.5 × 1.9 clear (WC + small basin), back to back with bath 3 on x 8.95 (pipes down that wall to the GF laundry); its north wall on the existing beam B1 (y 3.0) instead of y 3.3 on a new one; door on its south wall y 5.1 from the free area / the route, not from bedroom 3
  R("Free (to design) · east", rect-pts(10.15, 12.4, 14.3, 15.0), "free"),   // FF-14: the old family WC place joins it: one clean rectangle x 10.15–14.3 × y 12.4–15.0 (3.925 × 2.4 clear), free, to design
  // FF-9: the family WC by the living (x 10.15–11.55 × y 15.5–17.5) REMOVED: its area back to the family living
  R("Family living", rect-pts(8.95, 15.0, 14.3, 19.25), "family"),   // FF-12: its north wall y 15.5 → 15.0, onto the GF kitchen / dining wall · FF-9: one clean rectangle east of the loggia
  // SOUTH = shared
  R("Loggia (covered terrace)", rect-pts(4.25, 16.65, 8.95, 19.25), "open"),   // over the GF back liwan (slab +3.6 on B3′): glazed folding doors to the void on its north side, open on its south side to the men's majlis roof; entered from the east gallery (x 8.95)
).map(r => if r.name == "East gallery" { R("East gallery", rect-pts(8.95, 7.9, 10.15, 15.0), "circ") } else { r })   // FF-12: to y 15.0 (the GF kitchen / dining wall) · FF-5: the east gallery from the east hall to the family living
#let room(n) = rooms.find(r => r.name == n)

// ---------- Doors: a, b, label, room it serves, into = unit vector into that room, from = "circ" or a room name, open = no leaf ----------
#let D(a, b, label, room, into, from: "circ", open: false) = (a: a, b: b, label: label, room: room, into: into, from: from, open: open)
#let doors = (
  D((2.25, 0.9), (2.25, 1.9), [lift (sliding)], "Lift shaft", (-1, 0), open: true),
  D((2.75, 2.3), (2.75, 3.75), [the stair's arrival strip, open onto the hall], "Stair", (-1, 0), open: true),
  D((4.25, 1.0), (4.25, 1.9), [bedroom 3 0.90, from the hall], "Bedroom 3", (1, 0)),   // FF-7: on the hall's north part · FF-5: y 4.0–5.0
  D((3.0, 7.9), (3.9, 7.9), [the suite 0.90: the hall's south end → the suite passage], "Suite passage", (0, 1)),   // FF-8
  D((9.3, 1.775), (10.0, 1.775), [bath 3 0.70, from inside bedroom 3 (its strip)], "Bedroom 3 bath", (0, 1), from: "Bedroom 3"),   // FF-9: on the bath's north wall
  D((10.7, 5.5), (11.4, 5.5), [bath 1 0.70, from inside bedroom 1 (on the bath's south wall)], "Bedroom 1 bath", (0, -1), from: "Bedroom 1"),   // FF-10
  D((10.35, 6.6), (10.35, 7.8), [bedroom 1 1.20, from the hall piece south of the malqaf], "Bedroom 1", (1, 0)),   // FF-10: on its west wall at its south end
  D((4.25, 6.6), (4.25, 7.8), [the route east: the hall opens into the free area by the courtyard (no leaf)], "Free (to design) · by the courtyard", (1, 0), open: true),   // FF-10
  D((8.95, 6.6), (8.95, 7.8), [the route east: the free area opens into the hall piece south of the malqaf (no leaf)], "East hall", (1, 0), from: "Free (to design) · by the courtyard", open: true),   // FF-10
  D((9.2, 7.9), (10.0, 7.9), [east hall → east gallery: an opening 0.80, no leaf], "East gallery", (0, 1), open: true),
  D((2.75, 8.5), (2.75, 9.3), [suite bath 0.80, from the passage], "Suite bath", (-1, 0)),   // FF-8
  D((2.75, 11.0), (2.75, 11.8), [suite dressing: open to the passage (an opening 0.80, no leaf)], "Suite dressing", (-1, 0), open: true),   // FF-8
  D((3.3, 12.9), (4.1, 12.9), [suite bedroom 0.80, from the passage], "Suite bedroom", (0, 1)),
  D((7.6, 5.1), (8.3, 5.1), [family WC 0.70, from the free area by the courtyard (the route), on its south wall], "Family WC", (0, -1), from: "Free (to design) · by the courtyard"),   // FF-14: not from bedroom 3
  D((10.15, 10.6), (10.15, 11.5), [bedroom 2 0.90, from the gallery], "Bedroom 2", (1, 0)),   // FF-13
  D((11.975, 8.9), (11.975, 9.6), [bath 2 0.70, from inside bedroom 2], "Bedroom 2 bath", (-1, 0), from: "Bedroom 2"),   // FF-13
  D((9.1, 15.0), (10.0, 15.0), [the gallery opens straight into the family living (an opening 0.90, no leaf)], "Family living", (0, 1), open: true),   // FF-12: on y 15.0 · FF-5
  D((8.95, 17.4), (8.95, 18.3), [loggia 0.90, from the family living (its east side)], "Loggia (covered terrace)", (-1, 0), from: "Family living"),   // FF-5
  D((4.25, 17.4), (4.25, 18.3), [loggia 0.90, from the owner's suite bedroom (its west side)], "Loggia (covered terrace)", (1, 0), from: "Suite bedroom"),   // FF-5
  D((4.5, 16.65), (8.7, 16.65), [glazed folding doors onto the double-height void (the loggia's north side)], "Loggia (covered terrace)", (0, -1), from: "Loggia (covered terrace)", open: true),
  D((4.5, 19.25), (8.7, 19.25), [open to the men's majlis roof (the loggia's south side; an open roof for now)], "Loggia (covered terrace)", (0, 1), from: "Loggia (covered terrace)", open: true),
)

// ---------- Furniture (x0, y0, x1, y1, label): simple only, sizes later ----------
#let furniture = (
  (4.4, 2.3, 6.4, 3.7, [bed 1.4 × 2.0]), (6.6, 0.15, 7.8, 0.75, [desk · under the window]), (4.4, 4.2, 6.9, 4.8, [wardrobe]),   // bedroom 3 (FF-7, on the north wall)
  (9.05, 3.0, 9.85, 3.85, [shower]), (10.2, 3.1, 10.65, 3.8, [WC]), (10.1, 2.1, 10.65, 2.6, [basin]),   // bath 3 (FF-9, on the south wall over the GF laundry)
  (10.05, 0.15, 10.65, 1.6, [wardrobe · the strip]),   // bedroom 3's strip north of its bath (FF-9)
  (9.05, 4.1, 9.85, 5.35, [shower]), (10.0, 4.1, 10.5, 4.75, [WC]), (10.95, 4.1, 11.4, 4.6, [basin]),   // bath 1 (FF-10, beside the malqaf)
  (0.15, 10.5, 0.75, 12.8, [wardrobe]), (1.9, 10.5, 2.6, 12.0, [wardrobe]), (1.0, 12.2, 2.0, 12.8, [make-up]),   // suite dressing (FF-8: south of the bath)
  (0.15, 8.0, 1.05, 8.9, [shower]), (1.3, 8.0, 1.8, 8.65, [WC]), (0.15, 9.4, 1.65, 10.3, [tub]), (1.9, 9.75, 2.6, 10.3, [basin]),   // suite bath (FF-8: at the north end)
  (1.2, 14.6, 3.0, 16.6, [king bed 1.8 × 2.0]), (0.15, 14.9, 0.65, 15.4, []), (3.2, 14.9, 3.7, 15.4, []), (0.15, 17.3, 1.75, 18.0, [sofa · sitting]),   // suite bedroom
  (7.35, 3.1, 7.85, 3.75, [WC]), (8.4, 3.1, 8.85, 3.55, [basin]),   // family WC (FF-14, in bedroom 3's corner; both against its north wall, clear of the door swing)
  (12.3, 4.1, 13.7, 6.1, [bed 1.4 × 2.0]), (12.9, 6.9, 14.1, 7.5, [desk]),   // bedroom 1 (FF-10, north)
  (10.25, 8.3, 11.05, 9.1, [shower]), (10.25, 9.6, 10.75, 10.1, [basin]), (11.3, 9.7, 11.8, 10.3, [WC]),   // bath 2 (FF-13)
  (12.6, 8.5, 14.0, 10.5, [bed 1.4 × 2.0]), (12.9, 11.6, 14.0, 12.2, [desk]),   // bedroom 2 (FF-13)
  (11.5, 16.3, 13.9, 17.2, [sofa · faces the loggia]), (11.8, 17.5, 13.3, 18.2, [table]), (9.05, 15.7, 9.6, 17.2, [TV wall]),   // family living (FF-9: whole again)
  (4.5, 18.3, 8.6, 19.0, [bench · faces the void and the courtyard]),   // loggia
)

// ---------- Windows (provisional marks: the owner sets the windows with the facades) ----------
#let windows = (
  // FF-6: the office's north window and the gym's east window removed with the rooms (free areas)
  ((9.4, 0), (10.3, 0)),   // bedroom 3's strip (FF-9): the north window kept
  ((4.8, 0), (6.3, 0)), ((6.8, 0), (8.3, 0)),   // bedroom 3 (FF-7): its two windows on the NORTH wall y 0 only (the west one its escape casement); no window toward the courtyard (the W2 panes on y 7.9 removed: the free area is there)
  ((0, 8.2), (0, 8.8)), ((0, 11.2), (0, 11.8)),   // suite dressing and bath: small west windows (high)
  ((4.25, 13.5), (4.25, 16.2)), ((4.25, 16.75), (4.25, 17.25)),   // suite bedroom: onto the void and (FF-5: a small one beside its loggia door) onto the loggia
  ((0, 14.0), (0, 14.8)), ((0, 17.0), (0, 17.8)),   // suite bedroom: small west windows (afternoon sun)
  ((8.95, 8.5), (8.95, 10.0)), ((8.95, 10.5), (8.95, 12.5)), ((8.95, 13.3), (8.95, 14.8)),   // east gallery: over the courtyard and the void (FF-12: the gallery ends at y 15.0)
  ((8.95, 15.7), (8.95, 16.5)), ((14.3, 16.9), (14.3, 18.5)), ((11.0, 19.25), (13.0, 19.25)),   // family living (FF-5): onto the void, east, and south over the men's majlis roof
  ((14.3, 5.2), (14.3, 6.8)), ((14.3, 9.6), (14.3, 11.2)),   // bedrooms 1 and 2 (FF-13): east (the escape casements); the free east area has none
)
#let escape-windows = (("Bedroom 1", (14.3, 5.2), (14.3, 6.8)), ("Bedroom 2", (14.3, 9.6), (14.3, 11.2)), ("Bedroom 3", (4.8, 0), (6.3, 0)), ("Suite bedroom", (0, 17.0), (0, 17.8)))

// ---------- Walking routes: (name, rect, wall allowance across it) ≥ 1.0 m clear ----------
#let routes = (
  ("Hall", rect-pts(2.75, 0, 4.25, 7.9), 0.2), ("Route east through the free area by the courtyard (FF-10)", rect-pts(4.25, 6.5, 8.95, 7.9), 0.2),   // FF-10: south of the malqaf, from the hall to the hall piece and the gallery, 1.2 clear
  ("East hall south of the shaft", rect-pts(8.95, 6.5, 10.35, 7.9), 0.2), ("East gallery", rect-pts(8.95, 7.9, 10.15, 15.0), 0.2), ("Suite passage", rect-pts(2.75, 7.9, 4.25, 12.9), 0.2),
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
#let outer-edges = (((0, 0), (0, 19.25)), ((0, 0), (10.775, 0)), ((10.775, 0), (10.775, 3.975)), ((10.775, 3.975), (14.3, 3.975)), ((14.3, 3.975), (14.3, 19.25)), ((0, 19.25), (4.25, 19.25)), ((8.95, 19.25), (14.3, 19.25)),
  ((4.25, 7.9), (4.25, 16.65)), ((8.95, 7.9), (8.95, 16.65)), ((4.25, 7.9), (8.95, 7.9)), ((4.25, 16.65), (8.95, 16.65)))
#let open-edges = (((2.75, 2.2), (2.75, 3.75)), ((4.25, 19.25), (8.95, 19.25)), ((2.75, 11.0), (2.75, 11.8)), ((8.95, 15.0), (10.15, 15.0)), ((4.25, 6.6), (4.25, 7.8)), ((8.95, 6.6), (8.95, 7.8)))   // FF-5: the gallery open into the family living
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
#text(15pt, weight: "bold", fill: green)[First floor · FF-14 · the family WC in bedroom 3's south-east corner off the route; the east free space one rectangle]
#h(8pt) #text(8pt, fill: gray)[Taif / Palm House · V11-idea (branch idea-ne-corner, 1 Dec 2026, DRAFT) · ONLY on the buildable area of studies/ff_buildable.typ · CSV coordinates (x east, y south) · wall centre lines · north up]
#v(-2pt)
#text(9.5pt, weight: "bold")[FF-14 (2 Dec 2026): the FAMILY WC moves into BEDROOM 3's SOUTH-EAST CORNER, x 7.25–8.95 × y 3.0–5.1 (1.5 × 1.9 clear: WC + small basin), back to back with bath 3 on x 8.95 (pipes down that wall to the GF laundry, wet over wet), its door on its south wall y 5.1 from the free area / the route (not from bedroom 3); its north wall on the EXISTING beam B1 (y 3.0) instead of y ≈ 3.3 on a new 4.7 m one, so only one new beam, B-N (x 7.25, y 3.0 → 5.1, on B1 and the GF wall y 5.1); B-L removed. No outside wall: a mechanical extract (a duct in the x 8.95 wall to the roof, or to the malqaf service shaft later). Bedroom 3 keeps the rest (an L round the WC). The old WC place joins the free east space: one clean rectangle x 10.15–14.3 × y 12.4–15.0 · FF-13 (2 Dec 2026): BEDROOMS 1 and 2 at least 4.0 m CLEAR deep, taking from the free east space: bedroom 1's south wall y 7.9 → 8.2, bedroom 2 y 8.2–12.4 with its bath (y 8.2–10.4) on the wet wall, the family WC below it (y 12.4–15.0: lengthened to the GF wall so that no sliver is left), the free east space x 11.975–14.3 × y 12.4–15.0; the beams B-F (now x 10.15 → 14.3 on y 8.2), B-H (y 10.4), B-I (y 12.4), B-K (to y 10.4), B-L (y 12.4 → 15.0) moved, B-J gone · FF-12 (2 Dec 2026, a STRONG building): WALLS ALIGNED onto the ground floor's walls: bedroom 3's south wall y 4.9 → 5.1 (the free area by the courtyard y 5.1–7.9), the family living's north wall y 15.5 → 15.0 (the gallery and the free east area end at y 15.0), the bath 2 / family WC east wall x 11.95 → 11.975; a BEAM (RC downstand in the GF ceiling, B-A … B-M, studies/structure.typ) under every other first-floor wall that has no ground-floor wall under it; no new column (every beam bears on a GF wall or on another beam); the dashed lines on the plan · FF-11 (2 Dec 2026): BEDROOM 2 NORTH right next to bedroom 1 (x 10.15–14.3 × y 7.9–11.7, its north wall on y 7.9; east windows; door from the gallery), its BATH in the family WC's place (x 10.15–11.95 × y 7.9–10.1, door from inside bedroom 2), the FAMILY WC one step south in bedroom 2's old bath's place (x 10.15–11.95 × y 11.7–13.9, door from the gallery, the same wet wall x 10.15), bedroom 2's old place FREE (to design), left empty; nothing else moves · FF-10 (2 Dec 2026): BEDROOM 1 NORTH (x 10.35–14.3 × y 3.975–7.9: the free east area + the east hall's band; east windows; door on x 10.35 at its south end from the hall piece south of the malqaf), its BATH in the family WC's place extended east to x 11.55 (x 8.95–11.55 × y 3.975–5.5, 2.4 × 1.325 clear, door from inside bedroom 1 on y 5.5), the FAMILY WC in bedroom 1's old bath's place off the gallery (x 10.15–11.95 × y 7.9–10.1), the ROUTE from the stair hall to the gallery SOUTH of the malqaf through the free area by the courtyard (its west side open to the hall) and the hall piece x 8.95–10.35 × y 6.5–7.9, 1.2 clear; bedroom 1's old place FREE (to design) · FF-9: the wet rooms gather round the MALQAF (a shared service shaft there later): BEDROOM 3's BATH south within its strip, on the room's south wall (x 8.95–10.775 × y 1.775–3.975, over the GF laundry, door from inside the room; the strip north of it joins the room with its north window); the FAMILY WC between bedroom 3 and the malqaf (x 8.95–10.35 × y 3.975–5.5, 1.2 × 1.325 clear: WC + a small basin, back to back with the bath on y 3.975, door from the east hall's band x 10.35); the east hall keeps its 1.0 m route east of the shaft to the gallery; the family WC by the living removed, the family living one clean rectangle again · FF-8 (1 Dec 2026): the FAMILY WC removed from the north-east: BEDROOM 3's BATH there (x 8.95–10.775 × y 0–2.2, over the GF laundry, door from inside the room), the rest a nook of bedroom 3 (its old bath corner joins the room: a clean 4.7 × 4.9 + the nook); a NEW FAMILY WC beside the family living's north-west part at the gallery's end (x 10.15–11.55 × y 15.5–17.5, 1.2 × 1.8 clear, its wet wall x 10.15, door from the living); the OWNER'S SUITE re-ordered: the PASSAGE on the x 2.75 line (x 2.75–4.25 × y 7.9–12.9), the BATH at the north end (x 0–2.75 × y 7.9–10.4, pipes into the GF utility room), the DRESSING south of it (y 10.4–12.9, open to the passage), the bedroom unchanged · FF-7 (1 Dec 2026): BEDROOM 3 moved NORTH against the north wall (x 4.25–8.95 × y 0–4.9, the same size): its windows and the escape casement on the north wall only, NO window toward the courtyard, door from the hall, its bath on its east wall at the south end (pipes down the x 8.95 wall into the GF laundry); the FREE area south of it beside the courtyard (x 4.25–8.95 × y 4.9–7.9, its south face on y 7.9); nothing else moves · FF-6: the OFFICE (x 4.25–8.95 × y 0–3) and the GYM (x 11.55–14.3 × y 3.975–7.9) REMOVED from the first floor (later on top of the men's majlis, still not buildable for now): their areas FREE, to design: no rooms, no doors, no furniture, hatched light; nothing else moves · FF-5: the WEST SERVICE SHAFT removed on both floors (its area to the suite dressing / the GF utility room); the LOGGIA with two doors (west from the owner's bedroom, east from the family living) and its glazed doors to the void; the FAMILY LIVING east of the loggia (x 8.95–14.3 × y 15.5–19.25, the gallery opens straight into it; windows east and south); BEDROOM 3 north in the family living's old place (x 4.25–8.95 × y 3–7.9, door from the hall, windows south over the courtyard, its bath on its east wall at the north end, pipes down the x 8.95 wall into the GF laundry). Everything else as FF-4; sizes later]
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
    for (a, b) in beams { line(q(a), q(b), stroke: (paint: rgb("#c46a1f"), thickness: 1.4pt, dash: "dashed")) }   // FF-12: the beams in the GF ceiling under the FF walls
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
      [of which free, to design], [], [#r2(rooms.filter(r => r.col == "free").map(r => area(r.pts)).sum())], [#r2(rooms.filter(r => r.col == "free").map(r => clear-approx(r.pts)).sum())],
      [Stair, lift, the two shafts], [], [#r2(fixed.map(f => area(f.pts)).sum())], [],
      [*Buildable zone*], [], [*#r2(zone-area)*], [],
    )
    #v(4pt)
    #if issues.len() == 0 { text(fill: green, weight: "bold")[✓ Every room inside the buildable zone · no overlaps · no unassigned area · furniture inside its room, not overlapping, out of the routes · door swings clear · every room has a door reached from circulation · routes ≥ 1.0 m clear] } else { block(fill: rgb("#fbe3dd"), inset: 5pt, radius: 2pt)[#text(fill: red, weight: "bold")[WARNING]\ #issues.map(i => [• #i]).join(linebreak())] }
    #v(4pt)
    #H[What moved to fit, and what to look at]
    - *The hall ↔ the east* (FF-5): the family living's old door into the east hall is gone with the living (bedroom 3 is there now, entered from the hall only): the east hall, the family WC, the gym, the gallery and bedrooms 1–2 are reached from the stair only through the owner's bedroom → the loggia → the family living → the gallery. To design (a door, or the east hall reached from the hall).
    - *The east hall* wraps the malqaf shaft with a 1.0 m band east of it (the gym 2.75 wide); *the suite passage* 1.0 clear beside the bath (FF-4). *The east gallery* ends at y 15.5 in the family living.
    - *Bedroom 1* (FF-10) north, x 10.35–14.3 × y 3.975–8.2 (FF-13) less its bath's extension (14.92 m² on axes). Its *bath* x 8.95–11.55 × y 3.975–5.5: 1.2 × 1.3 clear was too small for WC + basin + shower, so it was extended east to x 11.55 as allowed (2.4 × 1.325 clear); the x 10.35 wall is inside it now, so its door is on its south wall y 5.5 from inside bedroom 1 (not on x 10.35). Bedroom 3's bath, bedroom 1's bath, the GF laundry and the malqaf chamber stack on one corner (a shared service shaft there later).
    - *FF-12 (structure):* every first-floor wall stands on a ground-floor wall or on a beam: the aligned walls (y 5.1, y 15.0, x 11.975) and the beams B-A … B-M (the orange dashed lines; studies/structure.typ: lines, spans, supports, what each carries); the long one is B-G under the gallery's wet wall across the kitchen ceiling (7.1 m, propped by B-I at y 12.4 since FF-13); B-C cantilevers 0.78 m east to carry bath 1's east wall; no new column.
    - *The route* (FF-10) from the stair hall to the east gallery runs south of the malqaf: the hall opens into the free area by the courtyard (x 4.25, y 6.6–7.8), the route band y 6.5–7.9 through it (1.2 clear, the rest of the free area stays free), then the hall piece x 8.95–10.35 × y 6.5–7.9 (1.2 clear) with bedroom 1's door on its east side, then the gallery. *Bedrooms 1 and 2* (FF-13) both 4.0 m clear deep: bedroom 1 to y 8.2 (its last 0.3 m west of x 10.35 on the wet-wall line x 10.15, so that no strip is orphaned), bedroom 2 y 8.2–12.4 with its bath (y 8.2–10.4) on the wet wall x 10.15, *the family WC* (FF-14) now in bedroom 3's south-east corner (x 7.25–8.95 × y 3.0–5.1, 1.5 × 1.9 clear, WC + small basin; on B1 and the new B-N; door on y 5.1 from the free area / the route; no outside wall: mechanical extract); the free east space one clean rectangle x 10.15–14.3 × y 12.4–15.0 (3.925 × 2.4 clear). *The suite* (FF-8): the passage on the x 2.75 line, the bath north (over the GF utility room), the dressing south of it. The *free area* beside the courtyard (y 4.9–7.9) has no window: its south face on the liwan's edge beam y 7.9 is blank until it is designed. The men's majlis roof (y 19.25–24) stays an open roof: the loggia's south side opens onto it; the family living's south window looks over it.
    - Windows, furniture and the escape casements (bedrooms 1–2 east, bedroom 3 the east W2 pane, the suite's west window) are provisional; sizes later.
  ],
)
