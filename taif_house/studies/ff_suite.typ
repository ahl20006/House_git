// ff_suite.typ · Taif / Palm House · FIRST FLOOR · focus study of the south wing and the MASTER SUITE (compile THIS file)
// SOUTH WING v2 (owner, 1 Nov 2026): the gym on the WEST band only (x 0–4.25, over the ground-floor guest block, inside the column frame C6 / C13 / C19 – C7 / C14 / C20)
// with a small entrance nib at the gallery end (x 4.25–5.8, y 19.25–20.55: the gym and the gallery only touch at a corner); the suite court in the middle
// (x 4.25–10.0, open to the sky, four sides); the owner's office on the east (x 10.0–13.311) beside the suite bedroom, NO door between them; reached from the
// suite court only (V8.1; visitors are met in the men's majlis). The maintenance
// ladder to the roof stands in the court on the gym's east wall (studies/roof.typ page 2). The three court doors (bedroom, gym, office) on the court's north edge along a 1.2 m movement strip; the seating in the south part.
// One fixed TV in the office and one in the gym (no pivoting panel). First floor, part 2 of 2 (part 1: studies/ff_family.typ) · stand-alone: all data is in this file.
// 14 Nov 2026 (owner): the east wing's M3 adopted with adjustments (studies/east_wing_ff.typ page 7): the suite's WC closet re-made at x 10.3–11.5 × y 6.5–8.0 (1.0 × 1.3 clear, the wall-hung WC on its north wall,
// a hinged fluted-glass door on its south wall opening OUT into the bath, a ducted fan, an acoustic north wall to bedroom 1); the bath x 10.3–13.311 × y 8.0–10.45 (the shower on its north wall back to back with the kids' shower
// over the one stack, the two basins on the east wall, the tub south, its door from the lobby at y 8.8–9.6); the corner x 11.5–13.311 × y 6.5–8.0 given to bedroom 1's bath (studies/ff_family.typ). Lobby, dressing, bedroom unchanged.
// 15 Nov 2026 (owner): the WEST BAND as twins (studies/west_wing_ff.typ, 4ec6911, adopted): the gym gives bedroom 3's entry strip (x 1.5–4.25 × y 19.25–20.55) to the family part and the nib to the gallery (now ending at y 20.55 with a glass door
// onto the court); the gym keeps a pocket x 0–1.5 × y 19.25–20.55 by its west window for the dumbbell rack; its door from the court on x 4.25 (y 20.65–21.55) beside the gallery's end; the treadmill 2.0 × 0.8 with a 0.5 m zone, a 2.0 × 1.0 mat,
// a bike; the nib's sliding door and court door removed; the ladder recess 1.0 m south (y 21.65–22.95); the double wall to bedroom 3 on B22 for x 0–1.5 only, the strip's walls light.
// Local coordinates (metres, x east, y SOUTH) = the main first-floor CSV coordinates (../data/rooms_ff.csv): no conversion.
// The room list is also in ../data/rooms_ff.csv (whole floor: design_ff.typ, which checks that both agree).
#import "@preview/cetz:0.4.2"
#set page(paper: "a4", flipped: true, margin: 10mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 7.2pt)

#let rect-pts(x0, y0, x1, y1) = ((x0, y0), (x1, y0), (x1, y1), (x0, y1))

// ---------- The focus zone (wall centre lines): the suite east of the courtyard / double-height living (x 8.95–13.311, y 6.5–24) + the south wing on the men's majlis roof / the guest block ----------
#let zone = ((8.95, 6.5), (11.5, 6.5), (11.5, 8.0), (13.311, 8.0), (13.311, 24.0), (0, 24.0), (0, 19.25), (1.5, 19.25), (1.5, 20.55), (5.8, 20.55), (5.8, 16.65), (8.95, 16.65))   // FF-2 (1 Dec 2026): the west cantilever gone, the gym's west wall on x 0   // FF-1 (30 Nov 2026): + the owner's loggia over the GF back liwan, x 5.8–8.95 × y 16.65–19.25 · STEP 7 (draft, 25 Nov 2026): the west cantilever 1.55 m (x -1.55) · 15 Nov 2026: bedroom 3's entry strip and the gallery's end (x 1.5–5.8 × y 19.25–20.55) belong to the family part   // 14 Nov 2026: the corner x 11.5–13.311 × y 6.5–8.0 is bedroom 1's bath
#let plan-scale = 0.62cm

// ---------- Neighbours (grey; the family part, fixed by studies/ff_family.typ) ----------
#let neighbours = (
  ("Bedroom 1", ((8.95, 0), (10.775, 0), (10.775, 3.975), (13.311, 3.975), (13.311, 5.6), (11.5, 5.6), (11.5, 6.5), (10.35, 6.5), (10.35, 5.5), (8.95, 5.5))),   // FF-2: cut back to the GF corner   // 17 Nov 2026: the stepped corner
  ("Bedroom 1 bath", rect-pts(11.5, 5.6, 13.311, 8.0)),
  ("Malqaf shaft (FF-1)", rect-pts(8.95, 5.5, 10.35, 6.5)),   // FF-1: in the family link's place
  ("Family living", rect-pts(4.25, 3.0, 8.95, 7.9)),   // FF-1: to y 7.9
  ("Courtyard sky (void)", rect-pts(4.25, 6.5, 8.95, 13.0)),   // step 7
  ("Double-height living (void)", rect-pts(4.25, 13.0, 8.95, 16.65)),   // FF-2: from the riwaq line · FF-1: to B3′
  ("Gallery's south end (over the back liwan)", rect-pts(4.25, 16.65, 5.8, 20.55)),   // FF-2: the strip over the void removed   // step 7: over the living only   // 15 Nov 2026: to y 20.55 over the old nib
  ("Bedroom 3", ((0, 15.525), (4.25, 15.525), (4.25, 20.55), (1.5, 20.55), (1.5, 19.25), (0, 19.25))),   // FF-2: to x 0   // step 7   // 15 Nov 2026: with its entry strip taken from the gym
)
// ground floor below (dotted)
#let below = (
  ([GF kitchen], rect-pts(8.95, 6.5, 13.311, 13.0)),
  ([GF living · dining], rect-pts(8.95, 13.0, 13.311, 19.25)),
  ([GF men's majlis], rect-pts(2.75, 19.25, 13.311, 24.0)),
  ([GF guest block (foyer, basins, passage)], rect-pts(0, 19.25, 2.75, 24.0)),
)

// ---------- Interfaces with the family part (fixed by studies/ff_family.typ) ----------
#let interfaces = (
  (pts: ((8.95, 6.5), (8.95, 7.9)), label: [① suite door: from the family living, on x 8.95 (FF-1; the malqaf shaft north of the lobby)], at: (8.85, 6.2), anchor: "east"),
  (pts: ((5.8, 16.65), (5.8, 19.25)), label: [⑥ the west gallery opens into the owner's loggia where they meet (FF-1)], at: (5.7, 17.95), anchor: "east"),
  (pts: ((10.15, 6.5), (11.5, 6.5)), label: [② the closet's north wall to bedroom 1 (y 6.5, on B6; acoustic); bedroom 1's bath east of it to y 8.0], at: (13.45, 6.5), anchor: "west"),
  (pts: ((4.4, 20.55), (5.5, 20.55)), label: [③ the gallery's end (y 20.55, over the old nib): its glass door onto the court; the gym's door beside it on x 4.25 (15 Nov 2026)], at: (4.4, 18.75), anchor: "west"),
  (pts: ((0, 19.25), (1.5, 19.25)), label: [④ bedroom 3's south wall: the double wall to the gym (Rw ≈ 55 dB) on B22 for x 0–1.5; east of it bedroom 3's entry strip (light walls x 1.5, y 20.55) taken from the gym, 15 Nov 2026], at: (0.1, 18.4), anchor: "west"),
  (pts: ((13.311, 19.25), (13.311, 24.0)), label: [⑤ the office's east wall: a window only (V8.1)], at: (13.45, 22.2), anchor: "west"),
)

// ---------- Rooms ----------
#let xg = 4.25               // the gym's east wall = the court's west wall (beam B19 on C19 – C20 below)
#let xn = 5.8                // the gallery end's east wall (the old nib's, from column C23 south)
#let yn = 20.55              // the gallery end's south wall (the old nib's) = the south wall of bedroom 3's entry strip; the gym's main room south of it
#let xo = 10.0               // the court's east wall = the office's west wall (non-load-bearing, on rib B21)
#let R(name, pts, col, parts: none) = (name: name, pts: pts, col: col, parts: if parts == none { (pts,) } else { parts })
#let rooms = (
  R("Suite lobby", rect-pts(8.95, 6.5, 10.3, 11.9), "circ"),
  R("Suite bath", rect-pts(10.3, 8.0, 13.311, 10.45), "wet"),   // 14 Nov 2026 (M3 adopted): 3.011 × 2.45 on axes, one rectangle
  R("Suite WC (closet)", rect-pts(10.3, 6.5, 11.5, 8.0), "wet"),   // 14 Nov 2026: 1.2 × 1.5 on axes = 1.0 × 1.3 clear, on the shared wall to bedroom 1
  R("Suite dressing", rect-pts(10.3, 10.45, 13.311, 13.9), "suite"),
  R("Suite bedroom", ((8.95, 11.9), (10.3, 11.9), (10.3, 13.9), (13.311, 13.9), (13.311, 19.25), (8.95, 19.25)), "suite",
    parts: (rect-pts(8.95, 11.9, 10.3, 13.9), rect-pts(8.95, 13.9, 13.311, 19.25))),
  R("Gym", ((0, 19.25), (1.5, 19.25), (1.5, yn), (xg, yn), (xg, 24.0), (0, 24.0)), "gym",   // FF-2: cut back to x 0 (the V11 gym again: 4.025 × 3.225 clear + the pocket); the court is reached through the suite now: ACCESS TO DESIGN   // step 7: 1.55 m wider to the cantilever's west wall (not re-planned)          // 15 Nov 2026: the west band south of y 20.55 + the pocket x 0–1.5 × y 19.25–20.55 (the dumbbell rack, by the west window); bedroom 3's entry strip and the nib given up   // v2: the west band + the entrance nib
    parts: (rect-pts(0, yn, xg, 24.0), rect-pts(0, 19.25, 1.5, yn))),
  R("Suite court (open to the sky)", ((xg, yn), (xn, yn), (xn, 19.25), (xo, 19.25), (xo, 24.0), (xg, 24.0)), "open",   // v2: from the gym to the office; the gallery's end (the old nib) in its north-west corner
    parts: (rect-pts(xn, 19.25, xo, 24.0), rect-pts(xg, yn, xn, 24.0))),
  R("Owner's office", rect-pts(xo, 19.25, 13.311, 24.0), "office"),
  R("Owner's loggia (covered terrace)", rect-pts(xn, 16.65, 8.95, 19.25), "open"),   // FF-1 (30 Nov 2026): over the GF back liwan (its slab +3.6, edge beam B3′): a covered terrace, glazed folding doors to the double height on its north side, open to the suite court on its south side, its door from the suite bedroom; the west gallery keeps its strip x 4.25–5.8 and opens into it
)

// ---------- Doors: a, b, label, room, into (unit vector into that room), from ("circ", a room name, or "outside" = the family part), open = no leaf / sliding ----------
// the gym → court door swings INTO the court, the court → office door INTO the office (simple doors, ordinary privacy locks at most)
#let D(a, b, label, room, into, from: "circ", open: false, out: false, lock: none) = (a: a, b: b, label: label, room: room, into: into, from: from, open: open, out: out, lock: lock)
#let doors = (
  D((8.95, 6.7), (8.95, 7.7), [suite door (1.0, from the family living; FF-1)], "Suite lobby", (1, 0), from: "outside"),   // 14 Nov 2026: ((9.0, 6.5), (10.1, 6.5)) from the family link
  D((10.3, 8.8), (10.3, 9.6), [bath (0.80)], "Suite bath", (1, 0)),   // 14 Nov 2026: 2.2 m south of its old place, between the closet door's swing and the tub
  D((10.5, 8.0), (11.2, 8.0), [WC closet: hinged fluted-glass door 0.70, slim black frame, opens OUT into the bath], "Suite WC (closet)", (0, -1), from: "Suite bath", out: true),   // 14 Nov 2026 (owner): in front of the WC, closing tight; its swing (checked) clear of the shower, the basins and the bath door
  D((10.3, 10.6), (10.3, 11.6), [dressing], "Suite dressing", (1, 0)),
  D((9.05, 11.9), (10.05, 11.9), [bedroom], "Suite bedroom", (0, 1)),
  D((9.05, 19.25), (9.95, 19.25), [court (sliding glass)], "Suite court (open to the sky)", (0, 1), from: "Suite bedroom", open: true),
  D((xg, 20.65), (xg, 21.55), [gym 0.90 (from the court, beside the gallery's end, opening into the gym)], "Gym", (-1, 0), from: "Suite court (open to the sky)"),   // 15 Nov 2026: the extended gallery's west wall at its end is bedroom 3's door, so the gym is entered from the court, one step from the gallery's glass door
  D((xo, 19.5), (xo, 20.35), [office (from the court)], "Owner's office", (1, 0), from: "Suite court (open to the sky)"),   // V8.1: the only door of the office
  D((8.95, 17.3), (8.95, 18.2), [loggia (0.90, from the suite bedroom)], "Owner's loggia (covered terrace)", (-1, 0), from: "Suite bedroom"),   // FF-1
  D((6.0, 16.65), (8.75, 16.65), [glazed folding doors 2.75 onto the double height (the loggia's north side)], "Owner's loggia (covered terrace)", (0, -1), from: "Owner's loggia (covered terrace)", open: true),   // FF-1
  D((6.0, 19.25), (8.75, 19.25), [open to the suite court 2.75 (the loggia's south side)], "Suite court (open to the sky)", (0, 1), from: "Owner's loggia (covered terrace)", open: true),   // FF-1: the winter sun reaches the loggia
  D((xn, 16.75), (xn, 19.15), [open to the west gallery (where they meet)], "Owner's loggia (covered terrace)", (1, 0), from: "outside", open: true),   // FF-1
)

// ---------- The gym (15 Nov 2026): the west band south of the strip (4.025 × 3.225 clear) + the pocket; the treadmill along the length on the stiff 2.75 m solid bay next to the outer wall ----------
// the owner's treadmill (the adopted study): 2.0 × 0.8 m with a 0.5 m zone BEHIND the belt and 0.5 m each side, facing south to the TV and the window, 0.5 m off the west wall face, 0.25 m off the south wall; no rigid contact with any wall.
// (v2, 1 Nov 2026, assumed a Life Fitness T5 class 2.03 × 0.84 with the manufacturer-type 2.0 m clear behind: that zone no longer fits the 3.45 m deep gym and is the record only.)
#let tm-model = "the owner's treadmill (15 Nov 2026): 2.0 × 0.8 m"
#let tm-len = 2.0
#let tm-wid = 0.8
#let tm-clear = 2.0           // the manufacturer-type zone behind the belt of v2 (the record, quoted by the decisions log)
#let tm-behind = 0.5          // the zone behind the belt as drawn (owner, 15 Nov 2026)
#let tm-side = 0.5            // each side
#let tm-front = 0.25          // the treadmill's gap to the south wall
#let west-clear = (0.125, yn + 0.1, xg - 0.1, 24.0 - 0.125)   // FF-2: from the x 0 wall again · step 7: from the cantilever's west wall         // the gym's main room inside its walls (4.025 × 3.225); the pocket x 0.125–1.4 × y 19.35–20.55 north of it
#let tm = (west-clear.at(0) + tm-side, west-clear.at(3) - tm-front - tm-len, west-clear.at(0) + tm-side + tm-wid, west-clear.at(3) - tm-front)
#let tm-zones = (
  ("west side", (tm.at(0) - tm-side, tm.at(1), tm.at(0), tm.at(3)), west-clear),
  ("east side", (tm.at(2), tm.at(1), tm.at(2) + tm-side, tm.at(3)), west-clear),
  ("behind", (tm.at(0), tm.at(1) - tm-behind, tm.at(2), tm.at(1)), west-clear),
)
#let acoustic-wall = ((0, 19.25), (1.5, 19.25))   // FF-2: from x 0 · step 7: to the cantilever's west wall   // shared with bedroom 3 for x 0–1.5 (on B22): a double wall, target Rw ≈ 55 dB airborne (200 dense block + an independent lined stud, DETAILS.md); east of it the strip's light walls
#let arm-x0 = xo              // compatibility names (presentation.typ)
#let long-y0 = yn
#let arm-y0 = 19.25
#let gym-door = doors.find(d => d.room == "Gym")
#let gym-door-zone = (1.5, yn + 0.1, xg - 0.1, 21.65)   // the 1.0 m walkway inside the gym door (x 1.5–4.15 × y 20.65–21.65), from the door west to the equipment
#let court-landing = (xg + 0.1, yn + 0.1, xn + 0.1, 21.65)   // the court's west landing: the 1.0 m band in front of the gallery's glass door, where the gym's door opens (15 Nov 2026)
// ---------- The suite court (v2): the movement strip along the north edge (the three doors), the seating in the south part ----------
#let court-clear = (xg + 0.1, 19.35, xo - 0.1, 24.0 - 0.125)        // 5.55 × 4.525 (the gallery's end, the old nib, cuts its north-west corner)
#let court-clear-area = (court-clear.at(2) - court-clear.at(0)) * (court-clear.at(3) - court-clear.at(1)) - (xn + 0.1 - court-clear.at(0)) * (yn + 0.1 - court-clear.at(1))
#let court-strip = (xn + 0.1, 19.35, xo - 0.1, 20.55)                 // 1.2 m clear in front of the three doors
#let court-furniture = (
  (6.0, 22.95, 8.2, 23.8, [3-seat sofa 2.2 × 0.85]), (5.0, 21.7, 5.75, 22.45, [armchair]), (8.45, 21.7, 9.2, 22.45, [armchair]), (6.5, 21.95, 7.7, 22.65, [table 1.2 × 0.7]),
  (4.85, 23.2, 5.45, 23.8, [tree pot]), (9.25, 23.2, 9.85, 23.8, [plant]),   // 15 Nov 2026: the tree pot 0.45 m east, clear of the ladder's open panel
  // 10 Nov 2026 (owner, the courtyard haven study): the suite court as the family's WINTER sun room: two armchairs with backs and a small table in the middle band's north part (out of the doors' strip y 19.35–20.55): ≈ 2 h of direct January sun on the north strip, ≈ 3 h through the mashrabiya
  (7.1, 20.6, 7.85, 21.35, [winter armchair]), (8.65, 20.6, 9.4, 21.35, [winter armchair]), (8.0, 20.75, 8.5, 21.2, [table]),
  (9.85, 20.7, 9.95, 21.1, [socket pair · wall light (office door)]),
  // V8.1: the maintenance ladder's stone pilaster on the gym's east wall (studies/roof.typ page 2) and its walnut panel in the open position (180°, on the south jamb)
  (4.35, 21.65, 4.70, 22.95, [ladder pilaster · recess + panel]), (4.70, 22.75, 4.74, 23.65, [panel open]),   // 15 Nov 2026: 1.0 m south (y 21.65–22.95), south of the gym's door; studies/roof.typ and 3d/params.yaml to follow at the release
)
#let court-path = (court-strip, (xn + 0.1, 20.55, 7.0, 21.65), court-landing)   // V11.0 (17 Nov 2026): the strip + a 1.0 m approach band from the strip to the seating along the WEST side (x 5.9–7.0: the winter armchairs and their table of 10 Nov 2026 stand east of it, x 7.1–9.5) + the west landing (the glass door, the gym door)
#let court-drains = (((xn + 0.1, 19.45), (xn + 0.1, 20.45)), ((9.0, 19.4), (10.0, 19.4)), ((xo - 0.15, 19.45), (xo - 0.15, 20.4)))   // linear drains in front of the three doors (near-flush thresholds)
#let court-gutter = ((xg + 0.2, 23.75), (xo - 0.2, 23.75))          // the box gutter along the south side; the overflow spout through the south wall at x 7.1

// ---------- Privacy without a screen: the sight lines into the suite bedroom through its open court door ----------
#let bed = (10.9, 14.0, 12.7, 16.0)
#let entry-wardrobe = (10.0, 16.85, 10.6, 19.15)                     // the smallest fix: a full-height wardrobe 0.6 × 2.3 east of the court door, forming an entry zone x 8.95–10.0 (1.9 m long still showed the bed's head end from the sofa)
#let bed-door = (x0: 9.05, x1: 9.95, y-out: 19.25, y-in: 19.05)
#let sees-bed(E, blockers) = {
  let hit = false
  for k in range(61) {
    let px = bed-door.x0 + (bed-door.x1 - bed-door.x0) * k / 60
    let dx = px - E.at(0)
    let dy = bed-door.y-out - E.at(1)
    let xi = E.at(0) + dx * (bed-door.y-in - E.at(1)) / dy
    if xi >= bed-door.x0 - 1e-9 and xi <= bed-door.x1 + 1e-9 {
      for s in range(1, 120) {
        let y = bed-door.y-in - s * 0.05
        let x = E.at(0) + dx * (y - E.at(1)) / dy
        if y < 13.95 or x < 9.05 or x > 13.21 { break }
        if blockers.any(b => x > b.at(0) and x < b.at(2) and y > b.at(1) and y < b.at(3)) { break }
        if x > bed.at(0) and x < bed.at(2) and y > bed.at(1) and y < bed.at(3) { hit = true; break }
      }
    }
  }
  hit
}
#let eyes = (
  ([the gym's court door (open), standing in it], (xg + 0.15, 21.1)),
  ([the office's court door (open), standing in it], (xo - 0.05, 19.95)),
  ([the court seating: the sofa], (7.1, 23.35)),
  ([the court seating: the west armchair], (5.4, 22.1)),
  ([the court seating: the east armchair], (8.8, 22.1)),
  ([the court seating: the table], (7.1, 22.3)),
)
#let sight = eyes.map(((l, E)) => (l, sees-bed(E, ()), sees-bed(E, (entry-wardrobe,))))

// ---------- Furniture and fixtures (x0, y0, x1, y1, label) ----------
#let furniture = (
  // the suite bath (14 Nov 2026, M3 adopted): the WC closet on the shared wall to bedroom 1 (the wall-hung WC on its north wall, concealed cistern; a ducted extract fan); the shower on the bath's north wall back to back with the kids' shower over the one stack; the two basins on the east wall (their wastes north of the hood zone, the vanity's south end dry over it); the tub south
  (10.7, 6.6, 11.1, 7.15, [WC · wall-hung · shattaf]), (11.9, 8.1, 13.186, 9.0, [shower 1.3 × 0.9 (glass) · back to back with the kids']), (12.586, 9.1, 13.186, 10.05, [2 basins 0.95 · wastes north]), (12.586, 10.05, 13.186, 10.35, [vanity end (dry)]),
  (10.4, 9.6, 12.1, 10.35, [freestanding tub 1.7 × 0.75]), (11.3, 8.1, 11.8, 8.45, [towels]),
  // dressing: wardrobes for two, make-up table and full mirror
  (12.586, 10.55, 13.186, 13.8, [his wardrobes 3.25 m (sliding)]), (10.4, 13.2, 12.5, 13.8, [her wardrobes 2.1 m (sliding)]), (11.3, 10.55, 12.5, 10.95, [shoes · bags display]), (10.4, 11.7, 10.95, 12.9, [make-up · full mirror]), (11.5, 11.85, 12.0, 12.35, [ottoman]),
  // bedroom: king bed on the dressing wall facing south; the entry wardrobe east of the court door (the entry zone, the bed out of sight); the sitting corner by the east window
  (10.9, 14.0, 12.7, 16.0, [king bed 1.8 × 2.0]), (10.4, 14.0, 10.85, 14.45, []), (12.75, 14.0, 13.186, 14.45, []),
  (entry-wardrobe.at(0), entry-wardrobe.at(1), entry-wardrobe.at(2), entry-wardrobe.at(3), [wardrobe · entry zone]),
  (10.9, 18.0, 12.4, 19.1, [sitting]),
  // owner's office (east): the desk faces the south window; a sofa on the suite wall; shelves on the east wall; one fixed TV on the court wall; the door swings kept clear
  (10.6, 20.9, 12.2, 21.7, [desk 1.6 × 0.8 · faces S]), (11.15, 20.35, 11.65, 20.85, []), (10.7, 21.9, 11.2, 22.4, []), (11.5, 21.9, 12.0, 22.4, []),
  (12.786, 19.45, 13.186, 22.7, [bookshelves]), (10.95, 19.45, 12.65, 20.05, [sofa 1.7]), (11.0, 23.3, 12.3, 23.8, [cabinet]), (10.1, 21.0, 10.2, 22.2, [TV (office)]),
  // the suite court: the furniture test (seating for five, a table, plants)
  ..court-furniture,
  // gym (v2): the treadmill along the length on the west bay, facing the TV on the south wall; a power rack with the barbell and the pull-up bar, kettlebells, the bike, the pilates mat
  // 15 Nov 2026 (the adopted study): the treadmill against the west wall facing the TV, the 2.0 × 1.0 mat and the bike east of it, the dumbbell rack 1.2 × 0.5 in the pocket under the west window; the 1.0 m walkway from the court door kept free
  (tm.at(0), tm.at(1), tm.at(2), tm.at(3), [treadmill → S]), (0.45, 23.775, 1.65, 23.875, [TV (gym)]),
  (2.0, 21.65, 3.0, 23.65, [mat 1.0 × 2.0]), (3.2, 21.65, 3.8, 22.85, [bike]), (0.15, 19.4, 1.35, 19.9, [dumbbell rack 1.2 × 0.5]),
)
// fire safety (studies/fire_escape.typ): the suite bedroom's east window is its escape window (hinged casements, no screen)
#let escape-windows = (("Suite bedroom", (13.311, 15.0), (13.311, 18.6)),)   // V8.1: y 15.0–18.6
#let windows = (((0, 19.6), (0, 20.4)), ((0, 22.0), (0, 23.5)), ((2.0, 24), (3.9, 24)), ((10.5, 24), (12.8, 24)), ((13.311, 22.8), (13.311, 23.7)), ((8.95, 8.0), (8.95, 9.6)), ((13.311, 9.5), (13.311, 10.05)), ((13.311, 15.0), (13.311, 18.6)),
  ((6.0, 19.25), (7.0, 19.25)), ((7.6, 19.25), (8.6, 19.25)))   // gym: west (two) and south; office: south and (V8.1) a 0.90 east window at its south-east corner (morning light, cross-ventilation with the court door; a mashrabiya, non-escape); the clerestory windows of the living on the court's north wall
#let drains = (
  (((10.9, 7.15), (11.4, 7.55), (12.9, 7.55), (13.311, 7.1)), [suite bath (14 Nov 2026): the closet's WC under the kids' shower zone, the shower, the basins and the tub along the east wall, all to the one stack outside the east wall (y 7.05)]),
  (((12.6, 8.6), (13.1, 8.3), (13.311, 7.1)), []),
  (((12.9, 9.4), (13.15, 9.0), (13.15, 8.2), (13.311, 7.1)), []),
  (((11.2, 10.0), (12.4, 9.3), (13.15, 8.6), (13.15, 8.2), (13.311, 7.1)), []),
  (((7.1, 20.6), (7.1, 23.6)), [suite court: the floor falls SOUTH, away from the doors, to the box gutter]),
)

// ---------- Walking routes: (name, rect, wall allowance across it, what is deducted) ----------
#let routes = (
  ("Suite lobby", rect-pts(8.95, 6.5, 10.3, 11.9), 0.2, [½ wall each side]),
  ("Gym walkway (the court door → the equipment)", rect-pts(1.5, yn + 0.1, xg - 0.1, 21.65), 0.0, [inside the walls]),   // 15 Nov 2026
  ("Court movement strip (the three doors)", rect-pts(court-strip.at(0), court-strip.at(1), court-strip.at(2), court-strip.at(3)), 0.0, [clear]),
)
#let paths = (
  ("Suite door → bedroom door", ((8.95, 7.2), (9.5, 7.2), (9.5, 11.9))),
  ("Suite door → bath door", ((8.95, 7.2), (9.55, 7.2), (9.55, 9.2), (10.3, 9.2))),
  ("Suite door → dressing door", ((8.95, 7.2), (9.55, 7.2), (9.55, 11.05), (10.3, 11.05))),
  ("Bedroom door → bath door", ((9.5, 11.9), (9.6, 9.2), (10.3, 9.2))),
  ("Bed → court door", ((11.8, 16.0), (9.5, 17.0), (9.5, 19.25))),
  ("Gallery's glass door → gym door", ((4.95, 20.55), (4.95, 21.1), (xg, 21.1))),
  ("Gallery's glass door → court → office door", ((4.95, 20.55), (4.95, 21.0), (6.0, 21.0), (6.0, 19.95), (xo, 19.95))),
  ("Bed → court → ladder", ((11.8, 16.0), (9.5, 17.0), (9.5, 19.95), (5.9, 19.95), (5.2, 22.3), (4.75, 22.3))),
)

// ---------- Helpers ----------
#let q(p) = (p.at(0), -p.at(1))
#let r2(v) = str(calc.round(v, digits: 2))
#let r3(v) = str(calc.round(v, digits: 3))
#let r1(v) = str(calc.round(v, digits: 1))
#let area(P) = calc.abs(range(P.len()).map(i => { let a = P.at(i); let b = P.at(calc.rem(i + 1, P.len())); a.at(0) * b.at(1) - b.at(0) * a.at(1) }).sum()) / 2
#let bbox(P) = (calc.min(..P.map(p => p.at(0))), calc.min(..P.map(p => p.at(1))), calc.max(..P.map(p => p.at(0))), calc.max(..P.map(p => p.at(1))))
#let mid(a, b) = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
#let dist(a, b) = calc.sqrt(calc.pow(b.at(0) - a.at(0), 2) + calc.pow(b.at(1) - a.at(1), 2))
#let plen(P) = range(P.len() - 1).map(i => dist(P.at(i), P.at(i + 1))).sum()
#let path-len(n) = plen(paths.find(p => p.at(0) == n).at(1))
#let on-seg(p, a, b) = calc.abs(dist(a, p) + dist(p, b) - dist(a, b)) < 1e-6
#let inside(p, P) = {
  let n = P.len(); let c = false
  for i in range(n) {
    let a = P.at(i); let b = P.at(calc.rem(i + 1, n))
    if on-seg(p, a, b) { return true }
    if (a.at(1) > p.at(1)) != (b.at(1) > p.at(1)) {
      let x = a.at(0) + (p.at(1) - a.at(1)) * (b.at(0) - a.at(0)) / (b.at(1) - a.at(1))
      if p.at(0) < x { c = not c }
    }
  }
  c
}
#let box-overlap(a, b, eps: 0.001) = calc.min(a.at(2), b.at(2)) - calc.max(a.at(0), b.at(0)) > eps and calc.min(a.at(3), b.at(3)) - calc.max(a.at(1), b.at(1)) > eps
#let is-rect(P) = P.len() == 4 and calc.abs(P.at(0).at(1) - P.at(1).at(1)) < 1e-6 and calc.abs(P.at(1).at(0) - P.at(2).at(0)) < 1e-6
// clear ≈ axes minus half a wall on every edge: 250 mm on the outer walls (x 13.311, y 24, x 0), nothing on open edges, 200 mm elsewhere
#let outer-edges = (((13.311, 3.975), (13.311, 24.0)), ((0, 24.0), (13.311, 24.0)), ((0, 19.25), (0, 24.0)), ((5.8, 16.65), (8.95, 16.65)))   // FF-2   // step 7
#let open-edges = ()
#let edge-t(a, b) = {
  if open-edges.any(e => on-seg(a, ..e) and on-seg(b, ..e)) { 0.0 }
  else if outer-edges.any(e => on-seg(a, ..e) and on-seg(b, ..e)) { 0.25 }
  else { 0.2 }
}
#let clear-approx(P) = area(P) - range(P.len()).map(i => { let a = P.at(i); let b = P.at(calc.rem(i + 1, P.len())); dist(a, b) * edge-t(a, b) / 2 }).sum()
#let colours = (circ: rgb("#f2efe8"), suite: rgb("#efe0cf"), wet: rgb("#cfe6ef"), gym: rgb("#d9e4f2"), office: rgb("#e3e8d4"), open: rgb("#ffffff"))
#let green = rgb("#2f6b4f")
#let red = rgb("#b5452f")
#let room(n) = rooms.find(r => r.name == n)
#let sweep(d) = {
  let w = dist(d.a, d.b); let (ix, iy) = d.into
  let (ix, iy) = if d.out { (-ix, -iy) } else { (ix, iy) }
  bbox((d.a, d.b, (d.b.at(0) + ix * w, d.b.at(1) + iy * w), (d.a.at(0) + ix * w, d.a.at(1) + iy * w)))
}

// ---------- Checks ----------
#let issues = {
  let out = ()
  for r in rooms { if not r.pts.all(p => inside(p, zone)) { out.push(r.name + " leaves the zone") } }
  let parts = ()
  for r in rooms { for P in r.parts { parts.push((r.name, P)) } }
  for i in range(parts.len()) {
    for j in range(i + 1, parts.len()) {
      let (na, A) = parts.at(i); let (nb, B) = parts.at(j)
      if na != nb and box-overlap(bbox(A), bbox(B)) { out.push(na + " overlaps " + nb) }
    }
  }
  let free = area(zone) - rooms.map(r => area(r.pts)).sum()
  if calc.abs(free) > 0.01 { out.push("unassigned area " + r2(free) + " m²") }
  for (i, f) in furniture.enumerate() {
    let fb = (f.at(0), f.at(1), f.at(2), f.at(3))
    if not rooms.any(r => inside(((f.at(0) + f.at(2)) / 2, (f.at(1) + f.at(3)) / 2), r.pts) and r.col != "circ") { out.push("furniture " + repr(f.at(4)) + " not in a room") }
    for g in furniture.slice(i + 1) { if box-overlap(fb, (g.at(0), g.at(1), g.at(2), g.at(3))) { out.push("furniture " + repr(f.at(4)) + " overlaps " + repr(g.at(4))) } }
    for (n, P, w, t) in routes { if box-overlap(fb, bbox(P)) { out.push("furniture " + repr(f.at(4)) + " in the route " + n) } }
  }
  let swing = doors.filter(d => not d.open)
  for d in swing { for f in furniture { if box-overlap(sweep(d), (f.at(0), f.at(1), f.at(2), f.at(3))) { out.push("door " + repr(d.label) + " swing hits " + repr(f.at(4))) } } }
  for i in range(swing.len()) { for j in range(i + 1, swing.len()) { if box-overlap(sweep(swing.at(i)), sweep(swing.at(j))) { out.push("door swings clash: " + repr(swing.at(i).label) + " / " + repr(swing.at(j).label)) } } }
  for r in rooms.filter(r => r.col != "circ") { if not doors.any(d => d.room == r.name) { out.push(r.name + " has no door") } }
  for d in doors.filter(d => d.from != "outside") {
    let m = mid(d.a, d.b)
    let p = (m.at(0) - d.into.at(0) * 0.3, m.at(1) - d.into.at(1) * 0.3)
    let ok = if d.from == "circ" { rooms.filter(r => r.col == "circ").any(r => inside(p, r.pts)) } else { inside(p, room(d.from).pts) }
    if not ok { out.push("door " + repr(d.label) + " not reached from " + d.from) }
  }
  for d in doors.filter(d => d.from == "outside") {
    if not interfaces.any(i => i.pts.len() == 2 and on-seg(d.a, ..i.pts) and on-seg(d.b, ..i.pts)) { out.push("door " + repr(d.label) + " not on an interface") }
  }
  // no door between the suite bedroom and the office
  if doors.any(d => (d.room == "Owner's office" and d.from == "Suite bedroom") or (d.room == "Suite bedroom" and d.from == "Owner's office")) { out.push("a door between the suite bedroom and the office") }
  // the three court doors open onto the movement strip
  for d in doors.filter(d => d.room == "Suite court (open to the sky)" or d.from == "Suite court (open to the sky)") {
    let m = mid(d.a, d.b)
    let on-landing = d.room == "Gym" and m.at(1) >= court-landing.at(1) - 1e-6 and m.at(1) <= court-landing.at(3) + 1e-6   // 15 Nov 2026: the gym's door opens on the west landing in front of the gallery's glass door
    if m.at(1) > court-strip.at(3) + 1e-6 and not on-landing { out.push("court door " + repr(d.label) + " not on the north strip or the west landing") }
  }
  for (n, P, w, t) in routes {
    let (x0, y0, x1, y1) = bbox(P)
    if calc.min(x1 - x0, y1 - y0) - w < 1.0 - 1e-6 { out.push("route " + n + " under 1.0 m clear") }
  }
  if court-strip.at(3) - court-strip.at(1) < 1.2 - 1e-6 { out.push("court movement strip under 1.2 m") }
  for f in court-furniture {
    if not inside(((f.at(0) + f.at(2)) / 2, (f.at(1) + f.at(3)) / 2), room("Suite court (open to the sky)").pts) { out.push("court furniture " + repr(f.at(4)) + " outside the court") }
    for s in court-path { if box-overlap(s, (f.at(0), f.at(1), f.at(2), f.at(3))) { out.push("court furniture " + repr(f.at(4)) + " in the free path") } }
  }
  // the treadmill: its clear zones inside the gym and free of furniture; the gym door's landing free
  if tm.at(0) < west-clear.at(0) + tm-side - 1e-6 or tm.at(3) > west-clear.at(3) + 1e-6 { out.push("treadmill clearances on the west band") }
  for (n, z, within) in tm-zones {
    if z.at(0) < within.at(0) - 1e-6 or z.at(1) < within.at(1) - 1e-6 or z.at(2) > within.at(2) + 1e-6 or z.at(3) > within.at(3) + 1e-6 { out.push("treadmill zone " + n + " outside the gym") }
    let need = if n == "behind" { tm-behind } else { tm-side }
    if (if n == "behind" { z.at(3) - z.at(1) } else { z.at(2) - z.at(0) }) < need - 1e-6 { out.push("treadmill zone " + n + " under " + str(need) + " m") }
    for f in furniture.filter(f => f.at(4) != [treadmill → S]) { if box-overlap(z, (f.at(0), f.at(1), f.at(2), f.at(3))) { out.push(repr(f.at(4)) + " in the treadmill's " + n + " zone") } }
  }
  for f in furniture { if box-overlap(gym-door-zone, (f.at(0), f.at(1), f.at(2), f.at(3))) { out.push(repr(f.at(4)) + " blocks the gym door") } }
  // the bed is out of sight from the gym door, the office door and the court seating, with the doors open
  for (l, before, after) in sight { if after { out.push("the bed is seen from " + repr(l)) } }
  // no window from the suite bedroom onto the double-height living (x 8.95, y 13–19.25)
  for (a, b) in windows { if calc.abs(a.at(0) - 8.95) < 1e-6 and calc.abs(b.at(0) - 8.95) < 1e-6 and calc.max(a.at(1), b.at(1)) > 13.0 and calc.min(a.at(1), b.at(1)) < 19.25 { out.push("window from the suite onto the double-height living") } }
  out
}
#let H(t) = text(9.5pt, weight: "bold", fill: green, t)

// ================= PAGE 1 · plan + rooms + checks =================
#text(15pt, weight: "bold", fill: green)[First floor · the south wing v2 (gym west, the suite court, the office east) and the master suite]
#h(8pt) #text(8pt, fill: gray)[Taif / Palm House · CSV coordinates (x east, y south) · wall centre lines · north up]
#v(-2pt)
#text(10pt, weight: "bold")[First floor, part 2 of 2 (part 1: studies/ff_family.typ) · owner's decision 1 Nov 2026 (south wing v2): the gym on the west band, the suite court from the gym to the office, the office on the east, the three court doors on a 1.2 m strip; 14 Nov 2026: the suite's wet rooms re-planned (M3 adopted), lobby, dressing and bedroom unchanged; 15 Nov 2026: the gym gives bedroom 3's entry strip and the nib to the family part, its door from the court]
#v(2pt)
#grid(columns: (auto, 1fr), column-gutter: 14pt,
  cetz.canvas(length: plan-scale, {
    import cetz.draw: *
    let poly(P, ..args) = line(..P.map(q), close: true, ..args)
    for (n, P) in neighbours {
      poly(P, fill: luma(238), stroke: (paint: luma(185), dash: "dashed"))
      let (x0, y0, x1, y1) = bbox(P)
      content(q(((x0 + x1) / 2, (y0 + y1) / 2)), box(width: (x1 - x0) * plan-scale * 0.95, align(center, text(5pt, fill: gray, n))))
    }
    for r in rooms { poly(r.pts, fill: colours.at(r.col), stroke: 0.6pt + rgb("#3d4a45")) }
    for (l, P) in below { poly(P, stroke: (paint: rgb("#8a5a2b"), dash: "dotted", thickness: 0.7pt)) }
    rect(q((court-strip.at(0), court-strip.at(1))), q((court-strip.at(2), court-strip.at(3))), fill: rgb("#eef5e8"), stroke: (paint: green, thickness: 0.4pt, dash: "dotted"))
    for (x0, y0, x1, y1, l) in furniture {
      rect(q((x0, y0)), q((x1, y1)), fill: white.transparentize(25%), stroke: (paint: luma(110), thickness: 0.4pt, dash: "dashed"))
      content(q(((x0 + x1) / 2, (y0 + y1) / 2)), angle: if (y1 - y0) > (x1 - x0) * 1.3 { 90deg } else { 0deg }, text(4.0pt, fill: luma(80), l))
    }
    let label-at = ("Suite lobby": (9.62, 10.6), "Suite bath": (11.2, 9.35), "Suite WC (closet)": (10.9, 7.6), "Suite dressing": (11.75, 12.85), "Suite bedroom": (11.5, 17.3), "Suite court (open to the sky)": (7.6, 21.05), "Gym": (3.5, 23.3), "Owner's office": (11.65, 22.75))
    for r in rooms {
      let (x0, y0, x1, y1) = bbox(r.pts)
      let c = label-at.at(r.name, default: ((x0 + x1) / 2, (y0 + y1) / 2))
      content(q(c), align(center, text(if r.name.starts-with("Suite WC") { 4.6pt } else { 5.8pt })[*#(if r.name.starts-with("Suite WC") { "WC" } else { r.name })*\ #r2(area(r.pts)) m²]))
    }
    line(..zone.map(q), close: true, stroke: 1.6pt + rgb("#3d4a45"))
    for (a, b) in windows { line(q(a), q(b), stroke: 2.6pt + rgb("#1f7a99")) }
    for d in doors {
      line(q(d.a), q(d.b), stroke: (if d.open { 1.6pt } else { 3pt }) + red)
      if not d.open {
        let w = dist(d.a, d.b); let (ix, iy) = if d.out { (-d.into.at(0), -d.into.at(1)) } else { d.into }
        line(q(d.a), q((d.a.at(0) + ix * w, d.a.at(1) + iy * w)), stroke: (paint: red, thickness: 0.4pt))
      }
    }
    for itf in interfaces {
      line(..itf.pts.map(q), stroke: 2.6pt + rgb("#2f8a3f"))
      content(q(itf.at), anchor: itf.anchor, box(width: 3.2cm, align(if itf.anchor == "east" { right } else { left }, text(4.6pt, fill: rgb("#2f8a3f"), itf.label))))
    }
    for (P, l) in drains { line(..P.map(q), stroke: (paint: rgb("#1f7a99"), thickness: 0.8pt, dash: "dashed"), mark: (end: ">", fill: rgb("#1f7a99"), scale: 0.35)) }
    for (a, b) in court-drains { line(q(a), q(b), stroke: 1.4pt + rgb("#1f7a99")) }
    line(q(court-gutter.at(0)), q(court-gutter.at(1)), stroke: (paint: rgb("#1f7a99"), thickness: 1.2pt, dash: "dotted"))
    // the treadmill's clear zones
    for (n, z, w) in tm-zones { rect(q((z.at(0), z.at(1))), q((z.at(2), z.at(3))), fill: rgb("#fdf0d8"), stroke: (paint: rgb("#d08a00"), thickness: 0.3pt, dash: "dotted")) }
    line(q(acoustic-wall.at(0)), q(acoustic-wall.at(1)), stroke: 3pt + red)
    content(q((0.75, 19.05)), text(4.0pt, fill: red)[double wall Rw ≈ 55 dB · B22])
    // the sight lines from the court seating through the open bedroom door (blocked by the entry wardrobe)
    for E in ((7.1, 23.35), (5.4, 22.1), (8.8, 22.1)) { line(q(E), q((9.5, 19.25)), stroke: (paint: rgb("#8a5a2b"), thickness: 0.4pt, dash: "dotted")) }
    // the court's south side: the mashrabiya screen (owner, 2 Nov 2026); 10 Nov 2026: its MIDDLE PANELS made to open in winter (hinged or sliding, closing tight in dust; non-structural) so the January noon sun reaches the court's middle band
    line(q((xg, 24.25)), q((xo, 24.25)), stroke: (paint: rgb("#8a5a2b"), thickness: 1.0pt, dash: "dashed")); content(q((7.1, 24.55)), text(4.2pt, fill: rgb("#8a5a2b"))[south side: mashrabiya screen PROPOSED (owner's choice open)])
    content(q((4.52, 23.0)), anchor: "north", text(3.6pt, fill: rgb("#8a5a2b"))[ladder ↑ roof])
    content(q((8.85, 16.0)), anchor: "east", box(width: 1.9cm, align(right, text(4.6pt, fill: red)[solid wall: no window onto the double-height living])))
    line(q((2.75, 25.3)), q((4.75, 25.3)), stroke: 1.2pt)
    content(q((3.75, 25.7)), text(5.5pt)[2 m])
  }),
  [
    #H[Rooms]
    #table(columns: (auto, auto, auto, auto), stroke: none, inset: 2pt, fill: (_, y) => if calc.even(y) { rgb("#efece4") },
      [*Room*], [*Axes w × d (m)*], [*Axes m²*], [*≈ clear m²*],
      ..rooms.map(r => {
        let (x0, y0, x1, y1) = bbox(r.pts)
        ([#r.name], [#if is-rect(r.pts) [#r2(x1 - x0) × #r2(y1 - y0)] else [polygon]], [#r2(area(r.pts))], [#if r.col == "open" [#r2(court-clear-area)] else [#r2(clear-approx(r.pts))]])
      }).flatten(),
      [*Zone*], [], [*#r2(area(zone))*], [],
    )
    #text(5.8pt, fill: gray)[Clear ≈ axes minus half a wall on every edge (250 mm outer, 200 mm inner), corners ignored; the court: 5.55 × 4.525 inside its walls minus the nib.]
    #v(2pt)
    #if issues.len() == 0 { text(fill: green, weight: "bold")[✓ All rooms inside the zone · no overlaps · no unassigned area · furniture inside its room, not overlapping, out of the routes · door swings clear and not clashing · the three court doors on the 1.2 m strip or the west landing · the court seating out of the strip · the treadmill with its zone (#r2(tm-side) m each side, #r2(tm-behind) m behind; 15 Nov 2026) · the bed out of sight from the gym door, the office door and the court seating (doors open) · no door bedroom ↔ office] } else { std.block(fill: rgb("#fbe3dd"), inset: 5pt, radius: 2pt)[#text(fill: red, weight: "bold")[ISSUES]\ #issues.map(i => [• #i]).join(linebreak())] }
    #v(3pt)
    #H[Key numbers]
    - *Suite:* lobby #r2(area(room("Suite lobby").pts)) · bath #r2(area(room("Suite bath").pts)) + WC closet #r2(area(room("Suite WC (closet)").pts)) · dressing #r2(area(room("Suite dressing").pts)) · bedroom #r2(area(room("Suite bedroom").pts)) = *#r2(area(room("Suite lobby").pts) + area(room("Suite bath").pts) + area(room("Suite WC (closet)").pts) + area(room("Suite dressing").pts) + area(room("Suite bedroom").pts)) m² indoors* + the suite court.
    - *Gym* #r2(area(room("Gym").pts)) m² on axes (≈ #r2(clear-approx(room("Gym").pts)) clear; the main room #r2(xg * (24.0 - yn)) / #r2((west-clear.at(2) - west-clear.at(0)) * (west-clear.at(3) - west-clear.at(1))) + the pocket #r2(1.5 * (yn - 19.25)) / #r2(1.275 * (yn - 19.35))) · *suite court* #r2(area(room("Suite court (open to the sky)").pts)) m² on axes (≈ #r2(court-clear-area) clear) · *owner's office* #r2(area(room("Owner's office").pts)) m² (≈ #r2(clear-approx(room("Owner's office").pts)) clear).
    - *Walked:* the gallery's glass door → the gym door ≈ #r1(path-len("Gallery's glass door → gym door")) m, → the office door ≈ #r1(path-len("Gallery's glass door → court → office door")) m; bed → court ≈ #r1(path-len("Bed → court door")) m; bed → the ladder's foot ≈ #r1(path-len("Bed → court → ladder")) m.
    #v(2pt)
    #H[Sight lines into the suite bedroom (its court door open; plan)]
    #table(columns: (2fr, auto, auto), inset: 2pt, stroke: 0.4pt + luma(170), fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f1efe8") },
      [*From*], [*without the fix*], [*with the entry wardrobe*],
      ..sight.map(((l, a, b)) => ([#l], [#if a [the bed is seen] else [bed hidden]], [#if b [the bed is seen] else [bed hidden]])).flatten())
    #text(5.8pt, fill: gray)[Rays through the 0.9 m door opening (0.2 m wall) into the room, stopped by the walls and the wardrobe; the bed 1.8 × 2.0 at x 10.9–12.7, y 14–16.]
    #v(2pt)
    #text(6pt, fill: gray)[Plan: red = doors (thin = sliding) with swing line · blue = windows, blue lines = the court's linear drains, dotted = its box gutter · green dotted = the 1.2 m movement strip · brown dotted = ground floor below and the sight lines · grey = the family part (fixed).]
  ],
)

// ================= PAGE 2 · rooms, court details, walls, questions =================
#pagebreak()
#set text(size: 6.8pt)
#let bb(n) = bbox(room(n).pts)
#let wd(n) = { let (x0, y0, x1, y1) = bb(n); r2(x1 - x0) + " × " + r2(y1 - y0) }
#text(15pt, weight: "bold", fill: green)[Master suite, suite court, gym and office · rooms, the court's details, walls, questions]
#v(4pt)
#grid(columns: (1fr, 1fr), column-gutter: 18pt,
  [
    #H[Suite lobby, bath, dressing · the wet rooms re-planned (14 Nov 2026, M3 adopted with the owner's adjustments)]
    - The suite door (from the family living, FF-1) opens into a distributor: bath, dressing and bedroom each open off it; the bedroom door at the lobby's south end (a bent entry). The lobby, the dressing (#wd("Suite dressing") m) and the bedroom are untouched.
    - *The bath* #wd("Suite bath") m on axes (≈ #r2(clear-approx(room("Suite bath").pts)) m² clear), its door from the lobby at y 8.8–9.6: the *shower 1.3 × 0.9 on its north wall*, back to back with bedroom 1's shower on the shared wet wall y 8.0 over the one east stack; the *two basins on the east wall* (0.95 m with their wastes north of y 10.05; the vanity's south end stands dry over the kitchen hood's zone: no drain over it); the *tub* 1.7 × 0.75 along the south wall. *The WC closet* #wd("Suite WC (closet)") m on axes (1.0 × 1.3 clear) on the shared wall to bedroom 1: the wall-hung WC with a concealed cistern on its north wall, a *hinged fluted-glass door 0.70 with a slim black frame on its south wall, opening out into the bath*, closing tight; a ducted extract fan; the north wall acoustic (dense block, insulation, no sockets back to back: bedroom 1 behind it). The glass door's swing (y 8.0–8.7) is clear of the shower, the basins and the bath door's swing (checked). *Lost from today:* the walk-in shower on the east wall and the 1.6 m vanity on the west wall; the bath 3.95 → 2.45 m deep.
    #v(2pt)
    #H[Suite bedroom · #r2(area(room("Suite bedroom").pts)) m² · privacy without a screen]
    - *King bed* on the dressing wall facing south; the sitting corner by the east (escape) window; *no door to the office* (owner).
    - *The court door* (0.9 m sliding glass, x 9.05–9.95) opens onto an *entry zone* inside the room (x 8.95–10.0, y 16.85–19.25) formed by a full-height *wardrobe 0.6 × 2.3* east of it: the *smallest fix* the sight-line test needs. Without it the bed is seen from the court seating through the open door (table on page 1); with it the bed is hidden from the gym door, the office door and every seat. The bedroom has no window on the court: the glass door gets a curtain.
    #v(2pt)
    #H[Suite court · #r2(area(room("Suite court (open to the sky)").pts)) m² on axes, ≈ #r2(court-clear-area) m² clear · open to the sky, four sides]
    - From the gym's east wall (x #r2(xg)) to the office (x #r2(xo)), y 19.25–24.0: 5.75 × 4.75 on axes less the gallery's end (the old nib, 1.55 × 1.3) in its north-west corner; 5.55 × 4.525 inside its walls. Sides: north the double-height living's south wall with its clerestory windows (+5.00 … +6.00, 1.40 m above the court floor) and the bedroom's court door; west the gallery's end with its glass door 1.10 (15 Nov 2026) and the gym (solid, its door on x 4.25 beside the gallery's end); east the office (solid, its court door); south the facade frame (the cornice and the parapet run across on R8; the infill is the owner's choice: a solid wall, a mashrabiya screen (recommended, *proposed*) or a 1.1 m wall, `studies/south_wing.typ` § v2).
    - *Movement strip:* the bedroom's sliding door and the office's door (hinged, into the office) open onto a *1.2 m clear strip* along the north edge (x 5.9–9.9, y 19.35–20.55); the gallery's glass door (hinged, into the court) and the gym's door (hinged, into the gym; x 4.25, y 20.65–21.55) on the *west landing* in front of it (x 4.35–5.9, y 20.65–21.65); the swings do not clash (checked). The seating zone is in the south part, out of the strip.
    - *Furniture test:* a 3-seat sofa against the south side, two armchairs and a table 1.2 × 0.7: seating for five; plants in the corners and a tree pot by the gym wall; a free band ≥ 1.0 m from the strip to the seats (checked).
    - *Near-flush doors (note for the engineer):* the court floor falls *south* at 1.5 % away from the doors to a box gutter along the south side (two outlets, internal downpipes in the south wall) with an *overflow spout* through the south wall (x ≈ 7.1, below the threshold level); *linear slot drains* in front of each of the three doors; the membrane turned up ≥ 150 mm behind the slot drains and under the door sills (a low-threshold detail: threshold ≤ 20 mm, the drain grating flush); the court's structural slab set 0.10–0.15 below the first-floor slab (a depressed zone in the men's majlis roof, its soffit unchanged) so the falls, the screed and the tiles end flush with the indoor floors.
  ],
  [
    #H[Gym · the west band #wd("Gym") on axes (with its pocket), #r2(area(room("Gym").pts)) m², ≈ #r2(clear-approx(room("Gym").pts)) m² clear · 15 Nov 2026]
    - *15 Nov 2026 (owner, the twins option adopted, `studies/west_wing_ff.typ`):* the gym gives *bedroom 3's entry strip* (x 1.5–4.25 × y 19.25–20.55) to the family part and the *nib* to the gallery, which now ends at y 20.55 with a glass door onto the court. It keeps the west band south of y 20.55 (4.025 × 3.225 clear) and a *pocket* x 0–1.5 by its west window (1.275 × 1.2 clear, open to the room on its south side) for the *dumbbell rack 1.2 × 0.5*. Its *door from the court* on x 4.25 (y 20.65–21.55, opening into the gym), one step from the gallery's glass door: the extended gallery's west wall at its end is bedroom 3's door, so no door from the gallery; the nib's sliding door and court door are gone. Windows west (the pocket's, and the main room's) and south (x 2.0–3.9); one fixed TV on the south wall in front of the treadmill.
    - *Treadmill* (#tm-model) against the west wall facing south, #r2(tm-side) m clear each side and *#r2(tm-behind) m free behind it* (the owner's zone; the v2 manufacturer-type 2.0 m no longer fits the 3.45 m deep room), 0.5 m off the west wall face: on the *2.75 m solid bay between the west outer wall and beam B10* (the stiffest bay of the wing). East of it the *2.0 × 1.0 mat* and the *bike*; a 1.0 m walkway from the door west to the equipment (checked). The power rack and the kettlebells of v2 are given up.
    - *What carries it (traced, `studies/structure.typ`):* inside the column frame C6 / C13 / C19 (y 19.25) – C7 / C14 / C20 (y 24): the west outer wall on the ground-floor west wall; B10 on x 2.75 (C13 – C14, over the foyer's 1.8 m opening); *B19 on x 4.25 between C19 and C20* (the gym's east wall); on y 19.25 the double wall remains for x 0–1.5 only (on B22); over x 1.5–4.25 bedroom 3's strip opens into its room (B22 and B8 carry the slab as before: for the engineer's list); the strip's walls x 1.5 and y 20.55 light double gypsum on the men's majlis roof slab; the south wall on B9. No column or beam moved; R21 unchanged.
    - *Acoustics:* the *double wall to bedroom 3* on y 19.25, x 0–1.5 (200 mm dense block + an independent stud lining with mineral wool, two layers of acoustic board, target *Rw ≈ 55 dB*, ≈ 50 dB on site, sealed at the top, no sockets back to back); the strip's gypsum walls (x 1.5, y 20.55) to the same lining standard: bedroom 3's entry strip, not its bed, is behind them.
    #v(2pt)
    #H[Owner's office · #wd("Owner's office") m on axes, #r2(area(room("Owner's office").pts)) m² (≈ #r2(clear-approx(room("Owner's office").pts)) m² clear)]
    - East, beside the suite bedroom, *no door between them*. The desk faces the south window (x 10.5–12.8); a sofa on the suite wall; bookshelves on the east wall; one fixed TV on the court wall; a *0.90 east window* at the south-east corner (y 22.8–23.7: morning light, cross-ventilation with the court door; a mashrabiya, not an escape window). *Door (V8.1):* the court door only (x #r2(xo), y 19.5–20.35, opening into the office, a simple door): the owner from the bedroom → court → office, the family from the gym → court → office; *visitors are met in the men's majlis*, never upstairs.
    #v(2pt)
    #H[Doors on the court (V8.1: simple doors)]
    - The three court doors are ordinary doors: the bedroom's sliding glass (a curtain inside), the gym's hinged into the gym (from the court's west landing), the office's hinged into the office; the gallery's glass door hinged into the court; privacy locks at most, no key on either side. The *ladder's panel* in the court is the one locked element: a key cylinder, the key with the parents (`studies/roof.typ` page 2).
    #v(2pt)
    #H[Questions for the owner]
    + The court's south side: solid wall, mashrabiya screen (recommended) or a 1.1 m wall (`studies/south_wing.typ`).
    + The clerestory windows on the court: openable vents as today (the living's smoke outlets); V8.1 the court is no escape route, so no fire-resisting glazing is needed for that; privacy (sill 1.40 above the court floor, or obscured glass) remains (`studies/fire_escape.typ`).
  ],
)
