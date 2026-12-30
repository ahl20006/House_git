// review_idea.typ · Taif / Palm House · V11-idea (branch idea-ne-corner, idea-frozen-6) · S-3, 23 Dec 2026 · register row R-12
// The WHOLE design review of 30 Oct 2026 (docs/review/design_review.typ, tag review-1: 55 findings S, G, F, X, Y, A, T, E, L) and the
// critical / major findings of the V&V review of V8.3 (10 findings V) RE-SCORED ON THE IDEA with the same criteria.
// V11's status is docs/review/review_status.typ (V10.0); the idea's status is read from the idea's own files. STUDY ONLY: nothing is changed.
// Every count, winner and list below is COMPUTED from the one typed list `chapters` (+ `vv`): nothing is typed twice.
//   typst compile --root taif_house taif_house/docs/review/review_idea.typ taif_house/output/Review_Idea.pdf
#set page(paper: "a3", flipped: true, margin: (x: 12mm, y: 11mm), numbering: "1 / 1", number-align: right)
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 7pt, lang: "en")
#set par(leading: 0.43em, spacing: 0.6em)
#let accent = rgb("#2f6b4f")
#let red = rgb("#b5452f")
#let amber = rgb("#b58a1f")
#let green = rgb("#2f7a3f")
#let gray = luma(95)
#let stc = (resolved: green, partly: amber, open: red, "n/a": gray)
#let S(st, sev: "") = text(weight: "bold", fill: stc.at(st), if sev == "strength" and st == "resolved" { "kept" } else { st })
#let sevc = (critical: red, major: amber, minor: rgb("#6f6a3a"), suggestion: rgb("#4a6d8a"), strength: green)

// ---------- one finding ----------
// v11 / idea: "resolved" | "partly" | "open" | "n/a" (idea only: the thing the finding is about does not exist in the idea)
// dep: "roof" = scored from the owner's S-3 roof / facade decisions, to reconcile with studies/g7_roof.typ · "site" = depends on the idea's site plan (S-3)
// lean: the status is the same (a tie) but one design is better in fact: "V11" | "idea" (shown, NOT scored)
#let F(id, sev, where, crit, v11, v11n, idea, ev, fix: [], dep: none, lean: none) = (id: id, sev: sev, where: where, crit: crit, v11: v11, v11n: v11n, idea: idea, ev: ev, fix: fix, dep: dep, lean: lean)
#let s3 = [_see `studies/g7_roof.typ` (S-3)_]
#let s3s = [_see `studies/site_plan.typ` (S-3)_]
#let tv = text(fill: red, weight: "bold")[to verify]

#let chapters = (
  ("1 · Site and approach", (
    F("S-01", "major", [Site · parking], [No parking designed. Owner R-11: two shaded spaces by the family entrance; the ministry's villa rule (two spaces inside the plot) as reported in the review, not read.],
      "partly", [The existing covered parking for two (owner); one bay in the north strip, the car test drawn. Open: where guests park.],
      "partly", [Same site and the same answers. Reg. S-04: 19 / 19 site checks pass on the idea, the car test 0.99 m (≥ 0.5), the bay 1.98 m off the north wall (V11 1.68). Open as V11: where guests park. #s3s],
      fix: [Ask the owner where guests park; measure the existing carport (as V11).], dep: "site"),
    F("S-02", "major", [Site · guest approach], [Guests and family share one approach (owner R-15: a guest never sees a family area).],
      "resolved", [The guest path: a 1.2 m band along the driveway to the guest door.],
      "resolved", [The guest door is where V11's is (west wall, y 21.5–22.9, `presentation.typ` gf-doors); the site check "the guest path never enters the family garden and ends at the guest door" passes on the idea (reg. S-04). #s3s], dep: "site"),
    F("S-03", "critical", [Site · north and lane setbacks], [The house stands close to the setback line; no building in the statutory setback (reported). The study's rule: ≥ 0.40 m from a setback counted from the wall as built.],
      "partly", [Set out on site; 0.91 / 0.42 m at V9.1 (reg. S-02 for V11.0: 1.06 / 0.44 m). Open: the official survey; which line the setback is counted from.],
      "partly", [Reg. S-02 PASS: the tightest point the north wall's east end (10.775, −1.0): 1.03 m from the deed line, 0.404 m from the wall as built = the 0.40 m rule met by 4 mm; the step corner 1.07 / 0.44 m. Open as V11: the survey (`studies/g1_site.typ`).],
      fix: [The official survey first; if it reads less, the north wall's east end is the first place to give 5–10 cm (a design change: the owner).], lean: "V11"),
    F("S-04", "major", [Site · garden access], [The family cannot reach the garden from the living (owner R-30, R-19).],
      "resolved", [No garden door from the living / dining (owner, V8.2): the garden is reached round the house.],
      "resolved", [The same decision carried: three outside doors only (the family entrance north, the guest door west, the service door in the step wall y 4.3; `presentation.typ` gf-doors); the garden reached round the house.]),
    F("S-05", "major", [Site · east strip, service yard], [The service yard and the family's path are one strip; bins and gas screened and off the family path (owner R-19, R-20).],
      "resolved", [The outdoor counter by the service door, the grill and tannour apart, the screen, the gas cabinet ≥ 3 m from the grill, the bins.],
      "resolved", [The S-3 site plan (`studies/site_plan.typ`) places the yard for the idea: the LPG cabinet and its screen (reg. M-09 PASS: 1.64 m from the nearest opening, the lane boundary 3.1 m), the bins, the manhole (3.17 m from the cabinet). R-13 (28 Dec 2026, the owner's decision): the outdoor counter and the grill are removed from the design (not needed; can be added later); the site plan passes all its 17 checks (reg. S-04) and the maid room's escape casement is free.], dep: "site"),
    F("S-06", "minor", [Site · privacy from the street and the lane], [Windows at a normal sill face public ground (Saudi practice: inward-looking houses, screened street windows).],
      "open", [‡ Unchanged at V10.0; the screens belong to the facades round.],
      "open", [`data/windows_idea.csv` (heights assumed): 10 windows at a 0.90 sill face public ground: north W-G18, W-G19 (women's majlis), W-F07, W-F08 (bedroom 3); the lane W-G02, W-F19, W-F21, W-F22, W-F23, W-F26. The owner's decision: the same facade language as V11, detail later. #s3],
      fix: [Screens or obscured lower panes on these ten windows in the facade detail (a specification).], dep: "roof"),
    F("S-07", "minor", [Site · family entrance], [A single-leaf door with no canopy, no sheltered arrival (owner R-11).],
      "open", [‡ Unchanged at V10.0 (V11's canopy: #tv in its elevations).],
      "open", [The door 1.00 m at (3.0–4.0, −1.0), since R-14 (28 Dec 2026, owner) with a glazed leaf (obscure safety glass) in place of the side light W-G15, removed; no canopy in the plans. #s3],
      fix: [A canopy over the family door in the idea's north elevation (what the setback allows above ground: #tv).], dep: "roof"),
    F("S-08", "major", [Site · tanks, septic, plant], [No tank, pump, septic or sewer connection, AC unit position drawn. SBC 701 / 702 named in the review, not verified.],
      "partly", [The owner's answers placed (the ground tank, the septic near C1, the soakaways). Open: measure on site, the levels, the consent.],
      "partly", [The same site answers; reg. S-04: the soakaways pass (the south one 3.95 m from the south wall, 1.01 m inside the deed line). The idea's roof carries the AC units, the water heater and the tank (owner, S-3: #s3). Not placed for the idea: the manhole and the foul chamber (reg. M-01, M-09). Open as V11.],
      fix: [Place the manhole and the foul chamber on the idea's site plan; then as V11 (measure, levels, consent).], dep: "site"),
  )),
  ("2 · Ground floor", (
    F("G-01", "major", [GF · living wall (west)], [The decided solid west wall with the entrance arch was not in the files (owner R-22, R-35).],
      "resolved", [The solid TV wall with the entrance arch and the arched TV niche.],
      "resolved", [The west wall x 4.25 solid; the arched entrance from the riwaq 1.35 m (y 13.15–14.5); the TV niche removed (`design_gf.typ`). R-16 (30 Dec 2026, owner): NO TV cabinet; the floor box (power + HDMI + data) at the back liwan's north edge stays as a spare, under the rug; the back liwan and the double height are loose-furniture zones.]),
    F("G-02", "major", [GF · living + dining daylight], [The room's only daylight is the shaded courtyard well and the clerestories; no window to the garden (owner R-34; BS EN 17037 not simulated).],
      "partly", [The well decided; the clerestories get the winter noon sun and open; no garden door (owner). Open: the daylight simulation.],
      "open", [No clerestory in the idea: on 21 Dec at noon no direct sun enters the living (14 % of the loggia doors' plane; reg. L-01 CHECK, winner V11). The dining (22.74 m² on axes) has NO outside window (`design_gf.typ`: "the dining and the majlis have no east window"): it is lit only through its 1.65 m opening to the living (SBC 1101 §303.1, read in `studies/g5_environment.typ`: a room lit through another needs a permanently open opening ≥ 10 % of its floor and ≥ 2.3 m²: #tv in R-11). The simulation not run (reg. L-05).],
      fix: [An east window in the dining (x 14.3, y 15–19.25; V11's is 3.0 m wide): a design change, the owner's. Then the daylight simulation, as V11.]),
    F("G-03", "major", [GF · kitchen], [A hood straight outside needs make-up air; the kitchen open to the laundry (owner R-17). ASHRAE 62.2 as the review used it; SBC 501 not verified there.],
      "partly", [A filtered motorised make-up inlet interlocked with the hood. Open: the MEP sizing.],
      "partly", [The kitchen is closed: a hinged door to the service passage (y 7.9) and one to the dining (y 15). The hood 300 m³/h (≥ 180 m³/h, SBC 1102 Table 15-5), its outlet 1.20 m from the kitchen window (≥ 0.9 m, §1506.3): both read in the inspectors' guide, `studies/g4_services.typ`. The interlocked make-up inlet is NOT placed for the idea. Open as V11: the MEP sizing.],
      fix: [Mark the make-up inlet on the kitchen's east wall (a drawing mark).]),
    F("G-04", "major", [GF · maid room], [Below the municipal minimum (≥ 6.5 m², ≥ 2.1 m wide, as reported); her only way out through the kitchen; a 1.50 m sill. SBC 1101 §310: escape sill ≤ 1.10 m (read in the inspectors' guide, `studies/g3_escape.typ`).],
      "resolved", [8.41 m² clear at V9.1 (reg. R-04 for V11.0: 7.67 m², 2.1 m wide).],
      "resolved", [`data/rooms_gf.csv`: 2.325 × 3.30 = 7.67 m² on axes, ≈ 2.10 × 3.10 = 6.5 m² clear: AT the minimum on both figures (#tv in R-04, group 6); her own bath 1.425 × 1.70. Escape casement W-G01 1.14 m wide, sill +1.10 (at the limit; heights assumed). Her door opens to the service passage and the service door, not through the kitchen.],
      lean: "V11"),
    F("G-05", "minor", [GF · women's majlis], [A large room for rare guests; its glass faces the family's courtyard (owner R-16).],
      "open", [‡ Unchanged (4.7 × 6.5 on axes).],
      "open", [4.7 × 6.1 m on axes (`data/rooms_gf.csv`); its two 1.75 m sliding panes open onto the north liwan, the family's outdoor room (the curtain inside, `studies/g5_environment.typ` check 13).],
      fix: [Accept (as V11): the curtain for guest days.]),
    F("G-06", "minor", [GF · guest WC and basins], [One WC for 20–24 guests (practice: one or two).],
      "open", [‡ Unchanged (accepted).],
      "open", [One guest WC 2.75 × 1.25 on axes and the trough basins (`data/rooms_gf.csv`).],
      fix: [Accept, as V11.]),
    F("G-07", "major", [GF · bathrooms], [No shower on the ground floor (owner R-09).],
      "resolved", [No ground-floor shower (owner, V8.3); the family powder room.],
      "resolved", [The decision carried over (reg. R-08): the family powder room 2.75 × 3.0 on axes (WC, two basins); the lift at construction (A-01).]),
    F("G-08", "minor", [GF · stair], [The stair meets its figures but has no daylight (the review asked a rooflight and a small west window).],
      "partly", [‡ One small west window at the ground floor (x 0, y 6.7–7.6; read in branch work, `presentation.typ`); no rooflight.],
      "resolved", [`data/windows_idea.csv`: two small windows at the ground floor (W-G13 west, W-G14 north; R-14: the side light W-G15 removed, the entrance door's leaf glazed instead) and two fixed panes at first-floor level on the north wall (W-F02, W-F03). The geometry: reg. E-02 PASS (SBC 1101 §311.7, read in the inspectors' guide).]),
    F("G-09", "minor", [GF · foyer and majaz], [The guest door and the majlis opening overlap by 0.75 m: a guest at the door looks into the majlis.],
      "open", [‡ Unchanged.],
      "open", [The same two openings: the guest door (0, 21.5–22.9), the majlis opening (2.75, 22.15–23.95) (`presentation.typ` gf-doors).],
      fix: [A fixed screen 1.2 m inside the door (the review's fix; furniture, not a wall).]),
    F("G-10", "minor", [GF · dining east window], [The dining looks east onto the service strip, not a garden.],
      "open", [‡ The east window kept (3.0 m, x 13.311, y 14.5–17.5); no garden (owner, S-04).],
      "open", [The idea's dining has no outside window at all (see G-02): no view out.],
      fix: [As G-02.], lean: "V11"),
  )),
  ("3 · First floor", (
    F("F-01", "major", [FF · gallery width], [Owner R-07: corridors ≥ 1.2 m, 1.0 m the minimum (ISO 21542 figures not verified in the review).],
      "resolved", [The gallery 1.405 m clear, 1.235 m at the column sleeves.],
      "partly", [Reg. E-06 PASS at the minimum only: the east gallery 1.20 on axes = 1.00 m clear, the suite passage 1.225 on axes = 1.00 m between the wall faces, the hall 1.30 clear; every route ≥ 1.0, none to spare, 5 of 11 routes below the 1.2 m target (`studies/g3_escape.typ`).],
      fix: [No fix without moving a wall: +0.20 m on the east gallery (from bedrooms 1–2 or from the sky opening) and on the suite passage: the owner's choice; otherwise record 1.00 m as an owner exception to R-07.]),
    F("F-02", "major", [FF · door widths], [Owner R-07: doors ≥ 0.85 m clear.],
      "resolved", [1.00 m openings; exceptions recorded (2).],
      "resolved", [Reg. E-05 PASS after R-9: no door below 0.85 m clear; the rest with 8 recorded owner exceptions (the baths 0.80, the maid bath 0.70 …) (`studies/g3_escape.typ`).],
      lean: "V11"),
    F("F-03", "minor", [FF · bedroom 3 daylight], [One 1.0 m window. SBC 1101 §303.1: glazing ≥ 8 % of the floor, half openable (read in `studies/g5_environment.typ`).],
      "resolved", [‡ Two west windows (1.2 + 0.9 m; read in branch work, `studies/ff_family.typ`).],
      "resolved", [Two north casements 1.5 × 1.5 m (W-F07, W-F08): 4.5 m² of glass for 22.86 m² on axes = 19.7 % (heights assumed).]),
    F("F-04", "minor", [FF · family bath and bedroom 3 bath], [One family bath for up to four children; no 1.5 m turning circle; grab-bar blocking not specified (owner R-09).],
      "partly", [‡ Three bedroom en-suites and a family WC (`data/rooms_ff.csv` in branch work); turning and blocking not specified.],
      "partly", [`data/rooms_ff.csv`, `studies/ff_family.typ`: bath 3 (1.825 × 3.3) and bath 1 (1.85 × 2.2) are en-suites with showers; the family WC is a toilet and a basin; bedroom 2 and the kids' room have no shower of their own (the owner's choice, reg. R-05). Turning and blocking not specified.],
      fix: [Specify blocking and level showers (a specification); a shower for bedroom 2 only by the owner's choice.], lean: "V11"),
    F("F-05", "minor", [FF · bedroom 1], [Bedroom 1 far from the family bath, across the family living.],
      "resolved", [The owner's decision (V9.0): the young children's room.],
      "resolved", [Bedroom 1 has its own bath on the malqaf's east face (x 10.35–12.2, y 4.3–6.5; `data/rooms_ff.csv`).]),
    F("F-06", "major", [FF · family living], [Its edge was a railing on the open sky: a loggia, not a conditioned room (owner R-25).],
      "resolved", [W2 on the courtyard edge: a conditioned room.],
      "resolved", [A closed room x 8.45–14.3 × y 15–19.25 with an east window (W-F19) and one guarded casement onto the void (W-F18, sill +1.10) (`data/rooms_ff.csv`, `data/windows_idea.csv`).]),
    F("F-07", "major", [FF / roof · roof access], [No stair or hatch to the roof, which carries plant needing regular access.],
      "resolved", [A maintenance ladder in the suite court. Open: the fall protection (the specialist).],
      "resolved", [The owner's S-3 decision: a steel ladder and a roof hatch, maintenance only, no stair room on the roof. The position, the hatch and the guarding: #s3. Open as V11: the fall protection.],
      dep: "roof"),
    F("F-08", "minor", [FF · master suite · noise paths], [Owner R-28: medium quietness (Rw ≥ 50 to noise sources); the living's openable clerestories face the suite court.],
      "open", [‡ Unchanged: the clerestories stay openable (G-02).],
      "open", [The suite bedroom has a 2.7 m openable casement (W-F11) straight onto the double-height void over the living, and one onto the loggia (W-F12); the free room is beside it (reg. L-07 open).],
      fix: [W-F11 as fixed acoustic glass, or openable only with an interlock (a specification in the window schedule).]),
    F("F-09", "minor", [FF · gym], [The gym's south band takes the sun; the gym over the men's majlis. SBC 602 solar control named in the review, not verified there.],
      "resolved", [Resolved in V8.0 (the status page's last line).],
      "partly", [The gym (5.85 × 5.0 on axes) is over the men's majlis: a 15–20 mm floating floor and the loads are recorded for the engineer (reg. T-06). Its south window 3.0 m and east window 2.0 m at a 0.90 sill (W-F27, W-F26) carry no shading or glass specification (SBC 602 Table 5.2: SHGC ≤ 0.25, read in `studies/g5_environment.typ`). #s3],
      fix: [Write the shading / SHGC ≤ 0.25 for W-F26 and W-F27 into the window schedule (a specification, with the facades).], dep: "roof"),
  )),
  ("4 · Circulation and separation", (
    F("X-01", "major", [Circulation · serving the majlis], [The weekly meal crosses the family's TV room to reach the men's majlis (owner R-12, R-15).],
      "resolved", [Accepted by the owner (V8.1): the inside food route stays.],
      "resolved", [The same kind of route: kitchen → dining (door y 15) → the living → the riwaq → the serving passage (2 doors, 2.75 × 1.4) → the guest passage (`presentation.typ` gf-doors); the owner's acceptance carried.]),
    F("X-02", "minor", [Circulation · the maid's routes], [Her only way out is through the kitchen and the family rooms (owner R-02).],
      "open", [‡ Unchanged (accepted): her door from the laundry.],
      "resolved", [Her room opens to the service passage and its outside service door (step wall y 4.3) without crossing the kitchen or a family room (`presentation.typ` gf-doors). The passage is outdoor air (Y-01).]),
    F("X-03", "minor", [Circulation · women guests], [Women guests pass the lobby; their WC is down the riwaq past the courtyard glass (owner R-16: acceptable).],
      "open", [‡ Unchanged (accepted).],
      "open", [The same door (4.25, 0.6–1.6); the powder room is nearer (y 6.9–9.9 against V11's 12.9–16.1), still past the riwaq.],
      fix: [Accept, as V11.], lean: "idea"),
  )),
  ("5 · Courtyard", (
    F("Y-01", "critical", [Courtyard · the envelope], [The conditioned house must be closed round the courtyard: one continuous air / thermal line (owner R-25). SBC 602 Table 5.2 (zone 2): a wall between a conditioned room and outdoor air takes the full values (read in `studies/g5_environment.typ`).],
      "resolved", [Enclosure option A: W1, W2, W3; the courtyard open to the sky.],
      "partly", [Closed: the living (since R-16 a FIXED glazed screen and a black spandrel panel, with the three tall top-hung windows of R-15 above, on y 13.0), the galleries and the suite (guarded windows from +1.10), the family living, the back liwan. NOT closed, by the owner's deliberate decision (reg. L-02: assessed, not a fail): the north liwan 4.5 × 2.7 m is outdoor air and, through the opening without a door (y 6.6–7.8), so is the 8.4 m² service passage: the kitchen's, the maid's room and the laundry openings become outside openings (the laundry's has no leaf since R-8: #tv). 10 mitigations listed, none applied (`studies/g5_environment.typ`).],
      fix: [Mitigation 1 of reg. L-02: ONE outside-grade door in the passage opening (y 6.6–7.8): the liwan stays open, the service side is closed again.]),
    F("Y-02", "major", [Courtyard · size for daily use], [Owner R-23: sitting, coffee, meals, play on a level floor.],
      "resolved", [The level courtyard, movable seating for 4–6, the water + tree enclosure.],
      "partly", [A level floor 4.7 × 5.1 m under a 3.7 × 5.1 m sky opening, 3.06 m between the fins (R-10); only the olive, the trough, the outlet and the riwaq door are drawn: V11's 22 checks give 7 pass · 6 partial · 3 fail · 4 not drawn (V11: 18 · 1 · 3); the seating, the drains, light and power not planned (reg. L-03 CHECK, winner V11; `studies/g5_environment.typ`).],
      fix: [Draw the courtyard layout (movable seating for 4–6, the light and power points, the drains): a drawing; no wall moves.]),
    F("Y-03", "major", [Courtyard · sunken seating safety], [A 0.45 m pit with unguarded edges.],
      "resolved", [No step and no pit.],
      "resolved", [No pit and no step in the idea: one level floor (`data/rooms_gf.csv`, `studies/sections.typ`).]),
    F("Y-04", "minor", [Courtyard · dust, cleaning, water], [A floor fall, a drain, a hose point, an overflow. The ministry's rule 5-1-1(5): open floors fall 1–2 % to the drains (read in `studies/g5_environment.typ`); SBC 701 ch. 11 title only.],
      "resolved", [Answered by the drainage section (the status page's last line).],
      "open", [No courtyard drainage is drawn for the idea (`studies/g5_environment.typ`, layout check j); the liwan's floor is level with the courtyard's: without a fall and a drain the water runs to the passage opening and the walls.],
      fix: [Draw the falls (1–2 %) to a slot drain along the liwan's open edge, with an overflow below the door level: a drawing.]),
    F("Y-05", "minor", [Courtyard · sun and shade], [The floor never sees the winter sun: cold and dim in winter (BS EN 17037 sunlight exposure, not simulated).],
      "open", [‡ Unchanged: no winter sun on the floor.],
      "partly", [Reg. L-03: the winter noon sun reaches the north liwan's bench (1.5 h on 21 Jan; V11 none); the sky 18.9 m² (V11 20.5), width : height 1 : 1.97 (V11 1 : 2.3). The simulation not run (reg. L-05).],
      fix: [The daylight simulation (with G-02).]),
    F("Y-06", "strength", [Courtyard · smoke and wind], [The outdoor kitchen downwind of the courtyard (owner R-19).],
      "resolved", [Kept.],
      "resolved", [The same site and wind. R-13 (28 Dec 2026, owner): no outdoor kitchen in the idea (the counter and the grill removed; can be added later): no smoke source in the yard. #s3s], dep: "site"),
  )),
  ("6 · Ageing in place", (
    F("A-01", "critical", [Ageing · the lift], [The lift from the first day (owner R-06).],
      "resolved", [The lift at construction; the shaft a placeholder. Open: the supplier's drawing.],
      "resolved", [Carried over (reg. E-04): the shaft 2.25 × 2.20 on axes beside the stair, a 1.80 m landing on both floors. Open as V11: the supplier's civil drawing.]),
    F("A-02", "minor", [Ageing · routes and thresholds], [Step-free routes; thresholds ≤ 15 mm (ISO 21542 figure not verified in the review).],
      "partly", [‡ Met; the family entrance's ramp to confirm (reg. E-07).],
      "partly", [Carried over (reg. E-07): the ground floor at ±0.00, the first floor by the lift; the thresholds a specification; the ramp to confirm with the survey.],
      fix: [As V11: the threshold specification and the ramp with the survey.]),
    F("A-03", "strength", [Ageing · the stair], [Two straight flights, both handrails. SBC 1101 §311.7 (read in the inspectors' guide, `studies/g3_escape.typ`).],
      "resolved", [Kept (going 0.28).],
      "resolved", [The same stair mirrored: 22 risers of 16.36 cm, going 0.30, flights 1.21 clear, headroom 2.14 with the finish (reg. E-02 PASS).], lean: "idea"),
  )),
  ("7 · Structure and buildability", (
    F("T-01", "major", [Structure · X5], [First-floor walls on the ribs of the men's majlis roof: an unverified load path (the engineer).],
      "partly", [Improved, not verified. Open: the engineer.],
      "partly", [No drop beam in the majlis: ribs 0.35 m deep over 5.00 m; the free room's and the gym's walls on hidden bands B19 / B-U landing on columns C40 / C41 (reg. T-06). The whole frame: every wall on a wall or a beam, no cantilever, spans ≤ 5.90 m (reg. T-01 PASS, `studies/g2_structure.typ`). Not verified: the engineer.],
      fix: [The structural engineer (as V11).], lean: "idea"),
    F("T-02", "minor", [Structure · X3 column / window clash], [A column overlapped a window (coordination).],
      "resolved", [Resolved in V6.3.],
      "resolved", [The clash check of `studies/r8_fins.typ` runs on every compile: the six fins and, since R-10, the six pilasters clear of the windows, the doors and the benches.]),
    F("T-03", "major", [Structure · soil and foundations], [No soil report (SBC 303 named; the section not looked up).],
      "open", [No soil report.],
      "open", [No soil report: the pads, the lift pit and the malqaf chamber's pad assumed (reg. T-03).],
      fix: [The soil investigation (as V11).]),
    F("T-04", "strength", [Structure · the scheme], [A simple skeleton, spans ≤ 6.5 m, walls on walls.],
      "resolved", [Kept (36 columns).],
      "resolved", [39 columns, six of them the fin columns; 100 % of the first-floor walls carried; roof spans ≤ 5.90 m (reg. T-01, `studies/g2_structure.typ`).]),
    F("T-05", "minor", [Structure · X7, X10, X12], [Engineer's items: the clerestory wall, the sunken suite bath floor, the glazing heads under the beams.],
      "open", [‡ Unchanged: the engineer.],
      "open", [X7 gone (no clerestory wall); the suite bath a depressed slab zone over the powder room, the office and the riwaq (reg. M-01); the idea's own flags for the engineer: the fins, B-Z, C10 / C11 (reg. T-01).],
      fix: [The structural engineer.]),
  )),
  ("8 · Services and environment", (
    F("E-01", "major", [Services · the malqaf's value], [What the malqaf adds to a closed, filtered house; its cost and open items.],
      "resolved", [Air system v4 at L5; a filtered supply fan in its foot chamber.],
      "resolved", [Reg. M-02 PASS (1.63 m³/s, 3.7 × the old system, 2.42 m/s at the louvres against 2.5; winner V11 narrowly). Reg. M-03's three roof CHECKs are answered by `studies/g7_roof.typ` (S-3): V11's head placed over the idea's shaft inside the attic, the cooler on a pad at its east face (water, drain, power), the two stack vents and the three bath extracts 3.4–8.7 m from the head (≥ 3.05), the AC units 7.6 m leeward and 2.6 m below its slots. A proposal, as V11's was; the chamber passes as a 1.34 m² dry equipment room. Open details: two roof beams under the head's south part, the cooler's weight (the engineer).],
      fix: [], dep: "roof"),
    F("E-02", "major", [Services · ventilation and dust], [The ventilation not sized or located (ASHRAE 62.2 as the review used it).],
      "partly", [A 750 m³/h filtered supply fan, positive pressure. Open: the MEP design.],
      "partly", [Reg. M-06 PASS: re-sized to 754 m³/h with 24 guests, the next fan size 900 m³/h (19.3 % spare); SBC 501 Table 403.3.1.1 read only in the base code (`studies/g4_services.typ`). Open as V11: the MEP design.],
      fix: [The MEP engineer (as V11).]),
    F("E-03", "major", [Services · plumbing], [The plumbing study; the stack; the septic or sewer connection.],
      "partly", [The owner's decisions (an external east stack, trap primers …). Open: the suite bath's drainage approach, the water system, the plumbing engineer.],
      "partly", [Reg. M-01 CHECK (winner idea): two inside stacks, no wet room over the kitchen (V11 11.9 m²). Open: the access panels (reg. M-08; SBC 1102 §3005.2.10, read in the inspectors' guide), bath 3's 5.0 m branch (Table 31-1), the water system (reg. M-07), the foul chamber's place, the plumbing engineer (`studies/g4_services.typ`).],
      fix: [Draw the two access panels and the foul chamber; then the plumbing engineer.], lean: "idea"),
    F("E-04", "major", [Services · solar PV provision], [Owner R-31: a reserved roof area, conduits.],
      "resolved", [PV zones inside the guarded roof zones (reg. F-04: 30 m²); one empty conduit to the panel (R-4b).],
      "partly", [The one empty conduit from the roof to the panel under the stair is kept (R-4b). The owner's S-3 roof list (AC units, the water heater, the tank, the malqaf head with its cooler) names NO PV zone. #s3],
      fix: [Reserve a PV zone on the idea's roof plan (V11: 30 m²) beside the service zones: a mark on the roof plan. Resolved if `studies/g7_roof.typ` shows it.], dep: "roof"),
    F("E-05", "major", [Services · generator and essentials circuit], [Owner R-32.],
      "resolved", [No generator (owner); an essentials circuit at the main panel.],
      "resolved", [The decision carried: no generator; the main panel in the utility + storage room under the stair (`studies/site_plan.typ` utilities page).]),
    F("E-06", "major", [Services · security and the safe room], [Owner R-33.],
      "resolved", [No safe room (owner); an intercom and seven cameras.],
      "resolved", [The decision carried: one site entry with the video intercom and a camera (`studies/site_plan.typ`); the camera marks at the idea's doors: #s3s], dep: "site"),
    F("E-07", "major", [Services · acoustics of the living], [A double-height hard room with a screen (practice; SBC 201 §1207 a title only: nothing inside one house).],
      "open", [The finishes and the absorption at the details round.],
      "open", [Open as V11 (reg. L-07): the living is open to the back liwan and the loggia doors; the suite bedroom's casement onto the void (F-08).],
      fix: [The acoustic design at the details round (as V11).]),
    F("E-08", "major", [Services · fire and life safety], [SBC 1101 §310 (escape opening ≥ 0.53 m², sill ≤ 1.10 m), §314 (smoke alarms), §317 (extinguishers): read in the inspectors' guide, `studies/g3_escape.typ`; SBC 801 §906 not confirmed.],
      "resolved", [The home-level strategy (owner): alarms, escape casements in every sleeping room, thumb-turns.],
      "partly", [Reg. E-03 PASS: escape casements 5 / 5 sleeping rooms, the alarm marks complete, ON THE CONDITION that the kids' room is never a bedroom: it has no outside wall, only a fixed glazed panel onto the north gallery (W-F06). V11's kids' room could sleep (winner V11).],
      fix: [Record the condition as an owner's decision in `data/decisions.csv` ("the kids' room is a play room, never a bedroom"): a record, no wall moves. Then resolved.]),
    F("E-09", "minor", [Services · energy and envelope], [No wall, roof or glazing performance specified. SBC 602 Table 5.2, zone 2: walls U ≤ 0.454, roof U ≤ 0.34, glazing U ≤ 2.668, SHGC ≤ 0.25 (read in `studies/g5_environment.typ`; the 2024 edition not read).],
      "open", [‡ Unchanged (V-04 open).],
      "open", [The target figures are now recorded (left); no wall, roof or glazing build-up is specified for the idea either. The open liwan lengthens the line that needs the full values (Y-01).],
      fix: [The envelope specification with the facades and the MEP engineer (as V11).]),
  )),
  ("9 · Luxury and character", (
    F("L-01", "strength", [Character · the idea of the house], [A courtyard house, a double-height living on the courtyard, quiet outer walls.],
      "resolved", [Kept (the two-storey colonnade).],
      "resolved", [A courtyard house still: two liwans and six fin columns in place of the colonnade, the double-height living with the loggia. The facades in V11's language (owner, S-3; detail later). #s3], dep: "roof"),
    F("L-02", "suggestion", [Character · the arches toggle], [Remove the undecided arches variant.],
      "resolved", [Decided: semicircular heads over the three-arch arcade (V7.1).],
      "n/a", [No colonnade and no toggle in the idea; the living keeps its one arched entrance.]),
  )),
)

// ---------- the V&V review of V8.3: its critical and major findings ----------
#let vv = (
  F("V-01", "critical", [Site · the setback margin], [As S-03.], "partly", [0.91 / 0.42 m at V9.1. Open: the survey.], "partly", [As S-03: 1.03 / 0.404 m at the north wall's east end (reg. S-02).], fix: [The official survey.], lean: "V11"),
  F("V-02", "critical", [Structure · unverified, no soil report], [Every size assumed.], "open", [Unchanged.], "open", [As T-01 / T-03: consistent drawings, nothing calculated, no soil report.], fix: [The engineers.]),
  F("V-03", "major", [FF · bedroom 1 without a shower], [A bedroom without its own shower.], "resolved", [The owner's decision (V9.0): the young children's room.], "resolved", [Bedroom 1 has its own bath; bedroom 2 has none by the owner's choice (reg. R-05).]),
  F("V-04", "major", [Services · no heating, no energy-code envelope], [The heating strategy and the envelope specification.], "open", [Unchanged.], "open", [As E-09: the SBC 602 targets recorded, nothing specified; no heating strategy.], fix: [The MEP engineer and the facades.]),
  F("V-05", "major", [Services · water and power in a power cut], [No roof tank in the water scheme; no backup.], "open", [Unchanged.], "open", [No water study in either design (reg. M-07); the owner's S-3 roof list has a tank: #s3. No power backup (no generator, owner).], fix: [The water system study.], dep: "roof"),
  F("V-06", "major", [Site · the septic and the long foul main], [The inlet level, the falls, the capacity, the consent.], "partly", [The route recomputed. Open: the surveyed levels, the capacity, the consent.], "partly", [The same septic; the idea's foul chamber and manhole not placed yet. #s3s], fix: [As V11, after the idea's site plan.], dep: "site"),
  F("V-07", "major", [Site · the north parking bay against the north facade], [The bay in front of the women's majlis north window.], "partly", [The bay 1.68 m off the wall, the swept path drawn. Open: the planted edge (facades).], "partly", [The bay 1.98 m off the north wall (reg. S-04); it still faces the women's majlis's two north windows (W-G18, W-G19).], fix: [The planted edge with the facades.], lean: "idea"),
  F("V-08", "major", [East yard · the hood exhaust beside the outdoor counter; the bins at the maid's window], [The outlet's place; the bins' place.], "open", [Not changed.], "open", [The hood's outlet 1.20 m from the kitchen window and 2.74 m from the LPG cabinet (reg. M-09); R-13: no outdoor counter (removed by the owner); the bins stand at y 5.3–6.1, 0.27 m off the east wall between the maid bath's and the maid room's windows; the maid's escape window faces the yard screen and the cabinet (1.64 m). #s3s], fix: [Move the bins away from the maid's windows (W-G02, W-G03) on the idea's site plan.], dep: "site"),
  F("V-09", "major", [Fire · one open stair in the riwaq], [The only stair opens onto the riwaq.], "partly", [The owner's accepted residual risk. Open: the mitigations at the details round.], "partly", [The same open stair; the kitchen ↔ dining door exists in both (`studies/g3_escape.typ`). Open as V11.], fix: [As V11.]),
  F("V-10", "major", [Suite bath over the kitchen · drainage approach; the utility room], [A wet room over the kitchen; the drainage approach undecided.], "open", [Undecided.], "partly", [No wet room over the kitchen: the suite bath is over the powder room (5.5 m²) and over the office and the riwaq (3.3 m²) with full waterproofing, a depressed slab zone to a floor drain and a 24 h flood test recorded (reg. M-01, winner idea). Open: the details; the utility + storage room under the stair.], fix: [The plumbing engineer's details.]),
)

// ---------- counts and winners: computed ----------
#let fs = chapters.map(c => c.at(1)).flatten()
#let rank = (resolved: 2, "n/a": 2, partly: 1, open: 0)
#let win(f) = if rank.at(f.idea) > rank.at(f.v11) { "idea" } else if rank.at(f.idea) < rank.at(f.v11) { "V11" } else { "tie" }
#let cnt(L, key, st) = L.filter(f => f.at(key) == st).len()
#let wcnt(L, w) = L.filter(f => win(f) == w).len()
#let counts(L) = (
  n: L.len(),
  v11: (resolved: cnt(L, "v11", "resolved"), partly: cnt(L, "v11", "partly"), open: cnt(L, "v11", "open")),
  idea: (resolved: cnt(L, "idea", "resolved"), partly: cnt(L, "idea", "partly"), open: cnt(L, "idea", "open"), na: cnt(L, "idea", "n/a")),
  winners: (idea: wcnt(L, "idea"), v11: wcnt(L, "V11"), tie: wcnt(L, "tie")),
)
#let sevs = ("critical", "major", "minor", "suggestion", "strength")
#let C = counts(fs)
#let CV = counts(vv)
#let CA = counts(fs + vv)
#let ids(L, w) = L.filter(f => win(f) == w).map(f => f.id)
#let overall = if C.winners.v11 > C.winners.idea { "V11" } else if C.winners.v11 < C.winners.idea { "idea" } else { "tie" }
#assert(fs.len() == 55, message: "ERROR: the design review has 55 findings (design_review.typ); this list has " + str(fs.len()))
#assert(fs.map(f => f.id).dedup().len() == fs.len() and vv.len() == 10, message: "ERROR: a finding id is repeated, or the V&V list is not 10")
#assert(fs.filter(f => f.sev == "critical" or f.sev == "major").len() == 30, message: "ERROR: review_status.typ lists 30 critical / major findings of the design review")
#let need-fix = (fs + vv).filter(f => (f.idea == "partly" or f.idea == "open") and f.fix == [])
#assert(need-fix.len() == 0, message: "ERROR: a partly / open finding has no smallest fix: " + need-fix.map(f => f.id).join(", "))

// ---------- the sheet ----------
#text(15pt, weight: "bold", fill: accent)[The design review re-scored on the idea · register row R-12 · S-3]
#v(2pt)
#text(7.6pt, fill: gray)[Taif / Palm House · the idea (branch `idea-ne-corner`, tag `idea-frozen-6`) against V11 · 23 Dec 2026 · *study only: nothing in the design is changed; every fix below is a proposal, not applied.* The #C.n findings of the design review of 30 Oct 2026 (`docs/review/design_review.typ`, tag `review-1`) and the #CV.n critical / major findings of the V&V review of V8.3, each with the review's own criterion. *V11's status* is `docs/review/review_status.typ` (after V10.0); for the minors, suggestions and strengths that page does not list one by one (its last line: "unchanged", and four it names) the status is marked ‡ and read from V11.0's files (branch `work`, read-only) or left as the review wrote it. *The idea's status* is read from the idea's own files (named in each row). *Winner:* decided by the status alone, resolved (or kept, or not applicable) over partly over open; the same status is a tie, and "leans" shows the better design inside a tie without scoring it. *Ids:* S-01, E-05, T-01, L-02 … here are the REVIEW's findings; the study register's rows of the same name are written "reg. E-05". Concept design: all sizes assumed until the engineers confirm.]
#v(4pt)

#let wincell(f) = { let w = win(f); let c = if w == "idea" { green } else if w == "V11" { red } else { gray }
  text(weight: "bold", fill: c, w) + (if f.lean != none { linebreak() + text(5.6pt, fill: gray)[leans #f.lean] } else { [] }) }
#let row(f) = (text(weight: "bold", f.id), text(fill: sevc.at(f.sev), f.sev), [*#f.where* · #f.crit], [#S(f.v11, sev: f.sev) · #f.v11n], [#S(f.idea, sev: f.sev) · #f.ev], f.fix, wincell(f))
#let head = ([Id], [Sev.], [The finding · its criterion], [V11 (review status, V10.0)], [The idea · evidence], [Smallest fix (not applied)], [Winner]).map(c => text(weight: "bold", fill: accent, c))
#let tbl(groups) = table(columns: (auto, auto, 1.55fr, 1.2fr, 2.75fr, 1.45fr, auto), inset: 2.3pt, stroke: 0.4pt + luma(170), align: left + top,
  fill: (_, y) => if y == 0 { rgb("#e4eedf") },
  table.header(..head),
  ..groups.map(((title, L)) => (table.cell(colspan: 7, fill: rgb("#f1efe8"), text(weight: "bold", fill: accent, title)), ..L.map(row).flatten())).flatten())

#text(10pt, weight: "bold", fill: accent)[1 · Every finding of the design review (V6): #C.n findings]
#v(1pt)
#tbl(chapters)
#v(5pt)
#text(10pt, weight: "bold", fill: accent)[2 · The V&V review (V8.3): its #CV.n critical and major findings]
#v(1pt)
#tbl((("V&V review of V8.3", vv),))

#v(8pt)
#text(10pt, weight: "bold", fill: accent)[3 · Totals (computed from the list)]
#v(2pt)
#let trow(name, L, bold: false) = { let c = counts(L); let b(x) = if bold { text(weight: "bold", x) } else { x }
  (b(name), b(str(c.n)), b(str(c.v11.resolved)), b(str(c.v11.partly)), b(str(c.v11.open)), b(str(c.idea.resolved)), b(str(c.idea.partly)), b(str(c.idea.open)), b(str(c.idea.na)), b(str(c.winners.idea)), b(str(c.winners.v11)), b(str(c.winners.tie))) }
#grid(columns: (auto, 1fr), column-gutter: 8mm,
  table(columns: 12, inset: 3pt, stroke: 0.4pt + luma(170), align: (x, _) => if x == 0 { left } else { center },
    fill: (_, y) => if y < 2 { rgb("#e4eedf") },
    table.cell(rowspan: 2, text(weight: "bold", fill: accent)[Severity]), table.cell(rowspan: 2, text(weight: "bold", fill: accent)[Findings]),
    table.cell(colspan: 3, text(weight: "bold", fill: accent)[V11]), table.cell(colspan: 4, text(weight: "bold", fill: accent)[The idea]), table.cell(colspan: 3, text(weight: "bold", fill: accent)[Findings won by]),
    ..([resolved], [partly], [open], [resolved], [partly], [open], [n/a], [idea], [V11], [tie]).map(c => text(weight: "bold", fill: accent, c)),
    ..sevs.map(s => trow(if s == "strength" { "strength (resolved = kept)" } else { s }, fs.filter(f => f.sev == s))).flatten(),
    ..trow("Design review, all", fs, bold: true),
    ..trow("V&V review (V8.3)", vv),
    ..trow("Both reviews", fs + vv, bold: true),
  ),
  [
    #text(8.5pt, weight: "bold", fill: accent)[Register row R-12 · the verdict]
    #v(1pt)
    #text(8pt)[*WINNER: #overall.* On the #C.n findings of the design review the status is better in V11 on *#C.winners.v11*, better in the idea on *#C.winners.idea*, the same on *#C.winners.tie*. The idea: #C.idea.resolved resolved · #C.idea.partly partly · #C.idea.open open · #C.idea.na not applicable; V11 (V10.0): #C.v11.resolved resolved · #C.v11.partly partly · #C.v11.open open. With the V&V findings (#CA.n in all): V11 #CA.winners.v11 · idea #CA.winners.idea · tie #CA.winners.tie.]
    #v(2pt)
    *Basis.* One point per finding to the design whose status is better by the review's own criterion; the same status is a tie. *No finding is scored as a code FAIL in the idea* (the light of the dining, the men's majlis and the kids' room is to verify in R-11: sections 6 and 7); the three critical findings stand at Y-01 #S(fs.find(f => f.id == "Y-01").idea), A-01 #S(fs.find(f => f.id == "A-01").idea), S-03 #S(fs.find(f => f.id == "S-03").idea). #fs.filter(f => win(f) == "V11" and f.dep != none).len() of V11's #C.winners.v11 points hang on drawings that S-3 is making now (the roof plan, the facades, the site plan): #fs.filter(f => win(f) == "V11" and f.dep != none).map(f => f.id).join(", "): they become ties if those drawings show what the fix column asks.
  ],
)
#v(6pt)
#grid(columns: (1.25fr, 1fr), column-gutter: 8mm,
  [
    #text(10pt, weight: "bold", fill: accent)[4 · Where the idea is WORSE than V11 (#(C.winners.v11 + CV.winners.v11) findings) · the smallest fix]
    #v(2pt)
    #for f in (fs + vv).filter(f => win(f) == "V11") [
      - *#f.id · #f.where* (#f.sev): V11 #S(f.v11) → the idea #S(f.idea). #f.fix #if f.dep == "roof" [#s3] #if f.dep == "site" [#s3s]
    ]
    #v(3pt)
    #text(8.5pt, weight: "bold", fill: accent)[The same status, but V11 better in fact (ties, not scored)]
    #v(1pt)
    #for f in (fs + vv).filter(f => win(f) == "tie" and f.lean == "V11") [
      - *#f.id · #f.where:* #f.ev
    ]
  ],
  [
    #text(10pt, weight: "bold", fill: accent)[5 · Where the idea is BETTER than V11 (#(C.winners.idea + CV.winners.idea) findings)]
    #v(2pt)
    #for f in (fs + vv).filter(f => win(f) == "idea") [
      - *#f.id · #f.where* (#f.sev): V11 #S(f.v11) → the idea #S(f.idea). #f.ev
    ]
    #v(3pt)
    #text(8.5pt, weight: "bold", fill: accent)[The same status, but the idea better in fact (ties, not scored)]
    #v(1pt)
    #for f in (fs + vv).filter(f => win(f) == "tie" and f.lean == "idea") [
      - *#f.id · #f.where:* #f.ev
    ]
    #v(3pt)
    #text(8.5pt, weight: "bold", fill: accent)[Scored from the owner's S-3 decisions: to reconcile]
    #v(1pt)
    - *With `studies/g7_roof.typ` (the roof, the ladder, the facades):* #(fs + vv).filter(f => f.dep == "roof").map(f => f.id).join(", ").
    - *With the idea's site plan (`studies/site_plan.typ`, S-3):* #(fs + vv).filter(f => f.dep == "site").map(f => f.id).join(", ").
  ],
)
#v(6pt)
#grid(columns: (1.25fr, 1fr), column-gutter: 8mm,
  [
    #text(10pt, weight: "bold", fill: accent)[6 · Code references used, and what is still to verify]
    #v(2pt)
    Only clauses already cited in this repository are used; none is added. *Read* (in the official inspectors' guide to SBC 1101 / 1102, or the ministry's requirements for residential buildings, as the idea's studies record): SBC 1101 §303.1 light, §303.5 intakes, §310 escape openings, §311.7 stairs, §312.1 guards, §314 smoke alarms, §317 extinguishers (`studies/g3_escape.typ`, `studies/g5_environment.typ`); SBC 1102 Table 15-5 and §1506.3 the hood, §3005.2.10 cleanouts, Table 31-1 trap arms (`studies/g4_services.typ`); SBC 602 Table 5.2 the envelope, zone 2 (`studies/g5_environment.typ`); the ministry's 5-1-1(5) floor falls. The 2018 numbering; the 2024 editions were not read.
    #v(2pt)
    *To verify* (named in the repository without the text being read, or figures at a limit):
    - The design review's own references, marked "not verified" there and not read since: the ministry's villa rules as reported (parking, S-01; the maid room's 6.5 m² / 2.1 m, G-04; the setback, S-03), ISO 21542 (F-01, F-02, A-02), BS EN 17037 (G-02, Y-05), ASHRAE 62.2 (G-03, E-02), SBC 501 Table 403.3.1.1 (base code only), SBC 701 / 702 (S-08, E-03), SBC 303 (T-03), SBC 801 §906 (E-08), SBC 201 §1207 (E-07, a title only), NFPA 58 distances (S-05).
    - G-04: the maid room's clear size ≈ 2.10 × 3.10 = 6.5 m² sits exactly on the reported minimum: confirm in R-04 with the wall thicknesses; her escape sill +1.10 is at the limit and its height is assumed.
    - G-02: the dining lit through another room (the opening ≥ 10 % of its floor and ≥ 2.3 m²): confirm the opening's height in R-11.
    - Y-01: whether the laundry (an open opening since R-8) is outdoor air too.
    - S-06, S-07: V11's screens and canopy in its elevations (not checked); the idea takes V11's facade language, so these stay ties either way.
    - All window heights in `data/windows_idea.csv` are assumed by window type.
  ],
  [
    #text(10pt, weight: "bold", fill: accent)[7 · Seen on the way, outside the 55 findings (for group 6, R-11; not scored here)]
    #v(2pt)
    - *The men's majlis has one outside window:* W-G20. *R-11 (24 Dec 2026, owner): lengthened to 4.00 m (x 4.60–8.60): 4.40 m² of glass, ≥ 8 % of the clear floor and half of it openable (group 6, R-11: met).* S-3 found 2.86 m² = #calc.round(2.86 / 57.75 * 100, digits: 1) % of 57.75 m² on axes against the ≥ 8 % of SBC 1101 §303.1 (read in `studies/g5_environment.typ`); V11's majlis has three south windows.
    - *The kids' room has no outside wall.* *R-11 (24 Dec 2026, owner): an openable roof light 1.20 × 1.20 m (W-R01) in the roof above it: light and air met (group 6, R-11; a roof light under §303.1: #tv).* S-3: its only glass was a fixed internal panel onto the north gallery (W-F06), which is not an opening.
    - *`studies/site_plan.typ` still places V11's bins inside the idea's maid bath* (x 13.7–14.5, y 5.3–6.1): to move with the S-3 site plan.
    #v(4pt)
    #block(width: 100%, fill: rgb("#f3efe6"), inset: 6pt, radius: 2pt, text(9pt, lang: "ar", dir: rtl)[
      *الخلاصة (الصف R-12):* أُعيد تقييم مراجعة التصميم كاملةً على الفكرة بمعايير المراجعة نفسها: #C.n ملاحظة، ومعها #CV.n ملاحظات من مراجعة التحقق. \
      *النتيجة: #if overall == "V11" [الأفضل هو التصميم V11] else if overall == "idea" [الأفضل هي الفكرة] else [تعادل]:* يتقدّم التصميم V11 في #C.winners.v11 ملاحظات، وتتقدّم الفكرة في #C.winners.idea، وتتعادلان في #C.winners.tie. \
      حالة الفكرة: #C.idea.resolved محلولة، #C.idea.partly محلولة جزئياً، #C.idea.open مفتوحة. حالة التصميم V11: #C.v11.resolved محلولة، #C.v11.partly جزئياً، #C.v11.open مفتوحة. \
      أهم ما تتأخر فيه الفكرة: الليوان الشمالي المفتوح وممر الخدمة (Y-01، قرار المالك)، عرض الممر العلوي متر واحد (F-01)، ضوء المعيشة والطعام (G-02)، تخطيط الفناء وصرفه (Y-02، Y-04)، وغرفة الأطفال بلا نافذة خارجية (E-08). \
      أهم ما تتقدم فيه: ضوء الدرج (G-08)، مخرج العاملة المستقل (X-02)، شمس الشتاء على الليوان (Y-05)، ولا حمّام فوق المطبخ (V-10). \
      دراسة فقط: لم يُغيَّر شيء في التصميم، وكل إصلاح مذكور هو اقتراح للمالك.
    ])
  ],
)

// ---------- for the main thread: counts, winners, lists, the register row ----------
#let jn(a) = if a.len() == 0 { "none" } else { a.join(", ") }
#let idea-result = "S-3 (23 Dec 2026, docs/review/review_idea.typ): all " + str(C.n) + " findings of the design review re-scored on the idea with the review's own criteria: resolved " + str(C.idea.resolved) + " · partly " + str(C.idea.partly) + " · open " + str(C.idea.open) + " · not applicable " + str(C.idea.na) + " (V11 at V10.0: resolved " + str(C.v11.resolved) + " · partly " + str(C.v11.partly) + " · open " + str(C.v11.open) + "). The critical findings: Y-01 " + fs.find(f => f.id == "Y-01").idea + " (the north liwan and the service passage are outdoor air by the owner's decision), A-01 " + fs.find(f => f.id == "A-01").idea + ", S-03 " + fs.find(f => f.id == "S-03").idea + ". V11 better on " + jn(ids(fs, "V11")) + "; the idea better on " + jn(ids(fs, "idea")) + ". Open in the idea: " + jn(fs.filter(f => f.idea == "open").map(f => f.id)) + ". The V&V review's " + str(CV.n) + " critical / major findings: idea " + str(CV.winners.idea) + " (" + jn(ids(vv, "idea")) + ") · V11 " + str(CV.winners.v11) + " · tie " + str(CV.winners.tie) + ". Scored from the owner's S-3 roof / facade decisions (to reconcile with studies/g7_roof.typ): " + jn((fs + vv).filter(f => f.dep == "roof").map(f => f.id))
#let verdict = "CHECK (no finding scored as a code FAIL; the light of the dining, the men's majlis and the kids' room to verify in R-11; " + str(C.idea.partly + C.idea.open) + " of " + str(C.n) + " not resolved in the idea against " + str(C.v11.partly + C.v11.open) + " in V11); findings won by the status alone (resolved over partly over open): idea " + str(C.winners.idea) + " · V11 " + str(C.winners.v11) + " · tie " + str(C.winners.tie) + "; WINNER: " + overall
#metadata((
  counts: (v11: C.v11, idea: C.idea),
  winners: C.winners,
  by-severity: sevs.map(s => (s, counts(fs.filter(f => f.sev == s)))).to-dict(),
  v11-better: ids(fs, "V11"),
  idea-better: ids(fs, "idea"),
  leans: (v11: fs.filter(f => win(f) == "tie" and f.lean == "V11").map(f => f.id), idea: fs.filter(f => win(f) == "tie" and f.lean == "idea").map(f => f.id)),
  vv: (counts: (v11: CV.v11, idea: CV.idea), winners: CV.winners, v11-better: ids(vv, "V11"), idea-better: ids(vv, "idea")),
  both: (counts: (v11: CA.v11, idea: CA.idea), winners: CA.winners),
  depends-on-s3: (roof: (fs + vv).filter(f => f.dep == "roof").map(f => f.id), site: (fs + vv).filter(f => f.dep == "site").map(f => f.id)),
  fixes: (fs + vv).filter(f => win(f) == "V11").map(f => f.id),
  register-row: (idea_result: idea-result, verdict: verdict),
)) <review-idea>
