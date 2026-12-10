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
#let stair-ok = stair.r <= stair-targets.rise-comfort + 1e-9 and stair.g >= stair-targets.going-comfort - 1e-9 and stair.width >= stair-targets.width-comfort and stair.headroom-fin >= stair-targets.head-owner and 2 * stair.r + stair.g >= 0.60 and 2 * stair.r + stair.g <= 0.65
#let b16-y = 6.925 - st.b16   // B16′ in the CSV frame (structure.typ's `st` keeps the stair's own y: CSV y = 6.925 − own y since the R-2 mirror) = 1.675
#let stair-walk = 2 * calc.sqrt(calc.pow(stair.flight, 2) + calc.pow(sec.ff-level / 2, 2)) + stair.landing   // V11's way: the two flights on the slope + the landing

// ================= E-05 · the doors =================
// V11's convention (decisions V6.3; studies/n3a_laundry_door.typ; review V-11): the drawn length is the WALL OPENING; a frame of 0.05 each side gives the leaf; the open leaf takes 0.05:
// a 1.00 opening = a 0.90 leaf = 0.85 clear; a 0.90 opening = 0.80 leaf = 0.75 clear (V-11); 0.70 = 0.55. A sliding leaf: the opening less the two frames. An opening with no leaf: its drawn width.
#let door-rule = 0.85; #let frame = 0.05; #let leaf-loss = 0.05
#let clear-of(w, kind) = if kind == "open" { w } else if kind == "sliding" { w - 2 * frame } else { w - 2 * frame - leaf-loss }
// the GROUND-FLOOR doors: a literal copy of presentation.typ `gf-doors` as frozen at R-4b (9 Dec 2026, commit 2cefccd / tag idea-frozen-1); role: exit · room · bath · route · opening · lift · service (maintenance / furniture: not under the rule)
#let Dg(name, a, b, kind, role, v11x: false, clear: none, note: "") = (fl: "GF", name: name, a: a, b: b, kind: kind, role: role, v11x: v11x, clear: clear, note: note)
#let gf-doors = (
  Dg("Family entry (north wall) · EXIT", (3.0, -1.0), (4.0, -1.0), "hinged", "exit"),
  Dg("Lift landing door", (2.25, 5.3), (2.25, 6.3), "sliding", "lift"),
  Dg("Women's majlis ← riwaq", (4.25, 0.6), (4.25, 1.6), "hinged", "room"),
  Dg("Coat cupboard under the half landing (furniture doors)", (2.75, -0.775), (2.75, 0.275), "sliding", "service"),
  Dg("Utility + storage under the stair ← the start strip", (1.3875, 3.45), (1.3875, 4.35), "hinged", "service"),
  Dg("Powder room · WC compartment (sliding leaf)", (0.85, 8.5), (1.55, 8.5), "sliding", "bath"),
  Dg("Powder room ← riwaq (opening, no door)", (2.75, 8.3), (2.75, 9.65), "open", "opening"),
  Dg("Courtyard glass door ← riwaq (sliding, indicative)", (4.25, 9.1), (4.25, 10.5), "glass", "route", note: "panels not in the files"),
  Dg("Office ← riwaq (family door)", (2.75, 10.8), (2.75, 11.7), "hinged", "room"),
  Dg("Office ← serving passage (guest door)", (0.2, 16.6), (1.1, 16.6), "hinged", "room"),
  Dg("Serving door 1 ← riwaq", (2.75, 16.75), (2.75, 17.65), "hinged", "route"),
  Dg("Serving door 2 ← guest passage", (0.1, 18.0), (1.15, 18.0), "hinged", "route"),
  Dg("Guest WC ← basins room", (1.65, 19.25), (2.55, 19.25), "hinged", "bath", v11x: true),
  Dg("Guest basins ← guest passage (opening)", (1.5, 19.5), (1.5, 21.3), "open", "opening"),
  Dg("Guest passage ← foyer (opening)", (0.1, 21.4), (1.4, 21.4), "open", "opening"),
  Dg("Guest entrance (west wall, two leaves) · EXIT", (0, 21.5), (0, 22.9), "double", "exit"),
  Dg("Men's majlis ← foyer (opening)", (2.75, 22.15), (2.75, 23.95), "open", "opening"),
  Dg("Living ← riwaq (arched opening)", (4.25, 13.1), (4.25, 14.5), "open", "opening"),
  Dg("Dining ← double height (opening, 1.65 on axes)", (8.95, 15.0), (8.95, 16.65), "open", "opening", clear: 1.40, note: "≈ 1.40 clear (R-4b)"),
  Dg("Kitchen ↔ dining", (12.95, 15.0), (14.05, 15.0), "hinged", "route"),
  Dg("Kitchen ← service passage", (9.1, 7.9), (10.0, 7.9), "hinged", "route"),
  Dg("Maid room ← service passage", (11.975, 6.2), (11.975, 7.0), "hinged", "room"),
  Dg("Outside (service) door on the step wall · EXIT", (11.0, 4.3), (11.9, 4.3), "hinged", "exit"),
  Dg("Malqaf chamber maintenance door ← laundry", (9.75, 5.1), (10.55, 5.1), "hinged", "service"),
  Dg("North liwan ↔ service passage (opening)", (8.95, 6.6), (8.95, 7.8), "open", "opening"),
  Dg("Laundry ← service passage (drawn 0.55: does not fit, N-3a)", (10.775, 4.45), (10.775, 5.0), "hinged", "room", note: "N-3a: option open"),
  Dg("Maid bath ← maid room", (13.2, 6.0), (13.9, 6.0), "hinged", "bath", v11x: true),
)
// the FIRST-FLOOR doors: studies/ff_family.typ `doors` (the stair's arrival strip and the loggia's folding doors onto the void are not doors on a route: see the stair and the guards)
#let ff-doors = fam.doors.filter(d => d.room != "Stair" and not (d.room == "Loggia (covered terrace)" and d.from == "Loggia (covered terrace)")).map(d => {
  let kind = if d.room == "Lift shaft" { "sliding" } else if d.open { "open" } else { "hinged" }
  let role = if d.room == "Lift shaft" { "lift" } else if kind == "open" { "opening" } else if d.room.contains("bath") or d.room == "Family WC" { "bath" } else { "room" }
  let short = d.room.replace(" (covered terrace)", "").replace(" (open to the sky)", "")
  let src = if d.from == "circ" { if d.room == "Lift shaft" { "hall" } else { "circulation" } } else { d.from.replace(" (covered terrace)", "").replace(" (open to the sky)", "") }
  (fl: "FF", name: short + " ← " + src + (if kind == "open" and d.room != "Lift shaft" { " (opening)" } else { "" }), a: d.a, b: d.b, kind: kind, role: role, v11x: false, clear: none, note: "")
})
#let doors = gf-doors + ff-doors
#let d-w(d) = dist(d.a, d.b)
#let d-clear(d) = if d.clear != none { d.clear } else { clear-of(d-w(d), d.kind) }
#let d-status(d) = if d.role == "service" { "na" } else if d.kind == "glass" { "tbd" } else if d-clear(d) >= door-rule - 1e-9 { "pass" } else if d.v11x { "v11x" } else { "fail" }
#let d-col(d) = { let s = d-status(d); if s == "pass" { accent } else if s == "fail" { red } else if s == "v11x" { amber } else { luma(120) } }
#let n-doors(fl, s) = doors.filter(d => d.fl == fl and d-status(d) == s).len()
#let door-fails = doors.filter(d => d-status(d) == "fail")
#let leaf-fails = door-fails.filter(d => d.kind != "open")
#let fails-if-leaf = door-fails.filter(d => not (d.kind == "hinged" and calc.abs(d-w(d) - 0.9) < 1e-6))   // the other reading: the drawn 0.90 is the LEAF (a 1.00 opening): those room doors pass
#let v11-drawn-below = 14   // S-1: V11's own final drawings read the same way (drawn = the opening; hinged − 0.15): FF 10 (bed 2, bed 3, gym 0.90; office 0.85; suite bath 0.80; baths 1, 2, 3, the family WC compartment and the suite WC closet 0.70), GF 4 (the powder room's WC 0.70, serving door 1 0.90, the kitchen's yard door 0.90, the maid room 0.85); counted from work's door lists, service / maintenance doors left out as here
#let v11-exceptions = 2   // decisions V6.3: the guest WC (a 0.90 opening) and the maid bath (0.70)

// ================= E-03 · escape: casements, alarms, routes =================
#let R = (esc-area: 0.53, esc-area-grade: 0.465, esc-h: 0.61, esc-w: 0.508, sill-max: 1.118, sash-max: 1.2, frame: 0.05, door-w: 0.813)   // V11's figures (fire_escape.typ, read in the IRC text; the SBC wording not verified)
#let def = params.openings.window
#let WIN = params.openings.windows.map(w => { let v = w.at.split(" ").map(float); (floor: w.floor, a: (v.at(0), v.at(1)), b: (v.at(2), v.at(3)), sill: w.sill, head: w.head) })
#let same(p, q) = calc.abs(p.at(0) - q.at(0)) < 1e-6 and calc.abs(p.at(1) - q.at(1)) < 1e-6
#let win(floor, a, b) = { let hit = WIN.find(w => w.floor == floor and same(w.a, a) and same(w.b, b)); if hit != none { (..hit, listed: true) } else { (floor: floor, a: a, b: b, sill: def.sill, head: def.head, listed: false) } }
#let escape(w) = { let L = dist(w.a, w.b); let h = w.head - w.sill; let n = calc.ceil(L / R.sash-max - 1e-9); let cw = L / n - 2 * R.frame; let ch = h - 2 * R.frame; (width: L, height: h, sashes: n, clear-w: cw, clear-h: ch, area: cw * ch) }
#let maid-win = (floor: "GF", a: (14.3, 7.9), b: (14.3, 9.04), sill: 1.10, head: 2.10, listed: false)   // presentation.typ gf-windows / east_wing.typ "escape casement 1.14 × 1.00 (east)"; the sill +1.10 is V11's decision (params.yaml lists it for V11's position only)
#let strip-lane(y) = g1.built-lane(place((14.3 + 0.125, y))) + 2.0   // from the east face to the lane wall AS BUILT (g1_site.typ's reading B + the 2.0 m rule)
#let esc-rows = (fam.escape-windows.map(((n, a, b)) => (room: n, floor: "FF", w: win("FF", a, b))) + ((room: "Maid room", floor: "GF", w: maid-win),)).map(r => {
  let e = escape(r.w); let need = if r.floor == "GF" { R.esc-area-grade } else { R.esc-area }
  let ok = e.area >= need and e.clear-w >= R.esc-w and e.clear-h >= R.esc-h and r.w.sill <= R.sill-max
  let h-need = need / e.clear-w + 2 * R.frame   // the casement height that gives the net area at the drawn width
  let side = if calc.abs(r.w.a.at(0) - 14.3) < 1e-6 { [east: #f2(strip-lane((r.w.a.at(1) + r.w.b.at(1)) / 2)) m to the lane wall as built] } else if calc.abs(r.w.a.at(0)) < 1e-6 { [west: #f2(g1.I.west) m to the M line, the driveway beyond (V11: the same strip)] } else { [north: #f2(g1.deed(place(((r.w.a.at(0) + r.w.b.at(0)) / 2, -1.0 - 0.125)), g1.north-i)) m to the north deed line (the setback)] }
  (..r, e: e, ok: ok, h-need: calc.max(h-need, R.esc-h + 2 * R.frame), out: side) })
#let esc-pass = esc-rows.filter(r => r.ok).len()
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
// routes: polylines through the door centres (V11's method: from the room's DOOR; lengths for information, no limit applies inside a dwelling). "far" = + the straight line from the room's farthest corner to that door.
#let top = (0.76, 3.375)                                  // the upper (west) flight's top riser, CSV y 3.375
#let hall(y) = ((3.5, y), (3.5, 3.9875), (0.76, 3.9875), top)   // along the hall, onto the arrival strip (y 3.375–4.6), to the top riser
#let ng(x) = ((x, 7.2),) + hall(7.2)                      // west along the north gallery (its centre line y 7.2), through the opening x 4.25
#let eg(y) = ((9.6, y),) + ng(9.6)                        // north along the east gallery, through the opening on y 7.9
#let leg(y) = ((8.35, y),) + ng(8.35)                     // south down the gallery's leg
#let gf-foot = ((2.07, 3.375), (2.07, 3.9875), (3.5, 3.9875), (3.5, -1.0))   // the lower (east) flight's first riser → the start strip → the riwaq → the family entry
#let to-family-door = stair-walk + plen(gf-foot)
#let v11-ff = ("Suite bedroom": (15.9, 28.3), "Bedroom 1": (10.5, 23.0), "Kids' room": (4.2, 16.7), "Bedroom 2": (13.5, 26.0), "Bedroom 3": (17.6, 30.1))   // archive: output/fire_escape.pdf (to the stair · to the family door)
#let v11-gf = ("Maid room": 9.9, "Living (double height)": 18.1, "Men's majlis": 12.9)
#let routes-ff = (
  ("Hall (top of the stair)", hall(7.9), [from its south end → the arrival strip]),
  ("North gallery", ng(10.15), [from its east end → hall]),
  ("Bedroom 3", ((8.35, 4.3),) + leg(4.3), [the leg → north gallery → hall]),
  ("Bedroom 3 bath", ((8.95, 1.55), (8.35, 1.55), (8.35, 4.3)) + leg(4.3), [room 3 → as room 3]),
  ("Kids' room", ((7.75, 4.9),) + leg(4.9), [the leg → north gallery → hall]),
  ("Family WC", ((9.45, 4.3), (9.45, 4.9)) + leg(4.9), [basin area → the leg]),
  ("Family WC basin", ((8.95, 4.9),) + leg(4.9), [the leg]),
  ("Bedroom 1", ((10.15, 7.15),) + ng(9.6), [north gallery → hall]),
  ("Bedroom 1 bath", ((12.2, 5.55), (12.7, 5.55), (12.7, 7.15), (10.15, 7.15)) + ng(9.6), [room 1 → as room 1]),
  ("East gallery", eg(15.0), [from its south end → north gallery → hall]),
  ("Bedroom 2", ((10.15, 12.45),) + eg(12.45), [east gallery → north gallery → hall]),
  ("Family living", ((9.55, 15.0),) + eg(15.0), [east gallery → north gallery → hall]),
  ("Loggia (covered terrace)", ((8.95, 17.85), (9.6, 17.85)) + eg(15.0), [family living → east gallery …]),
  ("South court (open to the sky)", ((6.6, 19.25), (8.4, 17.85), (8.95, 17.85), (9.6, 17.85)) + eg(15.0), [loggia → family living …]),
  ("Gym", ((8.95, 19.95), (8.4, 19.95), (8.4, 17.85), (8.95, 17.85), (9.6, 17.85)) + eg(15.0), [south court → loggia → family living …]),
  ("Free room", ((4.25, 19.95), (4.8, 19.95), (4.8, 17.85), (8.95, 17.85), (9.6, 17.85)) + eg(15.0), [south court → loggia → family living … (or through the suite bedroom)]),
  ("Suite passage", hall(12.9), [from its south end → the suite door → hall]),
  ("Suite bedroom", ((3.65, 12.9),) + hall(12.9), [suite passage → hall]),
  ("Suite dressing", ((2.75, 11.65),) + hall(11.65), [suite passage → hall]),
  ("Suite bath", ((2.75, 8.85),) + hall(8.85), [suite passage → hall]),
)
#let free-via-suite = plen(((4.25, 19.95), (4.8, 19.95), (4.8, 17.85), (4.25, 17.85), (3.65, 12.9)) + hall(12.9))
#let X-fam = (3.5, -1.0); #let X-guest = (0, 22.2); #let X-serv = (11.45, 4.3)
#let via-passage = ((9.55, 7.2), (11.45, 7.2), X-serv)
#let routes-gf = (
  ("Women's majlis", ((4.25, 1.1), (3.5, 1.1), X-fam), [family entry]),
  ("Family lobby + riwaq", ((3.5, 18.0), X-fam), [family entry (from its south end)]),
  ("Stair", ((1.3875, 3.9), (2.07, 3.9875), (3.5, 3.9875), X-fam), [the start strip → riwaq → family entry]),
  ("Family powder room", ((2.75, 8.975), (3.5, 8.975), X-fam), [riwaq → family entry]),
  ("Office", ((0.65, 16.6), (0.625, 18.0), (0.75, 21.4), (0.75, 22.2), X-guest), [serving passage → guest entrance (family door → family entry: #f1(plen(((2.75, 11.25), (3.5, 11.25), X-fam))) m)]),
  ("Courtyard", ((8.95, 7.2), (11.45, 7.2), X-serv), [north liwan → service passage → outside door (glass door → riwaq → family entry: #f1(plen(((4.25, 9.8), (3.5, 9.8), X-fam))) m)]),
  ("Living (double height)", ((4.25, 13.8), (3.5, 13.8), X-fam), [the arch → riwaq → family entry]),
  ("Back liwan (indoor)", ((6.6, 16.65), (4.6, 13.8), (4.25, 13.8), (3.5, 13.8), X-fam), [living → riwaq → family entry]),
  ("Living (normal height) · dining", ((13.5, 15.0), (9.55, 7.9)) + via-passage, [kitchen → service passage → outside door (living → riwaq → family entry: #f1(plen(((8.95, 15.825), (4.25, 13.8), (3.5, 13.8), X-fam))) m)]),
  ("Kitchen", ((9.55, 7.9),) + via-passage, [service passage → outside door]),
  ("Service passage", ((8.95, 7.2), (11.45, 7.2), X-serv), [outside door (from the liwan opening)]),
  ("Laundry", ((10.775, 4.725), (11.45, 4.725), X-serv), [outside door]),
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
#let widths = fam.routes.map(((n, P, w)) => { let (x0, y0, x1, y1) = bb(P); let faces = if n.starts-with("North gallery") or n.starts-with("East gallery") { 0.225 } else { 0.2 }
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
  ("North gallery · south edge over the courtyard (y 7.9)", (4.25, 7.9), (8.95, 7.9), [an outside wall on the liwan's edge beam B2′ (upstand 0.50) with two windows (1.60 + 1.90)], [sills not in the files (params.yaml default 0.90)], "state"),
  ("East gallery · west wall over the courtyard and the void (x 8.95, y 7.9–15.0)", (8.95, 7.9), (8.95, 15.0), [an outside wall with three windows (1.50 + 2.00 + 1.50)], [sills not in the files (default 0.90)], "state"),
  ("Suite passage and suite bedroom · east wall over the courtyard and the void (x 4.25, y 7.9–16.65)", (4.25, 7.9), (4.25, 16.65), [an outside wall; the bedroom's window onto the void 2.70], [sill not in the files (default 0.90)], "state"),
  ("Family living · west wall over the void (x 8.95, y 15.0–16.65)", (8.95, 15.0), (8.95, 16.65), [an outside wall on B-M with one window 0.80], [sill not in the files (default 0.90)], "state"),
  ("Loggia · north edge onto the double-height void (y 16.65)", (4.5, 16.65), (8.7, 16.65), [glazed FOLDING DOORS 4.20 on the edge beam B3′ (upstand 0.50 or a thickened slab edge); a 3.60 m drop when they are open], [NO guard drawn or stated], "fail"),
  ("Loggia · south side onto the south court (y 19.25)", (4.5, 19.25), (8.7, 19.25), [open; the court is a roof terrace at the same level], [no drop], "level"),
  ("South court · south edge (y 24.25)", (4.25, 24.25), (8.95, 24.25), ["a parapet / railing" (presentation.typ ff-walls rail; ff_family.typ)], [not stated for the idea (sections.typ still draws V11's 1.10 m base)], "state"),
  ("Stair well at the first floor · the floor's edges on B16′ (y 1.675) and B17′ (x 1.49) onto the flights", (st.b17, b16-y), (2.75, b16-y), [walls round the well; inside it the slab over the lower flight's treads 1–6 ends on B16′ (a drop onto the lower flight) and on B17′ beside the upper flight; handrails both sides (structure.typ)], [the balustrade's height not stated (V11: 0.90 along the flight, decisions V8.2)], "state"),
)
#let guard-fails = guards.filter(g => g.at(5) == "fail")
#let guard-state = guards.filter(g => g.at(5) == "state")

// ================= the FAILs (reported, not fixed) and the register rows =================
#let fails = (
  ("E-05", "Door widths: by V11's rule (a 1.00 opening / 0.90 leaf = 0.85 clear) " + str(leaf-fails.len()) + " leafed doors are below 0.85 clear: every room door drawn 0.90 (0.80 leaf, 0.75 clear), the bath / WC doors drawn 0.70 (0.55 clear), the maid room's 0.80, the powder room's sliding 0.70 (0.60), the laundry's 0.55; plus two 0.80 openings without a leaf (0.80)",
   "re-draw the room doors as 1.00 openings (0.90 leaves): each has the wall length for it, no wall moves (room 3's fills its 1.00 entry passage; the suite bedroom's and serving door 1 sit flush to one jamb; the maid room's needs her wardrobe 0.05–0.10 south); the owner re-decides the 0.70 bath / WC doors: recorded exceptions as in V11 (it had two) or 0.80–0.90 leaves where the wall allows; the two 0.80 openings to 0.85–0.90"),
  ("E-03", "Smoke alarms: the maid room (a sleeping room) has no S mark on the ground floor (V11's design_gf.typ had 'S · maid room'); no S in the north gallery and the suite passage (V11: 'gallery N', 'suite lobby'); no extinguisher mark at the stair top on the first floor",
   "add the marks in design_gf.typ / design_ff.typ: S in the maid room, S in the north gallery (outside bedrooms 1 and 3), S in the suite passage, E at the stair top (marks only, no plan change)"),
  ("Guards", "The loggia's glazed folding doors (4.20 m) open onto the double-height void (a 3.60 m drop): no guard is drawn or stated",
   "state a fixed guard to +1.10 inside the opening (a glass balustrade or a guarding transom with laminated glass below, as V11's W1), or fixed lower panes to 1.10: a specification, no plan change"),
)
#let register-rows = (
  "E-01": (idea_result: "not redone (history): the same stair in the same kind of well; R-1 moved it north, R-2 mirrored it north–south, R-4b took the going to 0.30", verdict: "— (history only)"),
  "E-02": (idea_result: "S-1 (10 Dec 2026, frozen at R-4b): " + str(stair.risers) + " risers × " + f2(stair.r * 100) + " cm, going " + f2(stair.g) + ", 2R + G " + f2(2 * stair.r + stair.g) + ", flights " + f2(stair.width) + " clear, headroom 2.22 structural / 2.14 with the finish, the strip " + f2(stair.strip) + " and the landing " + f2(stair.landing) + "; code and every comfort target PASS", verdict: "PASS (code and every comfort target); winner: the idea (going 0.30 against 0.28)"),
  "E-03": (idea_result: "S-1: escape casements " + str(esc-pass) + " / " + str(esc-rows.len()) + " pass R310 by V11's method (bedrooms 1, 2, 3, the suite bedroom, the maid room; the heights are the params.yaml default 0.90 / 2.10: the idea's windows are not listed, to fix in the window schedule); the kids' room has no outside wall (a playroom, not a sleeping room); alarms: every first-floor bedroom has its S, the MAID ROOM has none, none in the north gallery and the suite passage, no E at the stair top; routes (door → the stair's top riser): the longest " + f1(ff-longest.len) + " m (" + ff-longest.name + "; " + f1(free-via-suite) + " through the suite bedroom), + " + f1(to-family-door) + " m down the stair to the family door; no limit applies inside a dwelling", verdict: "casements PASS (5 / 5 sleeping rooms) on the CONDITION that the kids' room is never a bedroom (no outside wall, no casement; V11's had one and V5.0 kept it as a fourth bedroom) · alarm marks FAIL (the maid room's S; marks to add); winner: V11 (its marks complete, its kids' room could sleep)"),
  "E-04": (idea_result: "S-1: the shaft unchanged, " + f2(lift-box.at(2) - lift-box.at(0)) + " × " + f2(lift-box.at(3) - lift-box.at(1)) + " on axes (a placeholder), beside the stair (y 4.7–6.9); one sliding door 1.00 on its east side on both floors (0.90 clear), a " + f2(lift-landing) + " m landing in front of it (the riwaq / the hall); to confirm with the supplier's civil drawing: the shaft's inner size, the pit, the headroom ≤ 3.40 / 3.70, the door's clear width", verdict: "CARRY OVER (open: the supplier's drawing); tie"),
  "E-05": (idea_result: "S-1: by V11's rule (1.00 opening / 0.90 leaf = 0.85 clear): GF " + str(n-doors("GF", "pass")) + " pass, " + str(n-doors("GF", "fail")) + " below, " + str(n-doors("GF", "v11x")) + " V11 exceptions (the guest WC, the maid bath); FF " + str(n-doors("FF", "pass")) + " pass, " + str(n-doors("FF", "fail")) + " below: the idea draws rooms 0.90 (0.75 clear) and baths / WCs 0.70 (0.55 clear); if the drawn 0.90 is read as the LEAF (a 1.00 opening) the room doors pass and " + str(fails-if-leaf.len()) + " stay below (the 0.70 baths / WCs, the maid room 0.80, the laundry, two 0.80 openings)", verdict: "FAIL (" + str(door-fails.len()) + " doors / openings below 0.85 clear; V11: 2 recorded exceptions, " + str(v11-drawn-below) + " below + the 2 when its final drawings are measured the same way); winner: V11"),
  "E-06": (idea_result: "S-1: every route ≥ 1.0 clear by the study's check (the narrowest " + f2(width-min) + ": the gallery's leg, the east gallery, room 3's entry passage, the service passage beside the maid suite; no spare); by the wall faces of the schedule the east gallery is " + f2(width-min-faces) + " (the 0.25 courtyard wall); " + str(widths-below-target) + " of " + str(widths.len()) + " routes are below R-07's 1.2 target", verdict: "PASS (≥ 1.0, no spare; below R-07's 1.2 as V11's family link); winner: V11 (its gallery 1.405)"),
  "E-07": (idea_result: "S-1: unchanged: the ground floor at ±0.00, the first floor +" + f2(sec.ff-level) + " by the lift (installed at construction), the south court a roof terrace at the loggia's level; thresholds ≤ 15 mm a specification; the family entrance's ramp to confirm with the survey", verdict: "CARRY OVER (met as V11); tie"),
)

// ================= tables (the presentation passes its own size) =================
#let study-table(size: 6pt) = tbl((auto, 1.25fr, 1fr, 1.55fr, auto, auto), ([Id], [Study / check · V11's criterion], [V11.0], [Idea (frozen at R-4b)], [PASS / FAIL], [Winner]), (
  ([E-01], [HISTORY ONLY · the stair flip (option B, V8.2)], [adopted], [the same stair: moved north (R-1), mirrored north–south (R-2), the going 0.30 (R-4b)], [—], [—]),
  ([E-02], [Stair geometry and headroom · SBC / IRC: width ≥ 0.9, rise ≤ 0.196, going ≥ 0.254, headroom ≥ 2.03; owner ≥ 2.10; R-4a's comfort targets], [22 × 0.164, going 0.28, 1.21 clear, headroom 2.14 with the finish (by 4 cm)], [#stair.risers × #f2(stair.r * 100) cm, going #f2(stair.g), 2R + G #f2(2 * stair.r + stair.g), flights #f2(stair.width) clear, headroom 2.22 / 2.14 with the finish, the strip #f2(stair.strip), the landing #f2(stair.landing)], [#verdict(stair-ok)], [idea (the going)]),
  ([E-03], [Fire safety at home level · R310: one escape casement per sleeping room ≥ 0.53 m² net (0.465 at grade), sill ≤ 1.12; R314: an alarm in every sleeping room, outside the sleeping areas, every storey; route lengths for information], [6 sleeping rooms, 6 pass; alarms complete; door → stair 4.2–17.6 m, → the family door 16.7–30.1 m], [casements #esc-pass / #esc-rows.len() pass (V11's method; the heights are the default 0.90 / 2.10, not listed for the idea's windows); the kids' room has no outside wall: a playroom only; alarms: every first-floor bedroom has its S, #(if alarm-missing.len() == 0 [the maid room too] else [*no S in: #alarm-missing.join(", ")*]), none in: #circ-no-S.map(n => n.split(" (").first()).join(", "), no E at the stair top (FF) · door → stair #f1(calc.min(..ff-route-rows.slice(2).map(r => r.len)))–#f1(ff-longest.len) m, + #f1(to-family-door) m to the family door], [casements #verdict(esc-pass == esc-rows.len()) (the kids' room never a bedroom) · alarms #verdict(alarm-missing.len() == 0)], [V11 (the marks; its kids' room had a casement)]),
  ([E-04], [CARRY OVER · the lift at construction, two stops · a supplier's civil drawing], [decided; the shaft 2.25 × 2.2 a placeholder: open], [the same shaft #f2(lift-box.at(2) - lift-box.at(0)) × #f2(lift-box.at(3) - lift-box.at(1)), beside the stair; a sliding door #f2(d-w(lift-door)) east on both floors (#f2(d-clear(lift-door)) clear), a #f2(lift-landing) m landing in front of it; the pit, the headroom ≤ 3.40 / 3.70 and the inner size: the supplier], [open (as V11)], [tie]),
  ([E-05], [Door widths · every bedroom and bathroom door a 1.00 opening / 0.90 leaf = ≥ 0.85 m clear (V6.3, R-07, ISO 21542)], [PASS with 2 recorded exceptions (the guest WC 0.90, the maid bath 0.70): the V6.3 record; V11's final drawings measured the same way: #v11-drawn-below below + the 2], [GF #n-doors("GF", "pass") pass · #n-doors("GF", "fail") below · #n-doors("GF", "v11x") V11 exceptions; FF #n-doors("FF", "pass") pass · #n-doors("FF", "fail") below: rooms drawn 0.90 (0.75 clear), baths / WCs 0.70 (0.55 clear); if the drawn 0.90 is the LEAF (a 1.00 opening) the room doors pass and #fails-if-leaf.len() stay below], [#verdict(door-fails.len() == 0) (#door-fails.len() below)], [V11]),
  ([E-06], [Corridors and routes · ≥ 1.0 m clear in the study; R-07 asks 1.2], [gallery 1.405 (1.235 at the columns), family link 1.0, riwaq ≈ 1.3, serving passage 1.2], [hall 1.30, north gallery 1.20, the leg 1.00, east gallery 1.00 (#f2(width-min-faces) by the schedule's wall faces), suite passage 1.30; riwaq 1.30, serving 1.20, guest 1.28, service 1.20 / 1.00], [#verdict(width-min >= route-rule - 1e-9) (≥ 1.0, no spare) · 1.2: #widths-below-target of #widths.len() below], [V11]),
  ([E-07], [CARRY OVER · step-free routes, thresholds ≤ 15 mm (R-08)], [met (the family entrance's ramp to confirm)], [unchanged: GF ±0.00, FF +#f2(sec.ff-level) by the lift, the court at the loggia's level; thresholds a specification], [#verdict(true) (as V11)], [tie]),
  ([Guards], [Guards at the voids and the gallery · V11: 1.10 m (W1's guarding transom +4.70, the court's 1.10 base); the stair balustrade 0.90], [every edge a wall, a guarded steel window or a 1.10 guard], [#guards.len() edges: walls with windows on 4, the court's "parapet / railing", the stair's walls and handrails: #guard-state.len() heights to state; *the loggia's folding doors onto the void: no guard*], [#verdict(guard-fails.len() == 0) (#guard-fails.len() edge) · #guard-state.len() to state], [V11]),
), size: size)

#let st-word(d) = { let s = d-status(d); if s == "pass" { text(fill: accent, weight: "bold")[PASS] } else if s == "fail" { text(fill: red, weight: "bold")[below] } else if s == "v11x" { text(fill: amber, weight: "bold")[V11 exc.] } else if s == "tbd" { text(fill: luma(110))[to fix] } else { text(fill: luma(110))[n/a] } }
#let door-rows(fl) = doors.filter(d => d.fl == fl).map(d => ([#d.name], [#f2(d-w(d))], [#if d.kind == "open" [none] else if d.kind == "glass" [glass] else [#d.kind]], [#if d.kind == "glass" [—] else [#f2(d-clear(d))]], [#st-word(d)]))
#let door-table(size: 5.6pt, floor: none) = {
  let head = ([Door / opening], [Drawn], [Leaf], [Clear], [≥ 0.85])
  if floor != none { tbl((1fr, auto, auto, auto, auto), head, door-rows(floor), size: size) }
  else { grid(columns: (1fr, 1fr), column-gutter: 6pt, [#text(size + 0.6pt, weight: "bold")[Ground floor] #v(-3pt) #tbl((1fr, auto, auto, auto, auto), head, door-rows("GF"), size: size)], [#text(size + 0.6pt, weight: "bold")[First floor] #v(-3pt) #tbl((1fr, auto, auto, auto, auto), head, door-rows("FF"), size: size)]) }
}
#let casement-table(size: 5.8pt) = tbl((auto, auto, auto, auto, auto, auto, 1fr), ([Sleeping room], [Window (CSV)], [W × H · sill], [Sashes], [Net clear], [R310], [Outside · the height needed]), esc-rows.map(r => (
  [#r.room (#r.floor)], [#f2(r.w.a.at(0)) #f2(r.w.a.at(1)) → #f2(r.w.b.at(0)) #f2(r.w.b.at(1))], [#f2(r.e.width) × #f2(r.e.height) · #f2(r.w.sill)#if not r.w.listed [ \*]], [#r.e.sashes × #f2(r.e.width / r.e.sashes)],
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
#let guard-table(size: 5.8pt) = tbl((1.2fr, 1.5fr, 1fr, auto), ([First-floor edge onto a void], [What the files say is there], [Height in the files], [V11's 1.10]), guards.map(g => (
  [#g.at(0)], [#g.at(3)], [#g.at(4)], [#if g.at(5) == "fail" { verdict(false) } else if g.at(5) == "level" [—] else { flag[to state] }])), size: size)
#let fail-table(size: 6pt) = tbl((auto, 1.2fr, 1.4fr), ([Row], [FAIL (reported, not fixed)], [The smallest fix (not applied)]), fails.map(((id, what, fix)) => ([*#id*], [#what], [#fix])), size: size)

// ================= the diagram: the two plans side by side (CSV frame, north up) =================
#let diagram(length: 0.5cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let dx = 17.2
  let q(p, o) = (p.at(0) + o, -p.at(1))
  let poly(P, o, ..a) = line(..P.map(p => q(p, o)), close: true, ..a)
  let seg(a, b, o, ..s) = line(q(a, o), q(b, o), ..s)
  let lab(p, o, body, size: 3.9pt, fill: ink, anchor: "center", angle: 0deg) = content(q(p, o), anchor: anchor, angle: angle, text(size, fill: fill, body))
  let short(n) = n.replace("Living (normal height) · dining", "Dining").split(" (").first()
  let at = ("Family lobby": (3.95, 12.0, 90deg), "Family powder": (1.4, 9.3, 0deg), "Kitchen": (10.4, 13.9, 0deg), "Hall": (3.95, 5.6, 90deg), "Suite passage": (3.95, 10.4, 90deg), "East gallery": (9.25, 13.9, 90deg), "North gallery": (6.3, 7.58, 0deg), "Bedroom 1": (12.4, 8.9, 0deg), "Bedroom 3": (5.5, 0.3, 0deg), "Kids": (6.0, 3.4, 0deg), "Bedroom 2": (12.2, 11.2, 0deg), "Suite bedroom": (2.1, 14.4, 0deg), "Free room": (2.1, 20.6, 0deg), "Gym": (11.6, 20.6, 0deg), "Loggia": (6.6, 18.6, 0deg), "Family living": (11.6, 16.6, 0deg), "Office": (1.0, 13.2, 90deg), "Service passage": (10.2, 6.85, 0deg), "Maid room": (13.1, 7.4, 0deg), "Foyer": (1.6, 23.6, 0deg))
  let room-lab(n, P, o) = { let (x0, y0, x1, y1) = bb(P); let k = at.keys().find(k => n.starts-with(k)); if n.contains("bath") { if (x1 - x0) * (y1 - y0) > 3.5 { lab(((x0 + x1) / 2, (y0 + y1) / 2), o, [bath]) } } else if k != none { let (x, y, a) = at.at(k); lab((x, y), o, short(n), angle: a) } else if (x1 - x0) * (y1 - y0) > 5.5 { lab(((x0 + x1) / 2, (y0 + y1) / 2), o, short(n), angle: if (y1 - y0) > 2.2 * (x1 - x0) { 90deg } else { 0deg }) } }
  // rooms
  for r in gf-rooms { poly(r.P, 0, fill: if r.name == "Courtyard" { rgb("#e4eedb") } else { rgb("#f6f3ec") }, stroke: 0.3pt + luma(150)) }
  for r in fam.fixed { poly(r.pts, dx, fill: luma(225), stroke: 0.3pt + luma(150)) }
  for (n, P) in fam.not-buildable { poly(P, dx, fill: white, stroke: (paint: luma(150), thickness: 0.3pt, dash: "dashed")); let (x0, y0, x1, y1) = bb(P); lab(((x0 + x1) / 2, (y0 + y1) / 2), dx, [#n.split(" ·").first() (void)], fill: luma(120)) }
  for r in fam.rooms { poly(r.pts, dx, fill: if r.col == "open" { rgb("#e4eedb") } else { rgb("#f6f3ec") }, stroke: 0.3pt + luma(150)) }
  for o in (0, dx) { poly(fam.zone, o, stroke: 1.1pt + ink) }
  // guards (first floor)
  for g in guards { seg(g.at(1), g.at(2), dx, stroke: (paint: if g.at(5) == "fail" { red } else if g.at(5) == "level" { luma(160) } else { blue }, thickness: if g.at(5) == "fail" { 2.6pt } else { 1.6pt }, dash: if g.at(5) == "level" { "dotted" } else { none })) }
  seg((st.b17, b16-y), (st.b17, 3.375), dx, stroke: 1.6pt + blue)
  lab((6.6, 16.2), dx, [NO GUARD at the folding doors], size: 4pt, fill: red)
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
  let (mx0, my0, mx1, my1) = bb(G("Maid room").P); circle(q(((mx0 + mx1) / 2, (my0 + my1) / 2 + 0.6), 0), radius: 0.24, stroke: (paint: red, thickness: 0.8pt, dash: "dashed")); lab(((mx0 + mx1) / 2, (my0 + my1) / 2 + 1.1), 0, [no S], size: 4pt, fill: red)
  for r in gf-rooms { room-lab(r.name, r.P, 0) }
  for r in fam.rooms { room-lab(r.name, r.pts, dx) }
  // titles, scale
  lab((7.15, -2.1), 0, [*GROUND FLOOR* · exits, routes, doors], size: 5.5pt); lab((7.15, -2.1), dx, [*FIRST FLOOR* · routes to the stair, casements, guards], size: 5.5pt)
  line(q((0, 25.2), 0), q((5, 25.2), 0), stroke: 1pt + ink); lab((5.3, 25.2), 0, [5 m], size: 4.5pt, anchor: "west")
  lab((-1.0, 26.6), 0, [doors: #text(fill: accent)[■ ≥ 0.85 clear] · #text(fill: red)[■ below] · #text(fill: amber)[■ V11's exception] · #text(fill: luma(120))[■ maintenance / to fix] · thin = an opening without a leaf], size: 4.4pt, anchor: "west")
  lab((-1.0, 27.3), 0, [#text(fill: red)[– – → escape route through the door centres] · #text(fill: rgb("#2f7a3f"))[▬ escape casement with its net clear area] · #text(fill: accent)[● exit / the stair's top riser]], size: 4.4pt, anchor: "west")
  lab((-1.0, 28.0), 0, [#text(fill: blue)[● S smoke alarm · ○ the other safety marks · ▬ an edge onto a void: the guard's height to state] · #text(fill: red)[▬ no guard · ◌ no alarm mark]], size: 4.4pt, anchor: "west")
})

// ================= PAGE (the study's own sheets) =================
#set page(paper: "a3", flipped: true, margin: 9mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 7pt)
#let H(t) = text(8.5pt, weight: "bold", fill: accent, t)
#text(15pt, weight: "bold", fill: accent)[Group 3 · stair / lift / escape · V11.0 against the idea (S-1, 10 Dec 2026, frozen at R-4b)]
#h(8pt) #text(7.5pt, fill: gray)[Taif / Palm House · branch idea-ne-corner · CHECK and REPORT only, no design change · the same criteria and thresholds as V11 (data/study_register.csv E-01 … E-07; the archived studies/fire_escape.typ; decisions V6.3; R-07) · CSV frame, wall centre lines · \* = the window is not listed in 3d/params.yaml: the default sill 0.90 / head 2.10 (V11's method), to fix in the window schedule]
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
    #H[Study by study (the group-3 rows of the register + the guards)] #v(-2pt)
    #study-table(size: 5.8pt)
    #v(1pt)
    #H[The FAILs and the smallest fix (not applied)] #v(-2pt)
    #fail-table(size: 5.8pt)
    #v(1pt)
    #H[Escape casements (E-03 · R310, V11's method: one side-hung sash ≤ 1.2 m, a 50 mm frame all round)] #v(-2pt)
    #casement-table(size: 5.6pt)
  ],
)
#pagebreak()
#text(13pt, weight: "bold", fill: accent)[Group 3 · every door (E-05) and every room's way out (E-03)]
#h(8pt) #text(7.5pt, fill: gray)[the door rule: the drawn length is the wall opening; a frame of 0.05 each side gives the leaf, the open leaf takes 0.05 (1.00 → 0.90 leaf → 0.85 clear; 0.90 → 0.75; 0.70 → 0.55); a sliding leaf: the opening less the frames; no leaf: the drawn width · the routes: polylines through the door centres, from the room's door (V11's method); "far corner" adds the straight line from the room's farthest corner to that door; lengths for information: no limit applies inside a dwelling]
#v(3pt)
#grid(columns: (1.15fr, 1fr), column-gutter: 10pt,
  [
    #H[Every door and opening against ≥ 0.85 m clear · GF #n-doors("GF", "pass") pass / #n-doors("GF", "fail") below / #n-doors("GF", "v11x") V11 exceptions · FF #n-doors("FF", "pass") pass / #n-doors("FF", "fail") below] #v(-2pt)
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
    #text(6.2pt)[*Exits:* the family entry 1.00 (0.85 clear ≥ 0.813, the dwelling's egress door), the guest entrance 1.40 in two leaves, the outside door on the step wall 0.90 (0.75 clear: a second way out, below the egress figure, which the code asks of one door only). Thumb-turns on all three: a hardware specification (as V11). *Alarms (the marks of design\_gf.typ / design\_ff.typ):* first-floor bedrooms with their S: #alarm-rows.filter(r => r.at(1) == "FF" and r.at(2)).len() of #sleeping-ff.len() · the maid room: #(if gf-has-S("Maid room") [S] else [#text(fill: red, weight: "bold")[no S]]) · first-floor circulation without an S: #(if circ-no-S.len() == 0 [none] else [#text(fill: red)[#circ-no-S.map(n => n.split(" (").first()).join(", ")]]) · an extinguisher mark at the stair top (FF): #(if ff-has-E [yes] else [#text(fill: red)[none]]).]
  ],
)
