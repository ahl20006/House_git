// g6_rooms.typ · Taif / Palm House · V11-idea · GROUP 6 · ROOMS (S-3, 23 Dec 2026, branch idea-ne-corner, on the tag idea-frozen-6) · STUDY ONLY: no design change.
// The group-6 rows of data/study_register.csv on the idea, with V11's own criteria: REDO R-01 (the two-children test, tools/bedroom_test.py), R-02 (the first-floor study's checks),
// R-03 (the ground-floor block studies against the CSV), R-04 (the maid room), R-09 (the schedules), R-10 (the requirements), R-11 (codes and practice), R-13 (the decisions),
// R-14 (tools/check_idea.py), R-15 (the kitchen); RE-COMPARE R-05 (bedroom 1's bath), R-07 (the south court); CARRY OVER R-08; R-06 history only. R-12 is studied apart
// (docs/review/review_idea.typ) and the six N3A rows are final: neither is in this file.
// The idea's numbers are READ at compile time from data/rooms_gf.csv, data/rooms_ff.csv, data/windows_idea.csv (heights ASSUMED by window type, as V11's schedule),
// data/decisions.csv, studies/ff_family.typ, studies/east_wing.typ, studies/guest_wing.typ and design_gf.typ. V11's results are typed once from the branch `work`
// (data/rooms_gf.csv, data/rooms_ff.csv, studies/east_wing.typ; read 23 Dec 2026), from the archive (studies/bedroom1_bath.typ, south_wing.typ, gf_shower.typ) and from the register;
// V11's requirement and code statuses are IMPORTED from docs/review/vv_review_v8_3.typ (nothing retyped). The tools' results are typed from their runs of 23 Dec 2026.
// Saudi Building Code: only references already verified in this repository are used (studies/g3_escape.typ, g4_services.typ, g5_environment.typ: the inspectors' guide to
// SBC 1101 / 1102 and MoMRAH's requirements); everything else is marked "to verify". No clause number is invented.
// EXPORTS for the presentation and the register: study-table(size:), fail-table(size:), score-table(size:), req-table(size:), dec-table(size:), hab-table(size:), code-table(size:),
// sched-table(size:), bt-table(size:), r02-table(size:), ar-summary, winners, fails, fail-ids, score, score-line, v11-fixes, register-rows (also as <register-rows> metadata).
#import "../design_gf.typ": outline-csv-gf-floor
#import "ff_family.typ" as fam
#import "east_wing.typ" as ew
#import "guest_wing.typ" as gw
#import "../docs/review/vv_review_v8_3.typ": R as v11-R, C as v11-C

// ---------- small helpers (as studies/g4_services.typ) ----------
#let accent = rgb("#2f6b4f"); #let red = rgb("#b5452f"); #let amber = rgb("#c25b00"); #let blue = rgb("#1f4e79"); #let ink = rgb("#3d4a45")
#let f2(v) = { let r = calc.round(v, digits: 2); let s = str(r); if not s.contains(".") { s + ".00" } else if s.split(".").at(1).len() == 1 { s + "0" } else { s } }
#let f1(v) = { let s = str(calc.round(v, digits: 1)); if s.contains(".") { s } else { s + ".0" } }
#let f0(v) = str(int(calc.round(v)))
#let pc(v) = f1(v * 100) + " %"
#let f3(v) = { let s = str(calc.round(v, digits: 3)); if s.contains(".") { if s.split(".").at(1).len() == 1 { s + "0" } else { s } } else { s + ".00" } }      // 2.325 stays 2.325
#let vd(s) = text(fill: if s.starts-with("PASS") { accent } else if s.starts-with("FAIL") { red } else if s.starts-with("CHECK") { amber } else { ink }, weight: "bold", s)
#let tbl(cols, head, rows, size: 6.5pt) = table(columns: cols, inset: 2.4pt, stroke: 0.3pt + luma(180), fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f3f1ea") },
  ..head.map(c => text(size + 0.3pt, weight: "bold", fill: accent, c)), ..rows.map(r => r.map(c => text(size, c))).flatten())
#let H(t) = text(9pt, weight: "bold", fill: accent, t)
#let dist(a, b) = calc.sqrt(calc.pow(b.at(0) - a.at(0), 2) + calc.pow(b.at(1) - a.at(1), 2))
#let signed(P) = range(P.len()).map(i => { let a = P.at(i); let b = P.at(calc.rem(i + 1, P.len())); a.at(0) * b.at(1) - b.at(0) * a.at(1) }).sum() / 2
#let area(P) = calc.abs(signed(P))
#let bb(P) = (calc.min(..P.map(p => p.at(0))), calc.min(..P.map(p => p.at(1))), calc.max(..P.map(p => p.at(0))), calc.max(..P.map(p => p.at(1))))
#let ov(a, b) = calc.max(0, calc.min(a.at(2), b.at(2)) - calc.max(a.at(0), b.at(0))) * calc.max(0, calc.min(a.at(3), b.at(3)) - calc.max(a.at(1), b.at(1)))
#let on-seg(p, a, b) = calc.abs(dist(a, p) + dist(p, b) - dist(a, b)) < 1e-6
#let parse-pts(s) = s.split(";").map(t => t.trim()).filter(t => t != "").map(t => { let v = t.split(" ").filter(u => u != ""); (float(v.at(0)), float(v.at(1))) })
#let same-poly(P, Q) = P.len() == Q.len() and P.all(p => Q.any(q => dist(p, q) <= 0.002))

// ---------- the idea's rooms, READ from the two CSVs; clear area = inside the wall faces ----------
// half a wall along every edge: 0.125 on the outline and on the first floor's lines onto the courtyard, the void and the south court (studies/ff_family.typ outer-edges), 0.10 elsewhere;
// exact for these right-angled rooms (the corner squares added back at convex corners, taken off at re-entrant ones)
#let OUT = outline-csv-gf-floor
#let outline-edges = range(OUT.len()).map(i => (OUT.at(i), OUT.at(calc.rem(i + 1, OUT.len()))))
#let half(a, b, edges) = if edges.any(((c, d)) => on-seg(a, c, d) and on-seg(b, c, d)) { 0.125 } else { 0.10 }
#let clear(P, edges) = {
  let n = P.len(); let s = signed(P)
  let h = range(n).map(i => half(P.at(i), P.at(calc.rem(i + 1, n)), edges))
  let A = calc.abs(s) - range(n).map(i => dist(P.at(i), P.at(calc.rem(i + 1, n))) * h.at(i)).sum()
  for i in range(n) {
    let a = P.at(calc.rem(i + n - 1, n)); let b = P.at(i); let c = P.at(calc.rem(i + 1, n))
    let cr = (b.at(0) - a.at(0)) * (c.at(1) - b.at(1)) - (b.at(1) - a.at(1)) * (c.at(0) - b.at(0))
    A += h.at(calc.rem(i + n - 1, n)) * h.at(i) * (if (cr > 0) == (s > 0) { 1 } else { -1 })
  }
  A
}
#let read(path, edges) = csv(path, row-type: dictionary).filter(r => r.name != "" and not r.name.starts-with("#")).map(r => {
  let P = if r.pts.trim() != "" { parse-pts(r.pts) } else {
    let x = float(r.x); let y = float(r.y); let w = float(r.w); let d = float(r.d)
    ((x - w / 2, y - d / 2), (x + w / 2, y - d / 2), (x + w / 2, y + d / 2), (x - w / 2, y + d / 2)) }
  (name: r.name, colour: r.colour, P: P, area: area(P), clear: clear(P, edges), bb: bb(P)) })
#let GF = read("../data/rooms_gf.csv", outline-edges)
#let FF = read("../data/rooms_ff.csv", fam.outer-edges)
#let room(L, n) = { let e = L.find(r => r.name == n); if e != none { e } else { L.find(r => r.name.starts-with(n)) } }
#let wd(r) = (r.bb.at(2) - r.bb.at(0), r.bb.at(3) - r.bb.at(1))
#let wins = csv("../data/windows_idea.csv", row-type: dictionary)
#let glass-of(fl, names) = wins.filter(w => w.floor == fl and w.room in names and not w.type.starts-with("internal")).map(w => float(w.glass_m2)).sum(default: 0)
#let open-of(fl, names) = wins.filter(w => w.floor == fl and w.room in names and not w.type.starts-with("internal")).map(w => float(w.open_m2)).sum(default: 0)
#let borrowed-of(fl, names) = wins.filter(w => w.floor == fl and w.room in names and w.type.starts-with("internal")).map(w => float(w.glass_m2)).sum(default: 0)

// ---------- V11.0, typed once (branch `work`, read 23 Dec 2026; the register's v11_result where it says so) ----------
#let v11 = (
  gf: 280.6, ff: 223.51, suite: 52.89,                                   // register R-09 = work's CSVs: 307.79 − the courtyard 27.19; 248.81 − the suite court 25.30
  bed: (b1: 18.76, b2: 19.13, b3: 19.41, kids: 14.10, b1-bath: 4.35, b2-bath: 2.94, b3-bath: 3.01),   // work: data/rooms_ff.csv, on axes
  rooms: (kitchen: 28.35, dining-living: 56.64, majlis: 50.16, women: 30.55, maid: 10.93, maid-bath: 3.05, laundry: 7.85, court: 27.19, suite-court: 25.30, gym: 16.61, office: 15.73, fam-living: 16.45),   // work: on axes; living 29.38 + dining 27.26
  maid-clear: (2.13, 4.48),                                              // work: studies/east_wing.typ line 24 "2.325 × 4.7 on axes = 2.13 × 4.48 clear"
  test: "bedroom 3 (14.97 m² clear) and bedroom 2 (12.84) PASS; bedroom 1 13.83 (register)",
  runs-apart: 2.94,                                                      // register R-15
  req: (met: 24, partly: 9, not-met: 1, nv: 3),                          // register R-10's v11_result; the review's § 1 table is imported below and counted again (the count used)
  footprint: 318.77, envelope: 667.87,                                   // docs/review/vv_review_v8_3.typ § 2 (the MOMAH row)
  decisions: 71,                                                         // data rows of work's data/decisions.csv (the register says 72: with the header line)
)

// ================= R-01 · the two-children test (tools/bedroom_test.py, run 23 Dec 2026: 4000 and 40000 trials, seed 6) =================
// typed from the tool's output; the clear areas beside them are computed here and agree with the tool's (19.57 / 20.36 / 20.45 / 13.20)
#let bt = (
  ("Bedroom 1", "PASS", 13.09, "also with the bath door's strip kept free"),
  ("Bedroom 2", "PASS", 13.88, "no inner door"),
  ("Bedroom 3", "PASS", 13.97, "also with the bath door's strip kept free"),
  ("Kids' room", "FAIL", 6.72, "the best layout of 40 000 trials still lacks 0.75 m in front of one desk"),
)
#let bt-clear = bt.map(b => room(FF, b.at(0)).clear)
#let bt-pass = bt.filter(b => b.at(1) == "PASS").len()

// ================= R-02 · the first-floor study's own checks (studies/ff_family.typ `issues`, evaluated here) =================
#let has(s) = fam.issues.filter(i => i.contains(s)).len()
#let r02 = (
  ([every room inside the buildable zone (studies/ff\_buildable.typ)], has("leaves the buildable zone")),
  ([no two rooms overlap], fam.issues.filter(i => i.contains(" overlaps ") and not i.starts-with("furniture")).len()),
  ([no unassigned area in the zone], has("unassigned area")),
  ([every piece of furniture inside a room], has("not in a room")),
  ([no two pieces of furniture overlap], fam.issues.filter(i => i.contains(" overlaps ") and i.starts-with("furniture")).len()),
  ([no furniture in a walking route], has("in the route")),
  ([every door swing clear of the furniture], has("swing hits")),
  ([every room has a door], has("has no door")),
  ([every door reached from circulation (or from the room it names)], has("not reached from")),
  ([every route ≥ 1.0 m clear (#fam.routes.len() routes)], has("under 1.0 m clear")),
)
#let r02-ok = fam.issues.len() == 0

// ================= R-03 · the ground-floor block studies against data/rooms_gf.csv (evaluated here; tools/check_idea.py does the same) =================
#let ew-shift = (8.95, 0.0); #let gw-shift = (0.0, 10.4)
#let ew-rooms = ew.poly-rooms.filter(((n, P, c)) => GF.any(r => r.name == n))
#let ew-not-rooms = ew.poly-rooms.filter(((n, P, c)) => not GF.any(r => r.name == n)).map(((n, P, c)) => n)
#let ew-equal = ew-rooms.filter(((n, P, c)) => same-poly(P.map(p => (p.at(0) + ew-shift.at(0), p.at(1) + ew-shift.at(1))), GF.find(r => r.name == n).P)).len()
#let rect-of(x, y, w, d, s) = ((x - w / 2 + s.at(0), y - d / 2 + s.at(1)), (x + w / 2 + s.at(0), y - d / 2 + s.at(1)), (x + w / 2 + s.at(0), y + d / 2 + s.at(1)), (x - w / 2 + s.at(0), y + d / 2 + s.at(1)))
#let gw-equal = gw.rooms-data.filter(((n, x, y, w, d, c)) => {
  let r = GF.find(r => r.name == n)
  let ann = gw.annexes.filter(a => a.at(0).starts-with(n))
  if r == none { false } else if ann.len() == 0 { same-poly(rect-of(x, y, w, d, gw-shift), r.P) } else { calc.abs(w * d + ann.map(a => a.at(3) * a.at(4)).sum() - r.area) < 0.005 }
}).len()
#let r03-ok = ew.issues.len() == 0 and gw.issues.len() == 0 and calc.abs(ew.leftover) < 0.01 and calc.abs(gw.free) < 0.01 and ew-equal == ew-rooms.len() and gw-equal == gw.rooms-data.len()

// ================= R-04 · the maid room (MOMAH as reported: ≥ 6.5 m² clear and ≥ 2.10 m wide; own bath; a private route) =================
#let maid = room(GF, "Maid room"); #let maid-bath = room(GF, "Maid bath")
#let maid-w = wd(maid).at(0) - 0.125 - 0.10            // the east wall is the outline (0.25), her west wall a 0.20 partition
#let maid-d = wd(maid).at(1) - 0.10 - 0.10
#let maid-ok = maid.clear >= 6.5 - 1e-9 and maid-w >= 2.10 - 1e-9
#let maid-door = ew.doors.find(d => repr(d.at(2)).contains("maid room"))
#let maid-bath-door = ew.doors.find(d => repr(d.at(2)).contains("bath 0.70"))
#let out-door = ew.doors.find(d => repr(d.at(2)).contains("only outside door"))

// ================= R-05 · bedroom 1's bath against V11's acceptance criteria (archive: studies/bedroom1_bath.typ, the B4 table on its page 3) =================
#let b1 = room(FF, "Bedroom 1"); #let b1-bath = room(FF, "Bedroom 1 bath"); #let b2 = room(FF, "Bedroom 2"); #let b3-bath = room(FF, "Bedroom 3 bath")
#let under(n) = ov(b1-bath.bb, room(GF, n).bb)                       // the part of the bath over a ground-floor room (rectangles)
#let b1-over = (laundry: under("Laundry"), maid: under("Maid room"), maid-bath: under("Maid bath"))
#let b1-over-rest = b1-bath.area - b1-over.laundry - b1-over.maid - b1-over.maid-bath      // the service passage and the malqaf chamber (not rectangles in the CSV)
#let b1-main = (9.65, 6.5, 14.3, 10.2)                                // bedroom 1's main rectangle (its CSV polygon less the arm x 12.2–14.3 × y 4.3–6.5)
#let b1-main-clear = (b1-main.at(2) - b1-main.at(0) - 0.10 - 0.125, b1-main.at(3) - b1-main.at(1) - 0.10 - 0.10)
#let b1-door = fam.doors.find(d => d.room == "Bedroom 1"); #let b1-bath-door = fam.doors.find(d => d.room == "Bedroom 1 bath")
#let b1-esc = wins.find(w => w.room == "Bedroom 1" and w.escape == "yes")
#let showers-ff = fam.furniture.filter(f => repr(f.at(4)).contains("shower")).len()

// ================= R-07 · the south court against V11's suite court =================
#let court = room(FF, "South court"); #let loggia = room(FF, "Loggia")
#let court-clear = (wd(court).at(0) - 0.25, wd(court).at(1) - 0.25)
#let fold = fam.doors.find(d => repr(d.label).contains("folding"))
#let fold-w = dist(fold.a, fold.b)

// ================= R-09 · the schedules =================
#let gf-axes = GF.filter(r => r.colour != "court").map(r => r.area).sum()
#let ff-axes = FF.filter(r => r.colour != "void").map(r => r.area).sum()
#let ff-indoor = FF.filter(r => r.colour not in ("void", "open")).map(r => r.area).sum()
#let gf-clear = GF.filter(r => r.colour != "court").map(r => r.clear).sum()
#let ff-clear = FF.filter(r => r.colour not in ("void", "open")).map(r => r.clear).sum()
#let suite = FF.filter(r => r.name.starts-with("Suite ")).map(r => r.area).sum()
#let living-names = ("Living (double height)", "Back liwan (indoor)", "Living (normal height) · dining")
#let living-axes = GF.filter(r => r.name in living-names).map(r => r.area).sum()
#let living-clear = GF.filter(r => r.name in living-names).map(r => r.clear).sum()
#let dining = room(GF, "Living (normal height)")
#let dining-open = 1.65 - 0.20                                         // the opening dining ↔ living on x 8.95, y 15.0–16.65 (presentation.typ gf-doors; design_gf.typ: ≈ 1.45 clear)
#let sched = (
  ([Ground floor, the rooms on axes (without the courtyard)], gf-axes, v11.gf),
  ([First floor on axes (without the open court; the loggia #f2(loggia.area) counted)], ff-axes, v11.ff),
  ([The owner's suite (passage, bath, dressing, bedroom)], suite, v11.suite),
  ([Bedroom 1 (its bath: #f2(b1-bath.area)\; V11 #f2(v11.bed.b1-bath))], b1.area, v11.bed.b1), ([Bedroom 2 (the idea: no bath; V11: an en-suite #f2(v11.bed.b2-bath))], b2.area, v11.bed.b2),
  ([Bedroom 3 (its bath: #f2(b3-bath.area)\; V11 #f2(v11.bed.b3-bath))], room(FF, "Bedroom 3").area, v11.bed.b3), ([Kids' room], room(FF, "Kids' room").area, v11.bed.kids),
  ([Family living (first floor)], room(FF, "Family living").area, v11.rooms.fam-living), ([Gym], room(FF, "Gym").area, v11.rooms.gym),
  ([Living + dining (the idea: the double height, the back liwan and the dining)], living-axes, v11.rooms.dining-living),
  ([Kitchen], room(GF, "Kitchen").area, v11.rooms.kitchen), ([Men's majlis], room(GF, "Men's majlis").area, v11.rooms.majlis), ([Women's majlis], room(GF, "Women's majlis").area, v11.rooms.women),
  ([Office (the idea: ground floor; V11: first floor)], room(GF, "Office").area, v11.rooms.office), ([Maid room], maid.area, v11.rooms.maid), ([Laundry], room(GF, "Laundry").area, v11.rooms.laundry),
  ([Courtyard floor (the idea: with the north liwan)], room(GF, "Courtyard").area, v11.rooms.court), ([Open court on the first floor (the south court · V11's suite court)], court.area, v11.rooms.suite-court),
)

// ================= R-15 · the kitchen as drawn (studies/east_wing.typ fixtures, doors, windows; local + (8.95, 0)) =================
#let kfix = ew.fixtures.filter(f => f.at(1) >= 7.9 - 1e-6 and f.at(3) <= 15.0 + 1e-6 and not (f.at(0) >= 3.025 - 1e-6 and f.at(3) <= 9.3 + 1e-6))   // inside the kitchen's L
#let k-west = kfix.filter(f => f.at(2) <= 0.75)
#let k-east = kfix.filter(f => f.at(0) >= 4.6)
#let k-south = kfix.find(f => repr(f.at(4)).contains("south run"))
#let k-sink = kfix.find(f => repr(f.at(4)).contains("d/w"))
#let k-hob = kfix.find(f => repr(f.at(4)).contains("hob"))
#let k-fridge = kfix.find(f => repr(f.at(4)).contains("fridge"))
#let k-tall = kfix.filter(f => repr(f.at(4)).contains("fridge") or repr(f.at(4)).contains("tall"))
#let run-len(L) = calc.max(..L.map(f => f.at(3))) - calc.min(..L.map(f => f.at(1)))
#let k-gap = calc.min(..k-east.map(f => f.at(0))) - calc.max(..k-west.map(f => f.at(2)))
#let k-free = kfix.filter(f => f.at(0) > 0.75 + 0.5 and f.at(2) < 4.6 - 0.5 and f.at(1) > 9.3 + 1.0 and f.at(3) < 14.3 - 0.5).len()      // a piece standing free in the middle = an island
#let sink-win = ew.windows.find(w => repr(w.at(2)).contains("sink window"))
#let sink-under = calc.min(k-sink.at(3), sink-win.at(1).at(1)) - calc.max(k-sink.at(1), sink-win.at(0).at(1))      // the length of the window over the sink unit
#let k-door = ew.doors.find(d => repr(d.at(2)).contains("→ kitchen")); #let k-dining = ew.doors.find(d => repr(d.at(2)).contains("dining"))
#let k-door-w = dist(k-door.at(0), k-door.at(1)); #let k-dining-w = dist(k-dining.at(0), k-dining.at(1))
#let k-door-gap = k-sink.at(1) - (k-door.at(0).at(1) + k-door-w)                      // the sink's north end from the door's swing square (its full opening width)
#let k-dining-gap-e = (k-dining.at(0).at(1) - k-dining-w) - calc.max(..k-east.map(f => f.at(3)))      // the east run's south end from the dining door's swing square
#let k-dining-gap-s = calc.min(k-dining.at(0).at(0), k-dining.at(1).at(0)) - k-south.at(2)             // the south run's east end from it
#let ctr(f) = ((f.at(0) + f.at(2)) / 2, (f.at(1) + f.at(3)) / 2)
#let tri = (dist(ctr(k-sink), ctr(k-hob)), dist(ctr(k-hob), ctr(k-fridge)), dist(ctr(k-fridge), ctr(k-sink)))
#let out-door-mid = ((out-door.at(0).at(0) + out-door.at(1).at(0)) / 2, out-door.at(0).at(1))
#let k-door-mid = ((k-door.at(0).at(0) + k-door.at(1).at(0)) / 2, k-door.at(0).at(1))
#let k-to-out = calc.abs(out-door-mid.at(0) - k-door-mid.at(0)) + calc.abs(out-door-mid.at(1) - k-door-mid.at(1))     // door to door through the passage, on its two legs
#let k-tall-run = k-tall.map(f => f.at(2) - f.at(0)).sum()

// ================= R-11 · light and ventilation per habitable room (data/windows_idea.csv; the floor = the clear area) =================
#let hab = (
  ("GF", [Women's majlis], ("Women's majlis",), [two of its four panes face the covered north liwan]),
  ("GF", [Living: the double height + the back liwan + the dining (one space through the #f2(dining-open) m opening)], living-names, [the dining has no window of its own; R-15: + W-F28 … W-F30]),
  ("GF", [Men's majlis], ("Men's majlis",), [R-11 (owner): the high south window 4.00 m long (x 4.60–8.60; was 2.60 m), in the bay between the columns C20 and C29]),
  ("GF", [Office], ("Office",), []),
  ("GF", [Kitchen], ("Kitchen",), []),
  ("GF", [Maid room], ("Maid room",), []),
  ("FF", [Bedroom 1], ("Bedroom 1",), []),
  ("FF", [Bedroom 2], ("Bedroom 2",), []),
  ("FF", [Bedroom 3], ("Bedroom 3",), []),
  ("FF", [Suite bedroom], ("Suite bedroom",), [#f2(float(wins.find(w => w.id == "W-F11").glass_m2)) m² of it onto the void]),
  ("FF", [Family living], ("Family living",), []),
  ("FF", [Free room], ("Free room",), [R-14: W-F25 2.00 m]),
  ("FF", [Gym], ("Gym",), []),
  ("FF", [Kids' room], ("Kids' room",), [R-11 (owner): an OPENABLE ROOF LIGHT 1.20 × 1.20 m (W-R01) in the roof above it; no outside wall (its gallery panel is borrowed light, not counted)]),
)
#let hab-rows = hab.map(((fl, label, names, note)) => {
  let L = if fl == "GF" { GF } else { FF }
  let A = L.filter(r => r.name in names).map(r => r.clear).sum()
  let tall = if names == living-names { ("Living (double height)",) } else { () }   // R-15 (29 Dec 2026, owner): the three tall windows above the living's glazed doors are listed at first-floor level (W-F28 … W-F30) and light the ground-floor living
  let g = glass-of(fl, names) + glass-of("FF", tall); let o = open-of(fl, names) + open-of("FF", tall); let b = borrowed-of(fl, names)
  (fl: fl, label: label, names: names, note: note, A: A, g: g, o: o, b: b, ok: g / A >= 0.08 - 1e-9 and o / A >= 0.04 - 1e-9)
})
#let hab-fail = hab-rows.filter(r => not r.ok)
#let majlis-l = hab-rows.find(r => r.names == ("Men's majlis",))
#let kids-l = hab-rows.find(r => r.names == ("Kids' room",)); #let suite-l = hab-rows.find(r => r.names == ("Suite bedroom",)); #let free-l = hab-rows.find(r => r.names == ("Free room",))   // R-12: the suite bedroom re-checked after W-F13 moved clear of the column C5
#let majlis-win = wins.find(w => w.room == "Men's majlis")
#let majlis-need = calc.max(0.08 * majlis-l.A / float(majlis-win.height), 0.04 * majlis-l.A / (float(majlis-win.height) * float(majlis-win.openable))) - float(majlis-win.width)   // more width of the same window
#let kids-panel = wins.find(w => w.room == "Kids' room")
#let kids-open-need = calc.max(2.3, 0.10 * kids-l.A)                  // a permanently open common opening: ≥ 10 % of the floor and ≥ 2.3 m² (g5_environment.typ, sbc.light)
#let dining-open-need = calc.max(2.3, 0.10 * dining.clear)
#let min-hab = calc.min(..hab-rows.map(r => r.names.map(n => (GF + FF).find(q => q.name == n).clear)).flatten())
#let footprint = area(OUT) + range(OUT.len()).map(i => dist(OUT.at(i), OUT.at(calc.rem(i + 1, OUT.len()))) * 0.125).sum() + 4 * 0.125 * 0.125      // the outline on the outer faces (5 convex corners, 1 re-entrant)
#let ratio = footprint / v11.envelope

// ================= R-10 · the requirements on the idea (docs/REQUIREMENTS.md; V11's status imported from the review's § 1) =================
#let st(s) = text(weight: "bold", fill: if s == "met" { accent } else if s == "partly" { amber } else if s == "not met" { red } else { ink }, s)
#let nv = "not verifiable"
// (id, the idea's status, where it is met in the idea / the evidence)
#let req = (
  ("R-01", "met", [the suite + bedrooms 1, 2, 3 = 4 bedrooms; all three children's rooms pass the two-children test at #f1(bt-clear.at(0)) / #f1(bt-clear.at(1)) / #f1(bt-clear.at(2)) m² clear (V11: two). The kids' room has no outside wall: it cannot become a bedroom. Bedroom 2 has no bath and the floor no shared shower (#showers-ff showers, all en-suite)]),
  ("R-02", "met", [#f2(maid.clear) m² clear, #f2(maid-w) m wide: the minimum with nothing to spare (V11 #f2(v11.maid-clear.at(0) * v11.maid-clear.at(1)) / #f2(v11.maid-clear.at(0))); her own bath, door 0.70; from the yard through the outside door and the service passage, no family room crossed]),
  ("R-03", "met", [none drawn]),
  ("R-04", "met", [none drawn; the free room is on the first floor]),
  ("R-05", "partly", [the linen store #f2(room(FF, "Linen store").area) m² on axes, the utility + storage room under the stair, a low coat cupboard on the riwaq; no outdoor store, no general store ≥ 4 m²: as V11]),
  ("R-06", "partly", [the lift at construction, the shaft still a placeholder (E-04): as V11]),
  ("R-07", "partly", [room and route doors 0.85 clear (E-05 PASS); the baths 0.70 / 0.80 by the owner's sizes (R-5), below this requirement's 0.80 floor; every route ≥ 1.0 with no spare, below 1.2 (E-06); 1.80 m in front of the lift]),
  ("R-08", "met", [as V11 (E-07): the entrance ramp to confirm with the survey. The gym and the free room are reached across the loggia and the open south court: a covered terrace, then open sky]),
  ("R-09", "partly", [level showers upstairs (#showers-ff); grab-bar blocking not specified; no ground-floor shower by the owner's decision: as V11. Bedroom 2 without a shower of its own or a shared one]),
  ("R-10", "met", [E-02 PASS: 22 risers, going 0.30 (V11 0.28), flights 1.21, headroom 2.22 / 2.14]),
  ("R-11", "not met", [as V11: the covered spaces are outside the plot; one uncovered bay in the north strip (the site plan, group 1)]),
  ("R-12", "met", [#f2(wd(room(GF, "Men's majlis")).at(0)) × #f2(wd(room(GF, "Men's majlis")).at(1)) m on axes; two seating runs 10.59 + 10.29 m (presentation.typ, typed) ≥ 16.8; entered at its west end from the foyer. The AC is not drawn: to verify]),
  ("R-13", "met", [as V11 (the old majlis on the farm)]),
  ("R-14", "met", [own double door, foyer, guest WC, basins: as V11 (studies/guest\_wing.typ, R-03)]),
  ("R-15", "met", [the serving passage's two doors kept; the office's one door opens on the passage (R-16: no door from the riwaq). No sightline drawing for the idea: to verify]),
  ("R-16", "met", [the women's majlis #f2(room(GF, "Women's majlis").area) m² off the family lobby]),
  ("R-17", "met", [a door on both openings (to the dining 1.10, to the service passage 1.00): V11's laundry opening had none; runs #f1(run-len(k-west)) / #f1(run-len(k-east)) / #f1(k-south.at(2) - k-south.at(0)) m; the hood through the east wall, its make-up air the MEP engineer's: to verify]),
  ("R-18", "partly", [no tall pantry run drawn: the fridge and the tall ovens = #f1(k-tall-run) m of tall units (≥ 1.8 asked); V11 had 1.8 m]),
  ("R-19", "partly", [no service door in the kitchen: #f1(k-to-out) m from the kitchen door through the passage to the one outside door on the step wall. R-13 (28 Dec 2026, owner): the outdoor counter and the grill are removed from the design (not needed; can be added later): taken as given; the site plan passes (S-04)]),
  ("R-20", "met", [the yard, its screen and the LPG cabinet as V11, moved with the east wall (M-09 PASS)]),
  ("R-21", "partly", [three linked spaces, #f2(living-axes) m² on axes = #f1(living-clear) clear (50–57 asked; V11 53.46): the dining is a room of its own through a #f2(dining-open) m opening, not one room; a table for 10 drawn]),
  ("R-22", "partly", [the west wall solid with the arched entrance; the TV niche removed; R-16 (30 Dec 2026, owner): NO TV cabinet (a spare floor box under the rug); loose furniture drawn dashed: a curved sofa 4.0 × 2.0 and a round table in the back liwan, two armchairs and a rug in the double height, 1.05 m clear along the east side; the double-height part is #f1(wd(room(GF, "Living (double")).at(0) - 0.2) × #f1(wd(room(GF, "Living (double")).at(1) - 0.125) m clear]),
  ("R-23", "partly", [the open sky 4.7 × 5.1 m and the north liwan with its bench (R-15b: a near-U); no TV; the other furniture, the drainage and the lighting are to re-plan (L-03 CHECK)]),
  ("R-24", "partly", [level floor kept; no outdoor TV, the malqaf outlet at the liwan's north-east corner, the water and the tree not re-planned (L-03)]),
  ("R-25", "partly", [as V11 in concept (the filtered supply fan, the next size 900 m³/h: M-06); weaker: the north liwan and the service passage are outdoor air inside the plan (L-02)]),
  ("R-26", "met", [#f2(room(GF, "Office").clear) m² clear on the ground floor (≥ 12; V11 13.96 upstairs), a desk, a visitors' sofa, a bookcase; R-16 (owner): ONE door, from the serving passage; the riwaq wall solid, free for full-length bookshelves]),
  ("R-27", "met", [#f1(room(FF, "Gym").clear) m² clear (≈ 18 asked; V11 19.9); it adjoins the family living and the court, no bedroom; the treadmill as drawn is 0.18 m from the east wall (0.5 asked): furniture, indicative]),
  ("R-28", "partly", [tub, walk-in shower, WC and basin drawn; #f2(suite) m²; no noisy neighbour (the free room south, the gym across the court); the bath is over the powder room, the office and the riwaq: waterproofing and drainage details open (M-01 CHECK); as V11]),
  ("R-29", "met", [—]),
  ("R-30", "partly", [as V11: the garden on the south only, no garden door from the living]),
  ("R-31", "partly", [weaker: NO PV zone on the roof (owner, this stage: services only; studies/g7\_roof.typ) and no inverter or battery room (R-4b); one empty conduit from the roof and a reserved wall space remain]),
  ("R-32", nv, [as V11: no generator, no batteries]),
  ("R-33", "met", [as V11 (the site plan's positions); the recorder and the alarm panel's room in the idea: to verify]),
  ("R-34", "partly", [as V11: light and sound not studied (L-05, L-07); the double-height living gets no direct winter sun (L-01)]),
  ("R-35", "partly", [the idea reverses or changes part of the listed decisions by the owner's own later steps (R-13: the TV niche, the colonnade and its arches, the malqaf's outlet, the kitchen service door, the maid room's place)]),
  ("R-36", "met", [E-03 PASS: escape casements 5 / 5, the alarm marks complete, on the condition that the kids' room is never a bedroom]),
  ("R-37", nv, [the facades in V11's language (owner, this stage): the elevations are drawn in Part 1; not scored here]),
)
#let v11-st(id) = { let s = v11-R.find(r => r.at(0) == id).at(3); if s.starts-with("not verifiable") { nv } else { s } }
#let n-st(list, s) = list.filter(x => x == s).len()
#let idea-sts = req.map(r => r.at(1)); #let v11-sts = req.map(r => v11-st(r.at(0)))
#let req-count(L) = (met: n-st(L, "met"), partly: n-st(L, "partly"), not-met: n-st(L, "not met"), nv: n-st(L, nv))
#let rc = req-count(idea-sts); #let rc11 = req-count(v11-sts)
#let rank = ("met": 3, "partly": 2, "not met": 0); #let rk(s) = rank.at(s, default: 1)
#let req-better = req.filter(r => rk(r.at(1)) > rk(v11-st(r.at(0)))).map(r => r.at(0))
#let req-worse = req.filter(r => rk(r.at(1)) < rk(v11-st(r.at(0)))).map(r => r.at(0))
#assert(req.len() == v11-R.len(), message: "the requirement rows do not match the review's table")
#let req-same = rc11.met == v11.req.met and rc11.partly == v11.req.partly and rc11.not-met == v11.req.not-met and rc11.nv == v11.req.nv      // the review's table as imported against the register's v11_result
#let req-diff = if req-same { none } else { "the register's v11_result for R-10 (" + str(v11.req.met) + " met, " + str(v11.req.partly) + " partly, " + str(v11.req.not-met) + " not met, " + str(v11.req.nv) + " not verifiable) against the review's own table as imported (" + str(rc11.met) + " / " + str(rc11.partly) + " / " + str(rc11.not-met) + " / " + str(rc11.nv) + "): the table is used here" }

// ================= R-13 · the decisions log (data/decisions.csv, row by row; the classification is this study's reading of the drawings) =================
// K = still drawn · C = kept in principle, drawn differently · R = REVERSED by the idea · H = history (already replaced inside V11) · V = to verify at the facade stage
#let dec = csv("../data/decisions.csv", row-type: dictionary)
#let cls = (
  "1": ("K", []), "2": ("C", [the double height is 4.7 × 3.65 m only; the back liwan under the loggia; the dining a room of its own through a 1.65 m opening (GF steps 35–37)]),
  "3": ("C", [the utility room and its shaft gone; the office and the powder room in the band (R-2 … R-4b)]), "4": ("C", [the hospitality kitchen removed, the office between the wet rooms (R-3)]),
  "5": ("K", []), "6": ("R", [REMOVED: coffee and trays from the main kitchen through the riwaq (R-3, owner, 8 Dec 2026)]), "7": ("K", []), "8": ("K", []), "9": ("K", []),
  "10": ("C", [the laundry in the north band's east part, the maid suite on the east wall, a service passage between; the kitchen stays on the courtyard line (GF steps 28–35)]),
  "11": ("H", []), "12": ("H", []), "13": ("H", []),
  "14": ("R", [ONE dry utility + storage room under the stair; no shaft, manifold or heater in it (R-2 / R-4b)]),
  "15": ("C", [the suite bath is on the west over the powder room, its stack inside; the north-east wet rooms on a chase at the step wall; no outside east stack (M-01, M-08)]),
  "16": ("R", [shared rooms north, the suite west, the children east, the family living and the loggia south; the free room, the south court and the gym over the men's majlis (FF-4 … FF-22)]),
  "17": ("R", [no 1.55 m projection on three columns: 0.50 m inward projections east and west on six fin columns (R-5, R-7, R-8)]),
  "18": ("C", [still on the north, but with NO outside wall: it cannot become a fourth bedroom (E-03's condition)]),
  "19": ("R", [the family living is the south-east room; the way to the loggia, the south court, the gym and the free room passes through it (or through the suite bedroom)]),
  "20": ("R", [bedroom 1 has its own bath, bedroom 2 none, bedroom 3's bath over the laundry; no family bath: a family WC with basins (FF-8, FF-19)]),
  "21": ("C", [the suite on the west: passage, bath, dressing, bedroom (#f2(suite) m²), entered from the hall; one basin counter, the WC not in a closet]),
  "22": ("R", [the office on the GROUND floor in the west band (R-3 / R-4b); R-16: one door, from the serving passage]), "23": ("H", []),
  "24": ("R", [no suite court and no clerestory: the south court between the free room and the gym, south of the loggia (FF-22)]),
  "25": ("R", [no colonnade: six fin columns rise to the roof in the walls (R-8)]), "26": ("K", []),
  "27": ("C", [no x 5.6 edge beam: the edge beams B-H / B-J fin to fin under the 0.50 m projections, guards to +1.10 (R-7, R-8)]),
  "28": ("R", [REMOVED (GF step 1): the service side's one outside door is the 1.00 opening on the step wall, through the service passage]), "29": ("H", []),
  "30": ("C", [the west wall solid with the arched entrance (1.35); the TV niche removed; R-16: no built-in bench and no TV cabinet in the back liwan: loose furniture (a curved sofa, a round table), a spare floor box under the rug]), "31": ("K", []),
  "32": ("C", [room and route doors 1.00 / 0.90; the main baths 0.80, the other baths and WCs 0.70: the owner's sizes (R-5), E-05 PASS on the routes]),
  "33": ("R", [moot: the suite bath is on the west with a 0.60 west window]), "34": ("H", []),
  "35": ("C", [the maid suite lengthwise on the east wall: #f2(maid-w) × #f2(maid-d) clear = #f2(maid.clear) m², the minimum kept with nothing to spare (GF steps 34–35)]),
  "36": ("C", [the first floor still closed round the courtyard (windows above +1.10 guards), but the two ground-floor liwans are open to it: the north liwan and the service passage are outdoor air (L-02)]),
  "37": ("H", []), "38": ("K", []),      // the cornice and the attic screen are drawn again on the idea's outline in studies/g7_roof.typ (group 7)
  "39": ("V", [no arched heads drawn: casements above fixed guards in the window schedule; V11's language at the facade stage (owner, this stage)]),
  "40": ("R", [no arcade: 3.06 m between the fins (R-8; R-10)]), "41": ("K", []), "42": ("H", []),
  "43": ("C", [the sink window at y 8.9–10.2 (the kitchen starts at y 7.9), still over the sink and onto the courtyard]), "44": ("H", []), "45": ("H", []), "46": ("H", []), "47": ("H", []),
  "48": ("R", [the free room west, the gym east, the south court between; the office on the ground floor (FF-22 / R-3)]),
  "49": ("C", [the roof by a steel ladder and a 0.90 × 0.90 hatch at the north end of the first-floor hall, maintenance only (owner, this stage; group 7); V11: a ladder in the suite court]),
  "50": ("C", [the stair moved north (R-1), mirrored (R-2), going 0.30 (R-4b); the enlarged family bath gone]), "51": ("K", []),
  "52": ("H", [replaced inside V11 by the compact bath of 14 Nov 2026; the idea: its own bath]), "53": ("H", []),
  "54": ("R", [no suite court, no mashrabiya: the south court's south side an open parapet (FF-4 / FF-22)]),
  "55": ("R", [moot: no clerestory in the idea; the void is lit through the loggia's folding doors]),
  "56": ("C", [the parking bay kept; NO batteries and NO inverter in the house (R-4b)]), "57": ("H", []),
  "58": ("R", [bedroom 2 has no bath (FF-19); the family WC with basins at the north-east]),
  "59": ("C", [both stacks inside, none on the east wall; access panels to draw (M-08)]),
  "60": ("C", [level floor kept; no TV; two liwans (R-15: a bench in the north one); the water and the drains to re-plan (L-03)]),
  "61": ("R", [R-13 (28 Dec 2026, owner): the outdoor counter and the grill REMOVED from the design (can be added later; S-04 passes); no kitchen service door; the yard's screen, bins and LPG cabinet moved east with the wall and stay (M-09)]), "62": ("K", []),
  "63": ("C", [a new layout: 2.75 × 3.0 south of the lift, open to the riwaq, a WC compartment with a hinged 0.80 door (R-3 / R-4b / R-6); still no shower]),
  "64": ("K", []), "65": ("K", []),
  "66": ("R", [bedroom 1 is on the east with its own bath; no bedroom adjoins the suite]), "67": ("H", []), "68": ("K", []), "69": ("K", []),
  "70": ("R", [the malqaf at the north-east: its chamber south of the laundry, the outlet at the north liwan's north-east corner, the head and its cooler on the roof (GF steps 28–33, R-8)]),
  "71": ("C", [the step kept, moved: the north wall on y −1.0 to x 10.775, the step wall on y 4.30, the east wall one line x 14.3 (N-1, N-2, GF step 35)]),
  "72": ("K", [R-16 (30 Dec 2026): the owner's decisions of R-16, an entry of the idea itself: drawn as decided (its item 6, the kitchen's wall, not applied)]),
)
#assert(dec.len() == cls.len(), message: "data/decisions.csv has " + str(dec.len()) + " rows, the classification " + str(cls.len()))
#let dec-rows = range(dec.len()).map(i => (n: i + 1, version: dec.at(i).version, topic: dec.at(i).topic, code: cls.at(str(i + 1)).at(0), note: cls.at(str(i + 1)).at(1),
  marked: dec.at(i).decision.contains(regex("idea|SUPERSEDED|REMOVED|Names:|\\bR-(2|3|4b|5|6|7|8|9)\\b|\\bFF-\\d"))))
#let dn(c) = dec-rows.filter(d => d.code == c)
#let dec-changed = dec-rows.filter(d => d.code in ("R", "C"))
#let dec-unmarked = dec-changed.filter(d => not d.marked)
#let short-topic(t) = { let s = t.split(" (").at(0).split(":").at(0); let c = s.clusters(); if c.len() > 44 { c.slice(0, 44).join().trim() + "…" } else { s } }

// ================= R-14 · tools/check_idea.py (R-13: run 28 Dec 2026 on this tree, with the DXFs and the 3D model) =================
#let chk = (docs: 29, problems: 0, s04: 0, ok-docs: 29,   // R-12 (24 Dec 2026): s04 = the problems that ARE the open FAIL of S-04 (group 1), which the owner keeps open: counted there, not here      // the three numbers of the run: to set again after the last run of the tool
  problem: "none: every document prints its own 'checks passed' line. R-13 (28 Dec 2026, owner): the outdoor counter and the grill are removed from the design and studies/site_plan.typ passes its 17 checks (S-04, group 1)",
  fix: "nothing",
  left: "R-12: the three DXFs and the 3D model are REBUILT for the idea and checked by the tool (the DXFs: the rooms and areas of the two CSVs, the windows of data/windows_idea.csv, the shear walls of studies/structure.typ, output/ equal to a fresh build; the 3D: its own checks)")
#let n-prob = str(chk.problems) + " problem" + if chk.problems != 1 { "s" } else { "" }

// ================= the verdicts, the winners, the FAILs =================
#let r11-fail = hab-fail.len() > 0
#let r13-fail = dec-unmarked.len() > 0
#let r14-fail = chk.problems - chk.s04 > 0   // R-12: a problem that is S-04's open FAIL is counted in group 1
#let winners = (
  "R-01": "idea", "R-02": "tie", "R-03": "tie", "R-04": "V11", "R-05": "tie", "R-07": "V11", "R-08": "tie", "R-09": "tie",
  "R-10": if rc.met > rc11.met { "idea" } else if rc.met == rc11.met and rc.partly == rc11.partly { "tie" } else { "V11" },
  "R-11": if r11-fail { "V11" } else { "tie" }, "R-13": if r13-fail { "V11" } else { "tie" }, "R-14": if chk.problems == 0 { "tie" } else { "V11" }, "R-15": "V11",
)   // SCORED rows only: R-06 is history; R-12 is studied apart (docs/review/review_idea.typ)
#let why = (
  "R-01": "three children's bedrooms pass against two, each larger",
  "R-02": "all checks pass in both", "R-03": "both blocks equal the CSV in both",
  "R-04": "larger and wider: " + f2(v11.maid-clear.at(0) * v11.maid-clear.at(1)) + " m² / " + f2(v11.maid-clear.at(0)) + " m against " + f2(maid.clear) + " / " + f2(maid-w) + "; both pass",
  "R-05": "bedroom 1 has its own bath in both", "R-07": "the clerestory's light; the idea has none",
  "R-08": "the same decision", "R-09": "reported areas, no threshold: the idea is " + f1(gf-axes - v11.gf) + " + " + f1(ff-axes - v11.ff) + " m² larger on axes",
  "R-10": str(rc11.met) + " met against " + str(rc.met), "R-11": if r11-fail { "an open FAIL on natural light; the energy code is unmet in both" } else { "light and air met in every habitable room since R-11; the energy code is unmet in both" },
  "R-13": if r13-fail { "its log matched its drawings" } else { "each log matches its own drawings (R-12: the idea's changes and reversals are marked with their reasons)" }, "R-14": if chk.problems == 0 { "ALL CHECKS PASSED in both, each by its own check tool (R-13: the site plan passes without the outdoor counter and the grill)" } else { "ALL CHECKS PASSED; the idea's check still shows a problem" }, "R-15": "a service door in the kitchen and a compact triangle",
)
#let fails = (
  if not maid-ok { ("R-04 · the maid room", [below the municipal minimum], [—]) },
  if r11-fail { ("R-11 · light and air (SBC 1101 §303.1)", [#hab-fail.map(r => [#r.label: glazing #pc(r.g / r.A), openable #pc(r.o / r.A)]).join([; ]) (8 % / 4 % asked) on the PROVISIONAL windows of the plans (heights assumed by type)], [*Men's majlis:* #f2(majlis-need) m more of the same high south window (#f2(float(majlis-win.width)) → #f2(float(majlis-win.width) + majlis-need) m at #f2(float(majlis-win.height)) m high), set with the facades. *Kids' room:* its glazed panel onto the north gallery made a permanently open opening of ≥ #f1(kids-open-need) m² (now #f2(float(kids-panel.glass_m2)) m², fixed), or the room kept as a playroom on mechanical ventilation and never a bedroom (the exception is to verify)]) },
  if r13-fail { ("R-13 · the decisions log", [#dec-unmarked.len() of the #dec-changed.len() decisions that the idea reverses or changes are still written in data/decisions.csv as if they were drawn (rows #dec-unmarked.map(d => str(d.n)).join(", "))], [mark each of those rows in data/decisions.csv with the step that replaced it (a record, no design change), after the owner's A / B]) },
  if r14-fail { ("R-14 · check_idea.py", [#n-prob in #chk.docs documents: #chk.problem], [#chk.fix]) },
).filter(f => f != none)
#let fail-ids = fails.map(f => f.at(0).split(" ").at(0))
#let tally-of(w) = (idea: w.values().filter(v => v == "idea").len(), v11: w.values().filter(v => v == "V11").len(), tie: w.values().filter(v => v == "tie").len())
#let score = tally-of(winners)
#let score-line = "Group 6 (S-3, 23 Dec 2026), " + str(winners.len()) + " scored rows (R-12 apart; R-06 history, not scored): idea " + str(score.idea) + " · V11 " + str(score.v11) + " · tie " + str(score.tie) + "; open FAILs " + str(fails.len()) + (if fails.len() > 0 { " (" + fail-ids.join(", ") + ")" } else { "" })
#let W(s) = if s == "idea" { text(fill: accent, weight: "bold")[idea] } else if s == "V11" { text(fill: blue, weight: "bold")[V11] } else { text(weight: "bold")[tie] }
#let W-txt(k) = "; WINNER: " + winners.at(k) + " (" + why.at(k) + ")"
#let verdicts = (
  "R-01": "PASS (bedrooms 1, 2 and 3; the kids' room fails and is not a bedroom)",
  "R-02": if r02-ok { "PASS (all " + str(r02.len()) + " checks)" } else { "FAIL (" + str(fam.issues.len()) + " issues)" },
  "R-03": if r03-ok { "PASS (both blocks; the CSV equal)" } else { "FAIL (a block study differs from the CSV)" },
  "R-04": if maid-ok { "PASS (at the minimum: nothing to spare)" } else { "FAIL (below the minimum)" },
  "R-05": "PASS (V11's criteria 1, 2, 2′, 4, 5; the hotel-layout criterion 3 not met)",
  "R-07": "CHECK (no clerestory; reported sizes, no threshold)",
  "R-08": "PASS (carry over: still no ground-floor shower)",
  "R-09": "CHECK (reported; no threshold)",
  "R-10": "CHECK (" + str(rc.met) + " met, " + str(rc.partly) + " partly, " + str(rc.not-met) + " not met, " + str(rc.nv) + " not verifiable)",
  "R-11": if r11-fail { "FAIL (natural light and air in " + str(hab-fail.len()) + " rooms; the energy code not met, as V11)" } else { "CHECK (the energy code not met, as V11)" },
  "R-13": if r13-fail { "FAIL (the log: " + str(dec-unmarked.len()) + " changed rows not marked)" } else { "CHECK (the reversals listed)" },
  "R-14": if r14-fail { "FAIL (" + n-prob + ")" } else if chk.problems > 0 { "CHECK (step R-12: the DXFs and the 3D model rebuilt and checked; " + n-prob + " left = S-04's open FAIL, counted in group 1)" } else { "PASS (R-13: ALL CHECKS PASSED, with the DXFs and the 3D model)" },
  "R-15": "CHECK (3 of V11's 4 points; no service door in the kitchen)",
)
// for every row V11 wins: the smallest fix (plain strings, for the final comparison)
#let v11-fixes = (
  "R-04": "none needed to pass; for a margin on the area: her south wall 0.10 m south (y 9.3 → 9.4, about +0.2 m²; the kitchen's fridge moves 0.10 m with it); the 2.10 m width has no spare unless the 1.00 m service passage narrows",
  "R-07": "none without a redesign (the loggia covers the void's south side); the nearest: a high fixed light in the loggia's roof over the folding doors",
  "R-10": "draw 1.8 m of tall pantry units on the kitchen's south run (R-18) and a TV wall with its sofa in the living (R-22): two furniture items, no wall",
  "R-11": if not r11-fail { "light and air: none needed since R-11 (the majlis window and the kids' roof light are drawn); the energy code: the envelope, at the facade stage, as V11" } else { "the men's majlis: " + f2(majlis-need) + " m more of the same high south window; the kids' room: its gallery panel a permanent opening ≥ " + f1(kids-open-need) + " m²" },
  "R-13": "mark the " + str(dec-unmarked.len()) + " unmarked rows of data/decisions.csv with the step that replaced each (records only)",
  "R-14": "none needed since R-13 (the check tool passes)",
  "R-15": "a lockable 0.90 door in the kitchen's east wall south of the hob (x 14.3, about y 14.0–14.9, in place of the east window) straight to the yard",
)

// ---------- the SBC references used here (all already in this repository; where each was read) ----------
#let sbc = (
  light: "SBC 1101 §303.1 ✓ (g5_environment.typ): glazing ≥ 8 % of the room's floor, half of it openable; it may open onto a court; a room lit through another: a permanently open common opening ≥ 10 % of its floor and ≥ 2.3 m² (section number to verify)",
  rooms: "habitable rooms ≥ 6.5 m²: the figure of V11's review (vv_review_v8_3.typ § 2, from the base model code); its SBC 1101 section: to verify · ceilings: SBC 1101 §305 ✓ (g5_environment.typ): ≥ 2.10 m",
  escape: "SBC 1101 §310 ✓, §314 ✓ (g3_escape.typ)", stair: "SBC 1101 §311.7 ✓ (g3_escape.typ)",
  energy: "SBC 602 Table 5.2 ✓, Taif = zone 2 (g5_environment.typ)", plumbing: "SBC 701 / SBC 1102: principles only, sections not read (g4_services.typ): to verify",
  momah: "MOMAH's villa rules as reported in July 2024 (docs/REQUIREMENTS.md); not read in the ministry's text: to verify", nil: "no SBC provision (the project's own criterion)",
)
#let sbc-note = [*SBC references.* ✓ = the section and its figure were read for the earlier studies in the official inspectors' guide to SBC 1101 / 1102 (Jeddah municipality, 2023) or in MoMRAH's "Requirements for residential buildings" (2024); the file named after each reference is where it stands in this repository. Nothing was read anew for this study; the code texts themselves were not opened. "To verify" = not confirmed. No clause number is invented. The designer of record confirms every figure.]

// ================= the tables =================
#let study-table(size: 6pt) = tbl((auto, 0.62fr, 1.05fr, 0.9fr, 0.95fr, 2.5fr, 0.62fr, auto), ([Id], [Study / check], [The criterion with its source], [SBC reference], [V11.0], [The idea (S-3)], [PASS / FAIL / CHECK], [Winner]), (
  ([R-01], [Two-children bedroom test], [tools/bedroom\_test.py (design review of V6.3): two beds 0.9 × 2.0, two wardrobes and two desks 0.6 × 1.2, the door swing free, 0.75 m beside every bed and in front of every piece, a 0.75 m path: a passing layout found], [#sbc.nil · Neufert's clearances as V11's review],
    [#v11.test], [the tool updated to the idea's outline and rooms, the method unchanged: #bt.map(b => [#b.at(0) (#f2(room(FF, b.at(0)).clear) m² clear) *#b.at(1)*]).join([ · ]). Bedrooms 1 and 3 also pass with the strip in front of their bath door kept free (a rule added and reported apart). The kids' room (3.3 × 4.0 m clear, no outside wall) takes no passing layout in 40 000 trials: a playroom, not a bedroom], [#vd(verdicts.at("R-01"))], [#W(winners.at("R-01"))]),
  ([R-02], [First-floor study checks], [studies/ff\_family.typ's own checks (listed on page 3): all ✓], [#sbc.nil], [PASS (two studies)], [#r02.len() checks on #FF.len() rooms, #fam.doors.len() doors, #fam.furniture.len() pieces of furniture and #fam.routes.len() routes: #r02.filter(c => c.at(1) == 0).len() pass, #fam.issues.len() issues; the rooms equal data/rooms\_ff.csv (tools/check\_idea.py, part 4)], [#vd(verdicts.at("R-02"))], [#W(winners.at("R-02"))]),
  ([R-03], [Ground-floor block studies], [studies/guest\_wing.typ and east\_wing.typ: the rooms tile the block, no overlaps, no gaps; equal to data/rooms\_gf.csv], [#sbc.nil], [PASS],
    [guest\_wing: #gw.issues.len() issues, #gw-equal / #gw.rooms-data.len() rooms equal to the CSV. east\_wing *brought up to date in this step* (its laundry and the block's north edge were still on y 0: now on the north wall y −1.0, as the CSV; a current-state note added; no room of the design moved): #ew.issues.len() issues, the leftover #f2(calc.abs(ew.leftover)) m², #ew-equal / #ew-rooms.len() rooms equal to the CSV (#ew-not-rooms.join(", "): a block part, not a CSV room)], [#vd(verdicts.at("R-03"))], [#W(winners.at("R-03"))]),
  ([R-04], [Maid wing minimum], [the maid room ≥ 6.5 m² clear and ≥ 2.10 m wide, her own bath, a private route], [#sbc.momah], [#f2(v11.maid-clear.at(0)) × #f2(v11.maid-clear.at(1)) clear = #f2(v11.maid-clear.at(0) * v11.maid-clear.at(1)) m² (work: studies/east\_wing.typ). The register's "7.67 m²" was the idea's area on axes: corrected in S-3],
    [#f3(wd(maid).at(0)) × #f3(wd(maid).at(1)) on axes = *#f2(maid-w) × #f2(maid-d) clear = #f2(maid.clear) m²*: #f2(maid.clear - 6.5) m² and #f2(maid-w - 2.10) m above the minimum, so a thicker wall finish takes it below. Her bath #f2(maid-bath.clear) m² clear (door #f2(dist(maid-bath-door.at(0), maid-bath-door.at(1))) from her room); her door #f2(dist(maid-door.at(0), maid-door.at(1))) on the service passage; in from the yard by the one outside door (#f2(dist(out-door.at(0), out-door.at(1)))) on the step wall: no family room crossed; the passage is open to the north liwan], [#vd(verdicts.at("R-04"))], [#W(winners.at("R-04"))]),
  ([R-05], [Bedroom 1's bathroom], [the acceptance criteria of V11's study (archive: studies/bedroom1\_bath.typ, the B4 table): (1) over wet / service rooms only, short runs; (2) the bedroom ≥ 10 m² clear, usable; (2′) a clean rectangle; (3) the two doors on one line, the bed not seen from the door; (4) the escape window kept; (5) the structure untouched], [#sbc.nil (the escape window: #sbc.escape)],
    [a compact bath #f2(v11.bed.b1-bath) m² on axes (14 Nov 2026); bedroom 1 #f2(v11.bed.b1) m² with ten corners; bedrooms 2 and 3 each with a bath],
    [the bath #f2(b1-bath.area) m² on axes (#f2(b1-bath.clear) clear) on the malqaf shaft's east face. (1) ✓ over the service passage and the chamber (#f2(b1-over-rest) m²), the laundry (#f2(b1-over.laundry)) and a #f2(b1-over.maid) m² corner of the maid room; the chase at the step wall beside it. (2) ✓ #f2(b1.clear) m² clear. (2′) ✓ the main part #f2(b1-main-clear.at(0)) × #f2(b1-main-clear.at(1)) m. (3) ✗ the room door is on x #f2(b1-door.a.at(0)), the bath door on x #f2(b1-bath-door.a.at(0))\; the bed's foot is in view. (4) ✓ #b1-esc.id. (5) ✓ (T-01). *Bedroom 2 has no bath* and the floor no shared shower: the owner's choice (FF-19)], [#vd(verdicts.at("R-05"))], [#W(winners.at("R-05"))]),
  ([R-06], [East wing FF study and the west band twins], [history], [—], [adopted as drawn], [replaced by the idea's first floor (FF-4 … FF-22)], [—], [not scored]),
  ([R-07], [The court over the men's majlis], [archive: studies/south\_wing.typ, ff\_suite.typ: the clerestory's light (the winter noon ray over the court's wall); the court 2.0 / 2.5 m deep], [#sbc.nil],
    [the suite court #f2(v11.rooms.suite-court) m² on axes, 2.5 m clear deep, private to the suite, in front of the clerestory (+5.00 … +6.00); a mashrabiya screen south],
    [the south court #f2(wd(court).at(0)) × #f2(wd(court).at(1)) on axes = #f2(court.area) m² (#f2(court-clear.at(0)) × #f2(court-clear.at(1)) clear), between the free room and the gym, an open parapet south; shared: the loggia, the free room and the gym open on it; a first-floor terrace (owner, this stage). *No clerestory:* the void is lit from the south only through the loggia (#f2(wd(loggia).at(1)) m deep, covered) and its #f2(fold-w) m folding doors: no direct winter sun in the living (L-01). The court is deeper, narrower, no longer the suite's own], [#vd(verdicts.at("R-07"))], [#W(winners.at("R-07"))]),
  ([R-08], [Ground-floor shower], [archive: studies/gf\_shower.typ: NOT NEEDED (owner, 3 Nov 2026)], [#sbc.nil], [not needed; a wall mixer in the guest WC (11 Nov 2026)], [re-checked: no shower on the ground floor in studies/guest\_wing.typ and east\_wing.typ; the guest WC keeps its wall mixer, the maid bath its mixer and drain; ageing in place by the lift, as V11], [#vd(verdicts.at("R-08"))], [#W(winners.at("R-08"))]),
  ([R-09], [Room schedules and clear areas], [tools/schedule.py, the presentation's schedule: axis and clear areas of every room; reported], [#sbc.nil], [GF #f2(v11.gf) m², FF #f2(v11.ff) m² on axes; the suite #f2(v11.suite)],
    [GF *#f2(gf-axes)* m² on axes (#f1(gf-axes - v11.gf) more; #f1(gf-clear) clear), FF *#f2(ff-axes)* (#f1(ff-axes - v11.ff) more; indoors #f2(ff-indoor), #f1(ff-clear) clear), the suite *#f2(suite)*; the table on page 3. tools/schedule.py still reads V11's outline (`outline-csv-gf`): its clear areas are wrong on the idea's moved walls (one name to change; the areas here are computed from the CSVs)], [#vd(verdicts.at("R-09"))], [#W(winners.at("R-09"))]),
  ([R-10], [Requirements traceability R-01 … R-37], [docs/REQUIREMENTS.md, the review's § 1: every requirement → where it is met → status], [see R-11], [#rc11.met met, #rc11.partly partly, #rc11.not-met not met, #rc11.nv not verifiable],
    [*#rc.met met, #rc.partly partly, #rc.not-met not met, #rc.nv not verifiable* (page 2). Better than V11: #if req-better.len() == 0 [none] else [#req-better.join(", ")]. Weaker: #req-worse.join(", ") (the pantry, the route from the kitchen to the yard, living + dining as one room, the TV wall, the courtyard's fittings, the decisions)], [#vd(verdicts.at("R-10"))], [#W(winners.at("R-10"))]),
  ([R-11], [Codes and practice matrix], [the review's § 2: each rule's figure; "to verify" where the text was not read], [SBC 1101 §303.1 ✓ light and air, §305 ✓ ceilings, §310 / §314 ✓ escape and alarms, §311.7 ✓ the stair; SBC 602 Table 5.2 ✓; the 6.5 m² room: to verify (each with where it was read: page 3)], [most met; SBC 602 energy NOT MET; the ratio 48 %],
    [rooms ≥ 6.5 m² ✓ (the least #f2(min-hab)); light and air: #hab-rows.filter(r => r.ok).len() of #hab-rows.len() habitable rooms pass, #if r11-fail [*#hab-fail.len() fail* (#hab-fail.map(r => r.label).join([, ]))] else [*none fails since R-11* (the men's majlis #pc(majlis-l.g / majlis-l.A) / #pc(majlis-l.o / majlis-l.A) with its 4.00 m window, the kids' room #pc(kids-l.g / kids-l.A) / #pc(kids-l.o / kids-l.A) with its openable roof light)]; escape, alarms, the stair ✓ (group 3); plumbing and ventilation on paper (group 4); *SBC 602 NOT MET* as V11; the ratio #pc(ratio)\; accessibility partly (page 3)], [#vd(verdicts.at("R-11"))], [#W(winners.at("R-11"))]),
  ([R-13], [Decisions present in the files], [data/decisions.csv: every dated decision still drawn], [#sbc.nil], [met (#v11.decisions rows)],
    [#dec.len() rows: *#dn("K").len() still drawn, #dn("C").len() drawn differently, #dn("R").len() REVERSED*, #dn("H").len() history inside V11, #dn("V").len() for the facade stage (page 2). The log records #(dec-changed.len() - dec-unmarked.len()) of the #dec-changed.len() changes#if r13-fail [; *#dec-unmarked.len() rows still read as V11's*] else [ (R-12, 24 Dec 2026: the last 24 marked, each with its reason)]], [#vd(verdicts.at("R-13"))], [#W(winners.at("R-13"))]),
  ([R-14], [The whole-design consistency check], [tools/check.py: ALL CHECKS PASSED], [#sbc.nil], [PASS (V11.0)],
    [tools/check\_idea.py, a fork (check.py untouched): #chk.docs documents compile, the presentation A3, the three room studies equal the two CSVs, the open items and the labels ✓; *#n-prob:* #chk.problem. #chk.left], [#vd(verdicts.at("R-14"))], [#W(winners.at("R-14"))]),
  ([R-15], [Kitchen: the two runs and the service door], [studies/east\_wing.typ, the decisions of V6.2 and V8.0: two parallel runs, no island, the sink under the courtyard window, a lockable 0.90 service door; the doors clear of the counters], [#sbc.nil · Neufert's clearances as V11's review], [met; the runs #f2(v11.runs-apart) m apart],
    [#f2(room(GF, "Kitchen").area) m² on axes. Two parallel runs ✓ (west #f1(run-len(k-west)) m, east #f1(run-len(k-east)) m) *#f2(k-gap) m apart*, and a south run #f1(k-south.at(2) - k-south.at(0)) m; no island ✓ (#k-free free-standing pieces); the sink unit under the courtyard window ✓ (#f2(sink-under) m of it); the doors clear ✓ (the sink #f2(k-door-gap) m from the passage door's swing square, the runs #f2(k-dining-gap-e) and #f2(k-dining-gap-s) m from the dining door's). *No service door in the kitchen* ✗: #f1(k-to-out) m through the passage to the outside door. Sink – hob – fridge #f1(tri.at(0)) + #f1(tri.at(1)) + #f1(tri.at(2)) = #f1(tri.sum()) m: long], [#vd(verdicts.at("R-15"))], [#W(winners.at("R-15"))]),
), size: size)
#let fail-table(size: 6pt) = tbl((auto, 1.2fr, 1.3fr), ([FAIL], [What], [The smallest fix (not applied)]), if fails.len() == 0 { (([#text(fill: accent, weight: "bold")[none]], [No stated criterion of group 6 is failed], [—]),) } else { fails.map(((a, b, c)) => ([#text(fill: red, weight: "bold")[#a]], [#b], [#c])) }, size: size)
#let score-table(size: 6pt) = tbl((1fr, auto, auto, auto, auto), ([Group 6 against V11 (one point per scored row)], [idea], [V11], [tie], [open FAILs]), (
  ([#winners.pairs().map(((k, w)) => k + " " + w).join(" · ") · R-06 history and R-12 (studied apart): not in this count], [*#score.idea*], [*#score.v11*], [*#score.tie*], [*#fails.len()*#if fails.len() > 0 [ (#fail-ids.join(", "))]]),
), size: size)
#let verify-list = (
  [the register's v11\_result for R-04 said "7.67 m²" (the idea's area on axes): corrected in S-3 from V11's own study on the branch work (#f2(v11.maid-clear.at(0) * v11.maid-clear.at(1)) m² clear)],
  [the maid room's 2.10 m with the real wall build-up (nothing to spare)],
  [the SBC 1101 section for the 6.5 m² room and the section number of the "room lit through another" rule; R-11: that SBC 1101 §303.1 counts an openable roof light as glazing AND as an opening to outside air (the base model code names skylights; the SBC text: to verify)],
  [the height of the dining ↔ living opening (#f2(dining-open) m wide: ≥ #f2(dining-open-need / dining-open) m high gives the #f1(dining-open-need) m² asked)],
  [every window height (assumed by type in data/windows\_idea.csv) and the men's majlis windows, at the facade stage],
  [V11's footprint method (its 318.77 m² is not reproduced by offsetting its outline); the envelope #f2(v11.envelope) m² taken as unchanged],
  [the sightlines from the guest side (R-15), the majlis AC (R-12), the hood's make-up air (R-17), the alarm panel's room (R-33)],
  [whether V11's adopted bedroom-1 bath met the hotel-layout criterion 3 (not re-read)],
  [the arched window heads (decision 39): the facade stage],
  [MOMAH's figures (6.5 m², 2.10 m, 75 %) in the ministry's text],
) + if req-diff != none { ([#req-diff],) } else { () }
#let req-table(size: 5.7pt) = tbl((auto, 0.9fr, auto, auto, 3fr), ([Req.], [Requirement (short, from the review)], [Idea], [V11], [Where it is met in the idea · evidence]),
  req.map(r => { let v = v11-R.find(q => q.at(0) == r.at(0)); ([*#r.at(0)*], v.at(1), st(r.at(1)), st(v11-st(r.at(0))), r.at(2)) }), size: size)
#let dec-table(size: 5.7pt) = tbl((auto, auto, 0.8fr, auto, 3fr, auto), ([Row], [Version], [V11's decision (the log's topic)], [Idea], [What replaced it, and by which step], [In the log]),
  dec-changed.map(d => ([#d.n], [#d.version], [#short-topic(d.topic)], if d.code == "R" { text(fill: red, weight: "bold")[REVERSED] } else { text(fill: amber, weight: "bold")[changed] }, d.note, if d.marked { [✓] } else { text(fill: red, weight: "bold")[no] })), size: size)
#let hab-table(size: 5.9pt) = tbl((auto, 1.6fr, auto, auto, auto, auto, 1.1fr), ([Floor], [Habitable room], [Clear m²], [Glazing m² · %], [Openable m² · %], [8 % / 4 %], [Remark]),
  hab-rows.map(r => ([#r.fl], r.label, [#f2(r.A)], [#f2(r.g) · #pc(r.g / r.A)], [#f2(r.o) · #pc(r.o / r.A)], if r.ok { vd("PASS") } else { vd("FAIL") }, [#r.note#if r.b > 0 [ (#f2(r.b) m² of borrowed glass not counted)]])), size: size)
#let code-rows = (
  ([Habitable rooms ≥ 6.5 m², ceilings (#sbc.rooms)], [the least habitable room is the maid room, #f2(min-hab) m² clear; ceilings ≈ 3.1 m, the kitchen's +2.95, the men's majlis soffit +3.25 (T-04, T-06)], "met", v11-C.at(0).at(2)),
  ([Light ≥ 8 %, openable ≥ 4 % (#sbc.light)], [the table below: #hab-rows.filter(r => r.ok).len() of #hab-rows.len() pass; R-11 (owner): the men's majlis #pc(majlis-l.g / majlis-l.A) / #pc(majlis-l.o / majlis-l.A) with its 4.00 m high south window\; the kids' room #pc(kids-l.g / kids-l.A) / #pc(kids-l.o / kids-l.A) with its openable roof light (a roof light as glazing and as an opening to outside air: to verify in the SBC text)\; the dining is lit through its #f2(dining-open) m opening only (its height: to verify)], if r11-fail { "NOT met" } else { "met" }, v11-C.at(1).at(2)),
  ([Escape openings (#sbc.escape)], [E-03: 5 / 5 sleeping rooms by V11's method and by §310, with the schedule's heights; the kids' room is not a sleeping room], "met", v11-C.at(2).at(2)),
  ([Smoke and heat alarms (SBC 1101 §314 ✓)], [E-03: the marks complete on both plans], "met", v11-C.at(3).at(2)),
  ([Egress and the stair (#sbc.stair)], [E-02 PASS: riser 0.164, going 0.30, flights 1.21, headroom 2.14 with the finish; one open stair: the residual risk as V11], "met", v11-C.at(4).at(2)),
  ([Drainage (#sbc.plumbing)], [M-01, M-08: two inside stacks; waterproofing over the powder room, the office and the riwaq; access panels to draw], "met on paper", v11-C.at(5).at(2)),
  ([Ventilation (SBC 1101 §303.5 ✓ intakes ≥ 3 m from sources; ASHRAE 62.2 as V11)], [M-06: 368 m³/h normal, 754 with guests, the fan 900 m³/h (R-8; R-12: studies/air\_system.typ carries it, its checks pass)], "partly", v11-C.at(6).at(2)),
  ([Energy (#sbc.energy)], [nothing specified in either design: no insulation, no glazing specification, no heating], "NOT met", v11-C.at(7).at(2)),
  ([MOMAH: the built ratio ≤ 75 %, the maid room (#sbc.momah)], [the outline on its outer faces #f2(footprint) m² over the envelope #f2(v11.envelope) m² = *#pc(ratio)* (V11 #f2(v11.footprint) m², 48 %); the maid room at the minimum (R-04); the parking as V11], "partly", v11-C.at(9).at(2)),
  ([ISO 21542 / ageing in place: doors 0.85, corridors 1.2, turning 1.5, level showers, a lift], [route doors 0.85 ✓; the baths 0.70 / 0.80 (the owner's sizes); routes 1.0, no spare (V11's gallery 1.405); level showers upstairs only; the lift at construction], "partly", v11-C.at(11).at(2)),
)
#let code-table(size: 5.9pt) = tbl((1.25fr, 2fr, auto, auto), ([Rule / practice (the reference and where it was read)], [What the idea shows], [Idea], [V11]), code-rows.map(c => (c.at(0), c.at(1), [*#c.at(2)*], [*#c.at(3)*])), size: size)
#let sched-table(size: 5.9pt) = tbl((1fr, auto, auto, auto), ([On axes, m²], [Idea], [V11], [Idea − V11]), sched.map(((l, a, b)) => (l, [#f2(a)], [#f2(b)], [#if a >= b [+]#f2(a - b)])), size: size)
#let bt-table(size: 5.9pt) = tbl((auto, auto, auto, auto, 1fr), ([Room], [On axes], [Clear], [Result], [The tool's output]), range(bt.len()).map(i => { let b = bt.at(i); ([#b.at(0)], [#f2(room(FF, b.at(0)).area)], [#f2(bt-clear.at(i))], vd(b.at(1)), [free floor #f2(b.at(2)) m² · #b.at(3)]) }), size: size)
#let r02-table(size: 5.9pt) = tbl((1fr, auto), ([studies/ff\_family.typ: the check], [Result]), r02.map(((l, n)) => (l, if n == 0 { vd("PASS") } else { vd("FAIL (" + str(n) + ")") })), size: size)

// ---------- the register's rows (plain strings: read by `typst query` to fill data/study_register.csv); R-12 and the N3A rows are not here ----------
#let register-rows = (
  "R-01": (idea_result: "S-3 (23 Dec 2026): tools/bedroom_test.py updated to the idea (the outline, the rooms; the method unchanged) and run (4000 and 40000 trials): bedroom 1 (" + f2(bt-clear.at(0)) + " m² clear) PASS, bedroom 2 (" + f2(bt-clear.at(1)) + ") PASS, bedroom 3 (" + f2(bt-clear.at(2)) + ") PASS; bedrooms 1 and 3 also with the strip in front of their bath door kept free (an added rule, reported apart). The kids' room (" + f2(bt-clear.at(3)) + " m² clear, 3.3 × 4.0, no outside wall): no passing layout: a playroom, not a bedroom (E-03's condition).", verdict: verdicts.at("R-01") + W-txt("R-01")),
  "R-02": (idea_result: "S-3: studies/ff_family.typ's " + str(r02.len()) + " checks evaluated: " + str(fam.issues.len()) + " issues (" + str(FF.len()) + " rooms, " + str(fam.doors.len()) + " doors, " + str(fam.furniture.len()) + " pieces of furniture, " + str(fam.routes.len()) + " routes ≥ 1.0 m); its rooms equal data/rooms_ff.csv both ways (tools/check_idea.py).", verdict: verdicts.at("R-02") + W-txt("R-02")),
  "R-03": (idea_result: "S-3: studies/east_wing.typ brought to the idea's current state (its laundry and the block's north edge moved from y 0 to the north wall y −1.0 as the CSV; a current-state note; 7 pages kept; no room of the design moved): " + str(ew.issues.len()) + " issues, leftover " + f2(calc.abs(ew.leftover)) + " m², " + str(ew-equal) + " / " + str(ew-rooms.len()) + " rooms equal to data/rooms_gf.csv (the malqaf chamber is a block part, not a CSV room); guest_wing.typ: " + str(gw.issues.len()) + " issues, " + str(gw-equal) + " / " + str(gw.rooms-data.len()) + " rooms equal.", verdict: verdicts.at("R-03") + W-txt("R-03")),
  "R-04": (idea_result: "S-3: the maid room " + f3(wd(maid).at(0)) + " × " + f3(wd(maid).at(1)) + " on axes = " + f2(maid-w) + " × " + f2(maid-d) + " clear = " + f2(maid.clear) + " m² (≥ 6.5 by " + f2(maid.clear - 6.5) + " m², ≥ 2.10 by " + f2(maid-w - 2.10) + " m: nothing to spare; the wall build-up to verify); her own bath " + f2(maid-bath.clear) + " m² clear; the route yard → the outside door on the step wall → the service passage → her door, no family room crossed. V11 (work, studies/east_wing.typ): " + f2(v11.maid-clear.at(0)) + " × " + f2(v11.maid-clear.at(1)) + " clear = " + f2(v11.maid-clear.at(0) * v11.maid-clear.at(1)) + " m²; this register's v11_result said '7.67 m²' (the idea's area on axes): corrected in S-3.", verdict: verdicts.at("R-04") + W-txt("R-04")),
  "R-05": (idea_result: "S-3: V11's acceptance criteria re-listed from the archived study (the B4 table) and scored on the idea's bath (" + f2(b1-bath.area) + " m² on axes, " + f2(b1-bath.clear) + " clear, on the malqaf shaft's east face): (1) over service rooms only: met (the service passage and the chamber, the laundry, a " + f2(b1-over.maid) + " m² corner of the maid room; the chase beside it); (2) the bedroom ≥ 10 m² clear: met (" + f2(b1.clear) + "); (2′) a clean rectangle: met (" + f2(b1-main-clear.at(0)) + " × " + f2(b1-main-clear.at(1)) + " m main part); (3) the two doors on one line, the bed not seen: NOT met; (4) the escape window kept: met; (5) the structure: met (T-01). Bedroom 2 has no bath and the floor has no shared shower (the owner's choice, FF-19). V11: a compact bath " + f2(v11.bed.b1-bath) + " m² for bedroom 1 and a bath for each of bedrooms 2 and 3.", verdict: verdicts.at("R-05") + W-txt("R-05")),
  "R-06": (idea_result: "not redone (history): replaced by the idea's first floor (FF-4 … FF-22)", verdict: "— (history only; not scored)"),
  "R-07": (idea_result: "S-3: the south court " + f2(wd(court).at(0)) + " × " + f2(wd(court).at(1)) + " on axes = " + f2(court.area) + " m² (" + f2(court-clear.at(0)) + " × " + f2(court-clear.at(1)) + " clear) between the free room and the gym, an open parapet south, shared by the loggia, the free room and the gym; a first-floor terrace (owner, this stage). NO clerestory: the void is lit from the south only through the covered loggia (" + f2(wd(loggia).at(1)) + " m deep) and its " + f2(fold-w) + " m folding doors (L-01: no direct winter sun in the living). V11: the suite court " + f2(v11.rooms.suite-court) + " m², 2.5 m deep, private, in front of the clerestory, a mashrabiya south.", verdict: verdicts.at("R-07") + W-txt("R-07")),
  "R-08": (idea_result: "S-3: re-checked: no shower on the ground floor (the guest WC keeps its wall mixer of 11 Nov 2026, the maid bath its mixer and drain); the owner's 'not needed' still holds.", verdict: verdicts.at("R-08") + W-txt("R-08")),
  "R-09": (idea_result: "S-3, computed from the two CSVs: GF " + f2(gf-axes) + " m² on axes without the courtyard (" + f1(gf-clear) + " clear; V11 " + f2(v11.gf) + "), FF " + f2(ff-axes) + " without the south court (indoors " + f2(ff-indoor) + ", " + f1(ff-clear) + " clear; V11 " + f2(v11.ff) + "), the suite " + f2(suite) + " (V11 " + f2(v11.suite) + "). tools/schedule.py still reads V11's outline (outline-csv-gf): to point at outline-csv-gf-floor.", verdict: verdicts.at("R-09") + W-txt("R-09")),
  "R-10": (idea_result: "S-3: the 37 requirements re-traced on the idea: " + str(rc.met) + " met, " + str(rc.partly) + " partly, " + str(rc.not-met) + " not met (R-11 covered parking), " + str(rc.nv) + " not verifiable (V11: " + str(rc11.met) + " / " + str(rc11.partly) + " / " + str(rc11.not-met) + " / " + str(rc11.nv) + "). Better than V11: " + (if req-better.len() == 0 { "none" } else { req-better.join(", ") }) + ". Weaker: " + req-worse.join(", ") + ".", verdict: verdicts.at("R-10") + W-txt("R-10")),
  "R-11": (idea_result: "R-14 (28 Dec 2026, owner): the free room RE-CHECKED after its south window W-F25 was made 2.00 m wide (x 0.40–2.40, centred in the bay C7–C14; it was 2.50 m and stood on the column C14), the same height and type: glazing " + pc(free-l.g / free-l.A) + " / openable " + pc(free-l.o / free-l.A) + " of its " + f2(free-l.A) + " m² clear, " + (if free-l.ok { "PASS" } else { "FAIL" }) + ". The family entrance: the side light W-G15 is removed and the door's leaf is glazed (obscure safety glass): the stair and the lobby are not habitable rooms, no light rule applies to them. R-12 (24 Dec 2026, owner): the suite bedroom RE-CHECKED after its west window W-F13 moved 0.80 m south (now y 14.80–15.60, 0.10 m clear of the column C5 that stood in it): the same 0.80 × 1.50 m casement, the same glass and openable area: glazing " + pc(suite-l.g / suite-l.A) + " / openable " + pc(suite-l.o / suite-l.A) + " of its " + f2(suite-l.A) + " m² clear, " + (if suite-l.ok { "PASS as before" } else { "FAIL" }) + ". R-11 (24 Dec 2026, owner): APPLIED: the men's majlis's high south window is 4.00 m long (x 4.60–8.60, sill 1.80, head 2.90, sliding, half openable; it was 2.60 m at x 3.60–6.20 and crossed the column C20; now in the bay between C20 and C29): glazing " + pc(majlis-l.g / majlis-l.A) + " / openable " + pc(majlis-l.o / majlis-l.A) + " of its " + f2(majlis-l.A) + " m² clear (S-3: 5.3 % / 2.6 %). The kids' room has an OPENABLE ROOF LIGHT 1.20 × 1.20 m (W-R01; an RC kerb 0.30 above the roof finish with flashing, an insect screen, solar-control glass and a shade): " + pc(kids-l.g / kids-l.A) + " / " + pc(kids-l.o / kids-l.A) + " of its " + f2(kids-l.A) + " m² clear (S-3: no opening to outside air; a roof light as glazing and as an opening to outside air under SBC 1101 §303.1: to verify). S-3: rooms ≥ 6.5 m²: met (the least " + f2(min-hab) + "). Light ≥ 8 % / openable ≥ 4 % (SBC 1101 §303.1) from data/windows_idea.csv (heights assumed by type): " + str(hab-rows.filter(r => r.ok).len()) + " of " + str(hab-rows.len()) + " habitable rooms pass" + (if r11-fail { " (FAIL: " + str(hab-fail.len()) + " rooms)" } else { "" }) + "; the dining is lit through its " + f2(dining-open) + " m opening only. Escape, alarms, the stair: met (group 3). SBC 701 and ventilation: on paper (group 4). SBC 602 energy: NOT met, as V11. The built ratio " + pc(ratio) + " (≤ 75 %). ISO 21542: partly.", verdict: verdicts.at("R-11") + W-txt("R-11")),
  "R-13": (idea_result: "S-3: the " + str(dec.len()) + " rows of data/decisions.csv read against the idea: " + str(dn("K").len()) + " still drawn, " + str(dn("C").len()) + " drawn differently, " + str(dn("R").len()) + " REVERSED (rows " + dn("R").map(d => str(d.n)).join(", ") + "), " + str(dn("H").len()) + " history inside V11, " + str(dn("V").len()) + " for the facade stage. " + str(dec-unmarked.len()) + " of the " + str(dec-changed.len()) + " changed rows are not yet marked in the log" + (if r13-fail { " (rows " + dec-unmarked.map(d => str(d.n)).join(", ") + "): to mark, a record only." } else { ". R-12 (24 Dec 2026, owner): the 24 rows that still read as V11's (2, 10, 15, 18, 19, 20, 21, 25, 27, 28, 30, 33, 35, 36, 40, 43, 50, 58, 59, 60, 61, 66, 70, 71) are MARKED in data/decisions.csv, each with the step that changed it and the reason; the old text kept after the mark; a record only, no design change. R-13 (28 Dec 2026, owner): row 61 (the outdoor kitchen) is re-marked REVERSED: the outdoor counter and the grill are removed from the design." }), verdict: verdicts.at("R-13") + W-txt("R-13")),
  "R-14": (idea_result: "R-13 (28 Dec 2026, owner): tools/check_idea.py (a fork; tools/check.py untouched) run on " + str(chk.docs) + " documents, the three DXFs and the 3D model: all compile, the presentation A3, the three room studies equal the two CSVs, the open items and the labels pass; " + n-prob + ": " + chk.problem + ". Left: " + chk.fix + ". " + chk.left + ".", verdict: verdicts.at("R-14") + W-txt("R-14")),
  "R-15": (idea_result: "S-3: the kitchen " + f2(room(GF, "Kitchen").area) + " m² on axes as drawn in studies/east_wing.typ: two parallel runs (" + f1(run-len(k-west)) + " and " + f1(run-len(k-east)) + " m) " + f2(k-gap) + " m apart (V11 " + f2(v11.runs-apart) + ") and a south run " + f1(k-south.at(2) - k-south.at(0)) + " m; no island; the sink under the courtyard window; both door swings clear of the counters (" + f2(k-door-gap) + " / " + f2(k-dining-gap-e) + " / " + f2(k-dining-gap-s) + " m). NO service door in the kitchen: " + f1(k-to-out) + " m through the service passage to the outside door on the step wall. Sink – hob – fridge " + f1(tri.sum()) + " m.", verdict: verdicts.at("R-15") + W-txt("R-15")),
)

// ---------- the Arabic summary ----------
#let ar-summary = {
  set text(lang: "ar", dir: rtl, font: ("Segoe UI", "Arial"))
  set par(leading: 0.55em)
  [*المجموعة 6 · الغرف (الدراسة S-3 على idea-frozen-6) — دراسة فقط، لا تغيير في التصميم.* \
  *R-01:* غرف النوم 1 و2 و3 تجتاز اختبار الطفلين (#f1(bt-clear.at(0)) / #f1(bt-clear.at(1)) / #f1(bt-clear.at(2)) م² صافي)؛ غرفة الأطفال لا تجتازه وليست غرفة نوم ← الفائز الفكرة. \
  *R-02 و R-03:* فحوص دراسة الدور الأول ودراستي الدور الأرضي كلها ناجحة والغرف مطابقة للجداول (تعادل)؛ دراسة الجناح الشرقي حُدّثت إلى الوضع الحالي. \
  *R-04:* غرفة العاملة #f2(maid-w) × #f2(maid-d) = #f2(maid.clear) م² صافي: على الحد الأدنى البلدي تمامًا بلا هامش ← الفائز V11. \
  *R-05:* حمام غرفة 1 يحقق معايير V11 عدا معيار «البابين على خط واحد»؛ غرفة 2 بلا حمام ولا دش مشترك في الدور (تعادل). \
  *R-07:* الفناء الجنوبي #f2(court.area) م² بلا نوافذ علوية للمعيشة ← الفائز V11. *R-08:* لا دش في الأرضي (تعادل). \
  *R-09:* الأرضي #f1(gf-axes) م² والأول #f1(ff-axes) م² على المحاور (أكبر من V11 بـ #f1(gf-axes - v11.gf) و #f1(ff-axes - v11.ff) م²). \
  *R-10:* المتطلبات: #rc.met متحققة، #rc.partly جزئيًا، #rc.not-met غير متحقق (V11: #rc11.met / #rc11.partly / #rc11.not-met) ← الفائز V11. \
  *R-11:* الإضاءة والتهوية الطبيعية: كل الغرف المعيشية تحقق 8 % / 4 % بعد R-11: نافذة مجلس الرجال العلوية الجنوبية بطول 4.00 م (#pc(majlis-l.g / majlis-l.A) / #pc(majlis-l.o / majlis-l.A))، ومنور سقف قابل للفتح 1.20 × 1.20 م فوق غرفة الأطفال (#pc(kids-l.g / kids-l.A) / #pc(kids-l.o / kids-l.A))؛ كود الطاقة غير متحقق كما في V11. \
  *R-13:* الفكرة تعكس #dn("R").len() قرارًا من قرارات V11 وتغيّر رسم #dn("C").len()؛ #if r13-fail [#dec-unmarked.len() منها غير مؤشَّر في سجل القرارات (FAIL)] else [R-12: كلها مؤشَّرة الآن في سجل القرارات مع السبب (24 صفًا أُضيفت)؛ R-13: الصف 61 (المطبخ الخارجي) صار «معكوسًا»]. \
  *R-14:* فحص الفكرة بعد R-13: كل الفحوص ناجحة (29 وثيقة وملفات DXF والنموذج الثلاثي)؛ أُزيل الكاونتر الخارجي والشواية بقرار المالك فنجح فحص المخطط العام (S-04). قبل ذلك: مشكلة واحدة (محسوبة في المجموعة 1). \
  *R-15:* المطبخ: صفّان متوازيان بينهما #f2(k-gap) م، بلا جزيرة، الحوض تحت نافذة الفناء، لكن لا باب خدمة في المطبخ ← الفائز V11. \
  *نتيجة المجموعة:* الفكرة #score.idea · V11 #score.v11 · تعادل #score.tie (R-06 تاريخي و R-12 يُدرس منفردًا). لم يُطبَّق أي إصلاح.]
}

// ================= PAGES =================
#set page(paper: "a3", flipped: true, margin: 10mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 7pt)
#set par(leading: 0.5em)
#text(16pt, weight: "bold", fill: accent)[Group 6 · rooms · V11.0 against the idea (S-3, 23 Dec 2026 · re-run after R-14, 28 Dec 2026)]
#h(8pt) #text(8pt, fill: gray)[Taif / Palm House · branch idea-ne-corner (S-3 on idea-frozen-6; the rows re-run on each later stage, the last R-12) · a study: every FAIL is reported with its smallest fix · V11's own criterion per row · the idea's numbers computed from the project's files · R-12 (the design review) is studied apart]
#v(3pt)
#H[Study by study (the group-6 rows of the register)]
#v(2pt)
#study-table(size: 6pt)
#v(3pt)
#grid(columns: (1.25fr, 1fr), column-gutter: 12pt,
  [#H[Open FAILs] #v(2pt) #fail-table(size: 6pt) #v(3pt) #H[The score] #v(2pt) #score-table(size: 6pt)],
  [#H[To verify] #v(2pt) #text(6pt)[#verify-list.enumerate().map(((i, v)) => [(#(i + 1)) #v]).join([ · ])] #v(3pt) #text(6pt)[#sbc-note]],
)
#pagebreak()
#grid(columns: (1fr, 1fr), column-gutter: 12pt,
  [
    #H[R-10 · the owner's requirements on the idea (V11's status from the review's § 1 beside it)]
    #v(2pt)
    #req-table(size: 5.6pt)
    #v(2pt)
    #text(6pt)[*Count:* the idea #rc.met met · #rc.partly partly · #rc.not-met not met · #rc.nv not verifiable; V11 #rc11.met · #rc11.partly · #rc11.not-met · #rc11.nv. "Met" means the files show it drawn or decided, as in V11's review. The owner's decisions of this stage are taken as given: the roof by a steel ladder and a hatch (maintenance only, no stair room), the roof for services only, the court over the men's majlis a first-floor terrace, the facades in V11's language.]
  ],
  [
    #H[R-13 · the V11 decisions the idea reverses or changes (data/decisions.csv, #dec.len() rows), for the owner's A / B]
    #v(2pt)
    #dec-table(size: 5.6pt)
    #v(2pt)
    #text(6pt)[*Still drawn (#dn("K").len()):* rows #dn("K").map(d => str(d.n)).join(", "). *History, already replaced inside V11 (#dn("H").len()):* rows #dn("H").map(d => str(d.n)).join(", "). *For the facade stage (#dn("V").len()):* #dn("V").map(d => [row #d.n (#d.note)]).join([; ]). "In the log" = the row of data/decisions.csv already says what the idea did; *no* = the row still reads as V11's decision.]
  ],
)
#pagebreak()
#grid(columns: (1.08fr, 1fr), column-gutter: 12pt,
  [
    #H[R-11 · codes and practice (the review's § 2, re-run)]
    #v(2pt)
    #code-table(size: 5.9pt)
    #v(3pt)
    #H[R-11 · light and air per habitable room (data/windows\_idea.csv: #wins.len() windows, heights assumed by type)]
    #v(2pt)
    #hab-table(size: 5.9pt)
    #v(2pt)
    #text(6pt)[Glazing and openable area to outside air, to the courtyard, the void or the covered liwan and loggia; internal glazed panels are not counted. The floor is the clear area. The dining (#f2(dining.clear) m² clear) is counted with the living as one space: by the rule for a room lit through another its opening must be ≥ #f1(dining-open-need) m² and permanently open.]
    #v(3pt)
    #block(width: 100%, inset: 5pt, stroke: 0.3pt + luma(180), fill: rgb("#f3f1ea"), text(7.6pt)[#ar-summary])
  ],
  [
    #H[R-09 · the schedule against V11 (on axes; computed from the two CSVs · V11 from the branch work)]
    #v(2pt)
    #sched-table(size: 5.9pt)
    #v(3pt)
    #H[R-01 · tools/bedroom\_test.py on the idea's first floor]
    #v(2pt)
    #bt-table(size: 5.9pt)
    #v(3pt)
    #H[R-02 · the first-floor study's checks]
    #v(2pt)
    #r02-table(size: 5.9pt)
    #v(3pt)
    #H[R-14 · tools/check\_idea.py]
    #v(2pt)
    #text(6.2pt)[A fork of tools/check.py for the idea (check.py itself still describes V11). One DOCS list at its top; it compiles into a temporary folder, never into output/. Parts: (1) every document compiles and shows its own "checks passed" line, a WARNING or CHECKS FAILED block is a problem; (2) the presentation A3 with its expected number of sheets (the constant PRESENTATION\_SHEETS); (3) guest\_wing and east\_wing against data/rooms\_gf.csv; (4) ff\_family against data/rooms\_ff.csv, both ways; (5) the open items and the old labels (the register is left out of the label scan, as decisions.csv is: both cite the archived studies by their versions). *R-12:* (6) the three DXFs rebuilt in the temporary folder and read back (rooms and areas = the two CSVs, windows = data/windows\_idea.csv, the shear walls = studies/structure.typ, the roof's outline = the idea's) and compared with output/; (7) the 3D model rebuilt for the idea and its own checks run. *Result (28 Dec 2026, after R-13):* #chk.ok-docs of #chk.docs documents clean; #n-prob: #chk.problem.]
  ],
)
#metadata(score-line) <scores>
#metadata(register-rows) <register-rows>   // read by `typst query` to fill data/study_register.csv (idea_result, verdict): nothing retyped by hand
