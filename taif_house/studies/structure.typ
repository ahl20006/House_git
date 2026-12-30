// structure.typ · Taif / Palm House · V11-idea (branch idea-ne-corner) · PRELIMINARY STRUCTURAL STUDY (architectural coordination, not a structural design) · compile THIS file
// R-5 (20 Dec 2026, the S-1 fix T-01): REDRAWN FOR THE IDEA: its own columns (the east wall x 14.3, the step), beams (B12 and B-X run on to the riwaq line x 4.25), slab bays, a roof page and the engineer's list. V11's
// elements on lines the idea no longer has are GONE (the colonnade C21–C23, the cut wall C31 / C32, B2, B3, B5, B6, B7, B20, B21, the projection's bay); V11's study is on the branch `work`. The stair page is unchanged (R-4b).
// Every size here is ASSUMED, to be calculated by the structural engineer. Beam depth = TOTAL depth including the slab (a 0.50 beam under a 0.20 slab drops 0.30). The room outlines come from ../data/rooms_gf.csv and
// ../data/rooms_ff.csv; the column grid, beams and slab types are this study's proposal. studies/g2_structure.typ reads the lists below and checks them (walls on walls, bearings, spans, soffits).
// Coordinates: the CSV frame (metres, x east, y south, origin = the building's north-west wall corner). Levels: GF ±0.00 · FF +3.60 · roof +7.20.
#import "@preview/cetz:0.4.2"
#set page(paper: "a4", flipped: true, margin: 10mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial"), size: 7.2pt)

// ---------- rooms (outlines only, from the CSVs) ----------
#let parse-pts(s) = s.split(";").map(t => t.trim()).filter(t => t != "").map(t => { let v = t.split(" ").filter(u => u != ""); (float(v.at(0)), float(v.at(1))) })
#let read(path) = csv(path, row-type: dictionary).filter(r => r.name != "" and not r.name.starts-with("#")).map(r => {
  let P = if r.pts.trim() != "" { parse-pts(r.pts) } else {
    let x = float(r.x); let y = float(r.y); let w = float(r.w); let d = float(r.d)
    ((x - w / 2, y - d / 2), (x + w / 2, y - d / 2), (x + w / 2, y + d / 2), (x - w / 2, y + d / 2)) }
  (name: r.name, P: P) })
#let GF = read("../data/rooms_gf.csv")
#let FF = read("../data/rooms_ff.csv")
#let outline = ((0, -1.0), (10.775, -1.0), (10.775, 4.3), (14.3, 4.3), (14.3, 24.25), (0, 24.25))   // R-1 (6 Dec 2026): the south wall y 24.25   // N-2: the step wall y 4.30   // N-1 (3 Dec 2026, idea-ne-corner): the idea's outline, the north wall at y −1.0 (was the V9 cut outline)
#let lvl = (gf: 0.0, ff: 3.6, roof: 7.2, slab: 0.2)

// ---------- the proposal: columns (all continuous footing → roof unless "to" says FF) ----------
// (id, x, y, line it sits in, size assumed, to, note)
#let columns = (
  ("C1", 0, -1.0, "west wall · north wall (N-1: y −1.0)", "0.25×0.60", "roof", "corner; lift shaft RC walls"),
  ("C2", 0, 4.7, "west wall", "0.25×0.60", "roof", "stair / lift wall (R-1, 6 Dec 2026: y 2.2 → 4.7 with the stair)"),
  ("C3", 0, 7.9, "west wall", "0.25×0.60", "roof", "in the family powder room's west wall (R-4b: the room y 6.9–9.9; R-3: y 6.9–10.4; R-2: the hospitality kitchen)"),
  ("C4", 0, 10.4, "west wall", "0.25×0.60", "roof", "R-4b (9 Dec 2026): in the OFFICE's west wall, 0.5 m south of the powder room / office wall (the wall moved to y 9.9 on both floors: off this column line, wall on wall); the hidden frame beam B13 to C11 · R-3: at the powder room / office wall y 10.4, under the FF suite bath / dressing wall; shaft RC box"),
  ("C5", 0, 14.4, "west wall", "0.25×0.60", "roof", "in the office's west wall (GF) and the suite bedroom's (FF); the hidden frame beam B14 to C12"),
  ("C6", 0, 19.25, "west wall", "0.25×0.60", "roof", "the guest passage's west wall · FF: the suite bedroom / free room wall y 19.25; carries B22"),
  ("C7", 0, 24.25, "west wall · south wall", "0.25×0.60", "roof", "corner"),
  ("C8", 2.75, -1.0, "riwaq line · north wall (N-1: y −1.0)", "0.25×0.50", "roof", "in the north wall beside the family entry"),
  ("C9", 2.75, 4.7, "riwaq line", "0.25×0.50", "roof", "stair / lift corner (R-1: y 2.2 → 4.7; the stair bay C8 → C9 stays 5.7 m)"),
  ("C10", 2.75, 7.9, "riwaq line", "0.25×0.50", "roof", "R-8: at the first floor it is at the linen store / suite bath corner: to be TURNED into the bath's north wall y 7.9 above the slab (0.50 along the wall), or it would stand 0.15 m proud in the bath (X34) · riwaq line, on the powder room's wall north of its opening (R-3) · FF landing"),
  ("C11", 2.75, 10.4, "riwaq line", "0.25×0.50", "roof", "R-8: at the first floor it is INSIDE the suite bath / dressing wall y 10.4 (the two rooms reach x 3.525 now): to be TURNED into that wall above the slab (X34) · riwaq line · R-4b: 0.5 m south of the powder room / office wall (now y 9.9), inside the office's east wall, between the powder room's opening and the office's door · R-3: at that wall on y 10.4 · FF shaft corner"),
  ("C12", 2.75, 14.4, "riwaq line", "0.25×0.50", "FF (stops under the first-floor slab)", "in the office's east wall; carries B10 and B14 · R-5 redraw (20 Dec 2026): it STOPS under the first-floor slab: on the first floor this point is INSIDE the suite bedroom (x 0–4.75 × y 12.9–19.25 since R-7); the roof there spans 4.25 m from the west wall to R3"),
  ("C13", 2.75, 19.25, "riwaq line · majlis north wall", "0.25×0.50", "roof", "men's majlis NW corner"),
  ("C14", 2.75, 24.25, "riwaq line · south wall", "0.25×0.50", "roof", "foyer / majlis corner"),
  ("C15", 4.25, -1.0, "courtyard line · north wall (N-1: y −1.0)", "0.25×0.50", "roof", "women's majlis NW corner"),
  ("C16", 4.25, 3.0, "courtyard line", "0.25×0.50", "roof", "in the women's majlis west wall (the riwaq line); B1's west end · FF: in the hall / kids' room wall; the roof beam R3 starts on it"),
  ("C17", 4.25, 6.5, "courtyard line", "0.25×0.50", "roof", "the riwaq line at the north liwan (the women's majlis wall is y 5.1 in the idea); B-Q's west end, B4's north end · FF: the hall / kids' room / north gallery corner"),
  ("C19", 4.25, 19.25, "courtyard line · majlis north wall", "0.25×0.50", "roof", "the back liwan's south-west corner · FF: the suite bedroom / free room / loggia / south court corner; carries B19"),
  ("C20", 4.25, 24.25, "courtyard line · south wall", "0.25×0.50", "roof", "in the south wall · FF: the free room / south court corner; carries B19 and the court's south frame R8"),
  ("C24", 8.95, -1.0, "east line · north wall (N-1: y −1.0)", "0.25×0.50", "roof", "women's majlis / air tower corner"),
  ("C25", 8.95, 3.0, "east line", "0.25×0.50", "roof", "in the solid laundry wall; carries beam B1"),
  ("C26", 8.95, 6.5, "east line", "0.25×0.50", "roof", "the south end of the laundry / malqaf chamber wall, the service passage's corner; B-Q's east end · FF: the malqaf shaft's south-west corner"),
  ("C28", 8.95, 19.25, "east line · majlis north wall", "0.25×0.50", "roof", "living / dining / majlis corner"),
  ("C29", 8.95, 24.25, "east line · south wall", "0.25×0.50", "roof", "in the south wall · FF: the gym / south court corner; carries B-U and the court's south frame R8"),
  ("C30", 10.775, -1.0, "north wall · the step's wall x 10.775 (N-1: y −1.0)", "0.25×0.60", "roof", "the north-east corner of the north wall (idea: the step; was the cut corner pier)"),
  ("C38", 10.775, 4.3, "the step (x 10.775 · y 4.3)", "0.25×0.60", "roof", "NEW (R-5 redraw, 20 Dec 2026): the step's inner corner, where the wall x 10.775 turns east on y 4.3: the laundry / service passage corner (GF) · the family WC / bath 1 wall (FF); B-O's east end, the step wall W4's west end"),
  ("C39", 14.3, 4.3, "the step · east wall (x 14.3)", "0.25×0.60", "roof", "NEW (R-5 redraw, 20 Dec 2026): the step's outer corner = the north end of the east wall: the maid bath's corner (GF) · bedroom 1's (FF); W4's east end"),
  ("C33", 14.3, 10.2, "east wall (x 14.3)", "0.25×0.60", "roof", "R-5 redraw (20 Dec 2026): MOVED to the idea's east wall x 14.3 (V11: x 13.311, y 10.45), where B-F meets it: in the kitchen's east wall (GF) · the bedroom 1 / bedroom 2 wall (FF)"),
  ("C34", 14.3, 15.0, "east wall (x 14.3)", "0.25×0.60", "roof", "R-5 redraw: MOVED to x 14.3 (V11: x 13.311, y 13.0): the kitchen / dining wall (GF) · the bedroom 2 / family living wall (FF)"),
  ("C35", 14.3, 19.25, "east wall (x 14.3) · majlis north wall", "0.25×0.60", "roof", "R-5 redraw: MOVED to x 14.3 (V11: x 13.311): the dining / men's majlis corner · FF: the family living / gym wall; B8's east end"),
  ("C36", 14.3, 24.25, "east wall (x 14.3) · south wall", "0.25×0.60", "roof", "R-5 redraw: MOVED to x 14.3 (V11: x 13.311): the south-east corner"),
  ("F-W1", 4.75, 7.9, "FIN (R-8) · joined to the riwaq wall x 4.25", "0.30×0.72 fin at the ground floor (R-10: the owner's figure, the engineer confirms) · a pilaster 0.30×0.195 proud of the first-floor wall to the roof · the column ≈ 0.25×0.30 inside the first-floor wall", "roof", "R-10 (23 Dec 2026, owner): 0.72 m out from the ground-floor wall face, proud to the roof · R-8 (22 Dec 2026, owner): a FIN COLUMN in reinforced concrete: 0.30 thick (y 7.75–8.05), 0.72 m out from the wall's face (x 4.35–5.07; R-8: 0.55, x 4.325–4.875): joined to the ground-floor riwaq wall x 4.25 with NO gap, R-10: its face stands 0.195 m PROUD of the first-floor wall's face and continues proud, the same section, to the roof (a pilaster on both floors, one straight face from the ground to the roof); the structural column runs on to the roof INSIDE the first-floor wall on x 4.75 as before. At the north liwan's edge: carries the edge beam B-H, B2′, and the roof beams R1 / R13"),
  ("F-W2", 4.75, 13.0, "FIN (R-8) · joined to the riwaq wall x 4.25", "0.30×0.72 fin at the ground floor (R-10: the owner's figure, the engineer confirms) · a pilaster 0.30×0.195 proud of the first-floor wall to the roof · the column ≈ 0.25×0.30 inside the first-floor wall", "roof", "R-10 (23 Dec 2026, owner): 0.72 m out from the ground-floor wall face, proud to the roof · R-8 (22 Dec 2026, owner): a FIN COLUMN in reinforced concrete: 0.30 thick (y 12.85–13.15), 0.72 m out from the wall's face (x 4.35–5.07; R-8: 0.55, x 4.325–4.875): joined to the ground-floor riwaq wall x 4.25 with NO gap, R-10: its face stands 0.195 m PROUD of the first-floor wall's face and continues proud, the same section, to the roof (a pilaster on both floors, one straight face from the ground to the roof); the structural column runs on to the roof INSIDE the first-floor wall on x 4.75 as before. At the courtyard / living glass wall: it REPLACES C18 (the root is C18's place); carries B-H, B-X's east end 0.10 m north of it, and the roof beams R2 / R13"),
  ("F-W3", 4.75, 16.65, "FIN (R-8) · joined to the riwaq wall x 4.25", "0.30×0.72 fin at the ground floor (R-10: the owner's figure, the engineer confirms) · a pilaster 0.30×0.195 proud of the first-floor wall to the roof · the column ≈ 0.25×0.30 inside the first-floor wall", "roof", "R-10 (23 Dec 2026, owner): 0.72 m out from the ground-floor wall face, proud to the roof · R-8 (22 Dec 2026, owner): a FIN COLUMN in reinforced concrete: 0.30 thick (y 16.50–16.80), 0.72 m out from the wall's face (x 4.35–5.07; R-8: 0.55, x 4.325–4.875): joined to the ground-floor riwaq wall x 4.25 with NO gap, R-10: its face stands 0.195 m PROUD of the first-floor wall's face and continues proud, the same section, to the roof (a pilaster on both floors, one straight face from the ground to the roof); the structural column runs on to the roof INSIDE the first-floor wall on x 4.75 as before. At the back liwan's edge: carries B-H, B3′, the flush band B-Y and the roof beam R13"),
  ("F-E1", 8.45, 7.9, "FIN (R-8) · joined to the kitchen / living wall x 8.95", "0.30×0.72 fin at the ground floor (R-10: the owner's figure, the engineer confirms) · a pilaster 0.30×0.195 proud of the first-floor wall to the roof · the column ≈ 0.25×0.30 inside the first-floor wall", "roof", "R-10 (23 Dec 2026, owner): 0.72 m out from the ground-floor wall face, proud to the roof · R-8 (22 Dec 2026, owner): a FIN COLUMN in reinforced concrete: 0.30 thick (y 7.75–8.05), 0.72 m out from the wall's face (x 8.13–8.85; R-8: 0.55, x 8.325–8.875): joined to the ground-floor kitchen / living wall x 8.95 with NO gap, R-10: its face stands 0.195 m PROUD of the first-floor wall's face and continues proud, the same section, to the roof (a pilaster on both floors, one straight face from the ground to the roof); the structural column runs on to the roof INSIDE the first-floor wall on x 8.45 as before. At the north liwan's edge: carries the edge beam B-J, B2′, and the roof beams R1 / R14"),
  ("F-E2", 8.45, 13.0, "FIN (R-8) · joined to the kitchen / living wall x 8.95", "0.30×0.72 fin at the ground floor (R-10: the owner's figure, the engineer confirms) · a pilaster 0.30×0.195 proud of the first-floor wall to the roof · the column ≈ 0.25×0.30 inside the first-floor wall", "roof", "R-10 (23 Dec 2026, owner): 0.72 m out from the ground-floor wall face, proud to the roof · R-8 (22 Dec 2026, owner): a FIN COLUMN in reinforced concrete: 0.30 thick (y 12.85–13.15), 0.72 m out from the wall's face (x 8.13–8.85; R-8: 0.55, x 8.325–8.875): joined to the ground-floor kitchen / living wall x 8.95 with NO gap, R-10: its face stands 0.195 m PROUD of the first-floor wall's face and continues proud, the same section, to the roof (a pilaster on both floors, one straight face from the ground to the roof); the structural column runs on to the roof INSIDE the first-floor wall on x 8.45 as before. At the courtyard / living glass wall: it REPLACES C27; carries B-J and the roof beams R2 / R14"),
  ("F-E3", 8.45, 16.65, "FIN (R-8) · joined to the kitchen / living wall x 8.95", "0.30×0.72 fin at the ground floor (R-10: the owner's figure, the engineer confirms) · a pilaster 0.30×0.195 proud of the first-floor wall to the roof · the column ≈ 0.25×0.30 inside the first-floor wall", "roof", "R-10 (23 Dec 2026, owner): 0.72 m out from the ground-floor wall face, proud to the roof · R-8 (22 Dec 2026, owner): a FIN COLUMN in reinforced concrete: 0.30 thick (y 16.50–16.80), 0.72 m out from the wall's face (x 8.13–8.85; R-8: 0.55, x 8.325–8.875): joined to the ground-floor kitchen / living wall x 8.95 with NO gap, R-10: its face stands 0.195 m PROUD of the first-floor wall's face and continues proud, the same section, to the roof (a pilaster on both floors, one straight face from the ground to the roof); the structural column runs on to the roof INSIDE the first-floor wall on x 8.45 as before. At the back liwan's edge = the south jamb of the dining's opening: it REPLACES C37 (0.30 thick where C37 was 0.25); carries B-J, B3′, the lintel B-M, the flush band B-V and the roof beam R14"),
  ("C40", 4.75, 19.25, "the back liwan's south wall = the men's majlis north wall (y 19.25)", "0.25×0.30 inside the wall", "roof", "R-11 (24 Dec 2026, owner): the free room's east wall and B19 are back on x 4.25 (C19 – C20): C40 keeps B-Y and the SOUTH END of the roof beam R13 (it stops here now); at the first floor it is the loggia's south-west corner, in the 0.50 m wall piece on y 19.25 · R-8 (22 Dec 2026, owner: \"at y 19.25 put the column inside that wall if needed\"): NEEDED: without it the roof beam R13 would span 7.60 m from the fin at y 16.65 to the south wall; inside the solid wall y 19.25 (no fin), 0.50 m east of C19; at the first floor in the loggia / south court corner of the suite bedroom's and the free room's east wall; carries B-Y, B19 and R13"),
  ("C41", 8.45, 19.25, "the back liwan's south wall = the men's majlis north wall (y 19.25)", "0.25×0.30 inside the wall", "roof", "R-11 (24 Dec 2026, owner): the mirror of C40: B-U is back on x 8.95 (C28 – C29); C41 keeps B-V and the south end of R14 · R-8: the mirror of C40, 0.50 m west of C28: carries B-V, B-U and R14"),
)
// R-11 (24 Dec 2026, owner): EXTRA COLUMNS, all hidden inside the walls, none in a room's floor. (1) a column at every wall junction (L and T) of both floors that had none: continuous footing → roof where the walls stack and no opening is in the way; ground floor only (it stops under the first-floor slab) where a room's floor or a window is above; a TIE COLUMN on a beam (first floor → roof) where the junction has no wall below. (2) the men's majlis: a column in the middle of its west, north (under the gym), south (under the gym) and east walls. Every size is ASSUMED: as thick as its wall (0.20 inner, 0.25 outer), 0.40 long (0.50 the majlis ones and the core's wing): ENGINEER TO CONFIRM. box = the column's footprint in plan (x0, y0, x1, y1), checked against every door and window in studies/r8_fins.typ.
#let col-floors = (roof: "GF → roof", gf: "GF → first-floor slab", ff: "FF → roof (tie column on a beam)")
#let added = (
  (id: "J1", x: 4.25, y: 2.3, box: (4.15, 2.1, 4.35, 2.5), size: "0.20×0.40", floors: "GF → roof", group: "junction", line: "x 4.25 (the women's majlis west wall) · FF: the hall / kids' room wall, bedroom 3's south wall meets it", note: "0.70 m north of C16: the engineer may merge the two; clear of the women's majlis door (y 0.6–1.6)"),
  (id: "J2", x: 8.95, y: 2.3, box: (8.85, 2.1, 9.05, 2.5), size: "0.20×0.40", floors: "GF → roof", group: "junction", line: "x 8.95 (the laundry wall, W3) · FF: bath 3 / the family WC wall meets it", note: "inside the wall proposed as RC (W3): a thickened end if the engineer keeps it RC; B-W's and B-T's ends on it; 0.70 m from C25"),
  (id: "J3", x: 10.775, y: 2.3, box: (10.65, 2.1, 10.9, 2.5), size: "0.25×0.40", floors: "GF → roof", group: "junction", line: "x 10.775 (the step's outer wall) · FF: the bath 3 / family WC wall meets it", note: "B-T's east end on it"),
  (id: "J4", x: 8.95, y: 4.3, box: (8.85, 4, 9.05, 4.4), size: "0.20×0.40", floors: "GF → roof", group: "junction", line: "x 8.95 (W3), north of the y 4.30 line · FF: the family WC's south-west corner (four walls meet)", note: "y 4.00–4.40: clear of room 3's door (x ≤ 8.85), the WC door (x ≥ 9.10) and the basin area's opening (y ≥ 4.40); B-O crosses on it"),
  (id: "J5", x: 12.2, y: 4.3, box: (12, 4.175, 12.4, 4.425), size: "0.25×0.40", floors: "GF → roof", group: "junction", line: "the step wall y 4.3 (W4) · FF: bath 1's east wall meets it", note: "x 12.00–12.40: 0.05 m east of the service door (x 10.95–11.95); B-S's north end on it"),
  (id: "J6", x: 12.875, y: 4.3, box: (12.675, 4.175, 13.075, 4.425), size: "0.25×0.40", floors: "GF → roof", group: "junction", line: "the step wall y 4.3 (W4) · GF: the maid bath's west wall meets it", note: "0.675 m from J5: the engineer may merge the two"),
  (id: "J7", x: 4.25, y: 5.1, box: (4.15, 4.9, 4.35, 5.3), size: "0.20×0.40", floors: "GF → roof", group: "junction", line: "x 4.25 · GF: the women's majlis south wall (y 5.1) meets the riwaq line", note: "clear of the majlis glass (x ≥ 4.60); 1.40 m north of C17"),
  (id: "J8", x: 8.95, y: 5.5, box: (8.85, 5.4, 9.25, 5.6), size: "0.20×0.40", floors: "GF → roof", group: "junction", line: "y 5.5, the malqaf chamber's / shaft's north wall, at x 8.95 · it also serves the junction (8.95, 5.1) 0.40 m north (the women's majlis south wall), in the same wall W3", note: "x 8.85–9.25: clear of the chamber's outlet (y ≥ 5.60), its door (x ≥ 9.75) and the first-floor basin opening (y ≤ 5.40); B-C's west end on it"),
  (id: "J9", x: 9.65, y: 6.5, box: (9.45, 6.4, 9.85, 6.6), size: "0.20×0.40", floors: "GF → roof", group: "junction", line: "y 6.5 (the chamber's south wall) · FF: bedroom 1's west wall (x 9.65) meets the gallery wall", note: "B-G's north end on it; 0.70 m from C26: the engineer may merge the two"),
  (id: "J10", x: 10.35, y: 6.5, box: (10.15, 6.4, 10.55, 6.6), size: "0.20×0.40", floors: "GF → roof", group: "junction", line: "y 6.5 · FF: the malqaf shaft's south-east corner, bath 1's west wall meets it", note: "B-E's south end on it; 0.70 m from J9"),
  (id: "J11", x: 2.75, y: 6.9, box: (2.35, 6.8, 2.85, 7), size: "0.20×0.50", floors: "GF → roof", group: "core", line: "y 6.9, x 2.25–2.75: the lift core's south wall run on to the riwaq line (the powder room's / the linen store's north-east corner)", note: "cast with the RC core as a 0.50 m wing; clear of the linen store's door (x 2.75, y ≥ 7.00)"),
  (id: "J12", x: 14.3, y: 9.3, box: (14.175, 9.1, 14.425, 9.5), size: "0.25×0.40", floors: "GF → roof", group: "junction", line: "the east wall x 14.3 · GF: the maid room's south wall (y 9.3) meets it", note: "y 9.10–9.50: 0.06 m south of the maid's escape window (to y 9.04); 0.90 m north of C33: the engineer may merge the two"),
  (id: "J13", x: 0, y: 9.9, box: (-0.125, 9.7, 0.125, 10.1), size: "0.25×0.40", floors: "GF → roof", group: "junction", line: "the west wall x 0 · GF: the powder room / office wall (y 9.9) meets it", note: "0.50 m north of C4: the engineer may merge the two (C4 moved to the junction)"),
  (id: "J14", x: 0, y: 12.9, box: (-0.125, 12.7, 0.125, 13.1), size: "0.25×0.40", floors: "GF → roof", group: "junction", line: "the west wall x 0 · FF: the suite dressing / bedroom wall (y 12.9) meets it", note: "B-X's west end on it; 0.30 m south of the office's window (to y 12.4)"),
  (id: "J15", x: 9.65, y: 15, box: (9.55, 14.9, 9.95, 15.1), size: "0.20×0.40", floors: "GF → roof", group: "junction", line: "y 15.0 (the kitchen / dining wall) · FF: bedroom 2's south-west corner", note: "x 9.55–9.95; B-G's south end on it"),
  (id: "J16", x: 0, y: 16.6, box: (-0.125, 16.4, 0.125, 16.8), size: "0.25×0.40", floors: "GF → roof", group: "junction", line: "the west wall x 0 · GF: the office / serving passage wall (y 16.6) meets it", note: "0.20 m from the windows either side (GF to y 16.2, FF from y 17.0)"),
  (id: "J17", x: 0, y: 18.3, box: (-0.125, 18.1, 0.125, 18.5), size: "0.25×0.40", floors: "GF → roof", group: "junction", line: "the west wall x 0, immediately south of the y 18.0 junction · GF: the serving / guest passage wall meets it", note: "y 18.10–18.50 (moved 0.20 m south along the wall by the clash check): it starts at the south face of the wall y 18.0, so serving door 2 (drawn from x 0.10) is not touched; 0.30 m south of the suite bedroom's escape window (to y 17.8)"),
  (id: "J18", x: 10.775, y: 5.5, box: (10.675, 5.4, 10.875, 5.8), size: "0.20×0.40", floors: "GF → first-floor slab", group: "junction", line: "x 10.775, the chamber's east wall, south of its north wall y 5.5", note: "y 5.40–5.80: clear of the laundry's opening (to y 5.375); bath 1's floor is above: it stops under the slab; B-C's east end on it"),
  (id: "J19", x: 11.975, y: 6, box: (11.875, 5.9, 12.275, 6.1), size: "0.20×0.40", floors: "GF → first-floor slab", group: "junction", line: "the maid room's north-west corner (y 6.0)", note: "x 11.875–12.275: clear of her door (x 11.975, y ≥ 6.20); bedroom 1 is above"),
  (id: "J20", x: 12.875, y: 6, box: (12.675, 5.9, 13.075, 6.1), size: "0.20×0.40", floors: "GF → first-floor slab", group: "junction", line: "y 6.0: the maid bath's west wall meets the maid room's north wall", note: "clear of the bath's door (x ≥ 13.20); 0.90 m from J19"),
  (id: "J21", x: 14.3, y: 6, box: (14.175, 5.8, 14.425, 6.2), size: "0.25×0.40", floors: "GF → first-floor slab", group: "junction", line: "the east wall x 14.3 · GF: the maid bath / maid room wall (y 6.0) meets it", note: "it STOPS under the first-floor slab: bedroom 1's escape window (y 5.2–6.8) is above"),
  (id: "J22", x: 10.775, y: 6.5, box: (10.675, 6.2, 10.875, 6.6), size: "0.20×0.40", floors: "GF → first-floor slab", group: "junction", line: "x 10.775, the chamber's south-east corner", note: "y 6.20–6.60; B-R's west end on it; bath 1's south wall (y 6.5) runs across above: it stops under the slab; 0.425 m from J10"),
  (id: "J23", x: 11.975, y: 7.9, box: (11.875, 7.7, 12.075, 8.1), size: "0.20×0.40", floors: "GF → first-floor slab", group: "junction", line: "x 11.975: the kitchen's north wall (y 7.9) meets the maid room's west wall", note: "clear of her door (to y 7.10); bedroom 1 is above"),
  (id: "J24", x: 11.975, y: 9.3, box: (11.875, 9, 12.075, 9.4), size: "0.20×0.40", floors: "GF → first-floor slab", group: "junction", line: "the maid room's south-west corner (the kitchen's notch)", note: "y 9.00–9.40; bedroom 1 is above"),
  (id: "J25", x: 2.75, y: 9.9, box: (2.65, 9.7, 2.85, 10.1), size: "0.20×0.40", floors: "GF → first-floor slab", group: "junction", line: "the riwaq line x 2.75: the powder room / office wall (y 9.9) meets it", note: "y 9.70–10.10: 0.05 m south of the powder room's opening (to y 9.65); the suite bath is above; 0.50 m north of C11: the engineer may merge the two"),
  (id: "J26", x: 8.95, y: 15, box: (8.85, 14.6, 9.05, 15.0), size: "0.20×0.40", floors: "GF → first-floor slab", group: "junction", line: "x 8.95: the kitchen's south-west corner, the north jamb of the dining's opening", note: "y 14.60–15.00 (moved 0.10 m north along the wall by the clash check): it ends on the axis y 15.0, where the dining's opening is drawn from (1.65 on axes: not cut); B-M's north end on it; the family living is above"),
  (id: "J27", x: 2.75, y: 16.6, box: (2.45, 16.5, 2.85, 16.7), size: "0.20×0.40", floors: "GF → first-floor slab", group: "junction", line: "y 16.6 at the riwaq line: the office / serving passage wall", note: "x 2.45–2.85: turned into the y 16.6 wall, clear of door 1 (x 2.75, y ≥ 16.75) and the office's guest door (x ≤ 1.20); the suite bedroom is above"),
  (id: "J28", x: 1.5, y: 18, box: (1.3, 17.9, 1.7, 18.1), size: "0.20×0.40", floors: "GF → first-floor slab", group: "junction", line: "y 18.0: the guest passage's east wall (x 1.5) meets it", note: "clear of door 2 (x ≤ 1.15); the suite bedroom is above"),
  (id: "J29", x: 2.75, y: 18, box: (2.55, 17.9, 2.95, 18.1), size: "0.20×0.40", floors: "GF → first-floor slab", group: "junction", line: "y 18.0 at the riwaq line x 2.75 (the guest WC's north wall)", note: "clear of door 1 (to y 17.75)"),
  (id: "J30", x: 4.25, y: 18, box: (4.15, 17.8, 4.35, 18.2), size: "0.20×0.40", floors: "GF → first-floor slab", group: "junction", line: "x 4.25: the riwaq's south end, the guest WC's north-east corner on the back liwan's west wall", note: "1.25 m north of C19; it props B4's last bay"),
  (id: "J31", x: 1.5, y: 19.25, box: (1.4, 18.95, 1.6, 19.35), size: "0.20×0.40", floors: "GF → first-floor slab", group: "junction", line: "x 1.5, the guest passage's east wall, at the y 19.25 line", note: "y 18.95–19.35: clear of the guest WC's door (x ≥ 1.65); the suite bedroom / free room wall runs across above; under B22"),
  (id: "J32", x: 1.5, y: 21.4, box: (1.4, 21.3, 1.8, 21.5), size: "0.20×0.40", floors: "GF → first-floor slab", group: "junction", line: "y 21.4: the basins room's south-west corner", note: "x 1.40–1.80: clear of the basins' opening (to y 21.30) and of the passage's opening onto the foyer (x ≤ 1.40); the free room is above"),
  (id: "M-W", x: 2.75, y: 21.4, box: (2.65, 21.15, 2.85, 21.65), size: "0.20×0.50", floors: "GF → first-floor slab", group: "majlis", line: "the men's majlis WEST wall x 2.75, at the foyer / basins wall (y 21.4): the wall's middle (2.15 + 2.85 m)", note: "y 21.15–21.65: clear of the majlis opening (y 22.15–23.95); the free room's floor is above: it stops under the slab"),
  (id: "M-N", x: 11.625, y: 19.25, box: (11.375, 19.15, 11.875, 19.35), size: "0.20×0.50", floors: "GF → first-floor slab", group: "majlis", line: "the men's majlis NORTH wall y 19.25, the middle of the bay C28 – C35, under the gym's north wall", note: "it halves B8's 5.35 m bay (2.675 + 2.675); no ground-floor door in this wall; it stops under the slab: the gym's glazed panel (x 11.0–13.0) is above"),
  (id: "M-S", x: 11.625, y: 24.25, box: (11.375, 24.125, 11.875, 24.375), size: "0.25×0.50", floors: "GF → first-floor slab", group: "majlis", line: "the men's majlis SOUTH wall y 24.25, the middle of the bay C29 – C36, under the gym's south wall", note: "it halves B9's 5.35 m bay; it stops under the slab: the gym's south window (x 10.0–13.0) is above; the bay C20 – C29 is left free for the high window (x 4.60–8.60)"),
  (id: "M-E", x: 14.3, y: 21.75, box: (14.175, 21.5, 14.425, 22), size: "0.25×0.50", floors: "GF → first-floor slab", group: "majlis", line: "the men's majlis EAST wall x 14.3, its middle, under the gym's east wall", note: "it halves the east wall's 5.0 m bay at the first floor; no ground-floor opening in this wall; it stops under the slab: the gym's east window (y 20.5–22.5) is above"),
  (id: "P1", x: 2.75, y: 2.3, box: (2.65, 2.1, 2.85, 2.5), size: "0.20×0.40", floors: "FF → roof (tie column on a beam)", group: "junction", line: "FF: bedroom 3's south wall (y 2.3) meets the stair's east wall x 2.75", note: "on B10 where B-W ends; no ground column: the stair's side is open to the lobby below (x 2.75, y 0.375–4.6)"),
  (id: "P2", x: 7.75, y: 2.3, box: (7.65, 2.2, 7.85, 2.6), size: "0.20×0.40", floors: "FF → roof (tie column on a beam)", group: "junction", line: "FF: the kids' room's north-east corner", note: "on B-W where B-P starts (over the women's majlis: no wall below)"),
  (id: "P3", x: 7.75, y: 4.3, box: (7.65, 4, 7.85, 4.4), size: "0.20×0.40", floors: "FF → roof (tie column on a beam)", group: "junction", line: "FF: the kids' room's east wall meets the step line y 4.30", note: "y 4.00–4.40: clear of the kids' door (y ≥ 4.45) and room 3's door (x ≥ 7.85); on B-P where B-O crosses"),
  (id: "P4", x: 10.35, y: 4.3, box: (10.15, 4.2, 10.55, 4.4), size: "0.20×0.40", floors: "FF → roof (tie column on a beam)", group: "junction", line: "FF: bath 1's north-west corner on the y 4.30 line", note: "on B-O where B-E starts (over the laundry)"),
  (id: "P5", x: 10.35, y: 5.5, box: (10.25, 5.3, 10.45, 5.7), size: "0.20×0.40", floors: "FF → roof (tie column on a beam)", group: "junction", line: "FF: the malqaf shaft's north-east corner", note: "on B-E where B-C ends; no ground column: the chamber's door (x 9.75–10.55) is below"),
  (id: "P6", x: 7.75, y: 6.5, box: (7.65, 6.2, 7.85, 6.6), size: "0.20×0.40", floors: "FF → roof (tie column on a beam)", group: "junction", line: "FF: the kids' room's south-east corner", note: "on B-Q where B-P ends (over the north liwan)"),
  (id: "P7", x: 12.2, y: 6.5, box: (11.9, 6.4, 12.3, 6.6), size: "0.20×0.40", floors: "FF → roof (tie column on a beam)", group: "junction", line: "FF: bath 1's south-east corner", note: "on B-R where B-S ends (over the maid room)"),
  (id: "P8", x: 3.525, y: 7.9, box: (3.425, 7.8, 3.625, 8.2), size: "0.20×0.40", floors: "FF → roof (tie column on a beam)", group: "junction", line: "FF: the suite bath's north-east corner", note: "y 7.80–8.20: clear of the suite door (x ≥ 3.625); on B12 where B-Z starts (over the riwaq)"),
  (id: "P9", x: 9.65, y: 7.9, box: (9.55, 7.8, 9.75, 8.2), size: "0.20×0.40", floors: "FF → roof (tie column on a beam)", group: "junction", line: "FF: bedroom 1's west wall meets the gallery line y 7.9", note: "on B-G; no ground column: the kitchen's door (x 9.05–10.05) is below"),
  (id: "P10", x: 9.65, y: 10.2, box: (9.55, 10, 9.75, 10.4), size: "0.20×0.40", floors: "FF → roof (tie column on a beam)", group: "junction", line: "FF: the bedroom 1 / bedroom 2 wall meets their west wall x 9.65", note: "on B-G where B-F crosses (over the kitchen)"),
  (id: "P11", x: 3.525, y: 10.4, box: (3.425, 10.2, 3.625, 10.6), size: "0.20×0.40", floors: "FF → roof (tie column on a beam)", group: "junction", line: "FF: the suite bath / dressing wall meets their east wall x 3.525", note: "on B-Z where B13 ends (over the riwaq)"),
  (id: "P12", x: 3.525, y: 12.9, box: (3.425, 12.6, 3.625, 13), size: "0.20×0.40", floors: "FF → roof (tie column on a beam)", group: "junction", line: "FF: the suite dressing's south-east corner", note: "y 12.60–13.00: clear of the suite bedroom's door (x ≥ 3.625) and the dressing's opening (to y 12.10); on B-X where B-Z ends"),
)
#assert(added.map(a => a.id).dedup().len() == added.len() and added.all(a => a.floors in col-floors.values()), message: "ERROR: the added columns' list (R-11) is not consistent.")
// the junctions that get NO column of their own, and why (R-11)
#let no-column = (
  ((2.25, 4.7), "the lift core's north-east corner: inside the RC core"), ((0, 6.9), "the lift core's south-west corner: inside the RC core"), ((2.25, 6.9), "the lift core's south-east corner: inside the RC core (J11 is its wing to x 2.75)"),
  ((8.95, 5.1), "the women's majlis south-east corner: served by J8, 0.40 m south in the same wall (W3)"),
  ((4.25, 7.9), "first floor: the suite door (x 3.625–4.625) and the hall's opening onto the gallery (to y 7.8) leave no wall there; the fin column F-W1 is 0.50 m east and the fin's root is below"),
  ((4.75, 12.9), "first floor: inside the fin column F-W2 (y 12.85–13.15)"),
  ((0, 21.4), "ground floor: no junction: the guest passage opens onto the foyer (x 0.1–1.4) and the guest double door starts at y 21.5"),
)
// the ground-start ones join the columns list (so every check below and in studies/g2_structure.typ reads them); the tie columns are a list of their own
#let columns = columns + added.filter(a => a.floors != col-floors.ff).map(a => (a.id, a.x, a.y, a.line, a.size + " · engineer to confirm", if a.floors == col-floors.roof { "roof" } else { "FF (stops under the first-floor slab)" }, "R-11 (24 Dec 2026, owner): " + a.note))
#let planted = added.filter(a => a.floors == col-floors.ff)
#let added-box(id) = { let a = added.find(a => a.id == id); if a == none { none } else { a.box } }
// R-11 (24 Dec 2026, owner): the LIFT SHAFT is a reinforced-concrete CORE (shear walls) from the foundation (the pit) to the roof: four walls on the shaft's lines, as thick as the walls drawn now (0.25 on the west wall line x 0, 0.20 on y 4.7, y 6.9 and x 2.25), so the shaft's inside clear size does not change; the door opening on x 2.25 (y 5.3–6.3) on both floors; its south wall runs on 0.50 m to x 2.75 (J11).
#let core = (box: (0, 4.7, 2.25, 6.9), t: 0.20, t-west: 0.25, clear: (2.25 - 0.125 - 0.10, 6.9 - 4.7 - 0.20), door: ((2.25, 5.3), (2.25, 6.3)), wing: ((2.25, 6.9), (2.75, 6.9)), from: "the foundation (the lift pit's raft)", to: "the roof slab (the lift's head above it: the supplier)")
// RC walls (stiff boxes): (name, polygon) · V11's west shaft W2 is not in the idea's plans (no shaft room in the CSVs): not proposed
#let rc-walls = (
  ("W1 the LIFT CORE (R-11: RC shear walls, foundation → roof; R-1: beside the stair, y 4.7–6.9)", ((0, 4.7), (2.25, 4.7), (2.25, 6.9), (0, 6.9))),
  ("W3 laundry wall x 8.95", ((8.95, -1.0), (8.95, 6.5))),
  ("W4 the step wall (idea, N-2: y 4.3)", ((10.775, 4.3), (14.3, 4.3))),
)

// R-12 (24 Dec 2026, owner): RC SHEAR WALLS IN THE SOUTH HALF (until now every stiff RC wall stood north of y 7.9). Each one is a SOLID wall stretch with no door, window
// or opening on any floor it passes (asserted in studies/r8_fins.typ against every door and window; on a wall line of each floor: studies/g2_structure.typ), as thick
// as the wall drawn (none shows in a room), continuous from the foundation to the highest floor that wall reaches. No opening was cut or moved. All ASSUMED: engineer to confirm.
// dir: "x" = the wall runs east–west (it resists east–west forces), "y" = north–south. to: "roof" | "ff" (it stops under the first-floor slab: no solid wall above it)
#let sw-floors = (roof: "foundation → roof", ff: "foundation → first-floor slab")
// R-16 (30 Dec 2026): the owner's item 6 (the kitchen's south wall from y 15.0 to y 14.0) is NOT applied: the y 15.0 line carries J15 (GF → roof, B-G's south end on it), the first-floor wall bedroom 2 / family living and SW4 (foundation → roof); a wall on y 14.0 would leave J15 and SW4 standing in the dining (no column off a wall line: the assert on col-off-gf) or need a transfer beam and a shear wall that stops at the first floor: the engineer's and the owner's decision, reported
#let shear-walls = (
  (id: "SW1", a: (2.75, 19.25), b: (4.25, 19.25), t: 0.20, to: "roof", line: "y 19.25 · the men's majlis north wall (the guest WC's south wall) · FF: the suite bedroom / free room wall", note: "between C13 and C19 (C40 0.50 m east)"),
  (id: "SW2", a: (4.25, 19.25), b: (8.95, 19.25), t: 0.20, to: "ff", line: "y 19.25 · the men's majlis north wall = the back liwan's south wall", note: "between C19 and C28 (C40 / C41 inside it); above it the loggia's open side and the south court: it stops under the first-floor slab"),
  (id: "SW3", a: (8.95, 19.25), b: (11.0, 19.25), t: 0.20, to: "roof", line: "y 19.25 · the men's majlis north wall (the dining's south wall) · FF: the family living / gym wall", note: "from C28 to the jamb of the first-floor window (x 11.0–13.0): the wall's end is its own boundary element"),
  (id: "SW4", a: (9.65, 15.0), b: (12.95, 15.0), t: 0.20, to: "roof", line: "y 15.0 · the kitchen / dining wall · FF: the bedroom 2 / family living wall", note: "from J15 to the jamb of the kitchen ↔ dining door (x 12.95)"),
  (id: "SW5", a: (14.3, 14.4), b: (14.3, 16.9), t: 0.25, to: "roof", line: "x 14.3 · the east outer wall: the dining's east wall · FF: bedroom 2 / the family living", note: "between the window jambs y 14.4 and y 16.9; C34 (y 15.0) inside it"),
  (id: "SW6", a: (14.3, 19.25), b: (14.3, 24.25), t: 0.25, to: "ff", line: "x 14.3 · the east outer wall: the men's majlis east end wall", note: "C35 – M-E – C36; above it the gym's east window (y 20.5–22.5): it stops under the first-floor slab"),
  (id: "SW7", a: (0, 17.8), b: (0, 20.0), t: 0.25, to: "roof", line: "x 0 · the west outer wall: the guest passage · FF: the suite bedroom / free room", note: "between the window jambs y 17.8 and y 20.0; J17 and C6 inside it"),
  (id: "SW8", a: (2.75, 19.25), b: (2.75, 22.15), t: 0.20, to: "ff", line: "x 2.75 · the men's majlis west end wall (the guest basins / foyer side)", note: "from C13 to the jamb of the foyer → majlis opening (y 22.15); M-W inside it; nothing on x 2.75 above it"),
)
#let sw-dir(w) = if calc.abs(w.a.at(0) - w.b.at(0)) < 1e-6 { "y" } else { "x" }
#let sw-len(w) = calc.sqrt(calc.pow(w.a.at(0) - w.b.at(0), 2) + calc.pow(w.a.at(1) - w.b.at(1), 2))
#let sw-total(dir, to: none) = shear-walls.filter(w => sw-dir(w) == dir and (to == none or w.to == to)).map(sw-len).sum(default: 0)
// R-12 (owner): the column pairs closer than 1.0 m (at least one of the two an ADDED column; columns from the ground only): NOT merged, listed for the engineer ("engineer may merge")
#let close-pairs = { let out = (); let C = columns.filter(c => not c.at(0).starts-with("F-")); for (i, a) in C.enumerate() { for b in C.slice(i + 1) { let d = calc.sqrt(calc.pow(a.at(1) - b.at(1), 2) + calc.pow(a.at(2) - b.at(2), 2)); if d < 1.0 - 1e-4 and (added.any(x => x.id == a.at(0)) or added.any(x => x.id == b.at(0))) { out.push((a.at(0), b.at(0), d)) } } }; out }
#let col-of(id) = columns.find(c => c.at(0) == id)

// ---------- beams: (id, a, b, spans, size assumed, kind, carries / note) · kind: drop · hidden · upturned · edge · trimmer ----------
#let beams-ff = (
  ("B-C", (8.95, 5.5), (10.775, 5.5), "1.83", "0.25×0.45 drop", "drop", "idea-ne-corner (draft): R-2: B-B (y 3.975) is gone (B-O on y 4.30 instead) · carries the FF wall: FF-15 (3 Dec 2026): the family WC's south wall = the malqaf shaft's north wall; on the GF laundry wall x 8.95 and the chamber's east wall x 10.775; no cantilever any more; it props B-E at x 10.35"),
  ("B-E", (10.35, 4.3), (10.35, 6.5), "1.20 + 1.00 (2.20, propped by B-C at y 5.5)", "0.25×0.45 drop", "drop", "idea-ne-corner (draft) R-2 (6 Dec 2026): from the step-line beam B-O on y 4.30 (was y 3.975) · FF-21 (3 Dec 2026): the x 10.35 line: the family WC / bath 1 wall and the malqaf shaft's east wall; on the GF step wall y 3.975 and the malqaf chamber's south wall y 6.5 (bedroom 1's door wall moved to x 10.15: B-G)"),
  ("B-F", (8.95, 10.2), (14.3, 10.2), "0.70 + 4.65 (5.35, over B-G)", "0.30×0.60 drop", "drop", "R-7 (22 Dec 2026): B-G crosses it at x 9.65 now (spans 0.70 + 4.65, were 1.20 + 4.15); the bedroom 1 / 2 wall on it from x 9.65 · idea-ne-corner (draft) FF-19 (3 Dec 2026): the bedroom 1 / bedroom 2 wall (y 10.2, the balance line) across the GF kitchen ceiling; on the GF courtyard wall x 8.95 and the east wall x 14.3; it props B-G at y 10.2 (B-H and B-K removed with bath 2)"),
  ("B-G", (9.65, 6.5), (9.65, 15.0), "1.40 + 2.30 + 4.80 (8.50, on the kitchen's north wall y 7.9 and propped by B-F at y 10.2)", "0.30×0.60 drop", "drop", "R-7 (22 Dec 2026, owner): MOVED 0.50 m WEST to x 9.65 with bedroom 1's and bedroom 2's west wall (= the east gallery's east wall); the same supports (the malqaf chamber's south wall y 6.5, the kitchen's north wall y 7.9, B-F, the kitchen / dining wall y 15.0) and the same section; 0.70 m from the kitchen's west wall · before: x 10.15 · idea-ne-corner (draft) FF-12 … FF-21: the x 10.15 line: bedroom 1's straight west wall (its door wall, FF-21) and the east gallery's wet wall across the GF kitchen ceiling; on the GF malqaf chamber's south wall (10.15, 6.5), the kitchen's north wall y 7.9 and the kitchen / dining wall y 15.0, and on B-F"),
  ("B-M", (8.95, 15.0), (8.95, 16.65), "1.65", "0.25×0.40 lintel", "drop", "R-8: its south end on the root of the fin F-E3 (C37 is replaced by the fin); nothing cantilevers behind it any more: only the dining opening's lintel · R-7 (22 Dec 2026): NO first-floor wall on it any more (the family living's west wall moved to x 8.45, on the cantilever K-E): it stays as the lintel of the dining's opening and the BACK SUPPORT of the 0.50 cantilever · idea-ne-corner (draft): carries the FF wall: FF-12: the family living's west wall over the GF dining ↔ double-height opening (y 15–16.65); on the GF wall at its north end and (R-1) on the column C37 at its south end; R-4b: unchanged (the dining's opening y 15–16.65 stays, ≈ 1.40 clear)"),
  ("B-N", (4.75, 13.0), (8.45, 13.0), "3.70", "UPSTAND 0.25×0.43 (ASSUMED): soffit +3.32 = the lower glazing's head, top +3.75 = the tall windows' sill (in the wall)", "upturned", "R-16 (30 Dec 2026, owner): its courtyard face clad with a BLACK glass / black metal spandrel panel (a cladding: no structural change); the glazing under it ONE FIXED screen · R-15 (29 Dec 2026, the owner's decision): NEW: over the living's lower glazing on y 13.0, FIN TO FIN (F-W2 → F-E2; B-H and B-J meet it on the fins): it carries the SOLID WALL above the doors (0.25 m, +3.75 … the roof edge beam R2, with three tall windows 0.45 × 3.00) and ties the two fins at +3.60 across the void's north side. Before R-15 the upper part of this wall was not in the plans (glass assumed, tied only at the roof by R2: flag X7). The size is an assumption: the engineer's"),
  ("B-V", (8.45, 16.65), (8.45, 19.25), "2.60", "0.60×0.20 hidden (a band in the 0.20 slab; flush both sides)", "hidden", "R-8: from the FIN F-E3 (y 16.65) to the column C41 inside the y 19.25 wall: the third span (2.60 m) of the east edge line · R-7 (22 Dec 2026, owner): MOVED 0.50 m WEST to x 8.45 under the family living's west wall (= the loggia's east side), over the back liwan: from B3′ (y 16.65) to the men's majlis wall y 19.25 (B8); now a HIDDEN BAND, flush above and below (the loggia door y 17.4–18.4 stands in this wall: no upstand under a door; the liwan's ceiling stays flat); the GF wall on x 8.95 carries the slab's edge there, no beam needed on it · before: an upstand 0.25×0.50 on x 8.95 inside the wall · idea-ne-corner (draft) R-4b (9 Dec 2026, owner): the 0.20 GF WALL on x 8.95 (y 16.65–19.25) is BACK under this beam: the beam and the column C37 are KEPT as built in R-1; the FF loggia / family living wall now stands on the beam AND on a GF wall (wall on wall); the engineer may make it a plain beam in the wall's thickness · R-1 (6 Dec 2026, owner): the back liwan OPEN to the dining: the 0.20 GF wall on x 8.95 (y 16.65–19.25) removed; an upstand beam from the new column C37 (8.95, 16.65) to the men's majlis wall (C28, y 19.25) carries the back liwan's slab edge and the FF wall between the loggia and the family living; the soffit flush at +3.40 from the liwan through to the dining"),
  ("B-O", (4.25, 4.3), (10.775, 4.3), "4.70 + 1.825 (then the step wall to x 14.3)", "0.25×0.40 drop (0.20 below the slab, soffit +3.20, hidden by the women's majlis gypsum ceiling)", "drop", "idea-ne-corner (draft) R-2 (6 Dec 2026, owner): the STEP LINE y 4.30 in ONE piece: moved from y 3.975 and continued over the laundry (B-B absorbed) to x 10.775, where the GF step wall carries on to x 14.3. It carries room 3's door wall (x 7.75–8.95) and the family WC's south wall; on the walls x 4.25, x 8.95 and x 10.775; it props B-P and B-E; no FF wall on it between x 4.25 and 7.75"),
  ("B-P", (7.75, 2.3), (7.75, 6.5), "2.00 + 0.80 + 1.40", "0.25×0.40 drop", "drop", "idea-ne-corner (draft) R-2 (6 Dec 2026, owner): extended north to y 2.3: the kids' room's east wall = the west wall of room 3's entry passage and of the leg; on B-W, B-O, the GF wall y 5.1 and B-Q; no cantilever"),
  ("B-T", (8.95, 2.3), (10.775, 2.3), "1.83", "0.25×0.40 drop", "drop", "idea-ne-corner (draft) FF-17 (3 Dec 2026): the bath 3 / family WC split wall in the column over the GF laundry; on the laundry wall x 8.95 and its east wall x 10.775"),
  ("B-W", (2.75, 2.3), (8.95, 2.3), "1.50 + 4.70", "0.25×0.40 drop (hidden by the women's majlis gypsum ceiling)", "drop", "idea-ne-corner (draft) R-2 (6 Dec 2026, owner): NEW, in line with B-T: under the FF room 3 / kids' room wall and the room 3 / hall wall over the riwaq; on B10 (x 2.75), the riwaq wall x 4.25 and the laundry wall x 8.95; it carries B-P's north end. B1 (y 3.0) carries nothing: the engineer may omit it"),
  ("B-X", (0, 12.9), (4.75, 12.9), "2.75 + 1.50 + 0.50", "0.25×0.40 drop (0.20 below the slab)", "drop", "R-8: RUN ON 0.50 m to the edge beam B-H on x 4.75 (0.10 m north of the fin F-W2): the whole door wall on a beam, no cantilever (K-X gone); it also carries the south end of the new B-Z (x 3.525) · R-7 (22 Dec 2026): the door wall above runs on 0.50 m to x 4.75: that last piece stands on the cantilever (K-X) · R-5 (20 Dec 2026, the S-1 fix T-01): RUN ON 1.5 m EAST to the riwaq line x 4.25: the first-floor suite bedroom's door wall (y 12.9, x 2.75–4.25, the 1.00 door in it) now sits on it over the riwaq; its east end on the x 4.25 line (B4) 0.1 m north of C18; over the riwaq the same section or a hidden 0.20 band (1.5 m: the engineer) · idea-ne-corner (draft) R-4b (9 Dec 2026): STILL NEEDED, unchanged: the FF dressing / bedroom wall y 12.9 has no GF wall under it (the office is one room, now y 9.9–16.6) · R-3 (8 Dec 2026, owner): NEW, in the GF office's ceiling under the FF suite dressing / bedroom wall (the office is ONE room: no GF wall on y 12.9 any more); on the west wall and the riwaq wall x 2.75 (B10); the engineer may make it a hidden beam in the 0.20 slab (2.75 m)"),
  ("B-U", (8.95, 19.25), (8.95, 24.25), "5.00 (R-1: was 4.75)", "0.60×0.35 hidden (a band in the 0.35 slab depth, like B19; R-6: NO drop beam in the majlis ceiling)", "hidden", "R-11 (24 Dec 2026, owner): BACK on the men's majlis column line x 8.95 with the gym's west wall: from the column C28 to the column C29, a column at each end (a frame line, no transfer); the south court is 4.70 m wide again · R-8 (then on x 8.45): its north end on the new column C41 (inside the y 19.25 wall); its south end on the south wall B9, 0.50 m from C29 · R-7 (22 Dec 2026, owner): MOVED 0.50 m WEST to x 8.45 with the gym's west wall: the band now bears on the men's majlis north wall (B8) and the south wall (B9), 0.50 m off the column line C28 – C29 (no column at its ends) · before: x 8.95, between C28 and C29 · R-6 (21 Dec 2026, owner): NO DROP BEAM in the men's majlis (a high clean ceiling): a hidden band in the 0.35 slab depth (was 0.25×0.50 drop, soffit +3.10) · idea-ne-corner (draft) FF-22 (3 Dec 2026): the FF GYM's west wall (R-3: the gym is the east room; FF-22: the office) = the south court's east edge, over the open men's majlis; on the majlis north wall (8.95, 19.25: the x 8.95 wall's end, step 37) and the south wall y 24; the free room's east wall opposite stands on the existing B19"),
  ("B-Q", (4.25, 6.5), (8.95, 6.5), "4.70", "UPSTAND 0.25×0.50 above the slab (in the wall) · FLUSH SOFFIT: the north liwan's flush ceiling and its sky view kept (like B2′)", "upturned", "idea-ne-corner (draft): carries the FF wall: FF-15 (3 Dec 2026): the north gallery's north wall over the liwan (the kids' room / gallery wall, one line with the malqaf's south wall y 6.5); on the riwaq wall x 4.25 and the laundry wall x 8.95; it carries B-P. Replaces the old B2 line"),
  ("B-R", (10.775, 6.5), (14.3, 6.5), "3.525", "0.25×0.45 drop", "drop", "idea-ne-corner (draft): carries the FF wall: FF-15 (3 Dec 2026): bath 1's south wall (to x 12.2) and B-S, over the GF service passage; on the GF malqaf chamber's south-east corner (10.775, 6.5) and the east wall x 14.3 (x 10.35–10.775 of this line is the chamber's own south wall)"),
  ("B-S", (12.2, 4.3), (12.2, 6.5), "2.20", "0.25×0.40 drop", "drop", "idea-ne-corner (draft) N-2 (3 Dec 2026): bath 1's east wall (its door in it, from inside room 1); on the GF step wall y 4.3 (was 3.975) and B-R"),
  ("B3′", (4.25, 16.65), (8.95, 16.65), "0.50 + 3.70 + 0.50", "UPSTAND 0.25×0.50 above the slab (or a thickened slab edge) · FLUSH SOFFIT +3.40, no downstand", "edge", "R-8: over the two fins F-W3 / F-E3: the free span 3.70 m on axes (R-10: 3.06 m between the fins' faces; R-8: 3.45; was 4.70) · idea-ne-corner step 37 (30 Nov 2026, draft): the SOUTH (back, indoor) liwan's slab edge at the back of the double-height living, the mirror of B2′ (the same module): spans 4.7 m riwaq wall x 4.25 → (R-1) the column C37 at (8.95, 16.65) (R-4b: the 0.20 wall on x 8.95 is back, from C37 to the majlis wall, under B-V; R-1: that wall removed, the liwan open to the dining), NO middle column; the double height x 4.25–8.95 × y 13–16.65 in front of it"),
  ("B2′", (4.25, 7.9), (8.95, 7.9), "0.50 + 3.70 + 0.50", "UPSTAND 0.25×0.50 above the slab (or a thickened slab edge) · FLUSH SOFFIT +3.40, no downstand", "edge", "R-8: over the two fins F-W1 / F-E1: the free span 3.70 m on axes (R-10: 3.06 m between the fins' faces; R-8: 3.45; was 4.70) · idea-ne-corner step 36 (30 Nov 2026, draft): the north liwan's single-storey slab edge on the y 7.9 line with the passage's south wall and the kitchen's north wall (one straight east–west structural line from the riwaq wall x 4.25 to the kitchen); spans 4.7 m riwaq wall → service wall x 8.95, NO middle column; the flush soffit lets the seated eye on the liwan's bench see the sky over the +8.0 parapet (43.8° vs 43.0°)"),
  ("B1", (4.25, 3.0), (8.95, 3.0), "4.70", "0.25×0.40 total = 0.20 below the slab, soffit +3.20; hidden by the women's majlis gypsum ceiling (≈ +3.05, owner decision)", "drop", "R-2 (6 Dec 2026): no first-floor wall or beam on it (room 3's south line is y 2.3, beam B-W; B-O is on y 4.30): the engineer may omit it; the women's majlis roof"),
  ("B4", (4.25, 6.5), (4.25, 19.25), "1.4 + 5.1 + 3.65 + 1.35 + 1.25", "0.25×0.50 total = 0.30 below the slab, soffit +3.10", "drop", "R-11 (24 Dec 2026, owner): the bays with the added columns (were 1.40 + 5.10 + 3.65 + 2.60). R-8 (22 Dec 2026, owner): NO CANTILEVER behind it any more (the edge beam B-H on the fins carries the first-floor walls): it is the top beam of the riwaq wall only, on C17, the ROOTS of the three fins (y 7.9, 13.0, 16.65; the fin is cast with the wall; F-W2 takes C18's place) and C19: 1.40 + 5.10 + 3.65 + 2.60 m (were 6.50 + 6.25) · R-7 (22 Dec 2026, owner): NO first-floor wall on it any more: the suite passage's and the suite bedroom's east walls moved 0.50 m east onto the cantilever K-W; B4 is the cantilever's SUPPORT LINE (the top steel runs over it into the riwaq slab) and carries the torsion of that 0.50 m overhang with its wall · R-5 redraw (20 Dec 2026): the riwaq / courtyard line C17 → C18 → C19 (V10's malqaf core is no longer on it: the first span is 6.50 m again); it carries the first-floor suite passage's east wall (y 7.9–12.9) and the suite bedroom's east wall (y 12.9–19.25); B12 and B2′ meet it at y 7.9, B-X at y 12.9, B3′ at y 16.65"),
  ("B8", (2.75, 19.25), (14.3, 19.25), "1.5 + 4.7 + 2.675 + 2.675", "0.25×0.45 total, 0.25 above the wall", "drop", "R-11 (24 Dec 2026, owner): the bays with the added columns (were 1.5 + 4.7 + 5.35). R-5 redraw (20 Dec 2026): to the idea's east wall x 14.3 (C13 – C19 – C28 – C35; V11: to x 13.311 by C23) · on the men's majlis north wall (a ground-floor wall under all of it); carries the first-floor walls on y 19.25: the suite bedroom / free room wall (x 2.75–4.25), the loggia's south edge = the south court's north edge, the family living / gym wall"),
  ("B9", (0, 24.25), (14.3, 24.25), "2.75 + 1.5 + 4.7 + 2.675 + 2.675", "hidden in the 0.25 wall / 0.25×0.45", "hidden", "R-11 (24 Dec 2026, owner): the bays with the added columns (were 2.75 + 1.5 + 4.7 + 5.35). R-5 redraw (20 Dec 2026): to the idea's south-east corner x 14.3 (C36) · the south wall; the men's majlis roof's south support"),
  ("B10", (2.75, -1.0), (2.75, 24.25), "5.7 + 2.2 + 1.0 + 2.0 + 0.5 + 4.0 + 2.2 + 1.4 + 1.25 + 2.15 + 2.85 (R-1: the stair bay y −1.0–4.7)", "hidden 0.20–0.30; 0.25×0.40 at the 5.7 m stair bay", "hidden", "R-11 (24 Dec 2026, owner): the bays with the added columns (were 5.7 + 3.2 + 2.5 + 4.0 + 4.85 + 5.0; C9 at y 4.7, the south wall y 24.25). R-2: its stair bay (C8 → C9) carries the FF room 3's west wall and B-W's west end · riwaq line: west band slabs and the riwaq slab · FF-21 (3 Dec 2026): the riwaq / guest WC wall piece x 2.75, y 17.5–19.25 removed (the WC one rectangle to x 4.25): B10 spans C12 → C13 (4.85 m) as a hidden beam regardless; the FF suite bedroom above has no wall on x 2.75 there; C13 stays in the WC's south wall y 19.25"),
  ("B11", (0, 4.7), (2.75, 4.7), "2.75", "hidden 0.20", "hidden", "stair / lift wall (R-1: y 4.7)"),
  ("B12", (0, 7.9), (4.25, 7.9), "2.75 + 1.50", "hidden 0.20", "hidden", "R-8: its part x 0–2.75 now CARRIES the suite bath's north wall (the bath is y 7.9–10.4; the powder room is below, no wall under this line) and at x 3.525 the north end of the new B-Z: more than a hidden 0.20 band there: the engineer (X33) · R-5 (20 Dec 2026, the S-1 fix T-01): RUN ON 1.5 m EAST to the riwaq line x 4.25: the first-floor suite's entry wall (y 7.9, x 2.75–4.25, the 1.00 door in it) now sits on it over the riwaq; C3 → C10 → the x 4.25 line (B4, between C17 and C18), in line with B2′ · the part x 0–2.75: R-4b: unchanged, no wall on it on either floor (the suite bath runs y 6.9–9.9) · R-3: no FF wall on it (the suite bath runs y 6.9–10.4): a hidden beam C3 → C10 in the GF powder room's ceiling (R-1: a drop beam)"),
  ("B13", (0, 10.4), (3.525, 10.4), "2.75 + 0.775", "hidden 0.20", "hidden", "R-9 (22 Dec 2026, owner): its east end at x 3.525 (the wall moved 0.025 m west; was 3.55) · R-8 (22 Dec 2026, owner): it CARRIES A WALL AGAIN: the suite bath / dressing wall is on y 10.4 (x 0–3.525), over the office; RUN ON 0.775 m east of C11 to the new B-Z on x 3.525 (C4 → C11 → B-Z) · R-4b (9 Dec 2026, owner): NO WALL on it any more on either floor: the powder room / office wall (GF) and the suite bath / dressing wall (FF) both moved to y 9.9, wall on wall, 0.5 m north of this line; it stays as the hidden frame beam C4 → C11 in the office's ceiling (it ties the two columns and carries only the slab) · R-3 (8 Dec 2026): on the GF powder room / office wall again (wall on wall): the FF suite bath / dressing wall stands on that wall; a hidden beam C4 → C11 (R-2: a drop beam in the open kitchen)"),   // R-9 (22 Dec 2026, owner): to x 3.525 · before: ("B13", (0, 10.4), (3.55, 10.4), "2.75 + 0.80", …)
  ("B14", (0, 14.4), (2.75, 14.4), "2.75", "hidden 0.20", "hidden", "R-5 redraw: a hidden frame beam C5 → C12 in the office's ceiling; NO wall on it on either floor in the idea (the office y 9.9–16.6, the first-floor suite bedroom y 12.9–19.25); C12 stops under the first-floor slab"),
  ("B16", (1.4875, 1.675), (2.75, 1.675), "1.36", "0.20×0.40 total, soffit +3.20", "trimmer", "R-4b (option A, going 0.30): UNCHANGED (CSV y 1.675): tread 6 (own y 5.05–5.35) still ends under it, headroom 2.22 m · R-2: mirrored north–south (y 2.05 → 1.675) · R-1 (6 Dec 2026): the same stair 3.2 m north (y 5.25 → 2.05) · stair flip (2 Nov 2026, B16′): the opening edge over the lower (east) flight beside tread 6 (headroom 2.22 m to the beam soffit); from the riwaq line beam B10 to B17′ (beam on beam: normal at a stair well)"),
  ("B17", (1.4875, 1.675), (1.4875, 3.475), "1.80", "0.20×0.40 total, soffit +3.20", "trimmer", "R-4b (option A): 0.20 longer, CSV y 1.675–3.475 (it follows B18′) · R-2: mirrored (y 1.675–3.275) · R-1: 3.2 m north · B17′: on the lower flight's side of the split (x 1.39–1.59), never over the upper (west) flight; ends on B16′ and B18′"),
  ("B18", (0, 3.475), (1.4875, 3.475), "1.49", "0.20×0.40 total, soffit +3.20", "trimmer", "R-4b (9 Dec 2026, option A, going 0.30): moved 0.20 SOUTH with the top riser (CSV y 3.275 → 3.475; the top riser line CSV y 3.175 → 3.375; own y 3.65 → 3.45) · R-2: mirrored (the arrival edge, south) · R-1: 3.2 m north (the top riser line y 0.55) · B18′: the arrival edge (top riser line y 3.75) under the arrival strip, from the west wall to B17′"),
  ("B19", (4.25, 19.25), (4.25, 24.25), "5.00 (R-1: was 4.75)", "0.60×0.35 hidden (in the 0.35 slab depth; R-6: no drop beam)", "hidden", "R-11 (24 Dec 2026, owner): BACK on the men's majlis column line x 4.25 with the free room's east wall: from the column C19 to the column C20, a column at each end · R-8 (then on x 4.75): its north end on the new column C40 (inside the y 19.25 wall); its south end on the south wall B9, 0.50 m from C20 · R-7 (22 Dec 2026, owner): MOVED 0.50 m EAST to x 4.75 with the free room's east wall: the band now bears on the men's majlis north wall (B8) and the south wall (B9), 0.50 m off the column line C19 – C20 · before: x 4.25, between C19 and C20 · R-6 (21 Dec 2026, owner): in the 0.35 slab depth, the drop alternative dropped (was 0.60×0.30 hidden or 0.25×0.50 drop) · R-3 (8 Dec 2026): the FF FREE ROOM's east wall (FF-22: the gym's) = the south court's west edge, between C19 and C20; the slab x 0–4.25 still designed for ≈ 5 kN/m² live load · v2: the gym's east wall = the court's west wall, on a beam between two existing columns (a frame line, no transfer); its roof edge R3 above"),
  ("B-Y", (4.75, 16.65), (4.75, 19.25), "2.60", "0.60×0.20 hidden (a band in the 0.20 slab; flush both sides)", "hidden", "R-8: from the FIN F-W3 (y 16.65) to the column C40 inside the y 19.25 wall: the third span (2.60 m) of the west edge line, flush in the back liwan's ceiling · R-7 (22 Dec 2026, owner): NEW, the mirror of B-V: under the suite bedroom's east wall (= the loggia's west side) over the back liwan, 0.50 m east of the riwaq line: from B3′ (y 16.65) to the men's majlis wall y 19.25 (B8); a hidden band, flush (the loggia door y 17.4–18.4 stands in this wall)"),
  ("B-H", (4.75, 7.9), (4.75, 16.65), "5.10 + 3.65", "0.25×0.50 total: 0.30 below the slab = the projection's fascia, its lower outer edge the DRIP EDGE (assumed)", "edge", "R-8 (22 Dec 2026, owner): NEW: the WEST EDGE BEAM under the first-floor wall x 4.75, FIN TO FIN: F-W1 (y 7.9) → F-W2 (y 13.0) → F-W3 (y 16.65); it carries the suite passage's and the suite bedroom's east walls: NO CANTILEVER (K-W and K-X are gone). Its third span to C40 (2.60 m) is the flush band B-Y over the back liwan"),
  ("B-J", (8.45, 7.9), (8.45, 16.65), "5.10 + 3.65", "0.25×0.50 total: 0.30 below the slab = the projection's fascia, its lower outer edge the DRIP EDGE (assumed)", "edge", "R-8 (22 Dec 2026, owner): NEW: the EAST EDGE BEAM under the first-floor wall x 8.45, FIN TO FIN: F-E1 → F-E2 → F-E3; it carries the east gallery's and the family living's west walls: NO CANTILEVER (K-E is gone). Its third span to C41 (2.60 m) is the flush band B-V"),
  ("B-Z", (3.525, 7.9), (3.525, 12.9), "5.00", "0.25×0.45 drop (0.25 below the slab, soffit +3.15, in the riwaq's ceiling)", "drop", "R-9 (22 Dec 2026, owner): on x 3.525 (0.025 m west of R-8's x 3.55: the suite passage 1.00 between the wall faces) · R-8 (22 Dec 2026, owner: the suite bath and the dressing grow east): NEW: under the two rooms' EAST wall, over the riwaq 0.775 m east of the riwaq's west wall (no ground-floor wall under it). It bears on B12 (y 7.9) and on B-X (y 12.9): a beam on two beams; B13 comes onto it at y 10.4. Sizes, bearings, deflection: the engineer (X33)"),   // R-9 (22 Dec 2026, owner): to x 3.525 · before: ("B-Z", (3.55, 7.9), (3.55, 12.9), …)
  ("B22", (0, 19.25), (2.75, 19.25), "1.5 + 1.25", "0.25×0.45 total, drop 0.25 below the 0.20 slab (soffit +3.15)", "drop", "R-11 (24 Dec 2026, owner): the bays with the added columns (were 2.75). R-5 redraw: under the first-floor suite bedroom / free room wall (y 19.25) over the guest passage (no ground-floor wall below on x 0–1.5), between C6 and C13"),
)
// the idea's roof (R-5 redraw, 20 Dec 2026): a PROPOSAL on the idea's first-floor wall lines, all assumed. The roofline, parapets, falls, drainage and the malqaf head are the roof group's (studies/roof.typ, S-3): not here.
#let beams-roof = (
  ("R1", (2.75, 7.9), (8.95, 7.9), "2.00 + 3.70 + 0.50", "0.25×0.45 drop", "edge", "R-8 (22 Dec 2026, owner): on COLUMNS now: C10 (x 2.75) → the fin columns F-W1 (x 4.75) and F-E1 (x 8.45), continued inside the first-floor walls; R3's south end comes onto it at x 4.25; its last 0.50 m east of F-E1 picks up R4's south end (X35) · the courtyard sky's north edge, over the north gallery's south wall (which stands on B2′)"),
  ("R2", (4.75, 13.0), (8.45, 13.0), "3.70", "0.25×0.45 drop", "edge", "R-8: on the fin columns F-W2 → F-E2 (R-7: it bore on the two long girders) · the courtyard sky's south edge = the double-height roof's north edge, over the 7 m courtyard / living wall (R-15 / R-16: a fixed glazed screen, the lintel B-N under a black spandrel panel, then a solid wall with three tall windows up to this beam)"),
  ("R3", (4.25, 3.0), (4.25, 7.9), "2.1 + 1.4 + 1.4", "0.25×0.50 total", "drop", "R-11 (24 Dec 2026, owner): the bays with the added columns (were 3.50 + 1.40). R-8 (22 Dec 2026, owner): it ENDS at y 7.9 on R1: south of it the roof's line is R13 on x 4.75, on the fin columns: no 12.75 m bay and no upstand girder any more · C16 → C17 → R1: over the hall / kids' room wall and the hall's opening to the north gallery"),
  ("R4", (8.95, -1.0), (8.95, 7.9), "3.3 + 0.7 + 1.3 + 1.2 + 1.0 + 1.4", "0.25×0.50 total", "drop", "R-11 (24 Dec 2026, owner): the bays with the added columns (were 4.00 + 3.50 + 1.40). R-8: as R3: it ENDS at y 7.9, on R1's east end; south of it the roof's line is R14 on x 8.45 · C24 → C25 → C26 → R1"),
  ("R5", (0, 19.25), (14.3, 19.25), "2.75 + 1.50 + 0.50 + 3.70 + 0.50 + 5.35", "0.25×0.50 total, soffit +6.70", "drop", "R-11 (24 Dec 2026, owner): unchanged; the roof beams R15 / R16 (x 4.25 / 8.95) start on it at C19 / C28, R13 / R14 end on it at C40 / C41 · R-8: the new columns C40 / C41 (x 4.75 / 8.45) under it: C6 – C13 – C19 – C40 – C41 – C28 – C35 · over the first-floor walls on y 19.25 (suite bedroom / free room, family living / gym) and across the loggia's open south edge = the south court's north edge (C6 – C13 – C19 – C28 – C35)"),
  ("R13", (4.75, 7.9), (4.75, 19.25), "5.10 + 3.65 + 2.60", "0.25×0.50 total, on the first-floor wall x 4.75 (the sky's, the void's and the loggia's west edge)", "drop", "R-11 (24 Dec 2026, owner): it ENDS at y 19.25 on the column C40 (was run on to the south wall): south of it the roof's line is R15 on x 4.25 · R-8 (22 Dec 2026, owner): NEW: the roof's WEST courtyard line, on the continued fin columns F-W1 (y 7.9), F-W2 (y 13.0), F-W3 (y 16.65), the column C40 in the y 19.25 wall and the south wall's frame R8 (0.50 m from C20): every bay ≤ 5.10 m"),
  ("R14", (8.45, 7.9), (8.45, 19.25), "5.10 + 3.65 + 2.60", "0.25×0.50 total, on the first-floor wall x 8.45 (the sky's, the void's and the loggia's east edge)", "drop", "R-11 (24 Dec 2026, owner): the mirror of R13: it ENDS at y 19.25 on C41; south of it R16 on x 8.95 · R-8: NEW: the mirror of R13: F-E1, F-E2, F-E3, C41, R8 (0.50 m from C29); the east band's ribs bear on it (5.85 m to the east wall R9)"),
  ("R15", (4.25, 19.25), (4.25, 24.25), "5.00", "0.25×0.50 total, on the first-floor wall x 4.25 (the free room's east wall = the south court's west edge)", "drop", "R-11 (24 Dec 2026, owner): NEW: the roof's line over the free room's east wall, back on the men's majlis column line: C19 → C20 (continuous columns, footing → roof); the free room's roof bears on it (4.25 m from the west wall)"),
  ("R16", (8.95, 19.25), (8.95, 24.25), "5.00", "0.25×0.50 total, on the first-floor wall x 8.95 (the gym's west wall = the south court's east edge)", "drop", "R-11 (24 Dec 2026, owner): NEW: the mirror of R15: C28 → C29; the gym's roof bears on R5 / R8 (5.0 m N–S) or on it (5.35 m E–W)"),
  ("R7", (0, -1.0), (10.775, -1.0), "2.75 + 1.5 + 4.7 + 1.825", "hidden in the 0.25 wall", "hidden", "the north wall (to the step's wall x 10.775)"),
  ("R8", (0, 24.25), (14.3, 24.25), "2.75 + 1.5 + 4.7 + 5.35", "hidden in the 0.25 wall; 0.25×0.60 over the court (C20 – C29)", "hidden", "the south wall; across the south court's south side it is the facade frame carrying the cornice and the parapet over the open court (the infill below: the owner's choice)"),
  ("R9", (14.3, 4.3), (14.3, 24.25), "5.0 + 0.9 + 4.8 + 4.25 + 5.0", "hidden in the 0.25 wall", "hidden", "R-11 (24 Dec 2026, owner): the bays with the added columns (were 5.9 + 4.8 + 4.25 + 5.0). the idea's east wall x 14.3 (C39 – C33 – C34 – C35 – C36): the east band's roof bears on it"),
  ("R10", (2.75, -1.0), (2.75, 12.9), "5.7 + 2.2 + 1.0 + 2.5 + 2.5", "hidden 0.20–0.30; 0.25×0.45 at the 5.7 m stair bay", "hidden", "R-11 (24 Dec 2026, owner): the bays with the added columns (were 5.7 + 3.2 + 2.5 + 2.5). R-8: south of y 7.9 it is a hidden band in the ceiling of the suite bath and the dressing (they reach x 3.525; no wall on x 2.75 there), on C10 and C11 · the riwaq line over the stair, the lift, the suite bath and the dressing (C8 – C9 – C10 – C11); it ENDS on the dressing / bedroom wall y 12.9 (on B-X below: X25): south of it the suite bedroom and the free room are 4.25 m wide, no wall on x 2.75"),
  ("R11", (10.775, -1.0), (10.775, 4.3), "3.3 + 2.0", "hidden in the 0.25 wall", "hidden", "R-11 (24 Dec 2026, owner): the bays with the added columns (were 5.30). the step's wall x 10.775 (C30 → C38)"),
  ("R12", (10.775, 4.3), (14.3, 4.3), "1.425 + 0.675 + 1.425", "hidden in the 0.25 wall", "hidden", "R-11 (24 Dec 2026, owner): the bays with the added columns (were 3.525). the step wall y 4.3 (C38 → C39), W4 below"),
)
// slab bays: (rect x0 y0 x1 y1, type, thickness, direction "EW" | "NS", note)
#let slabs-ff = (
  ((4.25, 16.65, 8.95, 19.25), "the back liwan's slab at +3.6 = the loggia's floor (idea step 37)", "0.20 solid, soffit +3.40 flush to the edge", "NS", "over the south (back) liwan, between the upstand edge beam B3′ on y 16.65 and the men's majlis wall y 19.25 (2.60 m); the riwaq wall x 4.25 → the wall / B-V on x 8.95; a terrace floor: falls and waterproofing with the roof group"),
  ((4.25, 5.1, 8.95, 7.9), "the north liwan's single-storey slab (idea step 36)", "0.20 solid, soffit +3.40 flush to the edge", "NS", "y 5.1–7.9 between the women's majlis wall and the upstand edge beam B2′ on y 7.9 (2.80 m; B-Q on y 6.5 over it, upstand, flush soffit); no middle column; the courtyard sky from y 7.9"),
  ((0, 4.7, 2.25, 6.9), "lift: FF slab opening (R-1: beside the stair, y 4.7–6.9)", "0.20 solid", "NS", "lift"),
  ((0, -1.0, 2.75, 4.7), "stair: L-shaped opening + flight slabs", "0.15 flights", "NS", "R-4b (option A, going 0.30): the arrival strip CSV y 3.375–4.6, the opening ≈ 8.5 m², B18′ on CSV y 3.475 (the stair page)"),
  ((0, 6.9, 2.75, 10.4), "solid", "0.20", "EW", "R-8: the GF powder room (y 6.9–9.9) under the first-floor LINEN STORE (y 6.9–7.9, dry) and the suite bath (from y 7.9): the bath's north wall on B12, the bath / dressing wall on B13 (y 10.4); a depressed zone + full waterproofing under the whole bath (x 0–3.525 × y 7.9–10.4: also over the office's north 0.5 m and the riwaq) · before: the GF powder room under it and the FF suite bath on it (both y 6.9–9.9, wet over wet); the FF wall y 9.9 on the GF wall y 9.9 (wall on wall); B12 and B13 hidden"),
  ((0, 10.4, 2.75, 24.25), "solid", "0.20", "EW", "the west band, 2.75 m: the office, the serving passage and the guest rooms under the suite dressing, the suite bedroom and the free room; the dressing / bedroom wall y 12.9 on B-X; the bay y 19.25–24.25 under the FREE ROOM for ≈ 5 kN/m² too (R-3)"),
  ((2.75, -1.0, 4.25, 19.25), "solid", "0.20", "EW", "R-8: the bath's and the dressing's east 0.775 m are over the riwaq now; their east wall on the new B-Z (x 3.525) · the riwaq, 1.5 m: under bedroom 3's west end, the hall, the suite passage and the suite bedroom; the suite's entry wall (y 7.9) on B12 and the bedroom's door wall (y 12.9) on B-X since R-5"),
  ((4.25, -1.0, 8.95, 5.1), "solid", "0.20", "NS", "the women's majlis roof under bedroom 3 and the kids' room: 3.3 + 2.0 + 0.8 m between the north wall, B-W (y 2.3), B-O (y 4.3) and the wall y 5.1 (B1 on y 3.0 optional)"),
  ((8.95, -1.0, 10.775, 6.5), "solid", "0.20", "EW", "the laundry and the malqaf chamber, 1.825 m, under bath 3, the family WC and its basin; the malqaf shaft's opening x 8.95–10.35 × y 5.5–6.5; depressed zones under the wet rooms"),
  ((10.775, 4.3, 14.3, 6.5), "solid", "0.20", "NS", "the service passage's east end and the maid bath, under bath 1 and bedroom 1's north end: 2.2 m from the step wall y 4.3 to B-R (y 6.5); B-S on x 12.2"),
  ((8.95, 6.5, 14.3, 15.0), "ribbed (hollow block)", "0.30 (25+5)", "EW", "R-8: NO overhang any more: west of the wall x 8.95 the 0.50 m strip is a solid slab on the edge beam B-J · R-7 (22 Dec 2026): B-G on x 9.65: two spans 0.70 + 4.65; the ribs overhang 0.50 m west of the wall x 8.95 as the cantilever K-E · R-5 redraw: to the idea's east wall x 14.3 (V11: x 13.311): the service passage, the maid room and the kitchen under the east gallery, bedroom 1 and bedroom 2: 5.35 m wall to wall in two spans 1.20 + 4.15 on B-G (x 10.15); B-F on y 10.2; depressed zones under the baths"),
  ((8.95, 15.0, 14.3, 19.25), "ribbed", "0.30", "NS", "R-5 redraw: the dining's roof under the family living, to x 14.3: ribs 4.25 m from the kitchen / dining wall y 15.0 to the majlis wall y 19.25 (B8), so the x 8.95 line (B-M, B-V, C37) carries only its wall"),
  ((2.75, 19.25, 14.3, 24.25), "ribbed", "0.35", "NS", "R-6 (21 Dec 2026, owner): 0.35 DEEP over the WHOLE majlis (was 0.30), NO DROP BEAM in the majlis ceiling: soffit +3.25, flat (span / 14.3; SBC 304 l/16 = 0.31, to verify); R-7: the bands B19 and B-U at x 4.75 and x 8.45; the gym's design live load 5 kN/m² + the concentrated loads of the equipment + impact; a 15–20 mm rubber / acoustic FLOATING FLOOR in the gym against noise and vibration into the majlis; heavy equipment over the wall / beam lines; ALL to be confirmed by the structural engineer · R-5 redraw: the men's majlis roof to x 14.3 (11.55 m long): ribs 5.0 m N–S from B8 to B9, no column inside; designed for the GYM load ≈ 5 kN/m² under BOTH south rooms (R-3); the south court's terrace between them"),
)
#let slabs-ff = slabs-ff + (
  ((4.25, 7.9, 4.75, 16.65), "solid · the 0.50 m strip under the west projection (R-8)", "0.20", "EW", "R-8 (22 Dec 2026, owner): between B4 (the riwaq wall) and the edge beam B-H on the fins: NO cantilever. Below it the strip between the fins is OPEN: the same floor finish, easy to sweep; recessed warm lights IP65 2700 K in the soffit; a drip edge on the outer edge"),
  ((8.45, 7.9, 8.95, 16.65), "solid · the 0.50 m strip under the east projection (R-8)", "0.20", "EW", "R-8: between the wall x 8.95 / the lintel B-M and the edge beam B-J on the fins: NO cantilever; the strip below open, the same finish, IP65 2700 K soffit lights, a drip edge"),
)
#let slabs-roof = (
  ((0, -1.0, 2.75, 12.9), "solid", "0.20", "EW", "R-8: the stair, the lift head, the linen store and the west 2.75 m of the suite bath and the dressing: 2.75 m, the west wall → R10 (a hidden band over the two rooms; their wall x 3.525 is a partition, no roof on it)"),
  ((2.75, -1.0, 8.95, 2.3), "solid", "0.20", "NS", "bedroom 3: 3.3 m from the north wall to the wall y 2.3 (which stands on B-W: X27); its entry leg x 7.75–8.95 to y 4.3"),
  ((2.75, 2.3, 4.25, 7.9), "solid", "0.20", "EW", "the hall: 1.5 m, R10 → R3 (2.0 m at the lift's lobby)"),
  ((2.75, 7.9, 4.75, 12.9), "solid", "0.20", "EW", "R-8 / R-9: the east 0.775 m of the suite bath and the dressing and the suite passage: 2.00 m, R10 → R13 (the fin columns' line)"),
  ((4.25, 2.3, 7.75, 6.5), "solid", "0.20", "EW", "the kids' room: 3.5 m between its west and east walls"),
  ((4.25, 6.5, 8.95, 7.9), "solid", "0.20", "NS", "the north gallery: 1.4 m between its north wall (on B-Q) and its south wall (on B2′, under R1); its leg x 7.75–8.95 north to y 4.3"),
  ((0, 12.9, 4.75, 19.25), "solid", "0.20", "EW", "R-8: the suite bedroom: 4.75 m, the west wall → R13; no column inside (C12 stops under the first floor; the fin columns are in its east wall)"),
  ((0, 19.25, 4.25, 24.25), "solid", "0.20", "EW", "R-11 (24 Dec 2026, owner): the free room: 4.25 m, the west wall → R15 on x 4.25 (or 5.0 m N–S, R5 → R8); R-8: 4.75 m to R13"),
  ((4.75, 13.0, 8.45, 19.25), "solid, flat, no beams in the void", "0.22", "EW", "R-8: the double-height living and the loggia under ONE flat slab: 3.70 m, R13 → R14 (was 4.70 between R3 and R4), clean soffit; the folding doors' head (y 16.65) hangs from it"),
  ((8.95, -1.0, 10.775, 5.5), "solid", "0.20", "EW", "bath 3, the family WC and its basin: 1.825 m; the malqaf shaft's opening south of it (y 5.5–6.5; the head: the roof group)"),
  ((10.35, 4.3, 14.3, 6.5), "solid", "0.20", "NS", "bath 1 and bedroom 1's north end: 2.2 m from the step wall (R12) to the edge rib of the ribbed bay on y 6.5"),
  ((8.95, 6.5, 14.3, 7.9), "ribbed", "0.30", "EW", "the north end of the east band (bedroom 1, the gallery's corner): 5.35 m from R4 to the east wall R9"),
  ((8.45, 7.9, 14.3, 19.25), "ribbed", "0.30", "EW", "R-8: the east band (the east gallery, bedrooms 1 and 2, the family living): 5.85 m from R14 (the fin columns' line) to the east wall R9 (span / 19.5; l/16 = 0.37: 0.35 deep or continuity, the engineer: X35); NOTHING on the bedroom walls x 9.65 / y 10.2, so B-G and B-F below carry no roof"),
  ((8.95, 19.25, 14.3, 24.25), "ribbed", "0.30", "NS", "R-11 (24 Dec 2026, owner): the gym: 5.0 m from R5 to R8 (or 5.35 m E–W from R16 on x 8.95)"),
)
// the voids (no slab): first floor: the courtyard sky, the double-height void, the malqaf shaft · roof: the courtyard sky, the south court, the malqaf shaft
#let slabs-roof = slabs-roof + ()   // R-8: the four 0.50 m roof cantilever strips of R-7 are gone (the roof bays run to R13 / R14)
// R-7 (22 Dec 2026, owner): the openings are 3.70 wide at the first floor and at the roof (x 4.75–8.45; the ground floor keeps x 4.25–8.95)
#let voids-ff = (((4.75, 7.9, 8.45, 13.0), "courtyard sky"), ((4.75, 13.0, 8.45, 16.65), "double-height void"), ((8.95, 5.5, 10.35, 6.5), "malqaf"))
#let voids-roof = (((4.75, 7.9, 8.45, 13.0), "courtyard sky"), ((4.25, 19.25, 8.95, 24.25), "south court"), ((8.95, 5.5, 10.35, 6.5), "malqaf"))   // R-11 (24 Dec 2026, owner): the south court 4.70 wide (x 4.25–8.95)
// R-11 (24 Dec 2026, owner): the kids' room's OPENABLE ROOF LIGHT: the clear glass in plan (x0, y0) → (x1, y1), in the kids' room's solid roof bay (3.5 m E–W).
// tools/window_schedule.py READS this list (one box per line) and writes the roof light into data/windows_idea.csv; studies/g7_roof.typ places and checks it on the roof.
#let roof-lights = (
  ((5.4, 3.8), (6.6, 5.0)),
)
#let roof-light = (room: "Kids' room", glass: (roof-lights.at(0).at(0).at(0), roof-lights.at(0).at(0).at(1), roof-lights.at(0).at(1).at(0), roof-lights.at(0).at(1).at(1)), kerb-w: 0.15, kerb-h: 0.30,
  note: "a 1.20 × 1.20 m slab opening in the 0.20 solid bay, 1.15 m from the wall x 4.25 and 1.15 m from the wall x 7.75: trimmer bars or two hidden trimmer strips each side, an RC upstand kerb 0.15 wide to 0.30 above the roof finish: engineer to confirm")
#let voids-roof = voids-roof + ((roof-light.glass, "RL"),)

// R-8 (22 Dec 2026, owner): the six FIN COLUMNS under the 0.50 m projection: reinforced concrete, joined to the ground-floor courtyard-side wall (x 4.25 west, x 8.95 east), out to the first-floor line (x 4.75 / x 8.45),
// the outer face on the first-floor wall's outer face (0.125 beyond its axis). Size ASSUMED 0.30 (along y) × 0.55 (along x): the owner's figure, the engineer confirms. box = (x0, y0, x1, y1) at the ground floor.
#let fin = (t: 0.30, l: 0.72, proud: 0.32, ff-proud: 0.195, top: 7.65)   // R-10 (23 Dec 2026, owner): 0.72 m out from the ground-floor wall FACE (x 4.35 → 5.07 west, x 8.85 → 8.13 east), 0.195 proud of the first-floor wall's face (x 4.875 / 8.325) and CONTINUED proud to the roof (top: the courtyard kerb's coping +7.65, ASSUMED; inside the living: the roof slab's soffit) · before (R-8): #let fin = (t: 0.30, l: 0.55, proud: 0.125): x 4.325–4.875 / 8.325–8.875, the face on the first-floor wall's face
#let fin-box(x, y) = { let s = if x < 6.6 { 1 } else { -1 }; let xo = x + s * fin.proud; let xi = xo - s * fin.l; (calc.min(xi, xo), y - fin.t / 2, calc.max(xi, xo), y + fin.t / 2) }
#let fin-ff-box(x, y) = { let s = if x < 6.6 { 1 } else { -1 }; let xo = x + s * fin.proud; let xw = x + s * 0.125; (calc.min(xw, xo), y - fin.t / 2, calc.max(xw, xo), y + fin.t / 2) }   // R-10 (23 Dec 2026, owner): the pilaster above +3.60: from the first-floor wall's face to the fin's face
#let fins = columns.filter(c => c.at(0).starts-with("F-")).map(c => (id: c.at(0), x: c.at(1), y: c.at(2), wall-x: if c.at(1) < 6.6 { 4.25 } else { 8.95 }, box: fin-box(c.at(1), c.at(2)), ff-box: fin-ff-box(c.at(1), c.at(2)), face: c.at(1) + (if c.at(1) < 6.6 { 1 } else { -1 }) * fin.proud))
#let fin-face = (w: 4.75 + fin.proud, e: 8.45 - fin.proud)   // R-10 (23 Dec 2026, owner): the fins' faces x 5.07 / x 8.13
#let fin-clear = fin-face.e - fin-face.w                     // 3.06 m between the fins' faces (R-8: 3.45)
#assert(calc.abs(fin-face.w - 5.07) < 1e-9 and calc.abs(fin-face.e - 8.13) < 1e-9 and calc.abs(fin-face.w - 4.35 - 0.72) < 1e-9, message: "ERROR: the fins' faces are not 0.72 m out from the ground-floor wall faces.")
#assert(fins.len() == 6, message: "ERROR: six fin columns expected.")

// ---------- helpers ----------
#let q(p) = (p.at(0), -p.at(1))
#let r2(v) = str(calc.round(v, digits: 2))
#let r3(v) = str(calc.round(v, digits: 3))
#let ink = rgb("#3d4a45")
#let green = rgb("#2f6b4f")
#let red = rgb("#b5452f")
#let blue = rgb("#1f4e79")
#let orange = rgb("#c25b00")
#let kind-stroke(k) = if k == "drop" { 2.4pt + blue } else if k == "hidden" { (paint: blue, thickness: 1.2pt, dash: "dashed") } else if k == "edge" { 2pt + orange } else if k == "trimmer" { 1.6pt + red } else if k == "cant" { (paint: orange, thickness: 1.6pt, dash: "dotted") } else { 2pt + blue }
#let H(t) = text(9pt, weight: "bold", fill: green, t)

#let plan(title, rooms, cols, beams, slabs, voids, scale: 0.5cm, cores: false, show-cols: true, gf-fins: false, ties: false, sw: ()) = cetz.canvas(length: scale, {
  import cetz.draw: *
  let poly(P, ..a) = line(..P.map(q), close: true, ..a)
  for r in rooms { poly(r.P, fill: rgb("#f3f1ea"), stroke: 0.3pt + luma(170)) }
  for (b, n) in voids { rect(q((b.at(0), b.at(1))), q((b.at(2), b.at(3))), fill: white, stroke: 0.4pt + luma(150)); content(q(((b.at(0) + b.at(2)) / 2, (b.at(1) + b.at(3)) / 2)), text(4.4pt, fill: luma(110), n)) }
  poly(outline, stroke: 1.2pt + ink)
  // slab directions
  for (b, t, th, dir, n) in slabs {
    let cx = (b.at(0) + b.at(2)) / 2; let cy = (b.at(1) + b.at(3)) / 2
    let w = b.at(2) - b.at(0); let h = b.at(3) - b.at(1)
    if dir == "EW" { line(q((b.at(0) + 0.25, cy)), q((b.at(2) - 0.25, cy)), stroke: 0.6pt + green, mark: (start: "stealth", end: "stealth", fill: green, scale: 0.4)) }
    else if dir == "NS" { line(q((cx, b.at(1) + 0.25)), q((cx, b.at(3) - 0.25)), stroke: 0.6pt + green, mark: (start: "stealth", end: "stealth", fill: green, scale: 0.4)) }
    else if dir == "cant E" { line(q((b.at(0), cy)), q((b.at(2) - 0.05, cy)), stroke: 0.6pt + green, mark: (end: "stealth", fill: green, scale: 0.4)) }
    else { line(q((b.at(2), cy)), q((b.at(0) + 0.05, cy)), stroke: 0.6pt + green, mark: (end: "stealth", fill: green, scale: 0.4)) }
    content(q((cx, cy + 0.42)), text(3.9pt, fill: green)[#if dir.starts-with("cant") [cant.] else [#th #if t.starts-with("ribbed") [rib] else [solid]]])
  }
  // beams
  for (id, a, b, sp, sz, k, n) in beams {
    line(q(a), q(b), stroke: kind-stroke(k))
    let m = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
    let vertical = calc.abs(a.at(0) - b.at(0)) < 1e-6
    content(q(if vertical { (m.at(0) + 0.3, m.at(1)) } else { (m.at(0), m.at(1) - 0.3) }), angle: if vertical { 90deg } else { 0deg }, text(4pt, weight: "bold", fill: if k == "trimmer" { red } else if k == "edge" { orange } else { blue })[#id · #sp])
  }
  if cores { for (n, P) in rc-walls { if P.len() > 2 { poly(P, fill: luma(90), stroke: none) } else { line(q(P.at(0)), q(P.at(1)), stroke: 4pt + luma(90)) } } }
  for w in sw { line(q(w.a), q(w.b), stroke: 3.4pt + rgb("#5b2a86")); let m = ((w.a.at(0) + w.b.at(0)) / 2, (w.a.at(1) + w.b.at(1)) / 2); content(q(if sw-dir(w) == "y" { (m.at(0) + (if m.at(0) > 7 { -0.45 } else { 0.45 }), m.at(1)) } else { (m.at(0), m.at(1) + 0.42) }), text(3.6pt, weight: "bold", fill: rgb("#5b2a86"), w.id)) }   // R-12: the RC shear walls of the south half
  if show-cols {
    for (id, x, y, l, s, to, n) in cols {
      let ab = added-box(id); if ab != none { rect(q((ab.at(0), ab.at(1))), q((ab.at(2), ab.at(3))), fill: if to.starts-with("FF") { orange } else { red }, stroke: 0.2pt + ink) } else if gf-fins and id.starts-with("F-") { let b = fin-box(x, y); rect(q((b.at(0), b.at(1) - 0.06)), q((b.at(2), b.at(3) + 0.06)), fill: orange, stroke: 0.4pt + ink) } else if to.starts-with("FF") { circle(q((x, y)), radius: 0.22, fill: orange, stroke: none) } else { rect(q((x - 0.2, y - 0.2)), q((x + 0.2, y + 0.2)), fill: ink, stroke: none) }
      if added-box(id) == none { content(q((x + 0.32, y - 0.32)), anchor: "west", text(3.7pt, fill: ink, id)) } else { content(q((x + 0.16, y + 0.2)), anchor: "west", text(2.6pt, fill: red.darken(20%), id)) }
    }
    if ties { for a in planted { rect(q((a.box.at(0), a.box.at(1))), q((a.box.at(2), a.box.at(3))), fill: white, stroke: 0.6pt + red); content(q((a.x + 0.16, a.y + 0.2)), anchor: "west", text(2.6pt, fill: red.darken(20%), a.id)) } }
  }
  content(q((7.15, -1.9)), text(7pt, weight: "bold", title))
  line(q((0, 25)), q((5, 25)), stroke: 1pt + ink); content(q((2.5, 25.45)), text(5pt)[5 m])
})

// ---------- self-checks of the redraw (drawing consistency only) ----------
#let on-line(p, P) = range(P.len()).any(i => { let a = P.at(i); let b = P.at(calc.rem(i + 1, P.len())); let d(u, v) = calc.sqrt(calc.pow(u.at(0) - v.at(0), 2) + calc.pow(u.at(1) - v.at(1), 2)); calc.abs(d(a, p) + d(p, b) - d(a, b)) < 1e-6 })
#let gf-foot(c) = if c.at(0).starts-with("F-") { (if c.at(1) < 6.6 { 4.25 } else { 8.95 }, c.at(2)) } else { (c.at(1), c.at(2)) }   // R-8: a fin is JOINED to the ground-floor wall: its root on the wall line is tested
#let col-off-gf = columns.filter(c => not (GF.any(r => on-line(gf-foot(c), r.P)) or on-line(gf-foot(c), outline)))
#let col-off-ff = columns.filter(c => not c.at(5).starts-with("FF")).filter(c => not (FF.any(r => on-line((c.at(1), c.at(2)), r.P)) or on-line((c.at(1), c.at(2)), outline)))
#assert(col-off-gf.len() == 0, message: "ERROR: columns not on a ground-floor wall line: " + col-off-gf.map(c => c.at(0)).join(", "))
#assert(col-off-ff.len() == 0, message: "ERROR: columns that run to the roof but are not on a first-floor wall line: " + col-off-ff.map(c => c.at(0)).join(", "))
#assert(columns.map(c => c.at(0)).dedup().len() == columns.len() and beams-ff.map(b => b.at(0)).dedup().len() == beams-ff.len() and beams-roof.map(b => b.at(0)).dedup().len() == beams-roof.len(), message: "ERROR: a duplicate column or beam id.")
#let x-east-wall = calc.max(..outline.map(p => p.at(0)))
#assert(columns.all(c => c.at(1) <= x-east-wall + 1e-6) and (beams-ff + beams-roof).all(b => calc.max(b.at(1).at(0), b.at(2).at(0)) <= x-east-wall + 1e-6), message: "ERROR: an element east of the east wall.")
#assert((slabs-ff + slabs-roof).all(s => calc.abs(s.at(0).at(2) - 13.311) > 1e-6), message: "ERROR: a slab bay still stops at V11's east wall x 13.311.")

// ================= PAGE 1 · approach + ground floor (columns, cores, footings) =================
#text(14pt, weight: "bold", fill: green)[Preliminary structural study · Taif / Palm House · V11-idea (R-12, 24 Dec 2026: #shear-walls.len() RC shear walls in the south half · R-11: #added.len() added columns, the RC lift core · R-8: six fin columns · R-5 redraw)]
#h(6pt) #text(7.5pt, fill: gray)[architectural coordination study · every size ASSUMED, to be calculated by the structural engineer · beam depths are TOTAL depths including the slab · CSV coordinates, north up]
#v(1pt)
#block(fill: rgb("#fbe3dd"), inset: 4pt, radius: 2pt, width: 100%)[#text(7.5pt, weight: "bold", fill: red)[ALL CHECKS PASSED means the drawings are consistent; it does not mean strength, deflection or vibration were calculated.]]
#v(2pt)
#grid(columns: (auto, 1fr), column-gutter: 12pt,
  plan([Ground floor · columns (■ to the roof, ● to the first floor, orange bar = FIN), RC walls (dark; purple: R-12)], GF, columns, (), (), (), cores: true, gf-fins: true, sw: shear-walls),
  [
    #H[The idea: a simple RC skeleton, walls on walls]
    - *R-12 (24 Dec 2026, the owner): #shear-walls.len() RC SHEAR WALLS IN THE SOUTH HALF* (SW1–SW8, purple; listed on the page of the added columns, with the #close-pairs.len() close column pairs, not merged).
    - *R-11 (24 Dec 2026, the owner): #added.len() ADDED COLUMNS, all hidden in the walls, none inside a room's floor.* A column at every wall junction (L and T) of both floors: #added.filter(a => a.floors == col-floors.roof).len() from the footing to the roof where the walls stack, #added.filter(a => a.floors == col-floors.gf).len() from the footing to the first-floor slab where only ground-floor walls meet (four of them, *M-W, M-N, M-S, M-E, in the middle of the men's majlis's walls*: its edge beams B8 / B9 are now ≤ 4.70 m), and #planted.len() *tie columns* at first-floor-only junctions (they stand on the beam under their walls, stiffen the block walls and carry nothing). #no-column.len() junctions keep no column (the page of the added columns says why). *The lift shaft is an RC CORE* (shear walls, foundation → roof; its inside clear size #str(calc.round(core.clear.at(0), digits: 3)) × #str(calc.round(core.clear.at(1), digits: 2)) m unchanged). *The free room and the gym are back on the men's majlis column lines x 4.25 / 8.95* (B19 / B-U; roof beams R15 / R16); the south court is 4.70 m wide. *Every size: engineer to confirm.*
    - A *reinforced-concrete frame* (columns, beams, slabs) with *block infill*, as Saudi contractors build every villa. The #columns.len() columns stand on the wall lines, hidden in the walls: #columns.filter(c => not c.at(5).starts-with("FF")).len() run from the footing to the roof; *C12* (2.75, 14.4) stops under the first-floor slab, because on the first floor that point is inside the suite bedroom; *R-8 (22 Dec 2026, the owner): six FIN COLUMNS (R-10: 0.30 × 0.72, 0.72 m out from the wall face; assumed) stand under the 0.50 m projection at x 4.75 and x 8.45, y 7.9 / 13.0 / 16.65: joined to the walls x 4.25 and x 8.95, and continued to the roof inside the first-floor walls, with a pilaster 0.195 m proud of the first-floor wall's face on the same straight face (R-10); they replace C18, C27 and C37; C40 / C41 are new inside the back liwan's south wall (y 19.25).* *No free-standing column in the courtyard, the liwans, the double-height living or the men's majlis.*
    - *R-5 (20 Dec 2026, the S-1 fix T-01): this study is redrawn for the idea.* V11's colonnade (C21–C23), cut wall (C31, C32), B2, B3, B5, B6, B7, B20, B21 and the projection's slab bay are gone; *C33–C36 stand on the east wall x 14.3* (y 10.2 at B-F, y 15.0, y 19.25, y 24.25); *C38 and C39* are new at the step's corners (10.775, 4.3) and (14.3, 4.3); B8, B9 and the east slab bays run to x 14.3; *B12 and B-X run on to the riwaq line x 4.25*.
    - *R-8 (22 Dec 2026, the owner's decision): NO CANTILEVER.* The first-floor walls on x 4.75 and x 8.45 stand on *edge beams from fin to fin* (B-H, B-J: 5.10 + 3.65 m; then the flush bands B-Y / B-V, 2.60 m, to C40 / C41); the roof's courtyard lines are *R13 / R14 on the continued fin columns: every roof bay ≤ 6.5 m* (the upstand girders and the columns stopping under the slab are gone). Between the fins the 0.50 m strip under the projection is open: the same floor finish, recessed warm lights (IP65, 2700 K) in the soffit, a drip edge on the outer edge. *The suite bath and the dressing reach x 3.525* (B-Z new under their east wall, B13 run on). · R-7: the 0.50 m inward projection itself (x 4.75 / x 8.45, y 7.9–24.25); B19 / B-U and B-G moved with it.
    - *Spans (R-11): no beam bay over 5.7 m.* The two courtyard lines are propped by the fins (5.10 · 3.65 · 2.60 m; were 6.50 and 6.25): the longest first-floor bay and the longest roof bay are the stair bay on x 2.75 (5.7 m). With the added columns the east wall's bays are 5.0 · 0.9 · 4.8 · 4.25 · 5.0 m at the roof (R-8: 5.9 · 4.8 · 4.25 · 5.0), the men's majlis's edge beams 2.675 + 2.675 m east of x 8.95 (were 5.35).
    - *Slabs:* solid 0.20 m where the spans are small (the west band, the riwaq, the women's majlis roof, the liwans); hollow-block *ribbed 0.30 m* (25+5) for the east band (5.35 m wide, 4.15–4.25 m spans); *the men's majlis roof 0.35 m deep (R-6, owner), 5.0 m, with NO drop beam under it.* The double-height living and the loggia are roofed by one *flat solid slab 0.22 m* with no beam in the void.
    - *Foundations (assumed):* isolated pad footings ≈ 1.5 × 1.5 m under the columns, strip footings under the RC boxes, RC tie beams on the column lines at ground level; the lift pit; the malqaf chamber's pad. *No soil report* (X9).
    #v(3pt)
    #H[Balanced stiffness · a proposal, NOT calculated]
    - *West (R-11, owner): the lift shaft is an RC CORE* (W1: shear walls #str(core.t) m, the west one in the #str(core.t-west) outer wall, from #core.from to #core.to; x 0–2.25 · y 4.7–6.9, the door 1.00 m in its east wall, a 0.50 m wing on y 6.9 to the column J11), beside the stair's walls: a stiff core at x 0–2.75.
    - *East, to match it:* the solid laundry wall on x 8.95 (W3) and the step wall on y 4.3 (W4) are proposed as RC walls 0.20 m.
    - *Why:* the plan is 14.3 × 25.25 m with a notch at the north-east; with stiff elements only on the west, wind and earthquake would tend to twist it. The seismic design category for Taif and the wind case are the engineer's, from SBC 301 (chapters 11–23 and 26–31): *not assessed here*. *R-12 (owner): SW1–SW8 add stiff walls in the south half, in both directions; the balance is a count of wall lengths (g2, T-01 l), NOT a calculation: the engineer's.*
    #v(3pt)
    #H[Column lines and spans]
    #table(columns: (auto, 1fr, auto), stroke: none, inset: 2pt, fill: (_, y) => if calc.even(y) { rgb("#efece4") },
      [*Line*], [*Columns at y (or x)*], [*Spans (m)*],
      [x 0 and x 2.75], [y −1 · 4.7 · 7.9 · 10.4 · 14.4 · 19.25 · 24.25 (C12 on x 2.75 to the first floor only)], [5.7 · 3.2 · 2.5 · 4.0 · 4.85 · 5.0],
      [x 4.25], [y −1 · *2.3 (J1)* · 3.0 · *5.1 (J7)* · 6.5 · the fins' roots 7.9 · 13.0 · 16.65 · 19.25 · 24.25], [3.3 · 0.7 · 2.1 · 1.4 · 1.4 · 5.1 · 3.65 · 2.6 · 5.0],
      [x 8.95], [y −1 · *2.3 (J2)* · 3.0 · *4.3 (J4)* · *5.5 (J8)* · 6.5 · the fins' roots 7.9 · 13.0 · 16.65 · 19.25 · 24.25], [3.3 · 0.7 · 1.3 · 1.2 · 1.0 · 1.4 · 5.1 · 3.65 · 2.6 · 5.0],
      [*x 4.75 and x 8.45 (R-8)*], [the fin columns at y 7.9 · 13.0 · 16.65 · C40 / C41 inside the wall y 19.25 (*R-11: the two lines END there*; south of it the free room's and the gym's walls and the roof beams R15 / R16 are on x 4.25 / 8.95)], [5.1 · 3.65 · 2.6],
      [the step], [(10.775, −1) · *J3 (10.775, 2.3)* · (10.775, 4.3) · *J5 (12.2, 4.3)* · *J6 (12.875, 4.3)* · (14.3, 4.3)], [3.3 · 2.0 · 1.425 · 0.675 · 1.425],
      [x 14.3 (the east wall)], [y 4.3 · *9.3 (J12)* · 10.2 · 15.0 · 19.25 · 24.25; to the first floor only: *J21 (y 6.0)*, *M-E (y 21.75)*], [5.0 · 0.9 · 4.8 · 4.25 · 5.0],
      [y −1 (cross)], [x 0 · 2.75 · 4.25 · 8.95 · 10.775], [2.75 · 1.5 · 4.7 · 1.825],
      [y 19.25 and y 24.25 (cross)], [x 0 · 2.75 · 4.25 · 8.95 · 14.3; to the first floor only: *J31 (1.5, 19.25)*, *M-N / M-S (x 11.625)*], [2.75 · 1.5 · 4.7 · 5.35 (2.675 + 2.675 at the first floor)],
      [*R-11: the added columns*], [#added.len() more on the wall lines (J1–J32, M-W / M-N / M-S / M-E, the tie columns P1–P12): the page "R-11 · the added columns"], [the bays in the beam tables],
      [y 6.5 (cross)], [x 4.25 · 8.95 (nothing between: the liwan is free)], [4.7],
      [y 7.9 · 13.0 · 16.65 (cross, R-8)], [the fins at x 4.75 · 8.45 (nothing between: the courtyard and the living are free)], [3.7 on axes · 3.06 between the fins (R-10)],
    )
  ],
)

// ================= PAGE 2 · first-floor slab and beams =================
#pagebreak()
#text(12pt, weight: "bold", fill: green)[First-floor slab (+3.40 … +3.60) · beams and slab directions · the idea]
#h(6pt) #text(7pt, fill: gray)[blue = drop beams · dashed = hidden beams (slab depth) · orange = edge beams (upstands, flush soffit) · red = stair trimmers · green arrows = slab span · sizes width × depth, assumed · white = no slab]
#v(2pt)
#grid(columns: (auto, 1fr), column-gutter: 12pt,
  plan([First-floor slab · #beams-ff.len() beams], FF, columns, beams-ff, slabs-ff, voids-ff, ties: true, sw: shear-walls),
  [
    #set text(5.6pt)
    #table(columns: (auto, auto, 1fr, 1.6fr), stroke: none, inset: 1.6pt, fill: (_, y) => if calc.even(y) { rgb("#efece4") },
      [*Beam*], [*Span (m)*], [*Size, assumed*], [*Carries / note (the newest first; the history is kept)*],
      ..beams-ff.map(((id, a, b, sp, sz, k, n)) => ([*#id*], [#sp], [#sz], [#n])).flatten())
  ],
)
#v(2pt)
#H[First-floor walls and what carries them (measured line by line in studies/g2\_structure.typ)]
#table(columns: (1fr, 1fr), stroke: none, inset: 1.8pt, fill: (_, y) => if calc.even(y) { rgb("#efece4") },
  [*On a ground-floor wall (wall on wall)*], [*Nothing below → a beam (no light partition on the slab is counted)*],
  [the outer walls (x 0, y −1, the step, x 14.3, y 24.25); x 2.75 at the stair and the linen store; the lift's walls; y 6.9; the riwaq line x 4.25 north of y 5.1; x 8.95 at the laundry; y 15.0 (kitchen / dining under bedroom 2 / family living); y 19.25 from x 1.5 east],
  [*R-8: x 4.75 and x 8.45, y 7.9–16.65* → *the edge beams B-H / B-J, fin to fin* (no cantilever), *y 16.65–19.25* → *B-Y / B-V* (flush bands, fin → C40 / C41), *south of y 19.25* → *B19 / B-U (R-11: on x 4.25 / 8.95, the majlis column lines C19 – C20 and C28 – C29)*; *x 3.525* → *B-Z* (new: the suite bath's and the dressing's east wall); *y 10.4* → *B13* (run on to B-Z); *y 7.9, x 0–2.75* → *B12*; *x 9.65* → *B-G* · *y 2.3* → *B-W / B-T*; *y 4.3* → *B-O*; *x 7.75* → *B-P*; *y 6.5* → *B-Q / B-R*; *y 7.9* → *B12* (over the riwaq, R-5) and *B2′*; *y 12.9* → *B-X* (to x 4.75, R-8); *y 10.2* → *B-F*; *x 10.35* → *B-E*; *y 5.5* → *B-C*; *x 12.2* → *B-S*; *y 19.25 x 0–1.5* → *B22*],
)

// ================= PAGE 3 · roof =================
#pagebreak()
#text(12pt, weight: "bold", fill: green)[Roof slab (+7.00 … +7.20) · beams and slab directions · the idea (R-11: R15 / R16 on x 4.25 / 8.95 south of y 19.25, every beam bay ≤ 5.7 m · R-8: R13 / R14 on the fin columns · R-5 redraw: a proposal, assumed)]
#h(6pt) #text(7pt, fill: gray)[holes (R-7: 3.70 wide): the courtyard sky (x 4.75–8.45 × y 7.9–13.0), the south court (R-11: x 4.25–8.95 × y 19.25–24.25, 4.70 wide), the malqaf shaft and (R-11) a 1.20 × 1.20 m roof-light opening over the kids' room · the double-height living and the loggia under one flat slab, no beam in the void · the roofline, parapets, falls, drainage and the malqaf head: the roof group (studies/roof.typ, S-3)]
#v(2pt)
#grid(columns: (auto, 1fr), column-gutter: 12pt,
  plan([Roof slab · #beams-roof.len() beams], FF, columns.filter(c => not c.at(5).starts-with("FF")), beams-roof, slabs-roof, voids-roof, ties: true, sw: shear-walls.filter(w => w.to == "roof")),
  [
    #set text(5.8pt)
    #table(columns: (auto, auto, 1fr, 1.5fr), stroke: none, inset: 1.8pt, fill: (_, y) => if calc.even(y) { rgb("#efece4") },
      [*Beam*], [*Span (m)*], [*Size, assumed*], [*Carries / note*],
      ..beams-roof.map(((id, a, b, sp, sz, k, n)) => ([*#id*], [#sp], [#sz], [#n])).flatten())
    #v(3pt)
    #H[Roof slab bays]
    #table(columns: (auto, auto, auto, 1.4fr), stroke: none, inset: 1.6pt, fill: (_, y) => if calc.even(y) { rgb("#efece4") },
      [*Bay (x0 y0 – x1 y1)*], [*Type*], [*Span*], [*Note*],
      ..slabs-roof.map(((b, t, th, d, n)) => ([#r3(b.at(0)) #r3(b.at(1)) – #r3(b.at(2)) #r3(b.at(3))], [#t #th], [#d], [#n])).flatten())
  ],
)
#pagebreak()
#H[First-floor slab bays]
#set text(6.6pt)
#table(columns: (auto, auto, auto, 1.6fr), stroke: none, inset: 1.6pt, fill: (_, y) => if calc.even(y) { rgb("#efece4") },
  [*Bay (x0 y0 – x1 y1)*], [*Type*], [*Span*], [*Note*],
  ..slabs-ff.map(((b, t, th, d, n)) => ([#r3(b.at(0)) #r3(b.at(1)) – #r3(b.at(2)) #r3(b.at(3))], [#t #th], [#d], [#n])).flatten())
#v(4pt)
#H[R-11 (24 Dec 2026, owner) · the added columns · #added.len() · all hidden in the walls · EVERY SIZE: ENGINEER TO CONFIRM]
#text(6.4pt)[Each column's footprint lies inside its wall's thickness (0.20 inner, 0.25 outer): none is thicker than its wall, none stands on a room's floor. If the engineer wants 0.25 in a 0.20 wall: the smallest finish fix is 25 mm more plaster on each face of that wall (or 0.25 block on that one line). *GF → roof:* the walls stack on both floors. *GF → first-floor slab:* above it is a room's floor, a door or a window. *FF → roof (tie column):* a first-floor-only junction: the column stands on the beam under its walls, stiffens the block walls and carries nothing (no span is counted on it). The minimum column size in SBC 304: to verify.]
#v(2pt)
#set text(5.9pt)
#table(columns: (auto, auto, auto, auto, auto, auto, 1fr, 1.5fr), stroke: none, inset: 1.5pt, fill: (_, y) => if calc.even(y) { rgb("#efece4") },
  [*Id*], [*x*], [*y*], [*Size (assumed)*], [*Floors*], [*Group*], [*In the wall*], [*Note*],
  ..added.map(a => ([*#a.id*], [#a.x], [#a.y], [#a.size], [#a.floors], [#a.group], [#a.line], [#a.note])).flatten())
#v(2pt)
#text(6.2pt)[*Junctions left WITHOUT a column (#no-column.len()):* #no-column.map(((p, why)) => [(#p.at(0), #p.at(1)): #why]).join([ · ])]
#v(3pt)
#H[R-12 (24 Dec 2026, owner) · column pairs closer than 1.0 m · #close-pairs.len() · NOT merged · ENGINEER MAY MERGE]
#set text(5.9pt)
#table(columns: (auto, auto, auto, auto, auto, 1fr), stroke: none, inset: 1.5pt, fill: (_, y) => if calc.even(y) { rgb("#efece4") },
  [*Pair*], [*First (x, y)*], [*Second (x, y)*], [*Apart (centres)*], [*On the wall line*], [*For the engineer*],
  ..close-pairs.map(((a, b, d)) => { let A = col-of(a); let B = col-of(b); ([*#a – #b*], [#A.at(1), #A.at(2) · #A.at(4).split(" ").first()], [#B.at(1), #B.at(2) · #B.at(4).split(" ").first()], [#str(calc.round(d, digits: 3)) m], [#(if calc.abs(A.at(1) - B.at(1)) < 1e-6 { "x " + str(A.at(1)) } else if calc.abs(A.at(2) - B.at(2)) < 1e-6 { "y " + str(A.at(2)) } else { "across a corner" })], [engineer may merge (one wall-column or one footing); drawn as two]) }).flatten())
#v(3pt)
#H[R-12 (24 Dec 2026, owner) · RC shear walls in the south half · #shear-walls.len() · on solid wall stretches, no opening cut or moved · ENGINEER TO CONFIRM]
#table(columns: (auto, auto, auto, auto, auto, auto, 1.3fr, 1.3fr), stroke: none, inset: 1.5pt, fill: (_, y) => if calc.even(y) { rgb("#efece4") },
  [*Id*], [*Runs*], [*From – to*], [*Length*], [*Thickness*], [*Floors*], [*The wall*], [*Note*],
  ..shear-walls.map(w => ([*#w.id*], [#(if sw-dir(w) == "x" { "east–west" } else { "north–south" })], [(#w.a.at(0), #w.a.at(1)) – (#w.b.at(0), #w.b.at(1))], [#str(calc.round(sw-len(w), digits: 2)) m], [#str(w.t) m], [#sw-floors.at(w.to)], [#w.line], [#w.note])).flatten())
#text(6.2pt)[East–west #str(calc.round(sw-total("x"), digits: 2)) m (#str(calc.round(sw-total("x", to: "roof"), digits: 2)) m of it to the roof), north–south #str(calc.round(sw-total("y"), digits: 2)) m (#str(calc.round(sw-total("y", to: "roof"), digits: 2)) m to the roof). Each is as thick as the wall drawn: nothing shows in a room. Checked: no door, window or opening in any of them on the floors it passes (studies/r8\_fins.typ); each on a wall line of every floor it passes (studies/g2\_structure.typ). No pipe chases in them. The thickness, the steel, the boundary elements, the footings and how many are needed: the engineer.]
#set text(7.2pt)

// ================= PAGE 4 · sections =================
#pagebreak()
#text(12pt, weight: "bold", fill: green)[Sections · the idea · schematic, levels to confirm]
#h(6pt) #text(7pt, fill: gray)[A east–west through the office, the riwaq, the courtyard and the kitchen (y 10.0) · B east–west through the living's double height and the dining (y 15.8) · C north–south through the middle band (x 6.6) · orange = upstand / edge beams · blue = drop beams · *R-8: the fins (orange outline) under the 0.50 m projection, their columns continued inside the first-floor walls (dashed)*]
#let glass = rgb("#1f7a99")
#let sec(length: 0.78cm, cut, body) = cetz.canvas(length: length, {
  import cetz.draw: *
  let T(p, t, size: 4.6pt, fill: ink, anchor: "center") = content(p, anchor: anchor, text(size, fill: fill, t))
  let slab(x0, x1, z, t: lvl.slab) = rect((x0, z - t), (x1, z), fill: luma(120), stroke: none)
  let beam(x, z, w, d, col: blue) = rect((x - w / 2, z - d), (x + w / 2, z - lvl.slab), fill: col, stroke: none)   // d = TOTAL depth incl. the slab
  let col(x, z0, z1) = rect((x - 0.15, z0), (x + 0.15, z1), fill: ink, stroke: none)
  let wall(x, z0, z1, t: 0.2) = rect((x - t / 2, z0), (x + t / 2, z1), fill: luma(200), stroke: 0.3pt + luma(120))
  let up(x, z, w, d) = rect((x - w / 2, z - lvl.slab), (x + w / 2, z - lvl.slab + d + lvl.slab), fill: orange, stroke: none)   // an upstand: d above the slab's top, the soffit flush with the slab's
  line((-1, 0), (15.4, 0), stroke: 0.8pt + ink)
  for (z, l) in ((0, [±0.00]), (3.6, [+3.60]), (7.2, [+7.20])) { line((-0.9, z), (-0.3, z), stroke: 0.4pt + gray); T((-1.0, z), l, size: 4.2pt, fill: gray, anchor: "east") }
  body(slab, beam, col, wall, T, up)
  T((-1, -0.6), [W], anchor: "west"); T((15.4, -0.6), [E], anchor: "east")
  T((7.15, 8.6), cut, size: 6pt)
})
#let ew = (0, 2.75, 4.25, 8.95, 14.3)
#grid(columns: (1fr, 1fr), column-gutter: 8pt, row-gutter: 4pt,
  sec([A · y 10.0: office · riwaq · courtyard (open to the sky) · kitchen], (slab, beam, col, wall, T, up) => {
    import cetz.draw: *
    slab(-0.125, 14.425, 0)
    for x in (0, 2.75, 14.3) { col(x, 0, 7.0) }; for x in (4.25, 8.95) { col(x, 0, 3.4) }
    for (a, b) in ((4.35, 5.07), (8.13, 8.85)) { rect((a, 0), (b, 3.4), fill: orange.lighten(60%), stroke: 0.5pt + orange) }   // R-8: the fins (beyond the cut)
    for x in (0, 2.75, 8.95, 14.3) { wall(x, 0, 3.4, t: if x == 0 or x == 14.3 { 0.25 } else { 0.2 }) }
    T((4.55, -0.4), [fins F-W1 / F-W2 beyond], size: 3.6pt, fill: orange); T((8.65, -0.4), [fins F-E1 / F-E2 beyond], size: 3.6pt, fill: orange); T((14.3, -0.4), [C33 (y 10.2)], size: 3.6pt)
    // the first-floor slab: the west band and the riwaq to x 4.25, the east band from x 8.95 (NO projection: the sky is 4.70 m on the wall centre lines)
    slab(-0.125, 4.875, 3.6); slab(8.325, 8.825, 3.6); slab(8.825, 14.425, 3.6, t: 0.3)
    beam(4.25, 3.6, 0.25, 0.5); T((4.0, 2.95), [B4 0.50 total · soffit +3.10], size: 3.8pt, fill: blue, anchor: "east"); beam(4.75, 3.6, 0.25, 0.5, col: orange); beam(8.45, 3.6, 0.25, 0.5, col: orange)
    beam(9.65, 3.6, 0.30, 0.6); T((9.9, 2.35), [B-G (x 9.65, R-7) 0.30 × 0.60 · soffit +3.00 (B-F across, the same)], size: 3.8pt, fill: blue, anchor: "west")
    line((9.05, 2.95), (14.175, 2.95), stroke: (paint: red, thickness: 0.6pt, dash: "dashed")); T((12.3, 2.8), [kitchen gypsum ceiling +2.95 (R-6)\ 0.05 under the two soffits], size: 3.6pt, fill: red)
    for x in (0, 2.75, 4.75, 8.45, 9.65, 14.3) { wall(if x == 2.75 { 3.525 } else { x }, 3.6, 7.0, t: if x == 0 or x == 14.3 or x == 4.75 or x == 8.45 { 0.25 } else { 0.2 }) }
    for (a, b) in ((4.625, 4.875), (8.325, 8.575)) { rect((a, 3.6), (b, 7.0), fill: none, stroke: (paint: ink, thickness: 0.5pt, dash: "dashed")) }; for (a, b) in ((4.875, 5.07), (8.13, 8.325)) { rect((a, 3.6), (b, 7.65), fill: orange.lighten(60%), stroke: 0.5pt + orange) }; T((6.6, 6.2), [R-10: the pilasters 0.195 proud to the roof · 3.06 between them], size: 3.4pt, fill: orange)   // R-8: the fin columns continued inside the first-floor walls
    T((1.375, 1.7), [office], size: 4pt); T((3.5, 1.7), [riwaq], size: 4pt); T((6.6, 1.0), [courtyard · open], size: 4.2pt, fill: blue); T((11.6, 1.5), [kitchen], size: 4pt)
    T((1.775, 5.3), [suite bath (x 0–3.525, R-9)], size: 4pt); T((4.15, 5.3), [suite\ pass.], size: 3.2pt); T((9.05, 5.3), [east\ gallery], size: 3.4pt); T((12.2, 5.3), [bedroom 1], size: 4pt)
    T((6.6, 5.0), [opening 3.70 (R-7: 0.50 in each side)], size: 4.2pt, fill: blue); T((6.6, 3.85), [R-8: edge beams B-H / B-J fin to fin · NO cantilever\ drip edge · IP65 2700 K soffit lights · open strip below], size: 3.4pt, fill: orange)
    slab(-0.125, 4.875, 7.2); slab(8.325, 14.425, 7.2, t: 0.3)
    beam(4.75, 7.2, 0.25, 0.5); T((4.5, 7.45), [R13 on the fin columns (bays ≤ 5.10 m)], size: 3.8pt, fill: blue, anchor: "east"); beam(8.45, 7.2, 0.25, 0.5); T((8.7, 7.45), [R14 · ribbed 0.30, 5.85 m to the east wall], size: 3.8pt, fill: blue, anchor: "west")
  }),
  sec([B · y 15.8: office · riwaq · living (double height) · dining], (slab, beam, col, wall, T, up) => {
    import cetz.draw: *
    slab(-0.125, 14.425, 0)
    for x in (0, 2.75, 14.3) { col(x, 0, 7.0) }; for x in (4.25, 8.95) { col(x, 0, 3.4) }
    for (a, b) in ((4.35, 5.07), (8.13, 8.85)) { rect((a, 0), (b, 3.4), fill: orange.lighten(60%), stroke: 0.5pt + orange) }   // R-8: the fins (beyond the cut)
    for x in (0, 2.75, 14.3) { wall(x, 0, 3.4, t: if x == 0 or x == 14.3 { 0.25 } else { 0.2 }) }
    T((4.55, -0.4), [fins F-W2 / F-W3 beyond], size: 3.6pt, fill: orange); T((8.65, -0.4), [fins F-E2 / F-E3 beyond], size: 3.6pt, fill: orange)
    slab(-0.125, 4.875, 3.6); slab(8.325, 8.825, 3.6); slab(8.825, 14.425, 3.6, t: 0.3)
    beam(4.25, 3.6, 0.25, 0.5); T((4.0, 2.95), [B4], size: 3.8pt, fill: blue, anchor: "east"); beam(4.75, 3.6, 0.25, 0.5, col: orange); beam(8.45, 3.6, 0.25, 0.5, col: orange); T((6.6, 3.3), [B-H / B-J on the fins (R-8)], size: 3.4pt, fill: orange)
    beam(8.95, 3.6, 0.25, 0.4); T((9.2, 3.05), [B-M 0.40 total · soffit +3.20, over the dining's opening (y 15–16.65)], size: 3.8pt, fill: blue, anchor: "west")
    for x in (0, 4.75, 8.45, 14.3) { wall(x, 3.6, 7.0, t: 0.25) }
    for (a, b) in ((4.625, 4.875), (8.325, 8.575)) { rect((a, 3.6), (b, 7.0), fill: none, stroke: (paint: ink, thickness: 0.5pt, dash: "dashed")) }; for (a, b) in ((4.875, 5.07), (8.13, 8.325)) { rect((a, 3.6), (b, 6.98), fill: orange.lighten(60%), stroke: 0.5pt + orange) }   // R-8: the fin columns continued inside the first-floor walls
    T((1.375, 1.7), [office], size: 4pt); T((3.5, 1.7), [riwaq], size: 4pt); T((6.6, 2.4), [living · double height], size: 4.4pt); T((11.6, 1.7), [dining], size: 4pt)
    T((2.1, 5.3), [suite bedroom\ (4.75 m, no column inside: C12 stops below,\ the fin columns are in its east wall)], size: 3.8pt); T((11.6, 5.3), [family living], size: 4pt)
    slab(-0.125, 4.875, 7.2); slab(4.875, 8.325, 7.2, t: 0.22); slab(8.325, 14.425, 7.2, t: 0.3)
    beam(4.75, 7.2, 0.25, 0.5); beam(8.45, 7.2, 0.25, 0.5); T((6.6, 6.6), [roof: flat solid 0.22, 3.70 m between R13 and R14 (R-8)], size: 3.8pt, fill: green); T((6.6, 4.6), [void 3.70 above +3.60 (R-7)], size: 4pt, fill: blue)
  }),
)
#v(4pt)
#cetz.canvas(length: 0.93cm, {
  import cetz.draw: *
  let T(p, t, size: 4.6pt, fill: ink, anchor: "center") = content(p, anchor: anchor, text(size, fill: fill, t))
  let slab(y0, y1, z, t: lvl.slab) = rect((y0, z - t), (y1, z), fill: luma(120), stroke: none)
  let beam(y, z, w, d, col: blue) = rect((y - w / 2, z - d), (y + w / 2, z - lvl.slab), fill: col, stroke: none)   // d = TOTAL depth
  let up(y, z, w, d) = rect((y - w / 2, z - lvl.slab), (y + w / 2, z + d), fill: orange, stroke: none)               // an upstand: d above the slab's top
  let wall(y, z0, z1, t: 0.2) = rect((y - t / 2, z0), (y + t / 2, z1), fill: luma(200), stroke: 0.3pt + luma(120))
  line((-2, 0), (25.3, 0), stroke: 0.8pt + ink)
  for (z, l) in ((0, [±0.00]), (3.6, [+3.60]), (7.2, [+7.20])) { T((-2.0, z), l, size: 4.2pt, fill: gray, anchor: "east") }
  slab(-1.125, 24.375, 0)
  // ground floor
  for y in (-1.0, 5.1, 19.25, 24.25) { wall(y, 0, 3.4, t: if y == -1.0 or y == 24.25 { 0.25 } else { 0.2 }) }
  line((13.0, 0), (13.0, 7.0), stroke: 1.6pt + glass); T((13.15, 1.4), [courtyard / living wall\ (7 m, between the fins F-W2 – F-E2)], size: 3.4pt, fill: glass, anchor: "west")
  for y in (7.9, 13.0, 16.65) { rect((y - 0.15, 0), (y + 0.15, 7.0), fill: none, stroke: (paint: orange, thickness: 0.7pt, dash: "dashed")) }; T((7.9, -0.35), [fins beyond (east: F-E1 · F-E2 · F-E3), 0.30 thick · R-10: proud to the roof], size: 3.4pt, fill: orange, anchor: "west")
  T((2.05, 1.5), [women's majlis]); T((6.5, 1.5), [north liwan]); T((10.45, 1.0), [courtyard · open], fill: blue); T((14.9, 2.6), [living\ double height]); T((17.95, 1.5), [back liwan]); T((21.75, 1.5), [men's majlis])
  // first-floor slab: y −1 … 7.9 (to B2′) and y 16.65 (B3′) … 24.25
  slab(-1.125, 7.9, 3.6); slab(16.65, 19.25, 3.6); slab(19.25, 24.375, 3.6, t: 0.35)
  beam(2.3, 3.6, 0.25, 0.4); T((2.3, 3.05), [B-W], size: 3.6pt, fill: blue); beam(4.3, 3.6, 0.25, 0.4); T((4.3, 3.05), [B-O · soffit +3.20], size: 3.6pt, fill: blue)
  up(6.5, 3.6, 0.25, 0.5); T((6.5, 3.2), [B-Q], size: 3.6pt, fill: orange); up(7.9, 3.6, 0.25, 0.5); T((8.05, 3.2), [B2′ upstand · soffit +3.40 flush], size: 3.6pt, fill: orange, anchor: "west")
  up(16.65, 3.6, 0.25, 0.5); T((16.5, 3.2), [B3′ upstand · flush], size: 3.6pt, fill: orange, anchor: "east")
  beam(19.25, 3.6, 0.25, 0.45); T((19.5, 3.0), [B8], size: 3.6pt, fill: blue, anchor: "west")
  T((21.75, 3.95), [majlis roof: 0.35 deep (R-6), ribs N–S 5.0 m, no drop beam · soffit +3.25], size: 3.6pt, fill: green)
  // first floor
  wall(-1.0, 3.6, 7.0, t: 0.25); wall(2.3, 3.6, 7.0); wall(6.5, 4.1, 7.0); wall(7.9, 4.1, 7.0); wall(24.25, 3.6, 7.0, t: 0.25)
  T((0.65, 5.3), [bedroom 3]); T((4.4, 5.3), [kids' room]); T((7.2, 5.6), [north\ gallery], size: 3.6pt); T((10.45, 5.3), [sky 5.10 × 3.70 (R-7)], fill: blue); T((14.9, 5.6), [void]); T((17.95, 5.3), [loggia]); T((21.75, 5.3), [south court · open], fill: blue)
  line((16.65, 4.1), (16.65, 6.0), stroke: 1.2pt + glass); line((16.52, 3.6), (16.52, 4.7), stroke: 1.4pt + rgb("#7a3fa0")); T((16.4, 4.9), [fixed guard +1.10\ (E-08, R-5)], size: 3.4pt, fill: rgb("#7a3fa0"), anchor: "east"); T((16.8, 6.25), [folding doors], size: 3.4pt, fill: glass, anchor: "west")
  // roof: y −1 … 7.9 and y 13.0 … 19.25 (one flat slab over the void and the loggia)
  slab(-1.125, 7.9, 7.2); slab(13.0, 19.25, 7.2, t: 0.22)
  beam(7.9, 7.2, 0.25, 0.45); T((7.9, 6.55), [R1], size: 3.8pt, fill: orange); beam(13.0, 7.2, 0.25, 0.45); T((12.75, 6.55), [R2], size: 3.8pt, fill: orange, anchor: "east")
  beam(19.25, 7.2, 0.25, 0.5); T((19.5, 6.5), [R5 · soffit +6.70], size: 3.6pt, fill: blue, anchor: "west"); beam(24.25, 7.2, 0.25, 0.6); T((24.0, 6.4), [R8 frame], size: 3.6pt, fill: blue, anchor: "east")
  T((16.1, 6.75), [roof flat 0.22, clean], size: 3.6pt, fill: green)
  T((-2, -0.6), [N], anchor: "west"); T((25.3, -0.6), [S], anchor: "east"); T((11.6, 8.4), [C · x 6.6: women's majlis · north liwan · courtyard · double-height living · back liwan / loggia · men's majlis / south court], size: 6pt)
})


// ================= PAGE 5 · the stair =================
#pagebreak()
#text(12pt, weight: "bold", fill: green)[The stair (R-4b, 9 Dec 2026: OPTION A, going 0.30 in the same well · R-2: flipped north–south, start and arrival at its SOUTH end) · plan at the first-floor opening and section · all sizes assumed]
#h(6pt) #text(7pt, fill: gray)[*R-4b (9 Dec 2026, owner; option A of studies/r4a\_review.typ): the going 0.28 → 0.30 in the SAME well (CSV x 0–2.75 × y −1.0–4.7): 22 risers × 0.1636, 10 goings per flight = 3.00 m; the start / arrival strip 1.23 (CSV y 3.375–4.6; was 1.43); the first / top riser and the trimmer B18′ 0.20 south (own y 3.55 and 3.45); B16′ unchanged; nothing outside the well moves. Under the stair: a UTILITY + STORAGE room with the electrical panel only (west wall, full height under the arrival strip), one empty conduit from the roof and a reserved wall space; the rest storage; NO batteries, inverter, manifold or heater; its door 0.90 at CSV y 3.45–4.35.* *R-2 (6 Dec 2026, owner): the same stair FLIPPED NORTH–SOUTH in the well CSV y −1.0–4.7 (R-1): the start (GF) and the arrival (FF) strip at its SOUTH end beside the lift (CSV y 3.175–4.6), the flights CSV y 0.375–3.175, the half landing at the NORTH end on the outer wall (CSV y −0.875–0.375); the lower flight still on the east (riwaq) half. The plan is drawn MIRRORED to the new position (north up); the y values in the labels and in the text are still the stair's own co-ordinates: CSV y = 6.925 − y. Clear length 5.475 m, the strip 1.425 m. Under the stair: the UTILITY + STORAGE room (the panel, the heater, the manifold in the west half: full height under the arrival strip, ≥ 2.0 m under the upper flight for 2.2 m; the batteries + inverter under the half landing, 1.65 m), ONE door 0.90 on the split line in the start strip, from the riwaq; a coat / shoe cupboard under the half landing's east end; the north windows light the half landing.* well x 0–2.75 · y 2.2–7.9 (wall centre lines) · 22 risers × 0.164 = 3.60 m · goings 0.28 · two flights side by side · R-2: the lower flight on the EAST half starts at the SOUTH end off the riwaq beside the lift, the half landing at the NORTH end, the upper flight on the west half arrives at the SOUTH end beside the lift door · headroom measured to the beam soffits]
#v(2pt)
#let st = (x0: 0.125, x1: 2.65, y0: 2.325, y1: 7.80, land: 6.55, top: 3.55, split: 1.3875, gap: 0.10, r: 3.6 / 22, g: 0.30, b16: 5.25, b17: 1.4875, b18: 3.45, dir: 1, lower_e: 1)   // R-4b (9 Dec 2026, option A): g 0.28 → 0.30, top 3.75 → 3.55, b18 3.65 → 3.45; y0 2.30 → 2.325 (the south wall's face is CSV y 4.6 = own 2.325: the clear length is 5.475, not the 5.50 of the first note) · FLIPPED, option B (owner, 2 Nov 2026; studies/stair_flip.typ): the lower flight on the EAST half rises SOUTH (dir +1) from the first riser y 3.75 to the half landing y 6.55–7.80; the upper flight on the west half returns north to the top riser y 3.75; the arrival / start strip y 2.30–3.75
#let st-lo = (st.split + st.gap / 2, st.x1)      // the lower flight (east)
#let st-up = (st.x0, st.split - st.gap / 2)      // the upper flight (west)
#let st-first = st.top                           // the first riser line (GF) = the top riser line (FF): 3.55 (R-4b; was 3.75)
#grid(columns: (auto, auto, 1fr), column-gutter: 14pt,
  cetz.canvas(length: 1.5cm, {
    import cetz.draw: *
    let q(p) = (p.at(0), p.at(1) - 10.1)   // R-2 (6 Dec 2026): the plan MIRRORED north–south about the well's middle (own y 5.05): the half landing (own y 6.55–7.80) drawn at the top = north, the start / arrival strip at the bottom = south, beside the lift
    let T(p, t, size: 4.4pt, fill: ink, anchor: "center", angle: 0deg) = content(q(p), anchor: anchor, angle: angle, text(size, fill: fill, t))
    // walls (centre lines x 0, 2.75; y 2.2, 7.9) and the clear well
    rect(q((-0.125, 2.125)), q((0.125, 8.0)), fill: luma(190), stroke: none)
    rect(q((-0.125, 2.125)), q((2.85, 2.325)), fill: luma(190), stroke: none); rect(q((-0.125, 7.8)), q((2.85, 8.0)), fill: luma(190), stroke: none)
    rect(q((2.65, 2.125)), q((2.85, 2.325)), fill: luma(190), stroke: none); rect(q((2.65, st.land)), q((2.85, 8.0)), fill: luma(190), stroke: none)
    line(q((2.75, st.y0)), q((2.75, st-first)), stroke: (paint: luma(120), dash: "dashed", thickness: 0.6pt)); T((2.95, 2.94), [arrival → hall (FF) · start ← riwaq (GF)], size: 3.2pt, angle: 90deg)
    line(q((2.72, st-first)), q((2.72, st.land)), stroke: 1.2pt + luma(60)); T((2.95, 5.15), [balustrade 0.90 on the riwaq (GF) · railing 1.10 (FF)], size: 3.2pt, angle: 90deg)
    // FF slab (grey) and the opening (white): the slab over the arrival strip (full width) and over the lower flight's treads 1–6 (east half, to B16′)
    rect(q((st.x0, st.y0)), q((st.x1, st.y1)), fill: luma(225), stroke: none)
    rect(q((st-up.at(0), st-first)), q((st-up.at(1), st.y1)), fill: white, stroke: 0.4pt + ink)
    rect(q((st-lo.at(0), st.b16 + 0.1)), q((st-lo.at(1), st.y1)), fill: white, stroke: 0.4pt + ink)
    // half landing (south end)
    rect(q((st.x0, st.land)), q((st.x1, st.y1)), fill: rgb("#f3dfb8"), stroke: 0.3pt + ink); T((1.39, 7.17), [half landing +1.80 · 1.25 deep (NORTH end)\ below: storage (1.65 m; R-4b) · coat cupboard], size: 3.8pt)
    // the lower flight (east, up to the south) and the upper flight (west, up to the north)
    for i in range(10) {
      let y = st-first + i * st.g
      line(q((st-lo.at(0), y)), q((st-lo.at(1), y)), stroke: 0.4pt + ink)
      line(q((st-up.at(0), st.land - i * st.g)), q((st-up.at(1), st.land - i * st.g)), stroke: 0.4pt + ink)
      T((st-lo.at(1) - 0.18, y + 0.14), [#(i + 1)], size: 3.2pt); T((st-up.at(0) + 0.18, st.land - i * st.g - 0.14), [#(i + 12)], size: 3.2pt)
    }
    line(q((st-lo.at(0), st.land)), q((st-lo.at(1), st.land)), stroke: 0.4pt + ink); line(q((st-up.at(0), st-first)), q((st-up.at(1), st-first)), stroke: 0.4pt + ink)
    line(q((2.02, st-first - 0.6)), q((2.02, st.land - 0.35)), stroke: 0.8pt + red, mark: (end: "stealth", fill: red, scale: 0.5)); T((2.34, 5.1), [UP · lower flight], size: 3.8pt, fill: red, angle: 90deg)
    line(q((0.75, st.land - 0.35)), q((0.75, st-first + 0.35)), stroke: 0.8pt + red, mark: (end: "stealth", fill: red, scale: 0.5)); T((0.42, 5.1), [upper flight · UP], size: 3.8pt, fill: red, angle: 90deg)
    rect(q((st.split - st.gap / 2, st-first)), q((st.split + st.gap / 2, st.land)), fill: luma(120), stroke: none); T((st.split, 5.1), [gap 0.10 · handrail], size: 3.2pt, angle: 90deg)
    T((0.75, 2.85), [arrival at +3.60 (SOUTH end)\ CSV y 3.375–4.6 (full width)], size: 3.8pt); T((2.02, 2.85), [GF: start of the\ lower flight], size: 3.6pt)
    rect(q((st.x0, st.y0)), q((st-up.at(1), st-first)), fill: none, stroke: (paint: luma(120), dash: "dotted", thickness: 0.5pt)); T((0.75, 3.33), [GF below: the utility + storage room's door strip], size: 3pt, fill: luma(110))
    // trimmers
    line(q((2.75, st.b16)), q((st.b17, st.b16)), stroke: 2.2pt + red); T((2.1, st.b16 + 0.22), [B16′ 0.20×0.40 · soffit +3.20], size: 3.4pt, fill: red)
    line(q((st.b17, st.b16)), q((st.b17, st.b18)), stroke: 2.2pt + red); T((st.b17 + 0.12, 4.45), [B17′], size: 3.4pt, fill: red, angle: 90deg)
    line(q((st.x0 - 0.125, st.b18)), q((st.b17, st.b18)), stroke: 2.2pt + red); T((0.7, st.b18 - 0.22), [B18′], size: 3.4pt, fill: red)
    T((2.02, 6.2), [opening], size: 4pt, fill: luma(100)); T((0.75, 5.4), [opening], size: 4pt, fill: luma(100))
    // dimensions
    line(q((st.x0, 1.75)), q((st.x1, 1.75)), stroke: 0.4pt + ink, mark: (start: "|", end: "|", scale: 0.4)); T((1.39, 1.55), [2.525 clear], size: 3.6pt)
    line(q((st.x0, 1.95)), q((st.split - st.gap / 2, 1.95)), stroke: 0.4pt + ink, mark: (start: "|", end: "|", scale: 0.4)); T((0.72, 2.12), [1.21], size: 3.4pt)
    line(q((st.split + st.gap / 2, 1.95)), q((st.x1, 1.95)), stroke: 0.4pt + ink, mark: (start: "|", end: "|", scale: 0.4)); T((2.05, 2.12), [1.21], size: 3.4pt)
    line(q((3.25, st.y0)), q((3.25, st.y1)), stroke: 0.4pt + ink, mark: (start: "|", end: "|", scale: 0.4)); T((3.45, 5.05), [5.475 clear = 1.225 + 3.00 + 1.25 (R-4b)], size: 3.6pt, angle: 90deg)
    T((1.39, 1.2), [stair plan at the first-floor slab · white = opening · grey = slab · north up (R-2: mirrored)], size: 4.4pt, fill: green)
  }),
  cetz.canvas(length: 1.5cm, {
    import cetz.draw: *
    let T(p, t, size: 4.4pt, fill: ink, anchor: "center", angle: 0deg) = content(p, anchor: anchor, angle: angle, text(size, fill: fill, t))
    // section along the lower (east) flight (x ≈ 2.0), looking west: horizontal = y (north left), vertical = level
    let Y(y) = y - st.y0
    line((Y(1.9), 0), (Y(8.3), 0), stroke: 0.8pt + ink)
    rect((Y(2.125), 0), (Y(2.325), 7.2), fill: luma(190), stroke: none); rect((Y(7.8), 0), (Y(8.0), 7.2), fill: luma(190), stroke: none)
    // the lower flight's steps: from the first riser y 3.55 (R-4b) south to the landing y 6.55
    for i in range(11) {
      let y = st-first + i * st.g; let z = i * st.r
      line((Y(y), z), (Y(y), z + st.r), stroke: 0.6pt + ink); line((Y(y), z + st.r), (Y(y + st.g), z + st.r), stroke: 0.6pt + ink)
    }
    line((Y(3.8), 0), (Y(st.land), 1.5), (Y(st.land), 1.65), stroke: 0.4pt + luma(120))   // the flight soffit, 0.15 slab + waist
    // the half landing slab and the store below (door onto the riwaq)
    rect((Y(st.land), 1.8 - 0.15), (Y(st.y1), 1.8), fill: luma(120), stroke: none); T((Y(7.2), 0.8), [storage (R-4b)\ ≈ 1.65 headroom\ (the room's low part)], size: 3.4pt)
    // the upper flight beyond (dashed): from the landing up to the north
    line(..range(11).map(i => (Y(st.land - i * st.g), 1.8 + i * st.r)), stroke: (paint: luma(120), dash: "dashed", thickness: 0.6pt)); T((Y(4.45), 2.75), [upper flight beyond (west)], size: 3.6pt, fill: luma(110), anchor: "west")
    // FF slab over the arrival strip and the lower flight's treads 1–6 (y 2.30–5.35) + the trimmers B18′ (arrival edge) and B16′
    rect((Y(st.y0), 3.4), (Y(st.b16 + 0.1), 3.6), fill: luma(120), stroke: none)
    rect((Y(st.b16 - 0.1), 3.2), (Y(st.b16 + 0.1), 3.4), fill: red, stroke: none); T((Y(st.b16), 3.05), [B16′ soffit +3.20], size: 3.4pt, fill: red)
    rect((Y(st.b18 - 0.1), 3.2), (Y(st.b18 + 0.1), 3.4), fill: red.transparentize(50%), stroke: none); T((Y(st.b18), 3.05), [B18′ (west half)], size: 3.2pt, fill: red)
    rect((Y(st.y0), 3.6), (Y(st-first), 3.68), fill: luma(200), stroke: none); T((Y(2.95), 3.9), [arrival +3.60], size: 3.4pt)
    // roof
    rect((Y(st.y0), 7.0), (Y(7.8), 7.2), fill: luma(120), stroke: none); T((Y(5.0), 7.45), [V8.0: the roof slab over the well is closed (no R16–R18); V8.1: the roof is reached by the maintenance ladder in the suite court (X20)], size: 3.4pt, fill: red)
    // headroom at tread 6
    let z6 = 6 * st.r
    line((Y(5.25), z6), (Y(5.25), 3.2), stroke: (paint: green, thickness: 0.6pt), mark: (start: "|", end: "|", scale: 0.4)); T((Y(5.4), 2.1), [2.22 ≥ 2.10\ tread 6 → B16′], size: 3.4pt, fill: green, anchor: "west")
    line((Y(4.3), 3 * st.r), (Y(4.3), 3.4), stroke: (paint: green, thickness: 0.5pt, dash: "dotted"), mark: (start: "|", end: "|", scale: 0.4)); T((Y(4.2), 2.4), [2.91 to the slab], size: 3.2pt, fill: green, anchor: "east")
    for (z, l) in ((0, [±0.00]), (1.8, [+1.80]), (3.6, [+3.60]), (7.2, [+7.20])) { T((Y(1.85), z), l, size: 3.6pt, fill: gray, anchor: "east") }
    T((Y(2.2), -0.4), [S · lift], size: 4pt); T((Y(7.9), -0.4), [N], size: 4pt)   // R-2: the strip end is SOUTH now (looking west: north on the right)
    T((Y(5.0), 7.7), [section along the lower flight (x ≈ 2.0), looking west], size: 4.4pt, fill: green)
  }),
  [
    #set text(6.6pt)
    #H[Numbers (assumed)]
    - *R-4b (9 Dec 2026, owner): OPTION A of studies/r4a\_review.typ applied: the going 0.30 in the same well.* The numbers below are the R-4b ones (R-2's in brackets where they changed). The y values are the stair's own co-ordinates (CSV y = 6.925 − y); the stair is flipped north–south (R-2): the start / arrival strip is at the SOUTH end beside the lift, the half landing at the NORTH end.
    - *Well:* 2.75 × 5.70 m on wall centre lines = *2.525 × 5.475 m clear* (0.25 outer walls west and north, the lift's 0.20 wall south; on the east the start opening (y 2.325–3.55) and a 0.90 balustrade along the lower flight (y 3.55–6.55) on the ground floor, a railing on the first floor).
    - *Rise:* 3.60 m = *22 risers × 0.1636 m*, 11 per flight; *goings 0.30 m* (was 0.28), 10 per flight = *3.00 m* (was 2.80). 2R + G = 0.627 m; pitch 28.6°.
    - *Plan:* the start / arrival strip *1.225 m* (y 2.325–3.55; was 1.425) at the south end, the flights y 3.55–6.55, the half landing 1.25 m (y 6.55–7.80) at the north end: *1.225 + 3.00 + 1.25 = 5.475 = the clear length. It fits; nothing moves outside the well.* The lower flight on the east half rises north, straight off the riwaq; the upper flight on the west half returns south and lands at +3.60 on the arrival strip (CSV y 3.375–4.6), which opens east onto the hall beside the lift door.
    - *Flight clear width:* (2.525 − 0.10 gap) / 2 = *1.21 m each*, ≈ 1.13 m between a wall handrail (0.08) and the central handrail. Both landings (1.225 and 1.25) ≥ the flight's width.
    - *Comfort targets (owner): riser ≤ 0.165 → 0.1636 PASS · going ≥ 0.30 → 0.30 PASS · 2R + G 0.60–0.65 → 0.627 PASS · width ≥ 1.10 → 1.21 PASS · headroom ≥ 2.10 → 2.22 structural, 2.14 with the finish PASS · landings ≥ the flight's width → 1.225 and 1.25 PASS.*
    - *Flight slabs:* 0.15 m solid, spanning landing to landing (3.00 m; was 2.80); the half landing on the stair walls. *Under the stair (R-4b):* one utility + storage room: the electrical panel on the west wall under the arrival strip (full height), a reserved wall space beside it, one empty conduit from the roof to the panel; storage shelves under the upper flight and under the half landing (≈ 1.65 m); no batteries, inverter, manifold or heater. Its door 0.90 on the split line, CSV y 3.45–4.35.
    #v(2pt)
    #H[Opening in the first-floor slab (L-shaped, ≈ 8.5 m²)]
    - *Over the lower flight only beyond tread 6:* the slab above a tread must leave ≥ 2.10 m to the *beam* soffit (+3.20 with 0.40 total trimmers), so treads with a level ≤ 1.10 m may stay under the slab: treads 1–6 (tread 6 at +0.98 → 2.22 m). The opening edge B16′ stays at y 5.25 (beam 5.15–5.35), over tread 6's far part (tread 6 is y 5.05–5.35 now); tread 7 (y 5.35–5.65, +1.15) is fully under the open well.
    - *Over the upper flight and the half landing:* fully open (x 0.125–1.39, y 3.55–7.80 and x 1.39–2.65, y 5.35–7.80).
    - *Trimmers, 0.20 × 0.40 total, soffit +3.20:* B16′ (y 5.25, from the riwaq line beam B10 to B17′; *unchanged*), B17′ (x 1.49, on the lower flight's side of the split, from B16′ to B18′; *1.80 long, was 1.60*), B18′ (*y 3.45, was 3.65:* the arrival edge, from the west wall to B17′; CSV y 3.475). B16′ and B18′ bear on B17′: one beam-on-beam zigzag, normal at a stair well; the engineer takes the torsion. *Option for the engineer:* 0.20 × *0.30* trimmers (soffit +3.30) would give 2.32 m at tread 6 if the 1.4–1.8 m spans allow it.
    - *Headroom (over the full width of every tread):* 2.22 m at tread 6 to B16′ (2.14 with the finish); 2.91 m at tread 3 to the slab; under B17′ (over the lower flight's inner 0.10 strip, treads 1–6, level ≤ 0.98) ≥ 2.22 m; the upper flight and the half landing under the open well to the roof slab (≥ 3.4 m).
  ],
)

// ================= PAGE 6 · special zones =================
#pagebreak()
#text(12pt, weight: "bold", fill: green)[Special zones of the idea · for the engineer (nothing imposed, nothing calculated)]
#v(2pt)
#set text(6.7pt)
#grid(columns: (1fr, 1fr), column-gutter: 14pt,
  [
    #H[1 · The liwans' edge beams B2′ / B3′ and B-Q (4.70 m, no middle column)]
    - Upstands 0.25 × 0.50 above the slab, *flush soffit +3.40*: the liwans' ceilings run out to their edges with no downstand. *B2′* (y 7.9) carries the north gallery's south wall, *B-Q* (y 6.5) its north wall, *B3′* (y 16.65) the folding doors and the fixed guard (E-08) at the back of the double height.
    - Each is loaded on one side by the slab (torsion) and by a wall above. *R-8: B2′ and B3′ now pass over the fins (F-W1 / F-E1, F-W3 / F-E3): 3.70 m free on axes, 3.06 m between the fins' faces (R-10; R-8: 3.45; were 4.70).* B12's east end and B2′'s west end meet the x 4.25 line at y 7.9 on the fin's root.
    - *R-8 (owner):* the fin F-W1 is that support: B4's bays are 1.40 + 5.10 + 3.65 + 2.60 m on the fins' roots. Whether the fin's concrete runs through the wall's thickness under B4 (a T with the wall) is the engineer's.
    #v(3pt)
    #H[2 · The double-height living and the loggia: one clean roof]
    - *A flat solid slab 0.22 m spanning 3.70 m east–west* from R13 (x 4.75) to R14 (x 8.45), y 13.0–19.25: no beam in the void. *R-8:* R13 and R14 stand on the fin columns (continued inside the first-floor walls) and on C40 / C41: bays 5.10 · 3.65 · 2.60 · 5.00 m; R2 on F-W2 / F-E2. The void above +3.60 is 3.70 wide.
    - The alternative is a ribbed 0.30 slab (a ribbed soffit or a false ceiling 7 m up).
    - *The void's tall walls:* the courtyard / living wall on y 13.0 (between the fins F-W2 and F-E2: 3.06 m clear at the ground floor (R-10), 3.70 m on axes above with 3.06 m between the pilasters) is 7 m high. *R-15 (29 Dec 2026, owner; R-16: the glazing FIXED, B-N's face clad with a black spandrel panel): glazing to +3.32, the NEW lintel / transfer beam B-N fin to fin (+3.32 … +3.75, size assumed) and on it a SOLID 0.25 wall with three tall windows 0.45 × 3.00 up to the roof edge beam R2:* the wall is tied at +3.60 by B-N and at its head by R2; the void's west and east walls are tied at +3.60 by the first-floor slab on their outer side. B-N and its bearing on the fins, the 0.4275 m piers between the windows, slenderness and wind: the engineer.
    #v(3pt)
    #H[3 · The kitchen's ceiling: B-G and B-F]
    - Two crossing drop beams 0.30 × 0.60 (soffit +3.00) under first-floor walls: *B-G* (x 9.65 since R-7, 8.50 m in three spans) under the east gallery's east wall = bedroom 1's and bedroom 2's west wall, *B-F* (y 10.2, 5.35 m, C33 at its east end since this redraw) under the bedroom 1 / 2 wall. No column in the kitchen.
    - *R-6 (21 Dec 2026, owner): the kitchen's gypsum ceiling is at +2.95*, 0.05 m below the two soffits (+3.00): the beams are hidden with room for the board and its framing (R-5: +3.00, flush). Clear height ≈ 2.9 m.
    - The roof proposed above spans 5.35 m from R4 to the east wall, so the two beams carry the walls and the first floor only, not the roof. Which beam carries which, their sizes and the deflection under three bathrooms: the engineer.
    #v(3pt)
    #H[4 · The men's majlis roof (11.55 × 5.0 m): the free room, the south court, the gym]
    - *R-6 (21 Dec 2026, owner): the slab / ribs over the WHOLE majlis 0.35 deep (was 0.30), ribs north–south 5.0 m* from B8 to B9 (span / 14.3; SBC 304 Table 9.3.1.1, ℓ/16 = 0.31: to verify); *NO DROP BEAM in the majlis ceiling* (the owner wants the high clean ceiling: soffit +3.25, flat): B19 and B-U are hidden bands 0.60 × 0.35 in the slab's depth; *no column inside the majlis*.
    - *Loads:* the gym is the east room and the free room (west) may become one: *≈ 5 kN/m² under both* (R-3). *Recorded for the gym (R-6, owner): live load 5 kN/m² + the concentrated loads of the equipment + impact (SBC 301 chapter 4, to verify); a 15–20 mm rubber / acoustic FLOATING FLOOR in the gym against noise and vibration into the majlis; heavy equipment over the wall / beam lines (B8 on y 19.25, B-U on x 8.95, the east and south walls). All to be confirmed by the structural engineer*, with the rib spacing, the deflection and the vibration. The free room's west 2.75 m is on the west band's solid slab.
    - *R-11 (owner): the two rooms' court walls are back on the men's majlis column lines x 4.25 / x 8.95*: *B19* (C19 → C20) and *B-U* (C28 → C29), column to column, no transfer (R-8 had them on x 4.75 / 8.45, 0.50 m off the columns). *Four columns in the middle of the majlis's walls* (M-W x 2.75, M-N y 19.25, M-S y 24.25, M-E x 14.3; to the first-floor slab) halve the edge beams east of x 8.95 (2.675 + 2.675 m) under the gym's heavy zone; the south wall's bay C20 – C29 (4.70 m) keeps no column: the high window (4.00 m) is there. The *south court* between them is a terrace on this roof, open to the sky: its build-up, falls and outlets are the roof group's (S-3).
  ],
  [
    #H[5 · The x 8.95 line at the dining: B-M and the fin F-E3 (R-8)]
    - *B-M* (1.65 m lintel) over the dining's opening to the double height; *B-V* (2.60 m, an upstand inside the first-floor wall, flush soffit) over the ground-floor wall that is back since R-4b; *R-8:* the fin *F-E3* (0.30 × 0.72, joined to the wall x 8.95 at y 16.65) replaces C37: it carries B-M's south end, B3′, the edge beam B-J and the band B-V (now on x 8.45, fin → C41). The dining's opening keeps its 1.65 on axes; its clear width becomes ≈ 1.40 (the fin is 0.30 thick, C37 was 0.25).
    #v(3pt)
    #H[6 · The east wall x 14.3 and the step]
    - Columns *C39* (the step's outer corner, y 4.3), *C33* (y 10.2), *C34* (y 15.0), *C35* (y 19.25), *C36* (y 24.25): bays 5.9, 4.8, 4.25 and 5.0 m; *C38* and C30 on the step's wall x 10.775. The step wall on y 4.3 is the RC wall W4.
    - The windows of the east wall are not checked against these columns here (the elevations: S-3); a column may move along the wall.
    #v(3pt)
    #H[7 · The west band over the riwaq: B12, B-X and B10]
    - *R-5:* B12 (y 7.9) and B-X (y 12.9) run on 1.5 m to the riwaq line, so the suite's entry wall and the suite bedroom's door wall sit on beams. *R-8:* B-X runs on to the edge beam B-H (x 4.75, 0.10 m north of the fin F-W2) and carries the south end of the new *B-Z* (x 3.525, 5.00 m, under the suite bath's and the dressing's east wall; its north end on B12); B13 (y 10.4) runs on 0.775 m to B-Z. B-X also bears on the west wall and on the hidden beam B10 at y 12.9 (between C11 and C12); the roof beam R10 ends on the wall above it. B10 there is more than a hidden 0.20 band: the engineer.
    #v(3pt)
    #H[8 · The lift, the malqaf, the stair, the openings]
    - *Lift (R-1; R-11, owner: an RC CORE):* beside the stair, x 0–2.25 × y 4.7–6.9: shear walls on all four sides (0.20 m; the west one in the 0.25 outer wall), from #core.from to #core.to, the door 1.00 m in the east wall (x 2.25, y 5.3–6.3) with RC jambs and a lintel, a 0.50 m wing on y 6.9 to J11. The inside clear size stays #str(calc.round(core.clear.at(0), digits: 3)) × #str(calc.round(core.clear.at(1), digits: 2)) m; the pit and the head: the supplier's drawings.
    - *Malqaf (the idea, north-east):* the chamber on the ground floor (x 8.95–10.775 × y 5.1–6.5), the shaft through the first floor (x 8.95–10.35 × y 5.5–6.5) between B-C and the y 6.5 line, an opening in both slabs; its head above the roof and its loads: the roof group (S-3).
    - *Stair:* its own page (R-4b, unchanged): the L-shaped opening ≈ 8.5 m², the trimmers B16′ / B17′ / B18′.
    - *Roof openings:* the courtyard sky framed by R1, R2, R13, R14; the south court by R5, R8, R15, R16 (R-11: on x 4.25 / 8.95); the kids' room's roof light (R-11): a 1.20 × 1.20 m opening in the solid bay, trimmers and an RC kerb.
    #v(3pt)
    #H[9 · Lateral system]
    - *R-12:* north: the RC lift core W1 (west, 4.40 m of wall north–south and 5.00 m east–west with its wing) against W3 and W4 (east, proposed); *south (R-12, owner): the RC shear walls SW1–SW8*, #str(calc.round(sw-total("x"), digits: 2)) m east–west (y 15.0, y 19.25) and #str(calc.round(sw-total("y"), digits: 2)) m north–south (x 0, x 2.75, x 14.3); #shear-walls.filter(w => w.to == "roof").len() of them reach the roof. A 14.3 × 25.25 m plan with a notch, two openings in the roof diaphragm and a double-height bay: *not assessed* (SBC 301); the balance is a count of wall lengths (g2, T-01 l), the engineer confirms.
  ],
)

// ================= PAGE 7 · conflicts and open questions =================
#pagebreak()
#text(12pt, weight: "bold", fill: green)[Conflicts and open questions for the structural engineer · the idea]
#h(6pt) #text(7pt, fill: gray)[V11's numbers are kept where the item still applies; V11's X1–X4, X8, X14–X16, X18, X20 and X21 were about lines the idea no longer has (the colonnade, the projection, the cut wall, V11's south wing and stair): not carried here, see the branch `work`]
#v(2pt)
#set text(7pt)
#let X = (
  ("X5", "NOT verified", [*The men's majlis roof* (11.55 × 5.0 m, 0.35 deep since R-6, span / 14.3, no drop beam: B19 and B-U hidden bands) carries the gym, the south court's terrace and part of the free room, ≈ 5 kN/m² under both rooms; their court walls on B19 and B-U (R-11: the column lines x 4.25 / 8.95, column to column). Improved against V11's double transfer, *not verified*: depth, ribs, deflection, vibration.]),
  ("X6", "flag", [*The gym over the men's majlis (R-6, owner):* live load 5 kN/m² + concentrated equipment loads + impact; a 15–20 mm rubber / acoustic floating floor against noise and vibration into the majlis; heavy equipment over the wall / beam lines. All to be confirmed by the structural engineer (the slab's response is theirs).]),
  ("X7", "flag", [*The 7 m courtyard / living wall* (y 13.0, between the fins F-W2 – F-E2) and the void's side walls: slenderness and wind; tied at the roof by R2, R13, R14 and at +3.60 only on their outer sides. *R-15 (owner): above the lower glazing (R-16: a fixed screen) the y 13.0 wall is solid with three tall windows, on the NEW lintel / transfer beam B-N (fin to fin, +3.32 … +3.75; size assumed): the beam, its bearing on the fins and the piers between the windows are the engineer's.*]),
  ("X9", "missing", [*No soil report:* the footing type and depth (pads ≈ 1.5 × 1.5 assumed), the lift pit and the malqaf chamber's pad wait for it (T-03).]),
  ("X10", "flag", [*The wet rooms over the kitchen and the laundry* (the baths on x 10.15, bath 1, the family WC, bath 3): depressed slab zones inside the ribbed bay and the stacks through B-G's line.]),
  ("X11", "owner decided (R-6)", [*Floor-to-floor 3.60:* the drop beams' soffits are +3.00 … +3.20. *The kitchen's gypsum ceiling is +2.95* (R-6, owner), 0.05 m below B-F and B-G; the other finished rooms keep ≈ +3.05; B4 (+3.10) is on the riwaq line.]),
  ("X12", "open", [*Beam B4* (x 4.25, 0.25 × 0.50): since R-8 it carries no cantilever; it bears on C17, the roots of the fins at y 7.9 / 13.0 / 16.65 and C19 (1.40 + 5.10 + 3.65 + 2.60 m, were 6.50 + 6.25). The fin's section under B4 (through the wall's thickness or beside it) is the engineer's.]),
  ("X13", "open", [*Which walls are RC:* *R-11 (owner): W1, the lift shaft, IS an RC core (shear walls, foundation → roof).* W3 (the laundry wall x 8.95) and W4 (the step wall y 4.3) stay proposed as RC 0.20 m; *R-12 (owner): SW1–SW8, eight RC shear walls in the south half* (the table on the page of the added columns; no chases for pipes in them: the guest WC's and the basins' pipes in a lining in front of SW1 / SW8); the engineer confirms the lateral system, the core's thickness, its openings and its foundation.]),
  ("X17", "S-3", [*The roofline* (cornice, parapets, the malqaf head, the frame R8 over the south court): loads and details with the roof group; this study only places the roof's beams and bays.]),
  ("X22", "open", [*Slab types:* ribbed 0.30 for the east band, 0.35 for the majlis roof (R-6), solid 0.20 elsewhere, flat 0.22 over the double height; the engineer may unify.]),
  ("X23", "open", [*The stair* (its page): flights 1.21 m clear, 22 risers × 0.1636, goings 0.30, the trimmers 0.20 × 0.40 (soffit +3.20, headroom 2.22 structural / 2.14 finished); the engineer may ask for 0.30 wide trimmers.]),
  ("X24", "flag", [*The point (4.25, 7.9):* B12, B2′, the roof beams R1 and R3 meet the riwaq line there, 0.50 m from the fin column F-W1 (it cannot stand at x 4.25 on the first floor: the suite's door is there); R3's south end is carried by R1 between C10 and F-W1.]),
  ("X25", "flag", [*B-X* (y 12.9) bears on the hidden beam B10 between C11 and C12 and on the edge beam B-H; the roof beam R10 ends on the wall above it; since R-8 it also carries B-Z's south end (zone 7).]),
  ("X26", "R-5 redraw", [*C12* (2.75, 14.4) stops under the first-floor slab: above it is the suite bedroom. B10 and B14 still bear on it at the first floor.]),
  ("X27", "flag", [*Bedroom 3's roof* (3.3 m) bears on the wall y 2.3, which stands on *B-W* (0.25 × 0.40, 4.70 m, span / 11.8) across the women's majlis ceiling: a roof load on a transfer beam; B-P bears on B-W, B-O and B-Q (a beam on beams).]),
  ("X28", "flag", [*The EXISTING columns against the windows and doors: CHECKED in R-12* (studies/r8\_fins.typ, C1–C41 against every door, opening and window). *C5 (0, 14.4) stood in the suite bedroom's west window W-F13: the window moved 0.80 m south (y 14.80–15.60), the same size, 0.10 m clear of the column (R-12, owner).* *R-13 (28 Dec 2026, the owner's rule: a window that clashes with a column is shifted along its wall by the smallest distance that leaves 0.10 m of wall, the same size, never split; if the shift hits a wall corner, a door or another window it is reported instead):* every window is checked against every column, fin, pilaster and shear wall (studies/r8\_fins.typ). R-13 found two windows that clashed and could not be shifted (W-F25 on C14, W-G15 on C8). *R-14 (28 Dec 2026, the owner's decisions): W-G15, the family entrance's side light, is REMOVED and the entrance door has a glazed leaf (obscure safety glass, the same 1.00 m door); W-F25, the free room's south window, is 2.00 m wide (was 2.50), x 0.40–2.40, centred in the bay C7–C14 with 0.10 m of wall to each column's face. NO window clashes with a column, a fin, a pilaster or a shear wall.* 16 windows have a jamb at the face of a column, a fin or a shear wall (no clash; the jamb detail is the engineer's). Jambs that only touch a column's face by ≤ 25 mm (a 0.25 column in a 0.20 wall) are the plaster's. *R-11:* the #added.len() ADDED columns are checked against every door and window of the floors they stand on: no clash.]),
  ("X29", "R-8 · the owner's decision", [*The six fin columns* (F-W1–3 on x 4.75, F-E1–3 on x 8.45, at y 7.9 / 13.0 / 16.65): *R-10: 0.30 × 0.72* ASSUMED (the owner's figure: 0.72 m out from the wall face), joined to the walls x 4.25 / x 8.95, continued ≈ 0.25 × 0.30 inside the first-floor walls to the roof *with a pilaster 0.30 × 0.195 proud of the first-floor wall's face to the roof* (structural or a block / render pilaster: the engineer): the change of section at +3.60, the eccentricity between the two, the pilaster's weight on the edge beams, the footings (beside the walls' strip), the bond with the wall: the engineer. F-E3 replaces C37, F-W2 / F-E2 replace C18 / C27.]),
  ("X30", "R-8 · no cantilever", [*The 0.50 m projection on edge beams:* B-H / B-J (0.25 × 0.50, 5.10 + 3.65 m, fin to fin) and the flush bands B-Y / B-V (2.60 m, to C40 / C41) carry the first-floor walls on x 4.75 / x 8.45. The 0.30 downstand is the projection's fascia (the drip edge on its outer edge; recessed IP65 2700 K lights in the 0.50 m soffit). The engineer may ask for an upstand under the windows instead.]),
  ("X31", "CLOSED by R-8", [*The roof's 12.75 m bays are gone:* the roof's courtyard lines are R13 / R14 on the continued fin columns and C40 / C41 (5.10 · 3.65 · 2.60 · 5.00 m); every roof bay ≤ 6.5 m (the longest: the east wall's 5.9 m). *R-11:* south of y 19.25 the lines are R15 / R16 on x 4.25 / 8.95; with the added columns no beam bay is over 5.7 m.]),
  ("X32", "flag", [*B-Y and B-V* (x 4.75 / x 8.45 over the back liwan, 2.60 m): flush bands 0.60 × 0.20 under the loggia's two side walls with their doors, from the fins at y 16.65 to *C40 / C41* (new, 0.25 × 0.30 inside the y 19.25 wall, 0.50 m from C19 / C28: the engineer may merge each pair); *R-11:* B19 and B-U are back on C19 – C20 and C28 – C29 (they no longer start on C40 / C41, which keep B-Y / B-V and the south ends of R13 / R14).]),
  ("X33", "R-8 · flag", [*B-Z* (x 3.525 since R-9, 5.00 m, 0.25 × 0.45, a downstand in the riwaq's ceiling, soffit +3.15) under the suite bath's and the dressing's east wall: a beam on two beams (B12 at y 7.9, B-X at y 12.9), with B13 on it; B12 (a hidden 0.20 band) now carries the bath's north wall and B-Z's end.]),
  ("X34", "R-8 · flag", [*C10 and C11* (x 2.75, y 7.9 and y 10.4) are no longer in a first-floor wall on x 2.75 (the bath and the dressing reach x 3.525): above the slab they are to be turned into the walls y 7.9 and y 10.4 (0.50 along the wall), or stopped under the slab as C12 (the roof then spans from the west wall to R13).]),
  ("X35", "R-8 · flag", [*The roof (a proposal):* R1's 0.50 m east of F-E1 picks up R4's south end; *R-11:* R13 / R14 END at y 19.25 on C40 / C41 (the roof's south lines are R15 / R16 on the columns C19 – C20 / C28 – C29); the east band's ribs span 5.85 m from R14 to the east wall (0.30 deep: ℓ/16 = 0.37, so 0.35 or continuity); *the bath over the office and the riwaq:* a depressed slab zone, full waterproofing and a leak-safe floor detail (M-01).]),
  ("X36", "R-11 · the owner's decision", [*The #added.len() added columns* (the page of the added columns): 0.20 × 0.40 in the 0.20 walls, 0.25 × 0.40 in the 0.25 walls, 0.50 long in the men's majlis's walls: ALL ASSUMED, engineer to confirm (the minimum column size of SBC 304: to verify). *R-12 (owner): the #close-pairs.len() pairs closer than 1.0 m are NOT merged: listed on the page of the added columns as "engineer may merge".* Each needs a footing or a place on the tie beams; the footings of close columns will merge.]),
  ("X37", "R-11 · flag", [*The #planted.len() tie columns P1–P12* stand on first-floor beams at first-floor-only wall junctions: stiffeners of the block walls, tied into the roof beams; they are NOT counted as supports of the roof (no span is shortened by them). The engineer may delete them or make them structural (then their beams carry point loads).]),
  ("X38", "R-11 · flag", [*The men's majlis columns M-W, M-N, M-S, M-E* stop under the first-floor slab: above them are the free room's floor (M-W), the gym's glazed panel W-F20 (M-N), the gym's south window W-F27 (M-S) and its east window W-F26 (M-E). The south wall's bay C20 – C29 (4.70 m, B9 under the south court's guard) keeps no column: the high window W-G20 (x 4.60–8.60) fills it, its lintel is B9.]),
  ("X39", "R-11 · the owner's decision", [*The RC lift core:* walls 0.20 m (assumed) on a raft with the lift pit, to the roof slab; the lift head above the roof and the door's RC jambs: the supplier's drawings and the engineer. The stair's trimmers and the slab around the core tie into it.]),
  ("X40", "R-11 · flag", [*The kids' room's roof light:* a 1.20 × 1.20 m opening in the 0.20 solid roof bay (3.5 m east–west), 1.15 m from each wall: trimmer bars or hidden trimmer strips, an RC upstand kerb 0.15 × 0.50 (0.30 above the finish): the engineer.]),
)
#assert(X.map(x => x.at(0)).dedup().len() == X.len(), message: "ERROR: a duplicate X number.")
#table(columns: (auto, auto, 1fr), stroke: none, inset: 2.4pt, fill: (_, y) => if calc.even(y) { rgb("#efece4") },
  [*No.*], [*State*], [*Conflict / question*],
  ..X.map(((n, s, t)) => ([*#n*], [#s], [#t])).flatten())
#v(4pt)
#text(6.5pt, fill: gray)[Rules of thumb used (all assumed, V11's): beam depth = TOTAL depth incl. the slab, drop beams ≈ span / 12, hidden beams = slab depth, solid one-way slabs 0.20 for ≤ 5 m, hollow-block ribbed slabs 0.30 for 4–6 m. For comparison only, SBC 304 Table 7.3.1.1 / 9.3.1.1 (minimum depths without a deflection calculation, read from the 2018 edition's numbering, to be verified by the engineer): one-way slabs ℓ/20 simply supported, ℓ/24 one end continuous; beams ℓ/16 and ℓ/18.5.]
#v(2pt)
#text(7pt, weight: "bold", fill: green)[✓ Preliminary structural study of the idea · #columns.len() columns · #beams-ff.len() first-floor beams · #beams-roof.len() roof beams · #X.len() items for the engineer · drawing checks passed (columns on wall lines, nothing on V11's east wall)]

// ---------- R-12 (24 Dec 2026): data for the DXF tools (tools/make_dxf.py, make_dxf_ff.py: typst query studies/structure.typ "<dxf-structure>") · CSV frame · no page ----------
#metadata((
  columns: columns.map(c => (id: c.at(0), x: c.at(1), y: c.at(2), size: c.at(4), to-roof: c.at(5) == "roof", fin: c.at(0).starts-with("F-"), added: added.any(a => a.id == c.at(0)))),
  fins: fins.map(f => (id: f.id, box: f.box, ff-box: f.ff-box)),
  added: added.map(a => (id: a.id, box: a.box, size: a.size, floors: a.floors, gf: a.floors != col-floors.ff, ff: a.floors != col-floors.gf)),
  core: core.box,
  rc-walls: rc-walls.map(w => (name: w.at(0), pts: w.at(1))),
  shear-walls: shear-walls.map(w => (id: w.id, a: w.a, b: w.b, t: w.t, to: w.to, floors: sw-floors.at(w.to))),
  roof-lights: roof-lights,
)) <dxf-structure>
