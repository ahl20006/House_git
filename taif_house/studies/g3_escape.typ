// R-6 (21 Dec 2026, owner): the powder room's WC door a HINGED 0.80 leaf opening outward (no sliding leaf); E-08 RE-SCORED on its new result (a tie); the group 2–3 score with T-04 and E-08 re-scored.
// R-5 (20 Dec 2026): RE-CHECKED after the S-1 fixes (the owner's door sizes, the alarm and extinguisher marks, the loggia's fixed guard), with the Saudi Building Code section beside each criterion, the winner per row and the group 2–3 score. The S-1 text below is kept as the method.
// g3_escape.typ · Taif / Palm House · V11-idea · GROUP 3 · STAIR / LIFT / ESCAPE (S-1, 10 Dec 2026, branch idea-ne-corner, the design FROZEN at R-4b, tag idea-frozen-1) · CHECK and REPORT only, NO design change
// (compile THIS file; presentation.typ imports the tables and the diagram). The group-3 rows of data/study_register.csv (E-01 … E-07) redone on the idea with V11's criteria and thresholds:
// E-02 the stair (structure.typ `st`), E-04 the lift (a supplier's civil drawing: open), E-03 fire safety at home level with the method of V11's study (archive branch: studies/fire_escape.typ:
// IRC R310 casement ≥ 0.53 m² net (0.465 at grade), ≥ 0.61 high × 0.508 wide, sill ≤ 1.118; one side-hung sash ≤ 1.2 m, a 50 mm frame all round; heights from 3d/params.yaml, the default 0.90 / 2.10 where a
// window is not listed; alarms in every sleeping room; the route lengths for information), E-05 the door rule (decisions V6.3: a 1.00 opening / 0.90 leaf = ≥ 0.85 clear; R-07 / ISO 21542), E-06 the routes
// (ff_family.typ: ≥ 1.0 clear; R-07 asks 1.2), E-07 step-free routes, and the guards at the voids (V11: 1.10 m: W1's guarding transom +4.70, the court's 1.10 base, the roof guards; the stair balustrade 0.90).
// Nothing is typed where the files carry it: the FF doors, windows, casements, rooms and routes come from ff_family.typ, the GF rooms from data/rooms_gf.csv (through structure.typ), the stair from structure.typ,
// the alarm marks from design_gf.typ / design_ff.typ, the lane strip from g1_site.typ. The GF doors live only in presentation.typ (which imports this file): copied below as a literal list, frozen at R-4b.
#import "@preview/cetz:0.4.2"
#import "ff_family.typ" as fam
#import "structure.typ": st, GF as gf-rooms
#import "sections.typ" as sec
#import "g1_site.typ" as g1
#import "g2_structure.typ" as g2   // R-5: the group-2 winners (for the group 2–3 score) and the note on the SBC references
#import "../design_gf.typ": place, safety as gf-safety
#import "../design_ff.typ": safety as ff-safety
#let params = yaml("../3d/params.yaml")

// ---------- helpers ----------
#let dist = fam.dist
#let plen(P) = range(P.len() - 1).map(i => dist(P.at(i), P.at(i + 1))).sum(default: 0.0)
#let f2(v) = { let r = calc.round(v, digits: 2); let s = str(r); if not s.contains(".") { s + ".00" } else if s.split(".").at(1).len() == 1 { s + "0" } else { s } }
#let f1(v) = { let r = calc.round(v, digits: 1); let s = str(r); if not s.contains(".") { s + ".0" } else { s } }
#let accent = rgb("#2f6b4f"); #let red = rgb("#b5452f"); #let amber = rgb("#c25b00"); #let blue = rgb("#1f6f9c"); #let ink = rgb("#3d4a45")
#let verdict(ok) = if ok { text(fill: accent, weight: "bold")[PASS] } else { text(fill: red, weight: "bold")[FAIL] }
#let flag(body) = text(fill: amber, weight: "bold", body)
#let tbl(cols, head, rows, size: 6.5pt) = table(columns: cols, inset: 2.4pt, stroke: 0.3pt + luma(180), fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f3f1ea") },
  ..head.map(c => text(size + 0.3pt, weight: "bold", fill: accent, c)), ..rows.map(r => r.map(c => text(size, c))).flatten())
#let bb(P) = fam.bbox(P)
#let in-poly-box(p, P) = { let (x0, y0, x1, y1) = bb(P); p.at(0) >= x0 - 1e-6 and p.at(0) <= x1 + 1e-6 and p.at(1) >= y0 - 1e-6 and p.at(1) <= y1 + 1e-6 }
#let G(n) = gf-rooms.find(r => r.name.starts-with(n))

// ================= E-02 · the stair (structure.typ `st`, R-4b option A) =================
#let stair = (risers: calc.round(sec.ff-level / st.r), r: st.r, g: st.g, width: (st.x1 - st.x0 - st.gap) / 2, flight: 10 * st.g, strip: 4.6 - 3.375 + 1e-9, landing: st.y1 - st.land,
  headroom: 2.22, headroom-fin: 2.14)   // the headroom figures: studies/structure.typ's stair page and the register row E-02 (tread 6 under B16′; 2.22 structural, 2.14 with the finish)
#let stair-targets = (rise-code: 0.196, going-code: 0.254, width-code: 0.9, head-code: 2.03, head-owner: 2.10, rise-comfort: 0.165, going-comfort: 0.30, width-comfort: 1.10)
// R-5: the Saudi figures, read in the inspectors' guide to SBC 1101 (§311.7.5.1 riser ≤ 0.18, §311.7.5.2 tread ≥ 0.25, §311.7.1 width ≥ 0.90, §311.7.2 headroom ≥ 2.00, §311.7.6 landing ≥ 0.90, §311.7.3 a flight's rise ≤ 3.70)
#let stair-sbc = (rise: 0.18, going: 0.25, width: 0.90, head: 2.00, landing: 0.90, flight-rise: 3.70)
#let stair-ok = stair.r <= stair-targets.rise-comfort + 1e-9 and stair.g >= stair-targets.going-comfort - 1e-9 and stair.width >= stair-targets.width-comfort and stair.headroom-fin >= stair-targets.head-owner and 2 * stair.r + stair.g >= 0.60 and 2 * stair.r + stair.g <= 0.65
#let b16-y = 6.925 - st.b16   // B16′ in the CSV frame (structure.typ's `st` keeps the stair's own y: CSV y = 6.925 − own y since the R-2 mirror) = 1.675
#let stair-sbc-ok = stair.r <= stair-sbc.rise + 1e-9 and stair.g >= stair-sbc.going - 1e-9 and stair.width >= stair-sbc.width and stair.headroom-fin >= stair-sbc.head and calc.min(stair.strip, stair.landing) >= stair-sbc.landing and sec.ff-level / 2 <= stair-sbc.flight-rise
#let stair-walk = 2 * calc.sqrt(calc.pow(stair.flight, 2) + calc.pow(sec.ff-level / 2, 2)) + stair.landing   // V11's way: the two flights on the slope + the landing

// ================= E-05 · the doors =================
// V11's convention (decisions V6.3; studies/n3a_laundry_door.typ; review V-11): the drawn length is the WALL OPENING; a frame of 0.05 each side gives the leaf; the open leaf takes 0.05:
// a 1.00 opening = a 0.90 leaf = 0.85 clear; a 0.90 opening = 0.80 leaf = 0.75 clear (V-11); 0.70 = 0.55. A sliding leaf: the opening less the two frames. An opening with no leaf: its drawn width.
#let door-rule = 0.85; #let frame = 0.05; #let leaf-loss = 0.05
#let clear-of(w, kind) = if kind == "open" { w } else if kind == "sliding" { w - 2 * frame } else { w - 2 * frame - leaf-loss }
// the GROUND-FLOOR doors: a literal copy of presentation.typ `gf-doors` as of R-5 (20 Dec 2026: the owner's door sizes, E-05; presentation.typ asserts that every door of this list is in its own, end for end); role: exit · room · bath · route · opening · lift · service (maintenance / furniture: not under the rule) · v11x = V11's recorded exception (decisions V6.3) · ox = the OWNER's recorded exception of R-5
#let Dg(name, a, b, kind, role, v11x: false, ox: false, clear: none, note: "") = (fl: "GF", name: name, a: a, b: b, kind: kind, role: role, v11x: v11x, ox: ox, clear: clear, note: note)
#let gf-doors = (
  Dg("Family entry (north wall) · EXIT", (3.0, -1.0), (4.0, -1.0), "hinged", "exit", note: "R-14 (28 Dec 2026, owner): a GLAZED LEAF: an obscure safety-glass panel in the leaf (privacy kept), the same 1.00 m door; in place of the side light W-G15, removed"),
  Dg("Lift landing door", (2.25, 5.3), (2.25, 6.3), "sliding", "lift"),
  Dg("Women's majlis ← riwaq", (4.25, 0.6), (4.25, 1.6), "hinged", "room"),
  Dg("Coat cupboard under the half landing (furniture doors)", (2.75, -0.775), (2.75, 0.275), "sliding", "service"),
  Dg("Utility + storage under the stair ← the start strip", (1.3875, 3.45), (1.3875, 4.35), "hinged", "service"),
  Dg("Powder room · WC compartment (hinged, a 0.80 leaf, opens out: R-6)", (0.15, 8.5), (1.05, 8.5), "hinged", "bath", ox: true),   // R-6 (21 Dec 2026, owner): no sliding door (R-5: (0.95, 8.5)–(1.75, 8.5), sliding)
  Dg("Powder room ← riwaq (opening, no door)", (2.75, 8.3), (2.75, 9.65), "open", "opening"),
  Dg("Courtyard glass door ← riwaq (sliding, indicative)", (4.25, 9.1), (4.25, 10.5), "glass", "route", note: "panels not in the files"),
  // R-16 (30 Dec 2026, the owner's decision): the office's family door from the riwaq REMOVED: a solid wall; the office keeps ONE door (the next row) · before: Dg("Office ← riwaq (family door)", (2.75, 10.8), (2.75, 11.8), "hinged", "room")
  Dg("Office ← serving passage (its one door, R-16)", (0.2, 16.6), (1.2, 16.6), "hinged", "room"),
  Dg("Serving door 1 ← riwaq", (2.75, 16.75), (2.75, 17.75), "hinged", "route"),
  Dg("Serving door 2 ← guest passage", (0.1, 18.0), (1.15, 18.0), "hinged", "route"),
  Dg("Guest WC ← basins room", (1.65, 19.25), (2.55, 19.25), "hinged", "bath", v11x: true),
  Dg("Guest basins ← guest passage (opening)", (1.5, 19.5), (1.5, 21.3), "open", "opening"),
  Dg("Guest passage ← foyer (opening)", (0.1, 21.4), (1.4, 21.4), "open", "opening"),
  Dg("Guest entrance (west wall, two leaves) · EXIT", (0, 21.5), (0, 22.9), "double", "exit"),
  Dg("Men's majlis ← foyer (opening)", (2.75, 22.15), (2.75, 23.95), "open", "opening"),
  Dg("Living ← riwaq (arched opening)", (4.25, 13.15), (4.25, 14.5), "open", "opening"),   // R-9 (22 Dec 2026, owner): the arch's north jamb at y 13.15 (clear of the fin F-W2): 1.35 wide · before: (4.25, 13.1), (4.25, 14.5)
  Dg("Dining ← double height (opening, 1.65 on axes)", (8.95, 15.0), (8.95, 16.65), "open", "opening", clear: 1.40, note: "≈ 1.40 clear (R-4b)"),
  Dg("Kitchen ↔ dining", (12.95, 15.0), (14.05, 15.0), "hinged", "route"),
  Dg("Kitchen ← service passage", (9.05, 7.9), (10.05, 7.9), "hinged", "route"),
  Dg("Maid room ← service passage (0.90, owner: R-5)", (11.975, 6.2), (11.975, 7.1), "hinged", "room", ox: true),
  Dg("Outside (service) door on the step wall · EXIT", (10.95, 4.3), (11.95, 4.3), "hinged", "exit"),
  Dg("Dry equipment room (the malqaf chamber, N-3a option A: R-8) ← laundry", (9.75, 5.5), (10.55, 5.5), "hinged", "service"),
  Dg("North liwan ↔ service passage (opening)", (8.95, 6.6), (8.95, 7.75), "open", "opening"),   // R-9 (22 Dec 2026, owner): the opening's south jamb at y 7.75 (clear of the fin F-E1): 1.15 wide · before: (8.95, 6.6), (8.95, 7.8)
  Dg("Laundry ← service passage (R-8, owner: N-3a option A, an OPEN opening 0.90, no door leaf)", (10.775, 4.475), (10.775, 5.375), "open", "opening", note: "1.00 between the wall faces: 0.05 reveals"),
  Dg("Maid bath ← maid room", (13.2, 6.0), (13.9, 6.0), "hinged", "bath", v11x: true),
)
// the FIRST-FLOOR doors: studies/ff_family.typ `doors` (the stair's arrival strip and the loggia's folding doors onto the void are not doors on a route: see the stair and the guards)
#let ff-doors = fam.doors.filter(d => d.room != "Stair" and not (d.room == "Loggia (covered terrace)" and d.from == "Loggia (covered terrace)")).map(d => {
  let kind = if d.room == "Lift shaft" { "sliding" } else if d.open { "open" } else { "hinged" }
  let role = if d.room == "Lift shaft" { "lift" } else if kind == "open" { "opening" } else if d.room.contains("bath") or d.room == "Family WC" { "bath" } else if d.room.contains("store") { "service" } else { "room" }
  let short = d.room.replace(" (covered terrace)", "").replace(" (open to the sky)", "")
  let src = if d.from == "circ" { if d.room == "Lift shaft" { "hall" } else { "circulation" } } else { d.from.replace(" (covered terrace)", "").replace(" (open to the sky)", "") }
  (fl: "FF", name: short + " ← " + src + (if kind == "open" and d.room != "Lift shaft" { " (opening)" } else { "" }), a: d.a, b: d.b, kind: kind, role: role, v11x: false, ox: role == "bath", clear: none, note: "")   // R-5 (owner): the suite bath 0.80 (a MAIN bath) and the other baths / WCs 0.70 are recorded owner exceptions
})
#let doors = gf-doors + ff-doors
#let d-w(d) = dist(d.a, d.b)
#let d-clear(d) = if d.clear != none { d.clear } else { clear-of(d-w(d), d.kind) }
#let d-status(d) = if d.role == "service" { "na" } else if d.kind == "glass" { "tbd" } else if d-clear(d) >= door-rule - 1e-9 { "pass" } else if d.v11x { "v11x" } else if d.ox { "ox" } else { "fail" }
#let d-col(d) = { let s = d-status(d); if s == "pass" { accent } else if s == "fail" { red } else if s == "v11x" or s == "ox" { amber } else { luma(120) } }
#let n-doors(fl, s) = doors.filter(d => d.fl == fl and d-status(d) == s).len()
#let n-exc(fl) = n-doors(fl, "v11x") + n-doors(fl, "ox")
#let exceptions = doors.filter(d => d-status(d) == "v11x" or d-status(d) == "ox")
#let egress-clear = 0.80   // SBC 1101 §311.2 (read in the inspectors' guide): ONE side-hinged egress door per dwelling, clear ≥ 0.80 × 1.95 m; the other doors of a dwelling are not regulated
#let door-fails = doors.filter(d => d-status(d) == "fail")
#let leaf-fails = door-fails.filter(d => d.kind != "open")
#let fails-if-leaf = door-fails.filter(d => not (d.kind == "hinged" and calc.abs(d-w(d) - 0.9) < 1e-6))   // the other reading: the drawn 0.90 is the LEAF (a 1.00 opening): those room doors pass
#let v11-drawn-below = 14   // S-1: V11's own final drawings read the same way (drawn = the opening; hinged − 0.15): FF 10 (bed 2, bed 3, gym 0.90; office 0.85; suite bath 0.80; baths 1, 2, 3, the family WC compartment and the suite WC closet 0.70), GF 4 (the powder room's WC 0.70, serving door 1 0.90, the kitchen's yard door 0.90, the maid room 0.85); counted from work's door lists, service / maintenance doors left out as here
#let v11-exceptions = 2   // decisions V6.3: the guest WC (a 0.90 opening) and the maid bath (0.70)

// ================= E-03 · escape: casements, alarms, routes =================
#let R = (esc-area: 0.53, esc-area-grade: 0.465, esc-h: 0.61, esc-w: 0.508, sill-max: 1.118, sash-max: 1.2, frame: 0.05, door-w: 0.813)   // V11's figures (fire_escape.typ, read in the IRC text; the SBC wording not verified)
#let R-sbc = (area: 0.53, h: 0.60, w: 0.50, sill: 1.10)   // R-5: SBC 1101 §310 as read in the inspectors' guide (no smaller area at grade is shown there)
#let def = params.openings.window
#let WIN = csv("../data/windows_idea.csv", row-type: dictionary).map(w => (id: w.id, floor: w.floor, a: (float(w.x0), float(w.y0)), b: (float(w.x1), float(w.y1)), sill: float(w.sill), head: float(w.head), type: w.type, openable: float(w.openable), escape: w.escape == "yes"))   // S-3 (23 Dec 2026): E-03 reads the heights from data/windows_idea.csv (the idea's window schedule) instead of the params.yaml default · before: WIN = params.openings.windows (V11's list: none of the idea's windows in it)
#let same(p, q) = calc.abs(p.at(0) - q.at(0)) < 1e-6 and calc.abs(p.at(1) - q.at(1)) < 1e-6
#let win(floor, a, b) = { let hit = WIN.find(w => w.floor == floor and same(w.a, a) and same(w.b, b)); assert(hit != none, message: "ERROR: E-03: the escape window " + floor + " " + repr(a) + " → " + repr(b) + " is not in data/windows_idea.csv (run tools/window_schedule.py)."); assert(hit.escape and hit.type.contains("casement") and hit.openable >= 1.0 - 1e-9, message: "ERROR: E-03: the window " + hit.id + " is not a fully openable escape casement in data/windows_idea.csv."); (..hit, listed: true) }   // S-3: no fall-back to the default 0.90 / 2.10 any more: a window that is not in the schedule is a compile error
#let escape(w) = { let L = dist(w.a, w.b); let h = w.head - w.sill; let n = calc.ceil(L / R.sash-max - 1e-9); let cw = L / n - 2 * R.frame; let ch = h - 2 * R.frame; (width: L, height: h, sashes: n, clear-w: cw, clear-h: ch, area: cw * ch) }
#let maid-win = win("GF", (14.3, 7.9), (14.3, 9.04))   // S-3: read from the schedule (W-G01: sill 1.10, head 2.10) · before: typed here (sill 1.10, head 2.10) · presentation.typ gf-windows / east_wing.typ "escape casement 1.14 × 1.00 (east)"; the sill +1.10 is V11's decision (params.yaml lists it for V11's position only)
#let strip-lane(y) = g1.built-lane(place((14.3 + 0.125, y))) + 2.0   // from the east face to the lane wall AS BUILT (g1_site.typ's reading B + the 2.0 m rule)
#let esc-rows = (fam.escape-windows.map(((n, a, b)) => (room: n, floor: "FF", w: win("FF", a, b))) + ((room: "Maid room", floor: "GF", w: maid-win),)).map(r => {
  let e = escape(r.w); let need = if r.floor == "GF" { R.esc-area-grade } else { R.esc-area }
  let ok = e.area >= need and e.clear-w >= R.esc-w and e.clear-h >= R.esc-h and r.w.sill <= R.sill-max
  let h-need = need / e.clear-w + 2 * R.frame   // the casement height that gives the net area at the drawn width
  let side = if calc.abs(r.w.a.at(0) - 14.3) < 1e-6 { [east: #f2(strip-lane((r.w.a.at(1) + r.w.b.at(1)) / 2)) m to the lane wall as built] } else if calc.abs(r.w.a.at(0)) < 1e-6 { [west: #f2(g1.I.west) m to the M line, the driveway beyond (V11: the same strip)] } else { [north: #f2(g1.deed(place(((r.w.a.at(0) + r.w.b.at(0)) / 2, -1.0 - 0.125)), g1.north-i)) m to the north deed line (the setback)] }
  (..r, e: e, ok: ok, ok-sbc: e.area >= R-sbc.area and e.clear-w >= R-sbc.w and e.clear-h >= R-sbc.h and r.w.sill <= R-sbc.sill + 1e-9, h-need: calc.max(h-need, R.esc-h + 2 * R.frame), out: side) })
#let esc-pass = esc-rows.filter(r => r.ok).len()
#let esc-pass-sbc = esc-rows.filter(r => r.ok-sbc).len()
// alarms: the S marks of design_ff.typ / design_gf.typ against the rooms as they are now
#let txt(c) = if type(c) == str { c } else if c.has("text") { c.text } else if c.has("children") { c.children.map(txt).join() } else if c.has("body") { txt(c.body) } else { " " }
#let is-S(l) = txt(l).trim().starts-with("S ")
#let ff-S = ff-safety.filter(((p, l)) => is-S(l)).map(((p, l)) => p)
#let gf-S = gf-safety.filter(((p, l)) => is-S(l)).map(((p, l)) => p)
#let ff-has-S(n) = ff-S.any(p => fam.inside-room(p, fam.room(n)))
#let gf-has-S(n) = gf-S.any(p => in-poly-box(p, G(n).P))
#let sleeping-ff = ("Bedroom 1", "Bedroom 2", "Bedroom 3", "Suite bedroom")
#let alarm-rows = sleeping-ff.map(n => (n, "FF", ff-has-S(n))) + (("Maid room", "GF", gf-has-S("Maid room")),)
#let alarm-missing = alarm-rows.filter(r => not r.at(2)).map(r => r.at(0))
#let circ-ff = ("Hall (top of the stair)", "North gallery", "East gallery", "Suite passage")
#let circ-no-S = circ-ff.filter(n => not ff-has-S(n))
#let ff-has-E = ff-safety.any(((p, l)) => txt(l).trim().starts-with("E "))
#let alarms-ok = alarm-missing.len() == 0 and circ-no-S.len() == 0 and ff-has-E
// routes: polylines through the door centres (V11's method: from the room's DOOR; lengths for information, no limit applies inside a dwelling). "far" = + the straight line from the room's farthest corner to that door.
#let top = (0.76, 3.375)                                  // the upper (west) flight's top riser, CSV y 3.375
#let hall(y) = ((3.5, y), (3.5, 3.9875), (0.76, 3.9875), top)   // along the hall, onto the arrival strip (y 3.375–4.6), to the top riser
#let ng(x) = ((x, 7.2),) + hall(7.2)                      // west along the north gallery (its centre line y 7.2), through the opening x 4.25
#let eg(y) = ((9.05, y),) + ng(9.05)   // R-7 (22 Dec 2026): the east gallery x 8.45–9.65, its centre line x 9.05 · before: 9.6 ·                        // north along the east gallery, through the opening on y 7.9
#let leg(y) = ((8.35, y),) + ng(8.35)
#let sp(y) = ((4.125, y), (4.125, 7.9)) + hall(7.2)   // R-9 (22 Dec 2026, owner): the suite door's centre x 4.125 (the opening x 3.625–4.625) · before: 4.1375 · R-8: the suite passage x 3.55–4.75: along its middle to the suite door (y 7.9, x 3.65–4.625), then the hall                     // south down the gallery's leg
#let gf-foot = ((2.07, 3.375), (2.07, 3.9875), (3.5, 3.9875), (3.5, -1.0))   // the lower (east) flight's first riser → the start strip → the riwaq → the family entry
#let to-family-door = stair-walk + plen(gf-foot)
#let v11-ff = ("Suite bedroom": (15.9, 28.3), "Bedroom 1": (10.5, 23.0), "Kids' room": (4.2, 16.7), "Bedroom 2": (13.5, 26.0), "Bedroom 3": (17.6, 30.1))   // archive: output/fire_escape.pdf (to the stair · to the family door)
#let v11-gf = ("Maid room": 9.9, "Living (double height)": 18.1, "Men's majlis": 12.9)
#let routes-ff = (
  ("Hall (top of the stair)", hall(7.9), [from its south end → the arrival strip]),
  ("North gallery", ng(9.65), [from its east end → hall]),
  ("Bedroom 3", ((8.35, 4.3),) + leg(4.3), [the leg → north gallery → hall]),
  ("Bedroom 3 bath", ((8.95, 1.55), (8.35, 1.55), (8.35, 4.3)) + leg(4.3), [room 3 → as room 3]),
  ("Kids' room", ((7.75, 4.9),) + leg(4.9), [the leg → north gallery → hall]),
  ("Family WC", ((9.45, 4.3), (9.45, 4.9)) + leg(4.9), [basin area → the leg]),
  ("Family WC basin", ((8.95, 4.9),) + leg(4.9), [the leg]),
  ("Bedroom 1", ((9.65, 7.15),) + ng(9.1), [north gallery → hall]),
  ("Bedroom 1 bath", ((12.2, 5.55), (12.7, 5.55), (12.7, 7.15), (9.65, 7.15)) + ng(9.1), [room 1 → as room 1]),
  ("East gallery", eg(15.0), [from its south end → north gallery → hall]),
  ("Bedroom 2", ((9.65, 12.45),) + eg(12.45), [east gallery → north gallery → hall]),
  ("Family living", ((9.05, 15.0),) + eg(15.0), [east gallery → north gallery → hall]),
  ("Loggia (covered terrace)", ((8.45, 17.85), (9.05, 17.85)) + eg(15.0), [family living → east gallery …]),
  ("South court (open to the sky)", ((6.6, 19.25), (7.9, 17.85), (8.45, 17.85), (9.05, 17.85)) + eg(15.0), [loggia → family living …]),
  ("Gym", ((8.95, 19.95), (7.9, 19.95), (7.9, 17.85), (8.45, 17.85), (9.05, 17.85)) + eg(15.0), [south court → loggia → family living …]),
  ("Free room", ((4.25, 19.95), (5.3, 19.95), (5.3, 17.85), (8.45, 17.85), (9.05, 17.85)) + eg(15.0), [south court → loggia → family living … (or through the suite bedroom)]),
  ("Suite passage", sp(12.9), [from its south end → the suite door → hall]),
  ("Suite bedroom", sp(12.9), [suite passage → hall]),
  ("Suite dressing", ((3.525, 11.65),) + sp(11.65), [suite passage → hall]),
  ("Suite bath", ((3.525, 9.5),) + sp(9.5), [suite passage → hall]),
  ("Linen store", ((2.75, 7.4),) + hall(7.4), [hall (R-8)]),
)
#let free-via-suite = plen(((4.25, 19.95), (5.3, 19.95), (5.3, 17.85), (4.75, 17.85)) + sp(12.9))
#let X-fam = (3.5, -1.0); #let X-guest = (0, 22.2); #let X-serv = (11.45, 4.3)
#let via-passage = ((9.55, 7.2), (11.45, 7.2), X-serv)
#let routes-gf = (
  ("Women's majlis", ((4.25, 1.1), (3.5, 1.1), X-fam), [family entry]),
  ("Family lobby + riwaq", ((3.5, 18.0), X-fam), [family entry (from its south end)]),
  ("Stair", ((1.3875, 3.9), (2.07, 3.9875), (3.5, 3.9875), X-fam), [the start strip → riwaq → family entry]),
  ("Family powder room", ((2.75, 8.975), (3.5, 8.975), X-fam), [riwaq → family entry]),
  ("Office", ((0.65, 16.6), (0.625, 18.0), (0.75, 21.4), (0.75, 22.2), X-guest), [serving passage → guest entrance; or serving passage → riwaq → family entry (R-16: ONE door, from the serving passage; the family door from the riwaq removed)]),
  ("Courtyard", ((8.95, 7.2), (11.45, 7.2), X-serv), [north liwan → service passage → outside door (glass door → riwaq → family entry: #f1(plen(((4.25, 9.8), (3.5, 9.8), X-fam))) m)]),
  ("Living (double height)", ((4.25, 13.8), (3.5, 13.8), X-fam), [the arch → riwaq → family entry]),
  ("Back liwan (indoor)", ((6.6, 16.65), (4.6, 13.8), (4.25, 13.8), (3.5, 13.8), X-fam), [living → riwaq → family entry]),
  ("Living (normal height) · dining", ((13.5, 15.0), (9.55, 7.9)) + via-passage, [kitchen → service passage → outside door (living → riwaq → family entry: #f1(plen(((8.95, 15.825), (4.25, 13.8), (3.5, 13.8), X-fam))) m)]),
  ("Kitchen", ((9.55, 7.9),) + via-passage, [service passage → outside door]),
  ("Service passage", ((8.95, 7.2), (11.45, 7.2), X-serv), [outside door (from the liwan opening)]),
  ("Laundry", ((10.775, 4.925), (11.45, 4.925), X-serv), [the open opening → outside door]),
  ("Maid room", ((11.975, 6.6), (11.45, 6.6), X-serv), [service passage → outside door · refuge: her casement]),
  ("Maid bath", ((13.55, 6.0), (13.55, 6.6), (11.975, 6.6), (11.45, 6.6), X-serv), [her room → outside door]),
  ("Men's majlis", ((2.75, 23.05), (1.4, 23.05), X-guest), [foyer → guest entrance]),
  ("Foyer + entry", ((1.4, 22.2), X-guest), [guest entrance]),
  ("Guest passage", ((0.75, 18.0), (0.75, 22.2), X-guest), [from its north end → foyer → guest entrance]),
  ("Guest basins", ((1.5, 20.4), (0.75, 20.4), (0.75, 22.2), X-guest), [guest passage → foyer → guest entrance]),
  ("Guest WC", ((2.1, 19.25), (2.1, 20.4), (0.75, 20.4), (0.75, 22.2), X-guest), [basins → guest passage → guest entrance]),
  ("Serving passage", ((0.625, 18.0), (0.75, 21.4), (0.75, 22.2), X-guest), [guest passage → guest entrance]),
)
#let from-end = ("Hall (top of the stair)", "North gallery", "East gallery", "Suite passage", "Family lobby + riwaq", "Service passage", "Guest passage")   // circulation: measured from its far end, no "far corner"
#let far(P, p) = calc.max(..P.map(v => dist(v, p)))
#let dedup(P) = P.enumerate().filter(((i, p)) => i == 0 or dist(p, P.at(i - 1)) > 1e-6).map(((i, p)) => p)
#let ff-route-rows = routes-ff.map(((n, P, via)) => (name: n, P: dedup(P), via: via, len: plen(P), far: if n in from-end { none } else { far(fam.room(n).pts, P.first()) }))
#let gf-route-rows = routes-gf.map(((n, P, via)) => (name: n, P: dedup(P), via: via, len: plen(P), far: if n in from-end { none } else { far(G(n).P, P.first()) }))
#let ff-longest = ff-route-rows.sorted(key: r => r.len).last()
#let gf-longest = gf-route-rows.sorted(key: r => r.len).last()

// ================= E-06 · the routes' clear widths (ff_family.typ's check: the strip on axes less the wall allowance, ≥ 1.0; R-07's target 1.2) =================
#let route-rule = 1.0; #let route-target = 1.2
// (name, floor, the strip on axes, the study's allowance, the allowance by the wall faces of presentation.typ's wall spec (0.25 outside walls, the courtyard / void walls included; 0.20 inside walls), source)
#let widths = fam.routes.map(((n, P, w)) => { let (x0, y0, x1, y1) = bb(P); let faces = if n.starts-with("North gallery") or n.starts-with("East gallery") or n.starts-with("Suite passage") { 0.225 } else { 0.2 }
    (n.split(" (").first(), "FF", calc.min(x1 - x0, y1 - y0), w, faces) }) + (
  ("Room 3's entry passage (inside the room, x 7.75–8.95)", "FF", 1.2, 0.2, 0.2),
  ("Riwaq (x 2.75–4.25)", "GF", 1.5, 0.2, 0.2), ("Serving passage (y 16.6–18.0)", "GF", 1.4, 0.2, 0.2), ("Guest passage (x 0–1.5)", "GF", 1.5, 0.225, 0.225),
  ("Service passage · east–west leg (y 6.5–7.9)", "GF", 1.4, 0.2, 0.2), ("Service passage · beside the maid suite (x 10.775–11.975)", "GF", 1.2, 0.2, 0.2),
)   // the GF strips: data/rooms_gf.csv (Family lobby + riwaq, Serving passage, Guest passage, Service passage polygon)
#let width-min = calc.min(..widths.map(r => r.at(2) - r.at(3)))
#let width-min-faces = calc.min(..widths.map(r => r.at(2) - r.at(4)))
#let widths-below-target = widths.filter(r => r.at(2) - r.at(3) < route-target - 1e-9).len()

// ================= E-04 · the lift =================
#let lift = G("Lift")
#let lift-box = bb(lift.P)
#let lift-door = gf-doors.at(1)
#let lift-landing = 4.25 - 2.25 - 0.1 - 0.1   // in front of the door on both floors: from the shaft wall's face (x 2.35) to the face of the wall on x 4.25 (the riwaq below, the hall above)

// ================= guards at the voids (first floor) =================
#let guard-rule = 1.10   // V11: W1's guarding transom at +4.70 (1.10 above the floor, laminated glass below: decisions V7.0), the court's 1.10 m base (sections.typ), the roof guards 1.10 (sections.typ `guard`); the stair balustrade 0.90 (decisions V8.2); IRC R312 ≥ 0.914 where the drop is > 0.76 (not verified)
// (edge, a, b, what the files say is there, the height in the files, status: ok | state | fail | level)
#let guards = (
  ("North gallery · south edge over the courtyard (y 7.9)", (4.75, 7.9), (8.45, 7.9), [an outside wall on the liwan's edge beam B2′ (upstand 0.50) with two windows (1.40 + 1.40; R-7: 3.70 m)], [*+1.10 (R-7, owner)*: sill or fixed guard], "ok"),
  ("East gallery · west wall over the courtyard and the void (x 8.45, y 7.9–15.0)", (8.45, 7.9), (8.45, 15.0), [R-8: on the edge beam B-J, fin to fin; three windows (1.50 + 2.00 + 1.50)], [*+1.10 (R-7, owner)*: sill or fixed guard], "ok"),
  ("Suite passage and suite bedroom · east wall over the courtyard and the void (x 4.75, y 7.9–16.65)", (4.75, 7.9), (4.75, 16.65), [R-8: on the edge beam B-H, fin to fin; the bedroom's window onto the void 2.70], [*+1.10 (R-7, owner)*: sill or fixed guard], "ok"),
  ("Family living · west wall over the void (x 8.45, y 15.0–16.65)", (8.45, 15.0), (8.45, 16.65), [R-8: on the edge beam B-J; one window 0.80], [*+1.10 (R-7, owner)*: sill or fixed guard], "ok"),
  ("Loggia · north edge onto the double-height void (y 16.65)", (5.07, 16.65), (8.13, 16.65), [glazed FOLDING DOORS 3.06 between the pilasters (R-10; R-7: 3.20) on the edge beam B3′; a 3.60 m drop behind them. *R-5 (the S-1 fix E-08): a FIXED GUARD to +1.10 inside the opening* (ff\_family.typ: the door's label and the violet line)], [1.10 (stated, R-5); its build (glass balustrade or a guarding transom): a specification], "ok"),
  ("Loggia · south side onto the south court (y 19.25)", (5.0, 19.25), (8.2, 19.25), [open; the court is a roof terrace at the same level], [no drop], "level"),
  ("South court · south edge (y 24.25)", (4.25, 24.25), (8.95, 24.25), [a parapet / railing on the south facade (R-11: 4.70 m)], [*+1.10 (R-7, owner)*: parapet or railing], "ok"),
  ("Stair well at the first floor · the floor's edges on B16′ (y 1.675) and B17′ (x 1.49) onto the flights", (st.b17, b16-y), (2.75, b16-y), [walls round the well; inside it the slab over the lower flight's treads 1–6 ends on B16′ (a drop onto the lower flight) and on B17′ beside the upper flight; handrails both sides (structure.typ)], [the balustrade's height not stated (V11: 0.90 along the flight, decisions V8.2)], "state"),
)
#let guard-fails = guards.filter(g => g.at(5) == "fail")
#let guard-state = guards.filter(g => g.at(5) == "state")
#let guard-sbc = (drop: 0.75, height: 0.90)   // SBC 1101 §312.1 as read in the inspectors' guide: a guard where the drop exceeds 0.75 m, ≥ 0.90 m high (0.85 on a stair where it is also the handrail); the owner's 1.10 is above it

// ================= the FAILs (reported, not fixed) and the register rows =================
#let fails = (
  if door-fails.len() > 0 { ("E-05", "Door widths: " + str(door-fails.len()) + " door below 0.85 m clear and not a recorded exception: " + door-fails.map(d => d.name.split(" (").first() + " (" + f2(d-w(d)) + " drawn, " + f2(d-clear(d)) + " clear)").join("; "),
   "R-9 closed the two suite doors (the wall at x 3.525: 1.00 openings, 0.85 clear); a door listed here is new: a 1.00 opening / a 0.90 leaf") },
  if not alarms-ok { ("E-03", "Alarm / extinguisher marks missing: " + (alarm-missing + circ-no-S).join(", ") + (if ff-has-E { "" } else { "; no E at the stair top" }), "add the marks in design_gf.typ / design_ff.typ") },
  if guard-fails.len() > 0 { ("E-08", "No guard drawn or stated at: " + guard-fails.map(g => g.at(0)).join("; "), "state a fixed guard to +1.10") },
).filter(f => f != none)
// the three S-1 FAILs of this group and what R-5 did (what it was, now, closed?)
#let fixed = (
  ("E-05 · doors", [24 doors / openings below 0.85 m clear: every room door drawn 0.90, the baths / WCs 0.70, the maid room 0.80, two 0.80 openings, the laundry 0.55], [The owner's sizes: room and route doors 1.00 openings / 0.90 leaves (0.85 clear); the MAIN baths 0.80 (the suite bath; the powder room's WC: since R-6 a hinged 0.80 leaf opening out); the two openings 0.90; the maid room 0.90; the other baths / WCs stay 0.70. Now #(n-doors("GF", "pass") + n-doors("FF", "pass")) pass, #exceptions.len() recorded exceptions, #door-fails.len() below (R-8: the laundry an open opening 0.90; R-9: the suite passage 1.00 between the wall faces, its two end doors hinged, 1.00 openings = 0.85 clear)], door-fails.len() == 0),
  ("E-03 · alarm marks", [No S in the maid room, the north gallery and the suite passage; no extinguisher mark at the stair top], [Marks added: S · maid room (design\_gf.typ), S · gallery N, S · suite passage, E · stair top (design\_ff.typ)], alarms-ok),
  ("E-08 · the loggia's guard", [The loggia's 4.20 m folding doors onto the double-height void: no guard drawn or stated (a 3.60 m drop)], [A fixed guard to +1.10 inside the opening, drawn and labelled in ff\_family.typ; #guard-state.len() other heights still to state in the window schedule], guard-fails.len() == 0),
)
#let winners = ("E-02": "idea", "E-03": "V11", "E-04": "tie", "E-05": "V11", "E-06": "V11", "E-07": "tie", "E-08": "tie")   // R-6 (21 Dec 2026, owner): E-08 re-scored on its new result (R-5: V11)
#let all-winners = g2.winners + winners
#let score = (idea: all-winners.values().filter(w => w == "idea").len(), v11: all-winners.values().filter(w => w == "V11").len(), tie: all-winners.values().filter(w => w == "tie").len())
#let open-fails = g2.fails.len() + fails.len()
#let score-line = "Groups 2–3 after R-9 (22 Dec 2026: the fin clash fixes; the suite's wall at x 3.525: the suite door and the suite bedroom door hinged, 0.85 clear = E-05 PASS; R-8: six fin columns, T-01 idea), " + str(all-winners.len()) + " scored rows: idea " + str(score.idea) + " · V11 " + str(score.v11) + " · tie " + str(score.tie) + " (R-8: idea 2 · V11 4 · tie 5); open FAILs " + str(open-fails) + " (R-8: 1, E-05; R-7: 2)"
#let register-rows = (
  "E-01": (idea_result: "not redone (history): the same stair in the same kind of well; R-1 moved it north, R-2 mirrored it north–south, R-4b took the going to 0.30", verdict: "— (history only; not scored)"),
  "E-02": (idea_result: "R-5 re-check (20 Dec 2026, unchanged since R-4b): " + str(stair.risers) + " risers × " + f2(stair.r * 100) + " cm, going " + f2(stair.g) + ", 2R + G " + f2(2 * stair.r + stair.g) + ", flights " + f2(stair.width) + " clear, headroom 2.22 structural / 2.14 with the finish, the strip " + f2(stair.strip) + " and the landing " + f2(stair.landing) + "; V11's code figures and every comfort target PASS. SBC 1101 §311.7 (read in the inspectors' guide: riser ≤ 0.18, tread ≥ 0.25, width ≥ 0.90, headroom ≥ 2.00, landing ≥ 0.90, a flight's rise ≤ 3.70): " + (if stair-sbc-ok { "met" } else { "NOT met" }), verdict: "PASS (SBC 1101 §311.7, V11's criterion and every comfort target); WINNER: idea (going 0.30 against 0.28)"),
  "E-03": (idea_result: "R-14 (28 Dec 2026, owner): RE-CHECKED for the free room and the family entrance: the free room is not a bedroom (no escape casement asked; its two casements W-F24 1.50 m and W-F25, now 2.00 m, both open); the family entrance door keeps its 1.00 m opening (" + f2(clear-of(1.0, "hinged")) + " m clear) with a glazed leaf, the exit unchanged; the escape casements and the alarm marks are untouched. S-3 (23 Dec 2026): the casements RE-RUN with the idea's window schedule (data/windows_idea.csv; the heights ASSUMED by window type as V11's schedule, the owner sets them with the facades): " + esc-rows.map(r => r.w.id + " " + r.room + " " + f2(r.e.width) + " × " + f2(r.e.height) + ", sill +" + f2(r.w.sill) + ", net " + f2(r.e.area) + " m²").join("; ") + ". R-9 (22 Dec 2026): the routes re-measured through the suite doors (R-8 moved them; R-9: the passage x 3.525–4.75); the S mark of the suite passage is in it. R-5 (20 Dec 2026): escape casements " + str(esc-pass) + " / " + str(esc-rows.len()) + " pass by V11's method and " + str(esc-pass-sbc) + " / " + str(esc-rows.len()) + " by SBC 1101 §310 (≥ 0.53 m², ≥ 0.60 high, ≥ 0.50 wide, sill ≤ 1.10; read in the inspectors' guide): bedrooms 1, 2, 3, the suite bedroom, the maid room (her sill +1.10: at the limit); the first-floor casements are 0.90 / 2.40 in the schedule (S-1 … R-9 used the params.yaml default 0.90 / 2.10: the result is the same, the margins larger); the kids' room has no outside wall (a playroom, not a sleeping room). ALARM MARKS ADDED (SBC 1101 §314: every sleeping room, outside the sleeping areas, every storey): S in the maid room, the north gallery and the suite passage; E at the stair top (SBC 1101 §317 → SBC 801 §906: number and place not confirmed). Routes (door → the stair's top riser): the longest " + f1(ff-longest.len) + " m (" + ff-longest.name + "; " + f1(free-via-suite) + " through the suite bedroom), + " + f1(to-family-door) + " m down the stair to the family door; no limit applies inside a dwelling", verdict: "PASS (casements " + str(esc-pass-sbc) + " / " + str(esc-rows.len()) + " sleeping rooms with the window schedule's heights; alarm marks complete) on the CONDITION that the kids' room is never a bedroom (no outside wall, no casement); WINNER: V11 (its kids' room could sleep)"),
  "E-04": (idea_result: "R-5 re-check (unchanged): the shaft " + f2(lift-box.at(2) - lift-box.at(0)) + " × " + f2(lift-box.at(3) - lift-box.at(1)) + " on axes (a placeholder), beside the stair (y 4.7–6.9); one sliding door 1.00 on its east side on both floors (0.90 clear), a " + f2(lift-landing) + " m landing in front of it (the riwaq / the hall); to confirm with the supplier's civil drawing: the shaft's inner size, the pit, the headroom ≤ 3.40 / 3.70, the door's clear width. SBC 1101 §321 (the section exists in the contents; its text not read)", verdict: "CARRY OVER (open: the supplier's drawing); WINNER: tie"),
  "E-05": (idea_result: "R-5 (20 Dec 2026, the owner's sizes): room and route doors 1.00 openings / 0.90 leaves (0.85 clear); the MAIN baths 0.80 (the suite bath, a 0.80 opening; the powder room's WC: since R-6, 21 Dec 2026, a normal HINGED door, a 0.80 leaf in a 0.90 opening, opening OUTWARD into the powder room, its compartment kept at ≈ 1.63 × 1.25 clear); the two 0.80 openings 0.90; the maid room 0.90. GF " + str(n-doors("GF", "pass")) + " pass, " + str(n-exc("GF")) + " recorded exceptions (the powder room's WC 0.80 leaf, the guest WC 0.90, the maid bath 0.70, the maid room 0.90), " + str(n-doors("GF", "fail")) + " below (R-8: the LAUNDRY is an OPEN opening 0.90 with no door leaf: N-3a option A, the owner; 1.00 between the wall faces); FF " + str(n-doors("FF", "pass")) + " pass, " + str(n-exc("FF")) + " recorded exceptions (the suite bath 0.80; bath 1, bath 3 and the family WC 0.70), " + str(n-doors("FF", "fail")) + " below (R-9, 22 Dec 2026, owner: the suite bath / dressing east wall moved from x 3.55 to x 3.525: the suite passage is 1.225 on axes = 1.00 between the wall faces, so the SUITE DOOR and the SUITE BEDROOM DOOR are normal HINGED doors, 1.00 openings / 0.90 leaves = 0.85 clear, no sliding leaf; R-8 left them 0.825 clear; the linen store's 0.80 door is a store door: not counted). SBC 1101 §311.2 (read in the inspectors' guide) regulates only the dwelling's egress door (clear ≥ 0.80 × 1.95): the family entry 0.85 clear: met; the 0.85 rule is the project's (R-07, ISO 21542)", verdict: (if door-fails.len() == 0 { "PASS (R-9: no door below 0.85 m clear: the suite door and the suite bedroom door are 0.85 clear; R-8: FAIL, the two 0.825)" } else { "FAIL (" + str(door-fails.len()) + " doors below 0.85 m clear: " + door-fails.map(d => d.name.split(" (").first()).join("; ") + ")" }) + " · the rest PASS with " + str(exceptions.len()) + " recorded owner exceptions (S-1: 24 below; V11: 2 recorded exceptions, " + str(v11-drawn-below) + " below + the 2 when its final drawings are measured the same way); WINNER: V11 (on the record: 2 recorded exceptions against " + str(exceptions.len()) + (if door-fails.len() > 0 { " and " + str(door-fails.len()) + " open doors" } else { "; no open door on either side" }) + ")"),
  "E-06": (idea_result: "R-9 (22 Dec 2026, owner): the suite passage is 1.225 on axes (x 3.525–4.75) = 1.00 between the wall faces (R-8: 1.20 on axes, 0.975; R-7: 2.00 interim; before: 1.50 = 1.30); the hall at the top of the stair keeps 1.50 on axes = 1.30 clear; the east gallery 1.20 on axes (x 8.45–9.65). Every route ≥ 1.0 clear by the study's check (the narrowest " + f2(width-min) + ": the gallery's leg, the east gallery, room 3's entry passage, the service passage beside the maid suite; no spare); by the wall faces of the schedule the east gallery is " + f2(width-min-faces) + " (the 0.25 courtyard wall), the suite passage 1.00; " + str(widths-below-target) + " of " + str(widths.len()) + " routes are below R-07's 1.2 target. SBC 1101 §311.6 (hallways): the base model code's 0.914 m is met; the SBC figure not confirmed", verdict: "PASS (≥ 1.0, no spare; below R-07's 1.2 as V11's family link); WINNER: V11 (its gallery 1.405)"),
  "E-07": (idea_result: "R-5 re-check (unchanged): the ground floor at ±0.00, the first floor +" + f2(sec.ff-level) + " by the lift (installed at construction), the south court a roof terrace at the loggia's level; thresholds ≤ 15 mm a specification; the family entrance's ramp to confirm with the survey. The owner's requirement (R-08): no SBC rule found for a private house", verdict: "CARRY OVER (met as V11); WINNER: tie"),
  "E-08": (idea_result: "R-11 (24 Dec 2026, owner): the south court is 4.70 m wide (x 4.25–8.95): its south guard +1.10 is 4.70 m long (R-7: 3.70); the two 0.50 m steps at y 19.25 beside the loggia are walls (no drop). R-8: unchanged (the edges now stand on the edge beams B-H / B-J, fin to fin). R-7 (22 Dec 2026, the owner's decision): a GUARD TO +1.10 AT EVERY first-floor edge onto the courtyard, the void and the south court. " + str(guards.len()) + " first-floor edges: " + str(guards.filter(g => g.at(5) == "ok").len()) + " at +1.10 (the window sills / fixed guards on x 4.75, x 8.45 and y 7.9, the loggia's fixed guard onto the void (R-5, drawn in ff_family.typ), the court's south parapet), 1 level (the loggia onto the south court), " + str(guard-state.len()) + " still to state (the stair balustrade at the floor's edges on B16′ / B17′). SBC 1101 §312.1 (read in the inspectors' guide): a guard ≥ 0.90 m where the drop exceeds 0.75 m: the 1.10 is above it; the load on a guard: SBC 301 §4.5 (to verify). By the numbers: the same 1.10 m as V11's edges (0.20 above the SBC minimum in both). Before R-7 (the R-6 re-score): 6 heights were still to state", verdict: "PASS · every edge onto the courtyard, the void and the south court at +1.10 by the owner's decision (R-7); " + str(guard-state.len()) + " height to state (the stair balustrade); WINNER: tie (1.10 m = V11's 1.10 m; the R-6 condition is met by the decision)"),
)

// ================= tables (the presentation passes its own size) =================
#let study-table(size: 6pt) = tbl((auto, 1.15fr, 1fr, 0.9fr, 1.6fr, auto, auto), ([Id], [Study / check · V11's criterion], [SBC reference (see the note)], [V11.0], [Idea (R-5: the S-1 fixes applied)], [PASS / FAIL], [Winner]), (
  ([E-01], [HISTORY ONLY · the stair flip (option B, V8.2)], [—], [adopted], [the same stair: moved north (R-1), mirrored north–south (R-2), the going 0.30 (R-4b)], [—], [—]),
  ([E-02], [Stair geometry and headroom · V11: width ≥ 0.9, rise ≤ 0.196, going ≥ 0.254, headroom ≥ 2.03; owner ≥ 2.10; R-4a's comfort targets], [SBC 1101 §311.7 ✓: riser ≤ 0.18 (.5.1), tread ≥ 0.25 (.5.2), width ≥ 0.90 (.1), headroom ≥ 2.00 (.2), landing ≥ 0.90 (.6), handrail 0.85–0.95 (.8) · SBC 201 §1011 (n)], [22 × 0.164, going 0.28, 1.21 clear, headroom 2.14 with the finish (by 4 cm)], [#stair.risers × #f2(stair.r * 100) cm, going #f2(stair.g), 2R + G #f2(2 * stair.r + stair.g), flights #f2(stair.width) clear, headroom 2.22 / 2.14 with the finish, the strip #f2(stair.strip), the landing #f2(stair.landing); each flight rises #f2(sec.ff-level / 2) m; the balustrade 0.90 along the flight. SBC 1101: #if stair-sbc-ok [every figure met] else [*NOT met*]], [#verdict(stair-ok and stair-sbc-ok)], [idea (the going)]),
  ([E-03], [Fire safety at home level · V11's method (IRC R310 / R314): one escape casement per sleeping room ≥ 0.53 m² net (0.465 at grade), sill ≤ 1.12; an alarm in every sleeping room, outside the sleeping areas, every storey], [SBC 1101 §310 ✓: ≥ 0.53 m², ≥ 0.60 high, ≥ 0.50 wide, sill ≤ 1.10 · §314 ✓ smoke alarms (as V11's rule; mains + battery, interconnected) · §317 ✓ extinguishers → SBC 801 §906 (number and place not confirmed) · SBC 201 §1030, §907.2.11 (n)], [6 sleeping rooms, 6 pass; alarms complete; door → stair 4.2–17.6 m, → the family door 16.7–30.1 m], [casements #esc-pass / #esc-rows.len() pass by V11's method, #esc-pass-sbc / #esc-rows.len() by SBC 1101 §310 (*S-3:* the heights from the idea's window schedule, data/windows\_idea.csv: 0.90 / 2.40 at the first floor, the maid room 1.10 / 2.10, her sill at the limit; assumed by type, the owner sets them with the facades); the kids' room has no outside wall: a playroom only. *R-5: marks added*: S · maid room, S · gallery N, S · suite passage, E · stair top: #if alarms-ok [complete] else [*missing: #(alarm-missing + circ-no-S).join(", ")*] · door → stair #f1(calc.min(..ff-route-rows.slice(2).map(r => r.len)))–#f1(ff-longest.len) m, + #f1(to-family-door) m to the family door (information: no limit inside a dwelling)], [#verdict(esc-pass == esc-rows.len() and esc-pass-sbc == esc-rows.len() and alarms-ok) · on the condition: the kids' room never a bedroom], [V11 (its kids' room could sleep)]),
  ([E-04], [CARRY OVER · the lift at construction, two stops · a supplier's civil drawing], [SBC 1101 §321 (in the contents ✓; its text not read) · SBC 201 ch. 30 (n)], [decided; the shaft 2.25 × 2.2 a placeholder: open], [the same shaft #f2(lift-box.at(2) - lift-box.at(0)) × #f2(lift-box.at(3) - lift-box.at(1)), beside the stair; a sliding door #f2(d-w(lift-door)) east on both floors (#f2(d-clear(lift-door)) clear), a #f2(lift-landing) m landing in front of it; the pit, the headroom ≤ 3.40 / 3.70 and the inner size: the supplier], [open (as V11)], [tie]),
  ([E-05], [Door widths · every bedroom and bathroom door a 1.00 opening / 0.90 leaf = ≥ 0.85 m clear (V6.3, R-07, ISO 21542)], [SBC 1101 §311.2 ✓: only the dwelling's egress door is regulated (side-hinged, clear ≥ 0.80 × 1.95) · SBC 201 §1010.1.1: clear ≥ 0.80 (n). The 0.85 rule is the project's], [PASS with 2 recorded exceptions (the guest WC 0.90, the maid bath 0.70): the V6.3 record; V11's final drawings measured the same way: #v11-drawn-below below + the 2], [*R-5, the owner's sizes:* rooms and routes 1.00 / 0.90 leaf; the MAIN baths 0.80 (the suite bath; the powder room's WC: *R-6, a hinged 0.80 leaf opening out*); the two openings 0.90; the maid room 0.90. GF #n-doors("GF", "pass") pass · #n-exc("GF") recorded exceptions · #n-doors("GF", "fail") below (*R-8: the laundry an OPEN opening 0.90, no leaf*); FF #n-doors("FF", "pass") pass · #n-exc("FF") recorded exceptions · #n-doors("FF", "fail") below (*R-9: the suite door and the suite bedroom door hinged, 0.85 clear: the wall at x 3.525*). The egress door (the family entry) #f2(d-clear(gf-doors.at(0))) clear ≥ #f2(egress-clear)], [#verdict(door-fails.len() == 0) (#door-fails.len() below; R-8: 2) · #exceptions.len() recorded exceptions], [V11 (2 recorded exceptions against #exceptions.len())]),
  ([E-06], [Corridors and routes · ≥ 1.0 m clear in the study; R-07 asks 1.2], [SBC 1101 §311.6 (hallways): the base model code's 0.914 m; the SBC figure not confirmed (n)], [gallery 1.405 (1.235 at the columns), family link 1.0, riwaq ≈ 1.3, serving passage 1.2], [*R-8:* hall 1.30, north gallery 1.20, the leg 1.00, east gallery 1.00 (x 8.45–9.65; #f2(width-min-faces) by the wall faces), *suite passage #f2(widths.find(r => r.at(0) == "Suite passage").at(2) - 0.2)* (*R-9:* 1.225 on axes, x 3.525–4.75; 1.00 by the wall faces; R-8: 0.98); riwaq 1.30, serving 1.20, guest 1.28, service 1.20 / 1.00], [#verdict(width-min >= route-rule - 1e-9) (≥ 1.0, no spare) · 1.2: #widths-below-target of #widths.len() below], [V11]),
  ([E-07], [CARRY OVER · step-free routes, thresholds ≤ 15 mm (R-08)], [The owner's requirement; no SBC rule found for a private house], [met (the family entrance's ramp to confirm)], [unchanged: GF ±0.00, FF +#f2(sec.ff-level) by the lift, the court at the loggia's level; thresholds a specification], [#verdict(true) (as V11)], [tie]),
  ([E-08], [Guards at the voids and the gallery · V11: 1.10 m (W1's guarding transom +4.70, the court's 1.10 base); the stair balustrade 0.90], [SBC 1101 §312.1 ✓: a guard ≥ 0.90 where the drop exceeds 0.75 m (0.85 on a stair as the handrail) · SBC 201 §1015 (n) · the load: SBC 301 §4.5 (n)], [every edge a wall, a guarded steel window or a 1.10 guard], [#guards.len() edges: *the loggia's folding doors onto the void: a FIXED GUARD to +1.10 (R-5)*; walls with windows on 4, the court's "parapet / railing", the stair's walls and handrails. *R-7 (22 Dec 2026, owner): +1.10 at every edge onto the courtyard, the void and the south court* (#guards.filter(g => g.at(5) == "ok").len() edges)], [#verdict(guard-fails.len() == 0) · #guard-state.len() to state (the stair balustrade)], [*tie* (1.10 = 1.10)]),
), size: size)
#let fixed-table(size: 6pt) = tbl((auto, 1fr, 1.3fr, auto), ([S-1 FAIL], [What it was (10 Dec 2026)], [R-5 (20 Dec 2026)], [Now]), fixed.map(((a, b, c, ok)) => ([*#a*], [#b], [#c], [#verdict(ok)])), size: size)
#let score-table(size: 6pt) = tbl((auto, auto, auto, auto, 1fr), ([Groups 2–3 · scored rows], [Idea], [V11], [Tie], [Open FAILs]), (
  ([R-9 (22 Dec 2026; E-05 closed: the suite doors 0.85 clear; T-01 idea since R-8): #all-winners.len() rows (#all-winners.pairs().map(((k, w)) => k + " " + w).join(" · "))], [*#score.idea*], [*#score.v11*], [*#score.tie*], [*#open-fails*#if open-fails > 0 [ (#(g2.fails.map(f => f.at(0)) + fails.map(f => f.at(0))).join(", "))]]),
  ([R-8 (22 Dec 2026; fin columns: T-01 re-scored idea)], [2], [4], [5], [1 (E-05: the two suite doors 0.825 clear)]),
  ([R-7 (22 Dec 2026; the 0.50 m projection on a cantilever)], [1], [5], [5], [2 (T-01 the roof's 12.75 m bays, E-05 the laundry door)]),
  ([R-5 (20 Dec 2026; T-04 and E-08 left as V11 wins)], [2], [6], [3], [1]),
  ([S-1 (10 Dec 2026, frozen at R-4b)], [2], [6], [3], [6 (T-01 drawings, T-01 walls on walls, T-04, E-05, E-03, E-08)]),
), size: size)

#let st-word(d) = { let s = d-status(d); if s == "pass" { text(fill: accent, weight: "bold")[PASS] } else if s == "fail" { text(fill: red, weight: "bold")[below] } else if s == "v11x" { text(fill: amber, weight: "bold")[V11 exc.] } else if s == "ox" { text(fill: amber, weight: "bold")[owner exc.] } else if s == "tbd" { text(fill: luma(110))[to fix] } else { text(fill: luma(110))[n/a] } }
#let door-rows(fl) = doors.filter(d => d.fl == fl).map(d => ([#d.name], [#f2(d-w(d))], [#if d.kind == "open" [none] else if d.kind == "glass" [glass] else [#d.kind]], [#if d.kind == "glass" [—] else [#f2(d-clear(d))]], [#st-word(d)]))
#let door-table(size: 5.6pt, floor: none) = {
  let head = ([Door / opening], [Drawn], [Leaf], [Clear], [≥ 0.85])
  if floor != none { tbl((1fr, auto, auto, auto, auto), head, door-rows(floor), size: size) }
  else { grid(columns: (1fr, 1fr), column-gutter: 6pt, [#text(size + 0.6pt, weight: "bold")[Ground floor] #v(-3pt) #tbl((1fr, auto, auto, auto, auto), head, door-rows("GF"), size: size)], [#text(size + 0.6pt, weight: "bold")[First floor] #v(-3pt) #tbl((1fr, auto, auto, auto, auto), head, door-rows("FF"), size: size)]) }
}
#let casement-table(size: 5.8pt) = tbl((auto, auto, auto, auto, auto, auto, 1fr), ([Sleeping room], [Window (CSV)], [W × H · sill], [Sashes], [Net clear], [R310], [Outside · the height needed]), esc-rows.map(r => (
  [#r.room (#r.floor)], [#f2(r.w.a.at(0)) #f2(r.w.a.at(1)) → #f2(r.w.b.at(0)) #f2(r.w.b.at(1))], [#f2(r.e.width) × #f2(r.e.height) · #f2(r.w.sill) · #r.w.id], [#r.e.sashes × #f2(r.e.width / r.e.sashes)],
  [#f2(r.e.clear-w) × #f2(r.e.clear-h) = *#f2(r.e.area) m²*], [#verdict(r.ok)], [#r.out · needs a casement ≥ #f2(r.h-need) m high at this width])), size: size)
#let ff-rows(size) = ff-route-rows.map(r => { let v = v11-ff.at(r.name, default: none); ([#r.name.replace(" (covered terrace)", "").replace(" (open to the sky)", "").replace(" (top of the stair)", "")], [#f1(r.len)], [#if r.far == none [—] else [#f1(r.len + r.far)]], [#f1(r.len + to-family-door)], [#if v != none [#f1(v.at(0)) · #f1(v.at(1))] else [—]], [#r.via]) })
#let gf-rows(size) = gf-route-rows.map(r => { let v = v11-gf.at(r.name, default: none); ([#r.name.replace("Stair", "Utility + storage (under the stair)").replace(" (double height)", "").replace("Living (normal height) · dining", "Dining").replace(" (indoor)", "")], [#f1(r.len)], [#if r.far == none [—] else [#f1(r.len + r.far)]], [#if v != none [#f1(v)] else [—]], [#r.via]) })
#let escape-table(size: 5.6pt, floor: none) = {
  let ff = tbl((auto, auto, auto, auto, auto, 1fr), ([First floor · from], [door → stair top], [far corner → stair top], [door → family door], [V11 (stair · door)], [Through]), ff-rows(size), size: size)
  let gf = tbl((auto, auto, auto, auto, 1fr), ([Ground floor · from], [door → exit], [far corner → exit], [V11], [To the nearest exit]), gf-rows(size), size: size)
  if floor == "FF" { ff } else if floor == "GF" { gf } else { grid(columns: (1.1fr, 1fr), column-gutter: 6pt, ff, gf) }
}
#let route-table(size: 5.8pt) = tbl((1fr, auto, auto, auto, auto, auto), ([Route], [Floor], [On axes], [Clear (the study's check)], [≥ 1.0], [≥ 1.2 (R-07)]), widths.map(r => {
  let c = r.at(2) - r.at(3); let cf = r.at(2) - r.at(4)
  ([#r.at(0)], [#r.at(1)], [#f2(r.at(2))], [#f2(c)#if calc.abs(cf - c) > 1e-6 [ (#f2(cf) by the wall faces)]], [#verdict(c >= route-rule - 1e-9)], [#if c >= route-target - 1e-9 [yes] else [#flag[no]]]) }), size: size)
#let guard-table(size: 5.8pt) = tbl((1.2fr, 1.5fr, 1fr, auto), ([First-floor edge onto a void], [What the files say is there], [Height in the files], [1.10 (V11's; SBC ≥ 0.90)]), guards.map(g => (
  [#g.at(0)], [#g.at(3)], [#g.at(4)], [#if g.at(5) == "fail" { verdict(false) } else if g.at(5) == "ok" { verdict(true) } else if g.at(5) == "level" [—] else { flag[to state] }])), size: size)
#let fail-table(size: 6pt) = tbl((auto, 1.2fr, 1.4fr), ([Row], [Open FAIL], [What happens with it]), if fails.len() == 0 { (([*none*], [No open FAIL in group 3], [—]),) } else { fails.map(((id, what, fix)) => ([*#id*], [#what], [#fix])) }, size: size)

// ================= the diagram: the two plans side by side (CSV frame, north up) =================
#let diagram(length: 0.5cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let dx = 17.2
  let q(p, o) = (p.at(0) + o, -p.at(1))
  let poly(P, o, ..a) = line(..P.map(p => q(p, o)), close: true, ..a)
  let seg(a, b, o, ..s) = line(q(a, o), q(b, o), ..s)
  let lab(p, o, body, size: 3.9pt, fill: ink, anchor: "center", angle: 0deg) = content(q(p, o), anchor: anchor, angle: angle, text(size, fill: fill, body))
  let short(n) = n.replace("Living (normal height) · dining", "Dining").split(" (").first()
  let at = ("Family lobby": (3.95, 12.0, 90deg), "Family powder": (1.4, 9.3, 0deg), "Kitchen": (10.4, 13.9, 0deg), "Hall": (3.95, 5.6, 90deg), "Suite passage": (3.95, 10.4, 90deg), "East gallery": (8.75, 13.9, 90deg), "North gallery": (6.3, 7.58, 0deg), "Bedroom 1": (12.4, 8.9, 0deg), "Bedroom 3": (5.5, 0.3, 0deg), "Kids": (6.0, 3.4, 0deg), "Bedroom 2": (12.2, 11.2, 0deg), "Suite bedroom": (2.1, 14.4, 0deg), "Free room": (2.1, 20.6, 0deg), "Gym": (11.6, 20.6, 0deg), "Loggia": (6.6, 18.6, 0deg), "Family living": (11.6, 16.6, 0deg), "Office": (1.0, 13.2, 90deg), "Service passage": (10.2, 6.85, 0deg), "Maid room": (13.1, 7.4, 0deg), "Foyer": (1.6, 23.6, 0deg))
  let room-lab(n, P, o) = { let (x0, y0, x1, y1) = bb(P); let k = at.keys().find(k => n.starts-with(k)); if n.contains("bath") { if (x1 - x0) * (y1 - y0) > 3.5 { lab(((x0 + x1) / 2, (y0 + y1) / 2), o, [bath]) } } else if k != none { let (x, y, a) = at.at(k); lab((x, y), o, short(n), angle: a) } else if (x1 - x0) * (y1 - y0) > 5.5 { lab(((x0 + x1) / 2, (y0 + y1) / 2), o, short(n), angle: if (y1 - y0) > 2.2 * (x1 - x0) { 90deg } else { 0deg }) } }
  // rooms
  for r in gf-rooms { poly(r.P, 0, fill: if r.name == "Courtyard" { rgb("#e4eedb") } else { rgb("#f6f3ec") }, stroke: 0.3pt + luma(150)) }
  for r in fam.fixed { poly(r.pts, dx, fill: luma(225), stroke: 0.3pt + luma(150)) }
  for (n, P) in fam.not-buildable { poly(P, dx, fill: white, stroke: (paint: luma(150), thickness: 0.3pt, dash: "dashed")); let (x0, y0, x1, y1) = bb(P); lab(((x0 + x1) / 2, (y0 + y1) / 2), dx, [#n.split(" ·").first() (void)], fill: luma(120)) }
  for r in fam.rooms { poly(r.pts, dx, fill: if r.col == "open" { rgb("#e4eedb") } else { rgb("#f6f3ec") }, stroke: 0.3pt + luma(150)) }
  for o in (0, dx) { poly(fam.zone, o, stroke: 1.1pt + ink) }
  // guards (first floor)
  for g in guards { seg(g.at(1), g.at(2), dx, stroke: (paint: if g.at(5) == "fail" { red } else if g.at(5) == "ok" { rgb("#7a3fa0") } else if g.at(5) == "level" { luma(160) } else { blue }, thickness: if g.at(5) == "fail" { 2.6pt } else { 1.6pt }, dash: if g.at(5) == "level" { "dotted" } else { none })) }
  seg((st.b17, b16-y), (st.b17, 3.375), dx, stroke: 1.6pt + blue)
  if guard-fails.len() > 0 { lab((6.6, 16.2), dx, [NO GUARD at the folding doors], size: 4pt, fill: red) } else { lab((6.6, 16.2), dx, [fixed guard +1.10 (R-5)], size: 4pt, fill: rgb("#7a3fa0")) }
  // routes (dashed red, an arrow at the exit / the stair)
  for r in gf-route-rows { line(..r.P.map(p => q(p, 0)), stroke: (paint: red, thickness: 0.5pt, dash: "dashed"), mark: (end: "stealth", fill: red, scale: 0.35)) }
  for r in ff-route-rows { line(..r.P.map(p => q(p, dx)), stroke: (paint: red, thickness: 0.5pt, dash: "dashed"), mark: (end: "stealth", fill: red, scale: 0.35)) }
  line(..gf-foot.map(p => q(p, 0)), stroke: (paint: red, thickness: 0.8pt, dash: "dashed"), mark: (end: "stealth", fill: red, scale: 0.4))
  // the stair: the flights' direction
  for o in (0, dx) { line(q((2.07, 3.2), o), q((2.07, 0.6), o), stroke: 0.5pt + ink, mark: (end: "stealth", fill: ink, scale: 0.3)); line(q((0.76, 0.6), o), q((0.76, 3.2), o), stroke: 0.5pt + ink, mark: (end: "stealth", fill: ink, scale: 0.3)); lab((1.4, -0.4), o, [stair · up]) }
  // doors, coloured by the rule
  for d in doors { let o = if d.fl == "GF" { 0 } else { dx }; seg(d.a, d.b, o, stroke: (paint: d-col(d), thickness: if d.kind == "open" { 1.2pt } else { 2.4pt })) }
  // casements (green, thick) and the exits
  for r in esc-rows { let o = if r.floor == "GF" { 0 } else { dx }; seg(r.w.a, r.w.b, o, stroke: 3pt + rgb("#3f9e4d")); let m = ((r.w.a.at(0) + r.w.b.at(0)) / 2, (r.w.a.at(1) + r.w.b.at(1)) / 2)
    let (p, an) = if calc.abs(m.at(0) - 14.3) < 1e-6 { ((m.at(0) + 0.3, m.at(1)), "west") } else if calc.abs(m.at(0)) < 1e-6 { ((m.at(0) - 0.3, m.at(1)), "east") } else { ((m.at(0), m.at(1) - 0.5), "center") }
    lab(p, o, [ESC #f2(r.e.area) m²], size: 4pt, fill: rgb("#2f7a3f"), anchor: an) }
  for (p, n, an, off) in ((X-fam, [EXIT · family entry], "center", (0, -0.6)), (X-guest, [EXIT · guest], "east", (-0.3, 0)), (X-serv, [EXIT · service door], "west", (0.6, -0.5))) {
    circle(q(p, 0), radius: 0.28, fill: accent, stroke: none); lab((p.at(0) + off.at(0), p.at(1) + off.at(1)), 0, n, size: 3.8pt, fill: accent, anchor: an) }
  circle(q(top, dx), radius: 0.25, fill: accent, stroke: none); lab((-0.25, top.at(1)), dx, [top riser], size: 3.9pt, fill: accent, anchor: "east")
  // alarms and the other safety marks (design_gf.typ / design_ff.typ)
  for (list, o) in ((gf-safety, 0), (ff-safety, dx)) { for (p, l) in list { let s = is-S(l); circle(q(p, o), radius: 0.2, fill: if s { blue } else { white }, stroke: 0.4pt + blue); lab((p.at(0), p.at(1) + 0.42), o, l, size: 3pt, fill: blue) } }
  let (mx0, my0, mx1, my1) = bb(G("Maid room").P); if not gf-has-S("Maid room") { circle(q(((mx0 + mx1) / 2, (my0 + my1) / 2 + 0.6), 0), radius: 0.24, stroke: (paint: red, thickness: 0.8pt, dash: "dashed")); lab(((mx0 + mx1) / 2, (my0 + my1) / 2 + 1.1), 0, [no S], size: 4pt, fill: red) }
  for r in gf-rooms { room-lab(r.name, r.P, 0) }
  for r in fam.rooms { room-lab(r.name, r.pts, dx) }
  // titles, scale
  lab((7.15, -2.1), 0, [*GROUND FLOOR* · exits, routes, doors], size: 5.5pt); lab((7.15, -2.1), dx, [*FIRST FLOOR* · routes to the stair, casements, guards], size: 5.5pt)
  line(q((0, 25.2), 0), q((5, 25.2), 0), stroke: 1pt + ink); lab((5.3, 25.2), 0, [5 m], size: 4.5pt, anchor: "west")
  lab((-1.0, 26.6), 0, [doors: #text(fill: accent)[■ ≥ 0.85 clear] · #text(fill: red)[■ below] · #text(fill: amber)[■ a recorded exception (V11's or the owner's, R-5)] · #text(fill: luma(120))[■ maintenance / to fix] · thin = an opening without a leaf], size: 4.4pt, anchor: "west")
  lab((-1.0, 27.3), 0, [#text(fill: red)[– – → escape route through the door centres] · #text(fill: rgb("#2f7a3f"))[▬ escape casement with its net clear area] · #text(fill: accent)[● exit / the stair's top riser]], size: 4.4pt, anchor: "west")
  lab((-1.0, 28.0), 0, [#text(fill: blue)[● S smoke alarm · ○ the other safety marks · ▬ an edge onto a void: the guard's height to state] · #text(fill: red)[▬ no guard · ◌ no alarm mark]], size: 4.4pt, anchor: "west")
})

// ================= PAGE (the study's own sheets) =================
#set page(paper: "a3", flipped: true, margin: 9mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 7pt)
#let H(t) = text(8.5pt, weight: "bold", fill: accent, t)
#text(15pt, weight: "bold", fill: accent)[Group 3 · stair / lift / escape · V11.0 against the idea (R-10, 23 Dec 2026: the folding doors 3.06 between the pilasters · R-9: the suite doors 0.85 clear, the fin clash fixes · R-8: the fins, the suite, the open laundry)]
#h(8pt) #text(7.5pt, fill: gray)[Taif / Palm House · branch idea-ne-corner · the three S-1 FAILs of this group fixed (R-8: the laundry an open opening 0.90) and every check run again · the same criteria and thresholds as V11 (data/study_register.csv E-01 … E-07; the archived studies/fire_escape.typ; decisions V6.3; R-07) · CSV frame, wall centre lines · S-3: the casements' sill and head from data/windows\_idea.csv (the idea's window schedule; assumed by window type, the owner sets them with the facades)]
#v(2pt)
#grid(columns: (190mm, 1fr), column-gutter: 8pt,
  [
    #diagram(length: 0.515cm)
    #v(1pt)
    #H[The routes' clear widths (E-06)] #v(-2pt)
    #route-table(size: 5.6pt)
    #v(1pt)
    #H[Guards at the voids (first floor)] #v(-2pt)
    #guard-table(size: 5.5pt)
  ],
  [
    #H[Study by study (the group-3 rows of the register)] #v(-2pt)
    #study-table(size: 5.1pt)
    #v(1pt)
    #H[The three S-1 FAILs of this group and what R-5 did · the open FAIL · the group 2–3 score] #v(-2pt)
    #fixed-table(size: 5pt)
    #v(-3pt)
    #fail-table(size: 5pt)
    #v(-3pt)
    #score-table(size: 5pt)
    #v(1pt)
    #text(5.3pt)[#g2.sbc-note]
    #v(1pt)
    #H[Escape casements (E-03 · R310, V11's method: one side-hung sash ≤ 1.2 m, a 50 mm frame all round)] #v(-2pt)
    #casement-table(size: 5.3pt)
  ],
)
#pagebreak()
#text(13pt, weight: "bold", fill: accent)[Group 3 · every door (E-05) and every room's way out (E-03)]
#h(8pt) #text(7.5pt, fill: gray)[the door rule: the drawn length is the wall opening; a frame of 0.05 each side gives the leaf, the open leaf takes 0.05 (1.00 → 0.90 leaf → 0.85 clear; 0.90 → 0.75; 0.70 → 0.55); a sliding leaf: the opening less the frames; no leaf: the drawn width · the routes: polylines through the door centres, from the room's door (V11's method); "far corner" adds the straight line from the room's farthest corner to that door; lengths for information: no limit applies inside a dwelling]
#v(3pt)
#grid(columns: (1.15fr, 1fr), column-gutter: 10pt,
  [
    #H[Every door and opening against ≥ 0.85 m clear · GF #n-doors("GF", "pass") pass / #n-doors("GF", "fail") below / #n-exc("GF") recorded exceptions · FF #n-doors("FF", "pass") pass / #n-doors("FF", "fail") below / #n-exc("FF") recorded exceptions (R-5: the owner's sizes)] #v(-2pt)
    #door-table(size: 5.7pt)
    #v(3pt)
    #H[The lift (E-04) and the stair (E-02)]
    - *Lift:* the shaft #f2(lift-box.at(2) - lift-box.at(0)) × #f2(lift-box.at(3) - lift-box.at(1)) on axes (x #f2(lift-box.at(0))–#f2(lift-box.at(2)) × y #f2(lift-box.at(1))–#f2(lift-box.at(3)), a placeholder; the same on both floors, RC walls W1), beside the stair. One sliding landing door #f2(d-w(lift-door)) on its east side at y 5.3–6.3 on both floors (#f2(d-clear(lift-door)) clear by the rule), onto the lobby strip of the riwaq (GF) and the hall (FF): #f2(lift-landing) m clear in front of it (≥ 1.50 for a turn). *To confirm with the supplier's civil drawing (open, as V11):* the shaft's inner size and the car, the pit (1.2 m assumed in structure.typ), the headroom ≤ 3.40 / 3.70, the door's clear width, the power supply.
    - *Stair (R-4b, option A):* #stair.risers risers × #f2(stair.r * 100) cm (≤ 16.5), going #f2(stair.g) (≥ 0.30), 2R + G #f2(2 * stair.r + stair.g) (0.60–0.65), two flights #f2(stair.width) m clear (≥ 1.10), headroom 2.22 structural / 2.14 with the finish (≥ 2.10), the start / arrival strip #f2(stair.strip), the half landing #f2(stair.landing): #verdict(stair-ok). #f1(stair-walk) m walked on it; from its foot to the family entry #f1(plen(gf-foot)) m.
  ],
  [
    #H[Every room's way out · first floor: to the stair's top riser, then #f1(to-family-door) m to the family door] #v(-2pt)
    #escape-table(size: 5.6pt, floor: "FF")
    #v(2pt)
    #text(6.2pt)[The free room through the suite bedroom instead: #f1(free-via-suite) m to the stair. *Backup if the open stair fills with smoke (V11's home-level strategy, unchanged):* each bedroom's escape casement for air and rescue; the loggia and the south court (open to the sky, no way down) are fresh-air areas, not exits. Bedrooms 1 and 2: a ladder in the lane strip; bedroom 3: the north setback; the suite bedroom: the driveway side.]
    #v(2pt)
    #H[Ground floor: to the nearest exit] #v(-2pt)
    #escape-table(size: 5.6pt, floor: "GF")
    #v(2pt)
    #text(6.2pt)[*Exits:* the family entry 1.00 (0.85 clear ≥ 0.80: the dwelling's egress door, SBC 1101 §311.2), the guest entrance 1.40 in two leaves, the outside door on the step wall 1.00 (0.85 clear since R-5: a second way out). Thumb-turns on all three: a hardware specification (as V11). *Alarms (the marks of design\_gf.typ / design\_ff.typ):* first-floor bedrooms with their S: #alarm-rows.filter(r => r.at(1) == "FF" and r.at(2)).len() of #sleeping-ff.len() · the maid room: #(if gf-has-S("Maid room") [S] else [#text(fill: red, weight: "bold")[no S]]) · first-floor circulation without an S: #(if circ-no-S.len() == 0 [none] else [#text(fill: red)[#circ-no-S.map(n => n.split(" (").first()).join(", ")]]) · an extinguisher mark at the stair top (FF): #(if ff-has-E [yes] else [#text(fill: red)[none]]).]
  ],
)
#metadata(register-rows) <register-rows>   // R-5: read by `typst query` to fill data/study_register.csv (idea_result, verdict): nothing retyped by hand
#metadata(score-line) <score-line>
