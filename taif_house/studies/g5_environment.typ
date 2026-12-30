// g5_environment.typ · Taif / Palm House · V11-idea · GROUP 5 · ENVIRONMENT (S-2, 21 Dec 2026, branch idea-ne-corner, on the tag idea-frozen-3) · STUDY only, NO design change (compile THIS file; presentation.typ imports the tables)
// The group-5 rows of data/study_register.csv (L-01 … L-08) redone on the idea with V11's own method and thresholds:
//   L-01 / L-08: studies/sections.typ (sun-share, sky-share, the noon sun angles) · L-03: archive:studies/courtyard_haven.typ (22 checks, H2 = 18 · 1 · 3) and archive:studies/courtyard_layout.typ ·
//   L-04: the sky check written in design_gf.typ (steps 36 / 37) · L-02: archive:studies/courtyard_enclosure.typ (option A) and docs/REQUIREMENTS.md R-25 · L-06: the two environmental sections DRAWN here.
// The idea's geometry is READ from studies/structure.typ (slabs, voids, beams, the two rooms CSVs), design_gf.typ (the olive, the trough, the malqaf chamber), studies/ff_family.typ and studies/sections.typ (levels, latitude).
// TYPED by hand (each marked "typed" below): V11's results (the register and the archived studies), the climate tables (archive:studies/malqaf_L5.typ, from tools/climate_taif.py), the bench and eye of the sky check
// (design_gf.typ step 36 / 37), the openings' positions (presentation.typ, studies/east_wing.typ), V11's olive / trough heights. NOTHING here is a simulation: daylight (L-05) and acoustics (L-07) stay open.
#import "@preview/cetz:0.4.2"
#import "sections.typ" as sec
#import "structure.typ": lvl, beams-ff, beams-roof, slabs-ff, slabs-roof, voids-ff, voids-roof, GF, FF, fins, fin
#import "../design_gf.typ": inner-boxes, tower-csv
#import "ff_family.typ" as fam
#import "g2_structure.typ": kitchen-ceiling, majlis-d
#import "g3_escape.typ" as g3   // the winners of groups 2–3 (the running score)
#import "g4_services.typ" as g4   // the winners and FAILs of group 4 (the running score)

// ---------- small helpers (the same look as g2 / g3) ----------
#let EPS = 1e-6
#let accent = rgb("#2f6b4f"); #let red = rgb("#b5452f"); #let amber = rgb("#c25b00"); #let blue = rgb("#1f4e79"); #let ink = rgb("#3d4a45")
#let f2(v) = { let r = calc.round(v, digits: 2); let s = str(r); if not s.contains(".") { s + ".00" } else if s.split(".").at(1).len() == 1 { s + "0" } else { s } }
#let f1(v) = { let s = str(calc.round(v, digits: 1)); if s.contains(".") { s } else { s + ".0" } }
#let f0(v) = str(calc.round(v))
#let pc(v) = str(calc.round(v * 100)) + " %"
#let verdict(ok) = if ok { text(fill: accent, weight: "bold")[PASS] } else { text(fill: red, weight: "bold")[FAIL] }
#let CHECK = text(fill: amber, weight: "bold")[CHECK]
#let OPEN = text(fill: blue, weight: "bold")[open]
#let adeg(run, rise) = calc.atan(rise / run).deg()
#let tand(d) = calc.tan(d * 1deg)
#let tbl(cols, head, rows, size: 6.5pt) = table(columns: cols, inset: 2.6pt, stroke: 0.3pt + luma(180), fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f3f1ea") },
  ..head.map(c => text(size + 0.3pt, weight: "bold", fill: accent, c)), ..rows.map(r => r.map(c => text(size, c))).flatten())

// ---------- SBC references: ONE dictionary (plain strings). ✓ = read; "(n) to verify" = the code and chapter only, the clause NOT read: the main thread patches these after the research ----------
#let sbc = (   // 21 Dec 2026: what could be read (the code texts themselves could not be opened); see sbc-note for the marks
  ceiling: "SBC 1101 §305 ✓: habitable rooms, corridors and kitchens ≥ 2.10 m; bathrooms, WCs and the laundry ≥ 2.00 m",
  light: "SBC 1101 §303.1 ✓: glazing ≥ 8 % of the room's floor, half of it openable; it may open onto a court. A room lit through another: a permanently open common opening ≥ 10 % of its floor and ≥ 2.3 m² (figure ✓; its section number (n)). No other daylight rule found",
  envelope: "SBC 602 Table 5.2 ✓, Taif = climate zone 2 ✓: walls U ≤ 0.454, roof U ≤ 0.34 W/m²K; glazing U ≤ 2.668 with SHGC ≤ 0.25; air tightness 4.0 air changes at 50 Pa. A wall between a conditioned room and outdoor air takes these full values (§5.4 ✓); zone 2's floor and semi-exterior values not read (n)",
  sound: "SBC 201 §1207 \"Sound transmission\": title only (n); the base code (b) applies it between dwelling units and public areas: nothing inside one house (practice only)",
  storm: "SBC 701 ch. 11 (storm drainage; Appendix B rainfall rates): titles only, Taif's rate not read (n) · MoMRAH 5-1-1(5) ✓: open floors slip-resistant, falling 1–2 % to the drains",
  vent: "SBC 1101 §303.5 ✓ (outdoor-air intakes ≥ 3 m from contaminant sources), §303.6 ✓ (a mesh on ventilation openings): group 4",
  practice: "no SBC provision found for this (design practice)",
)
#let sbc-note = [*SBC references (the 2018 edition's numbering).* ✓ = the section and its figure read in the official inspectors' guide to SBC 1101 / 1102 (Jeddah municipality, 2023) or in the ministry's "Requirements for residential buildings" (MoMRAH, 2024) · (b) = read only in the base model code; the SBC number or value is *to verify* · (n) = *not verified* (title only, or not found). The code texts themselves (sbc.gov.sa) could not be opened; the 2024 edition of SBC 1101 / 1102 / 602 was not read. No clause number is invented. The designer of record confirms every figure.]

// ---------- the idea's geometry, READ from the files ----------
#let near(a, b) = calc.abs(a - b) < 1e-4
#let liwan = slabs-ff.find(s => near(s.at(0).at(1), 5.1) and near(s.at(0).at(3), 7.9)).at(0)        // the north liwan's slab bay (x0, y0, x1, y1)
#let back = slabs-ff.find(s => near(s.at(0).at(1), 16.65) and near(s.at(0).at(3), 19.25)).at(0)   // the back liwan's slab = the loggia's floor
#let sky = voids-roof.find(v => v.at(1) == "courtyard sky").at(0)       // the courtyard's sky opening
#let court-s = voids-roof.find(v => v.at(1) == "south court").at(0)     // the south court (open to the sky, over the men's majlis)
#let scourt-w = court-s.at(2) - court-s.at(0)   // R-11 (24 Dec 2026, owner): the south court's width, 4.70 again (x 4.25–8.95); the loggia and the void stay 3.70
#let dh = voids-ff.find(v => v.at(1) == "double-height void").at(0)     // the double-height living
#let bdepth(list, id) = float(list.find(b => b.at(0) == id).at(4).match(regex("(\d\.\d+)×(\d\.\d+)")).captures.at(1))
#let soffit = lvl.ff - lvl.slab                    // +3.40: the liwans' flush soffit (0.20 solid slab)
#let upstand = lvl.ff + bdepth(beams-ff, "B3′")    // +4.10: the top of the upstand edge beams B2′ / B3′ (0.50 above the slab), if they are built as upstands
#let r2-soffit = lvl.roof - bdepth(beams-roof, "R2")   // +6.75: the head of the living's courtyard glass
#let tall = (gf-head: 3.32, sill: lvl.ff + 0.15, head: r2-soffit, w: 0.45, n: 3, clear: 3.06)   // R-15 (29 Dec 2026, owner): the living's north wall (y 13.0): glazed doors to +3.32, then a SOLID wall with three tall windows 0.45 × 3.00 (+3.75 … the roof edge beam R2), between the pilasters 3.06 m apart (data/windows_idea.csv W-F28 … W-F30)
#let r5-soffit = lvl.roof - bdepth(beams-roof, "R5")   // +6.70: the loggia's south edge
#let r8-soffit = lvl.roof - bdepth(beams-roof, "R8")   // +6.60: the facade frame over the south court
#let dh-slab = float(slabs-roof.find(s => near(s.at(0).at(1), 13.0) and near(s.at(0).at(3), 19.25)).at(2))   // 0.22: the flat roof slab over the double height and the loggia
#let door-head = lvl.roof - dh-slab                // +6.98: the folding doors' head "hangs from the slab"
#let top-n = sec.coping-top       // +7.65: the north block's top round the courtyard (V11's roofline value in studies/sections.typ; the idea's roofline is NOT designed: S-3)
#let top-s = sec.south-parapet    // +8.00: the parapet top on y 13.0 (as the step-36 note takes it) and on the south facade y 24.25 (V11's value; NOT decided for the idea)
#let majlis-soffit = lvl.ff - majlis-d             // +3.25 (R-6)
#let box-of(word) = inner-boxes.find(b => repr(b.at(4)).contains(word))
#let olive = box-of("olive"); #let trough = box-of("water trough")
#let sky-w = sky.at(2) - sky.at(0); #let sky-d = sky.at(3) - sky.at(1); #let sky-area = sky-w * sky-d
// R-7 (22 Dec 2026, owner): the first floor steps 0.50 m in on both sides: the OPENING (sky) is 3.70 wide from the projections' soffit (+3.40) up; the courtyard FLOOR and the liwan keep the ground floor's 4.70 (court-w)
#let court-w = liwan.at(2) - liwan.at(0); #let proj = sky.at(0) - liwan.at(0)
#let before = (sky-w: 4.7, sky-area: 23.97, prop: 7.3 / 4.7, fold: 4.2)   // the state before R-7 (S-2 on idea-frozen-3)
#let fold-w = { let d = fam.doors.find(d => d.room == "Loggia (covered terrace)" and d.from == "Loggia (covered terrace)"); calc.abs(d.b.at(0) - d.a.at(0)) }
#let liwan-clear = (court-w - 0.2, liwan.at(3) - liwan.at(1) - 0.1)   // 4.5 × 2.7 (0.20 walls: 0.1 off each centre line)
#let poly-area(P) = calc.abs(range(P.len()).map(i => { let a = P.at(i); let b = P.at(calc.rem(i + 1, P.len())); a.at(0) * b.at(1) - b.at(0) * a.at(1) }).sum()) / 2
#let passage = GF.find(r => r.name == "Service passage")
// typed (positions from presentation.typ / studies/east_wing.typ, frozen at idea-frozen-3)
#let outlet = (x: 8.95, y0: 5.2, y1: 6.4, z0: 0.60, z1: 1.60)     // the malqaf's outlet in the liwan's east wall, raised louvres as L5
#let pass-open = (x: 8.95, y0: 6.6, y1: 7.75)                      // R-9 (22 Dec 2026, owner): the opening's south jamb at y 7.75 (the fin F-E1) · before: y1: 7.8 · the opening WITHOUT a door between the north liwan and the service passage
#let riwaq-door = (x: 4.25, y0: 9.1, y1: 10.5); #let path-w = 1.1  // the riwaq's sliding door and the 1.1 m path east of it (design_gf.typ step 12)
#let sink-win = (y0: 8.9, y1: 10.2); #let kit-win = (y0: 11.0, y1: 12.4)   // the kitchen's two windows onto the courtyard (x 8.95)
#let majlis-panes = ((4.6, 6.35), (6.85, 8.6))                    // the women's majlis's two panes 1.75 in the liwan's north wall y 5.1
#let bench = (off: 0.40, eye: 1.10, seat: 0.45, half: 0.1)        // design_gf.typ steps 36 / 37: the seated eye 0.40 from the wall's face, +1.10; a seat +0.45 (V11's seat test height)
#let v11 = (sky: (3.15, 6.5), floor: 24.9, wall: 7.3, svf: 0.07, score: (18, 1, 3), eye: 1.15, zone: 12.1)   // archive:studies/courtyard_haven.typ (H2, V10.0)

// ---------- L-08 · the sun (studies/sections.typ) ----------
#let lat = sec.latitude
#let alt = (w: sec.w-alt, e: sec.e-alt, s: sec.s-alt)
#let lat-register = 21.5; #let lat-station = 21.48   // the register's wording · tools/climate_taif.py's station (WMO 41036)

// ---------- L-01 · the light of the double-height living from the south (V11: two clerestory windows; the idea: the loggia and its folding doors) ----------
#let yd = back.at(1); #let ys = back.at(3); #let yf = court-s.at(3)   // the doors' plane y 16.65 · the loggia's open south edge y 19.25 · the south facade y 24.25
#let ray-h(top, y-top, y, a) = top - (y-top - y) * tand(a)   // the height at the plane y of the noon ray that grazes (y-top, top); the sun in the south
#let door-sun(a) = (hi: calc.min(ray-h(r5-soffit, ys, yd, a), door-head), lo: ray-h(top-s, yf, yd, a))   // lit on the doors' plane: under the loggia's edge beam, over the facade frame's top
#let door-share(a, sill) = { let d = door-sun(a); calc.clamp((d.hi - calc.max(d.lo, sill)) / (door-head - sill), 0, 1) }
#let l01 = (
  w-top: door-sun(alt.w).hi, w-floor: door-share(alt.w, lvl.ff), w-glass: door-share(alt.w, upstand), e-floor: door-share(alt.e, lvl.ff),
  loggia-w: calc.clamp(ys - calc.max(yd, ys - (r5-soffit - lvl.ff) / tand(alt.w)), 0, ys - yd),     // the depth of the loggia's floor in the winter noon sun
  loggia-e: calc.clamp(ys - calc.max(yd, ys - (r5-soffit - lvl.ff) / tand(alt.e)), 0, ys - yd),
  court-w: yf - (top-s - lvl.ff) / tand(alt.w) - ys,                                                 // the strip of the south court's floor lit over the frame's top (from its north edge)
  court-w-open: (r8-soffit - lvl.ff) / tand(alt.w),                                                  // + the strip lit UNDER the frame if the infill on y 24.25 is left open (from its south edge)
)
#let eye-dh = ((dh.at(1) + dh.at(3)) / 2, sec.eye.at(1))   // the seated eye in the middle of the idea's double-height living, +1.20 as V11's
#let l01-sky-s(edge) = calc.max(0, adeg(ys - eye-dh.at(0), r5-soffit - eye-dh.at(1)) - calc.max(adeg(yd - eye-dh.at(0), edge - eye-dh.at(1)), adeg(yf - eye-dh.at(0), top-s - eye-dh.at(1))))   // the sky band to the SOUTH (degrees)
#let l01-sky-n = adeg(eye-dh.at(0) - sky.at(3), r2-soffit - eye-dh.at(1)) - adeg(eye-dh.at(0) - sky.at(1), top-n - eye-dh.at(1))   // the sky band to the NORTH through the 7 m glass
#let l01-n = { let d = eye-dh.at(0) - sky.at(3); let a(z) = adeg(d, z - eye-dh.at(1)); let north = adeg(eye-dh.at(0) - sky.at(1), top-n - eye-dh.at(1)); (doors: calc.max(0, a(tall.gf-head) - north), tall: calc.max(0, a(tall.head) - calc.max(north, a(tall.sill)))) }   // R-15 (29 Dec 2026, owner): the sky to the north through the glazed doors (full width) and through the three tall windows only

// ---------- L-04 · the sky from the liwan benches (design_gf.typ steps 36 / 37) ----------
#let n-eye = (liwan.at(1) + bench.half + bench.off, bench.eye)                 // (5.6, +1.10)
#let n-edge(face) = adeg(face - n-eye.at(0), soffit - n-eye.at(1))             // under the liwan's soffit edge
#let n-par(yp, top) = adeg(yp - n-eye.at(0), top - n-eye.at(1))                // over the parapet on the courtyard's south side
#let l04 = (
  edge: n-edge(liwan.at(3) + 0.1), par: n-par(sky.at(3), top-s),              // the note's geometry: the edge at y 8.0, the parapet on the centre line y 13.0
  edge-f: n-edge(liwan.at(3) + 0.125), par-f: n-par(sky.at(3) - 0.125, top-s), // at the faces: the 0.25 beam's south face y 8.025, the 0.25 wall's north face y 12.875
  par-low: n-par(sky.at(3), lvl.roof),                                         // if the roof edge on y 13.0 had no parapet (+7.20)
  mid: adeg(liwan.at(3) + 0.1 - 6.5, soffit - bench.eye) - adeg(sky.at(3) - 6.5, top-s - bench.eye),   // a seat in the middle of the liwan (eye at y 6.5)
)
#let s-eye = (back.at(3) - bench.half - bench.off, bench.eye)                  // (18.75, +1.10)
#let l04b = (edge: adeg(s-eye.at(0) - (back.at(1) - 0.1), soffit - s-eye.at(1)), head: adeg(s-eye.at(0) - sky.at(3), r2-soffit - s-eye.at(1)), north: adeg(s-eye.at(0) - sky.at(1), top-n - s-eye.at(1)))
#let l04b-sill = adeg(s-eye.at(0) - sky.at(3), tall.sill - s-eye.at(1)); #let l04b-band = calc.min(l04b.edge, l04b.head) - calc.max(l04b.north, l04b-sill)   // R-15 (29 Dec 2026, owner): the band is seen through the three tall windows only (their sill below the north block's line)
#let l04-margin = l04.edge - l04.par; #let l04-margin-f = l04.edge-f - l04.par-f

// ---------- L-03 · the courtyard's sun, hour by hour (V11's test: a point is lit when its sun ray leaves through the sky opening; here also under the liwan's soffit edge) ----------
#let decl(n) = -23.44 * calc.cos(360deg / 365 * (n + 10))   // the day of the year → the sun's declination (degrees), the cosine approximation (± 1°)
#let sunvec(dec, h) = { let p = lat * 1deg; let d = dec * 1deg; let H = h * 15deg   // h = solar hours after noon → (east, north, up)
  (-calc.cos(d) * calc.sin(H), calc.cos(p) * calc.sin(d) - calc.sin(p) * calc.cos(d) * calc.cos(H), calc.sin(p) * calc.sin(d) + calc.cos(p) * calc.cos(d) * calc.cos(H)) }
#let lit(x, y, z, dec, h) = {
  let (e, n, u) = sunvec(dec, h)
  if u <= 0.02 { return false }
  let dy = -n
  if y < sky.at(1) - EPS {   // a point under the liwan's slab: the ray must leave under the soffit edge, between the liwan's side walls
    if dy <= 1e-6 { return false }
    let t = (sky.at(1) - y) / dy
    if z + u * t > soffit { return false }
    let xe = x + e * t
    if xe < liwan.at(0) or xe > liwan.at(2) { return false }
  }
  // R-7: the two 0.50 m projections: the ray must be inside the 3.70 m opening where it passes their soffit
  if z < soffit { let t3 = (soffit - z) / u; let x3 = x + e * t3; if x3 < sky.at(0) or x3 > sky.at(2) { return false } }
  let t1 = (top-n - z) / u; let t2 = (top-s - z) / u
  let x1 = x + e * t1; let y1 = y + dy * t1; let y2 = y + dy * t2
  x1 >= sky.at(0) and x1 <= sky.at(2) and y1 >= sky.at(1) and y2 <= sky.at(3)
}
#let xs5 = (4.85, 5.7, 6.6, 7.5, 8.35)   // five points across the 4.7 m width
#let sun-hours(y, z, n) = { let d = decl(n); range(-42, 43).map(k => xs5.filter(x => lit(x, y, z, d, k / 6)).len()).sum() / (6 * xs5.len()) }   // mean hours of direct sun in the day (10-minute steps, solar time)
#let lit-share(pts, n, h) = { let d = decl(n); pts.map(p => xs5.filter(x => lit(x, p.at(0), p.at(1), d, h)).len()).sum() / (pts.len() * xs5.len()) }
#let days = (("21 Dec", 355), ("21 Jan", 21), ("21 Feb", 52), ("21 Mar", 80), ("21 Jun", 172))
#let spots = (
  ("the liwan's bench at its north wall (ASSUMED, as the sky check)", liwan.at(1) + bench.half + 0.25, bench.seat),
  ("the middle of the liwan", (liwan.at(1) + liwan.at(3)) / 2, bench.seat),
  ("the liwan's open edge", liwan.at(3) - 0.3, bench.seat),
  ("the courtyard beside the olive", (olive.at(1) + olive.at(3)) / 2, bench.seat),
  ("the courtyard at the trough / the living glass", trough.at(3), bench.seat),
)
#let sun-rows = spots.map(((name, y, z)) => (name: name, y: y, hours: days.map(d => sun-hours(y, z, d.at(1)))))
#let seat-pts = spots.map(s => (s.at(1), s.at(2)))
#let summer-shade = (h16: 1 - lit-share(seat-pts, 202, 4), h18: 1 - lit-share(seat-pts, 202, 6), noon: lit-share(seat-pts, 202, 0))   // 21 Jul, solar 16:00 / 18:00 / noon
#let jan10 = lit-share(seat-pts, 21, -2)   // 21 Jan, solar 10:00
#let winter-wall = (lo: ray-h(top-s, sky.at(3), liwan.at(1) + bench.half, alt.w), hi: ray-h(soffit, liwan.at(3) + 0.1, liwan.at(1) + bench.half, alt.w))   // the band of winter noon sun on the liwan's back wall
#let floor-alt = adeg(sky.at(3) - sky.at(1), top-s)   // the noon altitude above which the sun reaches the courtyard's floor at the liwan's edge
#let ew-alt = adeg(liwan.at(2) - sky.at(0), top-n)                       // the same across the width (morning / afternoon)
#let svf(a, b, h) = 4 * calc.atan((a / 2) * (b / 2) / (h * calc.sqrt(h * h + a * a / 4 + b * b / 4))).rad() / (2 * calc.pi)   // V11's "sky view factor": the solid angle of the opening over the eye under its centre / 2π
#let svf-idea = svf(sky-w, sky-d, top-n - v11.eye); #let svf-v11 = svf(v11.sky.at(0), v11.sky.at(1), v11.wall - v11.eye)
#let prop-idea = v11.wall / sky-w; #let prop-idea-s = top-n / sky-w; #let prop-v11 = v11.wall / v11.sky.at(0)   // width : height = 1 : this (V11's own 7.3 m walls for a like-for-like figure; then the section's +7.65)
#let patch = (ew: 2 * adeg(top-n - v11.eye, sky-w / 2), ns: 2 * adeg(top-n - v11.eye, sky-d / 2))   // the sky patch from the eye under the opening's centre
#let gap = (pot-path: olive.at(0) - (riwaq-door.x + bench.half + path-w), trough-glass: sky.at(3) - trough.at(3), pot-trough: trough.at(1) - olive.at(3), jet-olive: olive.at(1) - (outlet.y0 + outlet.y1) / 2, jet-trough: trough.at(1) - (outlet.y0 + outlet.y1) / 2, trough-liwan: trough.at(1) - liwan.at(3), sink-trough: trough.at(1) - sink-win.y1)
// the 22 checks of courtyard_haven.typ and the 10 lines of courtyard_layout.typ's check list (the register says 9), re-run. V11 = H2's result (typed from the archive). Status: P pass · M partial · F fail · N not drawn (to re-plan) · G = group 4 re-runs it
#let P = "P"; #let M = "M"; #let F = "F"; #let N = "N"; #let G = "G"
#let haven = (
  ("1", [the breeze passes over the water / under the tree before the seats], P, F, [the outlet (x #f2(outlet.x), y #f1(outlet.y0)–#f1(outlet.y1)) blows WEST along the liwan; the olive is #f1(gap.jet-olive) m and the trough #f1(gap.jet-trough) m south of the jet's axis: 0 % of the jet over the water. Smallest fix (not applied): a small wall spout or bowl at the liwan's east end, or accept: the liwan is the cooled place]),
  ("2", [the seats downstream, no jet in the face], P, N, [no seat is drawn (the bench: "to re-plan"); a bench along the north wall would have its east end beside the outlet, the jet side-on at +#f2(outlet.z0)…+#f2(outlet.z1) (seated body height): the seats to place ≥ 3 m west or off the axis]),
  ("3", [the head faces the summer evening wind], P, G, [the malqaf's head is not drawn for the idea: M-03 checks 4–5 (group 4; S-3)]),
  ("4", [hot air can rise out], P, P, [#f1(sky-area) m² of sky straight over the floor (V11 #f1(v11.sky.at(0) * v11.sky.at(1)) m²); the liwan's soffit flush at +#f2(soffit): no downstand traps the air]),
  ("5", [summer shade 16:00 / 18:00 · winter sun 10:00], F, M, [21 Jul: #pc(summer-shade.h16) of the test points shaded at 16:00, #pc(summer-shade.h18) at 18:00 (solar time); #pc(summer-shade.noon) in the sun at noon (the liwan stays shaded). 21 Jan 10:00: #pc(jan10) lit (✗ as V11); but round NOON the sun reaches the liwan (the table below), where V11 had none at any hour]),
  ("6", [the olive shades in summer, lets the winter sun in], P, P, [the pot Ø 1.0 on the liwan's axis; the winter noon rays into the liwan pass at +#f1(ray-h(top-s, sky.at(3), (olive.at(1) + olive.at(3)) / 2, alt.w))…+#f1(ray-h(soffit, liwan.at(3) + 0.1, (olive.at(1) + olive.at(3)) / 2, alt.w)) over the pot: above a 2.5–3 m head (V11's olive, assumed)]),
  ("7", [the water moving, heard, safe], P, M, [the trough 2.1 × 0.95 is drawn; its fall, rim and depth are not restated for the idea (V11: 0.40 fall, rim +0.80, 0.35 deep): to carry. It is #f1(gap.trough-liwan) m from the liwan's edge: fainter there than V11's 2–4 m]),
  ("8", [leaves in the water], P, M, [the pot is #f1(gap.pot-trough) m from the trough (V11 ≈ 3 m): a 2 m head would overhang to within 0.5 m; the skimmer to keep]),
  ("9", [roots against the water, the drains, the waterproofing], P, P, [a fixed pot on the finished floor, as V11 (the engineer's note on its ≈ 1.2 t)]),
  ("10", [every seat sees the tree or the water], P, P, [from the liwan the axis runs olive → trough → the living's glass (as the drawing's labels say); seats ASSUMED facing south]),
  ("11", [conversation under 3.5 m], P, N, [not drawn; a straight bench #f1(liwan-clear.at(0)) m long puts its ends too far apart: an L or U group to plan in the #f1(liwan-clear.at(0)) × #f1(liwan-clear.at(1)) m liwan]),
  ("12", [the clearances], P, P, [the door path #f1(path-w) m (≥ 0.9), the pot #f2(gap.pot-path) m east of it; the trough #f2(gap.trough-glass) m from the living glass on its centre line (≥ 0.6\; #f2(gap.trough-glass - bench.half) to a 0.20 wall's face: tight); read from design_gf.typ]),
  ("13", [privacy from the guest route and the majlis], P, P, [as V11: the curtain inside the women's majlis (its two 1.75 panes are in the liwan's north wall, right at the seats: sound passes too)]),
  ("14", [the guest route never crosses the seating], P, M, [the riwaq's sliding door is the family's; NEW: the opening without a door to the service passage (y #f1(pass-open.y0)–#f1(pass-open.y1)) brings the service route into the liwan]),
  ("15", [the views in from the living, the majlis, the sink, the gallery], P, P, [the living's fixed glass: the trough, the olive, the liwan beyond; the sink window faces the olive; the kitchen's second window the trough; the two galleries look down]),
  ("16", [winter afternoons: sun, shelter], F, F, [sun: on the liwan for ≈ 1–2 h round noon only (the table), none later in the afternoon: ✗ by the letter, as V11; shelter: a still well ✓. The loggia and the south court are the winter sun rooms (L-01)]),
  ("17", [night light, no glare], P, N, [not designed for the idea's courtyard and liwan]),
  ("18", [acoustics: the water, the fan, the echo], M, M, [the well is as hard as V11's; NEW: the outlet opens straight onto the seats (the fan's noise at the liwan: group 4)]),
  ("19", [scent and planting without mess], P, M, [only the olive is drawn (V11: + a laurel pot and a jasmine on a wire): to re-place]),
  ("20", [the proportions and the sky view], F, F, [width : height 1 : #f2(prop-idea) with V11's 7.3 m walls (1 : #f2(prop-idea-s) with +#f2(top-n)); V11 1 : #f1(prop-v11)\; the good range ends at 1 : 1.5. The sky from the centre's eye: a patch #f0(patch.ew)° × #f0(patch.ns)°, factor #f2(svf-idea) (V11 #f2(svf-v11) by the same formula; good 0.2–0.4): #if svf-idea > svf-v11 + 0.005 [better] else [no better], still a well. *R-7:* it was 1 : #f2(before.prop) and #f2(svf(before.sky-w, sky-d, top-n - v11.eye)) with the 4.70 m opening]),
  ("21", [the drains, power, the malqaf door, cleaning], P, N, [no falls, drains, sockets or lighting circuit are drawn for the idea's courtyard and liwan (V11 had them); the malqaf's door is now in the laundry]),
  ("22", [the cooler option], P, G, [group 4 (M-03, N-3a): the idea's chamber (1.95 m²) cannot take it; option A puts it at the malqaf's head on the roof]),
)
#let layout = (
  ("a", [the whole floor level; the seating zone], P, N, [no levels are drawn; the covered zone = the liwan #f1(liwan-clear.at(0)) × #f1(liwan-clear.at(1)) = #f1(liwan-clear.at(0) * liwan-clear.at(1)) m² (V11's zone #f1(v11.zone) m²)]),
  ("b", [movable seating for 6 with backs, inside the zone], P, N, [not drawn]),
  ("c", [the paths free], P, P, [as check 12]),
  ("d", [the order along the breeze: outlet → olive → trough], P, F, [as check 1: the order is now on the VIEW from the liwan, not on the breeze]),
  ("e", [the trough in front of the sink window], P, M, [the olive is in front of the sink window; the trough starts #f1(gap.sink-trough) m south of it, in front of the kitchen's second window]),
  ("f", [the water falls ≥ 0.30, rim ≥ 0.75, depth ≤ 0.4], P, N, [not restated for the idea: carry V11's trough]),
  ("g", [the outlet raised, the louvres 15° south-east], P, M, [raised (+#f2(outlet.z0)…+#f2(outlet.z1)) ✓; it now faces west along the liwan: the louvres' angle to set again (group 4)]),
  ("h", [every seat sees the olive and the water; none faces the outlet within 3 m], P, N, [as checks 2 and 10: to re-plan]),
  ("i", [no TV; the living's glass fixed; the riwaq door the only door; the majlis curtain], P, M, [the glass fixed ✓, the sliding door ✓; the passage opening is a second way in]),
  ("j", [drainage: falls to linear drains, an overflow, the separate rain system], P, N, [not drawn (data: no courtyard drainage for the idea)]),
)
#let count(list, col, s) = list.filter(r => r.at(col) == s).len()
#let tally(list) = (P: count(list, 3, P), M: count(list, 3, M), F: count(list, 3, F), N: count(list, 3, N), G: count(list, 3, G))
#let th = tally(haven); #let tl = tally(layout)
#let mark(s) = if s == P { text(fill: accent, weight: "bold")[✓] } else if s == F { text(fill: red, weight: "bold")[✗] } else if s == M { text(fill: amber, weight: "bold")[part] } else if s == N { text(fill: gray, weight: "bold")[not drawn] } else { text(fill: blue, weight: "bold")[→ g4] }

// ---------- L-02 · the open liwan: the climate (typed from archive:studies/malqaf_L5.typ = tools/climate_taif.py, Taif station WMO 41036, 21.48° N, 1 478 m; Jan … Dec) ----------
#let clim = (
  tmax: (23.0, 25.0, 27.6, 30.0, 33.5, 36.2, 35.5, 35.5, 35.0, 31.0, 26.6, 23.9),
  tmin: (10.2, 11.7, 14.6, 17.2, 20.4, 24.0, 25.3, 24.9, 22.6, 17.9, 14.1, 11.3),
  tmin10: (7.0, 8.0, 11.0, 14.0, 18.0, 21.0, 23.0, 23.0, 20.0, 15.0, 12.0, 8.0),
  rh15: (36, 30, 25, 26, 19, 12, 15, 20, 15, 19, 34, 36),
  dust-seat: (4.7, 8.5, 17.3, 10.8, 6.4, 12.1, 8.4, 11.4, 4.8, 1.3, 0.7, 2.9),   // % of the seating hours 16–23 with dust
  pleasant: (21, 43, 65, 70, 76, 47, 53, 62, 71, 89, 65, 34),                      // % of the seating hours pleasant
  too-hot: (0, 0, 0, 1, 14, 36, 29, 25, 22, 2, 0, 0),                              // % of the seating hours above 32 °C
  too-cool: (46, 24, 8, 5, 1, 0, 0, 0, 0, 1, 11, 35),                              // % below 18 °C
  dust-days: (3.1, 6.3, 11.0, 8.3, 5.0, 8.0, 5.5, 7.8, 3.7, 1.2, 0.5, 1.8),        // days a year
)
#let dust-year = clim.dust-days.sum()
#let rain-depth(a) = soffit * tand(a)                       // the depth of the liwan's floor wetted by rain driven from the south at a° off the vertical
#let rain-bench = adeg(soffit, liwan.at(3) - (liwan.at(1) + bench.half + 0.5))   // the angle from which it reaches a 0.5 m bench at the north wall
#let rain-wall = adeg(soffit, liwan.at(3) - (liwan.at(1) + bench.half))          // … and the foot of the majlis panes
#let liwan-area = (liwan.at(2) - liwan.at(0)) * (liwan.at(3) - liwan.at(1))
#let line-len = (north: liwan.at(2) - liwan.at(0), west: liwan.at(3) - liwan.at(1), chamber: tower-csv.at(2).at(1) - liwan.at(1), opening: pass-open.y1 - pass-open.y0)
#let l02-rows = (
  ([*Dust*], [#f0(dust-year) dust days a year; dust in up to #f1(calc.max(..clim.dust-seat)) % of the evening seating hours (March); the malqaf's relay shuts its dampers above 50 µg/m³ PM2.5; the house runs at ≈ +5–10 Pa (docs/AIR_SYSTEM.md)],
    [The liwan's floor, seats and the #f1(poly-area(passage.P)) m² service passage (through the opening without a door) take the courtyard's dust: sweeping and hosing, no fabrics left out. The rooms stay filtered only if every door and pane on the new line is gasketed],
    [V11 had no furnished room in the courtyard's air: its line was three steel windows (W1–W3) and R-25 was met on all sides]),
  ([*Summer heat*], [#f0(calc.max(..clim.too-hot)) % of the June seating hours above 32 °C (22–29 % Jul–Sep); mean daily max #f1(calc.max(..clim.tmax)) °C; 15:00 humidity 12–20 %],
    [The liwan is in full shade at the summer noon (the slab covers #f1(liwan.at(3) - liwan.at(1)) m; the sun at #f1(alt.s)°) and the malqaf blows into it: an outdoor shaded room, never a cooled one. Its walls and its soffit (under the kids' room and the north gallery) now gain heat from outdoor air],
    [V11's rooms on the courtyard were all inside the cooled envelope]),
  ([*Winter cold*], [#f0(calc.max(..clim.too-cool)) % of the January seating hours below 18 °C (35 % in December); the coldest nights #f0(calc.min(..clim.tmin10))–8 °C],
    [The liwan is unheated outdoor space from December to February evenings; the noon sun reaches its bench then (L-03). The #f1(liwan-area) m² soffit is a floor over outdoor air under two first-floor rooms; the women's majlis loses heat through #f1(line-len.north) m of wall with two 1.75 m panes],
    [V11: no room had a floor over outdoor air round the courtyard]),
  ([*Insects*], [not measured in the files; the trough's water, the planting and the evening lights draw them; the breeze path has a 20 mm bird mesh only, no insect mesh (docs/AIR_SYSTEM.md)],
    [Mosquitoes and flies reach the seats, and the service passage beside the kitchen door, the maid's room and the laundry through the open way],
    [V11's courtyard was outdoors too, but nothing opened onto it except the riwaq's door]),
  ([*Rain*], [no rainfall table in the project's files (tools/climate_taif.py has none): to add],
    [The slab keeps vertical rain off; rain driven from the south at 15° / 30° off the vertical wets #f1(rain-depth(15)) / #f1(rain-depth(30)) m of the #f1(liwan-clear.at(1)) m floor, a bench at the north wall from #f0(rain-bench)°, the wall's foot from #f0(rain-wall)°. The liwan's floor is level with the courtyard's: without a fall and a drain the water runs to the passage opening and the walls],
    [V11 had falls, two slot drains and an overflow designed; the idea's courtyard has none drawn yet]),
)
#let l02-table(size: 6pt) = tbl((auto, 1fr, 1.5fr, 0.9fr), ([Effect], [The files' numbers (Taif station)], [What the open north liwan means], [What V11's closed line does better]), l02-rows, size: size)
#let l02-line = [*Where the air / thermal line runs now (to be built outside-grade: insulated, gasketed, weather-rated).* GROUND FLOOR: the liwan's north wall y #f1(liwan.at(1)) to the women's majlis with its two 1.75 m panes (#f1(line-len.north) m); its west wall to the riwaq (#f1(line-len.west) m\; no opening is listed in it); the malqaf chamber's wall with the outlet and its dampers (#f1(line-len.chamber) m); the opening without a door y #f1(pass-open.y0)–#f1(pass-open.y1): through it the SERVICE PASSAGE is outdoor air too, so the kitchen's door (y 7.9), the maid's room door and the laundry's door become outside doors unless a door closes that opening; and, as in V11, the riwaq's sliding door and window, the living's glazed face (R-16: a fixed screen, a black spandrel panel on the edge beam, the three tall windows of R-15 above) and the kitchen's two windows. FIRST FLOOR: the floor over the liwan (the kids' room, the north gallery: #f1(liwan-area) m² over outdoor air), the north gallery's glazing on y 7.9, the east gallery's and the suite's walls on the courtyard; the loggia is outdoors, so its folding doors and its two side doors are outside doors over the living. *By the drawings the BACK liwan is indoor* (inside the double-height living, behind the fixed glass on y 13.0): only the north liwan is open to the courtyard. If the owner means the back liwan open too, the whole living becomes outdoor air: not assessed here, to ask.]
#let mitigations = (
  ([A door in the passage opening], [Closes the service passage, not the liwan: the line goes back to ONE outside door instead of three (kitchen, maid's room, laundry); keeps dust, insects and cold out of the service side], [one gasketed outside-grade door ≈ 1.2 m, or a self-closing glazed leaf; the serving route gets a door]),
  ([An outside-grade envelope round the liwan], [Lets the rooms stay closed and filtered (R-25) with the liwan open: insulated north / west walls, the majlis panes double-glazed and gasketed, insulation under the #f1(liwan-area) m² soffit, a thermal break at the upstand B2′], [the insulation and the glazing to SBC 602 Table 5.2 ✓ (zone 2: walls U ≤ 0.454, glazing U ≤ 2.668, SHGC ≤ 0.25); ≈ 5–8 cm of soffit depth (the sky check's margin is small: L-04)]),
  ([Deep shade and movable blinds], [The slab already shades the liwan at the summer noon; roll-down outdoor blinds or sliding lattice panels on part of the open edge cut dust, low wind and winter draughts on the days that need it; open by default], [a head box under the soffit edge or a floor track; wind-rated fabric / timber; they take sky and sun when down]),
  ([Planting], [A jasmine on a wire, the laurel pot, the olive: leaves catch dust, shade the hard walls, scent the evening (V11's check 19)], [an irrigation point and a drain; no saucers with standing water (insects)]),
  ([Insect control], [The trough's pump running daily, no standing water, trapped drains; warm low lights away from the seats; a ceiling fan over them; insect screens on every opening window of the rooms round the courtyard], [a fine mesh on the malqaf outlet costs breeze: to weigh in group 4; upkeep of the water]),
  ([Rain sills and falls], [A 1–1.5 % fall away from the walls to a slot drain along the liwan's open edge; a raised sill or a drained threshold at the passage opening and each door; a drip groove under the soffit edge; an overflow below the door level], [the floor build-up and the drain run (group 4); level thresholds against raised sills: R-08's ≤ 15 mm at the glass; #sbc.storm]),
  ([Wind and dust screens], [The courtyard is a still well; the dust comes down from above: washable hard finishes, a floor hosed to the drain, a closed store for the cushions, a mat well at the riwaq's door], [a cupboard in the liwan or the riwaq; cleaning after each dust day (≈ #f0(dust-year) a year)]),
  ([Winter comfort], [Seats placed where the noon sun lands (the bench wall); radiant heaters under the soffit or a fire bowl; the loggia and the south court as the winter sun rooms], [outdoor-rated radiant heaters ≈ 1.5–2 kW each on their own circuit; running cost]),
  ([Summer comfort], [Wet-rated ceiling fans under the soffit; the malqaf's breeze and the cooler option (dry air: 12–20 % at 15:00); light floor and walls], [fan points in the slab now; the cooler's water point and drain (group 4)]),
  ([Outdoor-grade fittings], [The liwan is built as outside: IP44 or better sockets and lights, a non-slip floor, a rendered or cement-board soffit (no gypsum), stainless fixings], [a little more than indoor finishes; decided at the finishes stage]),
)
#let mitigation-table(size: 6pt) = tbl((auto, 1.5fr, 1fr), ([Mitigation that KEEPS the liwan open (a proposal: nothing applied)], [What it does], [What it costs / needs]), mitigations.map(((a, b, c)) => ([*#a*], [#b], [#c])), size: size)

// ---------- verdicts, winners, FAILs ----------
#let l04-ok = l04-margin > 0 and l04b-band > 0
#let winners = ("L-01": "V11", "L-03": "V11", "L-05": "tie", "L-06": "tie", "L-07": "tie", "L-08": "tie")   // SCORED rows only: L-02 (the owner's decision) and L-04 (idea-only) are not scored
#let fails = (
  if not l04-ok { ("L-04 · the sky from the liwan bench", [the bench eye no longer sees the sky over the parapet (#f1(l04.edge)° under the soffit edge against #f1(l04.par)°)], [a lower parapet on y 13.0 or the eye further south]) },
).filter(f => f != none)
// ---------- the running score: groups 2–5 against V11 (groups 2–3: studies/g3_escape.typ; group 4: studies/g4_services.typ; group 5: here) ----------
#let tally-of(w) = (idea: w.values().filter(v => v == "idea").len(), v11: w.values().filter(v => v == "V11").len(), tie: w.values().filter(v => v == "tie").len())
#let score = tally-of(winners)
#let all-winners = g3.all-winners + g4.winners + winners
#let running = (g23: g3.score, g4: g4.score, g5: score, all: tally-of(all-winners))
#let g23-fail-ids = (g3.g2.fails + g3.fails).map(f => f.at(0).split(" ").at(0))   // R-7: read, not typed (T-01 since the 0.50 m projection, E-05)
#let running-fails = g23-fail-ids + g4.fail-ids + fails.map(f => f.at(0).split(" ").at(0))   // E-05 (the laundry door) is the one open FAIL of groups 2–3
#assert(g3.open-fails == g23-fail-ids.len(), message: "the open FAILs of groups 2–3 do not match their ids")
#let score-line = "Group 5 (S-2, 21 Dec 2026), " + str(winners.len()) + " scored rows: idea " + str(score.idea) + " · V11 " + str(score.v11) + " · tie " + str(score.tie) + " (L-02 the owner's decision and L-04 idea-only: not scored); open FAILs " + str(fails.len())
#let running-line = "Groups 2–5 after R-11 (24 Dec 2026: the free room and the gym on the majlis column lines, the south court 4.70, 48 added columns, the RC lift core; T-01, T-06, E-08 and L-01 re-run, no winner changes; R-10: the fins 0.72 m out and proud to the roof), " + str(all-winners.len()) + " scored rows: idea " + str(running.all.idea) + " · V11 " + str(running.all.v11) + " · tie " + str(running.all.tie) + " (groups 2–3: " + str(running.g23.idea) + " · " + str(running.g23.v11) + " · " + str(running.g23.tie) + "; group 4: " + str(running.g4.idea) + " · " + str(running.g4.v11) + " · " + str(running.g4.tie) + "; group 5: " + str(running.g5.idea) + " · " + str(running.g5.v11) + " · " + str(running.g5.tie) + "); open FAILs " + str(running-fails.len()) + (if running-fails.len() > 0 { " (" + running-fails.join(", ") + ")" } else { "" }) + " (R-8: idea 3 · V11 10 · tie 13; 2 open FAILs, E-05 and M-09)"
#let running-table(size: 6pt) = tbl((1fr, auto, auto, auto, auto), ([Running score against V11 (one point per scored row)], [idea], [V11], [tie], [open FAILs]), (
  ([Groups 2–3 · structure, stair / lift / escape (R-9): #g3.all-winners.len() rows], [#running.g23.idea], [#running.g23.v11], [#running.g23.tie], [#g23-fail-ids.len()#if g23-fail-ids.len() > 0 [ (#g23-fail-ids.join(", "))]]),
  ([Group 4 · services (S-2 · R-9): #g4.winners.len() rows · #g4.winners.pairs().map(((k, w)) => k + " " + w).join(" · ")], [#running.g4.idea], [#running.g4.v11], [#running.g4.tie], [#g4.fail-ids.len()#if g4.fail-ids.len() > 0 [ (#g4.fail-ids.join(", "))]]),
  ([Group 5 · environment (S-2): #winners.len() rows · #winners.pairs().map(((k, w)) => k + " " + w).join(" · ") · L-02 and L-04 not scored], [#running.g5.idea], [#running.g5.v11], [#running.g5.tie], [#fails.len()]),
  ([*Groups 2–5: #all-winners.len() rows*], [*#running.all.idea*], [*#running.all.v11*], [*#running.all.tie*], [*#running-fails.len()*#if running-fails.len() > 0 [ (#running-fails.join(", "))]]),
), size: size)
#let fail-table(size: 6pt) = tbl((auto, 1.2fr, 1fr), ([FAIL], [What], [The smallest fix]), if fails.len() == 0 { (([#text(fill: accent, weight: "bold")[none]], [No stated criterion of group 5 is failed. Three rows are CHECK (L-01, L-03, L-04) and L-02 is the owner's decision; L-05 and L-07 stay open as in V11], [—]),) } else { fails.map(((a, b, c)) => ([#text(fill: red, weight: "bold")[#a]], [#b], [#c])) }, size: size)
#let W(s) = if s == "idea" { text(fill: accent, weight: "bold")[idea] } else if s == "V11" { text(fill: blue, weight: "bold")[V11] } else { text(weight: "bold")[tie] }

#let study-table(size: 6pt) = tbl((auto, 0.66fr, 0.9fr, 1.15fr, 0.8fr, 2.05fr, auto, auto), ([Id], [Study / check], [The criterion with its source], [SBC reference], [V11.0], [Idea (S-2; R-7: L-01 / 03 / 04 / 06 re-run on the 3.70 opening)], [PASS / FAIL / CHECK], [Winner]), (
  ([L-01], [The clerestory's sun: the double-height living's light from the south], [studies/sections.typ (sun-share, sky-share): the share of the opening's height in direct sun at solar noon (21 Dec, equinox) and the sky seen from the seated eye; reported shares, no threshold],
    [#sbc.light],
    [two clerestory windows 1.0 × 1.0 behind the 4.75 m court: #pc(sec.light.winter) winter sun, #pc(sec.light.equinox) equinox, the sky on #pc(sec.light.sky) of their height],
    [*R-11 (owner): the south court #f1(scourt-w) m wide again; the noon section and the shares below are unchanged.* *R-10: the folding doors and the living's courtyard glass 3.06 m, between the pilasters.* *R-7 re-run:* the N–S geometry is unchanged, but the folding doors are #f2(fold-w) m wide (were #f2(before.fold)) and the loggia #f1(sky-w) (was #f1(before.sky-w)): the same shares on #pc(1 - fold-w / before.fold) less glass. NO clerestory: the living's south side is the loggia (2.60 deep, covered, edge beam soffit +#f2(r5-soffit)) and its folding doors on y #f2(yd), behind the #f2(yf - ys) m south court (frame top +#f2(top-s), assumed). 21 Dec noon (#f1(alt.w)°): the sun lies on the WHOLE loggia floor (#f2(l01.loggia-w) m) but only up to +#f2(l01.w-top) on the doors' plane = #pc(l01.w-floor) of the opening +#f2(lvl.ff)…+#f2(door-head), and #pc(l01.w-glass) above a +#f2(upstand) upstand (B3′): no direct winter noon sun enters the living. Equinox: #pc(l01.e-floor) on the doors, #f2(l01.loggia-e) m of the loggia floor. From the eye (+#f1(eye-dh.at(1)), mid-living) the sky to the south: #f1(l01-sky-s(upstand))° (the loggia's roof); to the north: #f1(l01-n.doors)° through the fixed glazed screen (R-16) and #f1(l01-n.tall)° through the three tall windows only (*R-15:* 3 × #f2(tall.w) m of the #f2(tall.clear) m, a solid wall beside them; before: a #f1(l01-sky-n)° band through glass assumed 7 m high). The south court's floor at 21 Dec noon: a #f2(l01.court-w) m strip, + #f2(l01.court-w-open) m if the frame's infill on y #f2(yf) stays open],
    [#CHECK], [#W(winners.at("L-01"))]),
  ([L-02], [The courtyard enclosure: the open liwan], [archive:studies/courtyard_enclosure.typ (review Y-01), R-25: one continuous air / thermal line, a closed filtered house. THE OWNER'S DECISION: the liwans open to the courtyard permanently: assessed, not scored],
    [#sbc.envelope],
    [option A adopted (V6.4 / V7.0): W1 / W2 / W3 close the house round the courtyard],
    [The north liwan (#f1(liwan-clear.at(0)) × #f1(liwan-clear.at(1)) m clear, under a slab at +#f2(lvl.ff)) is outdoor air for good; through the opening without a door (y #f1(pass-open.y0)–#f1(pass-open.y1)) so is the #f1(poly-area(passage.P)) m² service passage. The line now runs along the liwan's three walls, its #f1(liwan-area) m² soffit and three service doors. By the drawings the back liwan is INDOOR. The five effects, where the line runs and the mitigations that keep it open: the tables on the next page],
    [#CHECK], [— (not scored: the owner's decision)]),
  ([L-03], [The courtyard as the family's haven], [archive:studies/courtyard_haven.typ (22 checks) and courtyard_layout.typ; the adopted layout H2 scored best],
    [#sbc.practice],
    [H2: #v11.score.at(0) pass · #v11.score.at(1) partial · #v11.score.at(2) fail (no winter sun on any seat, the deep well 1 : #f1(prop-v11)); the layout's own checks all pass],
    [*R-10: the fins #f2(fin.l) m out, proud to the roof; the checks stand.* *R-8:* fin columns at y 7.9 and y 13.0: #f2(court-w - 0.2) m clear between the walls, #f2(sky-w - 2 * fin.proud) between the fins; the strip under the projection open, the same floor. *R-7 re-run:* the courtyard floor #f1(court-w) × #f1(sky-d) under an opening #f1(sky-w) × #f1(sky-d) (the two #f2(proj) m projections from +#f2(soffit) up): sky #f1(sky-area) m² (was #f1(before.sky-area)\; V11 #f1(v11.sky.at(0) * v11.sky.at(1))), 1 : #f2(prop-idea) (was 1 : #f2(before.prop)), with the north liwan; only the olive, the trough, the outlet and the riwaq's door are drawn; *R-15b: + the north liwan's near-U bench 0.72*. The 22 checks re-run: #th.P pass · #th.M partial · #th.F fail · #th.N not drawn · #th.G to group 4; the layout's #layout.len(): #tl.P · #tl.M · #tl.F · #tl.N. BETTER than V11 on its inherent fails: #f1(sky-area) m² of sky (V11 #f1(v11.sky.at(0) * v11.sky.at(1))), 1 : #f2(prop-idea) (V11 1 : #f1(prop-v11)), winter noon sun on the liwan (#f1(sun-rows.at(0).hours.at(1)) h on the bench on 21 Jan, #f1(sun-rows.at(1).hours.at(2)) h mid-liwan on 21 Feb; V11 none). WORSE: the breeze misses the water and the tree; seating, drains, light and power are not planned],
    [#CHECK], [#W(winners.at("L-03"))]),
  ([L-04], [The sky from the liwan benches], [design_gf.typ steps 36 / 37: the seated eye's view under the soffit edge (43.8°) above the parapet line (43.0°)],
    [#sbc.practice],
    [idea-only (not in V11)],
    [NORTH liwan, eye (y #f1(n-eye.at(0)), +#f2(n-eye.at(1))): #f1(l04.edge)° under the edge against #f1(l04.par)° over the +#f2(top-s) parapet on y #f1(sky.at(3)): the sky by #f1(l04-margin)° only; at the built faces (the beam's y 8.025, the wall's y 12.875) #f1(l04.edge-f)° against #f1(l04.par-f)°: #f1(l04-margin-f)°. The parapet there is NOT decided: with the roof edge at +#f2(lvl.roof) the line drops to #f1(l04.par-low)°; from mid-liwan the band is #f1(l04.mid)°. BACK liwan, eye (y #f2(s-eye.at(0))): up to #f1(calc.min(l04b.edge, l04b.head))° (the tall windows' head +#f2(r2-soffit)) over the north block's top at #f1(l04b.north)° (y #f1(sky.at(1)), +#f2(top-n)): a #f1(l04b-band)° band, *since R-15 through the three tall windows only* (3 × #f2(tall.w) m; their sill at #f1(l04b-sill)° is under that line) (the note's 16.4° took the top on y 6.5)],
    [#if l04-ok [#CHECK] else [#verdict(false)]], [— (idea-only: not scored)]),
  ([L-05], [Daylight simulation], [open items, review V-19: BS EN 17037 (not done)],
    [as L-01: SBC 1101 §303.1 ✓ (8 % glazing; a room lit through another); no daylight-simulation rule found],
    [open],
    [open, as V11. To cover first: the double-height living (no direct winter sun: L-01), the kids' room (no outside wall: a fixed glazed panel onto the north gallery), the women's majlis behind the #f1(liwan.at(3) - liwan.at(1)) m liwan],
    [#OPEN], [#W(winners.at("L-05"))]),
  ([L-06], [Sections and levels], [studies/sections.typ; the levels to confirm with the engineer],
    [#sbc.ceiling],
    [drawn (the V11 record)],
    [DRAWN here: N–S through the courtyard (x 6.6) and E–W (y 10.4) with ±0.00, +#f2(lvl.ff), +#f2(lvl.roof), the liwans' soffit +#f2(soffit), the kitchen ceiling +#f2(kitchen-ceiling), the majlis soffit +#f2(majlis-soffit) (all ≥ 2.10), the noon sun and the sight lines. Still to draw: the elevations and the roofline (parapets, copings, the malqaf's head, the frame on y #f2(yf)) = S-3; studies/sections.typ itself is still V11's record],
    [#verdict(true)], [#W(winners.at("L-06"))]),
  ([L-07], [Acoustics: the double-height living; the gym], [open items, review E-07: finishes and absorption; a gym / bedroom double wall Rw ≈ 55 dB (practice)],
    [#sbc.sound],
    [open],
    [open, as V11. Changed facts: the gym is the EAST room over the men's majlis (R-6: a 15–20 mm floating floor, 5 kN/m² + equipment loads, the engineer); its walls meet the family living and the south court, not a bedroom: the free room is beside the suite bedroom, so the Rw ≈ 55 wall moves to the gym / family-living wall on y 19.25. The living is now open to the back liwan, and the loggia's folding doors open onto its void],
    [#OPEN], [#W(winners.at("L-07"))]),
  ([L-08], [Sun angles and climate], [studies/sections.typ (latitude) and tools/climate_taif.py: the noon sun at 21 Dec / equinox / 21 Jun],
    [#sbc.practice],
    [used: 45.0° / 68.5° / 92° (lat 21.5)],
    [still true, the same site: studies/sections.typ computes #f1(alt.w)° / #f1(alt.e)° / #f1(alt.s)° from latitude #f1(lat)° (the register's text says #f1(lat-register)°, the climate station is at #f2(lat-station)° N: under 0.2° either way). The climate tables are V11's (tools/climate_taif.py), re-used for L-02; no rainfall table yet],
    [#verdict(true)], [#W(winners.at("L-08"))]),
), size: size)

#let haven-table(size: 5.6pt) = tbl((auto, 0.8fr, auto, auto, 2fr), ([\#], [Check (V11's wording, shortened)], [V11 H2], [Idea], [The idea, from the files]),
  haven.map(((n, t, a, b, c)) => ([#n], [#t], [#mark(a)], [#mark(b)], [#c])) + (([], [*the layout's check list (courtyard_layout.typ)*], [], [], []),) + layout.map(((n, t, a, b, c)) => ([#n], [#t], [#mark(a)], [#mark(b)], [#c])), size: size)
#let sun-table(size: 5.8pt) = tbl((1fr,) + days.map(_ => auto), ([Hours of direct sun in the day (mean of five points across the width, seat +#f2(bench.seat))],) + days.map(d => [#d.at(0)]), sun-rows.map(r => ([#r.name (y #f1(r.y))],) + r.hours.map(h => [#f1(h) h])), size: size)

// ---------- L-06 · the two environmental sections (drawn from the rooms CSVs, the slabs, the beams and the levels above) ----------
#let cut-rooms(rooms, axis, c) = {   // axis "x": a N–S cut at x = c → (name, lo, hi) along y · axis "y": an E–W cut at y = c → along x
  let out = ()
  for r in rooms {
    let hits = ()
    for i in range(r.P.len()) {
      let a = r.P.at(i); let b = r.P.at(calc.rem(i + 1, r.P.len()))
      if axis == "x" { if calc.abs(a.at(1) - b.at(1)) < EPS and calc.min(a.at(0), b.at(0)) < c and c < calc.max(a.at(0), b.at(0)) { hits.push(a.at(1)) } }
      else { if calc.abs(a.at(0) - b.at(0)) < EPS and calc.min(a.at(1), b.at(1)) < c and c < calc.max(a.at(1), b.at(1)) { hits.push(a.at(0)) } }
    }
    let h = hits.sorted()
    for k in range(calc.quo(h.len(), 2)) { out.push((r.name, h.at(2 * k), h.at(2 * k + 1))) }
  }
  out.sorted(key: t => t.at(1))
}
#let cut-x = 6.6; #let cut-y = 10.4
#let short(n) = n.split(" (").at(0).split(" · ").at(0)
#let col-w = blue; #let col-e = amber; #let col-s = red; #let col-v = accent   // winter · equinox · summer · sight lines
#let lbl(s, body) = box(fill: rgb("#fbfaf6"), outset: 0.6pt, text(s, fill: ink, body))
#let ns-section(length: 0.9cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let wall = 0.7pt + ink; let thin = 0.3pt + ink; let glass = 1pt + rgb("#5b9bd5"); let conc = luma(205)
  let gf = cut-rooms(GF, "x", cut-x); let ff = cut-rooms(FF, "x", cut-x)
  let built = ff.filter(r => not r.at(0).contains("open to the sky"))
  let y0 = calc.min(..gf.map(r => r.at(1))); let y1 = calc.max(..gf.map(r => r.at(2)))
  let special-gf = (dh.at(1), dh.at(3))                     // y 13.0: the 7 m glass · y 16.65: open (the back liwan is open to the living: design_gf.typ step 37)
  let special-ff = (liwan.at(3), yd, ys, yf)                // y 7.9 glazing · y 16.65 folding doors · y 19.25 open · y 24.25 the frame
  line((y0 - 0.3, 0), (y1 + 0.3, 0), stroke: 0.9pt + ink)
  // slabs: the first floor under every FF room, the roof over every built FF room and the double height
  for (n, lo, hi) in ff { let t = if lo >= ys - EPS { majlis-d } else { lvl.slab }; rect((lo, lvl.ff - t), (hi, lvl.ff), fill: conc, stroke: thin) }
  for (n, lo, hi) in built { rect((lo, lvl.roof - lvl.slab), (hi, lvl.roof), fill: conc, stroke: thin) }
  rect((dh.at(1), lvl.roof - dh-slab), (yd, lvl.roof), fill: conc, stroke: thin)
  // walls
  for y in gf.map(r => (r.at(1), r.at(2))).flatten().dedup() { if special-gf.all(s => not near(s, y)) { line((y, 0), (y, lvl.ff - lvl.slab), stroke: wall) } }
  for y in built.map(r => (r.at(1), r.at(2))).flatten().dedup() { if special-ff.all(s => not near(s, y)) { line((y, lvl.ff), (y, lvl.roof - lvl.slab), stroke: wall) } }
  line((y0, lvl.roof), (y0, top-n), stroke: wall); line((liwan.at(3), lvl.roof), (liwan.at(3), top-n), stroke: wall)                       // the north block's copings (V11's +7.65)
  line((sky.at(3), lvl.roof), (sky.at(3), top-s), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed")); line((yf, lvl.roof), (yf, top-s), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))   // +8.00: assumed
  // the liwans' upstands, the roof edge beams
  for y in (liwan.at(3), yd) { rect((y - 0.125, soffit), (y + 0.125, upstand), fill: conc, stroke: thin) }
  for (y, s) in ((liwan.at(3), lvl.roof - bdepth(beams-roof, "R1")), (sky.at(3), r2-soffit), (ys, r5-soffit), (yf, r8-soffit)) { rect((y - 0.125, s), (y + 0.125, lvl.roof), fill: conc, stroke: thin) }
  // glass: the north gallery's glazing, the living's 7 m glass, the loggia's folding doors; the guard on the south court (assumed +1.10)
  line((liwan.at(3), upstand), (liwan.at(3), lvl.roof - bdepth(beams-roof, "R1")), stroke: glass); line((sky.at(3), 0), (sky.at(3), tall.gf-head), stroke: glass); rect((sky.at(3) - 0.125, tall.gf-head), (sky.at(3) + 0.125, tall.sill), fill: conc, stroke: thin); line((sky.at(3), tall.sill), (sky.at(3), r2-soffit), stroke: glass); line((yd, upstand), (yd, door-head), stroke: glass)
  line((yf, lvl.ff), (yf, lvl.ff + sec.guard), stroke: wall)
  // the olive, the trough, the benches (assumed)
  rect((olive.at(1), 0), (olive.at(3), 0.8), stroke: thin); circle(((olive.at(1) + olive.at(3)) / 2, 2.3), radius: 0.95, stroke: (paint: accent, thickness: 0.4pt, dash: "dotted")); line(((olive.at(1) + olive.at(3)) / 2, 0.8), ((olive.at(1) + olive.at(3)) / 2, 1.5), stroke: thin)
  rect((trough.at(1), 0), (trough.at(3), 0.8), stroke: thin, fill: rgb("#d9e8f5"))
  rect((liwan.at(1) + 0.1, 0), (liwan.at(1) + 0.6, bench.seat), stroke: (paint: ink, thickness: 0.3pt, dash: "dashed")); rect((back.at(3) - 0.85, 0), (back.at(3) - 0.1, bench.seat), stroke: (paint: ink, thickness: 0.3pt, dash: "dashed"))
  // R-8: the three WEST fin columns seen beyond the cut (0.30 along y, up to the edge beam's soffit)
  for c in fins.filter(c => c.x < cut-x) { rect((c.y - fin.t / 2, 0), (c.y + fin.t / 2, if c.y < 16 { fin.top } else { lvl.roof - 0.22 }), fill: amber.transparentize(80%), stroke: 0.5pt + amber) }   // R-10 (23 Dec 2026, owner): the fins continue as pilasters proud to the roof (the kerb's coping in the courtyard, the roof's soffit inside the living) · before: up to the edge beam's soffit
  content((13.0 + 0.25, 1.75), anchor: "west", lbl(4.3pt, text(fill: amber)[fins beyond · R-10: proud to the roof])) 
  // the noon sun: the ray that grazes G, drawn from +9.3 down to the level zl
  let ray(G, a, zl, c) = { let t = tand(a); let p(z) = (G.at(0) + (z - G.at(1)) / t, z); line(p(9.3), p(zl), stroke: 0.5pt + c, mark: (end: ">", scale: 0.35, fill: c)) }
  ray((sky.at(3), top-s), alt.w, winter-wall.lo, col-w); ray((liwan.at(3) + 0.1, soffit), alt.w, winter-wall.hi, col-w)
  ray((yf, top-s), alt.w, lvl.ff, col-w); ray((ys, r5-soffit), alt.w, l01.w-top, col-w)
  ray((sky.at(3), top-s), alt.e, 0, col-e); ray((ys, r5-soffit), alt.e, lvl.ff, col-e); ray((yf, top-s), alt.e, lvl.ff, col-e)
  ray((liwan.at(3), top-n), alt.s, 0, col-s); ray((sky.at(3) - 0.5, top-s), alt.s, 0, col-s); ray((yf - 2.0, top-s), alt.s, lvl.ff, col-s)
  // the sight lines from the two benches
  let sight(e, q, ext) = { let k = (q.at(1) - e.at(1)) / (q.at(0) - e.at(0)); let x2 = q.at(0) + ext * (if q.at(0) > e.at(0) { 1 } else { -1 }); line(e, (x2, e.at(1) + k * (x2 - e.at(0))), stroke: (paint: col-v, thickness: 0.5pt, dash: "dashed")) }
  circle(n-eye, radius: 0.09, fill: col-v, stroke: none); circle(s-eye, radius: 0.09, fill: col-v, stroke: none)
  sight(n-eye, (liwan.at(3) + 0.1, soffit), 5.4); sight(n-eye, (sky.at(3), top-s), 1.0)
  sight(s-eye, (sky.at(3), r2-soffit), 2.6); sight(s-eye, (sky.at(1), top-n), 1.0)
  // room names and levels
  for (n, lo, hi) in gf { content(((lo + hi) / 2, if n == "Courtyard" { -0.45 } else { 2.6 }), lbl(4.3pt, if n == "Courtyard" [north liwan (open) · courtyard (open to the sky)] else [#short(n)])) }
  for (n, lo, hi) in ff { content(((lo + hi) / 2, if lo >= yd - EPS { 4.25 } else { 5.6 }), lbl(4.3pt, short(n))) }
  content(((dh.at(1) + dh.at(3)) / 2, 3.0), lbl(4.3pt)[double height])
  for (z, t) in ((0, [±0.00]), (soffit, [+#f2(soffit)]), (lvl.ff, [+#f2(lvl.ff)]), (lvl.roof, [+#f2(lvl.roof)]), (top-n, [+#f2(top-n)])) { line((y0 - 1.0, z), (y0 - 0.4, z), stroke: 0.25pt + gray); content((y0 - 1.05, z), anchor: "east", lbl(4.3pt, t)) }
  for (z, t) in ((majlis-soffit, [+#f2(majlis-soffit)]), (lvl.ff, [+#f2(lvl.ff)]), (r5-soffit, [+#f2(r5-soffit)]), (top-s, [+#f2(top-s)])) { line((y1 + 0.4, z), (y1 + 0.9, z), stroke: 0.25pt + gray); content((y1 + 0.95, z), anchor: "west", lbl(4.3pt, t)) }
  content((y0, 8.6), anchor: "west", lbl(6pt)[*N*]); content((y1, 8.6), anchor: "east", lbl(6pt)[*S*])
  content(((y0 + y1) / 2, -1.05), lbl(5pt)[*N–S section at x #f1(cut-x) (looking west)* · #text(fill: col-w)[21 Dec noon #f1(alt.w)°] · #text(fill: col-e)[equinox #f1(alt.e)°] · #text(fill: col-s)[21 Jun #f1(alt.s)°] · #text(fill: col-v)[sight lines from the two benches (assumed seats)] · dashed: the +#f2(top-s) parapets are V11's, not decided (S-3) · +#f2(majlis-soffit) = the majlis soffit])
})
#let ew-section(length: 0.9cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let wall = 0.7pt + ink; let thin = 0.3pt + ink; let glass = 1pt + rgb("#5b9bd5"); let conc = luma(205)
  let gf = cut-rooms(GF, "y", cut-y); let ff = cut-rooms(FF, "y", cut-y)
  let x0 = calc.min(..gf.map(r => r.at(1))); let x1 = calc.max(..gf.map(r => r.at(2)))
  line((x0 - 0.3, 0), (x1 + 0.3, 0), stroke: 0.9pt + ink)
  for (n, lo, hi) in ff { rect((lo, lvl.ff - lvl.slab), (hi, lvl.ff), fill: conc, stroke: thin); rect((lo, lvl.roof - lvl.slab), (hi, lvl.roof), fill: conc, stroke: thin) }
  for x in gf.map(r => (r.at(1), r.at(2))).flatten().dedup() { line((x, 0), (x, lvl.ff - lvl.slab), stroke: wall) }
  for x in ff.map(r => (r.at(1), r.at(2))).flatten().dedup() { line((x, lvl.ff), (x, lvl.roof - lvl.slab), stroke: wall) }
  for x in (x0, sky.at(0), sky.at(2), x1) { line((x, lvl.roof), (x, top-n), stroke: wall) }
  line((riwaq-door.x, 0), (riwaq-door.x, 2.1), stroke: glass)   // the riwaq's sliding door (the cut passes through it; head 2.10 = the default, assumed)
  // the north liwan and the north gallery's glazing, seen beyond
  rect((liwan.at(0) + 0.1, 0), (liwan.at(2) - 0.1, soffit), stroke: (paint: ink, thickness: 0.3pt, dash: "dotted")); rect((liwan.at(0) + 0.1, upstand), (liwan.at(2) - 0.1, lvl.roof - bdepth(beams-roof, "R1")), stroke: (paint: rgb("#5b9bd5"), thickness: 0.3pt, dash: "dotted"))
  content(((sky.at(0) + sky.at(2)) / 2, soffit - 0.35), lbl(4.3pt)[north liwan beyond · soffit +#f2(soffit)]); content(((sky.at(0) + sky.at(2)) / 2, 5.5), lbl(4.3pt)[north gallery's glazing beyond])
  rect((olive.at(0), 0), (olive.at(2), 0.8), stroke: thin); circle(((olive.at(0) + olive.at(2)) / 2, 2.3), radius: 0.95, stroke: (paint: accent, thickness: 0.4pt, dash: "dotted")); line(((olive.at(0) + olive.at(2)) / 2, 0.8), ((olive.at(0) + olive.at(2)) / 2, 1.5), stroke: thin)
  // the kitchen's gypsum ceiling and its drop beams (B-F seen, B-G cut)
  let kit = gf.filter(r => r.at(1) >= liwan.at(2) - EPS)
  line((liwan.at(2), kitchen-ceiling), (x1, kitchen-ceiling), stroke: (paint: red, thickness: 0.5pt, dash: "dashed"))
  for b in beams-ff.filter(b => b.at(0) in ("B-F", "B-G")) { let s = lvl.ff - bdepth(beams-ff, b.at(0))
    if near(b.at(1).at(0), b.at(2).at(0)) { rect((b.at(1).at(0) - 0.15, s), (b.at(1).at(0) + 0.15, lvl.ff - lvl.slab), fill: conc, stroke: thin) } else { line((b.at(1).at(0), s), (b.at(2).at(0), s), stroke: thin) } }
  content(((liwan.at(2) + x1) / 2, kitchen-ceiling - 0.3), lbl(4.3pt)[kitchen ceiling +#f2(kitchen-ceiling) · B-F / B-G soffit +#f2(lvl.ff - bdepth(beams-ff, "B-F"))])
  // the sun's cut-off across the width, the sky patch from the centre's eye
  line((sky.at(0), top-n), (liwan.at(2), 0), stroke: (paint: col-e, thickness: 0.5pt, dash: "dashed")); line((sky.at(2), top-n), (liwan.at(0), 0), stroke: (paint: col-e, thickness: 0.5pt, dash: "dashed"))
  // R-8: the two 0.50 m projections on FIN columns: the pair at y 7.9 seen beyond, the edge beams B-H / B-J cut; recessed warm lights (IP65, 2700 K) in the soffit, a drip edge on the outer edge
  for (xa, xb) in ((liwan.at(0), sky.at(0)), (sky.at(2), liwan.at(2))) { circle(((xa + xb) / 2, soffit - 0.07), radius: 0.06, fill: rgb("#e0a030"), stroke: none) }
  let eb = lvl.ff - bdepth(beams-ff, "B-H")
  rect((liwan.at(0) + 0.1, 0), (sky.at(0) + fin.proud, eb), fill: amber.transparentize(80%), stroke: 0.5pt + amber); rect((sky.at(2) - fin.proud, 0), (liwan.at(2) - 0.1, eb), fill: amber.transparentize(80%), stroke: 0.5pt + amber); rect((sky.at(0) + 0.125, eb), (sky.at(0) + fin.proud, fin.top), fill: amber.transparentize(80%), stroke: 0.5pt + amber); rect((sky.at(2) - fin.proud, eb), (sky.at(2) - 0.125, fin.top), fill: amber.transparentize(80%), stroke: 0.5pt + amber)   // R-10 (23 Dec 2026, owner): + the two pilasters above the edge beams, 0.195 proud of the first-floor walls' faces, to the kerb's coping
  for x in (sky.at(0), sky.at(2)) { rect((x - 0.125, eb), (x + 0.125, lvl.ff), fill: conc, stroke: thin); line((x + (if x < cut-x { 0.125 } else { -0.125 }), eb), (x + (if x < cut-x { 0.125 } else { -0.125 }), eb - 0.08), stroke: 0.8pt + ink) }
  content(((sky.at(0) + sky.at(2)) / 2, soffit + 0.45), lbl(4.3pt)[R-8: #f2(proj) m in each side on FIN columns #f2(fin.t) × #f2(fin.l) (y 7.9 beyond; R-10: #f2(fin.l) m out, proud to the roof) · edge beams fin to fin · drip edge · soffit lights IP65 2700 K])
  let eye = ((sky.at(0) + sky.at(2)) / 2, v11.eye); circle(eye, radius: 0.09, fill: col-v, stroke: none)
  for x in (sky.at(0), sky.at(2)) { let k = (top-n - eye.at(1)) / (x - eye.at(0)); line(eye, (eye.at(0) + (9.0 - eye.at(1)) / k, 9.0), stroke: (paint: col-v, thickness: 0.5pt, dash: "dashed")) }
  content(((sky.at(0) + sky.at(2)) / 2, 8.5), lbl(4.3pt)[sky #f0(patch.ew)°])
  for (n, lo, hi) in gf { if hi - lo > 1.3 and n != "Courtyard" { content(((lo + hi) / 2, 1.5), lbl(4.3pt, box(width: (hi - lo) * length * 0.95, align(center, short(n))))) } }
  for (n, lo, hi) in ff { if hi - lo > 1.1 { content(((lo + hi) / 2, 4.9), lbl(4.3pt, box(width: (hi - lo) * length * 0.95, align(center, short(n))))) } }
  content(((sky.at(0) + sky.at(2)) / 2, -0.45), lbl(4.3pt)[courtyard #f1(court-w) m on the ground · #f2(sky-w - 2 * fin.proud) m between the fins · the opening #f1(sky-w) m above])
  for (z, t) in ((0, [±0.00]), (lvl.ff, [+#f2(lvl.ff)]), (lvl.roof, [+#f2(lvl.roof)]), (top-n, [+#f2(top-n)])) { line((x1 + 0.4, z), (x1 + 0.9, z), stroke: 0.25pt + gray); content((x1 + 0.95, z), anchor: "west", lbl(4.3pt, t)) }
  content((x0, 8.6), anchor: "west", lbl(6pt)[*W*]); content((x1, 8.6), anchor: "east", lbl(6pt)[*E*])
  content(((x0 + x1) / 2, -1.05), lbl(5pt)[*E–W section at y #f1(cut-y) (looking north)* · #text(fill: col-e)[the floor's far foot sees the sun only above #f0(ew-alt)°] · #text(fill: col-v)[the sky from the centre's eye]])
})
#let sections(length: 0.9cm) = grid(columns: 2, column-gutter: 14pt, align: bottom, ns-section(length: length), ew-section(length: length))

// ---------- the register's rows (plain strings: read by `typst query` to fill data/study_register.csv) ----------
#let register-rows = (
  "L-01": (idea_result: "R-11 (24 Dec 2026, owner): RE-CHECKED with the south court " + f1(scourt-w) + " m wide again (x 4.25–8.95; R-7 … R-10: 3.7): the noon section is unchanged, so the same shares; the loggia's 3.70 m opening and its " + f2(fold-w) + " m folding doors are unchanged; the court's side walls stand 0.50 m outside the loggia's opening on each side: a little more low morning and afternoon sun on the loggia's floor (not computed); still no direct winter noon sun in the living. R-10 (23 Dec 2026, owner): RE-RUN with the folding doors between the pilasters (" + f2(fold-w) + " m; R-7: 3.20) and the living's courtyard glass 3.06 m between the fins (was 3.45): no direct winter sun as before. R-7 (22 Dec 2026) re-run on the 3.70 m opening: the N–S geometry is unchanged; the folding doors are " + f2(fold-w) + " m wide (were " + f2(before.fold) + ") and the loggia and the south court " + f1(sky-w) + " (were " + f1(before.sky-w) + "): the same shares on " + pc(1 - fold-w / before.fold) + " less glass. S-2 (21 Dec 2026, studies/g5_environment.typ): NO clerestory in the idea; the double-height living's south side is the covered loggia (2.60 m, edge beam soffit +" + f2(r5-soffit) + ") and its folding doors on y " + f2(yd) + " behind the " + f2(yf - ys) + " m south court (frame top +" + f2(top-s) + " assumed). 21 Dec noon (" + f1(alt.w) + "°): the whole loggia floor in the sun, but only up to +" + f2(l01.w-top) + " on the doors' plane = " + pc(l01.w-floor) + " of the opening (" + pc(l01.w-glass) + " above a +" + f2(upstand) + " upstand): no direct winter noon sun enters the living; equinox " + pc(l01.e-floor) + ". Sky from the seated eye: " + f1(l01-sky-s(upstand)) + "° to the south; to the north " + f1(l01-n.doors) + "° through the lower glazing (R-16, 30 Dec 2026, owner: one FIXED screen fin to fin, a black spandrel panel on the edge beam above it) and " + f1(l01-n.tall) + "° through the three tall windows only (R-15, 29 Dec 2026, owner: a solid wall with three windows 0.45 × 3.00 above the lower glazing; before: a " + f1(l01-sky-n) + "° band through glass assumed 7 m high). V11: " + pc(sec.light.winter) + " winter sun on its two clerestory windows.", verdict: "CHECK (reported shares; no threshold); WINNER: V11"),
  "L-02": (idea_result: "S-2: the owner's decision (the liwans open to the courtyard permanently) ASSESSED, not scored. By the drawings the north liwan (" + f1(liwan-clear.at(0)) + " × " + f1(liwan-clear.at(1)) + " m) is outdoor air and, through the opening without a door (y " + f1(pass-open.y0) + "–" + f1(pass-open.y1) + "), so is the " + f1(poly-area(passage.P)) + " m² service passage; the back liwan is indoor. The air / thermal line runs along the liwan's three walls (the women's majlis's two panes), its " + f1(liwan-area) + " m² soffit and the kitchen, maid's room and laundry doors. Effects from the Taif tables: " + f0(dust-year) + " dust days a year; " + f0(calc.max(..clim.too-hot)) + " % of June seating hours above 32°C; " + f0(calc.max(..clim.too-cool)) + " % of January seating hours below 18°C; no insect mesh; no rainfall table. " + str(mitigations.len()) + " mitigations that keep it open are listed (none applied), the first a door in the passage opening.", verdict: "CHECK (the owner's decision; assessed with mitigations); WINNER: not scored"),
  "L-03": (idea_result: "R-10 (23 Dec 2026, owner): the six fins 0.30 × " + f2(fin.l) + ", 0.72 m out from the wall faces and proud of the first-floor walls to the roof (was 0.30 × 0.55): RE-RUN, the clear width between the fins " + f2(sky-w - 2 * fin.proud) + " m (was 3.45), between the walls unchanged; the floor, the sky opening and the pieces do not move, so V11's 22 checks give the same counts. R-8 (22 Dec 2026): six fin columns on the courtyard-side walls (at y 7.9 and y 13.0 beside the courtyard): " + f2(court-w - 0.2) + " m clear between the walls, " + f2(sky-w - 2 * fin.proud) + " m between the fins; the 0.50 strip under the projection stays open with the same floor finish, recessed warm lights IP65 2700 K in the soffit, a drip edge; the sky opening is unchanged, so the checks below stand. R-7 (22 Dec 2026) re-run: the courtyard floor " + f1(court-w) + " × " + f1(sky-d) + " under an opening " + f1(sky-w) + " × " + f1(sky-d) + " (the two 0.50 m projections from +" + f2(soffit) + " up) with the north liwan; only the olive, the trough, the outlet and the riwaq door are drawn; R-15 (29 Dec 2026, owner): + the north liwan's bench 0.72; R-15b (30 Dec 2026, owner): a near-U (north, west, a short east arm 0.68 m; 0.20 m off the east wall in front of the outlet, the passage's opening free). V11's 22 checks re-run: " + str(th.P) + " pass, " + str(th.M) + " partial, " + str(th.F) + " fail, " + str(th.N) + " not drawn, " + str(th.G) + " to group 4 (V11 H2: 18 / 1 / 3); the layout list: " + str(tl.P) + " / " + str(tl.M) + " / " + str(tl.F) + " / " + str(tl.N) + ". Against V11's inherent fails: sky " + f1(sky-area) + " m² (V11 20.5; before R-7 " + f1(before.sky-area) + "), width : height 1 : " + f2(prop-idea) + " (V11 1 : 2.3; before R-7 1 : " + f2(before.prop) + "), sky factor " + f2(svf-idea) + " (V11 " + f2(svf-v11) + "), winter noon sun on the liwan (" + f1(sun-rows.at(0).hours.at(1)) + " h on the bench on 21 Jan; V11 none). Worse: the breeze misses the water and the tree; seating, drains, light and power not planned.", verdict: "CHECK (the layout is to re-plan); WINNER: V11"),
  "L-04": (idea_result: "R-7 (22 Dec 2026) re-run: a north–south check on the liwan's axis, so the angles are unchanged; the sky band seen is " + f1(sky-w) + " m wide instead of " + f1(before.sky-w) + ". S-2: north liwan bench eye (y " + f1(n-eye.at(0)) + ", +1.10): " + f1(l04.edge) + "° under the soffit edge against " + f1(l04.par) + "° over the +" + f2(top-s) + " parapet on y 13.0: the sky by " + f1(l04-margin) + "° (" + f1(l04-margin-f) + "° at the built faces); the parapet is not decided (roof edge +7.20: " + f1(l04.par-low) + "°). Back liwan: a " + f1(l04b-band) + "° band (" + f1(calc.min(l04b.edge, l04b.head)) + " over " + f1(l04b.north) + "°; the north block's top is on y 7.9 now). R-15 (29 Dec 2026, owner): the back liwan's band is now seen through the three tall windows only (3 × 0.45 m, a solid wall beside them); the north liwan's bench is drawn (0.72; R-15b: a near-U): the eye as assumed. R-16 (30 Dec 2026, owner): the back liwan's built-in bench is REMOVED (loose furniture: a curved sofa with its back to the south wall): the seated eye there is kept where it was assumed (unchanged result).", verdict: "CHECK (met by " + f1(l04-margin) + "°; depends on the roofline, S-3); WINNER: not scored (idea-only)"),
  "L-05": (idea_result: "open as V11 (BS EN 17037 not run). To cover first: the double-height living (no direct winter sun), the kids' room (no outside wall), the women's majlis behind the liwan.", verdict: "open (carry over); WINNER: tie"),
  "L-06": (idea_result: "R-8 (22 Dec 2026): the fin columns and the edge beams drawn in both sections (and in studies/sections.typ, studies/structure.typ). R-7 (22 Dec 2026): both sections redrawn with the 0.50 m projections (the opening " + f1(sky-w) + " m above +" + f2(soffit) + ", the floor " + f1(court-w) + " m; soffit lights and the drip edge marked). S-2: two environmental sections drawn in studies/g5_environment.typ (N–S at × 6.6, E–W at y 10.4): ±0.00, +3.60, +7.20, liwan soffit +" + f2(soffit) + ", kitchen ceiling +" + f2(kitchen-ceiling) + ", majlis soffit +" + f2(majlis-soffit) + " (SBC 1101 §305: all ≥ 2.10 m), the noon sun and the sight lines. To draw: elevations and roofline (S-3); studies/sections.typ is still V11's record.", verdict: "PASS (drawn; roofline open); WINNER: tie"),
  "L-07": (idea_result: "open as V11. Changed facts: the gym is the east room over the men's majlis (R-6: floating floor 15–20 mm, the engineer); it meets the family living and the south court, not a bedroom, so the Rw 55 wall moves to the gym / family-living wall y 19.25; the living is open to the back liwan and the loggia's doors.", verdict: "open (carry over); WINNER: tie"),
  "L-08": (idea_result: "still true: studies/sections.typ gives " + f1(alt.w) + " / " + f1(alt.e) + " / " + f1(alt.s) + "° at latitude " + f1(lat) + " (register text 21.5, station 21.48 N); the climate tables are V11's (tools/climate_taif.py); no rainfall table.", verdict: "PASS (carry over); WINNER: tie"),
)

// ---------- the Arabic summary ----------
#let ar-summary = {
  set text(lang: "ar", dir: rtl, font: ("Segoe UI", "Arial"))
  set par(leading: 0.55em)
  [*المجموعة 5 · البيئة (الدراسة S-2 على idea-frozen-3) — دراسة فقط، لا تغيير في التصميم.* \
  *L-01:* لا توجد نوافذ علوية في الفكرة؛ شمس ظهيرة الشتاء تغمر أرضية اللوجيا كلها لكنها لا تتجاوز #pc(l01.w-floor) من فتحة أبوابها، فلا تدخل المعيشة ذات الارتفاع المزدوج (في V11: #pc(sec.light.winter)) ← الفائز V11. \
  *L-02:* الليوان الشمالي مفتوح دائمًا على الفناء بقرار المالك (لم يُحسب فشلًا): خط الهواء والحرارة يمرّ الآن بجدار مجلس النساء ولوحَيه الزجاجيين وجدار الرواق وسقف الليوان، ومن فتحة الممر (بلا باب) إلى أبواب المطبخ وغرفة العاملة والغسيل. الليوان الخلفي داخلي حسب الرسومات. \
  *المعالجات المقترحة (#mitigations.len()، لم يُطبَّق منها شيء):* أولها باب لفتحة ممر الخدمة، ثم عزل جدران الليوان وسقفه، ستائر خارجية متحركة، نباتات، مكافحة الحشرات، ميول وعتبات للمطر، مراوح ودفايات إشعاعية. \
  *L-03:* الفناء #f1(sky-w) × #f1(sky-d) م (سماء #f1(sky-area) م² مقابل #f1(v11.sky.at(0) * v11.sky.at(1)))، وشمس الشتاء تصل دكّة الليوان ظهرًا؛ لكن الجلسة والتصريف والإنارة غير مرسومة بعد ← CHECK، الفائز V11 (18 · 1 · 3). \
  *L-04:* رؤية السماء من دكّة الليوان الشمالي بهامش #f1(l04-margin)° فقط وتتوقف على ارتفاع الدروة (لم يُحسم)؛ الليوان الخلفي #f1(l04b-band)°. \
  *L-06:* رُسم قطاعان بيئيان؛ الواجهات وخط السطح في S-3. *L-05 و L-07 و L-08:* مُرحَّلة (تعادل). \
  *لا يوجد FAIL.* نتيجة المجموعة: الفكرة #winners.values().filter(w => w == "idea").len() · V11 #winners.values().filter(w => w == "V11").len() · تعادل #winners.values().filter(w => w == "tie").len() (L-02 و L-04 خارج التسجيل).]
}

// ================= PAGES (the study's own sheet) =================
#set page(paper: "a3", flipped: true, margin: 10mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 7pt)
#text(16pt, weight: "bold", fill: accent)[Group 5 · environment · V11.0 against the idea (S-2 · R-7: the 3.70 m opening · R-8: the fins · R-10, 23 Dec 2026: the fins 0.72 m out, proud to the roof)]
#h(8pt) #text(8pt, fill: gray)[Taif / Palm House · branch idea-ne-corner · STUDY only, no design change · V11's own method and thresholds per row · the geometry read from the project's files · the parapets (+#f2(top-n) / +#f2(top-s)) are V11's roofline values: the idea's roofline is not designed (S-3) · nothing is simulated]
#v(3pt)
#sections(length: 0.85cm)
#v(3pt)
#text(9pt, weight: "bold", fill: accent)[Study by study (the group-5 rows of the register)]
#v(2pt)
#study-table(size: 6.2pt)
#v(3pt)
#grid(columns: (1fr, 1fr), column-gutter: 12pt,
  [#text(9pt, weight: "bold", fill: accent)[Open FAILs] #v(2pt) #fail-table(size: 6.3pt) #v(3pt) #text(6.4pt)[#sbc-note]],
  [#text(9pt, weight: "bold", fill: accent)[The running score · groups 2–5] #v(2pt) #running-table(size: 6.3pt)],
)
#pagebreak()
#grid(columns: (1fr, 1.12fr), column-gutter: 12pt,
  [
    #text(9pt, weight: "bold", fill: accent)[L-03 · V11's 22 haven checks and the layout's list, re-run on the idea's courtyard]
    #v(2pt)
    #haven-table(size: 5.9pt)
    #v(3pt)
    #sun-table(size: 6pt)
    #v(2pt)
    #text(6.2pt)[The sun test is V11's (a point is lit when its ray leaves through the sky opening), with the opening #f1(sky-w) × #f1(sky-d) m on the wall centre lines (R-7: 3.70 wide from the two projections' soffit +#f2(soffit) up, over a floor #f1(court-w) m wide), tops +#f2(top-n) (north, east, west) and +#f2(top-s) (south), the liwan's soffit edge +#f2(soffit)\; solar time (Taif's clock runs ≈ 0.3 h ahead of it), the declination by the cosine formula. At the winter noon the sun lies on the liwan's back wall from +#f2(winter-wall.lo) to +#f2(winter-wall.hi)\; it reaches the courtyard's floor at the liwan's edge only when higher than #f0(floor-alt)° at noon.]
  ],
  [
    #text(9pt, weight: "bold", fill: accent)[L-02 · the liwan open to the courtyard for good (the owner's decision): the effect, not a score]
    #v(2pt)
    #l02-table(size: 6pt)
    #v(2pt)
    #text(6.2pt)[#l02-line]
    #v(3pt)
    #mitigation-table(size: 6pt)
    #v(3pt)
    #block(width: 100%, inset: 5pt, stroke: 0.3pt + luma(180), fill: rgb("#f3f1ea"), text(7.8pt)[#ar-summary])
  ],
)
#metadata((group5: score-line, running: running-line, all: running.all, fails: running-fails)) <scores>
#metadata(register-rows) <register-rows>   // read by `typst query` to fill data/study_register.csv (idea_result, verdict): nothing retyped by hand
