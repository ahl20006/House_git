// design_ff.typ · Taif / Palm House · FIRST FLOOR V6.3 · compile THIS file for the whole first floor
// Zoning: family part (kids' room, family living, bedrooms 1–3, family bath) on the north and west, around the courtyard; the gallery on the
// 1.55 m west projection over the courtyard and the double-height void, on an edge beam and three columns at x 5.8 (V7.0: enclosure option A; 1.35 m on x 5.6 as in V5.0 until V6.3);
// the south wing v2 (1 Nov 2026): the gym on the west band, the suite court from the gym to the office, the owner's office on the east beside the master suite.
// Rooms: data/rooms_ff.csv. Room-by-room design, furniture, doors, drains and checks: studies/ff_family.typ (part 1) and studies/ff_suite.typ (part 2);
// this file checks that the CSV and the two studies agree. Sections and the light check: studies/sections.typ. Placement: design_gf.typ.
// Pages: 1 plan in the site with checks · 2 schedules (envelope, rooms) · 3 room schedule with clear areas · 4 light check · 5 the west projection.
// The <ff-data> metadata at the end feeds tools/make_dxf_ff.py (first-floor DXF). Full description: docs/PROJECT_V6.md
#import "base.typ": *
#import "design_gf.typ": place, outline-gf
#import "studies/ff_family.typ" as fam
#import "studies/sections.typ" as sec
#show: setup

#let rect-csv(x0, y0, x1, y1) = ((x0, y0), (x1, y0), (x1, y1), (x0, y1))

// ---------- Outline, voids and fixed elements (CSV) ----------
#let outline-csv = ((0, 0), (10.775, 0), (10.775, 3.975), (14.3, 3.975), (14.3, 24.0), (0, 24.0))   // FF-4: the east wall on x 14.3, the ground floor's line (the children's bedrooms and the gym go to it) · FF-2 (1 Dec 2026): the first floor ONLY on the ground floor's roofed area: no west cantilever, bedroom 1 cut to the GF corner; the FF east wall stays on x 13.311 (sections.typ's ff-outline / design_gf.typ's outline-csv-gf are the old record: the roof follows them, unchanged)
#let ff-over-m = not sample(outline-csv.map(place), step: 0.1).all(p => inside(p, env))   // step 7 (draft): the west cantilever crosses the M line over the driveway: flagged (approval needed), not an error
#let ff-env-gap = calc.min(..sample(outline-csv.map(place), step: 0.1).map(p => calc.min(..edges(env).filter(e => not (calc.abs(e.at(0).at(0)) < 0.01 and calc.abs(e.at(1).at(0)) < 0.01)).map(e => seg-dist(p, ..e))))) - sec.outer-half   // step 7: the M-line edge left out (the cantilever crosses it)
#assert(ff-env-gap >= 0, message: "ERROR: the first-floor outer wall face crosses the envelope.")
#let ff-m-gap = calc.min(..outline-csv.map(place).map(p => p.at(0))) - sec.outer-half
#let court-sky = rect-csv(sec.x-sky, 7.9, sec.x-east, 13.0)   // FF-1 (30 Nov 2026): from y 7.9, the family living over the north liwan (sections.typ's y-court 6.5 is the old record; the sections to follow) · step 7: from the riwaq line       // courtyard, open to the sky (its west 1.35 m is under the projection)
#let living-void = rect-csv(4.25, 13.0, sec.x-east, 16.65)   // FF-2: from the riwaq line (the gallery strip over the void removed)   // FF-1: the void ends at the back liwan's edge beam B3′ (the owner's loggia over the back liwan; sections.typ's y-living 19.25 is the old record)    // double-height living, no floor
#let fixed-csv = fam.fixed.filter(f => f.name != "Air tower").map(f => (f.name, f.pts))
#let tower-polys = fam.fixed.filter(f => f.name == "Air tower").map(f => f.pts)   // step 7: none (the malqaf moved east in GF step 6; its shaft to follow)
#let as-row(n, P, colour) = {
  let xs = P.map(p => p.at(0)); let ys = P.map(p => p.at(1))
  (name: n, x: str((calc.min(..xs) + calc.max(..xs)) / 2), y: str((calc.min(..ys) + calc.max(..ys)) / 2),
   w: str(calc.round(calc.max(..xs) - calc.min(..xs), digits: 3)), d: str(calc.round(calc.max(..ys) - calc.min(..ys), digits: 3)),
   angle: "0", frame: "M", colour: colour, pts: P.map(place).map(p => str(p.at(0)) + " " + str(p.at(1))).join(";"))
}
#let fixed = fixed-csv.map(((n, P)) => as-row(n, P, "core"))

// ---------- First-floor rooms (data/rooms_ff.csv; # at the start of a name switches a row off) ----------
#let open-kinds = ("terrace", "open", "free")   // FF-6: the free areas (the office's and the gym's places) are not rooms
#let ff-csv = csv("data/rooms_ff.csv", row-type: dictionary).filter(r => r.name != "" and not r.name.starts-with("#")).map(r => (name: r.name, colour: r.colour, P: sec.parse-pts(r.pts)))
#let ff-rooms = ff-csv.filter(r => r.colour not in open-kinds)
#let ff-open = ff-csv.filter(r => r.colour in open-kinds)

// ---------- The CSV against the two studies: every CSV room must be a study room (same corners), and nothing missing ----------
#let study-rooms = fam.rooms.map(r => (r, fam))   // FF-4: one study for the whole first floor
#let same-poly(P, Q) = P.len() == Q.len() and P.all(p => Q.any(q => calc.abs(p.at(0) - q.at(0)) < 0.002 and calc.abs(p.at(1) - q.at(1)) < 0.002))
#let match(r) = study-rooms.find(((s, m)) => same-poly(r.P, s.pts))
#let sync-issues = ff-csv.filter(r => match(r) == none).map(r => r.name + ": not in the studies") + study-rooms.filter(((s, m)) => not ff-csv.any(r => same-poly(r.P, s.pts))).map(((s, m)) => s.name + ": in a study but not in data/rooms_ff.csv")
#let clear-of(r) = { let hit = match(r); if hit == none { none } else { let (s, m) = hit; (m.clear-approx)(s.pts) } }

// ---------- Areas ----------
#let available = area(outline-csv) - area(court-sky) - area(living-void) - fixed-csv.map(((n, P)) => area(P)).sum() - tower-polys.map(area).sum(default: 0)
#let used-in = ff-rooms.map(r => area(r.P)).sum(default: 0)
#let used-out = ff-open.map(r => area(r.P)).sum(default: 0)
#let circulation = ff-rooms.filter(r => r.colour == "circ").map(r => area(r.P)).sum(default: 0)
#let is-rect(P) = P.len() == 4 and calc.abs(P.at(0).at(1) - P.at(1).at(1)) < 1e-6 and calc.abs(P.at(1).at(0) - P.at(2).at(0)) < 1e-6
#let size-of(P) = if is-rect(P) { num(calc.abs(P.at(1).at(0) - P.at(0).at(0))) + " × " + num(calc.abs(P.at(2).at(1) - P.at(1).at(1))) } else { "polygon" }
#let suite-names = ("Suite dressing", "Suite bath", "Suite passage", "Suite bedroom")   // FF-4: the owner's suite on the west; FF-5: the dressing whole (the west shaft removed)
#let suite-area = ff-csv.filter(r => r.name in suite-names).map(r => area(r.P)).sum()
#let all-doors = fam.doors
// fire safety (owner, 1 Nov 2026; studies/fire_escape.typ): interconnected mains smoke alarms (S) in every bedroom, outside the sleeping areas and at the stair top; one extinguisher at the stair top (E)
#let safety = (((3.4, 3.0), [S · hall]), ((5.5, 1.5), [S · bed 3]), ((6.0, 4.6), [S · kids]), ((10.6, 18.4), [S · living W]), ((12.2, 13.7), [S · free E]), ((2.0, 15.5), [S · suite]), ((9.5, 12.0), [S · gallery]), ((13.0, 5.0), [S · bed 1]), ((13.0, 9.3), [S · bed 2]), ((12.9, 18.2), [S · living E]))   // FF-4: interconnected smoke alarms (provisional)
#let safety-marks = safety.map(((p, l)) => ((place(p), place((p.at(0) + 0.3, p.at(1)))), l))
// owner, 2 Nov 2026 (bedroom 1: option A, studies/bedroom1_bath.typ): low-level motion-sensor night lights (NL) along the route bedroom 1 → family link → family living → gallery → family bath; a note for the electrical design
#let night-lights = (((3.4, 5.6), [NL · hall]), ((9.5, 9.0), [NL · gallery N]), ((9.5, 14.8), [NL · gallery S]), ((3.6, 11.6), [NL · suite passage]), ((8.35, 5.0), [NL · gallery leg]))
#let night-marks = night-lights.map(((p, l)) => ((place(p), place((p.at(0), p.at(1) + 0.3))), l))
// owner, 2 Nov 2026: the suite court's south side is a mashrabiya screen on the 1.10 m base up to the facade frame (studies/south_wing.typ § 12 b); 10 Nov 2026: the suite court is the family's WINTER sun room (the courtyard haven study): two armchairs and a small table in its middle band's north part (studies/ff_suite.typ furniture), a socket pair and a wall light, the screen's middle panels openable in winter
#let screen-marks = ()   // FF-4: no suite court, no mashrabiya (the men's majlis roof is an open roof for now)
#let r3(v) = str(calc.round(v, digits: 3))

// ---------- PAGE 1: plan in the site, with the framework checks ----------
#render(
  title: [V11-idea · FF-17 (draft, 3 Dec 2026): the L gallery back, room 3 whole, the family WC's door from the basin area on the malqaf's north face · First floor],
  subtitle: [Taif / Palm House · V11-idea · rooms in data/rooms_ff.csv · design, furniture, doors and checks in studies/ff_family.typ (one study for the whole floor; the old suite study removed) · schedule, light check and the projection record on the next pages],
  court: court-sky.map(place),
  extras: (("Void · double-height living", living-void.map(place)),) + ff-open.map(r => (r.name, r.P.map(place))),
  rooms: fixed + ff-rooms.map(r => as-row(r.name, r.P, r.colour)),
  air: tower-polys.map(P => ("Air tower", P.map(place))),
  marks: all-doors.map(d => ((place(d.a), place(d.b)), [])) + sec.clerestory.map(((a, b)) => ((place(a), place(b)), [])) + safety-marks + night-marks + screen-marks,
  limit: outline-csv.map(place),
  note: [*V11-idea · FF-17 (draft, 3 Dec 2026, a correction): the L gallery was right.* The LEG back to its FF-15 extent, x 7.75–8.95 × y 3.975–6.5 (its head on y 3.975); the basin bay removed; ROOM 3 whole again, x 4.25–8.95 × y 0–3.975 (door and north windows unchanged). The FAMILY WC's toilet compartment stays pushed north in the column (x 8.95–10.775 × y 2.3–3.975), its DOOR now on its SOUTH wall y 3.975 (x 9.1–9.8) from the space below it, the x 8.95 door closed. That space on the malqaf's north face (x 8.95–10.35 × y 3.975–5.5, open to the leg, no door) is the BASIN AREA: the family WC's basin counter with a mirror on the shaft's wall, clear of the WC door's swing and of the route up the leg. Room 3's bath (x 8.95–10.775 × y 0–2.3) unchanged. BEAMS: B-P back to y 3.975 → 6.5 (no cantilever); B-T (y 2.3) only between the laundry walls x 8.95 and x 10.775; B1 carries nothing from the FF again. Every FF wall still on a GF wall or a beam; no new column. *FF-16 (draft, 3 Dec 2026): the family WC's basin outside, its toilet in the bath column.* Room 3's bath column (x 8.95–10.775 × y 0–3.975) split in two: BATH 3 in the north part (y 0–2.3: WC, basin, shower; door from inside room 3 only, x 8.95 at y 1.2–1.9), the FAMILY WC's TOILET compartment in the south part (y 2.3–3.975, the toilet only; its door on x 8.95 at y 3.1–3.8 straight off the leg). The LEG is extended north to y 3.0 out of room 3's south-east corner, and the family WC's BASIN sits OUTSIDE in a bay beyond the leg's head (x 7.75–8.95 × y 2.3–3.0, a counter with a mirror on the wall you face walking up the leg, open to the leg, clear of the WC door's swing). The old WC space on the malqaf's north face (x 8.95–10.35 × y 3.975–5.5) joins the leg as a nook (the basin is at the leg's head, not there). Room 3 keeps the rest (it loses only x 7.75–8.95 × y 2.3–3.975); its door and north windows unchanged. The pipe chase moves into the toilet compartment's south-east corner against the laundry wall x 10.775. BEAMS: B-P (x 7.75) extended north to y 2.3, on B1 at y 3.0 with a 0.7 m cantilever; B-T y 2.3 (x 7.75–10.775) added under the split wall and the bay's north wall. Every FF wall still on a GF wall or a beam; no new column. *FF-15 (draft, 3 Dec 2026): the north zone re-planned round the malqaf* (no outline change; sizes later). The NORTH GALLERY along the courtyard x 4.25–10.35 × y 6.5–7.9 (1.2 clear; its south edge on the liwan's edge beam y 7.9, glazed to the courtyard; its north wall on the malqaf's south line y 6.5) opens from the stair hall and runs on into the east gallery and to room 1's door; its LEG turns north on the malqaf's west side x 7.75–8.95 × y 3.975–6.5 (1.0 clear) to the family WC and stops there. ROOM 3 the full width x 4.25–8.95 × y 0–3.975 (north windows only, door from the hall); its BATH the column north of the malqaf x 8.95–10.775 × y 0–3.975 (door from inside room 3). The FAMILY WC on the malqaf's north face x 8.95–10.35 × y 3.975–5.5 (1.2 × 1.325 clear, door from the leg; narrowed to x 10.35 so that it does not overlap bath 1). The KIDS' ROOM (playroom, no bath) x 4.25–7.75 × y 3.975–6.5, a wide opening from the gallery. ROOM 1's BATH on the malqaf's east face x 10.35–12.2 × y 3.975–6.5 (door from inside room 1); room 1 keeps the rest, its east windows and its door from the gallery's east end. No bath / WC window: mechanical extract ducted up beside the malqaf; one pipe chase 0.3 × 0.4 in the WC's corner, GF → roof. Doors: rooms 0.90, baths / WC 0.70. BEAMS: B-O y 3.975 (x 4.25–8.95, hidden by the women's majlis ceiling like B1), B-P x 7.75, B-Q y 6.5 over the liwan (an UPSTAND, flush soffit: the liwan's sky view kept), B-R y 6.5 (x 10.775–14.3) and B-S x 12.2 added; B-E extended to the step wall; B-C shortened to x 10.775; B-A, B-D, B-N removed. Every FF wall still on a GF wall or a beam; no new column. *FF-14 (draft, 2 Dec 2026): the family WC in bedroom 3's south-east corner.* x 7.25–8.95 × y 3.0–5.1 (1.5 × 1.9 clear: WC + small basin), taken from bedroom 3, back to back with bath 3 on x 8.95 (pipes down that wall to the GF laundry, wet over wet); its door on its south wall y 5.1 from the free area by the courtyard / the route, not from bedroom 3. Its north wall sits on the EXISTING beam B1 (y 3.0, the women's majlis ceiling beam, already meant for an FF wall) instead of y ≈ 3.3 on a new 4.7 m beam: one new beam only, B-N (x 7.25, y 3.0 → 5.1, on B1 and the GF wall y 5.1). No outside wall: a mechanical extract (duct in the x 8.95 wall). Bedroom 3 keeps the rest, an L round the WC; its door, windows and bath unchanged. The old WC place joins the free east space: one clean rectangle x 10.15–14.3 × y 12.4–15.0 (3.925 × 2.4 clear); beam B-L removed (no wall on it). Every FF wall still on a GF wall or a beam. *FF-13 (draft, 2 Dec 2026): bedrooms 1 and 2 4.0 m clear deep.* Taking from the free east space: bedroom 1's south wall y 7.9 → 8.2 (4.0 clear from the step wall; its last 0.3 m west of x 10.35 on the gallery's wet-wall line x 10.15), its bath, the malqaf shaft and its door unchanged; bedroom 2 shifts south with it, y 8.2–12.4 (4.0 clear), its bath with it on the wet wall x 10.15 (y 8.2–10.4, door from inside bedroom 2), its door from the gallery; the family WC below bedroom 2 on the same wet wall, y 12.4–15.0 (lengthened to the GF kitchen / dining wall instead of 14.6 so that no 0.4 m sliver is left), door from the gallery; the free east space is what is left, x 11.975–14.3 × y 12.4–15.0 (6.05 m² on axes). BEAMS moved with the walls: B-F to y 8.2 and now x 10.15 → 14.3 (on B-G, the GF wall x 11.975 and x 14.3), B-H to y 10.4, B-I to y 12.4 (it props B-G: 4.5 + 2.6 m), B-K to y 9.3 → 10.4, B-L to y 12.4 → 15.0 (on B-I and the GF wall y 15.0); B-J gone (the WC's south wall stands on the GF wall y 15.0). Every FF wall still on a GF wall or a beam; no new column. *FF-12 (2 Dec 2026): walls on walls or beams.* A STRONG building: every first-floor wall stands on a ground-floor WALL or on a BEAM. WALLS ALIGNED onto the GF walls (the FF wall moved, not the GF one): bedroom 3's south wall y 4.9 → 5.1 (the GF women's majlis / north liwan wall; the free area by the courtyard y 5.1–7.9), the family living's north wall y 15.5 → 15.0 (the GF kitchen / dining wall; the gallery and the free east area end at y 15.0), the bath 2 / family WC east wall x 11.95 → 11.975 (the GF maid suite's west wall). BEAMS (RC downstands in the GF ceiling, studies/structure.typ, drawn dashed on both plans) under every other FF wall without a GF wall below: B-A y 1.775 and B-B y 3.975 (x 8.95 → 10.775, bath 3's walls over the laundry), B-C y 5.5 (x 8.95 → 10.775 + 0.78 cantilever to 11.55: bath 1's south wall, the malqaf shaft's north wall), B-D x 11.55 (y 3.975 → 5.5, bath 1's east wall, on the step wall and B-C), B-E x 10.35 (y 5.5 → 7.9, bedroom 1's west wall and the shaft's east wall), B-F y 7.9 (x 11.975 → 14.3, the bedroom 1 / 2 wall over the maid room), B-G x 10.15 (y 7.9 → 15.0 across the kitchen ceiling, the gallery's wet wall, propped by B-I), B-H y 10.1 and B-J y 13.9 (x 10.15 → 14.3, the cross walls), B-I y 11.7 (x 8.95 → 14.3), B-K x 11.975 (y 9.3 → 10.1) and B-L x 11.975 (y 11.7 → 13.9), B-M x 8.95 (y 15 → 16.65, a lintel over the GF dining opening). No new column: every beam bears on a GF wall or on another beam. The malqaf shaft's west and south walls, the suite's walls, the hall's, the loggia's and bedroom 3's other walls stand on GF walls (or on B2′ / B3′). *FF-11 (2 Dec 2026): bedroom 2 north.* BEDROOM 2 moves NORTH right next to bedroom 1, into the free east area x 10.15–14.3 × y 7.9–11.7 (its north wall on y 7.9 = bedroom 1's south wall; 11.81 m² on axes), east windows with the escape casement, its door from the east gallery; its BATH takes the family WC's place x 10.15–11.95 × y 7.9–10.1 on the gallery's wet wall x 10.15, door from inside bedroom 2 only. The FAMILY WC moves to bedroom 2's old bath's place x 10.15–11.95 × y 11.7–13.9, door from the east gallery (the same wet wall). Bedroom 2's old place (x 10.15–14.3 × y 11.7–15.5 less the family WC, 11.81 m²) FREE, to design, left empty. Nothing else moves. *FF-10 (2 Dec 2026): bedroom 1 north, the baths round the malqaf.* BEDROOM 1 moves NORTH into the free east area + the east hall's band east of the malqaf shaft: x 10.35–14.3 × y 3.975–7.9 less its bath's extension (13.67 m² on axes; no extension south needed), east windows with the escape casement, its door on its west wall x 10.35 at its south end (y 6.6–7.8) from the hall piece south of the malqaf. Its BATH takes the family WC's place, extended east to x 11.55 (x 8.95–11.55 × y 3.975–5.5, 2.4 × 1.325 clear: 1.2 × 1.3 was too small for WC + basin + shower), back to back with bedroom 3's bath on y 3.975, over the GF laundry (wet over wet), beside the malqaf; its door from inside bedroom 1 on its south wall y 5.5 (the x 10.35 wall is inside the bath). The FAMILY WC moves to bedroom 1's old bath's place, x 10.15–11.95 × y 7.9–10.1, its door from the east gallery, in line with bedroom 2's bath (the wet wall x 10.15). The ROUTE from the stair hall to the east gallery runs SOUTH of the malqaf: the hall opens into the free area by the courtyard (x 4.25, y 6.6–7.8), a 1.2 m band (y 6.5–7.9) through it, then the hall piece x 8.95–10.35 × y 6.5–7.9 and the gallery, ≥ 1.0 clear all the way; the rest of the free area stays free. Bedroom 1's old place (x 10.15–14.3 × y 7.9–11.7 less the family WC) FREE, to design. Nothing else moves. *FF-9 (2 Dec 2026): the WCs round the malqaf.* BEDROOM 3's BATH moves south within its strip, from the north wall to the room's south wall: x 8.95–10.775 × y 1.775–3.975, still over the GF laundry, door from inside the room; the freed strip x 8.95–10.775 × y 0–1.775 joins bedroom 3 (its north window kept). The FAMILY WC between bedroom 3 and the malqaf shaft, x 8.95–10.35 × y 3.975–5.5 (the east hall's old north-west corner; 1.2 × 1.325 clear: WC + a small basin), back to back with bedroom 3's bath on y 3.975, over the GF laundry (wet over wet), its door from the east hall's band (x 10.35); the east hall keeps its 1.0 m route east of the shaft (x 10.35–11.55) to the gallery. The family WC by the family living removed: the living one clean rectangle again (x 8.95–14.3 × y 15.5–19.25). The wet rooms gather round the malqaf: a shared service shaft there later. Nothing else moves (bedroom 1 and the free areas: next step). *FF-8 (1 Dec 2026): the family WC by the living, the suite bath north.* The FAMILY WC removed from the north-east: BEDROOM 3's BATH moves there (x 8.95–10.775 × y 0–2.2, directly over the GF laundry, wet over wet, its door from inside the room), the rest of that space (x 8.95–10.775 × y 2.2–3.975) a nook of bedroom 3, whose old bath corner joins the room (a clean 4.7 × 4.9 rectangle + the nook; windows on the north wall only). The NEW FAMILY WC beside the family living's north-west part at the gallery's end: x 10.15–11.55 × y 15.5–17.5 (1.2 × 1.8 clear: WC + basin), its door from the living (x 10.15, y 16.3–17.0), its wet wall x 10.15 in line with the bedrooms' baths, its pipes 0.5 m from the GF kitchen's south wall (y 15); bedrooms 1 and 2 untouched. The OWNER'S SUITE re-ordered: the PASSAGE x 2.75–4.25 × y 7.9–12.9 on the x 2.75 line (over the GF riwaq wall, continuing the hall's line) from the hall's south end to the bedroom; the BATH at the north end x 0–2.75 × y 7.9–10.4 (door from the passage, pipes into the GF utility room below); the DRESSING x 0–2.75 × y 10.4–12.9 open to the passage; the bedroom unchanged with its loggia door. Nothing else moves. *FF-7 (1 Dec 2026): bedroom 3 on the north wall.* BEDROOM 3 moved north against the north wall, x 4.25–8.95 × y 0–4.9 (the same size, 19.07 m² on axes with its bath): its two windows and the escape casement on the north wall y 0 only, NO window toward the courtyard; its door from the hall (x 4.25, y 1.0–1.9); its bath 1.8 × 2.2 inside it on its east wall at the south end (y 2.7–4.9), the pipes down the x 8.95 wall into the GF laundry (wet over wet). The FREE area (to design) south of it beside the courtyard, x 4.25–8.95 × y 4.9–7.9 (14.10 m² on axes), its south face on the liwan's edge beam y 7.9 over the courtyard, hatched light, no window. Nothing else moves. *FF-6 (1 Dec 2026): the office and the gym removed.* They go later on top of the men's majlis (still not buildable for now); their areas are FREE, to design: the office's x 4.25–8.95 × y 0–3 (14.10 m² on axes) and the gym's x 11.55–14.3 × y 3.975–7.9 (10.79 m²), no rooms, no doors, no furniture, hatched light; their walls stay only where they bound another room (the hall, bedroom 3, the family WC; the east hall, bedroom 1). Nothing else moves. *FF-5 (1 Dec 2026): the family living by the loggia.* The WEST SERVICE SHAFT removed on both floors (its area to the suite dressing and the GF utility room; the malqaf shaft stays). The LOGGIA with two doors: west (x 4.25) from the owner's suite bedroom, east (x 8.95) from the family living; its glazed doors to the void kept. The FAMILY LIVING east of the loggia, x 8.95–14.3 × y 15.5–19.25 (bedroom 3's old place + the gallery's south end): the EAST GALLERY runs y 7.9–15.5 and opens straight into it; windows east and south. BEDROOM 3 north in the family living's old place, x 4.25–8.95 × y 3–7.9: door from the hall, the two windows south over the courtyard, its bath inside it on its east wall at the north end, the pipes down the x 8.95 wall into the GF laundry (wet over wet). To design: the hall ↔ the east hall link (the living's old door is bedroom 3's wall now; the east wing is reached from the stair only through the suite bedroom and the loggia). *FF-4 (1 Dec 2026): the first version of the new first floor.* ONLY on the buildable area of studies/ff_buildable.typ (FF-3): nothing beyond the ground floor's outline, nothing over the courtyard (x 4.25–8.95 × y 7.9–13), the double-height void (y 13–16.65) or the men's majlis band (y 19.25–24, not buildable for now); the malqaf shaft and the west service shaft kept; walls on the ground floor's walls and beams. NORTH = shared, by the stair: the HALL x 2.25/2.75–4.25 × y 0–7.9 over the riwaq (the stair and the lift arrive on it; doors to the office, the family living and the suite at its south end), the OFFICE x 4.25–8.95 × y 0–3 (visitors stay by the stair), the FAMILY LIVING x 4.25–8.95 × y 3–7.9 (its south wall on the north liwan's edge beam B2′, two windows south over the courtyard, a door east), the EAST HALL wrapping the malqaf shaft (x 8.95–10.35 north and south of it + a 1.2 band east of it to x 11.55, taken from the gym), the FAMILY WC x 8.95–10.775 × y 0–3.975 over the GF laundry (wet over wet), the GYM x 11.55–14.3 × y 3.975–7.9. WEST = the OWNER'S SUITE x 0–4.25, entered only from the hall's south end: the DRESSING y 7.9–10.4 (the west shaft walled inside it), the BATH y 10.4–12.9 over the GF hospitality kitchen (wet over wet) with a 1.2 PASSAGE beside it (the bedroom is not reached through the bath), the BEDROOM y 12.9–19.25 (its east wall x 4.25: windows onto the void and the loggia, no door to the loggia; small west windows). EAST = the CHILDREN: the EAST GALLERY x 8.95–10.15 (1.0 clear) along the courtyard wall from the east hall to the loggia (extended to y 19.25 to meet it), three BEDROOMS x 10.15–14.3 (y 7.9–11.7, 11.7–15.5, 15.5–19.25), each with its BATH 1.8 × 2.2 on the gallery wall x 10.15 (one wet wall) and its door from the gallery, east windows. SOUTH = the LOGGIA x 4.25–8.95 × y 16.65–19.25 over the back liwan: entered from the gallery (x 8.95), glazed folding doors to the void on its north side, open on its south side to the men's majlis roof. The old first-floor rooms, the suite court and their furniture removed; new furniture only where simple; sizes later. The FF east wall on x 14.3 now (the GF's line); the roof unchanged.
    #linebreak()
    #if sync-issues.len() == 0 [*✓ data/rooms_ff.csv matches the two studies room for room.*] else [#text(fill: warn)[*CSV and studies differ:* #sync-issues.join("; ")]]],
)

// ---------- PAGE 3: room schedule ----------
#pagebreak()
#text(15pt, fill: accent, weight: "bold")[First floor V6.3 · room schedule]
#h(8pt) #text(8pt, fill: gray)[wall centre lines (axes) · clear ≈ axes minus half a wall on every edge (from the studies) · CSV coordinates]
#v(4pt)
#let part-of(n) = if n in suite-names { [owner] } else if n.starts-with("Bedroom") or n == "East gallery" { [children] } else { [shared] }   // FF-4
#grid(columns: (1.35fr, 1fr), column-gutter: 16pt, [
  #set text(7.4pt)
  #table(columns: (auto, auto, auto, auto, auto), stroke: none, inset: 2.6pt, fill: (_, y) => if calc.even(y) { rgb("#efece4") },
    [*Room*], [*Part*], [*Axes w × d (m)*], [*Axes m²*], [*≈ clear m²*],
    ..ff-csv.map(r => ([#r.name], part-of(r.name), [#size-of(r.P)], [#num(area(r.P))], [#if r.colour in open-kinds or r.name.starts-with("Linen") or r.name.starts-with("Wardrobe") [–] else { let c = clear-of(r); if c == none [?] else [#num(c)] }])).flatten(),
    [*Rooms (indoor)*], [], [], [*#num(used-in)*], [],
    [*Loggia + the two free areas (to design)*], [], [], [*#num(used-out)*], [],
    [Stair, lift, west shaft, air tower], [], [], [#num(fixed-csv.map(((n, P)) => area(P)).sum() + tower-polys.map(area).sum(default: 0))], [],
  )
], [
  #set text(7.6pt)
  #text(10pt, weight: "bold", fill: accent)[Key numbers]
  - *Owner's suite:* #num(suite-area) m² indoors (dressing, bath, passage, bedroom), on the west band; the *loggia* #num(used-out) m² (covered, open to the south).
  - *Circulation:* #num(circulation) m² (the hall, the east hall, the east gallery, the suite passage; the stair arrives on the hall).
  - *Courtyard sky* #r3(sec.pj.sky-court) × #num(13.0 - sec.y-court) m (step 7: open from the riwaq line) and *double-height void* #r3(sec.pj.sky) × #num(sec.y-living - 13.0) m on axes; the ground-floor courtyard and living keep their full floor.
  - *West rooms:* 2.75 m on axes (x 0–2.75, FF-2: the cantilever gone); *gallery* #num(sec.pj.gallery) m (≈ #r3(sec.pj.gallery-clear) m clear); *bedroom 2's bath* 2.1 m wide.
  - *No edge beam, no columns* (FF-2): the first floor stands on the ground floor's walls and on the two liwans' slabs (B2′, B3′); the FF west wall #r3(ff-m-gap) m from the M line, on the GF west wall.
  #v(4pt)
  #text(10pt, weight: "bold", fill: accent)[Where the detail is]
  - *Furniture, doors, windows, routes ≥ 1.0 m and room checks:* studies/ff_family.typ (one study for the whole floor, FF-4).
  - *Decisions with reasons, construction notes, changelog:* docs/PROJECT_V6.md · *open items:* docs/OPEN_LIST.md (V11.0: the one open list).
  #v(4pt)
  #text(10pt, weight: "bold", fill: accent)[Open items (first floor)]
  - Engineer: the loggia and the gallery's south end on the back liwan's slab (B3′), the family living on the north liwan's slab (B2′); walls off the GF lines.
  - Engineer: the office and the gym later over the men's majlis (FF-6; loads and vibration); the y 3.0 partition over the women's majlis.
  - MEP: the children's three baths on one wet wall x 10.15 over the GF kitchen, the family WC over the laundry, the suite bath over the hospitality kitchen (wet over wet): the stacks to design.
  - The clerestory sill against the suite court floor (eye height, or obscured glass); a daylight check of the courtyard.
])

// ---------- PAGE 4: light check of the clerestory windows behind the suite court ----------
#pagebreak()
#text(15pt, fill: accent, weight: "bold")[First floor V8.1 · light check · the double-height living's south windows]
#h(8pt) #text(8pt, fill: gray)[section north → south through the middle band (CSV x ≈ 7.3) · levels to confirm: GF ±0.00 · FF +#sec.f2(sec.ff-level) · roof +#sec.f2(sec.roof-level) · parapets #num(sec.parapet)]
#v(3pt)
#sec.ns-section(length: 0.6cm, ink: ink, warn: warn)
#v(2pt)
#set text(7.5pt)
#grid(columns: (1.15fr, 1fr), column-gutter: 16pt, [
  #sec.light-table()
  #text(6.3pt, fill: gray, sec.light-note)
], [
  - *The main light of the double-height living comes from the courtyard.* The #sec.clerestory.len() small south windows add light and let warm air out high on the south.
  - *The #num(sec.strip) m in front of them is the suite court*, walled on four sides and open to the sky; the gym's north wall is its south side, ending in a *railing, not a parapet*.
  - *Privacy:* the windows open onto the suite court, so their sill stays above eye level from the court floor (or obscured glass); to check against the floor levels.
  - *Summer:* the sun is almost overhead; light-coloured court walls and small hoods over the windows.
])

// ---------- PAGE 5: the west projection · the two east–west sections · against the reverted split projection ----------
#pagebreak()
#text(15pt, fill: accent, weight: "bold")[First floor · the west projection: the record of V8.1 / step 7 (FF-2: NO projection, no columns; the sections to follow)]
#h(8pt) #text(8pt, fill: gray)[sections looking north, CSV x · the column on x #num(sec.pj-edge) is beyond the stepped corner (columns at y #sec.columns.map(c => num(c.at(1))).join(", "))]
#v(3pt)
#grid(columns: (1fr, 1fr), column-gutter: 10pt,
  [#text(8pt, weight: "bold")[A–A · through the courtyard (y 12.0)] #sec.section("court", length: 0.62cm)],
  [#text(8pt, weight: "bold")[B–B · through the double-height living (y 16.5)] #sec.section("living", length: 0.62cm)],
)
#v(2pt)
#grid(columns: (1.25fr, 1fr), column-gutter: 16pt, [
  #sec.compare-table(size: 7pt)
  #text(6pt, fill: gray)[V6.3 read from data/rooms_ff.csv; the split projection (V5.1–V6.0) from tag v6.0. Clear ≈ axes − ½ wall each side (250 outer, 200 inner, ≈ 50 mm for the steel window W1 on the void edge, V6.4); sky opening clear = axes − ½ of the east wall − the slab edge with its upstand.]
], [
  #set text(7.2pt)
  - *Projection (step 7):* #num(sec.pj.depth) m over the double-height void only (y 13–19.25); the courtyard open from the riwaq line, the west rooms in the 1.55 m west cantilever; the west rooms (#num(sec.pj.room) m) and the gallery (#num(sec.pj.gallery) m) take the band over the GF west band and riwaq.
  - *Structure:* an edge beam on x #num(sec.pj-edge) (spans #sec.pj.spans.map(num).join(" and ") m) on #sec.pj.columns columns, each in an existing wall or glass line: the women's majlis south wall, the courtyard / living glass, the living's south wall. On the ground floor it reads as a colonnade along the courtyard. Walls stand on walls; nothing hangs on cantilever beams.
  - *V6.1:* the split projection of V5.1–V6.0 (#num(sec.split.inward) m in + #num(sec.split.outward) m out, the west wall on cantilever beams #num(sec.split.m-gap) m from the M line) is reverted: a wall on cantilever beams along ≈ #num(sec.split.cant-wall) m costs more and is less direct than walls on walls, and the M-line projection needed municipal approval.
  - *Cost of the revert:* courtyard sky #r3(sec.split.sky) → #r3(sec.pj.sky) m; #sec.pj.columns columns on the courtyard edge.
])

// ---------- Data for tools/make_dxf_ff.py (typst eval --in design_ff.typ "query(<ff-data>).first().value") ----------
#let plain(c) = if type(c) == str { c } else if c.has("text") { c.text } else if c.has("children") { c.children.map(plain).join("", default: "") } else if c.has("body") { plain(c.body) } else { " " }
#let ids = ff-csv.enumerate().map(((i, r)) => (r.name, "F" + (if i < 9 { "0" } else { "" }) + str(i + 1)))
#metadata((
  outline: outline-csv.map(place), gf-outline: outline-gf,
  rooms: ff-csv.map(r => (name: r.name, id: ids.find(((n, i)) => n == r.name).at(1), colour: r.colour, pts: r.P.map(place), area: area(r.P))),
  fixed: fixed-csv.map(((n, P)) => (name: n, pts: P.map(place))) + tower-polys.map(P => (name: "Air tower", pts: P.map(place))),
  voids: (("Courtyard (open to the sky)", court-sky), ("Double-height living (void)", living-void)).map(((n, P)) => (name: n, pts: P.map(place))),
  doors: all-doors.map(d => (a: place(d.a), b: place(d.b), label: plain(d.label), open: d.open)),
  windows: fam.windows.map(((a, b)) => (place(a), place(b))),
  furniture: fam.furniture.map(f => (a: place((f.at(0), f.at(1))), b: place((f.at(2), f.at(3))), label: plain(f.at(4)))),
  marks: ((sec.pj-edge, sec.y-court), (sec.pj-edge, sec.y-living)).map(place), columns: sec.columns.map(place),
  m-gap: ff-m-gap,
)) <ff-data>
