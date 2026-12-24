// site_plan.typ · Taif / Palm House V8.1 (work) · SITE AND SERVICES PLAN (design review S-01 … S-08, E-04 … E-06; open item 20) · 2 Nov 2026 · 3 Nov 2026: the septic and the tanks corrected (owner).
// Drawn on the site base (base.typ: the plot, the M line, the gate, the palms, the v2 pegs). 5 Nov 2026, THE OWNER'S ANSWERS on the existing buildings: the old house
// (one-storey RC, the old majlis INSIDE it) is WEST of the driveway along the west boundary as on the deed sketch; its covered parking (2 cars) and the existing ground
// tank are SOUTH of the old house, west of the driveway near peg R; the reserved tank next to the existing one; the septic outside the north wall near C1 serves the old
// house and takes the new house's drains too; NOTHING of the farm lies south of the build land. Every old-building position is approximate, to be measured on site.
// EVERY SITE POSITION HERE IS PROPOSED, TO CONFIRM WITH THE OFFICIAL SURVEY AND THE ENGINEERS. No system is designed: positions, routes and rules only.
// Site frame (base.typ): origin = peg M1 = the main gate's east post; y along the M line southwards; x east. The house = the CSV frame + (0.91, 6.0734) (8 Nov 2026: B1 6.00 m from M1, the owner's car test; 6 Nov 2026: 5.563; before 5.063) (4 Nov 2026: the owner moved the house 1.238 m south on site, B1 5.00 m from M1).
#import "@preview/cetz:0.4.2"
#import "../base.typ": land, env, drv, lane, nwall, south, T1, T2, Ms, north, dist, seg-dist, edges, ray, C1, R, S as peg-S, well, site-pts
#import "../design_gf.typ": site-boxes, outline-csv-gf-floor, shift as gf-shift   // S-3 (23 Dec 2026): the outline and the yard items are READ from the plan
#import "g3_escape.typ": gf-doors   // S-3: the outside doors
#import "g4_services.typ" as g4   // S-3: the hood outlet, the malqaf's shaft, the east wall's line
#set page(paper: "a4", flipped: true, margin: 9mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 7.2pt)
#let ink = rgb("#3d4a45")
#let accent = rgb("#5a7d2a")
#let red = rgb("#b5452f")
#let blue = rgb("#2f5f8a")
#let green = rgb("#2f7a3f")
#let amber = rgb("#b58a1f")
#let stone = rgb("#c9a86a")
#let r1(v) = str(calc.round(v, digits: 1))
#let r2(v) = str(calc.round(v, digits: 2))
#let H(body) = text(9.5pt, weight: "bold", fill: accent, body)
#let OK = text(fill: green, weight: "bold")[OK]
#let NV = text(fill: amber, weight: "bold")[to confirm]
#let PF(ok) = if ok { OK } else { text(fill: red, weight: "bold")[FAIL] }   // S-3 (23 Dec 2026): a rule's mark beside its measured value
#let plen(P) = range(P.len() - 1).map(i => dist(P.at(i), P.at(i + 1))).sum()
#let box-dist(b, p) = { let dx = calc.max(b.at(0) - p.at(0), 0, p.at(0) - b.at(2)); let dy = calc.max(b.at(1) - p.at(1), 0, p.at(1) - b.at(3)); calc.sqrt(dx * dx + dy * dy) }
#let seg-box-dist(a, b, bx) = calc.min(..range(11).map(i => box-dist(bx, (a.at(0) + (b.at(0) - a.at(0)) * i / 10, a.at(1) + (b.at(1) - a.at(1)) * i / 10))))
#let inside(p, P) = ray(p, P)

// ---------- The house in the site frame ----------
#let shift = (0.91, 7.3734)   // 17 Nov 2026 (owner): the whole house 1.3 m further south (B1 7.29 m from M1) with the NE corner as one step (studies/step_corner.typ option 6); every house-attached position below is written as (CSV y + shift.at(1)); 8 Nov 2026 (owner, the car test on site): B1 exactly 6.00 m from M1, a further 0.5104 m south (every house-attached literal below carries it); 6 Nov 2026 (owner): a further 0.50 m south (studies/shift_south.typ adopted; every house-attached literal below carries it); 4 Nov 2026 (owner, on site): 1.238 m further south than V8.3; everything attached to the house moves with it, the gate, the driveway, the tanks and the septic stay
#let dy = 2.2484                // the house's move south since V8.3 (the positions below that were fixed in the site frame in V8.2–V8.3 and belong to the house carry it)
#let S(p) = (p.at(0) + shift.at(0), p.at(1) + shift.at(1))
#assert(calc.abs(shift.at(0) - gf-shift.at(0)) < 1e-9 and calc.abs(shift.at(1) - gf-shift.at(1)) < 1e-9, message: "ERROR: site_plan.typ: the shift differs from design_gf.typ.")   // S-3
#let house = outline-csv-gf-floor.map(S)   // S-3 (23 Dec 2026): drawn for the idea: the outline READ from design_gf.typ (outline-csv-gf-floor: the step x 10.775 / y 4.30, the east wall x 14.3, y −1.0 … 24.25) · before: #let house = ((0, 0), (11.275, 0), (11.275, 3.2), (13.311, 3.2), (13.311, 24.0), (0, 24.0)).map(S) · 17 Nov 2026: the stepped NE corner
#let court = ((4.75, 7.9), (8.45, 7.9), (8.45, 13.0), (4.75, 13.0)).map(S); #let court-gf = ((4.25, 5.1), (8.95, 5.1), (8.95, 13.0), (4.25, 13.0)).map(S)   // S-3 (23 Dec 2026): drawn for the idea: court = the courtyard's SKY opening at the first floor and the roof (R-7); court-gf = the courtyard's floor with the covered north liwan (data/rooms_gf.csv) · before: #let court = ((5.8, 6.5), (8.95, 6.5), (8.95, 13.0), (5.8, 13.0)).map(S)
#let scourt = ((4.25, 19.25), (8.95, 19.25), (8.95, 24.25), (4.25, 24.25)).map(S)   // S-3 (23 Dec 2026): drawn for the idea: the south court is a FIRST-FLOOR terrace over the men's majlis (FF-22): drawn dashed, no ground-level court · before: #let scourt = ((4.25, 20.55), (5.8, 20.55), (5.8, 19.25), (10.0, 19.25), (10.0, 24.0), (4.25, 24.0)).map(S)
#let door-of(key) = { let d = gf-doors.find(d => d.name.starts-with(key)); assert(d != none, message: "ERROR: site_plan.typ: no ground-floor door named " + key + " in studies/g3_escape.typ (gf-doors)."); (S(d.a), S(d.b)) }; #let d-family = door-of("Family entry")   // S-3 (23 Dec 2026): drawn for the idea: the three outside doors READ from studies/g3_escape.typ (gf-doors) · before: #let d-family = (S((3.0, 0)), S((4.0, 0)))
#let d-guest = door-of("Guest entrance")   // S-3 (23 Dec 2026): drawn for the idea · before: #let d-guest = (S((0, 21.5)), S((0, 22.9)))
#let d-service = door-of("Outside (service) door")   // S-3 (23 Dec 2026): drawn for the idea: the idea's service door is on the STEP WALL y 4.30 (x 10.95–11.95), not on the east wall · before: #let d-service = (S((13.311, 7.2)), S((13.311, 8.1)))
#let win-rows = csv("../data/windows_idea.csv", row-type: dictionary); #let gwin(room, pred) = { let r = win-rows.find(r => r.floor == "GF" and r.room == room and r.faces.ends-with("outside") and pred(r)); assert(r != none, message: "ERROR: site_plan.typ: no outside window of " + room + " in data/windows_idea.csv."); (S((float(r.x0), float(r.y0))), S((float(r.x1), float(r.y1)))) }; #let w-kitchen = gwin("Kitchen", r => true)   // S-3 (23 Dec 2026): drawn for the idea: the windows READ from the idea's window schedule (data/windows_idea.csv) · before: #let w-kitchen = (S((13.311, 8.7)), S((13.311, 10.1)))
#let hood-out = { let h = g4.east-openings.find(o => o.at(0).contains("hood")); assert(h != none and calc.abs((h.at(1) + h.at(2)) / 2 - g4.hood-out.at(1)) < 1e-6, message: "ERROR: site_plan.typ: the hood outlet differs from studies/g4_services.typ."); (S((g4.east, h.at(1))), S((g4.east, h.at(2)))) }   // S-3 (23 Dec 2026): drawn for the idea: READ from studies/g4_services.typ (the east wall x 14.3, y 11.0–12.0) · before: #let hood-out = (S((13.311, 10.2)), S((13.311, 11.2)))
#let ext-wins = win-rows.filter(r => r.floor == "GF" and r.faces.ends-with("outside")).map(r => (r.room + " window (" + r.id + ")", (S((float(r.x0), float(r.y0))), S((float(r.x1), float(r.y1)))))); #let openings = (("the family entrance", d-family), ("the guest entrance", d-guest), ("the service door", d-service), ("the hood outlet", hood-out)) + ext-wins; #let near(bx) = openings.map(((l, sg)) => (l, seg-box-dist(..sg, bx))).sorted(key: d => d.at(1))   // S-3 (23 Dec 2026): drawn for the idea: the idea has NO dining window on the east wall; `openings` = EVERY ground-floor opening to the outside (3 doors, the hood outlet, the schedule's outside windows) · before: #let w-dining = (S((13.311, 14.5)), S((13.311, 17.5)))
#let east-face = house.map(p => p.at(0)).fold(0.0, calc.max) + 0.125      // S-3 (23 Dec 2026): drawn for the idea: 14.3 + 0.125 + the shift (was 13.311 + …) · before: #let east-face = 13.311 + 0.125 + shift.at(0) · the east wall's outer face: 14.346
#let gate = ((-3.95, 0.73), (0, 0))                 // the existing 4 m main gate across the driveway's north end; M1 is its east post
#let gate-w = dist(..gate)
#let drv-w = 3.95

// ---------- 1 · Access, parking, paths (proposed) ----------
// 8 Nov 2026 (owner, his car tested on site): a FULL FORWARD TURN from the gate into the north strip, in one move, needs B1 6.00 m from M1 (the house moved a further 0.5104 m south).
// The swept path of the design car (assumed: a large family SUV 5.0 × 2.0 m, wheelbase 2.85, kerb-to-kerb turning circle Ø 11.8 m): in through the 4 m gate heading south on the line 2.2 m
// west of M1 (0.55 m from each gate post), the left turn starting as the car passes the gate (the rear axle 1.3 m north of M1's line), 90° round the centre turn-c, then east into the bay.
// Every point of the car's body sampled along the path (32 positions); the clearances below are measured to the house's outer wall faces, the gate posts and the boundary wall.
#let car = (L: 5.0, W: 2.0, wb: 2.85, ro: 1.15, fo: 1.0, rw: 5.9, track: 1.7)
#let car-R = car.rw
#let car-Rr = calc.sqrt(car.rw * car.rw - car.wb * car.wb) - car.track / 2       // the rear axle's turning radius (4.32)
#let car-Ri = car-Rr - car.W / 2
#let car-Ro = calc.sqrt(calc.pow(car-Rr + car.W / 2, 2) + calc.pow(car.wb + car.fo, 2))   // the outer front corner's radius (6.56)
#let turn = (x: -2.2, y: -1.3)
#let turn-c = (turn.x + car-Rr, turn.y)
#let turn-ye = turn.y + car-Rr                                         // the rear axle's line in the strip after the turn
#let park-opt = (5.2, calc.round(turn-ye - 1.25, digits: 2), 10.2, calc.round(turn-ye + 1.25, digits: 2))   // the bay on the turn's end line (moved from y 0.9–3.4): one uncovered family car, KEPT (owner, 2 Nov 2026)
#let poses = {
  let out = ()
  for k in range(9) { out.push((turn.x, -6.0 + (turn.y + 6.0) * k / 8, 0deg)) }
  for k in range(1, 19) { let a = 90deg * k / 18; out.push((turn-c.at(0) - car-Rr * calc.cos(a), turn-c.at(1) + car-Rr * calc.sin(a), a)) }
  let xe = park-opt.at(0) + car.ro
  for k in range(1, 6) { out.push((turn-c.at(0) + (xe - turn-c.at(0)) * k / 5, turn-ye, 90deg)) }
  out
}
#let car-pts(pose) = {
  let (x, y, a) = pose; let hx = calc.sin(a); let hy = calc.cos(a); let nx = -hy; let ny = hx
  let out = ()
  for i in range(11) { let t = i * 0.5 - car.ro; for b in (-car.W / 2, car.W / 2) { out.push((x + hx * t + nx * b, y + hy * t + ny * b)) } }
  for j in range(5) { let b = j * 0.5 - car.W / 2; for t in (-car.ro, car.wb + car.fo) { out.push((x + hx * t + nx * b, y + hy * t + ny * b)) } }
  out
}
#let car-box(pose) = { let (x, y, a) = pose; let hx = calc.sin(a); let hy = calc.cos(a); let nx = -hy; let ny = hx
  ((-car.ro, -car.W / 2), (car.wb + car.fo, -car.W / 2), (car.wb + car.fo, car.W / 2), (-car.ro, car.W / 2)).map(((t, b)) => (x + hx * t + nx * b, y + hy * t + ny * b)) }
#let poly-d(p, P) = { let m = calc.min(..edges(P).map(e => seg-dist(p, ..e))); if ray(p, P) { -m } else { m } }
#let faces-at(sy, b2, b3) = ((-0.125, -0.125), (b2, -0.125), (13.436, b3), (13.436, 24.125), (-0.125, 24.125)).map(p => (p.at(0) + 0.91, p.at(1) + sy))
#let house-face = ((-0.125, -1.125), (10.9, -1.125), (10.9, 4.175), (14.425, 4.175), (14.425, 24.375), (-0.125, 24.375)).map(p => (p.at(0) + 0.91, p.at(1) + shift.at(1)))   // R-1 (6 Dec 2026): the south face 0.25 m south (CSV y 24.25) · N-1 (3 Dec 2026): the idea's outer faces (14.3 × 25 with the step x 10.775 / y 3.975, the north wall at y −1.0) · 17 Nov 2026: the outer faces with the step
#let house-face-v90 = faces-at(5.563, 10.262, 5.716)                  // V9.0 (6 Nov 2026), for the comparison only
#let post-e = ((-0.2, -0.2), (0.2, -0.2), (0.2, 0.2), (-0.2, 0.2)); #let post-w = ((-4.15, 0.53), (-3.75, 0.53), (-3.75, 0.93), (-4.15, 0.93))
#let wall-ne = ((0.0, 0.0), (8.64, -1.59), (11.96, 0.17), (15.39, 6.51))
#let car-all = poses.map(car-pts).fold((), (a, b) => a + b)
#let sw-clear = (
  house: calc.min(..car-all.map(p => poly-d(p, house-face))),
  house-v90: calc.min(..car-all.map(p => poly-d(p, house-face-v90))),
  post-e: calc.min(..car-all.map(p => poly-d(p, post-e))),
  post-w: calc.min(..car-all.map(p => poly-d(p, post-w))),
  wall: calc.min(..car-all.filter(p => p.at(1) > -1.6).map(p => calc.min(..range(wall-ne.len() - 1).map(i => seg-dist(p, wall-ne.at(i), wall-ne.at(i + 1)))))),
)
#let bay-clear-of-entrance = park-opt.at(0) - d-family.at(1).at(0)
#let north-face = shift.at(1) - 1.0 - 0.125                             // the house's north outer wall face (site y) · N-1: the north wall at CSV y −1.0
#let bay-gap = north-face - park-opt.at(3)                             // the bay stays where it was (in the setback strip): the gap to the house's north wall
#let strip-depth = (dist-to-nwall: north-face - (1.2 - 2.79 * ((0.785 + 6.5) / 15.14)), to-setback: north-face - (3.05 - 1.69 * (0.785 / 9.18)))   // at the north-west corner: to the boundary wall / to the north setback line
#let path-family = ((-1.0, 2.6), (d-family.at(0).at(0) + 0.5, 2.6), (d-family.at(0).at(0) + 0.5, north-face))
#let path-guest = ((-1.0, 39.6), (-1.0, S((0, 22.2)).at(1)), (0.9, S((0, 22.2)).at(1)))            // from the driveway's south end (where guests park: to be asked, 5 Nov 2026) along the driveway's east band to the guest door
#let path-workers = ((-1.0, 0.7), (8.3, -1.0), (11.8, 0.8), (14.6, 7.3), (16.9, 10.6), (16.9, (7.5 + shift.at(1))))   // S-3 (23 Dec 2026): drawn for the idea: the last leg ends at the gas cabinet's north end (CSV y 7.5; was site y 12.31) · 3 Nov 2026 (proposal): from the gate along the FARM'S NORTH BOUNDARY WALL (not the house's north facade), then the lane-side strip to the yard east of the screen: the north strip stays a calm family space
#let lamps = range(6).map(i => (-0.4, 28.7 + i * 2.0))               // bollard lights on the guest path
// ---------- 2 · The family garden (south) and its separation ----------
#let gx = east-face + 0.015; #let garden = ((0.9, (24.375 + shift.at(1))), (gx, (24.375 + shift.at(1))), (gx, (15.775 + shift.at(1))), (22.5, (15.775 + shift.at(1))), (26.74, 33.94), (0.9, 38.7))   // S-3 (23 Dec 2026): drawn for the idea: the garden's edge along the idea's east face (gx; was x 14.35) · before: #let garden = ((0.9, (24.375 + shift.at(1))), (14.35, (24.375 + shift.at(1))), (14.35, (15.775 + shift.at(1))), (22.5, (15.775 + shift.at(1))), (26.74, 33.94), (0.9, 38.7))
#let lowwall = ((0.6, (24.375 + shift.at(1))), (0.6, 38.7))                          // a 1.2 m honey-stone wall with planting between the garden and the guest path / driveway
#let hedge = ((gx, (14.675 + shift.at(1))), (22.2, (14.675 + shift.at(1))))                           // S-3 (23 Dec 2026): drawn for the idea: from the idea's east face · before: #let hedge = ((14.35, (14.675 + shift.at(1))), (22.2, (14.675 + shift.at(1)))) · a 1.8 m hedge between the service yard / workers' path and the garden
// ---------- 3 · The service yard (east) ----------
#let sbox(key) = { let b = site-boxes.find(s => repr(s.at(4)).contains(key)); assert(b != none, message: "ERROR: site_plan.typ: no site box named " + key + " in design_gf.typ (site-boxes)."); (S((b.at(0), b.at(1))), S((b.at(2), b.at(3)))) }; #let screen = sbox("screen")                      // S-3 (23 Dec 2026): drawn for the idea: the yard items READ from design_gf.typ (site-boxes): they cannot drift from the plan again · before: #let screen = (S((15.2, 7.6)), S((15.3, 13.0))) · 3 Nov 2026: the 1.8 m yard screen moved east (design_gf.typ) so the outdoor counter keeps a 1.0 m working strip; its north end at the envelope line
#let bins = sbox("bins")                        // S-3 (23 Dec 2026): drawn for the idea · before: #let bins = (S((13.7, 5.3)), S((14.5, 6.1))) · north of the service door, outside the screened yard, away from the food
#let gas = sbox("LPG")                        // S-3 (23 Dec 2026): drawn for the idea: the cabinet as moved in R-9 (CSV x 15.94–16.44, y 7.8–8.8) · before: #let gas = (S((15.35, 7.8)), S((15.85, 8.8))) · the ventilated LPG cabinet on the screen's EAST face at its north end (deliveries from the workers' path; the pipe through the screen base to the hob); ≥ 3 m from the grill
#let gas-box = (gas.at(0).at(0), gas.at(0).at(1), gas.at(1).at(0), gas.at(1).at(1))
#let counter = sbox("counter")                   // S-3 (23 Dec 2026): drawn for the idea · before: #let counter = (S((13.45, 8.3)), S((14.05, 10.1))) · 3 Nov 2026 (owner): the outdoor counter and sink NEXT TO the kitchen service door, under the kitchen window; a canopy optional
#let grill = sbox("grill")                      // S-3 (23 Dec 2026): drawn for the idea · before: #let grill = (S((16.5, 12.6)), S((17.6, 13.8))) · the grill and tannour a little apart in the yard's south part: ≥ 3 m from every opening and the gas, downwind
#let grill-box = (grill.at(0).at(0), grill.at(0).at(1), grill.at(1).at(0), grill.at(1).at(1))
#let counter-box = (counter.at(0).at(0), counter.at(0).at(1), counter.at(1).at(0), counter.at(1).at(1))
#let w-maid = gwin("Maid room", r => r.escape == "yes"); #let w-maid2 = gwin("Maid room", r => r.escape != "yes"); #let w-maidbath = gwin("Maid bath", r => true)                   // S-3 (23 Dec 2026): drawn for the idea: the maid room is on the east wall now (her escape casement y 7.90–9.04, her window y 6.60–7.15, the maid bath's y 4.60–5.10) · before: #let w-maid = (S((11.275, 1.2)), S((11.275, 2.3))) · the maid room's escape window on the step's east face (17 Nov 2026)
#let hrv-site = S(g4.shaft-c)                                          // S-3 (23 Dec 2026): drawn for the idea: V10.0 has no HRV: the point is the malqaf's shaft (the filtered inlet), READ from studies/g4_services.typ (CSV 9.65, 6.0) · before: #let hrv-site = S((4.6, 8.5)) · V10.0: the filtered supply's inlet under the malqaf head (L5)
#let okit-zone = (counter-box.at(0), counter-box.at(1), counter-box.at(2) + 1.0, counter-box.at(3))   // the counter + its 1.0 m working strip: the workers' path must not cross it
#let manhole-e = S((15.3, 11.9))                                     // S-3 (23 Dec 2026): drawn for the idea: PLACED for the idea: 0.875 m east of the east wall's face (V11: 0.864), in the strip between the wall and the screen, south of the counter, ≥ 3 m from the LPG cabinet; it takes the kitchen sink's run (out of the east wall at y 9.65) and the outdoor sink · before: #let manhole-e = S((14.3, 13.5)) · the east-yard FOUL chamber (kitchen, laundry, maid bath, the suite stack): at the yard's south end; rain NEVER enters it (3 Nov 2026)
#let rain-ch = S((15.3, 13.5))                                           // S-3 (23 Dec 2026): drawn for the idea: the east rain chamber south of the screen's end, 1.6 m from the foul manhole · before: #let rain-ch = (15.7, (12.075 + shift.at(1))) · the east RAIN chamber (the courtyard's drain and overflow, the east downpipes) → the east soakaway; separate from the foul system
// ---------- 4 · Utilities (positions approximate, to be measured on site; 3 Nov 2026: the owner's information on the septic and the tank) ----------
// corner C1: the plot's north-west corner on the north street: from base.typ (5 Nov 2026: the deed, x −16.70; the site plan had assumed −6.5)
#let septic = (-10.5, -1.9, -6.5, 0.5)                               // EXISTING septic tank: OUTSIDE the farm wall near C1, under the street side (owner); approximate, to be measured on site; capacity, condition and inlet level for the engineer
#let septic-in = (-6.5, -0.7)                                         // its inlet (assumed at its east end, facing the gate)
#let ch-wall = (-4.8, 1.7)                                            // 5 Nov 2026: the chamber at the bend inside the boundary wall (the drain turns south-west to the septic's inlet): a chamber at every change of direction (owner)
#let wall-x = (-5.31, 0.98)                                           // where the straight run ch-wall → the septic's inlet crosses UNDER the boundary wall (1.4 m west of the gate's west post)
#let pegR = R                                                         // peg R: 5 Nov 2026 from base.typ (v2: least-squares fitted at x −1.19, y 35.05; the site plan had assumed (0, 48.5) at the farm parking)
#let old-house-pts = site-pts("old house pt"); #let annex-pts = site-pts("old house annex pt")   // the old house and its annex from the deed sketch (base.typ ← data/site_v2.csv), ± 1–3 m
#let old-south = calc.max(..(old-house-pts + annex-pts).map(p => p.at(1)))   // the old buildings' south edge (deed sketch)
#let carport = (-10.0, 29.2, -4.5, 34.7)                              // EXISTING covered parking (2 cars): SOUTH of the old house, WEST of the driveway, open to the driveway on its east side (owner, 5 Nov 2026); 5.5 × 5.5 assumed, the corners P1–P4 to be measured
#let tank-old = (-7.5, 35.7, -4.5, 38.2)                              // EXISTING ground tank (in use): SOUTH of the old house, WEST of the driveway, near peg R (owner, 5 Nov 2026); 3 × 2.5 assumed, its lid and fill point to be measured
#let tank-new = (-11.0, 35.7, -7.5, 38.2)                             // RESERVE: the future tank 3.5 × 2.5 × 2.0 (≈ 17 m³) NEXT TO the existing one, west of it, west of the driveway
#let fill-pt = (-2.6, 37.0)                                           // the water truck stands on the driveway beside the tanks (y 33–39); its hose to the fill point at the existing tank's north-east corner
#let pipe-old = ((-4.5, 36.5), (-0.6, 36.5), (-0.6, (9.075 + shift.at(1))), (0.9, (9.075 + shift.at(1))))   // the supply pipe: from the tank ACROSS the driveway (a sleeve under the drive at y 36.5), then north under the guest path band on the driveway's east edge to the utility room
// the well: from base.typ (5 Nov 2026: v3 survey, x −4.63, y 64.11; the site plan had assumed (−7, 45))
// foul drainage (3 Nov 2026): both clusters → inspection chambers → NORTH and WEST to the septic near C1, under the boundary wall west of the gate
#let ch-w = (-2.4, (10.675 + shift.at(1)))                                              // the west chamber on the driveway (the west wash block's run, which now falls NORTH inside the house and leaves under the west wall at the hospitality kitchen)
#let ch-ne = S((15.3, 3.3))                                             // S-3 (23 Dec 2026): drawn for the idea: the chamber at the STEP'S CUT CORNER (0.875 m off both wall faces): the laundry, the maid bath and the north-east chase leave through the step's walls into it (studies/g4_services.typ, M-01) · before: #let ch-ne = (16.0, (6.375 + shift.at(1))) · the east strip's chamber under the workers' path (the bend round the cut wall)
#let ch-n = (11.0, 0.6)                                               // the north strip's chamber (its north edge, under the workers' path, north of the parking bay)
#let ch-gate = (-2.6, 1.6)                                            // the collector chamber on the driveway inside the gate (the pump station's place if the septic's inlet is too high)
#let sewer-e = (manhole-e, ch-ne, ch-n, ch-gate)                      // the east main
#let sewer-w = (ch-w, ch-gate)                                        // the west branch
#let sewer-out = (ch-gate, ch-wall, septic-in)                        // west on the driveway to the wall chamber, then under the wall to the septic's inlet
#let sewer = (sewer-e, sewer-w, sewer-out)
// falls (ASSUMED, to be designed by the plumbing engineer): Ø 110 branches 1.5 %, the Ø 160 main 1.0 %, 0.03 m drop through each chamber; the ground slab's underside at −0.28, the pipe crown ≥ 0.10 below it
#let inv0 = -0.50                                                     // the invert at the farthest ground-floor fixture (the laundry / maid bath on the east, the guest basins on the west)
#let g-br = 0.015; #let g-main = 0.010; #let ch-drop = 0.03
#let br-e = 8.5; #let br-ne = 8.5                                                      // S-3 (23 Dec 2026): drawn for the idea: the longest east branches: the kitchen sink (9.35, 9.65) → the east wall → the manhole ≈ 8.2 m; the laundry's far fixture → the step's chamber ≈ 8 m (both rounded up) · before: #let br-e = 13.5 · the longest east branch inside the house (the laundry, plumbing study)
#let br-w = 11.0                                                      // the west run from the guest basins north to the west wall
#let inv-mh-e = inv0 - g-br * br-e - ch-drop
#let inv-ch-w = inv0 - g-br * br-w - ch-drop
#let L-e = range(sewer-e.len() - 1).map(i => dist(sewer-e.at(i), sewer-e.at(i + 1)))
#let inv-ne = calc.min(inv-mh-e - g-main * L-e.at(0) - ch-drop, inv0 - g-br * br-ne - ch-drop)   // S-3 (23 Dec 2026): drawn for the idea: the lower of the main's and the cut corner's own branch · before: #let inv-ne = inv-mh-e - g-main * L-e.at(0) - ch-drop
#let inv-n = inv-ne - g-main * L-e.at(1) - ch-drop
#let inv-gate-e = inv-n - g-main * L-e.at(2) - ch-drop
#let inv-gate-w = inv-ch-w - g-main * dist(ch-w, ch-gate) - ch-drop
#let inv-gate = calc.min(inv-gate-e, inv-gate-w)
#let L-out = plen(sewer-out)
#let inv-wall = inv-gate - g-main * dist(ch-gate, ch-wall) - ch-drop
#let inv-septic = inv-wall - g-main * dist(ch-wall, septic-in)
#let main-len-w = dist(ch-w, ch-gate) + L-out                        // the west branch, chamber to the septic's inlet
#let ground-gate = -0.40                                              // the ground at the gate (assumed: the driveway falls to the gate; the street level from the survey)
#let main-len = plen(sewer-e) + L-out
#let sep-rule = (septic-well: 30.0, septic-tank: 15.0, drain-pipe: 1.5, tank-house: 5.0)   // assumed rules (to confirm by the engineer): Saudi municipal practice for the well; UPC-type table for the tank and the pipe
#let pv-riser = S((0.3, 3.7))                                       // S-3 (23 Dec 2026): drawn for the idea: at the idea's utility + storage room under the stair (the west shaft is gone); a FUTURE conduit only: the roof is for services (owner, S-3) · before: #let pv-riser = S((0.75, 9.8)) · the west shaft: the PV conduits from the roof down to the utility room
#let inverter = S((0.8, 3.7))                                        // S-3 (23 Dec 2026): drawn for the idea: the panel's mark in the idea's utility + storage room under the stair (to place with the services group) · before: #let inverter = S((2.0, 8.3)) · the inverter + battery cabinet on the utility room's north wall (beside the main panel)
#let rain-pts = ((S((5.0, -1.25)), [N]), ((-0.3, S((0, 12.0)).at(1)), [W]), ((-0.3, S((0, 17.5)).at(1)), [W]), (S((14.55, 12.5)), [E]), (S((12.3, 4.05)), [step]), (S((2.0, 24.5)), [S]), (S((11.5, 24.5)), [S]))   // S-3 (23 Dec 2026): drawn for the idea: at the idea's faces (indicative: the roof's outlets are in studies/g7_roof.typ) · before: #let rain-pts = ((S((5.0, -0.25)), [N]), ((-0.3, S((0, 12.0)).at(1)), [W]), ((-0.3, S((0, 17.5)).at(1)), [W]), (S((13.6, 12.5)), [E]), (S((12.3, 3.2)), [step]), (S((2.0, 24.3)), [S]), (S((11.5, 24.3)), [S]))
#let court-out = S((14.3, 13.0))                                    // S-3 (23 Dec 2026): drawn for the idea: out of the idea's east wall, under the kitchen, south of the hood · before: #let court-out = S((13.311, 12.1)) · the courtyard's drain + overflow branch leaves the east wall here → the rain chamber (never the foul chamber)
#let soak-e = (21.5, 24.2); #let soak-s = (2.8, 36.5)   // R-1 (6 Dec 2026, owner): the south soakaway 0.45 m further south (the south facade +0.25 m): 3.95 m from the south wall (rule ≥ 3.5); NOT the full 0.50 m asked: at (2.8, 36.55) it is 0.96 m inside the deed line (rule ≥ 1.0), at 36.5 it is 1.01 m · 8 Nov 2026: moved (≥ 5 m from the house's walls, edge to face, assumed rule; ≥ 1 m from the deed line; ≥ 10 m from the well): the east one out of the narrow east strip into the garden's east corner, the south one into the garden's deep west part
#let soak-r = 0.8
#let soak-rule-s = 3.5   // 17 Nov 2026: the house 1.3 m further south; the south soakaway keeps its place 3.75 m from the south wall (moving it 1.3 m south would break the 1 m deed margin: the garden is 7.09 m deep at the south-west corner); the assumed 5 m rule relaxed to 3.5 m for it until the soil report sets the real distance; the east one keeps 5 m
// ---------- 5 · Security ----------
#let cams = (
  ("C1", (-0.2, 0.3), [the gate (with the video intercom)], 225),
  ("C2", (0.8, (-1.125 + shift.at(1))), [the driveway, looking south], 180),   // S-3 (23 Dec 2026): drawn for the idea
  ("C3", (4.4, (-1.075 + shift.at(1))), [the family entrance], 0),   // S-3 (23 Dec 2026): drawn for the idea
  ("C4", (0.85, (21.175 + shift.at(1))), [the guest entrance and the path], 225),
  ("C5", (east-face - 0.05, (6.075 + shift.at(1))), [the service yard, looking south], 180),   // S-3 (23 Dec 2026): drawn for the idea
  ("C6", (8.0, (24.325 + shift.at(1))), [the garden and the south facade], 180),
  ("C7", (east-face - 0.05, (24.325 + shift.at(1))), [the south-east corner: the east garden and the south facade under the terrace], 240),   // S-3 (23 Dec 2026): drawn for the idea
)
#let intercom = (-0.3, 0.9)
#let panel = S((0.7, 4.2))                                           // S-3 (23 Dec 2026): drawn for the idea: the alarm panel in the idea's utility + storage room under the stair (V11: the utility room, CSV 1.4, 9.0) · before: #let panel = S((1.4, 9.0)) · the alarm panel in the utility room
#let keypads = (S((3.6, -0.7)), S((0.4, 22.2)))   // S-3 (23 Dec 2026): drawn for the idea · before: #let keypads = (S((3.6, 0.3)), S((0.4, 22.2)))
// ---------- 6 · Civil Defense ----------
#let far-point = calc.max(..house.map(p => p.at(0)))                 // the east wall from the driveway's edge (x 0)
#let hose = far-point + 2.0                                           // the hose run from a vehicle on the driveway round the house to the east wall (worst case, approx.)
// ---------- 7 · Levels (assumed, to be set from the survey) ----------
#let lv = (floor: 0.0, ground: -0.30, fall: 0.02, fall-len: 2.0)

// ---------- checks of this study ----------
#let gas-rule = 1.5; #let gas-open = near(gas-box); #let grill-open = near(grill-box)   // S-3: the distances to EVERY ground-floor opening, sorted (nearest first) · before: #let gas-rule = 1.5
#let soak-house(c) = calc.min(..edges(house-face).map(e => seg-dist(c, ..e))) - soak-r
#let soak-deed(c) = calc.min(..edges(land).map(e => seg-dist(c, ..e))) - soak-r
#let checks = (
  ([the design car (5.0 × 2.0, Ø 11.8 m) turns from the gate into the north strip in ONE forward move (owner's car test, 8 Nov 2026): #r2(sw-clear.house) m to the house's walls (V9.0: #r2(sw-clear.house-v90)), #r2(sw-clear.post-e) / #r2(sw-clear.post-w) m to the gate posts, #r2(sw-clear.wall) m to the boundary wall (every ≥ 0.5)], sw-clear.house >= 0.5 and sw-clear.post-e >= 0.5 and sw-clear.post-w >= 0.5 and sw-clear.wall >= 0.5),
  ([the soakaways ≥ 5 m (east) / ≥ #r1(soak-rule-s) m (south, 17 Nov 2026) (edge) from the house's walls (east #r2(soak-house(soak-e)), south #r2(soak-house(soak-s))), ≥ 1 m inside the deed line (#r2(soak-deed(soak-e)) / #r2(soak-deed(soak-s))) and ≥ 10 m from the well (assumed rules, the soil report decides)], soak-house(soak-e) >= 5.0 - 1e-9 and soak-house(soak-s) >= soak-rule-s - 1e-9 and soak-deed(soak-e) >= 1.0 and soak-deed(soak-s) >= 1.0 and calc.min(dist(soak-e, well), dist(soak-s, well)) - soak-r >= 10.0),
  ([the gas cabinet ≥ #r1(gas-rule) m from every ground-floor opening of the house (S-3: #openings.len() openings read from the plan; nearest: #gas-open.slice(0, 4).map(d => d.at(0) + " " + r2(d.at(1))).join(", ") · the service door #r2(seg-box-dist(..d-service, gas-box)))], gas-open.first().at(1) >= gas-rule - 1e-9),   // S-3: every ground-floor opening (the service door on the step wall, the maid room's windows on the east wall; no dining window) · before: ([the gas cabinet ≥ #r1(gas-rule) m from every opening of the house (service door #r2(seg-box-dist(..d-service, gas-box)), kitchen window #r2(seg-box-dist(..w-kitchen, ga …
  ([the gas cabinet ≥ 3 m from the manhole (#r2(box-dist(gas-box, manhole-e))) and the grill (#r1(box-dist(gas-box, grill.at(0))))], box-dist(gas-box, manhole-e) >= 3.0 and box-dist(gas-box, grill.at(0)) >= 3.0),
  ([the gas cabinet ≥ 1.5 m from the lane boundary (#r1(calc.min(..range(lane.len() - 1).map(i => seg-box-dist(lane.at(i), lane.at(i + 1), gas-box)))))], calc.min(..range(lane.len() - 1).map(i => seg-box-dist(lane.at(i), lane.at(i + 1), gas-box))) >= 1.5),
  ([the family parking bay (kept) inside the plot, #r2(bay-gap) m off the house's north wall (≥ 0.4), #r2(bay-clear-of-entrance) m clear of the family entrance's path], ((park-opt.at(0), park-opt.at(1)), (park-opt.at(2), park-opt.at(1)), (park-opt.at(2), park-opt.at(3)), (park-opt.at(0), park-opt.at(3))).all(p => inside(p, land)) and bay-gap >= 0.4 - 1e-9 and bay-clear-of-entrance >= 0.1 - 1e-9),
  ([the guest path never enters the family garden (west of its low wall) and ends at the guest door], path-guest.all(p => p.at(0) <= 0.9 + 1e-9) and dist(path-guest.last(), (0.91, S((0, 22.2)).at(1))) < 0.05),
  ([the workers' path stays north of the garden's hedge and east of the house], path-workers.slice(1).all(p => p.at(1) <= hedge.at(0).at(1)) and path-workers.last().at(0) > east-face),
  ([the tanks (existing + reserve) ≥ #r1(sep-rule.tank-house) m from the house's south-west corner and its footings (#r1(calc.min(box-dist(tank-old, S((0, 24.25))), box-dist(tank-new, S((0, 24.25))))) m, assumed positions)], calc.min(box-dist(tank-old, S((0, 24.25))), box-dist(tank-new, S((0, 24.25)))) >= sep-rule.tank-house),   // S-3: the south-west corner at y 24.25 (R-1)
  ([the septic OUTSIDE the plot's wall near C1 (every corner outside the land polygon), its inlet ≥ 1.0 m below the house floor on the computed falls (#r2(inv-septic)) and #r2(inv-septic - ground-gate) m below the assumed ground at the gate], ((septic.at(0), septic.at(1)), (septic.at(2), septic.at(1)), (septic.at(2), septic.at(3)), (septic.at(0), septic.at(3))).all(p => not inside(p, land)) and inv-septic <= -1.0),
  ([the septic ≥ #r1(sep-rule.septic-tank) m from both water tanks (#r1(calc.min(box-dist(septic, (tank-old.at(0), tank-old.at(1))), box-dist(septic, (tank-new.at(0), tank-new.at(1)))))) and the foul chambers ≥ #r1(sep-rule.septic-tank) m from them (#r1(calc.min(..(ch-w, ch-gate, ch-wall, ch-n, ch-ne, manhole-e).map(c => calc.min(box-dist(tank-old, c), box-dist(tank-new, c))))))], calc.min(box-dist(septic, (tank-old.at(0), tank-old.at(1))), box-dist(septic, (tank-new.at(0), tank-new.at(1)))) >= sep-rule.septic-tank and calc.min(..(ch-w, ch-gate, ch-wall, ch-n, ch-ne, manhole-e).map(c => calc.min(box-dist(tank-old, c), box-dist(tank-new, c)))) >= sep-rule.septic-tank),
  ([the water pipe ≥ #r1(sep-rule.drain-pipe) m from the foul drains along the driveway (#r2(calc.abs(pipe-old.at(1).at(0) - ch-w.at(0))) m) and from the rain chambers], calc.abs(pipe-old.at(1).at(0) - ch-w.at(0)) >= sep-rule.drain-pipe and calc.abs(pipe-old.at(1).at(0) - ch-gate.at(0)) >= sep-rule.drain-pipe),
  ([the rain system never joins the foul one: the courtyard's outlet reaches the rain chamber (#r1(dist(court-out, rain-ch)) m), not the foul chamber], dist(court-out, rain-ch) < dist(court-out, manhole-e)),
  ([the gate (#r2(gate-w) m) and the driveway (#r2(drv-w) m) take a fire vehicle (≥ 3.5 m); every point of the house within 45 m of hose from the driveway (≈ #r1(hose) m)], gate-w >= 3.5 and drv-w >= 3.5 and hose <= 45),
  ([the outdoor counter next to the service door (#r2(seg-box-dist(..d-service, counter-box)) m, ≤ 2 m) with a 1.0 m working strip to the screen (#r2(screen.at(0).at(0) - counter-box.at(2)) m); the grill ≥ 3 m from every ground-floor opening (S-3, nearest: #grill-open.slice(0, 3).map(d => d.at(0) + " " + r2(d.at(1))).join(", ") · the service door #r2(seg-box-dist(..d-service, grill-box)), the maid room's escape casement #r2(seg-box-dist(..w-maid, grill-box))), ≥ 3 m from the gas cabinet (#r2(box-dist(gas-box, grill.at(0)))) and ≥ 10 m from the malqaf's shaft (the filtered inlet; V10.0: no HRV) (#r1(box-dist(grill-box, hrv-site)))], seg-box-dist(..d-service, counter-box) <= 2.0 and screen.at(0).at(0) - counter-box.at(2) >= 1.0 - 1e-9 and grill-open.first().at(1) >= 3.0 - 1e-9 and box-dist(gas-box, grill.at(0)) >= 3.0 and box-dist(grill-box, hrv-site) >= 10),   // S-3: on the idea's openings (the service door on the step wall; the malqaf's shaft instead of the HRV intake) · before: ([the outdoor counter next to the service door (#r2(seg-box-dist(..d-service, counter-box)) m, ≤ 2 m) with a 1.0 m working strip to the screen (#r2(screen.at(0).at(0) - c …
  ([the workers' path (along the farm's boundary wall, 3 Nov 2026 proposal) never crosses the outdoor kitchen (the counter + its working strip, the grill) nor the parking bay nor the family entrance path], range(path-workers.len() - 1).all(i => seg-box-dist(path-workers.at(i), path-workers.at(i + 1), okit-zone) > 0.3 and seg-box-dist(path-workers.at(i), path-workers.at(i + 1), grill-box) > 0.3 and seg-box-dist(path-workers.at(i), path-workers.at(i + 1), park-opt) > 0.3)),
  ([the grill ≥ 3 m from the palms (#r1(calc.min(box-dist((grill.at(0).at(0), grill.at(0).at(1), grill.at(1).at(0), grill.at(1).at(1)), T1), box-dist((grill.at(0).at(0), grill.at(0).at(1), grill.at(1).at(0), grill.at(1).at(1)), T2))))) and the gas cabinet (#r1(box-dist(gas-box, grill.at(0))))], calc.min(box-dist((grill.at(0).at(0), grill.at(0).at(1), grill.at(1).at(0), grill.at(1).at(1)), T1), box-dist((grill.at(0).at(0), grill.at(0).at(1), grill.at(1).at(0), grill.at(1).at(1)), T2)) >= 3.0),
  ([the septic ≥ #r1(sep-rule.septic-well) m from the well (#r1(box-dist(septic, well)) m): both positions approximate, from the survey], box-dist(septic, well) >= sep-rule.septic-well),
  ([the covered parking and the tanks (owner, 5 Nov 2026) lie WEST of the driveway and SOUTH of the old house (its south edge y #r1(old-south), deed sketch), #r1(tank-old.at(1) - carport.at(3)) m apart (no clash), the existing tank #r1(box-dist(tank-old, pegR)) m from peg R; the truck stands on the driveway; the pipe crosses the driveway once], (carport, tank-old, tank-new).all(b => b.at(2) <= -drv-w + 1e-9 and b.at(1) >= old-south) and tank-old.at(1) - carport.at(3) >= 0.5 and box-dist(tank-old, pegR) <= 6.0 and inside(fill-pt, drv) and pipe-old.at(0).at(0) <= -drv-w + 1e-9 and pipe-old.at(1).at(0) > -drv-w),
)
#let all-ok = checks.all(c => c.at(1))

// ---------- drawing ----------
#let q(p) = (p.at(0), -p.at(1))
// cropped geometry for the enlarged plans (y ≤ 33.0; 17 Nov 2026: the house's south face at 31.5): the plot, the envelope, the driveway, the lane and the garden cut at y 33.0
#let land-c = ((0, 0), (8.64, -1.59), (11.96, 0.17), (15.39, 6.51), (15.68, 7.37), (16.75, 7.83), (20.19, 13.91), (23.02, 20.37), (26.482, 33.0), (0, 33.0))
#let env-c = ((0, 31.5), (0, 3.05), (9.18, 1.36), (9.67, 1.22), (10.48, 1.65), (13.55, 7.3), (14.06, 8.86), (15.35, 9.4), (18.4, 14.8), (21.13, 21.04), (24.413, 33.0))
#let drv-c = ((-3.95, 0.73), (0, 0), (0, 33.0), (-3.95, 33.0))
#let lane-c = ((8.64, -1.59), (11.96, 0.17), (15.39, 6.51), (15.68, 7.37), (16.75, 7.83), (20.19, 13.91), (23.02, 20.37), (26.48, 33.0))
#let garden-c = ((0.9, (24.375 + shift.at(1))), (gx, (24.375 + shift.at(1))), (gx, (15.775 + shift.at(1))), (22.5, (15.775 + shift.at(1))), (26.37, 33.0), (0.9, 33.0))   // S-3 (23 Dec 2026): drawn for the idea
#let site(layer, length: 0.29cm, full: true) = cetz.canvas(length: length, {
  import cetz.draw: *
  let T(p, body, size: 3.6pt, fill: ink, anchor: "center", angle: 0deg) = content(q(p), anchor: anchor, angle: angle, text(size, fill: fill, body))
  let poly(P, fill: none, stroke: none, close: true) = line(..P.map(q), close: close, fill: fill, stroke: stroke)
  let R(b, fill: none, stroke: none) = rect(q((b.at(0), b.at(1))), q((b.at(2), b.at(3))), fill: fill, stroke: stroke)
  let dotted(c) = (paint: c, thickness: 0.6pt, dash: "dotted")
  let ymax = if full { 38.7 } else { 33.0 }
  // the plot, the envelope, the driveway, the lane, the north wall
  poly(if full { land } else { land-c }, fill: rgb("#eef3e6"), stroke: 0.8pt + accent)
  poly(if full { env } else { env-c }, fill: rgb("#e6eedc"), stroke: (paint: accent, dash: "dashed", thickness: 0.5pt))
  poly(if full { drv } else { drv-c }, fill: rgb("#d6e2ee"), stroke: 0.5pt + blue); T((-2.0, 16.0), [DRIVEWAY #r2(drv-w) m (stays)], size: 3.2pt, fill: blue, angle: 90deg)
  line(..(if full { lane } else { lane-c }).map(q), stroke: 1.2pt + ink); line(..nwall.map(q), stroke: 1.2pt + ink); T((19.0, 11.0), [lane (outside the wall)], size: 3pt, angle: -60deg)
  // the main gate
  line(q(gate.at(0)), q(gate.at(1)), stroke: 3pt + red); T((-2.0, -0.9), [MAIN GATE 4 m · the only entry], size: 3.4pt, fill: red)
  T((5.5, -2.2), [NORTH STREET], size: 4pt)
  if full {
    // the farm beyond the build land (5 Nov 2026, the owner's answers): NOTHING of the farm lies south of the build land; the old buildings are WEST of the driveway
    line(q((-9, 40.5)), q((30, 40.5)), stroke: (paint: luma(150), thickness: 0.5pt, dash: "dashed")); T((10, 41.3), [the farm beyond the build land · no farm building south of it (owner, 5 Nov 2026) · where guests park: to be asked], size: 3.2pt, fill: luma(110))
    poly(old-house-pts, stroke: (paint: rgb("#8a5a2b"), thickness: 0.8pt, dash: "dashed")); poly(annex-pts, stroke: (paint: rgb("#8a5a2b"), thickness: 0.6pt, dash: "dashed")); T((-12.0, 17.0), [OLD HOUSE (deed sketch, ± 1–3 m, to be measured)\ the old majlis is INSIDE it (owner, 5 Nov 2026)], size: 3.0pt, fill: rgb("#8a5a2b"), angle: -85deg)
    R(carport, stroke: dotted(ink)); T(((carport.at(0) + carport.at(2)) / 2, (carport.at(1) + carport.at(3)) / 2), [COVERED PARKING\ 2 cars, existing\ south of the old house\ (owner, 5 Nov 2026; approx.)], size: 2.8pt, fill: luma(90))
    R(tank-old, stroke: dotted(blue)); R(tank-new, stroke: dotted(blue)); T((-7.75, 34.95), [tanks (page 4)], size: 2.4pt, fill: blue)
    if well.at(1) <= 50 { circle(q(well), radius: 2.5, stroke: dotted(blue)); T((well.at(0), well.at(1) + 3.6), [well (v3 survey, ring 5 m)], size: 2.8pt, fill: blue) } else { T((well.at(0), 49.6), [well: #r1(well.at(1)) m south of M1 (v3 survey), off this sheet ↓], size: 2.8pt, fill: blue) }
  }
  // the house
  poly(house, fill: rgb("#f3efe4"), stroke: 1.1pt + ink); poly(court-gf, stroke: (paint: blue, thickness: 0.3pt, dash: "dotted")); poly(court, fill: rgb("#dbe9f4"), stroke: 0.4pt + blue); poly(scourt, stroke: (paint: blue, thickness: 0.4pt, dash: "dashed"))   // S-3 (23 Dec 2026): drawn for the idea: the courtyard's floor dotted, its sky opening filled, the first-floor terrace dashed
  T((12.6, (17.1 + shift.at(1))), [HOUSE ±0.00], size: 4pt); T((7.51, (10.45 + shift.at(1))), [courtyard], size: 2.8pt, fill: blue); T((7.51, (21.75 + shift.at(1))), [terrace\ (first floor)], size: 2.4pt, fill: blue)   // S-3 (23 Dec 2026): drawn for the idea
  line(q(d-family.at(0)), q(d-family.at(1)), stroke: 2.6pt + red); line(q(d-guest.at(0)), q(d-guest.at(1)), stroke: 2.6pt + red); line(q(d-service.at(0)), q(d-service.at(1)), stroke: 2.6pt + red)
  T((4.4, (-0.3 + shift.at(1))), [family entrance], size: 2.8pt, fill: red); T((1.5, (20.875 + shift.at(1))), [guest entrance], size: 2.8pt, fill: red, anchor: "west"); T((13.0, (3.5 + shift.at(1))), [service door (the step wall)], size: 2.8pt, fill: red, anchor: "west")   // S-3 (23 Dec 2026): drawn for the idea
  for (T_, n) in ((T1, [P1]), (T2, [P2])) { if T_.at(1) <= ymax { circle(q(T_), radius: 1.0, fill: rgb("#cfdfc3"), stroke: 0.5pt + accent); circle(q(T_), radius: 0.27, fill: accent, stroke: none); T((T_.at(0) + 1.4, T_.at(1)), n, size: 3pt, fill: accent) } }
  for p in Ms { if p.at(1) <= ymax { circle(q(p), radius: 0.18, fill: red, stroke: none) } }
  T((-0.6, 0.0), [M1], size: 2.6pt, fill: red, anchor: "east")
  if layer == "access" {
    line(..path-family.map(q), stroke: (paint: red, thickness: 1pt, dash: "dashed"), mark: (end: "stealth", fill: red, scale: 0.5)); T((1.8, 2.2), [family], size: 2.8pt, fill: red)
    let pg = if full { path-guest } else { ((-1.0, 31.5), (-1.0, path-guest.at(1).at(1)), (0.9, path-guest.at(1).at(1))) }
    line(..pg.map(q), stroke: 1.6pt + stone, mark: (end: "stealth", fill: stone, scale: 0.5)); T((-1.7, 32.0), [GUEST PATH · honey stone · lit], size: 3pt, fill: rgb("#8a5a2b"), angle: 90deg)
    for p in lamps.filter(p => p.at(1) <= ymax) { circle(q(p), radius: 0.15, fill: amber, stroke: none) }
    line(..path-workers.map(q), stroke: (paint: luma(90), thickness: 1pt, dash: "dash-dotted"), mark: (end: "stealth", fill: luma(90), scale: 0.5)); T((13.0, 0.9), [workers: gate → lane side → yard], size: 2.8pt, fill: luma(90))
    R(park-opt, fill: rgb("#d6e2ee"), stroke: 0.7pt + blue); T((7.7, (park-opt.at(1) + park-opt.at(3)) / 2), [family car 5 × 2.5 · KEPT\ (parking in the plot allowed)], size: 2.8pt, fill: blue)
    line(..poses.filter(p => p.at(1) >= -3.0).map(p => q((p.at(0), p.at(1)))), stroke: (paint: blue, thickness: 1.0pt), mark: (end: "stealth", fill: blue, scale: 0.45))
    for (k, ps) in poses.enumerate() { if k >= 8 and (calc.rem(k - 8, 4) == 0 or k == poses.len() - 1) { line(..car-box(ps).map(q), close: true, stroke: (paint: blue, thickness: 0.4pt, dash: "dotted")) } }
    T((2.6, 4.9), [one forward move · #r2(sw-clear.house) m to the house\ (V9.0: #r2(sw-clear.house-v90)) · #r2(calc.min(sw-clear.post-e, sw-clear.post-w)) m to the gate posts], size: 2.6pt, fill: blue, anchor: "west")
    poly(if full { garden } else { garden-c }, fill: rgb("#dcecd2").transparentize(20%), stroke: (paint: green, thickness: 0.7pt, dash: "dashed")); T((9.0, if full { 34.0 } else { 30.9 }), [FAMILY GARDEN (south only: the palms)], size: 3.4pt, fill: green)
    line(q(lowwall.at(0)), q((0.6, calc.min(lowwall.at(1).at(1), ymax))), stroke: 2.2pt + stone); T((1.3, (25.175 + shift.at(1))), [low stone wall 1.2 m + planting], size: 2.8pt, fill: rgb("#8a5a2b"), anchor: "west")
    line(q(hedge.at(0)), q(hedge.at(1)), stroke: (paint: green, thickness: 2.2pt)); T((18.3, (14.075 + shift.at(1))), [hedge 1.8 m], size: 2.8pt, fill: green)
    line(q(screen.at(0)), q(screen.at(1)), stroke: 2pt + ink); R((bins.at(0).at(0), bins.at(0).at(1), bins.at(1).at(0), bins.at(1).at(1)), fill: luma(200), stroke: 0.4pt + ink)
    R(gas-box, fill: rgb("#ffe08a"), stroke: 0.6pt + red); T((gas-box.at(2) + 0.25, (8.3 + shift.at(1))), [LPG], size: 2.8pt, fill: red, anchor: "west")   // S-3 (23 Dec 2026): drawn for the idea
    R(counter-box, fill: stone, stroke: 0.4pt + ink); T((counter-box.at(2) + 0.15, (9.175 + shift.at(1))), [outdoor counter], size: 2.6pt, anchor: "west")
    R(grill-box, fill: stone, stroke: 0.4pt + ink); T((grill-box.at(2) + 0.15, (13.375 + shift.at(1))), [grill + tannour], size: 2.6pt, anchor: "west")
  }
  if layer == "utilities" {
    line(..pipe-old.map(q), stroke: (paint: blue, thickness: 1pt, dash: "dashed")); T((-1.2, 20.0), [water pipe → house main valve], size: 2.6pt, fill: blue, angle: 90deg)
    R(tank-old, fill: rgb("#d6e2ee"), stroke: dotted(blue)); T((-6.0, 36.95), [EXISTING tank\ (in use) · approx.\ near R, south of\ the old house], size: 2.4pt, fill: blue)
    R(tank-new, fill: rgb("#bcd9ea"), stroke: 0.7pt + blue); T((-9.25, 36.95), [RESERVE\ future tank\ 3.5 × 2.5 × 2.0\ ≈ 17 m³], size: 2.4pt, fill: blue); circle(q(fill-pt), radius: 0.3, fill: blue, stroke: none); T((-2.0, 38.3), [truck on the\ driveway · fill], size: 2.4pt, fill: blue); line(q(fill-pt), q((tank-old.at(2), tank-old.at(1))), stroke: (paint: blue, thickness: 0.6pt, dash: "dotted"))
    R(carport, stroke: dotted(luma(120))); T((-7.25, 31.95), [covered parking\ (2 cars, existing)], size: 2.4pt, fill: luma(110))
    circle(q(pegR), radius: 0.2, fill: red, stroke: none); T((pegR.at(0) - 0.5, pegR.at(1)), [R (v2 fit)], size: 2.6pt, fill: red, anchor: "east"); circle(q(peg-S), radius: 0.2, fill: red, stroke: none); T((peg-S.at(0) + 0.5, peg-S.at(1)), [S (v2 fit)], size: 2.6pt, fill: red, anchor: "west")
    for P in sewer { line(..P.map(q), stroke: (paint: rgb("#8a5a2b"), thickness: 1.1pt, dash: "dashed"), mark: (end: ">", fill: rgb("#8a5a2b"), scale: 0.45)) }
    for (p, l, a) in ((manhole-e, [foul CH east #r2(inv-mh-e)], "west"), (ch-ne, [CH #r2(inv-ne)], "west"), (ch-n, [CH #r2(inv-n)], "west"), (ch-w, [CH west #r2(inv-ch-w)], "east"), (ch-gate, [collector CH #r2(inv-gate)\ (pump station if needed)], "west"), (ch-wall, [CH at the wall #r2(inv-wall)], "east")) { circle(q(p), radius: 0.3, fill: white, stroke: 0.7pt + rgb("#8a5a2b")); T((p.at(0) + (if a == "west" { 0.5 } else { -0.5 }), p.at(1)), l, size: 2.5pt, fill: rgb("#8a5a2b"), anchor: a) }
    circle(q(rain-ch), radius: 0.3, fill: white, stroke: 0.7pt + rgb("#1f7a99")); T((rain-ch.at(0) + 0.5, rain-ch.at(1)), [rain CH], size: 2.5pt, fill: rgb("#1f7a99"), anchor: "west"); line(q(court-out), q(rain-ch), stroke: (paint: rgb("#1f7a99"), thickness: 0.6pt, dash: "dotted")); line(q(rain-ch), q(soak-e), stroke: (paint: rgb("#1f7a99"), thickness: 0.6pt, dash: "dotted"))
    R(septic, fill: rgb("#e9d9c4"), stroke: dotted(rgb("#8a5a2b"))); T((-8.5, -2.6), [EXISTING septic · outside the wall near C1\ approx. · inlet #r2(inv-septic) (computed) · level? capacity? condition?], size: 2.6pt, fill: rgb("#8a5a2b"))
    circle(q(C1), radius: 0.2, fill: red, stroke: none); T((-6.5, 2.0), [C1], size: 2.6pt, fill: red)
    line(q((septic.at(2), septic.at(3))), q(well), stroke: (paint: red, thickness: 0.4pt, dash: "dotted")); T((-7.5, 24.0), [#r1(box-dist(septic, well)) m septic ↔ well (approx.) ≥ #r1(sep-rule.septic-well)], size: 2.6pt, fill: red, angle: 90deg)
    circle(q(pv-riser), radius: 0.3, fill: amber, stroke: none); T((2.0, (2.6 + shift.at(1))), [one empty conduit from the roof (future)], size: 2.6pt, fill: amber, anchor: "west")   // S-3 (23 Dec 2026): drawn for the idea: no west shaft; the roof is for services (owner, S-3)
    R((inverter.at(0) - 0.6, inverter.at(1) - 0.2, inverter.at(0) + 0.6, inverter.at(1) + 0.2), fill: amber, stroke: none); T((2.0, (4.0 + shift.at(1))), [panel + empty conduit\ (utility + storage under the stair)], size: 2.6pt, fill: amber, anchor: "west")   // S-3 (23 Dec 2026): drawn for the idea
    for (p, l) in rain-pts { circle(q(p), radius: 0.22, fill: rgb("#1f7a99"), stroke: none) }
    T((-0.9, 16.3), [rain ↓], size: 2.6pt, fill: rgb("#1f7a99"), anchor: "east")
    circle(q(soak-e), radius: 0.8, stroke: (paint: rgb("#1f7a99"), dash: "dashed", thickness: 0.6pt)); T((22.5, 24.2), [soakaway E], size: 2.6pt, fill: rgb("#1f7a99"), anchor: "west")
    circle(q(soak-s), radius: 0.8, stroke: (paint: rgb("#1f7a99"), dash: "dashed", thickness: 0.6pt)); T((3.8, 36.5), [soakaway S], size: 2.6pt, fill: rgb("#1f7a99"), anchor: "west")
    line(q(S((14.55, 12.5))), q(soak-e), stroke: (paint: rgb("#1f7a99"), thickness: 0.6pt, dash: "dotted")); line(q(S((4.4, 24.375))), q(soak-s), stroke: (paint: rgb("#1f7a99"), thickness: 0.6pt, dash: "dotted")); line(q(S((8.8, 24.375))), q(soak-s), stroke: (paint: rgb("#1f7a99"), thickness: 0.6pt, dash: "dotted")); T((9.6, 32.3), [first-floor terrace ↓], size: 2.4pt, fill: rgb("#1f7a99"))   // S-3 (23 Dec 2026): drawn for the idea
  }
  if layer == "security" {
    for (n, p, l, a) in cams {
      circle(q(p), radius: 0.35, fill: red, stroke: none); T((p.at(0), p.at(1) - 0.8), [#n], size: 3pt, fill: red)
      let a0 = a - 30; let a1 = a + 30
      let d = 6.0
      line(q(p), q((p.at(0) + d * calc.sin(a0 * 1deg), p.at(1) - d * calc.cos(a0 * 1deg))), q((p.at(0) + d * calc.sin(a1 * 1deg), p.at(1) - d * calc.cos(a1 * 1deg))), close: true, fill: red.transparentize(88%), stroke: none)
    }
    circle(q(intercom), radius: 0.3, fill: blue, stroke: none); T((-0.3, 1.8), [video intercom], size: 2.6pt, fill: blue)
    R((panel.at(0) - 0.3, panel.at(1) - 0.3, panel.at(0) + 0.3, panel.at(1) + 0.3), fill: amber, stroke: none); T((2.0, (4.2 + shift.at(1))), [alarm panel], size: 2.6pt, fill: amber, anchor: "west")   // S-3 (23 Dec 2026): drawn for the idea
    for p in keypads { R((p.at(0) - 0.2, p.at(1) - 0.2, p.at(0) + 0.2, p.at(1) + 0.2), fill: amber, stroke: none) }
    T((3.5, (0.4 + shift.at(1))), [keypad], size: 2.4pt, fill: amber); T((1.5, (18.375 + shift.at(1))), [keypad], size: 2.4pt, fill: amber, anchor: "west")   // S-3 (23 Dec 2026): drawn for the idea
    line(q((-2.0, 1.0)), q((-2.0, 29.0)), stroke: (paint: rgb("#7a0000"), thickness: 2.5pt, dash: "dashed")); T((-3.0, 15.0), [fire vehicle on the driveway], size: 2.8pt, fill: rgb("#7a0000"), angle: 90deg)
    line(q((0.0, (12.175 + shift.at(1)))), q((east-face, (12.175 + shift.at(1)))), stroke: (paint: rgb("#7a0000"), thickness: 0.5pt, dash: "dotted")); T((7.5, (12.875 + shift.at(1))), [hose ≈ #r1(hose) m (≤ 45)], size: 2.6pt, fill: rgb("#7a0000"))
  }
  // north arrow and scale
  line(q((24.0, 2.5)), q((24.0 + 3 * north.at(0), 2.5 - 3 * north.at(1))), stroke: 0.9pt + ink, mark: (end: "stealth", fill: ink, scale: 0.6)); T((24.6, 0.3), [true N], size: 3pt)
  let ys = if full { 40.0 } else { 31.0 }
  line(q((-8, ys)), q((2, ys)), stroke: 1.2pt + ink); T((-3, ys - 0.6), [10 m], size: 3pt)
})
#let yard-plan(length: 1.15cm) = cetz.canvas(length: length, {   // S-3: 1.15 cm (the plan runs north to the step)
  import cetz.draw: *
  let T(p, body, size: 3.6pt, fill: ink, anchor: "center", angle: 0deg) = content(q(p), anchor: anchor, angle: angle, text(size, fill: fill, body))
  let R(b, fill: none, stroke: none) = rect(q((b.at(0), b.at(1))), q((b.at(2), b.at(3))), fill: fill, stroke: stroke)
  // the house's east wall y 11.2–20.2 (site, 4 Nov 2026), the kitchen behind it, the strip, the lane boundary
  let y0 = 1.9 + shift.at(1); let y1 = 15.675 + shift.at(1); let x0 = 9.6 + shift.at(0); let nf = 10.9 + shift.at(0); let sf = 4.175 + shift.at(1); let P(c) = (c.at(0) + shift.at(0), c.at(1) + shift.at(1))
  line(..((x0, y0), (nf, y0), (nf, sf), (east-face, sf), (east-face, y1), (x0, y1)).map(q), close: true, fill: rgb("#f3efe4"), stroke: none)
  for (a, b) in (((12.875, 6.0), (14.3, 6.0)), ((11.975, 9.3), (14.3, 9.3)), ((11.975, 6.0), (11.975, 9.3)), ((12.875, 4.3), (12.875, 6.0)), ((9.6, 15.0), (14.3, 15.0)), ((11.975, 6.0), (12.875, 6.0)), ((11.975, 4.3), (11.975, 6.0))) { line(q(P(a)), q(P(b)), stroke: 0.5pt + luma(150)) }
  T(P((12.6, 10.5)), [KITCHEN\ (hob + hood on\ this wall)], size: 3.4pt); T(P((13.1, 7.5)), [MAID ROOM], size: 3pt); T(P((13.55, 5.5)), [maid bath], size: 2.6pt); T(P((12.0, 15.35)), [dining], size: 3pt); T(P((10.25, 3.0)), [laundry], size: 2.6pt, angle: 90deg); T(P((11.45, 5.2)), [service\ passage], size: 2.4pt)   // S-3 (23 Dec 2026): drawn for the idea: the house's east side from the step (CSV y 1.9) to the dining (y 15.675): the laundry, the service passage, the maid bath, the maid room, the kitchen
  R((east-face - 0.25, sf, east-face, y1), fill: luma(120)); R((nf - 0.25, y0, nf, sf + 0.25), fill: luma(120)); R((nf, sf, east-face, sf + 0.25), fill: luma(120))   // S-3 (23 Dec 2026): drawn for the idea: the east wall, the wall x 10.775 and the step wall y 4.30
  line(..((nf, y0), (20.5, y0), (20.5, y1), (east-face, y1), (east-face, sf), (nf, sf)).map(q), close: true, fill: rgb("#eef3e6"), stroke: none)   // S-3 (23 Dec 2026): drawn for the idea
  line(..env.filter(p => p.at(1) >= 9.0 and p.at(1) <= 21.5).map(q), stroke: (paint: accent, dash: "dashed", thickness: 0.5pt)); T((17.9, (5.6 + shift.at(1))), [envelope line], size: 2.6pt, fill: accent, angle: -60deg)   // S-3 (23 Dec 2026): drawn for the idea
  rect(q((east-face, counter-box.at(1) - 0.1)), q((counter-box.at(2) + 0.35, counter-box.at(3) + 0.1)), stroke: (paint: luma(120), dash: "dashed", thickness: 0.5pt))   // S-3 (23 Dec 2026): drawn for the idea: the optional canopy over the counter, dashed
  // the openings in the east wall
  line(q(d-service.at(0)), q(d-service.at(1)), stroke: 3pt + red); T(((d-service.at(0).at(0) + d-service.at(1).at(0)) / 2 + 0.3, d-service.at(0).at(1) - 0.5), [service door 1.00, on the step wall\ (the family's door out, east side)], size: 3pt, fill: red)   // S-3 (23 Dec 2026): drawn for the idea
  line(q(w-kitchen.at(0)), q(w-kitchen.at(1)), stroke: 2.6pt + blue); T((east-face - 0.35, (w-kitchen.at(0).at(1) + w-kitchen.at(1).at(1)) / 2), [kitchen window], size: 3pt, fill: blue, anchor: "east")   // S-3 (23 Dec 2026): drawn for the idea
  line(q(hood-out.at(0)), q(hood-out.at(1)), stroke: 2.6pt + luma(90)); T((east-face - 0.35, (hood-out.at(0).at(1) + hood-out.at(1).at(1)) / 2), [hood outlet], size: 3pt, fill: luma(90), anchor: "east")   // S-3 (23 Dec 2026): drawn for the idea
  for (sg, l) in ((w-maid, [maid room:\ escape casement]), (w-maid2, [maid room window]), (w-maidbath, [maid bath window])) { line(q(sg.at(0)), q(sg.at(1)), stroke: 2.6pt + blue); T((east-face - 0.35, (sg.at(0).at(1) + sg.at(1).at(1)) / 2), l, size: 2.8pt, fill: blue, anchor: "east") }   // S-3 (23 Dec 2026): drawn for the idea: no dining window on the idea's east wall; the maid room's and the maid bath's windows
  // the screen, the bins, the gas cabinet, the manhole, the workers' path
  line(q(screen.at(0)), q(screen.at(1)), stroke: 2.4pt + ink); T((screen.at(0).at(0) - 0.15, (10.775 + shift.at(1))), [screen 1.8 m], size: 3pt, angle: 90deg)
  R(counter-box, fill: stone, stroke: 0.4pt + ink); T((counter-box.at(2) + 0.1, (counter-box.at(1) + counter-box.at(3)) / 2), [outdoor counter + sink\ (by the service door;\ canopy optional)], size: 2.8pt, anchor: "west")
  R(grill-box, fill: stone, stroke: 0.4pt + ink); T(((grill-box.at(0) + grill-box.at(2)) / 2, grill-box.at(3) + 0.25), [grill + tannour], size: 2.8pt)
  R((bins.at(0).at(0), bins.at(0).at(1), bins.at(1).at(0), bins.at(1).at(1)), fill: luma(200), stroke: 0.4pt + ink); T(((bins.at(0).at(0) + bins.at(1).at(0)) / 2, bins.at(0).at(1) - 0.25), [bins], size: 3pt)   // S-3 (23 Dec 2026): drawn for the idea
  R(gas-box, fill: rgb("#ffe08a"), stroke: 0.8pt + red); T((gas-box.at(2) + 0.15, (8.6 + shift.at(1))), [LPG cabinet 1.0 × 0.5 (R-9)\ ventilated, on the screen's\ outer face (north end);\ the pipe through the screen\ base to the hob], size: 2.8pt, fill: red, anchor: "west")   // S-3 (23 Dec 2026): drawn for the idea
  circle(q(manhole-e), radius: 0.3, fill: white, stroke: 0.8pt + rgb("#8a5a2b")); T((screen.at(1).at(0) + 0.15, manhole-e.at(1) - 0.75), [← foul manhole (S-3): the kitchen sink's run\ and the outdoor sink], size: 2.8pt, fill: rgb("#8a5a2b"), anchor: "west")
  circle(q(ch-ne), radius: 0.3, fill: white, stroke: 0.8pt + rgb("#8a5a2b")); T((ch-ne.at(0) - 0.45, ch-ne.at(1) - 0.9), [the cut corner's chamber (S-3): the laundry,\ the maid bath, the north-east chase], size: 2.8pt, fill: rgb("#8a5a2b"), anchor: "east")
  circle(q(rain-ch), radius: 0.3, fill: white, stroke: 0.8pt + rgb("#1f7a99")); T((rain-ch.at(0), rain-ch.at(1) + 0.55), [rain chamber (the courtyard)], size: 2.6pt, fill: rgb("#1f7a99"))   // S-3 (23 Dec 2026): drawn for the idea: the manhole placed, the cut corner's chamber and the rain chamber drawn
  line(q((16.9, y0)), q((16.9, (7.5 + shift.at(1)))), stroke: (paint: luma(90), thickness: 1pt, dash: "dash-dotted"), mark: (end: "stealth", fill: luma(90), scale: 0.5)); T((17.1, (2.7 + shift.at(1))), [workers' path (deliveries, gas, bins):\ ends at the gas cabinet, never in the food area], size: 2.8pt, fill: luma(90), anchor: "west")   // S-3 (23 Dec 2026): drawn for the idea
  // distances
  for (a, b, l) in (((gas-box.at(0), (8.05 + shift.at(1))), (east-face - 0.125, (8.05 + shift.at(1))), []), ((gas-box.at(0), gas-box.at(3)), manhole-e, [#r2(box-dist(gas-box, manhole-e)) to the manhole]), ((gas.at(0).at(0), gas.at(1).at(1)), (grill.at(0).at(0), grill.at(0).at(1)), [#r2(box-dist(gas-box, grill.at(0))) to the grill])) { line(q(a), q(b), stroke: 0.4pt + red, mark: (start: "|", end: "|", scale: 0.4)); T(((a.at(0) + b.at(0)) / 2 + 0.3, (a.at(1) + b.at(1)) / 2), l, size: 2.8pt, fill: red, anchor: "west") }   // S-3 (23 Dec 2026): drawn for the idea
  T((east-face + 0.1, (7.55 + shift.at(1))), [#r2(gas-open.first().at(1)) m: the cabinet → the nearest opening (#gas-open.first().at(0))], size: 2.6pt, fill: red, anchor: "west")
  T((15.6, (1.45 + shift.at(1))), [SERVICE YARD · the idea (S-3, 23 Dec 2026): the east wall on x 14.3, the step, the service door on the step wall · 1 m = 1.15 cm · north up · the hedge at y #r1(hedge.at(0).at(1)) closes the yard from the garden], size: 3.4pt, fill: accent)   // S-3 (23 Dec 2026): drawn for the idea
})

// ====================================================================================== PAGE 1 · the whole plot: access, parking, paths, the garden
#text(14pt, weight: "bold", fill: accent)[Site and services plan · access, parking, paths, the family garden, the service yard, utilities, security, Civil Defense access, levels · Taif / Palm House · THE IDEA (S-3, 23 Dec 2026; first drawn for V8.1) · STUDY]   // S-3 (23 Dec 2026): drawn for the idea
#v(1pt)
#text(8pt, fill: gray)[*S-3 (23 Dec 2026): REDRAWN FOR THE IDEA* (the outline, the outside doors, the windows and the yard items are READ from the design; the foul chambers re-placed) · design review S-01 … S-08, E-04 … E-06 · open item 20 · 2 Nov 2026 · drawn on `base.typ` (the plot, the M line, the gate, the palms); the old house (the old majlis inside it) and its annex from the deed sketch, its covered parking and the existing tank south of it west of the driveway near peg R, the septic outside the wall near C1 (the owner's answers, 5 Nov 2026) are drawn dotted, approximate, to be measured · *every site position is PROPOSED, to confirm with the official survey and the engineers*]   // S-3 (23 Dec 2026): drawn for the idea
#v(3pt)
#grid(columns: (auto, 1fr), gutter: 10pt,
  site("access"),
  [
    #set text(6.5pt)
    #H[1 · Access and parking]
    - *One entry:* the farm is fully walled; the existing *4 m main gate* on the north street (peg M1 is its east post) is the only entry; no other gate (the lane-side gate of V8.0 is dropped). A *video intercom and a camera* at the gate (page 5).
    - *The driveway* (#r2(drv-w) m, west of the M line) stays: the cars' lane from the gate south to the family's existing *covered parking for two cars SOUTH of the old house, WEST of the driveway* (owner, 5 Nov 2026; drawn at x #r1(carport.at(0)) … #r1(carport.at(2)), y #r1(carport.at(1)) … #r1(carport.at(3)), approximate: its corners P1–P4 on the field sheet). *The car route:* gate → #r1(carport.at(1)) m south on the straight driveway → a right turn west into the carport, which is open on its east side; the turn uses the driveway's full #r2(drv-w) m, so the guest path band is laid flush (no kerb) between y 27 and 37. Nothing of the new house touches this route. No new carport.
    - *One uncovered family car KEPT* (owner, 2 Nov 2026: parking inside the plot is allowed by the municipality): a 5 × 2.5 bay in the north setback strip, #r2(bay-gap) m off the house's north wall (8 Nov 2026: the bay on the car's turning line, y #r2(park-opt.at(1))–#r2(park-opt.at(3))), #r2(bay-clear-of-entrance) m east of the family entrance's path, which stays clear. *The swept path (8 Nov 2026, the owner's car test on site: a full forward turn into the north strip without any manoeuvre needs B1 6.00 m from M1):* the strip is now #r1(strip-depth.dist-to-nwall) m deep at the house's north-west corner (boundary wall to wall face; #r1(strip-depth.to-setback) m to the north setback line). The design car (assumed: a large family SUV 5.0 × 2.0 m, wheelbase 2.85, kerb-to-kerb turning circle Ø #r1(2 * car-R) m) comes in through the gate heading south on the line 2.2 m west of M1, starts turning left as it passes the gate and drives into the bay in *one forward move*: its body keeps *#r2(sw-clear.house) m from the house's walls* (V9.0: #r2(sw-clear.house-v90) m on the same line, too tight: the owner's result), #r2(sw-clear.post-e) / #r2(sw-clear.post-w) m from the gate's east (M1) and west posts and #r2(sw-clear.wall) m from the boundary wall; *the 4 m gate now governs, not the house*. The car leaves in reverse along the same line, or with a short reverse and a forward turn out through the gate. The manoeuvre crosses the family entrance path at grade (the kerb flush there), as on any forecourt.
    - *Guests of the new house* park at the *driveway's south end* (5 Nov 2026: the owner's answers leave no farm building south of the build land; the brief's "farm parking" is not confirmed: *where guests park is to be asked*) and walk the *guest path*: a 1.2 m *honey-stone band along the driveway's east edge* from the driveway's south end north to the *guest entrance (the west foyer)*, #r1(plen(path-guest)) m, with bollard lights every 2 m; it never enters the family areas (the garden is behind its low wall, the north strip and the east yard are far). The driveway keeps 2.75 m beside it for one car. The band passes the tanks' fill point (y #r1(fill-pt.at(1))) and the carport's mouth (y #r1(carport.at(1))–#r1(carport.at(3))) on the opposite (west) side of the driveway: flush there.
    - *Guests of the old majlis* (owner, 5 Nov 2026: the old majlis is PART OF the old house, not a separate building): they go along the driveway to the old house, west of it, #r1(-calc.max(..annex-pts.map(p => p.at(0)))) m from the driveway's edge at the annex; they never reach the new house's paths or garden.
    - *The family* enters by the north: gate → the north strip → the *family entrance* (#r1(plen(path-family)) m). *Workers and deliveries (3 Nov 2026, proposal):* gate → *along the farm's north boundary wall* (not along the house's north facade) → the lane-side strip (2.5–3 m wide east of the cut wall) → the gas cabinet and the bins at the *service yard* east of the screen (#r1(plen(path-workers)) m), never through the garden, past the guest door, across the parking bay or through the outdoor kitchen: the north strip in front of the house stays a *calm family space* (the entrance path, the car).
    #v(2pt)
    #H[2 · The family garden and its separation]
    - *A family garden on the south side only*, round the two palms, from the south facade to the plot's south line (≈ #str(calc.round(calc.abs(range(garden.len()).map(i => { let a = garden.at(i); let b = garden.at(calc.rem(i + 1, garden.len())); a.at(0) * b.at(1) - b.at(0) * a.at(1) }).sum()) / 2)) m²); *no other garden* round the house: the north strip is the entrance and the optional car, the west strip the driveway, the east strip the service side.
    - *Separation:* on the west a *low honey-stone wall 1.2 m with planting behind it* between the garden and the guest path on the driveway (a wall, not a hedge: it also holds the garden's soil 0.3 m above the drive and carries the path's lights); on the north-east a *1.8 m hedge* from the house's east wall to the boundary at y #r1(hedge.at(0).at(1)) between the service yard / workers' path and the garden (a hedge, not a wall: the yard's air and the lane-side breeze pass). The grill and tannour and the outdoor counter are inside the garden side.
    - *No garden door from the living* (review S-04: *not needed, owner*): the *service door on the step wall* (S-3: the idea's kitchen has no door of its own to the outside; the door is at the service passage's north end) is the family's door to the outside on the east; the garden is reached from it along the east wall and round the south-east corner (the hedge has a gate there) or from the guest entrance side.   // S-3 (23 Dec 2026): drawn for the idea
  ],
)

// ====================================================================================== PAGE 2 · around the house (enlarged)
#pagebreak()
#text(12pt, weight: "bold", fill: accent)[Around the house (enlarged, y ≤ 31.5 m) · the strips, the paths, the family car (kept), the garden's edges]
#v(2pt)
#grid(columns: (auto, 1fr), gutter: 10pt,
  site("access", length: 0.47cm, full: false),
  [
    #set text(6.5pt)
    #H[Around the house]
    - *North strip* (#r1(strip-depth.dist-to-nwall) m from the house's north wall face to the boundary wall at the north-west corner, 4 Nov 2026; #r1(strip-depth.to-setback) m to the north setback line): the family entrance path from the driveway, the family car (kept), the foul drain to the septic under its north edge (page 4); *3 Nov 2026:* the workers' path moved to the farm's boundary wall, so the strip in front of the house is the family's. *West strip* (0.785 m inside the M line) + the driveway: the guest path, the rescue ladder stand for bedrooms 2 and 3 (fire study P2: keep it open at night), the fire vehicle. *East strip* (S-3: 2.4 m to the lane wall as built at the step's corner, wider to the south): the yard, the workers' path, the rain chamber (its soakaway in the garden's east corner since 8 Nov 2026). *South:* the garden.   // S-3 (23 Dec 2026): drawn for the idea
    - *Levels (page 4):* the house floor ±0.00 is assumed 0.30 m above the ground around it; every strip falls 2 % away from the walls; the driveway and the north strip fall to the gate; *to be set from the survey* (the street level at the gate, the farm's levels, the lane).
  ],
)

// ====================================================================================== PAGE 3 · the service yard
#pagebreak()
#text(12pt, weight: "bold", fill: accent)[The service yard (enlarged): the gas cabinet, the bins, the manhole, the screen, the workers' path · the rule used for the gas cylinders]
#v(2pt)
#grid(columns: (auto, 1fr), gutter: 10pt,
  yard-plan(),
  [
    #set text(6.5pt)
    #H[3 · The service yard (east)]
    - *The outdoor kitchen (owner, 3 Nov 2026) · S-3: on the idea's plan.* The *counter and sink* stand against the east wall at CSV x 14.44–15.04, y 8.3–10.1 (a *canopy over it optional*, shown dashed). *In the idea the service door is on the step wall* (CSV x 10.95–11.95, y 4.30), so the counter is #r2(seg-box-dist(..d-service, counter-box)) m from it (V11: beside the door; the rule ≤ 2 m: #PF(seg-box-dist(..d-service, counter-box) <= 2.0)) and it stands *in front of the maid room's escape casement* (y 7.90–9.04, sill +1.10; the counter is 0.90 high: the way out lands on the counter); the working strip to the screen is #r2(screen.at(0).at(0) - counter-box.at(2)) m (the rule ≥ 1.0: #PF(screen.at(0).at(0) - counter-box.at(2) >= 1.0 - 1e-9)). *Smallest fix (NOT applied):* the counter against the step wall's outer face east of the service door (CSV x 12.10–13.90, y 3.575–4.175: 0.15 m from the door; the casement free; no strip to the screen needed). The *grill and tannour* (CSV x 16.5–17.6, y 12.6–13.8): #grill-open.slice(0, 3).map(d => d.at(0) + " " + r2(d.at(1)) + " m").join(", ") (the rule ≥ 3: #PF(grill-open.first().at(1) >= 3.0 - 1e-9)), #r2(seg-box-dist(..d-service, grill-box)) m from the service door, #r1(box-dist(grill-box, hrv-site)) m in plan from the malqaf's shaft (the filtered inlet; V10.0: no HRV; the rule ≥ 10: #PF(box-dist(grill-box, hrv-site) >= 10)), downwind of the house in the north-west wind, #r1(calc.min(box-dist(grill-box, T1), box-dist(grill-box, T2))) m from the nearest palm. *Smallest fix (NOT applied):* the grill 0.85 m east (CSV x 17.35–18.45): 3.05 m from the kitchen's east window, 3.11 m from the hood outlet, 10.1 m from the malqaf's shaft. *The yard:* the *1.8 m screen* at CSV x 15.79 (R-9); the *bins* at CSV y 5.3–6.1, north of the food area; the *gas cabinet* on the screen's outer face at its north end, #r2(box-dist(gas-box, grill.at(0))) m from the grill; the *foul manhole* at CSV (15.30, 11.90), in the strip south of the counter, and the *cut corner's chamber* at CSV (15.30, 3.30) (S-3; page 4); the workers reach the gas and the bins from the lane-side strip without crossing the outdoor kitchen.   // S-3 (23 Dec 2026): drawn for the idea: the whole paragraph re-written on the idea's openings (V11: the counter NEXT TO the kitchen service door on the east wall, the screen at CSV x 15.2, the manhole at the yard's south end)
    - *The gas cylinders:* in a *ventilated outdoor cabinet 1.0 × 0.5 on the screen's outer (east) face at its north end* (CSV x 15.94–16.44, y 7.8–8.8: R-9), so the delivery man changes cylinders from the workers' path without entering the yard; the pipe through the screen's base to the hob on the east wall (≈ 5 m). *The rule used (assumed, to confirm with the Civil Defense):* NFPA 58 as adopted in Saudi practice for small cylinders outdoors: ≥ *1.5 m* from any opening into the building below the cylinder's relief valve (doors, windows, the hood outlet), ≥ *3 m* from ignition sources, mechanical air intakes, drains and manholes (LPG is heavier than air), the cabinet ventilated top and bottom, the cylinders upright, the regulator and the shut-off outside, the gas detector and the automatic valve inside (fire study). *Measured (S-3: every ground-floor opening to the outside, read from the plan):* #gas-open.slice(0, 5).map(d => d.at(0) + " " + r2(d.at(1)) + " m").join(", "), the service door #r2(seg-box-dist(..d-service, gas-box)) m, the manhole #r2(box-dist(gas-box, manhole-e)) m, the grill #r1(box-dist(gas-box, grill.at(0))) m, the malqaf's shaft #r1(box-dist(gas-box, hrv-site)) m in plan (V10.0: no HRV), the lane boundary #r1(calc.min(..range(lane.len() - 1).map(i => seg-box-dist(lane.at(i), lane.at(i + 1), gas-box)))) m. #if checks.at(2).at(1) and checks.at(3).at(1) and checks.at(4).at(1) [#OK] else [#text(fill: red)[NO]]   // S-3 (23 Dec 2026): drawn for the idea: the cabinet as moved in R-9; the three gas checks (3, 4, 5) decide the mark (it read checks 1 and 2)
    - *Screened from the guests' path:* the yard is on the east, the guest path on the west; nothing of the yard is seen from it. The *workers' path* (3 Nov 2026 proposal: along the farm's boundary wall, then the lane-side strip) ends at the gas cabinet and the bins east of the screen, never in the outdoor kitchen; the *hedge* at y #r1(hedge.at(0).at(1)) stops it short of the garden.
    #v(2pt)
  ],
)

// ====================================================================================== PAGE 4 · utilities
#pagebreak()
#text(12pt, weight: "bold", fill: accent)[Utilities · reserve positions and routes, no system design · water, sewage, power (PV only, no generator), rainwater · levels]
#v(2pt)
#grid(columns: (auto, 1fr), gutter: 10pt,
  site("utilities", length: 0.26cm),
  [
    #set text(5.9pt)
    #H[4 · Utilities]
    - *Water (owner, 5 Nov 2026):* the *existing ground tank (in use) is SOUTH of the old house, WEST of the driveway, near peg R* (not in the new house's garden): drawn at x #r1(tank-old.at(0)) … #r1(tank-old.at(2)), y #r1(tank-old.at(1)) … #r1(tank-old.at(3)), *approximate, to be measured* (its lid and fill point on the field sheet), #r1(box-dist(tank-old, pegR)) m from R and #r1(tank-old.at(1) - carport.at(3)) m south of the covered parking (no clash #if checks.last().at(1) [#OK] else [#text(fill: red)[NO]]). *The reserved future tank* (3.5 × 2.5 × 2.0 m, ≈ 17 m³) goes *NEXT TO it, west of it*, also west of the driveway. The *water truck* stands on the driveway beside the tanks (y 33–39; the guest path band flush there) and fills through the fill point at the existing tank's north-east corner, #r1(dist(fill-pt, (tank-old.at(2), tank-old.at(1)))) m of hose. *The supply pipe to the house's main valve on the west wall* (R-4b, 9 Dec 2026: no central manifold, a valve set in each wet room; the heater on the roof; the pipe's entry point is drawn as in V11, to re-place with the services group) leaves the existing tank eastwards, *crosses the driveway at y #r1(pipe-old.at(0).at(1)) in a sleeve under the drive* (#r1(drv-w) m), then runs north under the guest path band on the driveway's east edge and through the west wall: #r1(plen(pipe-old)) m assumed (the engineer checks the pump and the pipe size; the new tank shares the pipe). The tanks' nearest corner is #r1(box-dist(tank-old, S((0, 24)))) m from the new house's south-west corner and its footings (≥ #r1(sep-rule.tank-house) m #if checks.at(6).at(1) [#OK] else [#text(fill: red)[NO]]), #r1(calc.min(..((tank-old.at(2), tank-old.at(1)), (tank-old.at(2), tank-old.at(3))).map(p => dist(p, soak-s)))) m from the south soakaway (rain): the *south garden* is free of them (the brief's tank "east of peg R" is withdrawn). The north strip stays free (the turning pocket for the car, page 1). Also the fire reserve, if the Civil Defense asks for one.
    - *Sewage (owner, 3 and 5 Nov 2026):* the *existing septic tank is OUTSIDE the farm wall near corner C1*, beside the old house, and *SERVES THE OLD HOUSE*: kept there, *approximate, to be measured on site* (its lids, its inlet(s), the old house's connection). The new house's foul drains of both clusters run to it NORTH and WEST, *crossing the driveway once* (the north strip's chamber → the collector on the driveway, under the family entrance's path) with *a chamber at every change of direction*: the *east main* from the foul chamber in the yard (S-3: the kitchen sink's run out of the east wall and the outdoor sink; the manhole at CSV 15.30, 11.90) north along the east wall to the *chamber at the step's cut corner* (S-3: CSV 15.30, 3.30; the laundry, the maid bath and the north-east chase leave through the step's walls into it), then under the workers' path, along the north strip's north edge (chamber), to the *collector chamber on the driveway inside the gate*; the *west branch* from the west chamber on the driveway (the west wash block's run, which now falls *north* inside the house) to the same collector; then west on the driveway to the *chamber at the wall* (inside the wall, #r1(dist(ch-wall, wall-x)) m from it) and *under the boundary wall #r1(dist(wall-x, gate.at(0))) m west of the gate's post* to the septic's inlet: the *east main #r1(main-len) m* from the yard's chamber to the inlet (#r1(plen(sewer-e))) m to the collector + #r1(L-out) m out), the *west branch #r1(main-len-w) m* from the west chamber. *Falls, all ASSUMED (the plumbing engineer):* Ø 110 branches 1.5 %, the Ø 160 main 1.0 %, 0.03 m through each chamber, the invert at the farthest fixture −0.50 (the crown 0.10 under the ground slab): foul chamber east #r2(inv-mh-e) → bend #r2(inv-ne) → north strip #r2(inv-n) → collector #r2(inv-gate) (the west branch arrives at #r2(inv-gate-w)) → the wall chamber #r2(inv-wall) → *the septic's inlet at #r2(inv-septic) below the house floor*, ≈ #r2(ground-gate - inv-septic) m below the assumed ground at the gate. *So the septic's inlet level must be surveyed:* if it lies higher than ≈ #r2(inv-septic) (the house floor ±0.00 is itself to be set against the street), the main cannot fall to it and a *small packaged pump station* (two pumps, an alarm) at the collector chamber would be needed: flagged. *Flags for the survey, the municipality and the engineer:* the septic's *legal position outside the wall* (under the street side: the municipality's consent to keep using it and to cross under the wall), its inlet level, its *capacity for BOTH houses* (the old house's load that it already takes + the new house's ≈ 12 persons with staff: the engineer sizes it or adds a second tank / a treatment unit), its condition and age, *whether a pump is needed* (the inlet level against #r2(inv-septic)); its vent (page 6 of the plumbing study: away from the house, the gate and the north parking).   // S-3 (23 Dec 2026): drawn for the idea
    - *Power:* *solar PV provision only* (V11 reserved the roof zones Z4a / Z4b / Z5; *S-3, owner: the idea's roof is for SERVICES ONLY*, no PV zone is reserved on it: studies/g7\_roof.typ; the conduit below stays as a future provision); the *conduits* from the roof come down (S-3: the idea has no west shaft: the route is to choose with the services group) to the *utility + storage room under the stair* (R-4b, 9 Dec 2026, owner: the electrical panel, ONE EMPTY CONDUIT from the roof and a reserved wall space beside the panel; NO inverter and NO batteries in the house; S-3: the mark is at the idea's utility + storage room under the stair, to place with the services group). *No generator* (review E-05: *no generator, owner*). *Note:* without a backup system there is *no backup during power cuts* (the lift, the HRV, the pumps and the gas valve stop; the gas valve fails closed).   // S-3 (23 Dec 2026): drawn for the idea
    - *Rainwater — fully separate from the sewage (3 Nov 2026, corrected):* the roof's outlets (S-3: the idea's roof is drawn in studies/g7\_roof.typ; the marks here are indicative) reach the ground in internal downpipes and discharge at the plinth: north (1), west (2, into the driveway's channel), the stepped corner and the east wall (2, into the *east rain chamber* and the *east soakaway*, moved on 8 Nov 2026 out of the narrow east strip into the garden's east corner, #r1(soak-house(soak-e)) m from the walls), south (2, into the garden's soakaway); the *courtyard's drain and overflow* leave the east wall to the *east rain chamber* (their own chamber #r1(dist(court-out, rain-ch)) m away, not the foul chamber: corrected); the *first-floor terrace's outlets* (S-3: the south court over the men's majlis; R-11: downpipes at x 4.40 / 8.80) come down the south wall to the *south soakaway* in the garden; the site's surface water falls to the soakaways and the driveway's channel to the gate. *Nothing of the rain ever enters the septic.* The *final discharge* is chosen with the soil report (open item 7), the levels, the well (soakaways ≥ 10 m from it, assumed rule) and the foundations (≥ 5 m from the house, assumed rule): the two soakaways as drawn, each with a *safe overflow* at the surface towards the lane side / the driveway's channel, never towards the house.   // S-3 (23 Dec 2026): drawn for the idea
    #v(2pt)
    #H[7 · Levels (to be set from the survey)]
    - *Assumed:* the house floor ±0.00; the ground around the house at −0.30 (the plinth 0.6 m shows 0.3 above it); the courtyard's seating −0.15 inside; every strip falls 2 % away from the walls for 2 m, then towards the soakaways; the driveway and the north strip fall gently to the gate (the street level unknown); the garden at −0.30 … −0.60 with the palms' existing ground kept; the yard at −0.30 with its manhole; the old house, its carport and the tanks: unknown.
    - *The ground falls slightly to the south (owner, 8 Nov 2026); the owner accepts raising the house on a plinth if needed.* The finished floor level, the plinth's height, the steps or a ramp at the family and guest entrances, the courtyard's and the garden's levels and the sewer falls are *to be set from the official survey's levels* (`docs/SITE_SETOUT.md` § 9, `docs/OPEN_ITEMS.md`).
    - *From the survey:* the street level at the gate, the plot's levels at the pegs M1–M4, corner C1 and peg R, the lane's level along the east boundary, the palms' trunk bases, the old house's floor, the septic's position, lids and *inlet level* (outside the wall near C1; the old house's connection), the tanks' positions, lids and fill point, the carport's corners, the well's head. Then the engineer sets the finished floor against the street and the drainage falls.
  ],
)

// ====================================================================================== PAGE 5 · security, Civil Defense, the lists
#pagebreak()
#text(12pt, weight: "bold", fill: accent)[Security · Civil Defense access · the items for the survey, the municipality and the engineers]
#v(2pt)
#grid(columns: (auto, 1fr), gutter: 10pt,
  site("security", full: false),
  [
    #set text(5.9pt)
    #H[5 · Security]
    - *The main gate:* a video intercom (the only entry) and camera C1 on the gate post looking at the gate and the street; the gate's motor and the intercom on the house's alarm circuit.
    - *Cameras round the house* (black fittings, high on the walls under the band or the cornice, IR at night): #cams.map(((n, p, l, a)) => [*#n* #l]).join([; ]). Together they cover the gate, the driveway, the family entrance, the guest entrance, the service yard, the garden and the south-east corner (the east garden, the south facade under the first-floor terrace). The recorder with the *alarm panel in the utility room*; keypads at the family entrance and the guest entrance; contacts on the three exit doors and the first-floor terrace's doors; the gas detector and the smoke alarms on the same panel (fire study). *The electrical engineer* designs it; positions proposed.   // S-3 (23 Dec 2026): drawn for the idea
    #v(2pt)
    #H[6 · Civil Defense access]
    - *Can a fire vehicle reach the house?* The gate is #r2(gate-w) m (≥ 3.5 #OK), the driveway #r2(drv-w) m wide and straight for 39 m (≥ 3.5 #OK): a vehicle stands on the driveway along the whole west facade, 0.8 m from it, and sees the north facade from the street and the gate. *There is no turning area inside the plot*: the vehicle turns at the driveway's south end in the farm beyond (to confirm that the ground there is open and firm; 5 Nov 2026: no farm building south of the build land) or reverses out; the carport's mouth west of the driveway (y 29–35) gives it a swing. *Hose reach:* from the driveway round the house to the east wall ≈ #r1(hose) m, the farthest point of the house (≤ 45 m #OK). The east facade is also reached from the *lane* outside the farm wall (2.5–9 m away) if the lane is drivable (to confirm), the south facade from the driveway's south end.
    - *The engineering office must confirm* (SBC 201 / the Civil Defense's villa checklist): the required approach distance to the facades, the hose reach, the water supply (the tank as a fire reserve, a hydrant on the street?), the gate's clear height, and the rescue ladder stand on the driveway for bedrooms 2 and 3 (fire study P2). #NV
    #v(2pt)
    #H[Items for the survey]
    + The old house (the old majlis inside it) and its annex, the covered parking south of it, the existing ground tank near peg R (lid, fill point, pump), the well, the septic tank (outside the wall near C1: its lids, inlet level, size, the old house's connection) and the farm's walls: their positions and levels (all approximate here; the field sheet in `docs/SITE_SETOUT.md` § 8). Where guests park.
    + The street level at the gate, the levels at the pegs, the lane's level, the plot's south line, the palms' trunks.
    + The legal boundaries and the setback lines (open item 1): the north street line and the lane line against the envelope used here.
    #H[Items for the municipality]
    + Parking in the north setback strip (one uncovered car): allowed?
    + The septic tank's reuse for the new house and its *legal position outside the wall* (under the street side near C1), the drain crossing under the wall; the rain soakaways and their overflows; the discharge to the lane side.
    + The gas cabinet and the Civil Defense's villa requirements (access, water, alarms).
    #H[Items for the engineers]
    + Civil / MEP: the septic's capacity for BOTH houses (the old house's load and the new house's ≈ 12 persons), its condition and inlet level (a pump station at the collector if it is too high), the sewer falls as computed here, the separations (the rules assumed here), the well distance; the water tank's pump and pipe; the new tank's size and the fill point; the soakaways from the soil report; the PV conduits and the inverter / battery space; the gas pipe and the cabinet's details; the levels and the drainage round the house.
    + Electrical: the cameras, the intercom, the alarm panel, the gate motor, the night lights on bedroom 1's route, the outdoor lighting of the paths.
    #v(3pt)
    #text(8pt)[#if all-ok [*Study checks passed* (#checks.len())] else [*STUDY CHECKS FAILED:* #checks.filter(c => not c.at(1)).map(c => c.at(0)).join([; ])]]
    #v(2pt)
    #text(6pt, fill: gray)[Checks: #checks.map(c => c.at(0)).join([ · ]). Every position is proposed, to confirm with the official survey and the engineers; the existing buildings are approximate (the old house from the deed sketch; its carport and the tanks south of it west of the driveway near peg R; the septic near C1: the owner's answers of 5 Nov 2026, to be measured on site).]
  ],
)
