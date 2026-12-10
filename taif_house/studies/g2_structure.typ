// g2_structure.typ · Taif / Palm House · V11-idea · GROUP 2 · STRUCTURE (S-1, 10 Dec 2026, branch idea-ne-corner) · CHECK and REPORT only, NO design change (compile THIS file; presentation.typ imports the tables)
// The group-2 rows of data/study_register.csv redone on the idea as FROZEN at R-4b (tag idea-frozen-1), with V11's method and thresholds (studies/structure.typ and docs/STRUCTURE_STUDY.md on the branch `work`:
// "consistent drawings; every FF wall on a GF wall or a beam (V11 also listed light partitions on the slab); spans ≤ 6.5 m; NO calculation (the engineer)"; V11's rules of thumb, all ASSUMED: drop beams ≈ span / 12 (total
// depth incl. the slab), hidden beams = the slab depth, solid one-way slabs 0.20 up to 5 m, hollow-block ribbed slabs 0.30 for 4–6 m; a drop beam in a finished room hidden by a gypsum ceiling ≈ +3.05 (decisions V6.2)).
// The idea's elements are READ from studies/structure.typ (columns, beams-ff, slabs-ff) and the two rooms CSVs; nothing is typed by hand except V11's results (computed once with the same rules from work:studies/structure.typ
// and work:data/rooms_*.csv, 17 Nov 2026) and the list of V11 elements still drawn in studies/structure.typ on lines the idea no longer has (`stale`). NOTHING here is a structural calculation.
#import "@preview/cetz:0.4.2"
#import "structure.typ": columns, beams-ff, beams-roof, slabs-ff, GF, FF, outline, st, lvl
#import "ff_family.typ" as fam

// ---------- small helpers ----------
#let EPS = 1e-6
#let accent = rgb("#2f6b4f"); #let red = rgb("#b5452f"); #let amber = rgb("#c25b00"); #let blue = rgb("#1f4e79"); #let ink = rgb("#3d4a45")
#let f2(v) = { let r = calc.round(v, digits: 2); let s = str(r); if not s.contains(".") { s + ".00" } else if s.split(".").at(1).len() == 1 { s + "0" } else { s } }
#let f1(v) = { let s = str(calc.round(v, digits: 1)); if s.contains(".") { s } else { s + ".0" } }
#let dist(a, b) = calc.sqrt(calc.pow(a.at(0) - b.at(0), 2) + calc.pow(a.at(1) - b.at(1), 2))
#let on-seg(p, a, b) = calc.abs(dist(a, p) + dist(p, b) - dist(a, b)) < EPS
#let edges(P) = range(P.len()).map(i => (P.at(i), P.at(calc.rem(i + 1, P.len()))))
#let verdict(ok) = if ok { text(fill: accent, weight: "bold")[PASS] } else { text(fill: red, weight: "bold")[FAIL] }
#let inside(p, P) = {   // point in polygon (ray casting), the outline
  let c = false
  for (a, b) in edges(P) { if ((a.at(1) > p.at(1)) != (b.at(1) > p.at(1))) and (p.at(0) < (b.at(0) - a.at(0)) * (p.at(1) - a.at(1)) / (b.at(1) - a.at(1)) + a.at(0)) { c = not c } }
  c
}
// axis-parallel wall lines as intervals: key "V<x>" or "H<y>" → ((lo, hi), …)
#let seg-key(a, b) = if calc.abs(a.at(0) - b.at(0)) < EPS { ("V" + str(calc.round(a.at(0), digits: 4)), calc.min(a.at(1), b.at(1)), calc.max(a.at(1), b.at(1))) } else if calc.abs(a.at(1) - b.at(1)) < EPS { ("H" + str(calc.round(a.at(1), digits: 4)), calc.min(a.at(0), b.at(0)), calc.max(a.at(0), b.at(0))) } else { none }
#let merge(iv) = { let out = (); for v in iv.sorted(key: v => v.at(0)) { if out.len() > 0 and v.at(0) <= out.last().at(1) + EPS { let l = out.pop(); out.push((l.at(0), calc.max(l.at(1), v.at(1)))) } else { out.push((v.at(0), v.at(1))) } }; out }
#let minus(iv, holes) = { let out = (); let H = merge(holes); for v in iv { let cur = v.at(0); for h in H { if h.at(1) > cur + EPS and h.at(0) < v.at(1) - EPS { if h.at(0) > cur + EPS { out.push((cur, h.at(0))) }; cur = calc.max(cur, h.at(1)) } }; if cur < v.at(1) - EPS { out.push((cur, v.at(1))) } }; out }
#let inter(iv, other) = { let out = (); for v in iv { for o in other { let lo = calc.max(v.at(0), o.at(0)); let hi = calc.min(v.at(1), o.at(1)); if hi > lo + EPS { out.push((lo, hi)) } } }; out }
#let lines(segs) = { let L = (:); for (a, b) in segs { let k = seg-key(a, b); if k != none { let cur = L.at(k.at(0), default: ()); cur.push((k.at(1), k.at(2))); L.insert(k.at(0), cur) } }; let out = (:); for (k, v) in L { out.insert(k, merge(v)) }; out }
#let iv-len(iv) = iv.map(v => v.at(1) - v.at(0)).sum(default: 0)
#let key-pts(k, lo, hi) = { let c = float(k.slice(1)); if k.starts-with("V") { ((c, lo), (c, hi)) } else { ((lo, c), (hi, c)) } }
#let key-name(k, lo, hi) = if k.starts-with("V") { "x " + k.slice(1) + ", y " + f2(lo) + "–" + f2(hi) } else { "y " + k.slice(1) + ", x " + f2(lo) + "–" + f2(hi) }

// ---------- V11's elements still drawn in studies/structure.typ on lines the idea no longer has (id → why) ----------
#let stale-cols = (
  "C21": "the colonnade x 5.8: the idea has no projection and no column in the courtyard (FF-2 / FF-4); it stands free inside the north liwan",
  "C22": "the colonnade x 5.8: in the courtyard / living glass line; nothing bears on it in the idea",
  "C23": "the colonnade x 5.8: in the back liwan's south wall; nothing bears on it in the idea",
  "C31": "V11's cut wall: OUTSIDE the idea's ground floor (in the north-east notch)",
  "C32": "V11's cut wall end x 13.311: free inside the maid bath / service passage",
  "C33": "V11's east wall x 13.311: free inside the kitchen, 0.99 m from the idea's east wall x 14.3",
  "C34": "V11's east wall x 13.311 at y 13.0: free inside the kitchen (the idea's kitchen / dining wall is y 15.0)",
  "C35": "V11's east wall x 13.311: in the majlis north wall, 0.99 m short of the idea's east wall x 14.3",
  "C36": "V11's south-east corner x 13.311: 0.99 m short of the idea's corner (14.3, 24.25)",
)
#let stale-beams = (
  "B2": "V11's first-floor slab edge on the courtyard (y 6.5): the idea's line there is the upstand B-Q",
  "B3": "the projection's edge beam on the colonnade x 5.8: no projection in the idea",
  "B5": "x 8.95, y 13–19.25 (V11's suite bedroom wall): in the idea a GF wall y 13–15, B-M y 15–16.65 and B-V y 16.65–19.25",
  "B6": "y 6.5 to V11's east wall x 13.311: in the idea B-R to x 14.3 and the chamber's wall",
  "B7": "V11's kitchen / dining wall y 13.0: the idea's wall is y 15.0",
  "B20": "V11's gym nib (south wing v2): no such wall in the idea",
  "B21": "V11's court / office wall x 10.0: superseded by B-U on x 8.95 (noted in the study)",
)
#let short-beams = ("B8": "the majlis north wall y 19.25: drawn to x 13.311, the idea's wall runs to x 14.3", "B9": "the south wall y 24.25: drawn to x 13.311, the idea's wall runs to x 14.3")
#let cur-cols = columns.filter(c => c.at(0) not in stale-cols)
#let cur-beams = beams-ff.filter(b => b.at(0) not in stale-beams)

// ---------- (a) walls on walls: every first-floor wall line against the ground-floor wall lines and the beams ----------
#let gf-open = (((8.95, 15.0), (8.95, 16.65)),)   // the dining's opening to the double height (presentation.typ gf-walls.open, frozen at R-4b)
#let gf-lines = { let L = lines(GF.map(r => edges(r.P)).join() + edges(outline)); for (k, v) in lines(gf-open) { L.insert(k, minus(L.at(k, default: ()), v)) }; L }
#let ff-built = FF.filter(r => not r.name.contains("open to the sky"))
#let ff-lines = { let L = lines(ff-built.map(r => edges(r.P)).join()); for (k, v) in lines(fam.open-edges) { L.insert(k, minus(L.at(k, default: ()), v)) }; L }
#let beam-lines = lines(cur-beams.map(b => (b.at(1), b.at(2))))
#let support = {   // (key, lo, hi, "wall" | "beam" | "none")
  let rows = ()
  for (k, iv) in ff-lines { for seg in iv {
    let w = inter((seg,), gf-lines.at(k, default: ())); let rest = minus((seg,), w)
    let b = inter(rest, beam-lines.at(k, default: ())); let un = minus(rest, b)
    for s in w { rows.push((k, s.at(0), s.at(1), "wall")) }
    for s in b { rows.push((k, s.at(0), s.at(1), "beam")) }
    for s in un { if s.at(1) - s.at(0) > 0.01 { rows.push((k, s.at(0), s.at(1), "none")) } }
  } }
  rows
}
#let sup-len(kind) = support.filter(r => r.at(3) == kind).map(r => r.at(2) - r.at(1)).sum(default: 0)
#let ff-total = sup-len("wall") + sup-len("beam") + sup-len("none")
#let uncovered = support.filter(r => r.at(3) == "none")
#let v11 = (cols: 36, ff-beams: 21, walls: 197.53, on-wall: 123.75, on-beam: 27.58, light: 46.19, max-span: 6.5, majlis-span: 4.75, deepest: 0.55, beam-on-beam: 3)   // work:studies/structure.typ + work:data/rooms_*.csv, the same rules (S-1, 10 Dec 2026)

// ---------- (b) beams: what each end bears on, the spans, V11's rules of thumb ----------
#let col-at(p) = cur-cols.find(c => calc.abs(c.at(1) - p.at(0)) < EPS and calc.abs(c.at(2) - p.at(1)) < EPS)
#let on-gf-wall(p) = { let kx = "V" + str(calc.round(p.at(0), digits: 4)); let ky = "H" + str(calc.round(p.at(1), digits: 4)); gf-lines.at(kx, default: ()).any(v => p.at(1) >= v.at(0) - EPS and p.at(1) <= v.at(1) + EPS) or gf-lines.at(ky, default: ()).any(v => p.at(0) >= v.at(0) - EPS and p.at(0) <= v.at(1) + EPS) }
#let beam-under(id, p) = cur-beams.find(o => o.at(0) != id and on-seg(p, o.at(1), o.at(2)))
#let bears(id, p) = { let c = col-at(p); if c != none { "column " + c.at(0) } else if on-gf-wall(p) { "a GF wall" } else { let o = beam-under(id, p); if o != none { "beam " + o.at(0) } else { "NOTHING" } } }
#let spans(sp) = sp.split("(").at(0).split("+").map(s => s.trim()).filter(s => s != "").map(s => float(s))
#let depth(sz) = { let m = sz.match(regex("(\d\.\d+)×(\d\.\d+)")); if m == none { none } else { float(m.captures.at(1)) } }
#let beam-rows = cur-beams.map(b => {
  let (id, a, c, sp, sz, k, n) = b
  let L = dist(a, c); let S = spans(sp); let d = depth(sz); let up = sz.starts-with("UPSTAND")
  (id: id, a: a, b: c, len: L, spans: S, max: calc.max(..S), sum-ok: calc.abs(S.sum() - L) < 0.11, size: sz, kind: k, depth: d, upstand: up,
   soffit: if up { lvl.ff - lvl.slab } else if k == "drop" and d != none { lvl.ff - d } else { none },
   ratio: if d != none and (k == "drop" or up) { calc.max(..S) / (if up { d + lvl.slab } else { d }) } else { none },
   ends: (bears(id, a), bears(id, c)))
})
#let R(id) = beam-rows.find(r => r.id == id)
// B4 (the riwaq / courtyard line x 4.25): the study still writes its first span to V10's malqaf core (4.33); the core is no longer on this line, so the span is C17 → C18 again
#let b4-first = { let c17 = cur-cols.find(c => c.at(0) == "C17"); let c18 = cur-cols.find(c => c.at(0) == "C18"); c18.at(2) - c17.at(2) }
#let max-span = calc.max(b4-first, ..beam-rows.map(r => r.max))
#let unsupported = beam-rows.filter(r => r.ends.contains("NOTHING"))
#let mismatched = beam-rows.filter(r => not r.sum-ok)
#let on-beam = beam-rows.filter(r => r.ends.any(e => e.starts-with("beam")))
#let ceiling = 3.05   // decisions V6.2: the gypsum ceiling that hides a drop beam in a finished room
#let below-ceiling = beam-rows.filter(r => r.kind == "drop" and r.soffit != none and r.soffit < ceiling - EPS)
#let thin = beam-rows.filter(r => r.ratio != none and r.ratio > 12 + EPS)

// ---------- (c) columns: on a ground-floor wall line, inside the building; the east wall's corners ----------
#let col-rows = columns.map(c => (id: c.at(0), p: (c.at(1), c.at(2)), wall: on-gf-wall((c.at(1), c.at(2))), inside: ((0.01, 0.01), (-0.01, -0.01), (0.01, -0.01), (-0.01, 0.01)).any(d => inside((c.at(1) + d.at(0), c.at(2) + d.at(1)), outline)), stale: c.at(0) in stale-cols))
#let east-corners = ((10.775, 4.3), (14.3, 4.3), (14.3, 10.2), (14.3, 15.0), (14.3, 19.25), (14.3, 24.25))   // the step and the idea's east wall x 14.3 where the cross walls and B-F meet it
#let east-missing = east-corners.filter(p => columns.find(c => calc.abs(c.at(1) - p.at(0)) < EPS and calc.abs(c.at(2) - p.at(1)) < EPS) == none)

// ---------- (d) slabs: the bays of the study against the idea's walls (V11's rule of thumb: solid 0.20 up to 5 m, ribbed 0.30 for 4–6 m) ----------
#let slab-rows = slabs-ff.map(s => { let (b, t, th, dir, n) = s; let span = if dir == "NS" { b.at(3) - b.at(1) } else { b.at(2) - b.at(0) }
  (box: b, type: t, th: th, dir: dir, span: span, east-short: calc.abs(b.at(2) - 13.311) < EPS, proj: calc.abs(b.at(2) - 5.8) < EPS and calc.abs(b.at(0) - 4.25) < EPS) })
#let majlis = slab-rows.find(s => calc.abs(s.box.at(1) - 19.25) < EPS and calc.abs(s.box.at(3) - 24.25) < EPS and s.box.at(0) > 2)
#let slab-stale = slab-rows.filter(s => s.east-short or s.proj)

// ---------- the FAILs (id, what, the smallest fix: NOT applied) and the flags for the engineer ----------
#let below-320 = beam-rows.filter(r => r.kind == "drop" and r.soffit != none and r.soffit < 3.2 - 0.001)   // the register's wording "soffit ≥ +3.20" read literally (V11 itself had B4 +3.10 and B5 +3.05, accepted in X11)
#let fails = (
  ("T-01 · drawings", [studies/structure.typ still draws #stale-cols.len() of V11's columns (#stale-cols.keys().join(", ")) and #stale-beams.len() of V11's beams (#stale-beams.keys().join(", ")) on lines the idea no longer has; B8 / B9 and #slab-stale.len() slab bays stop at V11's east wall x 13.311; the idea's east wall x 14.3 and the step have no column at #east-missing.len() of #east-corners.len() corners; the roof page is V11's roof], [A study update, no plan change: delete C21–C23, C31, C32 and B2, B3, B5, B6, B7, B20, B21; move C33–C36 to the east wall x 14.3 (at B-F y 10.2, y 15.0, y 19.25, y 24.25) and add the step's two corners (10.775, 4.3) and (14.3, 4.3); run B8, B9 and the east slab bays to x 14.3; the roof with the roof group]),
  ("T-01 · walls on walls (the idea's own rule, FF-12)", [#f2(sup-len("none")) m of first-floor wall has neither a ground-floor wall nor a beam under it: #uncovered.map(r => key-name(r.at(0), r.at(1), r.at(2))).join("; ") (the suite's entry wall and the suite bedroom's door wall, each 1.5 m with a 0.90 door, across the riwaq)], [Run the hidden beam B12 (y 7.9) and the drop beam B-X (y 12.9) 1.5 m further east, from x 2.75 to the riwaq line x 4.25, or record the two as light partitions on the 1.5 m riwaq slab (V11 recorded #f1(v11.light) m that way)]),
  ("T-04 · drop beams", [#below-ceiling.map(r => r.id).join(" and ") (0.30 × 0.60 in the kitchen ceiling): soffit +#f2(below-ceiling.first().soffit), #f2(ceiling - below-ceiling.first().soffit) m BELOW the ≈ +#f2(ceiling) gypsum ceiling that hides a drop beam], [The kitchen's ceiling at ≈ +2.95 (a service room), or the engineer confirms 0.30 × 0.55 (soffit +3.05; still span / #f1(4.8 / 0.55))]),
)
#let flags = (
  ([The east wall x 14.3 and the step (10.775 / 14.3, y 4.3)], [No column in the study on the idea's east line (V11's C31–C36 are still on the old lines): the grid east of x 8.95 is the engineer's to set; the kitchen 5.35 m wide and the majlis 11.55 m long depend on it]),
  ([B-G (x 10.15, 8.50 m in 3 spans, 0.30 × 0.60) and B-F (y 10.2, 5.35 m)], [Two crossing transfer beams in the kitchen ceiling under the children's wet wall, bedroom 1's wall and the bedroom 1 / 2 wall; B-F props B-G: which carries which, the sizes and the deflection under three bathrooms; no column in the kitchen]),
  ([The majlis roof: ribbed 0.30 over #f2(majlis.span) m (span / #f1(majlis.span / 0.30)), B19 and B-U #f2(R("B-U").max) m], [≈ 5 kN/m² on BOTH south rooms (the gym east, the free room west): the depth (0.30 or 0.35), the rib spacing, deflection and vibration; B19 is a hidden 0.60 × 0.30 band under a wall (span / #f1(5.0 / 0.30)): the 0.25 × 0.50 drop is the alternative; V11: 4.75 m, one gym]),
  ([B2′, B3′ and B-Q (4.70 m upstands 0.25 × 0.50, flush soffit +3.40)], [Edge beams loaded on one side (torsion) and carrying first-floor walls; a 0.25 beam inside a 0.20 wall; B2′'s west bearing at (4.25, 7.9) is on the riwaq / courtyard line between C17 and C18, not on a column]),
  ([B-V (2.60 m) and B-M (1.65 m) on the column C37 (0.25 × 0.25)], [C37 carries B3′, B-M and B-V: its size and its footing; R-4b put the 0.20 wall back under B-V (the beam kept)]),
  ([B-X (2.75 m, 0.25 × 0.40) in the office ceiling], [It bears on the west wall and on the hidden beam B10 at y 12.9, between C11 (y 10.4) and C12 (y 14.4), not on a column: B10 there is more than a hidden 0.20 band]),
  ([B-O (y 4.30: 4.70 + 1.825), B-W (y 2.3: 1.50 + 4.70) and B-P on them], [Drop beams 0.25 × 0.40 across the women's majlis ceiling (span / #f1(4.7 / 0.4), V11's rule ≈ span / 12); B-P (the kids' room's east wall) bears on B-W, B-O and B-Q: a beam on beams]),
  ([B10's stair bay C8 → C9, 5.70 m (0.25 × 0.40, span / #f1(5.7 / 0.4))], [Since R-2 it carries room 3's west wall and B-W's west end: shallower than V11's rule of thumb (span / 12 = 0.475)]),
  ([The stair trimmers B16′ / B17′ / B18′ (0.20 × 0.40, soffit +3.20)], [R-4b: B18′ 0.20 south, B17′ 1.80 long; headroom 2.22 structural / 2.14 finished under them; the engineer may ask for 0.30 wide]),
  ([The wet rooms over the kitchen and the laundry], [Depressed slab zones (three baths on x 10.15, bath 1, the family WC) inside the ribbed kitchen bay; the stacks through B-G's line]),
  ([Lateral system], [W1 the lift shaft (west), W3 and W4 (the step wall, now y 4.3) east: the balance of a 14.3 × 25.25 m plan with a notch, SBC 301: not assessed]),
  ([Foundations (T-03)], [No soil report: pads, the lift pit, the malqaf chamber's pad assumed]),
)

// ---------- tables (the presentation passes its own size) ----------
#let tbl(cols, head, rows, size: 6.5pt) = table(columns: cols, inset: 2.6pt, stroke: 0.3pt + luma(180), fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f3f1ea") },
  ..head.map(c => text(size + 0.3pt, weight: "bold", fill: accent, c)), ..rows.map(r => r.map(c => text(size, c))).flatten())
#let study-table(size: 6.5pt) = tbl((auto, 1.25fr, 1.1fr, 1.6fr, auto, auto), ([Id], [Study / check · the same criterion as V11], [V11.0], [Idea (frozen at R-4b)], [PASS / FAIL], [Winner]), (
  ([T-01 a], [Walls on walls: every first-floor wall on a ground-floor wall line or on a beam (V11 also listed light partitions on the slab)], [#f1(v11.walls) m of FF wall: #f1(v11.on-wall) on GF wall lines, #f1(v11.on-beam) on beams, #f1(v11.light) m light partitions on the slab (#calc.round(100 * (v11.on-wall + v11.on-beam) / v11.walls) % carried)], [#f1(ff-total) m of FF wall: #f1(sup-len("wall")) on GF wall lines, #f1(sup-len("beam")) on beams, *#f2(sup-len("none")) m on neither* (#calc.round(100 * (sup-len("wall") + sup-len("beam")) / ff-total, digits: 1) % carried): #uncovered.map(r => key-name(r.at(0), r.at(1), r.at(2))).join("; ")], [#verdict(true) (V11's threshold) · #verdict(uncovered.len() == 0) (the idea's own rule)], [Idea]),
  ([T-01 b], [Beams: each end on a column, a ground-floor wall or another beam; the declared spans add up], [#v11.ff-beams beams, all bearing but the gym nib B20's free end (a rib); #v11.beam-on-beam with an end on another beam (the stair trimmers)], [#cur-beams.len() beams of the idea: #if unsupported.len() == 0 [every end bearing] else [NOT bearing: #unsupported.map(r => r.id).join(", ")] · #on-beam.len() with an end on another beam (#on-beam.map(r => r.id).join(", ")); spans not adding up: #if mismatched.len() == 0 [none] else [#mismatched.map(r => r.id).join(", ") (B4: 6.50 + 6.25 again, the malqaf core is off its line)]], [#verdict(unsupported.len() == 0)], [V11 (fewer beams on beams)]),
  ([T-01 c], [Spans ≤ 6.5 m], [max #f2(v11.max-span) m (the courtyard lines)], [max #f2(max-span) m (B4 on the riwaq line, C17 → C18); the new beams ≤ #f2(calc.max(..beam-rows.filter(r => r.id.contains("-") or r.id.contains("′")).map(r => r.max))) m (B-U)], [#verdict(max-span <= 6.5 + EPS)], [tie]),
  ([T-01 d], [Columns: every column in a wall line, footing → roof; consistent drawings], [#v11.cols columns, all in the wall lines], [#columns.len() drawn: #cur-cols.len() in the idea's wall lines; *#stale-cols.len() are V11's* (#stale-cols.keys().join(", ")): #col-rows.filter(c => not c.wall).len() not in any wall, #col-rows.filter(c => not c.inside).len() outside the building; the east wall x 14.3 and the step: #east-missing.len() of #east-corners.len() corners without a column], [#verdict(false) (the study's drawing, not the plan)], [V11]),
  ([T-01 e], [Slab bays (rule of thumb: solid 0.20 up to 5 m, ribbed 0.30 for 4–6 m)], [solid ≤ 4.70 m, ribbed 4.36–4.75 m], [solid 0.20 ≤ 4.00 m (the women's majlis roof, 4.0 + 3.5 on B1; the liwans' slabs #f2(slab-rows.at(1).span) / #f2(slab-rows.at(0).span) m); ribbed 0.30: the majlis #f2(majlis.span) m, the kitchen / dining bays 5.35 m wide to x 14.3 (the study still draws #slab-stale.len() bays on V11's lines)], [#verdict(majlis.span <= 6.0) (the rule) · the bays to redraw], [V11 (shorter bays)]),
  ([T-01 f], [The liwans' upstand edge beams B2′ / B3′ (and B-Q): 4.70 m, no middle column, flush soffit], [— (V11: the projection's B3 on three columns, 6.50 / 6.25 m)], [#("B2′", "B3′", "B-Q").map(i => [#i #f2(R(i).max) m on #R(i).ends.at(0) / #R(i).ends.at(1)]).join([; ]); upstand 0.50 above the slab: span / #f1(R("B3′").ratio)], [#verdict(true) · for the engineer], [Idea (4.70 m against 6.50)]),
  ([T-01 g], [B-G and B-F in the kitchen ceiling], [— (V11: light partitions on the ribbed kitchen bay, X10)], [B-G #f2(R("B-G").len) m in spans #R("B-G").spans.map(f2).join(" + "), B-F #f2(R("B-F").len) m in #R("B-F").spans.map(f2).join(" + "); 0.30 × 0.60 = span / #f1(R("B-G").ratio); soffit +#f2(R("B-G").soffit)], [#verdict(R("B-G").max <= 6.5) (span) · for the engineer], [Idea (walls on beams, not on the slab)]),
  ([T-01 h], [B-V, B-M and the column C37], [—], [B-V #f2(R("B-V").len) m (#R("B-V").ends.at(0) → #R("B-V").ends.at(1)), the GF wall back under it (R-4b); B-M #f2(R("B-M").len) m over the dining's opening], [#verdict(true) · for the engineer (C37)], [—]),
  ([T-01 i], [B-X under the dressing / bedroom wall (y 12.9)], [—], [#f2(R("B-X").len) m, #R("B-X").size.split(" (").at(0), on #R("B-X").ends.at(0) and #R("B-X").ends.at(1); it stops at x 2.75: the wall goes on to x 4.25], [#verdict(true) · for the engineer], [—]),
  ([T-01 j], [The stair trimmers B16′ / B17′ / B18′ (headroom under them ≥ 2.10, owner)], [0.20 × 0.40, soffit +3.20; headroom 2.22 structural / 2.14 finished], [the same sections; B18′ 0.20 south (R-4b), B17′ #f2(R("B17").len) m; headroom 2.22 / 2.14 (E-02)], [#verdict(true)], [tie]),
  ([T-04], [CARRY OVER · a drop beam in a finished room hidden by a gypsum ceiling ≈ +#f2(ceiling)], [soffits +3.05 … +3.20: the deepest 0.55 (B5, +3.05) and B4 (+3.10) accepted (X11); B1 +3.20 (the register's criterion); all hidden], [#beam-rows.filter(r => r.kind == "drop" and r.soffit != none).len() drop beams, soffits +#f2(calc.min(..beam-rows.filter(r => r.kind == "drop" and r.soffit != none).map(r => r.soffit))) … +3.20 (#below-320.len() below +3.20: #below-320.map(r => r.id).join(", ")); all at or above +#f2(ceiling) except #below-ceiling.map(r => r.id + " (+" + f2(r.soffit) + ")").join(", ")], [#verdict(below-ceiling.len() == 0)], [V11]),
  ([T-06], [The men's majlis roof carrying the gym (X5): "improved, not verified (the engineer)"], [ribbed 0.30 over #f2(v11.majlis-span) m (span / #f1(v11.majlis-span / 0.30)); one gym, in the frame on B19 / B22], [ribbed 0.30 over #f2(majlis.span) m (span / #f1(majlis.span / 0.30)); ≈ 5 kN/m² under both south rooms; their walls on B19 (#R("B19").ends.at(0) → #R("B19").ends.at(1)) and B-U (#R("B-U").ends.at(0) → #R("B-U").ends.at(1)): frame lines, no transfer], [#verdict(true) (not verified, as V11) · for the engineer], [V11 (0.25 m shorter, one loaded room)]),
  ([T-03], [CARRY OVER · the soil report and the foundations], [open (assumed pads)], [open: the same], [— (open)], [tie]),
  ([T-05], [REDO · the 3D model and its checks], [PASS (V11.0 model)], [not redone: no 3D in this step], [—], [—]),
  ([T-02], [HISTORY ONLY · the west projection on columns], [1.55 m, upturned beam, three columns], [moot: no projection, no column in the courtyard], [—], [—]),
), size: size)
#let beam-table(size: 6pt) = tbl((auto, auto, auto, auto, auto, auto, 1fr), ([Beam], [Spans (m)], [Size (assumed)], [Span / depth], [Soffit], [Bears on], [Note]),
  beam-rows.map(r => ([*#r.id*], [#r.spans.map(f2).join(" + ")], [#if r.upstand [upstand 0.25 × 0.50] else [#r.size.split(" (").at(0).split(" total").at(0).split(";").at(0)]], [#if r.ratio != none { if r.ratio > 12 + EPS { text(fill: amber, weight: "bold")[#f1(r.ratio)] } else [#f1(r.ratio)] } else [—]], [#if r.soffit != none { if r.soffit < ceiling - EPS { text(fill: red, weight: "bold")[+#f2(r.soffit)] } else [+#f2(r.soffit)] } else [—]], [#r.ends.join(" · ")], [#if r.id in short-beams [#text(fill: amber)[#short-beams.at(r.id)]] else if not r.sum-ok [#text(fill: amber)[the declared spans do not add up to #f2(r.len) m]] else if r.id == "B1" [carries no first-floor wall since R-2: the engineer may omit it] else []])), size: size)
#let stale-table(size: 6pt) = tbl((auto, auto, 1fr), ([V11 element still drawn], [At], [Why it is not the idea's]),
  (..columns.filter(c => c.at(0) in stale-cols).map(c => ([*#c.at(0)*], [(#c.at(1), #c.at(2))], [#stale-cols.at(c.at(0))])), ..beams-ff.filter(b => b.at(0) in stale-beams).map(b => ([*#b.at(0)*], [(#b.at(1).at(0), #b.at(1).at(1)) → (#b.at(2).at(0), #b.at(2).at(1))], [#stale-beams.at(b.at(0))]))), size: size)
#let flag-table(size: 6pt) = tbl((auto, 1fr), ([For the engineer], [Why]), flags.map(((a, b)) => ([*#a*], [#b])), size: size)
#let fail-table(size: 6pt) = tbl((auto, 1.2fr, 1fr), ([FAIL], [What], [The smallest fix (NOT applied)]), fails.map(((a, b, c)) => ([#text(fill: red, weight: "bold")[#a]], [#b], [#c])), size: size)

// ---------- the drawing: the first-floor walls by what carries them; the study's columns and beams, V11's leftovers in red ----------
#let diagram(length: 0.45cm) = cetz.canvas(length: length, {
  import cetz.draw: *
  let q(p) = (p.at(0), -p.at(1))
  for r in GF { line(..r.P.map(q), close: true, fill: rgb("#f6f4ee"), stroke: 0.3pt + luma(185)) }
  line(..outline.map(q), close: true, stroke: 0.8pt + ink)
  for b in beams-ff.filter(b => b.at(0) in stale-beams) { line(q(b.at(1)), q(b.at(2)), stroke: (paint: red, thickness: 0.9pt, dash: "dotted")) }
  for r in beam-rows {
    line(q(r.a), q(r.b), stroke: if r.kind == "hidden" { (paint: blue, thickness: 0.8pt, dash: "dashed") } else if r.kind == "trimmer" { 1.2pt + amber } else { 2.6pt + blue.lighten(55%) })
    if r.id.contains("-") or r.id.contains("′") { let m = ((r.a.at(0) + r.b.at(0)) / 2, (r.a.at(1) + r.b.at(1)) / 2); let v = calc.abs(r.a.at(0) - r.b.at(0)) < EPS
      content(q(if v { (m.at(0) + 0.33, m.at(1)) } else { (m.at(0), m.at(1) - 0.33) }), angle: if v { 90deg } else { 0deg }, text(3.8pt, weight: "bold", fill: blue, r.id)) }
  }
  for (k, lo, hi, kind) in support { let (a, b) = key-pts(k, lo, hi); line(q(a), q(b), stroke: if kind == "wall" { 1.1pt + accent } else if kind == "beam" { 1.1pt + ink } else { 2.6pt + red }) }
  for c in col-rows {
    if c.stale { line(q((c.p.at(0) - 0.22, c.p.at(1) - 0.22)), q((c.p.at(0) + 0.22, c.p.at(1) + 0.22)), stroke: 1pt + red); line(q((c.p.at(0) - 0.22, c.p.at(1) + 0.22)), q((c.p.at(0) + 0.22, c.p.at(1) - 0.22)), stroke: 1pt + red); content(q((c.p.at(0) + 0.3, c.p.at(1) - 0.3)), anchor: "west", text(3.6pt, fill: red, c.id)) }
    else { rect(q((c.p.at(0) - 0.16, c.p.at(1) - 0.16)), q((c.p.at(0) + 0.16, c.p.at(1) + 0.16)), fill: ink, stroke: none) }
  }
  for p in east-missing { circle(q(p), radius: 0.26, stroke: (paint: red, thickness: 0.8pt, dash: "dashed")) }
  for (k, lo, hi, kind) in uncovered { let (a, b) = key-pts(k, lo, hi); content(q((b.at(0) + 0.2, b.at(1) - 0.35)), anchor: "west", text(4pt, weight: "bold", fill: red)[no wall, no beam]) }
  content(q((7.15, -1.9)), text(6.5pt, weight: "bold")[First-floor walls and what carries them · the study's columns and beams])
  let ky = 25.3
  line(q((0, ky)), q((1.2, ky)), stroke: 1.1pt + accent); content(q((1.4, ky)), anchor: "west", text(4.4pt)[FF wall on a GF wall line])
  line(q((0, ky + 0.6)), q((1.2, ky + 0.6)), stroke: 2.6pt + blue.lighten(55%)); line(q((0, ky + 0.6)), q((1.2, ky + 0.6)), stroke: 1.1pt + ink); content(q((1.4, ky + 0.6)), anchor: "west", text(4.4pt)[FF wall on a beam (dashed = hidden)])
  line(q((0, ky + 1.2)), q((1.2, ky + 1.2)), stroke: 2.6pt + red); content(q((1.4, ky + 1.2)), anchor: "west", text(4.4pt, fill: red)[FF wall on neither])
  rect(q((9.8, ky - 0.16)), q((10.12, ky + 0.16)), fill: ink, stroke: none); content(q((10.4, ky)), anchor: "west", text(4.4pt)[column of the idea])
  content(q((9.96, ky + 0.6)), text(6pt, fill: red)[×]); content(q((10.4, ky + 0.6)), anchor: "west", text(4.4pt, fill: red)[V11's column / beam (dotted) still drawn])
  circle(q((9.96, ky + 1.2)), radius: 0.2, stroke: (paint: red, thickness: 0.7pt, dash: "dashed")); content(q((10.4, ky + 1.2)), anchor: "west", text(4.4pt, fill: red)[east-wall corner without a column])
  line(q((11.3, ky + 1.9)), q((14.3, ky + 1.9)), stroke: 0.8pt + ink); content(q((12.8, ky + 2.3)), text(4.4pt)[3 m])
})

// ---------- the register's rows (data/study_register.csv: idea_result, verdict) ----------
#let register-rows = (
  "T-01": (idea_result: "S-1 (10 Dec 2026, frozen at R-4b, studies/g2_structure.typ): FF walls " + f1(ff-total) + " m: " + f1(sup-len("wall")) + " on GF wall lines, " + f1(sup-len("beam")) + " on beams, " + f2(sup-len("none")) + " m on neither (the suite's entry wall y 7.9 and the suite bedroom's door wall y 12.9, each x 2.75–4.25 over the riwaq); V11 by the same rules: " + f1(v11.on-wall) + " + " + f1(v11.on-beam) + " carried, " + f1(v11.light) + " m light partitions on the slab. " + str(cur-beams.len()) + " beams of the idea, every end bearing; max span " + f2(max-span) + " m (B4, C17 → C18). Drawings NOT consistent: " + str(stale-cols.len()) + " columns and " + str(stale-beams.len()) + " beams of V11 still drawn on lines the idea no longer has, B8 / B9 and the east slab bays stop at x 13.311, no column on the east wall x 14.3 or at the step, the roof page is V11's. No calculation (the engineer)", verdict: "PASS on V11's thresholds (walls carried, spans ≤ 6.5) · FAIL on the study's drawings (to redraw: no plan change) · FAIL on the idea's own rule by 3.0 m (two door walls over the riwaq); winner on walls: the idea"),
  "T-02": (idea_result: "moot: no projection and no column in the courtyard; the liwans' edge beams B2′ / B3′ span 4.70 m between the riwaq line and x 8.95", verdict: "— (history only)"),
  "T-03": (idea_result: "open: no soil report; pads, the lift pit and the malqaf chamber's pad assumed", verdict: "open (carry over; tie)"),
  "T-04": (idea_result: "S-1: " + str(beam-rows.filter(r => r.kind == "drop" and r.soffit != none).len()) + " drop beams, soffits +3.00 … +3.20 (" + str(below-320.len()) + " below +3.20, as V11's B4 +3.10 and B5 +3.05, accepted in X11); all at or above the ≈ +3.05 gypsum ceiling except B-F and B-G (0.30 × 0.60 in the kitchen ceiling: soffit +3.00, 0.05 below)", verdict: "FAIL by 0.05 m at B-F / B-G (fix not applied: the kitchen's ceiling ≈ +2.95 or 0.30 × 0.55 confirmed by the engineer); winner V11"),
  "T-05": (idea_result: "not redone in S-1 (no 3D in this step)", verdict: "— (3D later)"),
  "T-06": (idea_result: "S-1: the majlis roof ribbed 0.30 over " + f2(majlis.span) + " m (span / " + f1(majlis.span / 0.30) + "; V11 4.75 m, span / 15.8), ≈ 5 kN/m² under both south rooms; the free room's east wall on B19 (C19 → C20) and the gym's west wall on B-U (C28 → C29), both 5.00 m frame lines, no transfer; depth, rib spacing, deflection and vibration: the engineer", verdict: "PASS against V11's criterion (improved, not verified: the engineer); winner V11 (0.25 m shorter, one loaded room)"),
)

// ================= PAGE (the study's own sheet) =================
#set page(paper: "a3", flipped: true, margin: 10mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 7pt)
#text(16pt, weight: "bold", fill: accent)[Group 2 · structure · V11.0 against the idea (S-1, 10 Dec 2026, frozen at R-4b)]
#h(8pt) #text(8pt, fill: gray)[Taif / Palm House · branch idea-ne-corner · CHECK and REPORT only, no design change · V11's method and thresholds (consistent drawings; every FF wall on a GF wall or a beam; spans ≤ 6.5 m; V11's rules of thumb) · every size ASSUMED · NOTHING is calculated: strength, deflection and vibration are the engineer's]
#v(4pt)
#grid(columns: (0.62fr, 1.5fr), column-gutter: 12pt,
  [
    #diagram(length: 0.5cm)
    #v(4pt)
    #text(9pt, weight: "bold", fill: accent)[V11's elements still drawn in the study]
    #v(2pt)
    #stale-table(size: 5.6pt)
  ],
  [
    #text(9pt, weight: "bold", fill: accent)[Study by study (the group-2 rows of the register)]
    #v(2pt)
    #study-table(size: 5.8pt)
    #v(4pt)
    #text(9pt, weight: "bold", fill: accent)[The FAILs and the smallest fix (reported, NOT applied)]
    #v(2pt)
    #fail-table(size: 5.8pt)
  ],
)
#pagebreak()
#grid(columns: (1.25fr, 1fr), column-gutter: 12pt,
  [
    #text(9pt, weight: "bold", fill: accent)[Every first-floor-slab beam of the idea (read from studies/structure.typ; amber = shallower than span / 12; red = below the ≈ +3.05 ceiling)]
    #v(2pt)
    #beam-table(size: 5.8pt)
  ],
  [
    #text(9pt, weight: "bold", fill: accent)[For the engineer (every size is assumed)]
    #v(2pt)
    #flag-table(size: 6pt)
  ],
)
