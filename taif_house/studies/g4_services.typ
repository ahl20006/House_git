// g4_services.typ · Taif / Palm House · V11-idea · GROUP 4 · SERVICES (S-2, 21 Dec 2026, branch idea-ne-corner, on the tag idea-frozen-3) · CHECK and REPORT only, NO design change (compile THIS file; presentation.typ imports the tables)
// The group-4 rows of data/study_register.csv on the idea as frozen at R-6, with V11's own criteria: REDO M-01 (plumbing stacks), M-03 (the nine air checks), M-08 (the east stack), M-09 (hood / gas);
// RE-COMPARE M-02 (the malqaf's breeze path), M-05 (the outlet); CARRY OVER M-06 (the air rate RE-SIZED for the idea's own area and volume), M-07, M-10; M-04 history only.
// N-3a: the malqaf chamber and the laundry door, three options K / L / A compared with the re-sized rate: NONE is applied (the owner decides).
// The idea's numbers are READ from data/rooms_gf.csv, data/rooms_ff.csv and design_gf.typ (site-boxes, tower-csv); V11's results are typed once from the branch `work` (studies/air_system.typ,
// docs/AIR_SYSTEM.md, data/rooms_*.csv, design_gf.typ, studies/site_plan.typ; read 21 Dec 2026). The openings on the east wall are typed from presentation.typ gf-windows / gf-doors (frozen at R-6).
// EVERY size and flow here is ASSUMED, for the MEP / plumbing engineer: compiling this study is not engineering approval.
// Saudi Building Code: the code texts could not be opened (sbc.gov.sa unreachable); the marks say how far each reference was verified (see `sbc-note`). No clause number is invented.
#import "@preview/cetz:0.4.2"
#import "../design_gf.typ": site-boxes, tower-csv, shift
#import "../base.typ": lane

// ---------- small helpers ----------
#let accent = rgb("#2f6b4f"); #let red = rgb("#b5452f"); #let amber = rgb("#c25b00"); #let blue = rgb("#1f4e79"); #let ink = rgb("#3d4a45")
#let f2(v) = { let r = calc.round(v, digits: 2); let s = str(r); if not s.contains(".") { s + ".00" } else if s.split(".").at(1).len() == 1 { s + "0" } else { s } }
#let f1(v) = { let s = str(calc.round(v, digits: 1)); if s.contains(".") { s } else { s + ".0" } }
#let f0(v) = str(int(calc.round(v)))
#let fm(v) = { let s = str(calc.round(v, digits: 3)); if not s.contains(".") { s + ".0" } else { s } }   // a length to the millimetre, no padding
#let vd(s) = text(fill: if s.starts-with("PASS") { accent } else if s.starts-with("FAIL") { red } else if s.starts-with("CHECK") { amber } else { ink }, weight: "bold", s)
#let area(P) = calc.abs(range(P.len()).map(i => { let a = P.at(i); let b = P.at(calc.rem(i + 1, P.len())); a.at(0) * b.at(1) - b.at(0) * a.at(1) }).sum()) / 2
#let parse-pts(s) = s.split(";").map(t => t.trim()).filter(t => t != "").map(t => { let v = t.split(" ").filter(u => u != ""); (float(v.at(0)), float(v.at(1))) })
#let read(path) = csv(path, row-type: dictionary).filter(r => r.name != "" and not r.name.starts-with("#")).map(r => {
  let P = if r.pts.trim() != "" { parse-pts(r.pts) } else {
    let x = float(r.x); let y = float(r.y); let w = float(r.w); let d = float(r.d)
    ((x - w / 2, y - d / 2), (x + w / 2, y - d / 2), (x + w / 2, y + d / 2), (x - w / 2, y + d / 2)) }
  (name: r.name, colour: r.colour, P: P, area: area(P)) })
#let GF = read("../data/rooms_gf.csv")
#let FF = read("../data/rooms_ff.csv")
#let room(L, n) = L.find(r => r.name.starts-with(n))
#let bb(r) = (calc.min(..r.P.map(p => p.at(0))), calc.min(..r.P.map(p => p.at(1))), calc.max(..r.P.map(p => p.at(0))), calc.max(..r.P.map(p => p.at(1))))
#let ov(a, b) = calc.max(0, calc.min(a.at(2), b.at(2)) - calc.max(a.at(0), b.at(0))) * calc.max(0, calc.min(a.at(3), b.at(3)) - calc.max(a.at(1), b.at(1)))   // the overlap of two boxes (m²)
#let d2(a, b) = calc.sqrt(calc.pow(a.at(0) - b.at(0), 2) + calc.pow(a.at(1) - b.at(1), 2))
#let d3(a, b) = calc.sqrt(calc.pow(a.at(0) - b.at(0), 2) + calc.pow(a.at(1) - b.at(1), 2) + calc.pow(a.at(2) - b.at(2), 2))
#let seg-box(x, y0, y1, b) = { let dx = calc.max(b.at(0) - x, 0, x - b.at(2)); let dy = calc.max(b.at(1) - y1, 0, y0 - b.at(3)); calc.sqrt(dx * dx + dy * dy) }   // a wall opening on the line x (y0 … y1) to a box

// ---------- the Saudi Building Code references: how far each one was verified ----------
#let sbc-note = [*SBC references (the 2018 edition's numbering; the house's mechanical, gas and plumbing clauses are in SBC 1102, the planning clauses in SBC 1101).* ✓ = the section and its figure read in the official inspectors' guide to SBC 1101 / 1102 (Jeddah municipality, 2023) or in the ministry's "Requirements for residential buildings" (MoMRAH, 2024) · (b) = the figure read only in the base model code (IRC / IMC / IPC / IFC 2015); the SBC number or value is *to verify* · (n) = *not verified* (title only, or not found). The code texts themselves (sbc.gov.sa) could not be opened; the 2024 edition of SBC 1101 / 1102 / 602 was not read. The MEP engineer confirms every clause.]

// ================= M-06 · the air rate RE-SIZED for the idea (V11's formula, studies/air_system.typ on `work`) =================
#let cond-gf = GF.filter(r => r.colour != "court").map(r => r.area).sum()                       // the malqaf chamber is not a room row; the courtyard with its north liwan is outdoors
#let cond-ff = FF.filter(r => r.colour not in ("open", "void")).map(r => r.area).sum()          // the loggia (open) and the south court (void) are outdoors
#let conditioned = cond-gf + cond-ff                                                             // m² on the wall centre lines
#let cond-clear = conditioned * 0.92                                                             // V11's factor for the clear floor
#let v11-rate = (clear: 470, bedrooms: 5, normal: 330, boost: 705, fan: 750, majlis: 46.6)        // work: docs/AIR_SYSTEM.md, studies/air_system.typ (m², m³/h)
#let bedrooms = 5                                                                                // the suite, bedrooms 1–3, the kids' room (V11's count)
#let sleeping = 6                                                                                // + the maid's room (the larger figure is used for the size)
#let qn(b) = 0.15 * cond-clear + 3.5 * (b + 1)                                                   // L/s · ASHRAE 62.2 (V11's basis)
#let guests = 24
#let majlis-clear = room(GF, "Men's majlis").area * 0.93
#let q-majlis = 3.8 * guests + 0.3 * majlis-clear                                                // L/s · ASHRAE 62.1 assembly (V11's basis)
#let q-normal = qn(sleeping)
#let q-boost = q-normal + q-majlis
#let fan-prev = 750   // V11's fan; 0.5 % short of the idea's boost since R-7
#let fan-q = 900   // R-8 (22 Dec 2026, owner): the next fan size up, in the same cabinet
#let fan-next = 900                                                                              // m³/h, the next size: proposed for the MEP engineer
#let fan-margin = (fan-q - q-boost * 3.6) / (q-boost * 3.6)
#let fan-short = fan-margin < 0   // R-7 (22 Dec 2026): the two 0.50 m projections add ≈ 16 m² of first floor: the 750 m³/h fan no longer covers the boost: said plainly, check 7 computed
#let fan-txt = if fan-short { "is " + f1(-fan-margin * 100) + " % SHORT of it (" + f0(q-boost * 3.6 - fan-q) + " m³/h) since R-7 (22 Dec 2026: the first floor grew by the two 0.50 m projections)" } else { "covers it with " + f1(fan-margin * 100) + " % spare" }
#let fan-fail-txt = if fan-short { " FAIL 7 (since R-7): the " + str(fan-q) + " m³/h fan is " + f1(-fan-margin * 100) + " % short of the " + f0(q-boost * 3.6) + " m³/h boost: the next size (≈ " + str(fan-next) + " m³/h) in the same cabinet." } else { "" }
#let face-v(q) = q / 3600 / (0.5 * 0.5)                                                          // m/s on the 500 × 500 filters
#let riser-v(q, d) = q / 3600 / (calc.pi * d * d / 4)
#let storey = 3.30                                                                               // m, floor to slab soffit (3.60 less 0.30); the gypsum ceilings lower it locally
#let dh = room(GF, "Living (double height)").area
#let volume = cond-clear * storey + dh * 0.92 * 3.60                                             // m³, approximate
#let q-ach = 0.35 * volume                                                                       // m³/h · base IMC 2015 Table 403.3.1.1 (SBC 501: to verify)
#let irc-rate = (57, 50)                                                                         // L/s · base IRC 2015 Table M1507.3.3(1), 418–557 m²: 6–7 bedrooms, 4–5 bedrooms (SBC 1102 §1507.3: to verify)
#let wet-rooms = 7                                                                               // GF: the powder room's WC, the guest WC, the maid bath · FF: the suite bath, bath 3, bath 1, the family WC
#let q-extract = wet-rooms * 9.0                                                                 // L/s continuous (SBC 1102 Table 15-5: 0.009 m³/s per bath / WC)

// ================= M-02 / M-03 / M-05 · the breeze chain (V11's chain, the same coefficients; the head F3 of V10 ASSUMED over the idea's shaft: the roof is S-3) =================
#let rho = 1.15; #let dCp = 0.8; #let a-ref = 0.10; #let louvre-free = 0.6; #let zeta-v93 = 1.5026
#let slot-free = 0.2 * (1.4 - 0.1) + calc.pi * 0.01 / 2
#let head-free = 5 * slot-free * 0.9                                                             // the windward long face: 5 slots, a bird mesh
#let riser = 0.12
#let shaft-clear = 1.2 * 0.8                                                                     // studies/ff_family.typ: the air tower 1.4 × 1.0 on the centre lines
#let breeze-area = shaft-clear - riser
#let zeta(of) = 3.0 * calc.pow(a-ref / head-free, 2) + (1.0 + 0.02 * 3.8 / 0.95 + 1.5) * calc.pow(a-ref / breeze-area, 2) + 2.5 * calc.pow(a-ref / of, 2)
#let breeze(w, h) = { let of = w * h * louvre-free; let z = zeta(of); let v = 21.0 / 3.6 * 1.04; let dp = 0.5 * rho * v * v * dCp; let vr = calc.sqrt(2 * dp / (rho * z))
  (w: w, h: h, free: of, q: vr * a-ref, v: vr * a-ref / of, gross: vr * a-ref / (w * h), gain: calc.sqrt(zeta-v93 / z)) }
#let v-limit = 2.5                                                                               // m/s at the louvres' free area (V11's check 8; the project's own figure: no code rule found)
#let v11-br = breeze(1.4, 1.0)                                                                   // V11: the outlet 1.4 × 1.0 (H2)
#let r7-br = breeze(1.2, 1.0)   // the outlet before R-8
#let idea-br = breeze(0.8, 1.4)   // R-8 (owner: N-3a option A applied): the outlet 0.8 wide × 1.4 high

// ================= N-3a · the malqaf chamber and the laundry door: K / L / A (CSV metres; NOTHING applied) =================
#let gap-n = 4.425                 // the step wall's inner face (the outer wall on y 4.30, 0.25 thick): the north end of the door's place on x 10.775
#let lw = 10.675 - 9.05            // 1.625: the clear width of the laundry and of the chamber
#let ln = -0.875                   // the laundry's north inner face
#let cs = 6.4                      // the chamber's south inner face
#let clear-of(gap) = gap - 0.15    // the E-05 measure (studies/g3_escape.typ): a frame of 0.05 each side, the open leaf 0.05
#let door-rule = 0.85
#let need-full = 2.3               // m² clear, V11's check 1: the dust trap, the filter cabinet + fan + silencer, the cooler's space, a standing place
#let foot = (trap: 0.8 * 0.7, cab: 0.45 * 0.6, cooler: 0.8 * 0.7, stand: 0.6 * 0.7)
#let need-dry = foot.trap + foot.cab + foot.stand            // the footprints WITHOUT the cooler (edge to edge)
#let need-net = need-dry + foot.cooler                       // the four footprints edge to edge (no working clearance)
#let K = (cham: lw * 1.2, depth: 1.2, gap: 5.0 - gap-n, drawn: 0.55, out: breeze(1.2, 1.0), laundry: (lw, 5.0 - ln))
#let Ls(s) = (cham: lw * (1.2 + s), depth: 1.2 + s, gap: 5.0 - s - gap-n, out: breeze(1.2, 1.0), laundry: (lw, 5.0 - s - ln))   // the chamber's north wall moved north by s
#let L = Ls(0.45); #let L40 = Ls(0.40); #let L50 = Ls(0.50)
#let s-min = need-full / lw - 1.2                                                              // the least move north that reaches 2.3 m²
#let A-face = 5.425                // the chamber wall's north face: a 0.15 wall on beam B-C's axis y 5.5 (N-3a assumed 0.20: face 5.40, the gap 0.975)
#let A-in = 5.575
#let A = (cham: lw * (cs - A-in), depth: cs - A-in, gap: A-face - gap-n, out: breeze(0.8, 1.0), out2: breeze(0.8, 1.4), laundry: (lw, A-face - ln))
#let A-n3a = (cham: lw * 0.8, gap: 0.975)                                                      // as N-3a drew it (a 0.20 wall)
#let arm = (w: 9.70 - 9.05, y: 4.0, len: A-in - 4.05, leg: 10.675 - 9.80)                      // L′: a north arm on the west side: a 0.10 partition on x 9.75 and on y 4.0
#let Lp = (cham: A.cham + arm.w * arm.len, gap: A.gap, out: breeze(1.2, 1.0), main: (lw, 3.95 - ln), leg: (arm.leg, A-face - 3.95))
#let Lp-laundry = Lp.main.at(0) * Lp.main.at(1) + Lp.leg.at(0) * Lp.leg.at(1)
#let row-len = 4.0                 // the laundry's row on its west wall: washer 0.65 + dryer 0.65 + sink 0.5 + the folding counter 2.0 + two gaps (studies/east_wing.typ)

// ================= M-01 / M-08 · the wet rooms and the stacks =================
#let ff-wet = ("Suite bath", "Bedroom 3 bath", "Family WC", "Family WC basin", "Bedroom 1 bath").map(n => FF.find(r => r.name == n))
#let b-laundry = bb(room(GF, "Laundry")); #let b-powder = bb(room(GF, "Family powder room")); #let b-maid = bb(room(GF, "Maid room")); #let b-mbath = bb(room(GF, "Maid bath")); #let b-kitchen = bb(room(GF, "Kitchen")); #let b-office = bb(room(GF, "Office")); #let b-riwaq = (2.75, 6.9, 4.25, 18.0)
#let b-chamber = (tower-csv.at(0).at(0), tower-csv.at(0).at(1), tower-csv.at(2).at(0), tower-csv.at(2).at(1))
#let b-kitchen-parts = ((8.95, 7.9, 11.975, 15.0), (11.975, 9.3, 14.3, 15.0))   // the kitchen's L as two boxes (data/rooms_gf.csv)
#let over(r) = { let b = bb(r); (wet: ov(b, b-laundry) + ov(b, b-powder) + ov(b, b-mbath), powder: ov(b, b-powder), dry: ov(b, b-office) + ov(b, b-riwaq), chamber: ov(b, b-chamber), maid: ov(b, b-maid), kitchen: b-kitchen-parts.map(k => ov(b, k)).sum(), area: r.area) }
#let wet-over = ff-wet.map(r => (r.name, over(r)))
#let sb = wet-over.at(0).at(1)   // R-8: the suite bath (x 0–3.55 × y 7.9–10.4): over the powder room, and over the office's north end and the riwaq (dry)
#let ff-wet-area = ff-wet.map(r => r.area).sum()
#let over-kitchen = wet-over.map(w => w.at(1).kitchen).sum()
#let over-maid = wet-over.map(w => w.at(1).maid).sum()
#let over-chamber = wet-over.map(w => w.at(1).chamber).sum()
#let v11-wet = (rooms: 6, over-kitchen: ov((10.3, 8.0, 13.311, 10.45), (8.95, 6.5, 13.311, 13.0)) + ov((10.3, 6.5, 11.5, 8.0), (8.95, 6.5, 13.311, 13.0)) + ov((11.5, 5.6, 13.311, 8.0), (8.95, 6.5, 13.311, 13.0)), stacks: 3)   // work: the suite bath, the suite WC and bedroom 1's bath over the kitchen
#let chase = (10.3, 3.8, 10.7, 4.2)                          // studies/ff_family.typ: the pipe chase 0.3 × 0.4, GF → roof, in the family WC's south-east corner
#let chase-c = ((chase.at(0) + chase.at(2)) / 2, (chase.at(1) + chase.at(3)) / 2)
#let west-stack = (0.2, 9.7)                                 // studies/guest_wing.typ: the stack in the WC compartment's south-west corner, shared with the suite bath above
#let run-bath3 = chase-c.at(1) - bb(ff-wet.at(1)).at(1)      // the longest branch: bath 3's north end to the chase
#let run-sink = 14.3 - 9.35                                  // the kitchen sink (west wall, under the courtyard window) to the east wall
#let v11-run-sink = 13.311 - 9.35

// ================= M-03 / M-09 · positions (CSV x, y, level) =================
#let shaft-c = (9.65, 6.0)                                   // the centre of the shaft over the chamber
#let head-z = 11.2                                           // the sill of the head's openings (V10's head F3, ASSUMED kept: the roof is S-3)
#let inlet-z = 7.6                                           // the filtered path's inlet under the head's overhang (V10)
#let hood-out = (14.3, 11.5, 2.2)                            // the hob on the east wall (studies/east_wing.typ: CSV x 13.575–14.175 × y 11.0–12.0), its outlet through the wall
#let lpg = { let b = site-boxes.find(s => repr(s.at(4)).contains("LPG")); (b.at(0), b.at(1), b.at(2), b.at(3)) }
#let grill = { let b = site-boxes.find(s => repr(s.at(4)).contains("grill")); (b.at(0), b.at(1), b.at(2), b.at(3)) }
#let screen = { let b = site-boxes.find(s => repr(s.at(4)).contains("screen")); (b.at(0), b.at(1), b.at(2), b.at(3)) }
#let east = 14.3
#let east-openings = (   // presentation.typ gf-windows / gf-doors (R-6): on the east wall x 14.3 and the step wall y 4.3
  ("the maid room's ESCAPE casement", 7.9, 9.04), ("the maid room's window", 6.6, 7.15), ("the maid bath's window", 4.6, 5.1), ("the kitchen's east window", 13.2, 14.4), ("the hood's outlet", 11.0, 12.0))
#let lpg-rule = 1.5; #let lpg-rule-ign = 3.0
#let lpg-d = east-openings.map(((n, a, b)) => (n, seg-box(east, a, b, lpg)))
#let lpg-min = lpg-d.sorted(key: d => d.at(1)).first()
#let lpg-fail = lpg-d.filter(d => d.at(1) < lpg-rule - 1e-6)
#let lpg-move = lpg-rule - lpg-min.at(1)
#let lpg-grill = { let dx = calc.max(grill.at(0) - lpg.at(2), 0, lpg.at(0) - grill.at(2)); let dy = calc.max(grill.at(1) - lpg.at(3), 0, lpg.at(1) - grill.at(3)); calc.sqrt(dx * dx + dy * dy) }
#let v11-lpg = 15.35 - 13.311                                // work: the cabinet's west face to the east wall's line (the service door, the kitchen window)
#let lpg-c = ((lpg.at(0) + lpg.at(2)) / 2, (lpg.at(1) + lpg.at(3)) / 2, 0.0)
// R-9 (22 Dec 2026, owner): M-09 re-run on V11's WHOLE list (studies/site_plan.typ): every opening of the house, the grill (≥ 3 m), the lane boundary (≥ 1.5 m); the manhole is not placed for the idea
#let service-door = (y: 4.3, x0: 10.95, x1: 11.95)   // the outside (service) door on the step wall (studies/g3_escape.typ)
#let pt-box(p, b) = { let dx = calc.max(b.at(0) - p.at(0), 0, p.at(0) - b.at(2)); let dy = calc.max(b.at(1) - p.at(1), 0, p.at(1) - b.at(3)); calc.sqrt(dx * dx + dy * dy) }
#let lpg-service = calc.min(..range(21).map(k => pt-box((service-door.x0 + (service-door.x1 - service-door.x0) * k / 20, service-door.y), lpg)))
#let lpg-site = (lpg.at(0) + shift.at(0), lpg.at(1) + shift.at(1), lpg.at(2) + shift.at(0), lpg.at(3) + shift.at(1))   // the site frame = the CSV frame + shift (base.typ's lane is in the site frame)
#let lpg-lane = calc.min(..range(lane.len() - 1).map(i => calc.min(..range(401).map(k => pt-box((lane.at(i).at(0) + (lane.at(i + 1).at(0) - lane.at(i).at(0)) * k / 400, lane.at(i).at(1) + (lane.at(i + 1).at(1) - lane.at(i).at(1)) * k / 400), lpg-site)))))
#let lpg-manhole = pt-box((15.3, 11.9), lpg)   // S-3 (23 Dec 2026): the east manhole is placed for the idea at CSV (15.30, 11.90) in studies/site_plan.typ (was V11's place (14.3, 13.5), on the idea's east wall line) · V11's east manhole (studies/site_plan.typ manhole-e), NOT redrawn for the idea's east wall: to verify
#let lpg-ok = lpg-fail.len() == 0 and lpg-service >= lpg-rule - 1e-6 and lpg-grill >= lpg-rule-ign - 1e-6 and lpg-lane >= lpg-rule - 1e-6
#let lpg-col = if lpg-ok { rgb("#2f6b4f") } else { rgb("#b5452f") }
#let hood-window = 13.2 - 12.0                               // the hood's outlet to the kitchen's east window, along the wall
#let sep = (
  ("the head ↔ the kitchen hood's outlet", d3((..shaft-c, head-z), hood-out), 4.6),
  ("the filtered inlet ↔ the hood's outlet", d3((..shaft-c, inlet-z), hood-out), 4.6),
  ("the filtered inlet ↔ the LPG cabinet", d3((..shaft-c, inlet-z), lpg-c), 4.6),
)
#let vent-plan = d2(shaft-c, chase-c)                        // the chase's vent, if it rises where the chase stands, to the centre of the head (plan)
#let q-hood = 300                                            // m³/h, V11's hood make-up air (kept)

// ---------- the nine checks of studies/air_system.typ on the idea ----------
#let chk = (
  ("1", [the foot chamber ≥ #f1(need-full) m² clear (the dust trap, the filter cabinet + fan + silencer, the cooler's space 0.8 × 0.7, a standing place)], [2.36 m² (1.2 × 1.97)], [*R-8 (owner: N-3a option A applied):* #f2(A.cham) m² (1.625 × #fm(A.depth)): a DRY EQUIPMENT ROOM: the trap, the cabinet and a standing place need #f2(need-dry) m²; the cooler is at the malqaf's head on the roof. Against V11's full #f1(need-full) m² (with the cooler) it is #f0(A.cham / need-full * 100) %], if A.cham >= need-dry { "PASS" } else { "FAIL" }),
  ("2", [the shaft's breeze part ≥ 0.54 m² beside the sealed riser], [0.84 m²], [#f2(breeze-area) m² (the shaft 1.2 × 0.8 clear less the riser #f2(riser))], "PASS"),
  ("3", [the outlet ≥ 0.6 m² free and the chamber's door ≥ 0.9 m], [0.84 m² free; a 1.0 m door straight from the covered strip], [the outlet 0.8 × 1.4: #f2(idea-br.free) m² free · *R-8:* the laundry's opening is 0.90 with no door leaf; the chamber's door 0.80 from the laundry (0.65 clear): enough for the filter cabinet 0.45 × 0.60 and the fan; V11's 0.9 m was for the cooler, which is no longer brought in], if idea-br.free >= 0.6 { "PASS" } else { "FAIL" }),
  ("4", [the head's openings above the roof's recirculation bubble (≈ +11.4)], [sill +11.20, PASS], [the head is not drawn for the idea (S-3: studies/g7\_roof.typ proposes it over the idea's shaft): V10's head assumed], "CHECK"),
  ("5", [the head on the 20 cm module], [PASS], [as 4: the same head assumed over the idea's shaft (1.4 × 1.0 on the centre lines, as V11's)], "CHECK"),
  ("6", [every separation of the head and the filtered inlet from the exhausts], [7 of 7 met], [the hood's outlet #f1(sep.at(0).at(1)) m and #f1(sep.at(1).at(1)) m (≥ 4.6), the LPG cabinet #f1(sep.at(2).at(1)) m (≥ 4.6): met · NOT placed yet: the roof's condensers, the two stacks' vents and the three bath extracts "ducted up beside the malqaf": the chase stands #f1(vent-plan) m in plan from the head's centre, so its vent and the extracts must be led ≥ 3 m away], "CHECK"),
  ("7", [the fan covers the boost with loaded filters], [705 of 750 m³/h (6 % spare)], [#f0(q-boost * 3.6) m³/h needed with the re-sized rate: *R-8 (owner): the next size, #fan-q m³/h*, #fan-txt (the #fan-prev m³/h fan was 0.5 % short since R-7)], if fan-short { "FAIL" } else { "PASS" }),
  ("8", [the breeze ≥ 3 × the V9.3 system; the outlet's air speed ≤ #f1(v-limit) m/s], [#f2(v11-br.q) m³/s, #f1(v11-br.gain) ×, #f2(v11-br.v) m/s], [*R-8, the outlet 0.8 × 1.4:* #f2(idea-br.q) m³/s, #f1(idea-br.gain) ×, #f2(idea-br.v) m/s at the free area (#f2(idea-br.gross) m/s on the whole opening); R-7 (1.2 × 1.0): #f2(r7-br.q) m³/s, #f2(r7-br.v) m/s], if idea-br.gain >= 3 and idea-br.v <= v-limit { "PASS" } else { "FAIL" }),
  ("9", [the dust trap's basin inside the slab's depth + 0.30: no pit], [floor −0.38, PASS], [unchanged (−0.38); the chamber's pad is assumed (T-03)], "PASS"),
)
#let chk-n(s) = chk.filter(c => c.at(4) == s).len()

// ================= the verdicts =================
#let winners = ("M-01": "idea", "M-02": "V11", "M-03": "V11", "M-05": "tie", "M-06": "tie", "M-07": "tie", "M-08": "V11", "M-09": if lpg-ok { "tie" } else { "V11" }, "M-10": "tie")   // R-9 (22 Dec 2026): M-09 re-scored on its new result: the cabinet meets every distance as V11's did, the MEP sizing / the make-up inlet open in both = a tie (the register's rule: a tie where the result is the same or still open) · before: "M-09": "V11" (an open FAIL) · M-04: history only, not scored
#let count(w, k) = w.values().filter(v => v == k).len()
#let score = (idea: count(winners, "idea"), v11: count(winners, "V11"), tie: count(winners, "tie"))
#let fails = (
  if not lpg-ok { ("M-09 · the LPG cabinet", [The cabinet (x #f2(lpg.at(0))–#f2(lpg.at(2)), y #f2(lpg.at(1))–#f2(lpg.at(3))) is #f2(lpg-min.at(1)) m from #lpg-min.at(0) on the east wall (x #f1(east)); the service door #f2(lpg-service) m, the grill #f1(lpg-grill) m, the lane boundary #f2(lpg-lane) m: V11's rule asks ≥ #f1(lpg-rule) m from every opening and the boundary, ≥ #f1(lpg-rule-ign) m from the grill], [Move the cabinet (and its screen) further from the opening or the boundary that fails]) },   // R-9: the entry is conditional (the cabinet was moved 0.25 m east: it passes) · before: the S-2 entry, 1.39 m from the maid room's escape casement, fix 0.25 m further east, not applied
).filter(x => x != none)
#let fail-ids = fails.map(x => x.at(0).split(" ").at(0))   // R-9: read from the list · before: #let fail-ids = ("M-09",)
#let open-fails = fail-ids.len()
#let score-line = "Group 4 (S-2, 21 Dec 2026; R-8: N-3a option A applied; R-9, 22 Dec 2026: the LPG cabinet and its screen 0.25 m east, M-09 re-run and re-scored), " + str(winners.len()) + " scored rows: idea " + str(score.idea) + " · V11 " + str(score.v11) + " · tie " + str(score.tie) + " (R-8: idea 1 · V11 4 · tie 4); open FAILs " + str(open-fails) + (if open-fails > 0 { " (" + fail-ids.join(", ") + ")" } else { "" }) + " (R-8: 1, M-09; R-7: M-03, M-09)"
#let flags = (
  ([*M-01 · R-8: the suite bath over the office and the riwaq*], [#f1(sb.dry) m² of the bath (x 0–3.525 × y 7.9–10.4) is over dry rooms (the office's north 0.5 m, the riwaq 0.78 m), #f1(sb.powder) m² over the powder room. *Recorded: FULL WATERPROOFING:* a bonded membrane over the whole floor, turned up ≥ 0.15 m at the walls and to full height in the shower, sealed at every pipe; *a LEAK-SAFE FLOOR:* a depressed slab zone under the whole bath laid to a floor drain, NO pipe joint over the office or the riwaq (every branch runs in the depressed zone to the kept stack over the powder room), a 24-hour flood test before tiling, a leak sensor at the low point. The shower's lining: the base plumbing code's shower-receptor rule (b); the SBC 1102 clause *to verify*]),
  ([*M-03 · R-8: the cooler at the malqaf head*], [Option A takes the evaporative cooler out of the chamber: at the roof head it needs a water point (backflow-protected, SBC 1102 §2902 ✓), a drain, power, a way to reach it and its weight on the head; not drawn (studies/roof.typ is still V11's record: S-3). SBC 1102 §1413 ✓ evaporative coolers]),
  ([M-01 · bath 3's branch], [Its far fixtures are #f1(run-bath3) m from the chase: beyond the trap-to-vent limit for 40 / 50 mm traps (1.8 / 2.4 m, SBC 1102 Table 31-1 ✓). A branch vent, an air admittance valve (§3114 ✓) or a second stack at bath 3's outer wall]),
  ([M-01 · the ground floor on its own], [MoMRAH 5-5(8) ✓: ground-floor drains join the main line separately, not the stacks serving the first floor: the powder room under the suite bath's stack and the laundry under the chase each need their own branch to the chamber]),
  ([M-01 / M-03 · the vents and the bath extracts], [The chase rises #f1(vent-plan) m in plan from the malqaf head's centre. SBC 1102 §3103.5 ✓ (a vent ≥ 3 m from an air intake unless 0.9 m above it) and §1506.3 ✓ (an exhaust outlet ≥ 3 m from a mechanical intake): lead the vent and the three extract ducts ≥ 3 m from the head and the filtered inlet, downwind (east). On a used roof the vent ends ≥ 2.1 m above it (§3103 ✓)]),
  ([M-01 · two outside chambers], [The laundry, the chase and the maid bath leave through the step's walls into the cut corner; the kitchen sink runs #f1(run-sink) m (V11 #f1(v11-run-sink) m) under the floor to the east wall. S-3: studies/site\_plan.typ places the east manhole at (15.30, 11.90) and the cut corner's chamber at (15.30, 3.30)]),
  ([M-06 · the fan (R-8)], [The next size, #fan-q m³/h, in the same cabinet: #f0(q-boost * 3.6) m³/h needed with 24 guests (#f1(fan-margin * 100) % spare). The 500 × 500 filters stay (#f1(face-v(fan-q)) m/s on the face); a Ø250 riser would run at #f1(riser-v(fan-q, 0.25)) m/s: Ø315 fits the #f2(riser) m² allowed (#f1(riser-v(fan-q, 0.315)) m/s)]),
  ([M-06 · which rate governs], [ASHRAE 62.2 (V11's basis) gives #f0(q-normal * 3.6) m³/h. The base tables of SBC 1102 §1507.3 give ≈ #f0(irc-rate.at(0) * 3.6) m³/h and those of SBC 501 0.35 air changes ≈ #f0(q-ach) m³/h (both to verify). The fan covers all three; the engineer names the governing clause]),
  ([M-08 · access to the stacks], [Both stacks are inside wet rooms (the powder room's WC compartment; the chase in the laundry / family WC corner). Draw an access panel at each floor (cleanouts not concealed, SBC 1102 §3005.2.10 ✓). Option: the north-east stack on the outer face of the step wall x 10.775, 0.08 m from the chase, behind removable cladding as V11 decided]),
  ([M-09 · the hood], [The outlet is #f2(hood-window) m from the kitchen's east window (≥ 0.9 m, SBC 1102 §1506.3 ✓). The interlocked make-up inlet (#q-hood m³/h) is not placed for the idea. The gas shut-off valve in the kitchen within 1.83 m of the hob (§2420 ✓)]),
  ([M-07 · water], [No study in either design. MoMRAH 5-5(6) ✓ asks storage (roof + ground) for ≥ 5 days: to size with the tanks of studies/site_plan.typ; pressures per SBC 1102 Table 29-4 ✓]),
)

// ---------- tables ----------
#let tbl(cols, head, rows, size: 6.5pt) = table(columns: cols, inset: 2.6pt, stroke: 0.3pt + luma(180), fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f3f1ea") },
  ..head.map(c => text(size + 0.3pt, weight: "bold", fill: accent, c)), ..rows.map(r => r.map(c => text(size, c))).flatten())
#let W(k) = { let w = winners.at(k); text(weight: "bold", fill: if w == "idea" { accent } else if w == "V11" { blue } else { ink }, w) }
#let study-table(size: 6.5pt) = tbl((auto, 1.05fr, 1.25fr, 0.95fr, 1.75fr, auto, auto), ([Id], [Study / check · the same criterion as V11], [SBC reference (see the note)], [V11.0], [Idea (R-8: N-3a option A applied)], [Verdict], [Winner]), (
  ([M-01], [*Plumbing stacks (REDO)* · two drain clusters, no third; every first-floor wet room over a wet or service room; the stacks; trap primers; rain and sewage separate],
    [SBC 1102 Table 31-1 ✓ trap to vent ≤ 1.8 m (40 mm), 2.4 m (50 mm), a WC free · §3005.2 ✓ cleanouts ≤ 30 m apart and at turns over 45° · §3005.3 ✓ slope 2 % (≤ 60 mm), 1 % (≥ 80 mm) · Tables 30-7 / 30-8 ✓ a WC's branch and stack ≥ 80 mm · §3103.5 ✓ · MoMRAH 5-5(8) ✓ · trap primers: base IPC §1002.4.1 (b)],
    [Two clusters; #v11-wet.rooms first-floor wet rooms on #v11-wet.stacks stacks; #f1(v11-wet.over-kitchen) m² of them over the KITCHEN (the suite bath, its WC, bedroom 1's bath): hence the stack outside the east wall],
    [*R-8 (owner): the suite bath x 0–3.525 × y 7.9–10.4:* #f1(sb.powder) m² over the powder room, *#f1(sb.dry) m² over the office's north end and the riwaq: full waterproofing + a leak-safe floor recorded*; its stack kept, the fixtures re-planned. Two clusters: the west run (the powder room, the guest WC and basins; the suite bath's stack) and the north-east group round ONE chase. #ff-wet.len() first-floor wet rooms (#f1(ff-wet-area) m²) on 2 stacks: the suite bath over the powder room (R-8: partly); bath 3, the family WC and its basin over the laundry; bath 1 over the service passage. Over the kitchen: #f1(over-kitchen) m². Over the maid's room: #f2(over-maid) m² (a corner); over the malqaf chamber: #f2(over-chamber) m² (keep the pipes out of that strip). Open: bath 3's branch #f1(run-bath3) m, the vents, the ground floor's own branches (see "for the engineer")],
    [#vd("CHECK")], [#W("M-01")]),
  ([M-02], [*The malqaf's breeze path (RE-COMPARE)* · the breeze at the seating ≈ 4 × the old L1 system; the outlet ≤ #f1(v-limit) m/s; the head above the roof's bubble; the dust thresholds 35 / 50 µg/m³],
    [No SBC rule on an outlet's air speed was found: the #f1(v-limit) m/s is the project's own · SBC 1102 §1413 ✓ evaporative coolers: listed, installed as the maker says, the water supply protected (§2902) · ASHRAE 55 air-speed limits (n)],
    [#f2(v11-br.q) m³/s at the 21 km/h evening wind, #f1(v11-br.gain) × L1, #f2(v11-br.v) m/s at the louvres; the outlet on the open courtyard's seating],
    [*R-8 (option A applied): the outlet 0.8 × 1.4 high:* #f2(idea-br.q) m³/s (#f0((1 - idea-br.q / v11-br.q) * 100) % less than V11's 1.4 × 1.0; R-7's 1.2 × 1.0 gave #f2(r7-br.q)), #f1(idea-br.gain) × L1, #f2(idea-br.v) m/s (limit #f1(v-limit)). The outlet stands in the north liwan's east wall (x 8.95, y 5.6–6.4) and blows WEST along the covered liwan (4.7 m), not onto the open floor: the liwan's seat gets the breeze directly, the courtyard only what turns south; it no longer crosses the water and the olive (L-03, check 1). The dust thresholds and the control modes carry over],
    [#vd("PASS")], [#W("M-02")]),
  ([M-03], [*Air system: the nine checks (REDO)* · the foot chamber, the shaft, the outlet and door, the head, the separations, the fan, the breeze, the dust trap],
    [SBC 1101 §303.5 ✓ outdoor-air intakes ≥ 3 m from plumbing vents, chimneys, the street, parking · SBC 1102 §1506.3 ✓ · §3103.5 ✓ · SBC 1101 §303.6 ✓ a mesh on ventilation openings · V11's 4.6 / 3 / 2 m: ASHRAE 62.1 Table 5-1 (n)],
    [9 of 9 PASS],
    [*R-8 (option A applied):* #chk-n("PASS") PASS · #chk-n("FAIL") FAIL · #chk-n("CHECK") CHECK (the table of the nine checks). Checks 1 and 3 pass as a DRY equipment room: #f2(A.cham) m² ≥ #f2(need-dry), the cooler at the roof head, the door 0.80 through the laundry's 0.90 open opening (V11's #f1(need-full) m² and 0.9 m door were for a chamber with the cooler). Check 7: the #fan-q m³/h fan. CHECK 4–6: the head, the cooler at it, the vents and the roof plant are not placed for the idea (S-3)],
    [#vd(if chk-n("FAIL") > 0 { "FAIL" } else { "CHECK" })], [#W("M-03")]),
  ([M-04], [Malqaf tower L1 (6 variants) · history only], [—], [superseded by L5 (V10.0)], [not redone], [—], [—]),
  ([M-05], [*The malqaf's outlet (RE-COMPARE)* · the breeze reaches the seating (V11: outlet B, raised 0.6–1.6, louvres fixed 15° south-east, with the courtyard layout H2)],
    [— (no code rule; the project's criterion)],
    [1.4 × 1.0, aimed at the courtyard's seating; studied and adopted (H2)],
    [*R-8:* 0.8 × 1.4 high (was 1.2 × 1.0) at the liwan's north-east corner (y 5.6–6.4): the liwan's seat is 0.5–4.5 m down the jet; the louvres' aim and the outlet's height are not studied for the idea (group 5, L-03: the courtyard's layout to re-place). #f2(idea-br.free) m² free ≥ 0.6],
    [#vd("CHECK")], [#W("M-05")]),
  ([M-06], [*Ventilation rate (CARRY OVER, RE-SIZED)* · no HRV: a filtered supply fan, the house at a slight positive pressure; ASHRAE 62.2: 0.15 L/s·m² + 3.5 L/s per person],
    [SBC 1102 §1507.3 ✓ whole-house ventilation (required below 5 air changes, SBC 1101 §303.4 ✓); its rate table: base IRC 2015 (b) #irc-rate.at(1)–#irc-rate.at(0) L/s · SBC 501 Table 403.3.1.1 (b) 0.35 air changes · local exhaust: SBC 1102 Table 15-5 ✓ kitchen 50 L/s, bath 20 L/s; SBC 602 Table 8-2 ✓ bath 25 L/s · SBC 602 Table 5.2 ✓ air tightness 4.0 at 50 Pa],
    [≈ #v11-rate.clear m² clear, #v11-rate.bedrooms bedrooms: #v11-rate.normal m³/h normal, #v11-rate.boost m³/h with 24 guests; fan #v11-rate.fan m³/h],
    [#f0(cond-clear) m² clear (#f0(conditioned) m² on the centre lines; +#f0((cond-clear / v11-rate.clear - 1) * 100) %), ≈ #f0(volume) m³; #sleeping sleeping rooms with the maid's: *#f0(q-normal * 3.6) m³/h normal* (#f0(qn(bedrooms) * 3.6) with V11's 5), *#f0(q-boost * 3.6) m³/h with 24 guests* (the majlis #f1(majlis-clear) m² clear). *R-8 (owner): the next fan size, #fan-q m³/h* (the #fan-prev was 0.5 % short since R-7): it #fan-txt (V11 6 % spare). The cabinet and the 500 × 500 filters are unchanged. The #wet-rooms bath / WC extracts (#f0(q-extract * 3.6) m³/h continuous) stay below the supply: positive pressure kept],
    [#vd("PASS")], [#W("M-06")]),
  ([M-07], [*Water system (CARRY OVER)* · the tank, the booster, a power cut · never made],
    [MoMRAH 5-5(4)–(6) ✓ storage ≥ 5 days, tanks waterproofed / insulated, ≥ 1 m from the cesspit · SBC 1102 §2903.3.1, Table 29-4 ✓ ≤ 550 kPa; ≥ 138 kPa at a shower / WC · §2804 ✓ the heater's relief valve],
    [open (never made)], [open, still true: no study. The idea records only the heater on the roof, a valve set in every wet room (7 + 4) and the main valve at the powder room], [open], [#W("M-07")]),
  ([M-08], [*The east stack (REDO)* · V11: the suite bath's stack and vent outside the east wall behind removable cladding · maintainable without breaking walls],
    [SBC 1102 §3005.2.10 ✓ cleanouts reachable, not concealed · §2606 ✓ pipes through walls and floors sleeved and sealed · §3103.6 ✓ a side-wall vent ≥ 3 m from the lot line and above the ground],
    [decided (V8.3): outside, reachable from the yard],
    [No longer needed where it was: the suite bath is on the west, over the powder room (R-8: partly), its stack kept in the WC compartment's south-west corner. The north-east wet rooms use the chase (0.3 × 0.4, GF → roof) against the step wall x 10.775. Both stacks are INSIDE: no access panel is drawn, nothing is decided],
    [#vd("CHECK")], [#W("M-08")]),
  ([M-09], [*Kitchen hood and gas (REDO)* · the LPG cabinet ≥ #f1(lpg-rule) m from every opening, ≥ #f1(lpg-rule-ign) m from ignition and drains; a make-up air inlet interlocked with the hood],
    [SBC 1102 §2412.2 ✓ LP-gas storage to SBC 801 and NFPA 58 · SBC 801 §6104 "Location of LP-gas containers" (title only; its distances (n)) · the 1.5 / 3 m: NFPA 58 as V11 used it (n) · SBC 1102 §2420 ✓ · §1503 ✓ the hood ducted outdoors, Table 15-5 ✓ ≥ 50 L/s · §1506.3 ✓ · make-up air above 0.19 m³/s: base IRC M1503.4 (b)],
    [met: the cabinet #f2(v11-lpg) m from the east wall's openings],
    [*R-9 (22 Dec 2026, owner): the cabinet and its screen moved 0.25 m east* (the cabinet x #f2(lpg.at(0))–#f2(lpg.at(2)), y #f2(lpg.at(1))–#f2(lpg.at(3)), outdoors on the screen's outer face): *#f2(lpg-min.at(1)) m* from #lpg-min.at(0) (≥ #f1(lpg-rule) m; R-8: 1.39 m). The other openings: #lpg-d.filter(d => d.at(0) != lpg-min.at(0)).map(d => d.at(0) + " " + f2(d.at(1)) + " m").join(", "), the service door #f2(lpg-service) m; the grill #f1(lpg-grill) m (≥ 3); the lane boundary #f2(lpg-lane) m (≥ #f1(lpg-rule)); the east manhole (S-3: placed at (15.30, 11.90), studies/site\_plan.typ) #f2(lpg-manhole) m (≥ 3). The hood: #q-hood m³/h (≥ 180), its outlet #f2(hood-window) m from the kitchen window (≥ 0.9); the make-up inlet is not placed yet],   // R-9: re-run after the move · before: *1.39 m* from the maid room's ESCAPE casement: below 1.5 m by 0.11 m …
    [#vd(if lpg-ok { "PASS" } else { "FAIL" })], [#W("M-09")]),
  ([M-10], [*Climate basis (CARRY OVER)* · Taif station 41036, 2011–2025: wind, temperature, humidity, dust hours · reproducible tables],
    [SBC 602 climate zones ✓: Taif = zone 2 · SBC 701 Appendix B (rainfall rates): Taif's value not read (n)],
    [tables quoted in the malqaf study], [still true: the same site and station; nothing in the idea changes it], [#vd("PASS")], [#W("M-10")]),
), size: size)
#let checks-table(size: 6pt) = tbl((auto, 1.1fr, 0.7fr, 1.7fr, auto), ([№], [The check (studies/air_system.typ)], [V11.0], [Idea], [Now]), chk.map(((n, c, v, i, s)) => ([*#n*], c, v, i, [#vd(s)])), size: size)
#let rate-table(size: 6pt) = tbl((1.5fr, auto, auto), ([Air rate · basis], [V11.0], [Idea]), (
  ([Conditioned floor, clear (0.92 × the centre-line area)], [≈ #v11-rate.clear m²], [#f0(cond-clear) m²]),
  ([Normal · ASHRAE 62.2 (0.15 L/s·m² + 3.5 L/s × (bedrooms + 1))], [#v11-rate.normal m³/h], [*#f0(q-normal * 3.6) m³/h* (#f1(q-normal) L/s)]),
  ([Boost · + 24 guests in the men's majlis (3.8 L/s each + 0.3 L/s·m²)], [#v11-rate.boost m³/h], [*#f0(q-boost * 3.6) m³/h* (#f1(q-boost) L/s)]),
  ([SBC 1102 §1507.3, base IRC table (b): 418–557 m², 6–7 bedrooms], [#f0(irc-rate.at(1) * 3.6)–#f0(irc-rate.at(0) * 3.6) m³/h], [#f0(irc-rate.at(0) * 3.6) m³/h (#irc-rate.at(0) L/s)]),
  ([SBC 501 Table 403.3.1.1, base IMC (b): 0.35 air changes of ≈ #f0(volume) m³], [—], [≈ #f0(q-ach) m³/h]),
  ([The fan (filters loaded) and its spare over the boost], [#v11-rate.fan m³/h · 6 %], [*#fan-q m³/h* (R-8: the next size; #fan-prev was 0.5 % short) · #f1(fan-margin * 100) % spare]),
  ([Filter face 500 × 500 at the fan's rate], [#f1(face-v(v11-rate.fan)) m/s], [#f1(face-v(fan-q)) m/s: the cabinet 0.45 × 0.6 unchanged]),
), size: size)
#let pfm(ok, t) = text(fill: if ok { accent } else { red }, weight: "bold", t)
#let option-table(size: 6pt) = tbl((auto, 1fr, 1fr, 1fr, 1fr), ([N-3a], [*K* · keep], [*L* · the laundry gives 0.40–0.50 (as written)], [*L′* · the only shape that gives both (my variant)], [*A · APPLIED in R-8* · north wall y 5.1 → 5.5, the cooler at the head, an OPEN opening]), (
  ([Chamber, clear], [#f2(K.cham) m² (1.625 × 1.20) #pfm(false, "FAIL") against #f1(need-full); the new rate changes nothing], [#f2(L40.cham)–#f2(L50.cham) m² (1.625 × 1.60–1.70) #pfm(true, "PASS"); the least move for #f1(need-full) is #fm(s-min) m], [#f2(Lp.cham) m² #pfm(true, "PASS") on paper: the main part 1.625 × #fm(A.depth) + an arm #fm(arm.w) × #fm(arm.len) on the west; the arm is too narrow for the cooler], [#f2(A.cham) m² (1.625 × #fm(A.depth)): #pfm(false, "FAIL") against #f1(need-full) · #pfm(true, "PASS") as a dry equipment room (#f2(need-dry) m² needed without the cooler)]),
  ([Outlet and its air speed (limit #f1(v-limit) m/s at the free area)], [1.2 × 1.0 · #f2(K.out.q) m³/s · #f2(K.out.v) m/s #pfm(true, "PASS")], [1.2 × 1.0 · #f2(L.out.v) m/s #pfm(true, "PASS")], [1.2 × 1.0 · #f2(Lp.out.v) m/s #pfm(true, "PASS")], [0.8 × 1.0: #f2(A.out.q) m³/s, #f2(A.out.v) m/s #pfm(false, "FAIL") · made 0.8 × 1.4 high: #f2(A.out2.q) m³/s, #f2(A.out2.v) m/s #pfm(true, "PASS")]),
  ([Laundry door, clear (rule ≥ #f2(door-rule))], [#f2(clear-of(K.drawn)) m (the 0.55 opening in the #fm(K.gap) gap) #pfm(false, "FAIL"): E-05 stays open], [the gap shrinks to #fm(L40.gap)–#fm(L50.gap) m: NO door #pfm(false, "FAIL"). The laundry has no other inside wall (north and east are outside, west is the majlis)], [#f2(clear-of(Lp.gap)) m (a 1.00 opening) #pfm(true, "PASS")], [*R-8: an OPEN opening 0.90, NO door leaf* (#fm(A.gap) m between the wall faces, 0.05 reveals) #pfm(true, "PASS"). As a door it would be #f2(clear-of(A.gap)) m clear (a 1.00 opening) with the 0.15 wall]),
  ([Laundry, clear], [1.625 × #fm(K.laundry.at(1)) (#f1(lw * K.laundry.at(1)) m²)], [1.625 × #fm(L50.laundry.at(1))–#fm(L40.laundry.at(1)) (#f1(lw * L50.laundry.at(1))–#f1(lw * L40.laundry.at(1)) m²); the row fits], [1.625 × #fm(Lp.main.at(1)) + a leg #fm(Lp.leg.at(0)) × #fm(Lp.leg.at(1)) to the door (#f1(Lp-laundry) m²); the #f1(row-len) m row fits, moved north], [1.625 × #fm(A.laundry.at(1)) (#f1(lw * A.laundry.at(1)) m²): +#f2(lw * (A.laundry.at(1) - K.laundry.at(1))) m²; washer, dryer, sink, counter untouched]),
  ([Beams · first-floor shaft], [none], [the wall under no beam (it carries nothing); the shaft unchanged], [two light partitions under no beam; two jogs (against the straight-walls rule); the shaft unchanged], [the wall directly under beam B-C (y 5.5) and the shaft's north wall: the cleanest; the shaft unchanged]),
  ([Cost of change (drawing stage)], [nil, but two FAILs stay (E-05, M-03)], [— (not buildable: no door)], [the most: ≈ #f1(arm.len + arm.w + 0.1) m more partition, two corners, a 1.00 door], [small: the same wall 0.40 m south, a 1.00 door for the 0.55, a taller grille; at the roof head a water point (backflow-protected, SBC 1102 §2902 ✓), a drain and power for the cooler]),
), size: size)
#let recommendation = [*DECIDED · R-8 (22 Dec 2026, the owner): A, with an OPEN opening (no door leaf): APPLIED.* The chamber's wall on y 5.5, 0.15 thick; the chamber #f2(A.cham) m² clear as a dry equipment room (#f2(need-dry) m² needed); the laundry's opening 0.90 with no leaf (#fm(A.gap) m between the wall faces); the outlet 0.8 × 1.4 high (#f2(A.out2.v) m/s at the free area; 0.8 × 1.0 would blow at #f2(A.out.v)); the cooler at the malqaf head on the roof; the laundry 1.625 × #fm(A.laundry.at(1)) clear. It closes E-05 for the laundry with one straight wall under an existing beam and changes nothing upstairs. The breeze drops ≈ #f0((1 - A.out2.q / K.out.q) * 100) % against the 1.2 × 1.0 outlet. Not chosen: *K* (keeps both FAILs), *L* (as written it closes the laundry's only door place), *L′* (two jogs).]

// ---------- the drawings ----------
#let plan(length: 0.36cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let q(p) = (p.at(0), -p.at(1))
  let R(b, fill, stroke: 0.3pt + ink) = rect(q((b.at(0), b.at(1))), q((b.at(2), b.at(3))), fill: fill, stroke: stroke)
  let T(p, t, size: 3.6pt, fill: ink, anchor: "center") = content(q(p), anchor: anchor, text(size, fill: fill, t))
  line(..((0, -1.0), (10.775, -1.0), (10.775, 4.3), (14.3, 4.3), (14.3, 24.25), (0, 24.25)).map(q), close: true, fill: rgb("#f6f3ea"), stroke: 0.8pt + ink)
  R((4.25, 5.1, 8.95, 13.0), rgb("#e3ecd8")); T((6.6, 10.4), [courtyard]); T((6.6, 6.5), [north liwan], size: 3.2pt)
  for n in ("Laundry", "Maid bath", "Family powder room", "Guest WC", "Guest basins") { R(bb(room(GF, n)), rgb("#cfe6ef")) }
  for k in b-kitchen-parts { R(k, rgb("#e9e1c9"), stroke: none) }; T((11.6, 13.6), [kitchen])
  R(b-chamber, rgb("#8ccbe0"), stroke: 0.6pt + ink); T((9.86, 5.8), [malqaf], size: 3pt)
  for r in ff-wet { R(bb(r), none, stroke: (paint: blue, thickness: 0.7pt, dash: "dashed")) }
  T((1.375, 8.4), [powder room \ suite bath over], size: 3pt); T((9.86, 1.2), [laundry \ bath 3 over], size: 3pt); T((9.86, 3.2), [family WC over], size: 3pt, fill: blue); T((11.9, 5.4), [bath 1 over], size: 3pt, fill: blue); T((13.6, 5.15), [maid \ bath], size: 2.8pt)
  circle(q(chase-c), radius: 0.22, fill: red, stroke: none); T((chase-c.at(0) + 0.3, chase-c.at(1) - 0.45), [the chase], size: 3pt, fill: red, anchor: "west")
  circle(q(west-stack), radius: 0.22, fill: red, stroke: none); T((0.5, 10.3), [west stack], size: 3pt, fill: red, anchor: "west")
  line(q((8.95, 5.8)), q((6.2, 5.8)), stroke: 0.9pt + rgb("#9c6b3c"), mark: (end: ">", scale: 0.5)); T((7.5, 5.45), [the outlet's breeze], size: 3pt, fill: rgb("#9c6b3c"))
  line(q((9.35, 9.65)), q((14.3, 9.65)), stroke: (paint: blue, thickness: 0.5pt, dash: "dotted")); T((11.6, 9.3), [sink run #f1(run-sink) m], size: 3pt, fill: blue)
  // the east yard
  R(screen, ink, stroke: none); R(lpg, rgb("#f0c9a0"), stroke: 0.6pt + lpg-col); T((lpg.at(2) + 0.2, 8.3), [LPG], size: 3.2pt, fill: lpg-col, anchor: "west")
  R(grill, rgb("#e6ddc8")); T((17.05, 14.3), [grill], size: 3pt)
  line(q((14.3, 7.9)), q((14.3, 9.04)), stroke: 2pt + lpg-col); T((14.2, 8.47), [escape], size: 2.8pt, fill: lpg-col, anchor: "east")
  line(q((14.3, 8.47)), q((lpg.at(0), 8.47)), stroke: 0.5pt + lpg-col); T((15.0, 7.4), [#f2(lpg-min.at(1)) m #if lpg-ok [≥] else [<] #f1(lpg-rule)], size: 3pt, fill: lpg-col)
  line(q((14.3, 11.0)), q((14.3, 12.0)), stroke: 2pt + amber); T((14.5, 11.5), [hood out], size: 2.8pt, fill: amber, anchor: "west")
  line(q((14.3, 13.2)), q((14.3, 14.4)), stroke: 2pt + blue)
  T((7.1, 25.0), [Ground floor · blue = wet rooms · dashed = first-floor wet rooms over · red dots = the two stacks], size: 3.2pt)
})
#let panel(title, cham, door, out, note, bad: false, arm-line: none, len: 0.92cm) = cetz.canvas(length: len, {
  import cetz.draw: *
  let q(p) = (p.at(0) - 8.3, 7.3 - p.at(1))
  let T(p, t, size: 3.4pt, fill: ink, anchor: "center") = content(q(p), anchor: anchor, text(size, fill: fill, t))
  let north = calc.min(..cham.map(p => p.at(1)))
  rect(q((8.3, 2.9)), q((8.95, 5.1)), fill: rgb("#e8dcc2"), stroke: none); T((8.62, 3.6), [majlis], size: 3.4pt)
  rect(q((8.3, 5.1)), q((8.95, 7.3)), fill: rgb("#e9d6b8"), stroke: none); T((8.62, 6.9), [liwan], size: 3.4pt)
  rect(q((8.95, 2.9)), q((10.775, 6.5)), fill: rgb("#dfe3e6"), stroke: none)
  rect(q((10.775, 4.3)), q((12.3, 7.3)), fill: rgb("#f2efe8"), stroke: none); rect(q((8.95, 6.5)), q((10.775, 7.3)), fill: rgb("#f2efe8"), stroke: none); T((11.55, 5.6), [service \ passage], size: 4pt)
  rect(q((10.775, 2.9)), q((12.3, 4.3)), fill: luma(238), stroke: none); T((11.55, 3.5), [outside \ (the cut corner)], size: 3.6pt)
  line(..cham.map(q), close: true, fill: rgb("#8ccbe0"), stroke: 0.9pt + ink)
  rect(q((9.05, 3.0)), q((9.65, calc.min(4.2, north - 0.2))), fill: white, stroke: 0.3pt + ink); T((9.35, 3.3), [row], size: 3.6pt)
  line(q((8.95, 2.9)), q((8.95, 5.1)), stroke: 1.2pt + ink); line(q((10.775, 2.9)), q((10.775, 4.3)), q((12.3, 4.3)), stroke: 1.6pt + ink)
  line(q((8.95, 5.5)), q((10.35, 5.5)), q((10.35, 6.5)), stroke: (paint: blue, thickness: 0.5pt, dash: "dashed")); T((9.65, 6.25), [shaft over], size: 3.6pt, fill: blue)
  line(q((10.775, 5.0)), q((10.775, 6.5)), stroke: 0.9pt + ink)
  if door != none { line(q((10.775, door.at(0))), q((10.775, door.at(1))), stroke: 2.6pt + (if bad { red } else { accent })) }
  line(q((8.95, out.at(0))), q((8.95, out.at(1))), stroke: 2.6pt + rgb("#9c6b3c")); line(q((8.9, (out.at(0) + out.at(1)) / 2)), q((8.4, (out.at(0) + out.at(1)) / 2)), stroke: 0.7pt + rgb("#9c6b3c"), mark: (end: ">", scale: 0.4))
  T((10.2, if north < 4.5 { 3.5 } else { 4.6 }), [laundry], size: 4pt)
  T((10.3, 2.62), title, size: 6pt, fill: accent)
  T((10.3, 7.58), note, size: 4.6pt, fill: if bad { red } else { ink })
})
#let panels(len: 0.92cm) = grid(columns: 4, column-gutter: 5pt,
  panel([K · before R-8], ((8.95, 5.1), (10.775, 5.1), (10.775, 6.5), (8.95, 6.5)), (4.45, 5.0), (5.2, 6.4), [chamber #f2(K.cham) m² · door #f2(clear-of(K.drawn)) clear], bad: true, len: len),
  panel([L · as written (0.45)], ((8.95, 4.65), (10.775, 4.65), (10.775, 6.5), (8.95, 6.5)), (4.425, 4.55), (5.2, 6.4), [chamber #f2(L.cham) m² · NO place for a door], bad: true, len: len),
  panel([L′ · my variant], ((8.95, 4.0), (9.75, 4.0), (9.75, 5.5), (10.775, 5.5), (10.775, 6.5), (8.95, 6.5)), (4.425, 5.425), (5.2, 6.4), [chamber #f2(Lp.cham) m² · door #f2(clear-of(Lp.gap)) · two jogs], len: len),
  panel([A · APPLIED (R-8)], ((8.95, 5.5), (10.775, 5.5), (10.775, 6.5), (8.95, 6.5)), (4.475, 5.375), (5.6, 6.4), [chamber #f2(A.cham) m² (dry) · OPEN 0.90, no leaf], len: len),
)
#let fail-table(size: 6pt) = tbl((auto, 1.2fr, 1fr), ([FAIL], [What], [The smallest fix (not applied)]), if fails.len() == 0 { (([#text(fill: accent, weight: "bold")[none]], [No stated criterion of group 4 is failed after R-9 (M-09 closed: the LPG cabinet #f2(lpg-min.at(1)) m from the nearest opening). M-03 keeps #chk-n("CHECK") CHECKs for the roof (S-3)], [—]),) } else { fails.map(((a, b, c)) => ([#text(fill: red, weight: "bold")[#a]], [#b], [#c])) }, size: size)
#let flag-table(size: 6pt) = tbl((auto, 1fr), ([For the MEP / plumbing engineer], [Why]), flags.map(((a, b)) => ([*#a*], [#b])), size: size)
#let ar-summary(size: 7pt) = block(width: 100%, inset: 5pt, stroke: 0.4pt + accent, radius: 2pt, {
  set text(size, font: ("Segoe UI", "Arial"), lang: "ar", dir: rtl)
  set par(leading: 0.55em)
  [*ملخص المجموعة 4 · الخدمات (R-8: طُبّق الخيار A للغسيل · R-9: نُقلت خزانة الغاز)* \
  *الصرف (M-01):* مجموعتان كما في V11. بعد R-8 حمام الجناح (x 0–3.525 × y 7.9–10.4) فوق مغاسل العائلة بمساحة #f1(sb.powder) م² وفوق طرف المكتب والرواق بمساحة #f1(sb.dry) م²: سُجّل عزل مائي كامل وتفصيل أرضية آمن من التسرب. ثلاث غرف رطبة فوق الغسيل، ولا غرفة رطبة فوق المطبخ (في V11: #f1(v11-wet.over-kitchen) م² فوق المطبخ). يبقى للمهندس: فرع حمام غرفة 3 (#f1(run-bath3) م عن العمود)، وإبعاد فتحات التهوية 3 م عن رأس الملقف. \
  *فحوص الملقف (M-03) بعد تطبيق الخيار A:* #chk-n("PASS") ناجح، #chk-n("FAIL") راسب، #chk-n("CHECK") للمراجعة مع السطح (S-3). الغرفة #f2(A.cham) م² غرفة معدات جافة (المطلوب #f2(need-dry) م²) والمكيف الصحراوي عند رأس الملقف على السطح. \
  *معدل الهواء (M-06):* #f0(q-normal * 3.6) م³/س عادي و #f0(q-boost * 3.6) م³/س مع 24 ضيفا؛ المروحة الآن #fan-q م³/س (المقاس التالي) باحتياط #f1(fan-margin * 100) %. خزانة الفلاتر لا تتغير. \
  *الغاز (M-09):* R-9: أُزيحت خزانة الغاز وساترها 0.25 م شرقا: تبعد الآن #f2(lpg-min.at(1)) م عن نافذة هروب غرفة العاملة (المطلوب #f1(lpg-rule) م) و #f2(lpg-lane) م عن حد الأرض و #f1(lpg-grill) م عن الشواية: #if lpg-ok [ناجح] else [راسب]. \
  *N-3a (قرار المالك، R-8):* طُبّق الخيار A: جدار 0.15 م على y 5.5، فتحة الغسيل 0.90 م مفتوحة بلا باب، فتحة خروج الهواء 0.8 × 1.4 م (#f2(idea-br.v) م/ث)، والمكيف الصحراوي عند رأس الملقف على السطح. \
  *النتيجة (9 صفوف):* الفكرة #score.idea، V11: #score.v11، تعادل #score.tie. #if fail-ids.len() == 0 [لا يوجد راسب.] else [الراسب: #fail-ids.join("، ").]]
})

// ---------- the register rows (read by `typst query`: nothing retyped by hand) ----------
#let W-txt(k) = "; WINNER: " + winners.at(k)
#let register-rows = (
  "M-01": (idea_result: "R-9 (22 Dec 2026, owner): the bath's east wall at x 3.525 (was 3.55: 0.025 m less over the riwaq). R-8 (22 Dec 2026, owner: the suite bath moved south and east, x 0–3.525 × y 7.9–10.4): it is over the powder room for " + f1(sb.powder) + " m² and over the office's north 0.5 m and the riwaq for " + f1(sb.dry) + " m²: FULL WATERPROOFING and a LEAK-SAFE FLOOR are recorded (a bonded membrane over the whole floor turned up the walls; a depressed slab zone laid to a floor drain; no pipe joint over the office or the riwaq: the branches run in the depressed zone to the stack; a 24 h flood test before tiling); the stack kept at (0.2, 9.7), the fixtures re-planned. S-2 (21 Dec 2026, studies/g4_services.typ): two clusters as V11: the west buried run (the powder room, the guest WC and basins; the suite bath's stack in the WC compartment's corner) and the north-east group round one chase 0.3 × 0.4 (GF → roof). " + str(ff-wet.len()) + " first-floor wet rooms (" + f1(ff-wet-area) + " m²) on 2 stacks: the suite bath over the powder room (R-8: partly); bath 3, the family WC and its basin over the laundry; bath 1 over the service passage. Over the kitchen " + f1(over-kitchen) + " m² (V11: " + f1(v11-wet.over-kitchen) + " m², " + str(v11-wet.rooms) + " wet rooms on " + str(v11-wet.stacks) + " stacks, one outside the east wall); over the maid's room " + f2(over-maid) + " m², over the malqaf chamber " + f2(over-chamber) + " m². Open for the plumbing engineer: bath 3's branch " + f1(run-bath3) + " m from the chase (trap to vent ≤ 1.8 / 2.4 m, SBC 1102 Table 31-1, read in the inspectors' guide); the vent and the bath extracts ≥ 3 m from the malqaf head (SBC 1102 §3103.5, §1506.3, guide); the ground floor's own branches (MoMRAH 5-5(8)); the kitchen sink's run " + f1(run-sink) + " m (V11 " + f1(v11-run-sink) + "); S-3: studies/site_plan.typ places the east manhole at (15.30, 11.90) and the cut corner's chamber at (15.30, 3.30)", verdict: "CHECK (the principle holds; the details are open)" + W-txt("M-01") + " (no wet room over the kitchen; two inside stacks instead of three; since R-8 " + f1(sb.dry) + " m² of the suite bath over the office and the riwaq, waterproofed, against V11's " + f1(v11-wet.over-kitchen) + " m² over the kitchen)"),
  "M-02": (idea_result: "R-8 (22 Dec 2026, N-3a option A applied): RE-RUN with the outlet 0.8 wide × 1.4 high (R-7: 1.2 × 1.0, " + f2(r7-br.q) + " m³/s, " + f2(r7-br.v) + " m/s). V11's loss chain with the idea's outlet (" + f2(idea-br.free) + " m² free): " + f2(idea-br.q) + " m³/s at the 21 km/h evening wind (V11 " + f2(v11-br.q) + "), " + f1(idea-br.gain) + " × the old L1 system (V11 " + f1(v11-br.gain) + " ×), " + f2(idea-br.v) + " m/s at the louvres (V11 " + f2(v11-br.v) + "; limit " + f1(v-limit) + "). The outlet is in the north liwan's east wall and blows west along the covered liwan, not onto the open courtyard floor and not across the water and the olive (L-03 check 1). The head (V10's F3) is assumed over the idea's shaft: the roof is S-3. No SBC rule on an outlet's air speed was found: the limit is the project's own", verdict: "PASS (both thresholds met)" + W-txt("M-02") + " (narrowly: " + f0((1 - idea-br.q / v11-br.q) * 100) + " % less air, the outlet nearer its limit, the open floor reached only indirectly)"),
  "M-03": (idea_result: "R-8 (22 Dec 2026, owner: N-3a option A applied, the laundry an open opening): the nine checks RE-RUN: " + str(chk-n("PASS")) + " PASS, " + str(chk-n("FAIL")) + " FAIL, " + str(chk-n("CHECK")) + " CHECK. Check 1: the chamber is " + f2(A.cham) + " m² clear (1.625 × " + fm(A.depth) + "): it passes as a DRY EQUIPMENT ROOM (the dust trap, the filter cabinet + fan + silencer and a standing place need " + f2(need-dry) + " m²), the cooler being at the malqaf's head on the roof; against V11's full " + f1(need-full) + " m² (with the cooler) it is " + f0(A.cham / need-full * 100) + " %. Check 3: the outlet 0.8 × 1.4, " + f2(idea-br.free) + " m² free (≥ 0.6); the chamber's door 0.80 from the laundry through the laundry's 0.90 open opening: enough for the filter cabinet 0.45 × 0.60 and the fan (V11's 0.9 m door was for the cooler). Check 7: the " + str(fan-q) + " m³/h fan (the next size up) against a boost of " + f0(q-boost * 3.6) + " m³/h: " + f1(fan-margin * 100) + " % spare. PASS also: the shaft's breeze part " + f2(breeze-area) + " m² (≥ 0.54); the breeze " + f2(idea-br.q) + " m³/s, " + f1(idea-br.gain) + " × and " + f2(idea-br.v) + " m/s (limit " + f1(v-limit) + "); the dust trap. CHECK 4–6: the head, the COOLER at it (a water point, a drain, power, its weight), the stacks' vents, the bath extracts and the roof plant are not placed for the idea (S-3); the hood's outlet " + f1(sep.at(0).at(1)) + " m and the LPG cabinet " + f1(sep.at(2).at(1)) + " m from the head / inlet (≥ 4.6). SBC 1101 §303.5, SBC 1102 §1506.3, §3103.5 (read in the inspectors' guide)", verdict: (if chk-n("FAIL") == 0 { "CHECK (no FAIL left: " + str(chk-n("PASS")) + " PASS, " + str(chk-n("CHECK")) + " to check with the roof, S-3; checks 1 and 3 pass as the owner's DRY equipment room, not by V11's full chamber; V11 9 of 9; R-7: FAIL 3 of 9)" } else { "FAIL (" + str(chk-n("FAIL")) + " of 9; V11 9 of 9)" }) + W-txt("M-03")),
  "M-04": (idea_result: "not redone", verdict: "— (history only; not scored)"),
  "M-05": (idea_result: "R-8 (22 Dec 2026): the outlet 0.8 × 1.4 high (was 1.2 × 1.0) at the north liwan's north-east corner (x 8.95, y 5.6–6.4), " + f2(idea-br.free) + " m² free (≥ 0.6): the liwan's seat is 0.5–4.5 m down the jet. The louvres' aim and the outlet's height are not studied for the idea (V11: outlet B, raised 0.6–1.6, louvres fixed 15° south-east, with the layout H2); to set with the courtyard's layout (L-03)", verdict: "CHECK (the aim to set with L-03)" + W-txt("M-05")),
  "M-06": (idea_result: "S-2, RE-SIZED with V11's formula (ASHRAE 62.2 + the guests): " + f0(cond-clear) + " m² clear (" + f0(conditioned) + " m² on the centre lines; V11 ≈ " + str(v11-rate.clear) + "), ≈ " + f0(volume) + " m³, " + str(sleeping) + " sleeping rooms: " + f0(q-normal * 3.6) + " m³/h normal (V11 " + str(v11-rate.normal) + "), " + f0(q-boost * 3.6) + " m³/h with 24 guests (V11 " + str(v11-rate.boost) + "). R-8 (22 Dec 2026, owner): the NEXT FAN SIZE, " + str(fan-q) + " m³/h (the " + str(fan-prev) + " was 0.5 % short since R-7): it " + fan-txt + " (V11 6 % spare); the filter cabinet (500 × 500, " + f1(face-v(fan-q)) + " m/s on the face) is unchanged; the riser Ø315 (" + f1(riser-v(fan-q, 0.315)) + " m/s). Other bases, to verify: SBC 1102 §1507.3 (base IRC table) ≈ " + f0(irc-rate.at(0) * 3.6) + " m³/h; SBC 501 Table 403.3.1.1 (base IMC) 0.35 air changes ≈ " + f0(q-ach) + " m³/h. Local exhaust: SBC 1102 Table 15-5 and SBC 602 Table 8-2 (read in the inspectors' guide): kitchen 50 L/s, bath 25 L/s", verdict: (if fan-short { "PASS ON THE CONDITION of the next fan size (≈ " + str(fan-next) + " m³/h in the same cabinet; the " + str(fan-q) + " fan is " + f1(-fan-margin * 100) + " % short since R-7); the MEP engineer sizes" } else { "PASS (the concept and the fan hold; the MEP engineer sizes)" }) + W-txt("M-06") + (if fan-short { " (the same system and cabinet; the idea needs the bigger fan)" } else { " (the same system and cabinet; the idea takes the next fan size)" })),
  "M-07": (idea_result: "S-2: still open, still true: no water study in either design. Recorded in the idea: the heater on the roof, a valve set in every wet room, the main valve at the powder room. MoMRAH 5-5(6): storage for ≥ 5 days; SBC 1102 Table 29-4: pressures (both read in the guides)", verdict: "open (carry over)" + W-txt("M-07")),
  "M-08": (idea_result: "S-2: V11's outside east stack is no longer needed where it was: the suite bath is on the west, over the powder room (R-8: partly), its stack kept in the WC compartment's south-west corner; the north-east wet rooms use the chase against the step wall x 10.775. Both stacks are inside; no access panel is drawn and nothing is decided. Option: the north-east stack on the outer face of the step wall behind removable cladding (0.08 m from the chase). SBC 1102 §3005.2.10: cleanouts not concealed (inspectors' guide)", verdict: "CHECK (access panels to draw)" + W-txt("M-08") + " (decided and reachable from the yard; a tie once the panels are drawn)"),
  "M-09": (idea_result: "R-9 (22 Dec 2026, owner): the LPG cabinet AND ITS YARD SCREEN moved 0.25 m east; the cabinet (x " + f2(lpg.at(0)) + "–" + f2(lpg.at(2)) + ", y " + f2(lpg.at(1)) + "–" + f2(lpg.at(3)) + ", outdoors on the screen's outer face, open to the air) is " + f2(lpg-min.at(1)) + " m from " + lpg-min.at(0) + " (x 14.3, y 7.90–9.04; rule ≥ " + f1(lpg-rule) + " m; S-2 / R-8: 1.39 m = FAIL; V11: " + f2(v11-lpg) + " m). The other openings: " + lpg-d.filter(d => d.at(0) != lpg-min.at(0)).map(d => d.at(0) + " " + f2(d.at(1)) + " m").join(", ") + ", the service door " + f2(lpg-service) + " m. The grill " + f1(lpg-grill) + " m (≥ 3); the lane boundary " + f2(lpg-lane) + " m (≥ 1.5). The east manhole (S-3: placed at (15.30, 11.90) in studies/site_plan.typ) " + f2(lpg-manhole) + " m (≥ 3). S-3: studies/site_plan.typ is redrawn for the idea. The hood " + str(q-hood) + " m³/h (≥ 180, SBC 1102 Table 15-5), its outlet " + f2(hood-window) + " m from the kitchen window (≥ 0.9, §1506.3); the interlocked make-up inlet is not placed. LP-gas storage: SBC 1102 §2412.2 → SBC 801 and NFPA 58 (the distances themselves not verified)", verdict: (if lpg-ok { "PASS (R-9: the cabinet ≥ 1.5 m from every opening and the lane boundary, ≥ 3 m from the grill; open as in V11: the MEP sizing, the make-up inlet)" } else { "FAIL (the LPG cabinet is below a stated distance)" }) + W-txt("M-09") + (if lpg-ok { " (both meet the distances: V11 " + f2(v11-lpg) + " m, the idea " + f2(lpg-min.at(1)) + " m; R-8: V11 on an open FAIL)" } else { "" })),   // R-9: re-run after the move · before: the S-2 row, FAIL (the cabinet 0.11 m too near the maid room's escape window; fix: 0.25 m further east, not applied)
  "M-10": (idea_result: "S-2: still true: the same site and station; the tables are unchanged. SBC 602: Taif is climate zone 2 (inspectors' guide)", verdict: "PASS (carry over)" + W-txt("M-10")),
  "N3A-K": (idea_result: "chamber " + f2(K.cham) + " m² FAIL (rule " + f1(need-full) + "; the re-sized rate changes nothing) · outlet 1.2 × 1.0, " + f2(K.out.v) + " m/s PASS · laundry door " + f2(clear-of(K.drawn)) + " m clear FAIL · laundry 1.625 × " + fm(K.laundry.at(1)) + " · no beam or shaft change · cost nil", verdict: "FAIL (E-05, M-03); keeps both open FAILs · NOT chosen (R-8)"),
  "N3A-L": (idea_result: "as written (the chamber's north wall 0.40–0.50 m north): chamber " + f2(L40.cham) + "–" + f2(L50.cham) + " m² PASS · outlet " + f2(L.out.v) + " m/s PASS · the door gap shrinks to " + fm(L40.gap) + "–" + fm(L50.gap) + " m: NO door FAIL (the laundry has no other inside wall) · laundry 1.625 × " + fm(L50.laundry.at(1)) + "–" + fm(L40.laundry.at(1)) + ". The only shape that gives both (L′, my variant): an L-shaped chamber " + f2(Lp.cham) + " m² with a west arm " + fm(arm.w) + " × " + fm(arm.len) + ", door " + f2(clear-of(Lp.gap)) + " m clear, two jogs, the laundry 1.625 × " + fm(Lp.main.at(1)) + " + a leg " + fm(Lp.leg.at(0)) + " × " + fm(Lp.leg.at(1)), verdict: "FAIL as written (E-05: no door); L′ passes on paper, ranked 2 · NOT chosen (R-8)"),
  "N3A-A": (idea_result: "R-8 (22 Dec 2026): APPLIED with an OPEN opening 0.90 and NO door leaf (" + fm(A.gap) + " m between the wall faces): E-05 PASS for the laundry. S-2 figures (the E-05 door measure; the breeze chain re-run): door " + f2(clear-of(A.gap)) + " m clear PASS with a 0.15 wall there (" + fm(clear-of(A-n3a.gap)) + " with N-3a's 0.20 wall) · chamber " + f2(A.cham) + " m²: FAIL against " + f1(need-full) + ", PASS as a dry equipment room (" + f2(need-dry) + " m² needed, the cooler at the malqaf's head on the roof) · outlet 0.8 × 1.0: " + f2(A.out.v) + " m/s FAIL; 0.8 × 1.4: " + f2(A.out2.v) + " m/s PASS · laundry 1.625 × " + fm(A.laundry.at(1)) + " · the wall under beam B-C, the shaft unchanged · cost small", verdict: "APPLIED in R-8 (22 Dec 2026, the owner's decision) with an OPEN opening 0.90, no door leaf: the chamber a " + f2(A.cham) + " m² dry equipment room, a 0.15 wall at the opening, the outlet 0.8 × 1.4 (" + f2(A.out2.v) + " m/s), the cooler at the malqaf head on the roof"),
)

// ================= PAGE (the study's own sheets) =================
#set page(paper: "a3", flipped: true, margin: 10mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 7pt)
#text(16pt, weight: "bold", fill: accent)[Group 4 · services · V11.0 against the idea (S-2, 21 Dec 2026 · R-8: N-3a option A applied · R-9, 22 Dec 2026: the LPG cabinet moved, M-09 PASS)]
#h(8pt) #text(8pt, fill: gray)[Taif / Palm House · branch idea-ne-corner · R-8: the owner's option A applied (the changed rows re-run) · V11's own criteria and thresholds · every size and flow ASSUMED, for the MEP / plumbing engineer]
#v(4pt)
#grid(columns: (0.42fr, 1.5fr), column-gutter: 10pt,
  [
    #plan(length: 0.44cm)
    #v(4pt)
    #text(9pt, weight: "bold", fill: accent)[Score of group 4]
    #v(2pt)
    #tbl((1fr, auto, auto, auto), ([#winners.len() scored rows], [idea], [V11], [tie]), (([#winners.pairs().map(((k, w)) => k + " " + w).join(" · ")], [*#score.idea*], [*#score.v11*], [*#score.tie*]),), size: 6pt)
    #v(4pt)
    #ar-summary(size: 7pt)
  ],
  [
    #text(9pt, weight: "bold", fill: accent)[Study by study (the group-4 rows of the register)]
    #v(2pt)
    #study-table(size: 5.9pt)
    #v(4pt)
    #text(9pt, weight: "bold", fill: accent)[FAILs (#open-fails rows#if open-fails > 0 [: #fail-ids.join(", ")])]
    #v(2pt)
    #fail-table(size: 6pt)
  ],
)
#pagebreak()
#grid(columns: (1fr, 1fr), column-gutter: 12pt,
  [
    #text(9pt, weight: "bold", fill: accent)[N-3a · the malqaf chamber and the laundry door: K / L / A with the re-sized air rate · R-8: the owner chose A with an OPEN opening: APPLIED]
    #v(3pt)
    #panels(len: 1.2cm)
    #v(3pt)
    #option-table(size: 6.2pt)
    #v(3pt)
    #block(inset: 4pt, stroke: 0.4pt + accent, radius: 2pt, text(7.2pt, recommendation))
    #v(2pt)
    #text(6.2pt, fill: gray)[The door widths use the E-05 measure (the wall opening less 0.15 m). N-3a (5 Dec 2026) took the gap less 0.10 m and a fixed 1.88 m³/s over the whole opening; here the loss chain is run again for each outlet and the speed is taken at the louvres' free area (60 %), as V11's check 8 does. The re-sized rate (#f0(q-boost * 3.6) m³/h) needs no larger cabinet, so the chamber rule stays #f1(need-full) m² with the cooler and #f2(need-dry) m² without it.]
  ],
  [
    #text(9pt, weight: "bold", fill: accent)[M-03 · the nine checks of the air system on the idea]
    #v(2pt)
    #checks-table(size: 6.2pt)
    #v(4pt)
    #text(9pt, weight: "bold", fill: accent)[M-06 · the air rate re-sized]
    #v(2pt)
    #rate-table(size: 6.2pt)
    #v(4pt)
    #text(9pt, weight: "bold", fill: accent)[For the MEP / plumbing engineer]
    #v(2pt)
    #flag-table(size: 6pt)
    #v(3pt)
    #text(6.4pt)[#sbc-note]
  ],
)
#metadata(register-rows) <register-rows>   // read by `typst query` to fill data/study_register.csv (idea_result, verdict)
