// structure.typ · Taif / Palm House V6.3 · PRELIMINARY STRUCTURAL STUDY (architectural coordination, not a structural design) · compile THIS file
// Every size here is ASSUMED, to be calculated by the structural engineer. Beam depth = TOTAL depth including the slab (a 0.50 beam under a 0.20 slab drops 0.30). The room outlines come from ../data/rooms_gf.csv and
// ../data/rooms_ff.csv; the column grid, beams and slab types are this study's proposal. Written up in ../docs/STRUCTURE_STUDY.md.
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
  ("C5", 0, 14.4, "west wall", "0.25×0.60", "roof", "basins / family WC wall · FF bedroom 2 / bath 3"),
  ("C6", 0, 19.25, "west wall", "0.25×0.60", "roof", "guest passage / WC corner · FF bedroom 3 / gym; carries B22 (v2)"),
  ("C7", 0, 24.25, "west wall · south wall", "0.25×0.60", "roof", "corner"),
  ("C8", 2.75, -1.0, "riwaq line · north wall (N-1: y −1.0)", "0.25×0.50", "roof", "in the north wall beside the family entry"),
  ("C9", 2.75, 4.7, "riwaq line", "0.25×0.50", "roof", "stair / lift corner (R-1: y 2.2 → 4.7; the stair bay C8 → C9 stays 5.7 m)"),
  ("C10", 2.75, 7.9, "riwaq line", "0.25×0.50", "roof", "riwaq line, on the powder room's wall north of its opening (R-3) · FF landing"),
  ("C11", 2.75, 10.4, "riwaq line", "0.25×0.50", "roof", "riwaq line · R-4b: 0.5 m south of the powder room / office wall (now y 9.9), inside the office's east wall, between the powder room's opening and the office's door · R-3: at that wall on y 10.4 · FF shaft corner"),
  ("C12", 2.75, 14.4, "riwaq line", "0.25×0.50", "roof", "basins / family WC · FF bedroom 2 / bath 3"),
  ("C13", 2.75, 19.25, "riwaq line · majlis north wall", "0.25×0.50", "roof", "men's majlis NW corner"),
  ("C14", 2.75, 24.25, "riwaq line · south wall", "0.25×0.50", "roof", "foyer / majlis corner"),
  ("C15", 4.25, -1.0, "courtyard line · north wall (N-1: y −1.0)", "0.25×0.50", "roof", "women's majlis NW corner"),
  ("C16", 4.25, 3.0, "courtyard line", "0.25×0.50", "roof", "in the women's majlis west wall; carries beam B1 (FF y 3.0 wall)"),
  ("C17", 4.25, 6.5, "courtyard line", "0.25×0.50", "roof", "women's majlis / courtyard corner · V10.0: absorbed in the malqaf core's north-west corner (L5)"),
  ("C18", 4.25, 13.0, "courtyard line", "0.25×0.50", "roof", "courtyard / living corner (riwaq side)"),
  ("C19", 4.25, 19.25, "courtyard line · majlis north wall", "0.25×0.50", "roof", "living SW corner · FF gym / bedroom 3 / suite court corner; carries B19 (v2)"),
  ("C20", 4.25, 24.25, "courtyard line · south wall", "0.25×0.50", "roof", "in the south wall; FF gym / court corner; carries B19 and the court's south frame R8 (v2)"),
  ("C21", 5.8, 6.5, "colonnade", "Ø0.30", "roof (X8, owner)", "in the women's majlis south wall; carries B3 and R11 · V10.0: absorbed in the malqaf core's north-east corner (L5)"),
  ("C22", 5.8, 13.0, "colonnade", "Ø0.30", "roof (X8, owner)", "a pier in the courtyard / living glass (accepted); carries B3, R11 and R2's west end"),
  ("C23", 5.8, 19.25, "colonnade", "Ø0.30", "roof (X8, owner)", "in the living's south wall; carries B3 and R5"),
  ("C24", 8.95, -1.0, "east line · north wall (N-1: y −1.0)", "0.25×0.50", "roof", "women's majlis / air tower corner"),
  ("C25", 8.95, 3.0, "east line", "0.25×0.50", "roof", "in the solid laundry wall; carries beam B1"),
  ("C26", 8.95, 6.5, "east line", "0.25×0.50", "roof", "courtyard / laundry corner (V6.4: the kitchen's north wall is a partition at y 7.0; B6 on the y 6.5 line)"),
  ("C27", 8.95, 13.0, "east line", "0.25×0.50", "roof", "courtyard / kitchen / living / dining corner"),
  ("C28", 8.95, 19.25, "east line · majlis north wall", "0.25×0.50", "roof", "living / dining / majlis corner"),
  ("C29", 8.95, 24.25, "east line · south wall", "0.25×0.50", "roof", "in the south wall"),
  ("C30", 10.775, -1.0, "north wall · the step's wall x 10.775 (N-1: y −1.0)", "0.25×0.60", "roof", "the north-east corner of the north wall (idea: the step; was the cut corner pier)"),
  ("C31", 11.982, 2.8, "cut wall", "0.25×0.60", "roof", "maid bath / maid room wall meets the cut"),
  ("C32", 13.311, 5.245, "cut wall · east wall", "0.25×0.60", "roof", "end of the cut"),
  ("C33", 13.311, 10.45, "east wall", "0.25×0.60", "roof", "FF suite bath / dressing wall; conflicts with the FF bath window, see X3"),
  ("C34", 13.311, 13.0, "east wall", "0.25×0.60", "roof", "kitchen / dining wall"),
  ("C35", 13.311, 19.25, "east wall · majlis north wall", "0.25×0.60", "roof", "dining / majlis corner · FF suite bedroom / arm"),
  ("C36", 13.311, 24.25, "east wall · south wall", "0.25×0.60", "roof", "corner"),
  ("C37", 8.95, 16.65, "east line · the back liwan's corner (R-1)", "0.25×0.25 (in the FF wall above: 0.25×0.50)", "roof", "R-4b (9 Dec 2026, owner): KEPT; the 0.20 GF wall on x 8.95 (y 16.65–19.25) is BACK and ends on it · R-1 (6 Dec 2026, owner): NEW, where B3′ meets x 8.95 (the 0.20 wall between the back liwan and the dining removed): carries B3′, the lintel B-M and the upstand beam B-V; continues in the FF loggia / family living wall to R4"),
)
// RC walls (stiff boxes): (name, polygon)
#let rc-walls = (
  ("W1 lift shaft (R-1: beside the stair, y 4.7–6.9)", ((0, 4.7), (2.25, 4.7), (2.25, 6.9), (0, 6.9))),
  ("W2 west shaft", ((0, 9.2), (1.5, 9.2), (1.5, 10.4), (0, 10.4))),
  ("W3 laundry / maid wall x 8.95", ((8.95, -1.0), (8.95, 6.5))),
  ("W4 the step wall (idea, N-2: y 4.3)", ((10.775, 4.3), (14.3, 4.3))),
)

// ---------- beams: (id, level, a, b, spans, size assumed, kind, carries / note) · kind: drop · hidden · upturned · edge · trimmer ----------
#let beams-ff = (
  // FF-12 (2 Dec 2026, idea-ne-corner): every first-floor wall on a ground-floor wall or on one of these beams (RC downstands in the ground floor's ceiling); no new column: each beam bears on a GF wall or on another beam
  ("B-C", (8.95, 5.5), (10.775, 5.5), "1.83", "0.25×0.45 drop", "drop", "idea-ne-corner (draft): R-2: B-B (y 3.975) is gone (B-O on y 4.30 instead) · carries the FF wall: FF-15 (3 Dec 2026): the family WC's south wall = the malqaf shaft's north wall; on the GF laundry wall x 8.95 and the chamber's east wall x 10.775; no cantilever any more; it props B-E at x 10.35"),
  ("B-E", (10.35, 4.3), (10.35, 6.5), "1.20 + 1.00 (2.20, propped by B-C at y 5.5)", "0.25×0.45 drop", "drop", "idea-ne-corner (draft) R-2 (6 Dec 2026): from the step-line beam B-O on y 4.30 (was y 3.975) · FF-21 (3 Dec 2026): the x 10.35 line: the family WC / bath 1 wall and the malqaf shaft's east wall; on the GF step wall y 3.975 and the malqaf chamber's south wall y 6.5 (bedroom 1's door wall moved to x 10.15: B-G)"),
  ("B-F", (8.95, 10.2), (14.3, 10.2), "1.20 + 4.15 (5.35, over B-G)", "0.30×0.60 drop", "drop", "idea-ne-corner (draft) FF-19 (3 Dec 2026): the bedroom 1 / bedroom 2 wall (y 10.2, the balance line) across the GF kitchen ceiling; on the GF courtyard wall x 8.95 and the east wall x 14.3; it props B-G at y 10.2 (B-H and B-K removed with bath 2)"),
  ("B-G", (10.15, 6.5), (10.15, 15.0), "1.40 + 2.30 + 4.80 (8.50, on the kitchen's north wall y 7.9 and propped by B-F at y 10.2)", "0.30×0.60 drop", "drop", "idea-ne-corner (draft) FF-12 … FF-21: the x 10.15 line: bedroom 1's straight west wall (its door wall, FF-21) and the east gallery's wet wall across the GF kitchen ceiling; on the GF malqaf chamber's south wall (10.15, 6.5), the kitchen's north wall y 7.9 and the kitchen / dining wall y 15.0, and on B-F"),
  ("B-M", (8.95, 15.0), (8.95, 16.65), "1.65", "0.25×0.40 lintel", "drop", "idea-ne-corner (draft): carries the FF wall: FF-12: the family living's west wall over the GF dining ↔ double-height opening (y 15–16.65); on the GF wall at its north end and (R-1) on the column C37 at its south end; R-4b: unchanged (the dining's opening y 15–16.65 stays, ≈ 1.40 clear)"),
  ("B-V", (8.95, 16.65), (8.95, 19.25), "2.60", "UPSTAND 0.25×0.50 above the slab (inside the FF wall) · FLUSH SOFFIT +3.40, no downstand", "edge", "idea-ne-corner (draft) R-4b (9 Dec 2026, owner): the 0.20 GF WALL on x 8.95 (y 16.65–19.25) is BACK under this beam: the beam and the column C37 are KEPT as built in R-1; the FF loggia / family living wall now stands on the beam AND on a GF wall (wall on wall); the engineer may make it a plain beam in the wall's thickness · R-1 (6 Dec 2026, owner): the back liwan OPEN to the dining: the 0.20 GF wall on x 8.95 (y 16.65–19.25) removed; an upstand beam from the new column C37 (8.95, 16.65) to the men's majlis wall (C28, y 19.25) carries the back liwan's slab edge and the FF wall between the loggia and the family living; the soffit flush at +3.40 from the liwan through to the dining"),
  ("B-O", (4.25, 4.3), (10.775, 4.3), "4.70 + 1.825 (then the step wall to x 14.3)", "0.25×0.40 drop (0.20 below the slab, soffit +3.20, hidden by the women's majlis gypsum ceiling)", "drop", "idea-ne-corner (draft) R-2 (6 Dec 2026, owner): the STEP LINE y 4.30 in ONE piece: moved from y 3.975 and continued over the laundry (B-B absorbed) to x 10.775, where the GF step wall carries on to x 14.3. It carries room 3's door wall (x 7.75–8.95) and the family WC's south wall; on the walls x 4.25, x 8.95 and x 10.775; it props B-P and B-E; no FF wall on it between x 4.25 and 7.75"),
  ("B-P", (7.75, 2.3), (7.75, 6.5), "2.00 + 0.80 + 1.40", "0.25×0.40 drop", "drop", "idea-ne-corner (draft) R-2 (6 Dec 2026, owner): extended north to y 2.3: the kids' room's east wall = the west wall of room 3's entry passage and of the leg; on B-W, B-O, the GF wall y 5.1 and B-Q; no cantilever"),
  ("B-T", (8.95, 2.3), (10.775, 2.3), "1.83", "0.25×0.40 drop", "drop", "idea-ne-corner (draft) FF-17 (3 Dec 2026): the bath 3 / family WC split wall in the column over the GF laundry; on the laundry wall x 8.95 and its east wall x 10.775"),
  ("B-W", (2.75, 2.3), (8.95, 2.3), "1.50 + 4.70", "0.25×0.40 drop (hidden by the women's majlis gypsum ceiling)", "drop", "idea-ne-corner (draft) R-2 (6 Dec 2026, owner): NEW, in line with B-T: under the FF room 3 / kids' room wall and the room 3 / hall wall over the riwaq; on B10 (x 2.75), the riwaq wall x 4.25 and the laundry wall x 8.95; it carries B-P's north end. B1 (y 3.0) carries nothing: the engineer may omit it"),
  ("B-X", (0, 12.9), (2.75, 12.9), "2.75", "0.25×0.40 drop (0.20 below the slab)", "drop", "idea-ne-corner (draft) R-4b (9 Dec 2026): STILL NEEDED, unchanged: the FF dressing / bedroom wall y 12.9 has no GF wall under it (the office is one room, now y 9.9–16.6) · R-3 (8 Dec 2026, owner): NEW, in the GF office's ceiling under the FF suite dressing / bedroom wall (the office is ONE room: no GF wall on y 12.9 any more); on the west wall and the riwaq wall x 2.75 (B10); the engineer may make it a hidden beam in the 0.20 slab (2.75 m)"),
  ("B-U", (8.95, 19.25), (8.95, 24.25), "5.00 (R-1: was 4.75)", "0.25×0.50 drop (or a thickened rib 0.30 in the ribbed slab, like B19)", "drop", "idea-ne-corner (draft) FF-22 (3 Dec 2026): the FF GYM's west wall (R-3: the gym is the east room; FF-22: the office) = the south court's east edge, over the open men's majlis; on the majlis north wall (8.95, 19.25: the x 8.95 wall's end, step 37) and the south wall y 24; the free room's east wall opposite stands on the existing B19"),
  ("B-Q", (4.25, 6.5), (8.95, 6.5), "4.70", "UPSTAND 0.25×0.50 above the slab (in the wall) · FLUSH SOFFIT: the north liwan's flush ceiling and its sky view kept (like B2′)", "upturned", "idea-ne-corner (draft): carries the FF wall: FF-15 (3 Dec 2026): the north gallery's north wall over the liwan (the kids' room / gallery wall, one line with the malqaf's south wall y 6.5); on the riwaq wall x 4.25 and the laundry wall x 8.95; it carries B-P. Replaces the old B2 line"),
  ("B-R", (10.775, 6.5), (14.3, 6.5), "3.525", "0.25×0.45 drop", "drop", "idea-ne-corner (draft): carries the FF wall: FF-15 (3 Dec 2026): bath 1's south wall (to x 12.2) and B-S, over the GF service passage; on the GF malqaf chamber's south-east corner (10.775, 6.5) and the east wall x 14.3 (x 10.35–10.775 of this line is the chamber's own south wall)"),
  ("B-S", (12.2, 4.3), (12.2, 6.5), "2.20", "0.25×0.40 drop", "drop", "idea-ne-corner (draft) N-2 (3 Dec 2026): bath 1's east wall (its door in it, from inside room 1); on the GF step wall y 4.3 (was 3.975) and B-R"),
  ("B3′", (4.25, 16.65), (8.95, 16.65), "4.70", "UPSTAND 0.25×0.50 above the slab (or a thickened slab edge) · FLUSH SOFFIT +3.40, no downstand", "edge", "idea-ne-corner step 37 (30 Nov 2026, draft): the SOUTH (back, indoor) liwan's slab edge at the back of the double-height living, the mirror of B2′ (the same module): spans 4.7 m riwaq wall x 4.25 → (R-1) the column C37 at (8.95, 16.65) (R-4b: the 0.20 wall on x 8.95 is back, from C37 to the majlis wall, under B-V; R-1: that wall removed, the liwan open to the dining), NO middle column; the double height x 4.25–8.95 × y 13–16.65 in front of it"),
  ("B2′", (4.25, 7.9), (8.95, 7.9), "4.70", "UPSTAND 0.25×0.50 above the slab (or a thickened slab edge) · FLUSH SOFFIT +3.40, no downstand", "edge", "idea-ne-corner step 36 (30 Nov 2026, draft): the north liwan's single-storey slab edge on the y 7.9 line with the passage's south wall and the kitchen's north wall (one straight east–west structural line from the riwaq wall x 4.25 to the kitchen); spans 4.7 m riwaq wall → service wall x 8.95, NO middle column; the flush soffit lets the seated eye on the liwan's bench see the sky over the +8.0 parapet (43.8° vs 43.0°)"),
  ("B1", (4.25, 3.0), (8.95, 3.0), "4.70", "0.25×0.40 total = 0.20 below the slab, soffit +3.20; hidden by the women's majlis gypsum ceiling (≈ +3.05, owner decision)", "drop", "R-2 (6 Dec 2026): no first-floor wall or beam on it (room 3's south line is y 2.3, beam B-W; B-O is on y 4.30): the engineer may omit it; the women's majlis roof"),
  ("B2", (4.25, 6.5), (8.95, 6.5), "1.55 + 3.15", "0.25×0.40 hidden / drop", "edge", "FF slab edge on the courtyard (the family living's steel window W2 stands on it, V6.4); over the women's majlis south glazing"),
  ("B3", (5.8, 6.5), (5.8, 19.25), "4.33 + 6.25 (V10.0: the first span to the malqaf core's wall at y 8.667)", "0.25×0.50 total · UPTURNED (owner's preference: 0.30 above the slab = the sill of the gallery window W1, V6.4) or drop (0.30 below; the engineer decides) · § options", "edge", "the 1.35 m projection and the gallery, on C21–C23"),
  ("B4", (4.25, 6.5), (4.25, 19.25), "4.33 + 6.25 (V10.0: the first span to the malqaf core)", "0.25×0.50 total = 0.30 below the slab, soffit +3.10", "drop", "FF west rooms' east wall (over the riwaq glazing and the living's entrance arch; on the solid TV wall from y 14.5, V6.3) + the projection back span"),
  ("B5", (8.95, 13.0), (8.95, 19.25), "6.25", "0.25×0.55 total = 0.35 below the slab, soffit +3.05 (or 0.60×0.40 wide-shallow, soffit +3.20)", "drop", "FF suite bedroom west wall + half the dining roof; over the open ceiling-height change"),
  ("B6", (8.95, 6.5), (13.311, 6.5), "4.36", "0.25×0.45 total = 0.25 below the slab, soffit +3.15 (V6.4; was hidden 0.30 in the wall)", "drop", "V6.4: no wall below any more (the kitchen's north wall moved to y 7.0 as a non-load-bearing partition): a drop beam from C26 to the east wall inside the laundry / maid room ceiling, hidden by the gypsum ceiling (≈ +3.0); carries the FF bedroom 1 / suite wall above"),
  ("B7", (8.95, 13.0), (13.311, 13.0), "4.36", "hidden 0.30", "hidden", "on the kitchen / dining wall; the suite dressing floor spans over it"),
  ("B8", (2.75, 19.25), (13.311, 19.25), "1.5 + 1.55 + 3.15 + 4.36", "0.25×0.45 total, 0.25 above the wall", "drop", "on the men's majlis north wall; carries the FF double wall bedroom 3 / gym (x 2.75–4.25), the court's north edge (the living's south wall) and the suite bedroom / office wall (v2)"),
  ("B9", (0, 24.25), (13.311, 24.25), "2.75 + 1.5 + 4.7 + 4.36", "hidden in the 0.25 wall / 0.25×0.45", "hidden", "south wall; men's majlis roof support"),
  ("B10", (2.75, -1.0), (2.75, 24.25), "5.7 + 3.2 + 2.5 + 4.0 + 4.85 + 5.0 (R-1: the stair bay y −1.0–4.7, C9 at y 4.7, the south wall y 24.25)", "hidden 0.20–0.30; 0.25×0.40 at the 5.7 m stair bay", "hidden", "R-2: its stair bay (C8 → C9) carries the FF room 3's west wall and B-W's west end · riwaq line: west band slabs and the riwaq slab · FF-21 (3 Dec 2026): the riwaq / guest WC wall piece x 2.75, y 17.5–19.25 removed (the WC one rectangle to x 4.25): B10 spans C12 → C13 (4.85 m) as a hidden beam regardless; the FF suite bedroom above has no wall on x 2.75 there; C13 stays in the WC's south wall y 19.25"),
  ("B11", (0, 4.7), (2.75, 4.7), "2.75", "hidden 0.20", "hidden", "stair / lift wall (R-1: y 4.7)"),
  ("B12", (0, 7.9), (2.75, 7.9), "2.75", "hidden 0.20", "hidden", "R-4b: unchanged, no wall on it on either floor (the suite bath runs y 6.9–9.9) · R-3: no FF wall on it (the suite bath runs y 6.9–10.4): a hidden beam C3 → C10 in the GF powder room's ceiling (R-1: a drop beam)"),
  ("B13", (0, 10.4), (2.75, 10.4), "2.75", "hidden 0.20", "hidden", "R-4b (9 Dec 2026, owner): NO WALL on it any more on either floor: the powder room / office wall (GF) and the suite bath / dressing wall (FF) both moved to y 9.9, wall on wall, 0.5 m north of this line; it stays as the hidden frame beam C4 → C11 in the office's ceiling (it ties the two columns and carries only the slab) · R-3 (8 Dec 2026): on the GF powder room / office wall again (wall on wall): the FF suite bath / dressing wall stands on that wall; a hidden beam C4 → C11 (R-2: a drop beam in the open kitchen)"),
  ("B14", (0, 14.4), (2.75, 14.4), "2.75", "hidden 0.20", "hidden", "basins / family WC wall · FF bedroom 2 / bath 3 wall"),
  ("B16", (1.4875, 1.675), (2.75, 1.675), "1.36", "0.20×0.40 total, soffit +3.20", "trimmer", "R-4b (option A, going 0.30): UNCHANGED (CSV y 1.675): tread 6 (own y 5.05–5.35) still ends under it, headroom 2.22 m · R-2: mirrored north–south (y 2.05 → 1.675) · R-1 (6 Dec 2026): the same stair 3.2 m north (y 5.25 → 2.05) · stair flip (2 Nov 2026, B16′): the opening edge over the lower (east) flight beside tread 6 (headroom 2.22 m to the beam soffit); from the riwaq line beam B10 to B17′ (beam on beam: normal at a stair well)"),
  ("B17", (1.4875, 1.675), (1.4875, 3.475), "1.80", "0.20×0.40 total, soffit +3.20", "trimmer", "R-4b (option A): 0.20 longer, CSV y 1.675–3.475 (it follows B18′) · R-2: mirrored (y 1.675–3.275) · R-1: 3.2 m north · B17′: on the lower flight's side of the split (x 1.39–1.59), never over the upper (west) flight; ends on B16′ and B18′"),
  ("B18", (0, 3.475), (1.4875, 3.475), "1.49", "0.20×0.40 total, soffit +3.20", "trimmer", "R-4b (9 Dec 2026, option A, going 0.30): moved 0.20 SOUTH with the top riser (CSV y 3.275 → 3.475; the top riser line CSV y 3.175 → 3.375; own y 3.65 → 3.45) · R-2: mirrored (the arrival edge, south) · R-1: 3.2 m north (the top riser line y 0.55) · B18′: the arrival edge (top riser line y 3.75) under the arrival strip, from the west wall to B17′"),
  ("B19", (4.25, 19.25), (4.25, 24.25), "5.00 (R-1: was 4.75)", "0.60×0.30 hidden (in the ribbed slab depth) or 0.25×0.50 drop, between C19 and C20", "hidden", "R-3 (8 Dec 2026): the FF FREE ROOM's east wall (FF-22: the gym's) = the south court's west edge, between C19 and C20; the slab x 0–4.25 still designed for ≈ 5 kN/m² live load · v2: the gym's east wall = the court's west wall, on a beam between two existing columns (a frame line, no transfer); its roof edge R3 above"),
  ("B20", (5.8, 19.25), (5.8, 20.55), "1.3 (+ rib to y 24)", "hidden rib 0.30", "hidden", "v2: the gym nib's east wall from C23, a light partition with the court door; nothing below"),
  ("B21", (10.0, 19.25), (10.0, 24.25), "4.75", "hidden rib 0.30", "hidden", "SUPERSEDED by B-U (FF-22: the office's west wall is on x 8.95) · v2: the court / office wall x 10.0, NON-load-bearing (the office roof spans N–S onto R5 / R8): its own weight only on a thickened rib"),
  ("B22", (0, 19.25), (2.75, 19.25), "2.75", "0.25×0.45 total, drop 0.25 below the 0.20 slab (soffit +3.12)", "drop", "v2: the double wall bedroom 3 / gym over the guest passage and the guest WC door (no GF wall below on x 0–1.25), between C6 and C13"),
)
#let beams-roof = (
  ("R1", (4.25, 6.5), (8.95, 6.5), "4.70", "0.25×0.45 drop", "edge", "courtyard sky hole, north edge (over the FF family living balustrade line)"),
  ("R2", (4.25, 13.0), (8.95, 13.0), "4.70", "0.25×0.45 drop", "edge", "courtyard sky hole, south edge = the clean double-height roof's north edge"),
  ("R3", (4.25, -1.0), (4.25, 24.25), "4.0 + 3.5 + 6.5 + 6.25 + 5.0 (N-1: from y −1.0; R-1: to y 24.25)", "0.25×0.50 total, 0.30 above the FF wall", "drop", "on the FF west rooms' east wall · V10.0: widened to 0.40 over y 6.5–8.8 under the malqaf head's west wall (L5); the gallery strip roof spans 1.35 m from it to R11 (X8); v2: on to y 24 over the gym's east wall = the court hole's west edge"),
  ("R11", (5.8, 6.5), (5.8, 13.0), "6.50 (V10.0: the malqaf head's east wall stands on it, y 6.5–8.8)", "0.25×0.45 total, soffit +6.75", "edge", "roof edge of the courtyard sky over the gallery strip, on C21–C22 (X8, owner: the colonnade continues to the roof, no cantilever)"),
  ("R4", (8.95, -1.0), (8.95, 24.25), "4.0 + 3.5 + 6.5 + 6.25 + 5.0 (N-1: from y −1.0; R-1: to y 24.25)", "0.25×0.50 total, 0.30 above the FF wall", "drop", "on the FF suite west wall; the double-height roof spans to it"),
  ("R5", (4.25, 19.25), (13.311, 19.25), "1.55 + 3.15 + 4.36", "0.25×0.50 total, soffit +6.70", "drop", "over the living's south wall (clerestory head +6.00, 0.70 m below the soffit) and the suite court north wall"),
  ("R19", (10.0, 19.25), (10.0, 24.25), "4.75", "edge rib 0.30 (thickened), on R5 and R8", "edge", "v2: the office roof's west edge = the court hole's east edge; the office roof spans N–S, so the x 10.0 wall below carries nothing (R6 of V7.1 / v1 removed)"),
  ("R20", (0, 19.25), (4.25, 19.25), "2.75 + 1.5", "0.25×0.45 drop", "drop", "v2: over the double wall bedroom 3 / gym: the gym roof's north support (C6 – C13 – C19)"),
  ("R21", (5.8, 19.25), (5.8, 20.55), "1.3 cantilever", "0.20×0.40", "edge", "v2: the gym nib's roof edge, a cantilever from C23 / R5 (or a light steel post at the corner): engineer"),
  ("R7", (0, -1.0), (10.775, -1.0), "2.75 + 1.5 + 4.7 + 1.825", "hidden in the 0.25 wall", "hidden", "north wall (N-1: on y −1.0, to the step's wall x 10.775)"),
  ("R8", (0, 24.25), (13.311, 24.25), "2.75 + 1.5 + 4.7 + 4.36", "hidden in the 0.25 wall; 0.25×0.60 over the court (C20 – C29 – C36)", "hidden", "south wall; v2: across the court's south side it is the facade frame carrying the cornice and the parapet over the open court (the infill below is the owner's choice)"),
  ("R-L5", (4.25, 8.7), (5.8, 8.7), "1.55", "0.25×0.45", "drop", "V10.0 (L5): under the malqaf head's south wall, between R3 and R11"),
  ("R10", (2.75, -1.0), (2.75, 24.25), "as B10", "hidden 0.20–0.30", "hidden", "riwaq line"),
)
// slab bays: (level, rect x0 y0 x1 y1, type, thickness, direction "EW" | "NS" | "cant W", note)
#let slabs-ff = (
  ((4.25, 16.65, 8.95, 19.25), "the back liwan's slab at +3.6 (idea step 37)", "0.20 solid, soffit +3.40 flush to the edge", "NS", "idea-ne-corner (draft): over the south liwan, between the upstand edge beam B3′ on y 16.65 and the living / men's majlis wall y 19.25; 4.7 m riwaq wall → the beam B-V on x 8.95 (R-4b: the GF wall under it is back), no middle column; first floor over it: the gallery to the owner's suite (FF redesign to follow); the double-height void of V11 (y 13–19.25) becomes y 13–16.65"),
  ((4.25, 5.1, 8.95, 7.9), "the north liwan's single-storey slab (idea step 36)", "0.20 solid, soffit +3.40 flush to the edge", "NS", "idea-ne-corner (draft): y 5.1–7.9 between the women's majlis wall and the upstand edge beam B2′ on y 7.9; 4.7 m riwaq wall → service wall, no middle column; the courtyard sky from y 7.9 (the branch's GF; the beams B2 / B3 / B6 of V11 below are not yet redrawn for the idea)"),
  ((0, 4.7, 2.25, 6.9), "lift: FF slab opening (R-1: beside the stair, y 4.7–6.9; installed at construction, V6.3)", "0.20 solid", "NS", "lift"),
  ((0, -1.0, 2.75, 4.7), "stair: L-shaped opening + flight slabs", "0.15 flights", "NS", "R-4b (option A, going 0.30): the arrival strip CSV y 3.375–4.6, the opening ≈ 8.5 m², B18′ on CSV y 3.475 · R-2 (6 Dec 2026): the stair mirrored north–south in the same well (y −1.0–4.7): the opening, the arrival strip (CSV y 3.175–4.6, at the SOUTH end) and the trimmers mirrored: CSV y = 6.925 − the y of this note and of the stair page · flipped (2 Nov 2026): opening x 0.125–1.39 y 3.75–7.80 + x 1.39–2.65 y 5.35–7.80 (about 8.2 m2), the arrival strip y 2.30–3.75 and the slab over the lower flight's treads 1–6 at the north end, see the stair page"),
  ((0, 6.9, 2.75, 10.4), "solid", "0.20", "EW", "R-4b: the GF powder room under it and the FF suite bath on it (both y 6.9–9.9, wet over wet); the FF wall y 9.9 on the GF wall y 9.9 (wall on wall); B12 and B13 hidden, no wall on them (R-3: the wall on y 10.4)"),
  ((0, 10.4, 2.75, 24.25), "solid", "0.20", "EW", "west wash block, 2.75 m bays · R-3: the FF dressing / bedroom wall y 12.9 on the new beam B-X; the bay y 19.25–24.25 under the FF free room for ≈ 5 kN/m² too"),
  ((2.75, -1.0, 4.25, 19.25), "solid", "0.20", "EW", "riwaq, 1.5 m (N-1: from y −1.0; the lobby strip x 0–2.25 × y −1–0 north of the lift spans 2.25 m)"),
  ((4.25, -1.0, 8.95, 6.5), "solid", "0.20", "NS", "women's majlis roof: 4.0 + 3.5 m to beam B1 (N-1: the north span 3.0 → 4.0 m; B1 on y 3.0 unchanged; a 0.20 solid slab still spans 4.0 m, or B1 moves to y 2.5 for equal spans: the engineer)"),
  ((4.25, 6.5, 5.8, 19.25), "solid, the projection", "0.20 (0.35 if option c)", "EW", "1.55 m between B4 and the edge beam B3 (V6.4)"),
  ((8.95, -1.0, 10.775, 6.5), "solid", "0.20", "EW", "laundry / malqaf chamber, 1.825 m (N-1: from y −1.0; the idea's step: x 10.775)"),
  ((8.95, 6.5, 13.311, 13.0), "ribbed (hollow block)", "0.30 (25+5)", "EW", "kitchen roof; suite bath sunken 0.15 (depressed zone x 10.3–13.311 y 6.5–10.45)"),
  ((8.95, 13.0, 13.311, 19.25), "ribbed", "0.30", "EW", "dining roof; half on beam B5"),
  ((2.75, 19.25, 13.311, 24.25), "ribbed", "0.30", "NS", "men's majlis roof · R-1 (6 Dec 2026): the span 4.75 → 5.0 m N–S (the south wall y 24.25): ribbed 0.30 = span / 16.7; R-3 (8 Dec 2026): designed for the GYM load ≈ 5 kN/m² under BOTH south rooms (the gym east, the free room west), extra reinforcement, so either room can take the gym: the engineer checks the rib spacing or a 0.35 depth and the deflection; no column inside the majlis · FF-22 / R-3: the FF FREE ROOM over x 0–4.25 (its east wall on B19), the GYM over x 8.95–14.3 (its west wall on B-U), the SOUTH COURT x 4.25–8.95 a roof terrace open to the sky: waterproofed, falls to drains, a parapet / railing on y 24"),
)
#let slabs-roof = (
  ((0, -1.0, 2.75, 24.25), "solid", "0.20", "EW", "west band and lift / shaft heads (N-1: from y −1.0)"),
  ((2.75, -1.0, 4.25, 24.25), "solid", "0.20", "EW", "riwaq / gallery line (N-1: from y −1.0)"),
  ((4.25, -1.0, 8.95, 6.5), "solid", "0.20", "EW", "bedroom 3 / the kids' room: 4.7 m (N-1: from y −1.0)"),
  ((4.25, 6.5, 5.8, 13.0), "solid", "0.20", "EW", "over the gallery strip: 1.55 m from R3 to the roof edge beam R11 on C21–C22 (X8; V6.4)"),
  ((4.25, 13.0, 8.95, 19.25), "solid, flat, no beams in the void", "0.22", "EW", "the double-height living roof: 4.7 m R3 → R4, clean soffit"),
  ((8.95, 0, 13.311, 19.25), "ribbed", "0.30", "EW", "bedroom 1 / suite: 4.36 m"),
  ((0, 19.25, 4.25, 24.25), "ribbed", "0.30", "NS", "R-3: the free room's roof (v2: the gym's), 5.0 m (R-1) from R20 to R8 (light-roof option: an insulated steel deck, to decide)"),
  ((4.25, 19.25, 5.8, 20.55), "solid", "0.20", "EW", "v2: the gym nib's roof, 1.55 m from R3 to R21"),
  ((10.0, 19.25, 13.311, 24.25), "ribbed", "0.30", "NS", "R-3: the gym's roof (v2: the office's), 5.0 m (R-1) from R5 to R8, its west edge rib R19 on the court (light-roof option)"),
)
// the voids (no slab): FF courtyard sky + double-height; roof courtyard sky + suite court
#let voids-ff = (((5.8, 6.5, 8.95, 13.0), "courtyard sky"), ((5.8, 13.0, 8.95, 19.25), "double-height void"))
#let voids-roof = (((5.8, 6.5, 8.95, 13.0), "courtyard sky"), ((5.8, 19.25, 10.0, 24.25), "suite court"), ((4.25, 20.55, 5.8, 24.25), "suite court"))   // v2: the court from the gym to the office, open to the sky; the roof slab over the stair well closed (1 Nov 2026)

// ---------- helpers ----------
#let q(p) = (p.at(0), -p.at(1))
#let r2(v) = str(calc.round(v, digits: 2))
#let ink = rgb("#3d4a45")
#let green = rgb("#2f6b4f")
#let red = rgb("#b5452f")
#let blue = rgb("#1f4e79")
#let orange = rgb("#c25b00")
#let kind-stroke(k) = if k == "drop" { 2.4pt + blue } else if k == "hidden" { (paint: blue, thickness: 1.2pt, dash: "dashed") } else if k == "edge" { 2pt + orange } else if k == "trimmer" { 1.6pt + red } else { 2pt + blue }
#let H(t) = text(9pt, weight: "bold", fill: green, t)

#let plan(title, rooms, cols, beams, slabs, voids, scale: 0.5cm, cores: false, show-cols: true) = cetz.canvas(length: scale, {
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
    else { line(q((b.at(2), cy)), q((b.at(0) + 0.15, cy)), stroke: 0.6pt + green, mark: (end: "stealth", fill: green, scale: 0.4)) }
    content(q((cx, cy + 0.42)), text(3.9pt, fill: green)[#th #if dir == "cant W" [cant.] else if t.starts-with("ribbed") [rib] else [solid]])
  }
  // beams
  for (id, a, b, sp, sz, k, n) in beams {
    line(q(a), q(b), stroke: kind-stroke(k))
    let m = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
    let vertical = calc.abs(a.at(0) - b.at(0)) < 1e-6
    content(q(if vertical { (m.at(0) + 0.3, m.at(1)) } else { (m.at(0), m.at(1) - 0.3) }), angle: if vertical { 90deg } else { 0deg }, text(4pt, weight: "bold", fill: if k == "trimmer" { red } else if k == "edge" { orange } else { blue })[#id · #sp])
  }
  if cores { for (n, P) in rc-walls { if P.len() > 2 { poly(P, fill: luma(90), stroke: none) } else { line(q(P.at(0)), q(P.at(1)), stroke: 4pt + luma(90)) } } }
  if show-cols {
    for (id, x, y, l, s, to, n) in cols {
      if to.starts-with("FF") { circle(q((x, y)), radius: 0.22, fill: orange, stroke: none) } else { rect(q((x - 0.2, y - 0.2)), q((x + 0.2, y + 0.2)), fill: ink, stroke: none) }
      content(q((x + 0.32, y - 0.32)), anchor: "west", text(3.7pt, fill: ink, id))
    }
  }
  content(q((6.65, -0.9)), text(7pt, weight: "bold", title))
  line(q((0, 25)), q((5, 25)), stroke: 1pt + ink); content(q((2.5, 25.45)), text(5pt)[5 m])
})

// ================= PAGE 1 · approach + ground floor (columns, cores, footings) =================
#text(14pt, weight: "bold", fill: green)[Preliminary structural study · Taif / Palm House V6.3]
#h(6pt) #text(7.5pt, fill: gray)[architectural coordination study · every size ASSUMED, to be calculated by the structural engineer · beam depths are TOTAL depths including the slab · CSV coordinates, north up]
#v(1pt)
#block(fill: rgb("#fbe3dd"), inset: 4pt, radius: 2pt, width: 100%)[#text(7.5pt, weight: "bold", fill: red)[ALL CHECKS PASSED means the drawings are consistent; it does not mean strength, deflection or vibration were calculated.]]
#v(2pt)
#grid(columns: (auto, 1fr), column-gutter: 12pt,
  plan([Ground floor · columns (■ in the walls, ● colonnade, all to the roof: X8), RC boxes (dark), tie beams on the column lines], GF, columns, (), (), (), cores: true),
  [
    #H[The idea: a simple RC skeleton, walls on walls]
    - A *reinforced-concrete frame* (columns, beams, slabs) with *block infill*, as Saudi contractors build every villa. Columns stand on the existing wall lines, hidden in the walls; *every column runs from its footing to the roof* (the three colonnade columns too, since X8: they carry the edge beam B3 and the roof edge beam R11). No transfer beam carries a column.
    - *V11-idea · R-4b (9 Dec 2026):* the powder room / office wall (GF) and the suite bath / dressing wall (FF) both on *y 9.9*, wall on wall (*B13* hidden, no wall on it; *B-X* kept); the *wall on x 8.95 back* under *B-V*; the stair's going 0.30 (*B18′ 0.20 south, B17′ 1.80*). *R-1 … R-3 (6–8 Dec 2026, the owner's review):* (a) the *stair* in the well y −1.0–4.7, *flipped north–south in R-2* (start and arrival at its south end beside the lift W1; the trimmers mirrored; the utility + storage room under it). (b) R-2: the *step-line beam B-O on y 4.30* (x 4.25 → 10.775, then the step wall to x 14.3), *B-W on y 2.3* under the room 3 / kids' wall, B-P to y 2.3. (c) *R-3:* the suite bath / dressing wall y 10.4 on the *GF powder room / office wall* (wall on wall; B13 hidden again); the dressing / bedroom wall on the *new beam B-X (y 12.9)*; the men's majlis roof for the *gym load ≈ 5 kN/m² under BOTH south rooms*. (d) R-1: the *south wall y 24.25* (the majlis roof spans *5.0 m*, ribbed 0.30), B-U and B19 5.0 m; *column C37* at (8.95, 16.65), the *upstand beam B-V*. Every FF wall stands on a GF wall or on a beam.
    - *Spans 2.2–6.5 m.* The only spans above 6 m are on the courtyard lines (x 4.25, 5.8, 8.95: 6.5 and 6.25 m), because the courtyard and the double-height living must stay free of columns; they get drop beams ≈ 0.50–0.55 total depth (0.30–0.35 below the slab).
    - *Slabs:* solid 0.20 m where spans are small (west band, riwaq, projection, roofs of 4.7 m), hollow-block *ribbed 0.30 m* (25+5) for the 4.36–4.75 m bays of the east band and the men's majlis roof. The double-height living's roof is a *flat solid slab 0.22 m spanning 4.7 m east–west* between the two long walls: *no beam crosses the void* (§ options; a common span for a 0.22 solid slab, not calculated).
    - *Foundations (assumed):* isolated pad footings ≈ 1.5 × 1.5 m under the columns, strip footings under the RC boxes, RC tie beams on the column lines at ground level; the lift pit 1.2 m deep; the air duct (studies/air_system.typ v2, route A): a small dry sealed box 0.9 × 0.9 (0.6 × 0.6 clear, assumed) leaving the tower base pit westward and running under the women's majlis to a chamber under the courtyard floor: top −1.00, just under the tie beams, clear of the pads except at its two ends. *No soil report yet* (X9).
    #v(3pt)
    #H[Balanced stiffness · a proposal, NOT calculated]
    - *West:* the lift shaft (W1, RC walls on 3 sides), the west shaft (W2) and the stair walls make a stiff core at x 0–2.75 (its stiffness is not calculated here).
    - *East, to match it:* the solid laundry / maid wall on x 8.95 (W3, no openings, 6.5 m) and the cut wall (W4) are proposed as RC walls 0.20 m (W5, the kitchen's north wall, is dropped in V6.4: that wall is now a partition at y 7.0 and the y 6.5 line is the beam B6), intended as an east box of a similar order of stiffness at a similar distance from the centre, so that the centre of stiffness stays near the centre of mass. *Not calculated:* the engineer models the lateral system (frame + walls) and confirms it.
    - *Why:* the house is a long pentagon (13.3 × 24 m); with stiff elements only on the west, wind and earthquake would tend to twist it about the west core. The seismic design category for Taif and the wind case are to be taken from SBC 301 by the engineer; not assessed here.
    #v(3pt)
    #H[Column lines and spans]
    #table(columns: (auto, 1fr, auto), stroke: none, inset: 2pt, fill: (_, y) => if calc.even(y) { rgb("#efece4") },
      [*Line*], [*Columns at y (or x)*], [*Spans (m)*],
      [x 0 and x 2.75 (R-1)], [y −1 · 4.7 · 7.9 · 10.4 · 14.4 · 19.25 · 24.25], [5.7 · 3.2 · 2.5 · 4.0 · 4.85 · 5.0],
      [x 4.25 and x 8.95], [y 0 · 3.0 · 6.5 · 13.0 · 19.25 · 24], [3.0 · 3.5 · 6.5 · 6.25 · 4.75],
      [x 5.8 (colonnade, to the FF)], [y 6.5 · 13.0 · 19.25], [6.5 · 6.25],
      [cut wall], [(10.461, 0) · (11.982, 2.8) · (13.311, 5.245)], [3.2 · 3.6],
      [x 13.311], [y 6.0 · 10.45 · 13.0 · 19.25 · 24], [4.45 · 2.55 · 6.25 · 4.75],
      [y 0 / y 24 (cross)], [x 0 · 2.75 · 4.25 · 8.95 · 13.311 (cut corner at 10.461)], [2.75 · 1.5 · 4.7 · 4.36 (1.1)],
      [y 6.5 · 13.0 · 19.25 (cross)], [x 4.25 · 5.8 · 8.95 · 13.311 (+ 2.75 at y 19.25)], [1.55 · 3.15 · 4.36],
    )
  ],
)

// ================= PAGE 2 · first-floor slab and beams =================
#pagebreak()
#text(12pt, weight: "bold", fill: green)[First-floor slab (+3.40 … +3.60) · beams and slab directions]
#h(6pt) #text(7pt, fill: gray)[blue = drop beams · dashed = hidden beams (slab depth) · orange = edge beams of the openings · red = stair trimmers · green arrows = slab span · sizes width × depth, assumed]
#v(2pt)
#grid(columns: (auto, 1fr), column-gutter: 12pt,
  plan([First-floor slab · beams B1–B21], FF, columns, beams-ff, slabs-ff, voids-ff),
  [
    #set text(6.4pt)
    #table(columns: (auto, auto, 1fr, 1.3fr), stroke: none, inset: 1.8pt, fill: (_, y) => if calc.even(y) { rgb("#efece4") },
      [*Beam*], [*Span (m)*], [*Size, assumed*], [*Carries / note*],
      ..beams-ff.map(((id, a, b, sp, sz, k, n)) => ([*#id*], [#sp], [#sz], [#n])).flatten())
    #v(2pt)
    #H[First-floor walls and what carries them]
    #table(columns: (1fr, 1fr), stroke: none, inset: 1.8pt, fill: (_, y) => if calc.even(y) { rgb("#efece4") },
      [*On a wall below (block infill under a hidden beam)*], [*Nothing below → beam or light partition*],
      [x 0, x 13.311, y 0, y 24, the cut wall (outer walls); x 2.75 at the lift and landing; x 2.25 lift; y 2.2, 7.9, 10.4 (shaft), 14.4, 16.1 (bath 3 = GF family WC), 19.25 (majlis north wall), x 1.5 shaft; x 8.95 y 6.5–13 (courtyard east wall); y 13.0 line inside the suite (kitchen / dining wall)],
      [*y 3.0* kids' / family living → *B1*; *x 4.25 y 13–19.25* bedrooms' east wall over the riwaq glazing and the entrance arch (on the solid TV wall from y 14.5) → *B4*; *x 8.95 y 13–19.25* suite bedroom west wall over the open ceiling change → *B5*; *y 6.5 x 8.95–13.311* bedroom 1 / suite wall over the maid wing (the kitchen's north wall moved to y 7.0, V6.4) → *B6* drop beam; *x 4.25 y 19.25–24* office → *B19* rib; *x 5.6* gym route → *B20*; *x 11.586* treadmill arm → *B21*; *y 21.25* gym north wall (7.7 m, east–west across the ribs) → *light partition on the slab* (X6); suite walls x 10.3, y 10.45, x 12.211, y 8.0, y 11.9, y 13.9 over the kitchen → light partitions (100 mm block or dry wall) on the ribbed slab, or hidden beams under the bath walls; y 11.0 (bath / niche / bedroom 2) and y 9.2 x 1.5–4.25 (family bath north) → light partitions; x 2.2 bath 3 / bedroom 3 entry → light; y 5.3 and x 10.15 (bedroom 1 / family link) → light; linen front y 0.7 → joinery],
    )
  ],
)

// ================= PAGE 3 · roof =================
#pagebreak()
#text(12pt, weight: "bold", fill: green)[Roof slab (+7.00 … +7.20) · beams and slab directions]
#h(6pt) #text(7pt, fill: gray)[the courtyard sky and the suite court are holes; the double-height living is roofed by a flat slab with no beam in the void; the colonnade C21–C23 continues to the roof (X8), the gallery strip roof on R11]
#v(2pt)
#grid(columns: (auto, 1fr), column-gutter: 12pt,
  plan([Roof slab · beams R1–R10], FF, columns.filter(c => not c.at(5).starts-with("FF")), beams-roof, slabs-roof, voids-roof),
  [
    #set text(6.6pt)
    #table(columns: (auto, auto, 1fr, 1.3fr), stroke: none, inset: 1.8pt, fill: (_, y) => if calc.even(y) { rgb("#efece4") },
      [*Beam*], [*Span (m)*], [*Size, assumed*], [*Carries / note*],
      ..beams-roof.map(((id, a, b, sp, sz, k, n)) => ([*#id*], [#sp], [#sz], [#n])).flatten())
    #v(3pt)
    #H[Slab bays (first floor and roof)]
    #table(columns: (auto, 1fr, auto, auto, 1.3fr), stroke: none, inset: 1.6pt, fill: (_, y) => if calc.even(y) { rgb("#efece4") },
      [*Level*], [*Bay (x0 y0 – x1 y1)*], [*Type*], [*Span*], [*Note*],
      ..slabs-ff.map(((b, t, th, d, n)) => ([FF], [#r2(b.at(0)) #r2(b.at(1)) – #r2(b.at(2)) #r2(b.at(3))], [#t #th], [#d], [#n])).flatten(),
      ..slabs-roof.map(((b, t, th, d, n)) => ([roof], [#r2(b.at(0)) #r2(b.at(1)) – #r2(b.at(2)) #r2(b.at(3))], [#t #th], [#d], [#n])).flatten())
  ],
)

// ================= PAGE 4 · sections =================
#pagebreak()
#text(12pt, weight: "bold", fill: green)[Sections · schematic, levels to confirm]
#h(6pt) #text(7pt, fill: gray)[A east–west through the riwaq, the courtyard and the colonnade (y 10) · B east–west through the living, the double-height void and the dining (y 16.5) · C north–south through the middle band (x 7.3)]
#let sec(length: 0.62cm, cut, body) = cetz.canvas(length: length, {
  import cetz.draw: *
  let T(p, t, size: 4.6pt, fill: ink, anchor: "center") = content(p, anchor: anchor, text(size, fill: fill, t))
  let slab(x0, x1, z) = rect((x0, z - lvl.slab), (x1, z), fill: luma(120), stroke: none)
  let beam(x, z, w, d, col: blue) = rect((x - w / 2, z - d), (x + w / 2, z - lvl.slab), fill: col, stroke: none)   // d = TOTAL depth incl. the slab
  let col(x, z0, z1) = rect((x - 0.15, z0), (x + 0.15, z1), fill: ink, stroke: none)
  let wall(x, z0, z1, t: 0.2) = rect((x - t / 2, z0), (x + t / 2, z1), fill: luma(200), stroke: 0.3pt + luma(120))
  let up(x, z, w, d) = rect((x - w / 2, z - lvl.slab), (x + w / 2, z - lvl.slab + d), fill: orange, stroke: none)   // an upturned beam: d = TOTAL depth from the slab underside
  line((-1, 0), (14.5, 0), stroke: 0.8pt + ink)
  for (z, l) in ((0, [±0.00]), (3.6, [+3.60]), (7.2, [+7.20])) { line((-0.9, z), (-0.3, z), stroke: 0.4pt + gray); T((-1.0, z), l, size: 4.2pt, fill: gray, anchor: "east") }
  body(slab, beam, col, wall, T, up)
  T((-1, -0.6), [W], anchor: "west"); T((14.5, -0.6), [E], anchor: "east")
  T((6.6, 8.6), cut, size: 6pt)
})
#grid(columns: (1fr, 1fr), column-gutter: 8pt, row-gutter: 4pt,
  sec([A · y 10: riwaq · courtyard · colonnade · kitchen], (slab, beam, col, wall, T, up) => {
    // GF slab, walls / columns on the cut
    slab(-0.125, 13.436, 0)
    for x in (0, 2.75, 4.25, 8.95, 13.311) { wall(x, 0, 3.4, t: if x == 0 or x == 13.311 { 0.25 } else { 0.2 }) }
    col(0, 0, 7.0); col(2.75, 0, 7.0); col(4.25, 0, 7.0); col(8.95, 0, 7.0); col(13.311, 0, 7.0)
    col(5.8, 0, 7.0); T((5.8, -0.4), [C21–C23 Ø0.30 to the roof (X8)], size: 4pt, fill: orange)
    // FF slab: west band to x 5.8 (projection, V6.4), east from 8.95
    slab(-0.125, 5.8, 3.6); slab(8.95, 13.436, 3.6)
    beam(4.25, 3.6, 0.25, 0.5); T((4.25, 2.95), [B4 0.50 total · soffit +3.10], size: 3.8pt, fill: blue, anchor: "east")
    up(5.8, 3.6, 0.25, 0.5); T((5.95, 4.05), [B3 upturned: 0.50 total = 0.30 above the slab, the sill of the gallery window W1], size: 3.8pt, fill: orange, anchor: "west")
    beam(8.95, 3.6, 0.25, 0.3)
    for x in (0, 2.75, 4.25, 8.95, 13.311) { wall(x, 3.6, 7.0, t: if x == 0 or x == 13.311 { 0.25 } else { 0.2 }) }
    T((1.375, 1.7), [utility · shaft], size: 4pt); T((3.5, 1.7), [riwaq], size: 4pt); T((7.27, 1.0), [courtyard · open], size: 4.2pt, fill: blue); T((11.1, 1.7), [kitchen], size: 4pt)
    T((1.375, 5.3), [family bath], size: 4pt); T((3.5, 5.3), [gallery], size: 4pt); T((4.9, 5.0), [proj.], size: 3.6pt); T((11.1, 5.3), [suite lobby · bath], size: 4pt)
    T((7.37, 5.0), [sky 3.15], size: 4.2pt, fill: blue)
    // roof: west to 5.8 (on R11 and the colonnade), east from 8.95
    slab(-0.125, 5.8, 7.2); slab(8.95, 13.436, 7.2)
    beam(4.25, 7.2, 0.25, 0.5); T((4.25, 6.55), [R3], size: 3.8pt, fill: blue, anchor: "east"); beam(8.95, 7.2, 0.25, 0.5); T((9.2, 6.55), [R4], size: 3.8pt, fill: blue, anchor: "west")
    beam(5.8, 7.2, 0.25, 0.45); T((5.2, 7.5), [R11 on C21–C22], size: 3.6pt)
  }),
  sec([B · y 16.5: living (TV wall) · double-height void · dining · suite], (slab, beam, col, wall, T, up) => {
    slab(-0.125, 13.436, 0)
    for x in (0, 2.75, 13.311) { wall(x, 0, 3.4, t: if x == 0 or x == 13.311 { 0.25 } else { 0.2 }) }
    wall(4.25, 0, 1.2); T((4.4, 1.4), [low wall 1.20], size: 3.6pt, anchor: "west")
    col(0, 0, 7.0); col(2.75, 0, 7.0); col(4.25, 0, 7.0); col(8.95, 0, 7.0); col(13.311, 0, 7.0)
    T((4.25, -0.4), [C18–C19 beyond], size: 3.6pt); T((8.95, -0.4), [C27–C28 beyond], size: 3.6pt)
    slab(-0.125, 5.8, 3.6); slab(8.95, 13.436, 3.6)
    beam(4.25, 3.6, 0.25, 0.5); up(5.8, 3.6, 0.25, 0.5)
    beam(8.95, 3.6, 0.25, 0.55); T((9.2, 2.9), [B5 0.55 total = 0.35 below the dining ceiling · soffit +3.05], size: 3.8pt, fill: blue, anchor: "west")
    for x in (0, 2.75, 4.25, 8.95, 13.311) { wall(x, 3.6, 7.0, t: if x == 0 or x == 13.311 { 0.25 } else { 0.2 }) }
    T((1.375, 1.7), [serving], size: 4pt); T((3.5, 1.7), [riwaq], size: 4pt); T((6.6, 2.4), [living · double height], size: 4.4pt); T((11.1, 1.7), [dining · ceiling +3.40], size: 4pt)
    T((1.375, 5.3), [bedroom 3], size: 4pt); T((3.5, 5.3), [gallery], size: 4pt); T((11.1, 5.3), [suite bedroom], size: 4pt)
    slab(-0.125, 13.436, 7.2)
    beam(4.25, 7.2, 0.25, 0.5); beam(8.95, 7.2, 0.25, 0.5); T((6.6, 6.55), [roof: flat solid 0.22, 4.7 m, no beam in the void], size: 3.8pt, fill: green)
  }),
)
#v(4pt)
#cetz.canvas(length: 0.52cm, {
  import cetz.draw: *
  let T(p, t, size: 4.6pt, fill: ink, anchor: "center") = content(p, anchor: anchor, text(size, fill: fill, t))
  let slab(y0, y1, z) = rect((y0, z - lvl.slab), (y1, z), fill: luma(120), stroke: none)
  let beam(y, z, w, d, col: blue) = rect((y - w / 2, z - d), (y + w / 2, z - lvl.slab), fill: col, stroke: none)   // d = TOTAL depth
  let wall(y, z0, z1, t: 0.2) = rect((y - t / 2, z0), (y + t / 2, z1), fill: luma(200), stroke: 0.3pt + luma(120))
  line((-1, 0), (25, 0), stroke: 0.8pt + ink)
  for (z, l) in ((0, [±0.00]), (3.6, [+3.60]), (7.2, [+7.20])) { T((-1.0, z), l, size: 4.2pt, fill: gray, anchor: "east") }
  slab(-0.125, 24.375, 0)
  for y in (0, 6.5, 13.0, 19.25, 24.25) { wall(y, 0, 3.4, t: if y == 0 or y == 24.25 { 0.25 } else { 0.2 }) }   // R-1: the south wall y 24.25
  T((3.25, 1.7), [women's majlis]); T((9.75, 1.0), [courtyard · open], fill: blue); T((16.1, 2.4), [living · double height]); T((21.6, 1.7), [men's majlis])
  slab(-0.125, 6.5, 3.6); slab(19.25, 24.375, 3.6)
  beam(3.0, 3.6, 0.25, 0.4); T((3.0, 2.95), [B1 0.40 total · soffit +3.20 (or hidden in 0.30 rib)], size: 3.8pt, fill: blue)
  beam(6.5, 3.6, 0.25, 0.4); T((6.75, 2.95), [B2], size: 3.8pt, fill: orange, anchor: "west")
  beam(19.25, 3.6, 0.25, 0.45); T((19.0, 2.95), [B8], size: 3.8pt, fill: blue, anchor: "east")
  T((21.6, 3.95), [majlis roof: ribbed 0.30, ribs N–S 5.0 (R-1) · ≈ 5 kN/m² (gym, R-3)], size: 3.8pt, fill: green)
  wall(3.0, 3.6, 7.0, t: 0.1); T((3.0, 5.3), [kids' · living · y 3.0 light], size: 3.8pt)
  wall(19.25, 3.6, 7.0); line((19.25, 5.0), (19.25, 6.0), stroke: 2.5pt + rgb("#1f7a99")); T((19.0, 5.5), [clerestory +5.00–6.00], size: 3.6pt, fill: rgb("#1f7a99"), anchor: "east")
  wall(21.25, 3.6, 7.0, t: 0.1); T((21.25, 5.3), [gym N wall · light], size: 3.6pt); wall(24.25, 3.6, 7.0, t: 0.25)
  T((20.25, 4.6), [suite court · open], size: 3.6pt, fill: blue)
  slab(-0.125, 6.5, 7.2); slab(13.0, 19.25, 7.2); slab(21.25, 24.375, 7.2)
  beam(6.5, 7.2, 0.25, 0.45); T((6.5, 6.55), [R1], size: 3.8pt, fill: orange); beam(13.0, 7.2, 0.25, 0.45); T((13.0, 6.55), [R2], size: 3.8pt, fill: orange)
  beam(19.25, 7.2, 0.25, 0.5); T((19.0, 6.35), [R5 soffit +6.70 ≥ head +6.00], size: 3.6pt, fill: blue, anchor: "east")
  beam(21.25, 7.2, 0.25, 0.5); T((21.5, 6.85), [R6 drop, not upturned · path not verified], size: 3.6pt, fill: blue, anchor: "west")
  T((9.75, 6.4), [sky], fill: blue); T((16.1, 6.6), [DH roof flat, clean], size: 3.8pt, fill: green)
  T((-1, -0.6), [N], anchor: "west"); T((24, -0.6), [S], anchor: "east"); T((12, 8.4), [C · x 7.3: women's majlis · courtyard · double-height living · men's majlis roof · gym], size: 6pt)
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
#text(12pt, weight: "bold", fill: green)[Special zones · options compared (none imposed)]
#v(2pt)
#set text(6.7pt)
#grid(columns: (1fr, 1fr), column-gutter: 14pt,
  [
    #H[1 · The west projection: edge beam B3 on C21–C23 (spans 6.5 and 6.25 m)]
    #table(columns: (auto, 1fr, 1fr, 1fr), stroke: none, inset: 2pt, fill: (_, y) => if calc.even(y) { rgb("#efece4") },
      [], [*(a) drop beam*], [*(b) upturned beam*], [*(c) deeper slab edge*],
      [size (total, incl. the 0.20 slab)], [0.25 × 0.50: 0.30 below the slab, soffit +3.10], [0.25 × 0.50: 0.30 above the structural slab (top +3.90), i.e. ≈ 0.22–0.25 visible above a finished floor of 0.05–0.08; if the engineer needs 0.60 total, 0.40 above the slab], [slab 0.35 over the 1.35 m strip, no beam],
      [what you see], [a 0.30 m downstand along the colonnade, 3.10 clear under it; the courtyard reads as a riwaq with a beam], [a flush soffit at +3.40 over the colonnade; the upstand is the solid base of the gallery railing, the railing on it up to 1.10], [flush soffit, a thicker slab edge 0.35 seen from the courtyard],
      [structure], [standard; the stiffest], [standard; the slab hangs from the beam's bottom (stirrups) – routine], [a 1.35 m wide, 0.35 deep band over 6.5 m: depth/span ≈ 1/18, deflection-sensitive, heavy],
      [cost], [lowest], [≈ same formwork; saves the railing base], [more concrete and steel],
      [note], [an acceptable alternative], [*the owner's architectural preference*: flush colonnade soffit, railing base included; the engineer decides between (a) and (b)], [only if a flush soffit AND an open railing are wanted],
    )
    #v(3pt)
    #H[2 · The double-height living: a clean ceiling (preferred, not a rule)]
    - *Option 1 · flat solid roof slab 0.22 m spanning 4.7 m east–west* from the FF west rooms' wall (R3) to the suite wall (R4): no beam in the void, the two beams sit on the walls (invisible). A common span for a 0.22 solid slab (not calculated); cost ≈ a normal solid slab. *This study's preference.*
    - *Option 2 · ribbed 0.30 slab, ribs east–west:* lighter and cheaper for the contractor, but a ribbed soffit (or a false ceiling) over the void; still no cross beam.
    - *Option 3 · a cross beam on y 16.1 (mid-void) + 0.18 slab:* the cheapest in material, but a 0.45 m beam across the void, 7 m up, in the family's main room. Not recommended unless the engineer finds option 1 too deep.
    - The void's walls: x 4.25 and x 8.95 are 7 m high but tied by the FF slab on their outer sides (the gallery / projection on the west, the suite floor on the east). The south wall (y 19.25, x 5.6–8.95, with the clerestory) is tied at +3.6 only by the men's majlis roof slab on its south face, and at +7.0 by the roof: *one tall wall, 7 m, tied on one side at mid-height* (X7).
    #v(3pt)
    #H[3 · Living ↔ dining opening (x 8.95, 6.25 m) under the suite wall: beam B5]
    - A drop beam 0.25 × 0.55 total between C27 (8.95, 13.0) and C28 (8.95, 19.25); it carries the suite bedroom's west wall (3.4 m block), half the dining roof (ribbed, 4.36 m) and the roof beam R4 above the wall. 0.35 below the 0.20 slab: soffit +3.05 before finishes.
    - *It can sit exactly on the ceiling-height change line:* the dining ceiling is at +3.40, the living has no ceiling, so the beam's 0.35 m below the dining ceiling becomes the step itself: one face of the double height. Headroom under it 3.05 m (≥ 2.40 required).
    - *Alternative:* a wide-shallow beam 0.60 × 0.40 total (soffit +3.20) if the step should be thinner; or make the suite wall a light partition so the beam carries only the slab (0.25 × 0.45 total, soffit +3.15).
  ],
  [
    #H[4 · Men's majlis roof (10.56 × 4.75 m) carrying the gym, the arm and the office]
    - *Span direction north–south, 4.75 m:* a ribbed (hollow-block) slab 0.30 m (25+5), ribs from the majlis north wall (B8) to the south wall (B9). *No column inside the majlis* (the room must stay free: 10.56 m long, seating at the east end).
    - *South wing v2 (1 Nov 2026), traced:* the *gym* (x 0–4.25) sits inside the column frame C6 / C13 / C19 (y 19.25) – C7 / C14 / C20 (y 24): its floor is the west wash block's 0.20 solid slab on the west outer wall and B10 (x 2.75, C13 – C14, over the foyer's 1.8 m opening) plus a 1.5 m strip of the majlis roof to B19; its east wall stands on *B19 between C19 and C20* (a frame line, no transfer); its north double wall on B8 (x 2.75–4.25) and on the new drop beam *B22* (C6 – C13: no ground-floor wall under x 0–1.25); its south wall on B9. The treadmill stands on the 2.75 m solid bay next to the outer wall (the stiffest bay of the wing).
    - The *office* (x 10–13.311): its roof spans N–S 4.75 m onto R5 / R8 with an edge rib R19 on the court, so its west wall x 10.0 is *non-load-bearing* (own weight on rib B21). The *court* (x 4.25–10): a terrace on the majlis roof (ribbed 0.30, 4.75 m): a depressed zone 0.10–0.15 for the falls and the low thresholds, waterproofing, a box gutter along the south side, linear drains at the doors; live load as a private terrace (≈ 3 kN/m², SBC 301, the engineer), finishes ≈ 2 kN/m², planters local. The gym's *nib* (1.55 × 1.3): light partitions, its roof on R3 and a 1.3 m cantilever R21 from C23.
    - *Removed:* the gym's south arm, its north partition (y 21.9), R6 and its two bearings; the treadmill arm. Across the court's south side *R8* (C20 – C29 – C36) carries the cornice and the parapet as a facade frame (the infill below is the owner's choice).
    - *Loads:* it is a *home gym* (light equipment, no dropped heavy weights, one treadmill): the engineer chooses a normal residential-gym live load as they judge (SBC 301 gives 5 kN/m² for gymnasia; what applies to a home gym is the engineer's call); the treadmill ≈ 1.5–2 kN dynamic (manufacturer's data); office 2.5–3 kN/m². *Vibration: not calculated here.* The natural frequency of the 4.75 m ribbed slab and its response under the treadmill (now beside the stiff west edge, on B19) must be checked by the engineer; the treadmill gets a floating floor and pads (DETAILS.md) in any case (X6).
    #v(3pt)
    #H[5 · The stair (x 0–2.75 × CSV y −1.0–4.7; R-2: flipped north–south; its page in its own co-ordinates)]
    - Drawn on the stair page: two flights of 1.21 m clear, 22 risers of 0.164 m, goings 0.28; *R-2 (6 Dec 2026): flipped north–south*: the half landing 1.25 m deep at the NORTH end (on the outer wall), the start and the arrival at the SOUTH end beside the lift; the utility + storage room under it; the L-shaped opening of about 8.2 m² and the trimmers B16′–B18′ (0.40 total, soffit +3.20); headroom 2.22 m at the opening edge, measured to the trimmer soffit (0.30 trimmers would give 2.32 m: the engineer). *It fits the reservation.*
    #H[6 · Glazing and the grid]
    - *Courtyard glazing* (x 4.25 y 6.8–8.9 and 10.7–12.7; x 8.95 y 9.1–11.1): no column in the openings (C17, C18, C26, C27 at the corners); beams B4 / B6 above the heads. *Women's majlis south glazing* (y 6.5, x 5.1–8.1): C21 at x 5.8 sits in it → the glazing is 5.1–5.6 + 6.0–8.1 (accepted with the colonnade; V6.4). *Living glazing* (y 13.0, x 4.45–8.75): C22 at x 5.8 is the pier (the columns solution, tag v5.0). *Clerestory* (y 19.25, x 6.0–7.0 and 7.6–8.6, +5.00–6.00): C23 at x 5.6 and C28 at x 8.95 are clear of it; the roof beam R5 soffit +6.70 is 0.70 above the head. *Suite bath east window*, shortened by the owner to y 9.6–10.2: the clearance to C33 depends on the column's length along the wall, see X3.
    #v(3pt)
    #H[7 · Lift shaft, air tower, roof openings]
    - *Lift (R-1, 6 Dec 2026: beside the stair, x 0–2.25 × y 4.7–6.9; its RC walls W1 on x 0 (outer), y 4.7 and y 6.9, the door wall x 2.25; the text below is V11's position).* *Lift (future, two stops):* RC walls W1 on x 0, y 0 (outer) and y 2.2, 0.20 m; the east wall x 2.25 blockwork with the future door reveal. The FF slab and the roof over the shaft (2.25 × 2.2) are *framed as openings now and closed with removable precast / lightweight panels* on hidden beams (B11 and the x 2.25 line), so the shaft opens later without cutting. Pit 1.2 m, isolated from the air tunnel.
    - *The malqaf (V10.0, owner; `studies/malqaf_L5.typ`, adopted):* *an independent RC core* (walls 0.20) at the courtyard's north-west corner, from its own pad (≈ 2.4 × 3.0 × 0.6, bearing ≈ 100 kPa on an assumed 150) to the head: the foot chamber x 4.40–5.80 × y 6.5–8.667 at the ground floor (its north wall the majlis's wall rebuilt in RC), the shaft y 6.5–7.5 above; it *absorbs C17, C21 and the first arcade column* (now structural) and becomes *the fourth support of the west projection*: B3 / B4 first spans 6.50 → 4.33 m (≈ 55 % less moment, ≈ 80 % less deflection: both may drop to ≈ 0.25 × 0.40; B3's upturn stays as W1's sill). The slabs' openings framed by the core's own walls; the FF and roof slabs tied into it (starter bars). *The head* 1.6 × 2.4 (crown +13.20, 5.9 m above the roof finish): an RC frame (0.30 corner piers, ring beams at +10.6 and +12.9), the ribs rendered block; self-weight ≈ 160 kN; wind ≈ 14 kN / ≈ 40 kN·m (q 1.1 kPa, Cf 1.3) and *earthquake as a rooftop appendage (ASCE 7 § 13.3, Sds 0.15–0.35 assumed: 29–68 kN, 86–201 kN·m) governs*; its west wall on R3 widened to 0.40, its east wall on R11, its south wall on the new beam R-L5. Loads ≈ 595 kN service on the pad (all assumed). *Removed:* the north-east shaft and its openings (B15 / R9), the HRV plant room, the breeze channel in the slab.
    - *Roof openings:* courtyard sky framed by R1, R2, R11 (west, on the colonnade, X8) and R4, the gallery strip roof between R3 and R11; suite court by R5, R6 and the FF walls x 5.6 / x 11.586 below the roof. West shaft (1.5 × 1.2) framed in B13 / R10.
  ],
)

// ================= PAGE 7 · conflicts and open questions =================
#pagebreak()
#text(12pt, weight: "bold", fill: green)[Conflicts and open questions for the structural engineer]
#v(2pt)
#set text(7pt)
#let X = (
  ("X1", "accepted", [Column *C22* (5.8, 13.0; V6.4, was 5.6) stands in the courtyard / living glazing (x 4.45–8.75): the glass is split 4.45–5.55 + 6.05–8.75 (the Ø0.40 stone sleeve); above the glass head the steel window W3 (+2.90 … +6.75) closes the void to the courtyard (V6.4, enclosure A). A decision of the columns solution (tag v5.0); keep the column round Ø0.30 and detail the glazing around it.]),
  ("X2", "accepted", [Beam *B5* (x 8.95, 6.25 m, 0.25 × 0.55 total) shows 0.35 m below the dining ceiling, on the ceiling-height change line, soffit +3.05 before finishes. Acceptable: it is the step between the two heights. Alternative 0.60 × 0.40 total (soffit +3.20).]),
  ("X3", "owner decided · resolved (V6.3)", [*C33 stays at (13.311, 10.45); the suite bath east window is 0.55 m, y 9.50–10.05 (V6.3).* Its frame (0.05) clears the assumed 0.25 × 0.60 column lying along the wall (y 10.15–10.75) by 0.05 m, and any smaller column by more: no clash for any column ≤ 0.60 along the wall. The GF kitchen window (y 8.7–10.1) is clear.]),
  ("X4", "superseded (v2)", [R6 is removed (south wing v2): the court is open from the living's clerestory windows to the south facade (4.75 m); nothing stands in front of the windows but the facade frame (parapet +8.40 at y 24). The winter noon sun reaches the whole window height (studies/south_wing.typ § v2).]),
  ("X5", "load path revised (v2, 1 Nov 2026), NOT verified", [*Load path revised, not verified · traced: it IMPROVED.* V7.1 carried R6 (6.0 m) on two first-floor walls standing on ribs of the men's majlis roof (a double transfer); v1 shortened it to 4.4 m. *v2 removes R6:* the court is open to the south facade. The gym's east wall (x 4.25) now stands on *B19 between the existing columns C19 and C20* (a frame line, not a transfer); the office roof spans N–S onto R5 / R8, so the office's west wall (x 10.0) carries only its own weight on rib B21; the double wall to bedroom 3 is on B8 and the new drop beam B22 (C6 – C13). What remains on the majlis roof: the court terrace (finishes, falls, planters, people), the nib's light partitions and the x 10.0 wall's own weight. *The engineer must confirm:* B19 (hidden 0.60 × 0.30 or drop 0.25 × 0.50) and B22; R8 across the court as the facade frame (4.7 + 1.05 m, the cornice and the parapet on it); the court terrace load and the depressed zone; the treadmill's bay (the 0.20 solid slab, 2.75 m) and its vibration (floating floor and pads, X6); the nib roof cantilever R21; the light-roof option. In the 3D model the x 10.0 wall stays *unconfirmed* (red) until then. Loads: a home gym, see § 4.]),
  ("X6", "flag", [The gym's treadmill (v2) on the west wash block's 0.20 solid slab (2.75 m span, the outer wall and B10): a floating floor or dense rubber and anti-vibration pads; the slab's response under it is the engineer's. The nib's south partition (y 20.55, 1.55 m) crosses the majlis ribs: a light partition on the slab.]),
  ("X7", "flag", [The living's south wall (y 19.25, x 5.6–8.95) is 7 m tall with the clerestory windows, tied at +3.6 only on its south face (men's majlis roof slab) and at +7.0 by the roof: its slenderness between columns C23 and C28 (3.35 m) is *not checked here*; the engineer confirms it, with RC stiffeners at the window jambs if needed.]),
  ("X8", "owner decided", [*Colonnade columns C21–C23 continue to the roof* inside the gallery railing line (a two-storey colonnade, slender round columns ≈ Ø0.30 assumed). The roof over the gallery strip (1.55 m, y 6.5–13.0; V6.4) rests on a roof edge beam *R11* (x 5.8, 0.25 × 0.45 total) between C21 and C22: no roof cantilever. C22 also takes the west end of R2, C23 stands under R5. The engineer sizes the columns for two storeys and the two roof beams.]),
  ("X9", "missing", [*No soil report, no soil data:* footing type and depth (pads ≈ 1.5 × 1.5 assumed, underside ≈ −1.50), the lift pit (1.2 m), and the *air duct* (studies/air_system.typ v2): a small sealed box 0.9 × 0.9, top −1.00 / underside −1.90, leaving the tower base pit (to −1.95) through the W3 / C24 line and running under the women's majlis to the outlet chamber under the courtyard floor (floor −2.10) between the C21 and C26 pads; the pit as the foundation of C24 / C30 and the W3 / W4 ends, the ground beam of the majlis south wall over the duct mouth: engineer (air items A1–A3).]),
  ("X10", "flag", [*Suite walls over the kitchen* (x 10.3, y 10.45, x 12.211, y 8.0, y 11.9, y 13.9): light partitions on the ribbed slab, or hidden beams under the bath walls that carry pipes; the *suite bath floor is sunken* (depressed slab ≈ 0.15 over x 10.3–13.311, y 6.5–10.45) with nothing in the kitchen ceiling: a depressed-slab detail inside a ribbed bay.]),
  ("X11", "flag", [*Floor-to-floor 3.60* with a 0.20 slab and beams of 0.40–0.55 total depth gives 3.05–3.20 m clear under the beams before finishes (B4 soffit +3.10 over the riwaq glazing, B5 +3.05 at the dining step, B1 +3.20 in the women's majlis). Acceptable (≥ 2.40). *Owner decision:* B1 is a drop beam hidden by a gypsum ceiling (≈ +3.05); the general rule is that drop beams in finished rooms are hidden by gypsum ceilings, which also carry the hidden AC and lighting.]),
  ("X12", "open", [*Beam B4* (x 4.25, 6.5 + 6.25 m) carries the first-floor bedrooms' east wall over the riwaq glazing (y 6.8–8.9, 10.7–12.7) and the low wall: with 0.25 × 0.50 total (soffit +3.10) the riwaq glazing heads are at ≤ +3.10 before finishes, and the dining-side heads under B5 at ≤ +3.05; confirm the window heights with the architect.]),
  ("X14", "owner decided (V6.4)", [*The kitchen's north wall moves to y 7.0* (maid room to the municipal minimum): a *non-load-bearing block partition* on a thickened slab / ground beam (it crosses the malqaf duct at x 10.25 on a ground beam, air study A3). The structural grid is unchanged: the y 6.5 line keeps *B6* as a *drop beam* (0.25 × 0.45 total assumed) from C26 to the east wall, inside the laundry / maid room ceiling behind the gypsum ceiling, carrying the first-floor bedroom 1 / suite wall; the FF slab bays stay on the grid. W5 is dropped from the RC-wall proposal (X13).]),
  ("X15", "owner decided (V6.4)", [*Courtyard enclosure, option A* (studies/courtyard_enclosure.typ): the west projection is *1.55 m* (edge x 5.8); B3, R11 and C21–C23 move 0.20 m east, spans and X8 unchanged. The gallery edge, the family living's edge and the living's upper courtyard side (y 13.0, +2.90 … +6.75) are closed with black steel windows W1 / W2 / W3; W1 sits on the B3 upstand (its sill), heads at the R1 / R2 / R11 soffit +6.75; a 0.25 m fascia keeps the head line under the roof slab over the void. W3 needs a steel transom at +3.82 tied to C22 and the kitchen wall; the window loads are small. The gym route wall (B20) stays on x 5.6: a 0.20 m nib at y 19.25 (to follow to x 5.8 in the L study if the owner wants one line).]),
  ("X16", "superseded (1 Nov 2026)", [*The main stair STOPS at the first floor* (owner, studies/south_wing.typ): flights 3–4, the roof stair room and the roof opening over the well are dropped, the roof slab over the well is an ordinary bay (no R16–R18); the roof is reached by a *maintenance ladder in the suite court* (V8.1, X20, studies/roof.typ page 2).]),
  ("X17", "owner decided (V6.4)", [*Roofline (studies/roof.typ):* flat roof, no tiles. A *main honey-stone cornice* 0.45 × 0.30 projection at +6.90 … +7.35 all round on the slab edge (≈ 2.5 kN/m, anchored); on the north block (y 0–19.25) a 0.30 upstand with coping to +7.65 and an *attic screen wall* (200 block; V8.1 *lowered*: 1.28 m above the slab = 1.38 above the finish, coping +8.68 (V9.2; V8.1 1.40 / +8.70); was 1.8 / +9.10) set back 1.0 m from the facade face, i.e. 0.875 m inside the outer-wall beams: a line load ≈ 3.6 kN/m on the slab near its supports (thicken the slab edge or a small hidden beam); its south wall on R5 / B8. The *south wing* (y 19.25–24): V8.1 a *low parapet to +8.00* (0.70 above the finish, ≈ 1.8 kN/m) and a *continuous 1.10 m black steel guardrail set back 1.0 m* on the slab (posts at 1.5 m on base plates through the waterproofing or on a 0.20 kerb; 0.74 kN/m horizontal at the top rail and a 0.9 kN point load, SBC 301 / ASCE 7 guards: the anchors and the upstand detail are the engineer's); the strip outside the rail a no-go zone. *Plant loads* (reserve): AC units ≈ 1.0 kN each + ERV 1.5 kN on pads over the maid wing / suite bath roof; tank(s) up to 30 kN on ≈ 3.3 m² in the R10–R3 bay (x 2.85–4.15, y 1.0–3.5); PV ≈ 0.25 kN/m² + wind uplift on the south wing (y ≥ 22.0) and the north block east roof; maintenance live load 1.0–1.5 kN/m². All assumed.]),
  ("X18", "owner decided (V7.1)", [*Courtyard arcade and arched enclosure windows* (studies/courtyard_enclosure.typ): two slender rendered columns Ø0.25 on the colonnade line x 5.80 at y 8.667 and 10.833 (courtyard bay only) with three semicircular arch plates under the projection's soffit (+3.27; springing ≥ +2.31): *V10.0: the first (y 8.667) is absorbed in the malqaf core and structural; the second decorative*; the engineer may use them as intermediate supports of B3 (spans 2.17 m instead of 6.5 m) if that helps, in which case they get footings. The enclosure windows W1 / W2 / W3 get semicircular heads with their crowns at +6.60, 0.15 m below the R11 / R2 soffit: the wall between the windows and above the arches is 200 mm block on the B3 upstand (W1) or on B2 (W2); W3's head band 0.15 m under R2. No change to the beams or the columns.]),
  ("X19", "owner decided (air v4, L5, 9 Nov 2026)", [*Air system v4 (studies/air_system.typ), notes and loads only, all assumed:* (1) the malqaf core at the courtyard's north-west corner carries itself and the west projection's first spans (§ 7); the *dust trap* a 0.8 × 0.7 × 0.3 basin in the chamber floor within the slab depth + 0.30 (no pit); the *outlet* 1.4 × 1.0 in the core's east wall (a lintel at +1.10) and the *door* 1.0 × 2.4 in its south wall (a lintel at +2.40); D1 at the shaft's head; (2) the *head* frame and its three supports (R3 widened, R11, R-L5); the slender ribs non-structural; (3) the filtered fan and the silencer (≈ 1 kN) on the chamber floor; no HRV, no plant room on the roof; (4) nothing buried but the chamber's gully; the west stack's vent re-routed in the attic to the south-east strip.]),
  ("X20", "V8.1 · coordination", [*The maintenance ladder's recess (studies/roof.typ page 2):* a honey-stone *pilaster 1.30 × 0.35 added on the court face of the gym's east wall* (x 4.35–4.70, y 20.65–21.95) holds the 0.90 × 0.30 recess for the ladder; the *0.20 wall on B19 (under R3) is not cut*. The pilaster (≈ 1.7 m³ block ≈ 20 kN) stands on the court's depressed slab (the men's majlis roof): a local load for the engineer. *Alternative:* if the engineer confirms the x 4.25 wall as non-load-bearing infill between B19 and R3, the recess may be cut into a locally rebuilt 0.50 wall (the pilaster disappears). The ladder's fixings (≈ 1.5 kN each) into solid block or a cast-in steel sub-frame; the gate posts of the court guard on R3; the stiles 1.10 above the roof. The pilaster's foundation is the slab: *no footing*.]),
  ("X21", "3 Nov 2026 · note", [*First-floor wet rooms by the west shaft (owner, 3 Nov 2026):* the F-b bath is split into bedroom 2's en-suite (y 9.2–11.0, with the former niche) and a family WC (y 7.9–9.2): a *0.20 service wall on y 9.2 from x 1.5 to 4.25* (the shaft's north wall line continued; light steel-frame wall carrying two wall-hung WCs, a basin and the shower channel's trap, ≈ 1 kN/m) on the solid 0.20 west-band slab; no new opening in the slab, every pipe in the wall into the shaft. *Ground floor:* the family basins and WC become one powder room 2.75 × 3.2: the wall on y 14.4 is removed, so the hidden beam *B14* either becomes a drop beam or the bay spans 3.2 m (the engineer); a 0.25 service wall on y 16.1 (the serving passage side) holds the WC frame and bedroom 3's stack. No ground-floor shower (no sunken zone needed).]),
  ("X13", "open", [*Which walls are RC:* this study proposes W1–W4 (lift, shaft, laundry wall, cut wall) as RC 0.20 m for stiffness (W5, the kitchen north wall, dropped in V6.4), plus the two gym walls of X5. The engineer confirms the lateral system (frame + walls) under SBC 301 and the wind / seismic case for Taif.]),
  ("X14", "open", [*Slab types:* ribbed 0.30 (hollow block) for the 4.36–4.75 m bays and the men's majlis roof; solid 0.20 elsewhere and 0.22 flat over the double-height living. The engineer may unify (all ribbed, or all solid 0.20–0.25) for buildability; the clean soffit over the void is the only architectural wish.]),
  ("X15", "open", [*Stair* (drawn on the stair page; flipped 2 Nov 2026, option B; R-2, 6 Dec 2026: flipped north–south in the same well, the utility + storage room under it): flight widths 1.21 m clear, 22 risers × 0.164, the L-shaped opening turned round and the trimmers B16′–B18′ with their torsion (B18′ on the west wall, B16′ on B10), the store under the half landing at the south end (≈ 1.65 m headroom), handrails; the arrival strip y 2.30–3.75 at the first floor; a wall on B12 (y 7.9) closes the opening's south side (the family bath's north part).]),
)
#table(columns: (auto, auto, 1fr), stroke: none, inset: 2.4pt, fill: (_, y) => if calc.even(y) { rgb("#efece4") },
  [*No.*], [*State*], [*Conflict / question*],
  ..X.map(((n, s, t)) => ([*#n*], [#s], [#t])).flatten())
#v(4pt)
#text(6.5pt, fill: gray)[Rules of thumb used (all assumed): beam depth = TOTAL depth incl. the slab, drop beams ≈ span / 12, hidden beams = slab depth, solid one-way slabs ≈ span / 24–28 (0.20 for ≤ 5 m), hollow-block ribbed slabs 0.30 (25 + 5) for 4–6 m, flat solid roof 0.22 for 4.7 m, columns 0.25 × 0.50–0.60 in the walls (two storeys, light loads), colonnade Ø0.30, pad footings 1.5 × 1.5 m. Loads: SBC 301 (residential 2 kN/m², gym: a home-gym live load as the engineer judges, roof 1 kN/m² + plant). Nothing here replaces the structural design.]
#v(2pt)
#text(7pt, weight: "bold", fill: green)[✓ Preliminary structural study · #columns.len() columns · #beams-ff.len() first-floor beams · #beams-roof.len() roof beams · #X.len() items for the engineer]
