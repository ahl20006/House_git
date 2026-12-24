// R-6 (21 Dec 2026, owner): the kitchen's gypsum ceiling +2.95 (0.05 below B-F / B-G); the men's majlis roof 0.35 deep with NO drop beam (B19 and B-U hidden bands); T-04 RE-SCORED on its new result (a tie).
// R-5 (20 Dec 2026): RE-CHECKED after the S-1 fixes (studies/structure.typ redrawn for the idea, B12 and B-X run on to x 4.25, the kitchen's gypsum ceiling +3.00), with the Saudi Building Code section beside each criterion and the winner per row. The S-1 text below is kept as the method.
// g2_structure.typ · Taif / Palm House · V11-idea · GROUP 2 · STRUCTURE (S-1, 10 Dec 2026, branch idea-ne-corner) · CHECK and REPORT only, NO design change (compile THIS file; presentation.typ imports the tables)
// The group-2 rows of data/study_register.csv redone on the idea as FROZEN at R-4b (tag idea-frozen-1), with V11's method and thresholds (studies/structure.typ and docs/STRUCTURE_STUDY.md on the branch `work`:
// "consistent drawings; every FF wall on a GF wall or a beam (V11 also listed light partitions on the slab); spans ≤ 6.5 m; NO calculation (the engineer)"; V11's rules of thumb, all ASSUMED: drop beams ≈ span / 12 (total
// depth incl. the slab), hidden beams = the slab depth, solid one-way slabs 0.20 up to 5 m, hollow-block ribbed slabs 0.30 for 4–6 m; a drop beam in a finished room hidden by a gypsum ceiling ≈ +3.05 (decisions V6.2)).
// The idea's elements are READ from studies/structure.typ (columns, beams-ff, slabs-ff) and the two rooms CSVs; nothing is typed by hand except V11's results (computed once with the same rules from work:studies/structure.typ
// and work:data/rooms_*.csv, 17 Nov 2026) and the list of V11 elements still drawn in studies/structure.typ on lines the idea no longer has (`stale`). NOTHING here is a structural calculation.
#import "@preview/cetz:0.4.2"
#import "structure.typ": columns, beams-ff, beams-roof, slabs-ff, GF, FF, outline, st, lvl, fins, fin, gf-foot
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

// ---------- R-5 (20 Dec 2026): studies/structure.typ is REDRAWN for the idea, so nothing of V11's is left on lines the idea no longer has. The three lists stay as the check's hooks (id → why) and must stay EMPTY; `on-v11-east` looks for anything on V11's east wall again ----------
#let stale-cols = (:)
#let stale-beams = (:)
#let short-beams = (:)
#let v11-east = 13.311
#let on-v11-east = columns.filter(c => calc.abs(c.at(1) - v11-east) < 1e-6).map(c => c.at(0)) + beams-ff.filter(b => calc.abs(b.at(1).at(0) - v11-east) < 1e-6 or calc.abs(b.at(2).at(0) - v11-east) < 1e-6).map(b => b.at(0))
#let cur-cols = columns.filter(c => c.at(0) not in stale-cols)
// R-7 (22 Dec 2026, owner: the 0.50 m inward projection): the cantilever edges (kind "cant" in studies/structure.typ) are NOT beams: they are counted apart, as the engineered exception to walls on walls
#let cur-beams = beams-ff.filter(b => b.at(0) not in stale-beams and b.at(5) != "cant")
#let cant-edges = beams-ff.filter(b => b.at(5) == "cant")
#let before = (walls: 194.5, on-wall: 133.5, on-beam: 61.0, neither: 0.0, cols-roof: 33, roof-max: 6.5)   // the state before R-7 (tag idea-frozen-3), from this study's own output
// R-8 (22 Dec 2026): the R-7 state (tag idea-frozen-4), typed from its register row: the 0.50 m cantilever and the three columns stopping under the first floor
#let r7 = (walls: 196.5, on-wall: 113.4, on-beam: 65.1, on-cant: 18.0, cols: 34, cols-roof: 30, roof-max: 12.75, max-span: 6.5)
// R-8: the ground floor's clear widths of the courtyard and the double-height living: between the walls x 4.25 / x 8.95 (0.20 walls: half a wall each side) and between the fins' faces
#let wall-clear = 8.95 - 4.25 - 2 * 0.10
#let fin-clear = calc.min(..fins.filter(a => a.x > 6.6).map(a => a.box.at(0))) - calc.max(..fins.filter(a => a.x < 6.6).map(a => a.box.at(2)))
#let void-clear-ff = 8.45 - 4.75 - 2 * 0.125
// the Saudi Building Code references (R-5): how far each one was verified
#let sbc-note = [*SBC references (the 2018 edition's numbering).* ✓ = the section and its figure read in the official inspectors' guide to SBC 1101 / 1102 (Jeddah municipality) or in the code's own table of contents · (n) = the number follows the code's contents or its base model code and the figure comes from an excerpt, not from the code's text: *to verify*. sbc.gov.sa was down on 20 Dec 2026; the 2024 edition (reported mandatory since mid-2025) could not be read: the designer of record confirms every figure. A detached one-family house falls under SBC 1101 / 1102 (§101.2 ✓); SBC 201 / 801 are the fall-back.]

// ---------- (a) walls on walls: every first-floor wall line against the ground-floor wall lines and the beams ----------
#let gf-open = (((8.95, 15.0), (8.95, 16.65)),)   // the dining's opening to the double height (presentation.typ gf-walls.open, frozen at R-4b)
#let gf-lines = { let L = lines(GF.map(r => edges(r.P)).join() + edges(outline)); for (k, v) in lines(gf-open) { L.insert(k, minus(L.at(k, default: ()), v)) }; L }
#let ff-built = FF.filter(r => not r.name.contains("open to the sky"))
#let ff-lines = { let L = lines(ff-built.map(r => edges(r.P)).join()); for (k, v) in lines(fam.open-edges) { L.insert(k, minus(L.at(k, default: ()), v)) }; L }
#let beam-lines = lines(cur-beams.map(b => (b.at(1), b.at(2))))
#let cant-lines = lines(cant-edges.map(b => (b.at(1), b.at(2))))
#let support = {   // (key, lo, hi, "wall" | "beam" | "none")
  let rows = ()
  for (k, iv) in ff-lines { for seg in iv {
    let w = inter((seg,), gf-lines.at(k, default: ())); let rest = minus((seg,), w)
    let b = inter(rest, beam-lines.at(k, default: ())); let rest2 = minus(rest, b)
    let c = inter(rest2, cant-lines.at(k, default: ())); let un = minus(rest2, c)
    for s in c { rows.push((k, s.at(0), s.at(1), "cant")) }
    for s in w { rows.push((k, s.at(0), s.at(1), "wall")) }
    for s in b { rows.push((k, s.at(0), s.at(1), "beam")) }
    for s in un { if s.at(1) - s.at(0) > 0.01 { rows.push((k, s.at(0), s.at(1), "none")) } }
  } }
  rows
}
#let sup-len(kind) = support.filter(r => r.at(3) == kind).map(r => r.at(2) - r.at(1)).sum(default: 0)
#let ff-total = sup-len("wall") + sup-len("beam") + sup-len("cant") + sup-len("none")
#let pct(v) = str(calc.round(100 * v / ff-total, digits: 1))
#let on-cant = support.filter(r => r.at(3) == "cant")
// R-7: the columns that stop under the first floor and the roof beams' bays (the project's limit 6.5 m applies to them too)
#let col-stop = columns.filter(c => c.at(5).starts-with("FF")).map(c => c.at(0))
#let roof-spans(sp) = sp.split("(").at(0).split("+").map(s => s.trim()).filter(s => s != "").map(s => float(s))
#let roof-long = beams-roof.filter(b => calc.max(..roof-spans(b.at(3))) > 6.5 + 1e-6)
#let roof-max = calc.max(..beams-roof.map(b => calc.max(..roof-spans(b.at(3)))))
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
#let b4-first = R("B4").max   // R-8: B4 is propped by the fins' roots (structure.typ declares its bays)
#let max-span = calc.max(b4-first, ..beam-rows.map(r => r.max))
#let unsupported = beam-rows.filter(r => r.ends.contains("NOTHING"))
#let mismatched = beam-rows.filter(r => not r.sum-ok)
#let on-beam = beam-rows.filter(r => r.ends.any(e => e.starts-with("beam")))
#let ceiling = 3.05   // decisions V6.2: the gypsum ceiling that hides a drop beam in a finished room
#let kitchen-ceiling = 2.95   // R-6 (21 Dec 2026, owner): +2.95, 0.05 m BELOW the soffits of B-F and B-G (+3.00) · R-5 (20 Dec 2026, the S-1 fix T-04, owner; was 3.00): the kitchen's gypsum ceiling lower, so the two soffits are hidden
#let kitchen-beams = ("B-F", "B-G")
#let ceil-of(id) = if id in kitchen-beams { kitchen-ceiling } else { ceiling }
#let below-ceiling = beam-rows.filter(r => r.kind == "drop" and r.soffit != none and r.soffit < ceil-of(r.id) - EPS)
#let margin-min = calc.min(..beam-rows.filter(r => r.kind == "drop" and r.soffit != none).map(r => r.soffit - ceil-of(r.id)))
#let kitchen-margin = calc.min(..beam-rows.filter(r => r.id in kitchen-beams).map(r => r.soffit - kitchen-ceiling))   // R-6: 0.05
#let v11-ceiling-margin = 0.0   // V11: its deepest drop beam B5 (0.55, soffit +3.05) at the ≈ +3.05 gypsum ceiling: flush (accepted in X11)
// SBC 304 Table 9.3.1.1 (the minimum depth of a beam or a rib when deflections are NOT calculated: ℓ/16 simply supported; (n): to verify): a comparison of the DECLARED sections, not a design
#let sbc-h(r) = if r.upstand { r.depth + lvl.slab } else if r.depth != none { r.depth } else { lvl.slab }
#let sbc-shallow = beam-rows.filter(r => sbc-h(r) < r.max / 16 - EPS)
#let solid-max = 3.3   // the longest span of a 0.20 solid bay BETWEEN its supports (the women's majlis roof: the north wall → B-W on y 2.3); typed: that bay's box runs across its beams
#let thin = beam-rows.filter(r => r.ratio != none and r.ratio > 12 + EPS)

// ---------- (c) columns: on a ground-floor wall line, inside the building; the east wall's corners ----------
#let col-rows = columns.map(c => (id: c.at(0), p: (c.at(1), c.at(2)), fin: c.at(0).starts-with("F-"), wall: on-gf-wall(gf-foot(c)), inside: ((0.01, 0.01), (-0.01, -0.01), (0.01, -0.01), (-0.01, 0.01)).any(d => inside((c.at(1) + d.at(0), c.at(2) + d.at(1)), outline)), stale: c.at(0) in stale-cols))
#let east-corners = ((10.775, 4.3), (14.3, 4.3), (14.3, 10.2), (14.3, 15.0), (14.3, 19.25), (14.3, 24.25))   // the step and the idea's east wall x 14.3 where the cross walls and B-F meet it
#let east-missing = east-corners.filter(p => columns.find(c => calc.abs(c.at(1) - p.at(0)) < EPS and calc.abs(c.at(2) - p.at(1)) < EPS) == none)

// ---------- (d) slabs: the bays of the study against the idea's walls (V11's rule of thumb: solid 0.20 up to 5 m, ribbed 0.30 for 4–6 m) ----------
#let slab-rows = slabs-ff.map(s => { let (b, t, th, dir, n) = s; let span = if dir == "NS" { b.at(3) - b.at(1) } else { b.at(2) - b.at(0) }
  (box: b, type: t, th: th, dir: dir, span: span, east-short: calc.abs(b.at(2) - 13.311) < EPS, proj: calc.abs(b.at(2) - 5.8) < EPS and calc.abs(b.at(0) - 4.25) < EPS) })
#let majlis = slab-rows.find(s => calc.abs(s.box.at(1) - 19.25) < EPS and calc.abs(s.box.at(3) - 24.25) < EPS and s.box.at(0) > 2)
#let slab-stale = slab-rows.filter(s => s.east-short or s.proj)
#let majlis-d = float(majlis.th.split(" ").at(0))   // R-6 (21 Dec 2026, owner): 0.35 over the whole majlis (was 0.30), read from studies/structure.typ
#let majlis-drops = beam-rows.filter(r => r.kind == "drop" and r.a.at(1) >= 19.25 - EPS and r.b.at(1) > 19.25 + EPS and r.b.at(1) <= 24.25 + EPS and r.a.at(0) > 2.75 + EPS and r.a.at(0) < 14.3 - EPS)   // a drop beam INSIDE the majlis ceiling (the owner: none)

// ---------- the FAILs (id, what, the smallest fix: NOT applied) and the flags for the engineer ----------
#let below-320 = beam-rows.filter(r => r.kind == "drop" and r.soffit != none and r.soffit < 3.2 - 0.001)   // the register's wording "soffit ≥ +3.20" read literally (V11 itself had B4 +3.10 and B5 +3.05, accepted in X11)
#let drawings-ok = stale-cols.len() == 0 and stale-beams.len() == 0 and on-v11-east.len() == 0 and east-missing.len() == 0 and slab-stale.len() == 0 and col-rows.all(c => c.wall and c.inside)
#let fails = (
  if not drawings-ok { ("T-01 · drawings", [studies/structure.typ is not consistent with the idea: on V11's east wall: #on-v11-east.join(", "); east-wall corners without a column: #east-missing.len(); slab bays on V11's lines: #slab-stale.len(); columns off a wall line: #col-rows.filter(c => not (c.wall and c.inside)).map(c => c.id).join(", ")], [Redraw the study]) },
  if uncovered.len() > 0 { ("T-01 · walls on walls (the idea's own rule, FF-12)", [#f2(sup-len("none")) m of first-floor wall has neither a ground-floor wall nor a beam under it: #uncovered.map(r => key-name(r.at(0), r.at(1), r.at(2))).join("; ")], [A beam under it]) },
  if roof-long.len() > 0 { ("T-01 · the roof's spans", [the roof beams #roof-long.map(b => b.at(0)).join(" and ") have a bay of #f2(roof-max) m, above the project's 6.5 m], [A column under the bay or a deeper beam (the engineer)]) },
  if below-ceiling.len() > 0 { ("T-04 · drop beams", [#below-ceiling.map(r => r.id + " (+" + f2(r.soffit) + ")").join(", ") below the gypsum ceiling of the room], [A lower ceiling there or a shallower beam (the engineer)]) },
).filter(f => f != none)
// the three S-1 FAILs of this group and what R-5 did (what it was, now, closed?)
#let fixed = (
  ("T-01 · drawings", [9 columns and 7 beams of V11 still drawn on lines the idea no longer has; B8 / B9 and the east slab bays on V11's east wall x 13.311; no column on the east wall x 14.3 or at the step; V11's roof page], [studies/structure.typ REDRAWN for the idea: #columns.len() columns (C33–C36 on x 14.3, C38 / C39 at the step, C12 to the first floor only), #beams-ff.len() first-floor beams, #beams-roof.len() roof beams, the idea's slab bays, sections and roof page. No plan change], drawings-ok),
  ("T-01 · walls on walls", [3.00 m of first-floor wall on neither a wall nor a beam: y 7.9 and y 12.9, x 2.75–4.25, over the riwaq], [B12 (y 7.9) and B-X (y 12.9) run on 1.5 m to the riwaq line x 4.25: #f2(sup-len("none")) m on neither], uncovered.len() == 0),
  ("T-04 · drop beams", [B-F and B-G (0.30 × 0.60, soffit +3.00) 0.05 m BELOW the ≈ +3.05 gypsum ceiling], [The kitchen's gypsum ceiling lower (owner): R-5 +3.00, flush; *R-6 (21 Dec 2026): +#f2(kitchen-ceiling), #f2(kitchen-margin) m below the two soffits*; the other rooms keep ≈ +#f2(ceiling)], below-ceiling.len() == 0),
)
#let flags = (
  ([The east wall x 14.3 and the step (the redraw's columns)], [C39, C33, C34, C35, C36 on the east wall (bays 5.9 · 4.8 · 4.25 · 5.0 m) and C38 at the step's inner corner are a PROPOSAL on the idea's lines; their positions against the east wall's windows and doors are not checked (the elevations: S-3); the kitchen 5.35 m wide and the majlis 11.55 m long stay free of columns]),
  ([*R-8 · R-10: the six fin columns* (F-W1 / F-W2 / F-W3 on x 4.75, F-E1 / F-E2 / F-E3 on x 8.45; y 7.9 · 13.0 · 16.65)], [*R-10 (23 Dec 2026, owner): #f2(fin.t) × #f2(fin.l) m* (was 0.30 × 0.55), #f2(fin.l) m out from the wall's face, ASSUMED (the owner's figure), joined to the walls x 4.25 / x 8.95 with no gap; the column continued ≈ 0.25 × 0.30 inside the first-floor walls to the roof *and a pilaster #f2(fin.t) × 0.195 proud of the first-floor wall's face to the roof* (it stands on the fin's own outer 0.195 m, not on the edge beams; structural or block: the engineer): the change of section at +3.60 and its eccentricity, the footings beside the walls' strip, the bond with the wall. They take the place of C18, C27 and C37. Between them the courtyard and the living are #f2(fin-clear) m clear (#f2(wall-clear) m between the walls)]),
  ([*R-8: the edge beams B-H / B-J and the roof's lines R13 / R14*], [B-H / B-J 0.25 × 0.50 (#R("B-H").spans.map(f2).join(" + ") m, fin to fin) carry the first-floor walls on x 4.75 / x 8.45 with NO cantilever; their 0.30 downstand is the projection's fascia (a drip edge on its outer edge; recessed IP65 2700 K lights in the 0.50 m soffit). The roof: R13 / R14 on the continued fin columns and C40 / C41, bays ≤ 5.10 m; R1's last 0.50 m east of F-E1 picks up R4's end; R13 / R14 end on the south wall's frame 0.50 m from C20 / C29; the east band's roof ribs now span 5.85 m (0.30 deep: ℓ/16 = 0.37 → 0.35 or continuity)]),
  ([*R-8: B-Y, B-V, C40 / C41, B19, B-U*], [B-Y and B-V are flush bands 0.60 × 0.20 over 2.60 m under the loggia's two side walls with their doors, from the fins at y 16.65 to C40 / C41 (new, inside the men's majlis north wall y 19.25, 0.50 m from C19 / C28: the engineer may merge each pair); B19 and B-U start on C40 / C41 and end on the south wall B9, 0.50 m from C20 / C29]),
  ([B-G (x 9.65 since R-7, 8.50 m in 3 spans, 0.30 × 0.60) and B-F (y 10.2, 5.35 m)], [Two crossing transfer beams in the kitchen ceiling under bedroom 1's and bedroom 2's west wall and the bedroom 1 / 2 wall; B-F props B-G: which carries which, the sizes and the deflection under three bathrooms; no column in the kitchen. R-6: the kitchen's gypsum ceiling is +#f2(kitchen-ceiling), #f2(kitchen-margin) m under the two soffits: just the room a furring channel and the board need; a deeper beam would lower the ceiling again]),
  ([The majlis roof (R-6): #f2(majlis-d) deep over #f2(majlis.span) m, no drop beam; B19 and B-U], [Span / #f1(majlis.span / majlis-d); B19 and B-U are hidden bands 0.60 × #f2(majlis-d) over #f2(R("B-U").max) m (no drop beam in the majlis ceiling, owner). SBC 304 Table 9.3.1.1 (n): ℓ/16 = #f2(majlis.span / 16) m: the #f2(majlis-d) m is #calc.round((majlis-d - majlis.span / 16) * 1000) mm above it (R-5: 0.30, 13 mm short; V11: 4.75 m, ℓ/16 = 0.30: just met). *Recorded for the gym above (owner):* live load 5 kN/m² + the concentrated loads of the equipment + impact (SBC 301 ch. 4 (n)); a 15–20 mm rubber / acoustic floating floor in the gym against noise and vibration into the majlis; heavy equipment over the wall / beam lines. ≈ 5 kN/m² on BOTH south rooms (the free room west may become a gym). The two hidden bands carry the rooms' court walls with no drop: their width and steel, the rib spacing, deflection and vibration: *all to be confirmed by the structural engineer*]),
  ([B2′ / B3′ (#f2(R("B2′").max) m free between the fins since R-8) and B-Q (4.70 m): upstands 0.25 × 0.50, flush soffit +3.40], [Edge beams loaded on one side (torsion) and carrying first-floor walls; a 0.25 beam inside a 0.20 wall; B12's and B2′'s meeting point (4.25, 7.9) is on the root of the fin F-W1]),
  ([B-M (1.65 m) and the fin F-E3 (in C37's place)], [F-E3 carries B3′, B-M, B-J and B-V; the dining's opening stays 1.65 on axes; its clear width ≈ 1.40 (the fin is 0.30 thick, C37 was 0.25)]),
  ([*R-8: B-Z (x 3.525, new), B13 (run on), B12 and B-X*], [B-Z (#f2(R("B-Z").len) m, 0.25 × 0.45, a downstand in the riwaq's ceiling, soffit +#f2(R("B-Z").soffit)) under the suite bath's and the dressing's east wall bears on #R("B-Z").ends.at(0) and #R("B-Z").ends.at(1): a beam on two beams, with B13 (#R("B13").spans.map(f2).join(" + ") m) on it; B12, a hidden 0.20 band, now carries the bath's north wall and B-Z's end; B-X (#R("B-X").spans.map(f2).join(" + ") m) runs on to B-H. C10 and C11 (x 2.75) are no longer in a first-floor wall on x 2.75: turned into the walls y 7.9 / y 10.4 above the slab, or stopped under it. The bath over the office and the riwaq: a depressed zone, full waterproofing, a leak-safe floor (M-01)]),
  ([The redraw's proposals (studies/structure.typ, R-5)], [C12 (2.75, 14.4) stops under the first floor (the suite bedroom is above it); the roof's east band spans 5.85 m from R14 to the east wall (R-8; 5.35 m from R4 north of y 7.9) so that B-F / B-G carry no roof; bedroom 3's roof bears on the wall that stands on B-W; the roof beam R10 ends on the wall over B-X; the roofline and the malqaf head are the roof group's (S-3)]),
  ([B-O (y 4.30: 4.70 + 1.825), B-W (y 2.3: 1.50 + 4.70) and B-P on them], [Drop beams 0.25 × 0.40 across the women's majlis ceiling (span / #f1(4.7 / 0.4), V11's rule ≈ span / 12); B-P (the kids' room's east wall) bears on B-W, B-O and B-Q: a beam on beams]),
  ([B10's stair bay C8 → C9, 5.70 m (0.25 × 0.40, span / #f1(5.7 / 0.4))], [Since R-2 it carries room 3's west wall and B-W's west end: shallower than V11's rule of thumb (span / 12 = 0.475)]),
  ([The stair trimmers B16′ / B17′ / B18′ (0.20 × 0.40, soffit +3.20)], [R-4b: B18′ 0.20 south, B17′ 1.80 long; headroom 2.22 structural / 2.14 finished under them; the engineer may ask for 0.30 wide]),
  ([The wet rooms over the kitchen and the laundry], [Depressed slab zones under bath 1, bath 3 and the family WC (over the laundry and the service passage); the stacks]),
  ([Lateral system], [W1 the lift shaft (west), W3 and W4 (the step wall, now y 4.3) east: the balance of a 14.3 × 25.25 m plan with a notch, SBC 301: not assessed]),
  ([Foundations (T-03)], [No soil report: pads, the lift pit, the malqaf chamber's pad assumed]),
)

// ---------- tables (the presentation passes its own size) ----------
#let tbl(cols, head, rows, size: 6.5pt) = table(columns: cols, inset: 2.6pt, stroke: 0.3pt + luma(180), fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f3f1ea") },
  ..head.map(c => text(size + 0.3pt, weight: "bold", fill: accent, c)), ..rows.map(r => r.map(c => text(size, c))).flatten())
#let study-table(size: 6.5pt) = tbl((auto, 1.1fr, 0.95fr, 1fr, 2.1fr, 0.8fr, 0.75fr), ([Id], [Study / check · the same criterion as V11], [SBC reference (see the note)], [V11.0], [Idea (R-8: six fin columns, no cantilever)], [PASS / FAIL], [Winner]), (
  ([T-01 a], [Walls on walls: every first-floor wall on a ground-floor wall line or on a beam (V11 also listed light partitions on the slab)], [SBC 301 ch. 1 (general: a complete load path to the foundation) (n)], [#f1(v11.walls) m of FF wall: #f1(v11.on-wall) on GF wall lines, #f1(v11.on-beam) on beams, #f1(v11.light) m light partitions on the slab (#calc.round(100 * (v11.on-wall + v11.on-beam) / v11.walls) % carried)], [#f1(ff-total) m of FF wall: #f1(sup-len("wall")) on GF wall lines, #f1(sup-len("beam")) on beams, #f2(sup-len("cant")) m on a cantilever, #f2(sup-len("none")) m on neither: *#pct(sup-len("wall")) % wall on wall, #pct(sup-len("wall") + sup-len("beam")) % on a wall or a beam* (R-8: the walls on x 4.75 / x 8.45 stand on the edge beams B-H / B-J, fin to fin; the suite bath's walls y 7.9 / y 10.4 / x 3.525 on B12 / B13 / B-Z). *R-7:* #f1(r7.walls) m: #f1(r7.on-wall) on walls (#calc.round(100 * r7.on-wall / r7.walls, digits: 1) %), #f1(r7.on-beam) on beams, #f1(r7.on-cant) on the cantilever (#calc.round(100 * (r7.on-wall + r7.on-beam) / r7.walls, digits: 1) % on a wall or a beam). *Before R-7:* #f1(before.walls) m: #f1(before.on-wall) on walls (#calc.round(100 * before.on-wall / before.walls, digits: 1) %), 100 % on a wall or a beam#if uncovered.len() > 0 [ · on neither: #uncovered.map(r => key-name(r.at(0), r.at(1), r.at(2))).join("; ")]], [#verdict(uncovered.len() == 0 and on-cant.len() == 0) (every wall on a wall or a beam; no cantilever)], [Idea on this line (#pct(sup-len("wall") + sup-len("beam")) % on a wall or a beam against 77 %)]),
  ([T-01 b], [Beams: each end on a column, a ground-floor wall or another beam; the declared spans add up], [SBC 304 ch. 9 (beams) (n)], [#v11.ff-beams beams, all bearing but the gym nib B20's free end (a rib); #v11.beam-on-beam with an end on another beam (the stair trimmers)], [#cur-beams.len() beams of the idea: #if unsupported.len() == 0 [every end bearing] else [NOT bearing: #unsupported.map(r => r.id).join(", ")] · #on-beam.len() with an end on another beam (#on-beam.map(r => r.id).join(", ")); spans not adding up: #if mismatched.len() == 0 [none] else [#mismatched.map(r => r.id).join(", ")]], [#verdict(unsupported.len() == 0 and mismatched.len() == 0)], [V11 (fewer beams on beams)]),
  ([T-01 c], [Spans ≤ 6.5 m (the project's limit)], [No SBC limit on a span; the depth: SBC 304 Table 9.3.1.1, ℓ/16 simply supported when deflections are not calculated (§24.2) (n)], [max #f2(v11.max-span) m (the courtyard lines)], [max #f2(max-span) m (#beam-rows.filter(r => r.max > max-span - EPS).map(r => r.id).join(", ")); R-8: B4 on the riwaq line is propped by the fins' roots: #f2(R("B4").max) m (was 6.50); the idea's own beams ≤ #f2(calc.max(..beam-rows.filter(r => r.id.contains("-") or r.id.contains("′")).map(r => r.max))) m. By the declared sections #(beam-rows.len() - sbc-shallow.len()) of #beam-rows.len() are ≥ ℓ/16#if sbc-shallow.len() > 0 [; below it: #sbc-shallow.map(r => r.id + " (" + f2(sbc-h(r)) + " < " + f2(r.max / 16) + ")").join(", "): a deflection calculation or more depth]], [#verdict(max-span <= 6.5 + EPS) at the first floor · *the roof: #verdict(roof-long.len() == 0)* (R-8: max #f2(roof-max) m, R13 / R14 on the fin columns; R-7: #f2(r7.roof-max) m) · for the engineer], [Idea (#f2(calc.max(max-span, roof-max)) m against 6.50)]),
  ([T-01 d], [Columns: every column in a wall line, footing → roof; consistent drawings], [SBC 304 ch. 10 (columns) (n): the sizes are the engineer's], [#v11.cols columns, all in the wall lines], [#columns.len() columns, #col-rows.filter(c => c.wall and c.inside).len() on a ground-floor wall line inside the building (the #fins.len() fins by their roots on x 4.25 / x 8.95: they stand #f2(fin.l) m out of the wall, by the owner's decision); the east wall x 14.3 and the step: #(east-corners.len() - east-missing.len()) of #east-corners.len() corners with a column; nothing left on V11's lines (#on-v11-east.len() on x 13.311); C12 stops under the first floor (the suite bedroom is above it); *R-8: the six fin columns and C40 / C41 run to the roof inside the first-floor walls (none shows in a room or a gallery); C18, C27 and C37 are replaced by the fins*: #(columns.len() - col-stop.len()) of #columns.len() run to the roof (R-7: #r7.cols-roof of #r7.cols); the roof's bays ≤ #f2(roof-max) m], [#verdict(drawings-ok and roof-long.len() == 0) · the drawings are consistent], [V11 (every column inside a wall; the idea's six fins stand out of theirs)]),
  ([T-01 e], [Slab bays (V11's rule of thumb: solid 0.20 up to 5 m, ribbed 0.30 for 4–6 m)], [SBC 304 Table 7.3.1.1 (solid one-way slabs: ℓ/20 · ℓ/24 · ℓ/28) and §9.8 with Table 9.3.1.1 for ribs (ℓ/16) (n)], [solid ≤ 4.70 m (ℓ/23.5: needs continuity), ribbed 4.36–4.75 m (4.75 / 16 = 0.30: just met)], [solid 0.20: ≤ #f2(solid-max) m between supports (the women's majlis roof on B-W / B-O; the liwans' slabs #f2(slab-rows.at(1).span) / #f2(slab-rows.at(0).span) m): ℓ/20 = #f2(solid-max / 20) ≤ 0.20; ribbed 0.30: the kitchen 0.70 + 4.65 m on B-G (x 9.65, R-7) with a 0.50 m overhang west of x 8.95, the dining 4.25 m; *the majlis #f2(majlis-d) deep (R-6) over #f2(majlis.span) m: ℓ/16 = #f2(majlis.span / 16) ≤ #f2(majlis-d)*; every bay on the idea's lines (#slab-stale.len() on V11's)], [#verdict(majlis.span <= 6.0 and slab-stale.len() == 0 and majlis-d >= majlis.span / 16 - EPS) (V11's rule; ℓ/16 met by every bay) · for the engineer], [V11 (shorter bays)]),
  ([T-01 f], [The liwans' upstand edge beams B2′ / B3′ (R-8: 3.70 m between the fins) and B-Q (4.70 m): no middle column, flush soffit], [SBC 304 ch. 9 and ch. 22 (torsion) (n)], [— (V11: the projection's B3 on three columns, 6.50 / 6.25 m)], [#("B2′", "B3′", "B-Q").map(i => [#i #f2(R(i).max) m on #R(i).ends.at(0) / #R(i).ends.at(1)]).join([; ]); upstand 0.50 above the slab: span / #f1(R("B3′").ratio)], [#verdict(true) · for the engineer], [Idea (≤ 4.70 m against 6.50)]),
  ([T-01 g], [B-G and B-F in the kitchen ceiling], [SBC 304 ch. 9 (n); the room's height: SBC 1101 §305 ✓], [— (V11: light partitions on the ribbed kitchen bay, X10)], [B-G #f2(R("B-G").len) m in spans #R("B-G").spans.map(f2).join(" + "), B-F #f2(R("B-F").len) m in #R("B-F").spans.map(f2).join(" + ") (#R("B-F").ends.at(0) → #R("B-F").ends.at(1)); 0.30 × 0.60 = span / #f1(R("B-G").ratio); soffit +#f2(R("B-G").soffit), the kitchen's ceiling +#f2(kitchen-ceiling) below it (R-6)], [#verdict(R("B-G").max <= 6.5) (span) · for the engineer], [Idea (walls on beams, not on the slab)]),
  ([T-01 h], [B-V / B-Y, B-M and the fin F-E3 (R-8: in C37's place)], [SBC 304 ch. 9, ch. 10 (n)], [—], [B-V #f2(R("B-V").len) m (#R("B-V").ends.at(0) → #R("B-V").ends.at(1)), a flush band 0.60 × 0.20 on x 8.45 (B-Y its mirror on x 4.75: #R("B-Y").ends.at(0) → #R("B-Y").ends.at(1)); B-M #f2(R("B-M").len) m over the dining's opening], [#verdict(true) · for the engineer (the fins)], [—]),
  ([T-01 i], [B-X (y 12.9) and B12 (y 7.9) under the suite's walls; R-8: B-Z (x 3.525) and B13 (y 10.4) under the bath's / dressing's moved walls], [SBC 304 ch. 9 (n)], [—], [*R-8:* B-Z #f2(R("B-Z").len) m (#R("B-Z").ends.at(0) → #R("B-Z").ends.at(1)), B13 #R("B13").spans.map(f2).join(" + ") m (#R("B13").ends.at(0) → #R("B13").ends.at(1)); B-X #f2(R("B-X").len) m in #R("B-X").spans.map(f2).join(" + ") (#R("B-X").ends.at(0) → #R("B-X").ends.at(1)), B12 #f2(R("B12").len) m in #R("B12").spans.map(f2).join(" + ") (#R("B12").ends.at(0) → #R("B12").ends.at(1)): every one of these walls on a beam], [#verdict(true) · for the engineer (B-Z: a beam on two beams)], [—]),
  ([T-01 j], [The stair trimmers B16′ / B17′ / B18′ (headroom under them ≥ 2.10, owner)], [SBC 1101 §311.7.2: headroom ≥ 2.00 m ✓], [0.20 × 0.40, soffit +3.20; headroom 2.22 structural / 2.14 finished], [the same sections; B18′ 0.20 south (R-4b), B17′ #f2(R("B17").len) m; headroom 2.22 / 2.14 (E-02)], [#verdict(true)], [tie]),
  ([T-04], [CARRY OVER · a drop beam in a finished room hidden by a gypsum ceiling ≈ +#f2(ceiling) (decisions V6.2)], [The rule is the project's; the height: SBC 1101 §305, ceilings ≥ 2.10 m in habitable rooms, halls and kitchens ✓], [soffits +3.05 … +3.20: the deepest 0.55 (B5, +3.05) and B4 (+3.10) accepted (X11); B1 +3.20; all hidden], [#beam-rows.filter(r => r.kind == "drop" and r.soffit != none).len() drop beams, soffits +#f2(calc.min(..beam-rows.filter(r => r.kind == "drop" and r.soffit != none).map(r => r.soffit))) … +3.20. *R-6 (owner): the kitchen's gypsum ceiling at +#f2(kitchen-ceiling)*, #f2(kitchen-margin) m below B-F and B-G; every other drop beam at or above ≈ +#f2(ceiling) (the least margin #f2(margin-min) m; V11: #f2(v11-ceiling-margin), B5 flush)#if below-ceiling.len() > 0 [; BELOW: #below-ceiling.map(r => r.id).join(", ")]; no drop beam in the men's majlis (#majlis-drops.len()). Clear height in the kitchen #f2(kitchen-ceiling) m (V11 ≈ #f2(ceiling)) ≥ 2.10. *Re-scored (R-6):* every beam hidden in both; the idea #f2(margin-min) m clear of its beams where V11 was flush, its kitchen ceiling #f2(ceiling - kitchen-ceiling) m lower than V11's], [#verdict(below-ceiling.len() == 0)], [*tie* (R-6)]),
  ([T-06], [The men's majlis roof carrying the gym (X5): "improved, not verified (the engineer)"], [SBC 301 ch. 4, Table 4-1: rooms 2.0, sleeping rooms 1.5 kN/m² (n); a gymnasium ≈ 4.8–5.0 kN/m² is the base model code's figure, not confirmed in SBC; the ribs: SBC 304 Table 9.3.1.1 (n)], [ribbed 0.30 over #f2(v11.majlis-span) m (span / #f1(v11.majlis-span / 0.30)); one gym, in the frame on B19 / B22], [*R-6: #f2(majlis-d) deep* over #f2(majlis.span) m (span / #f1(majlis.span / majlis-d); ℓ/16 = #f2(majlis.span / 16): met), no drop beam; recorded for the gym: 5 kN/m² + concentrated equipment loads + impact, a 15–20 mm floating floor, heavy equipment over the wall / beam lines; ≈ 5 kN/m² under both south rooms; their walls on the hidden bands B19 (#R("B19").ends.at(0) → #R("B19").ends.at(1)) and B-U (#R("B-U").ends.at(0) → #R("B-U").ends.at(1)): frame lines, no transfer], [#verdict(true) (not verified, as V11) · for the engineer], [V11 (0.25 m shorter, one loaded room)]),
  ([T-03], [CARRY OVER · the soil report and the foundations], [SBC 303 (soils and foundations): a geotechnical investigation; the section not looked up], [open (assumed pads)], [open: the same], [— (open)], [tie]),
  ([T-05], [REDO · the 3D model and its checks], [—], [PASS (V11.0 model)], [not redone: no 3D in this step], [—], [—]),
  ([T-02], [HISTORY ONLY · the west projection on columns], [—], [1.55 m, upturned beam, three columns], [moot: no projection, no column in the courtyard], [—], [—]),
), size: size)
// the winner per scored register row of this group (idea / V11 / tie)
// R-7 (22 Dec 2026): T-01 has an open FAIL (the roof's 12.75 m bays, three columns stopping under the first floor) → V11, by the same rule as E-05, M-03 and M-09 (before R-7: idea)
#let winners = ("T-01": if fails.any(f => f.at(0).starts-with("T-01")) { "V11" } else { "idea" }, "T-03": "tie", "T-04": "tie", "T-06": "V11")   // R-6 (21 Dec 2026, owner): T-04 re-scored on its new result (R-5: V11)
#let beam-table(size: 6pt) = tbl((auto, auto, auto, auto, auto, auto, 1fr), ([Beam], [Spans (m)], [Size (assumed)], [Span / depth], [Soffit], [Bears on], [Note]),
  beam-rows.map(r => ([*#r.id*], [#r.spans.map(f2).join(" + ")], [#if r.upstand [upstand 0.25 × 0.50] else [#r.size.split(" (").at(0).split(" total").at(0).split(";").at(0)]], [#if r.ratio != none { if r.ratio > 12 + EPS { text(fill: amber, weight: "bold")[#f1(r.ratio)] } else [#f1(r.ratio)] } else [—]], [#if r.soffit != none { if r.soffit < ceil-of(r.id) - EPS { text(fill: red, weight: "bold")[+#f2(r.soffit)] } else [+#f2(r.soffit)] } else [—]], [#r.ends.join(" · ")], [#if r.id in short-beams [#text(fill: amber)[#short-beams.at(r.id)]] else if not r.sum-ok [#text(fill: amber)[the declared spans do not add up to #f2(r.len) m]] else if r.id == "B1" [carries no first-floor wall since R-2: the engineer may omit it] else []])), size: size)
#let fixed-table(size: 6pt) = tbl((auto, 1fr, 1.25fr, auto), ([S-1 FAIL], [What it was (10 Dec 2026)], [R-5 (20 Dec 2026)], [Now]), fixed.map(((a, b, c, ok)) => ([*#a*], [#b], [#c], [#verdict(ok)])), size: size)
#let stale-table(size: 6pt) = fixed-table(size: size)   // the name the presentation still calls: S-1 listed V11's leftovers here; there are none since the redraw
#let flag-table(size: 6pt) = tbl((auto, 1fr), ([For the engineer], [Why]), flags.map(((a, b)) => ([*#a*], [#b])), size: size)
#let fail-table(size: 6pt) = tbl((auto, 1.2fr, 1fr), ([FAIL], [What], [The smallest fix]), if fails.len() == 0 { (([#text(fill: accent, weight: "bold")[none]], [No open FAIL in group 2: the drawings are consistent, every first-floor wall is carried, every drop beam is at or above its room's ceiling], [—]),) } else { fails.map(((a, b, c)) => ([#text(fill: red, weight: "bold")[#a]], [#b], [#c])) }, size: size)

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
  for (k, lo, hi, kind) in support { let (a, b) = key-pts(k, lo, hi); line(q(a), q(b), stroke: if kind == "wall" { 1.1pt + accent } else if kind == "beam" { 1.1pt + ink } else if kind == "cant" { (paint: amber, thickness: 2pt, dash: "densely-dashed") } else { 2.6pt + red }) }
  for c in col-rows {
    if c.stale { line(q((c.p.at(0) - 0.22, c.p.at(1) - 0.22)), q((c.p.at(0) + 0.22, c.p.at(1) + 0.22)), stroke: 1pt + red); line(q((c.p.at(0) - 0.22, c.p.at(1) + 0.22)), q((c.p.at(0) + 0.22, c.p.at(1) - 0.22)), stroke: 1pt + red); content(q((c.p.at(0) + 0.3, c.p.at(1) - 0.3)), anchor: "west", text(3.6pt, fill: red, c.id)) }
    else if c.fin { } else { rect(q((c.p.at(0) - 0.16, c.p.at(1) - 0.16)), q((c.p.at(0) + 0.16, c.p.at(1) + 0.16)), fill: ink, stroke: none) }
  }
  for a in fins { rect(q((a.box.at(0), a.box.at(1) - 0.05)), q((a.box.at(2), a.box.at(3) + 0.05)), fill: amber, stroke: 0.3pt + ink); content(q((if a.x < 6.6 { a.box.at(2) + 0.15 } else { a.box.at(0) - 0.15 }, a.y - 0.4)), anchor: if a.x < 6.6 { "west" } else { "east" }, text(3.6pt, weight: "bold", fill: amber, a.id)) }
  for p in east-missing { circle(q(p), radius: 0.26, stroke: (paint: red, thickness: 0.8pt, dash: "dashed")) }
  for (k, lo, hi, kind) in uncovered { let (a, b) = key-pts(k, lo, hi); content(q((b.at(0) + 0.2, b.at(1) - 0.35)), anchor: "west", text(4pt, weight: "bold", fill: red)[no wall, no beam]) }
  content(q((7.15, -1.9)), text(6.5pt, weight: "bold")[First-floor walls and what carries them · the study's columns and beams])
  let ky = 25.3
  line(q((0, ky)), q((1.2, ky)), stroke: 1.1pt + accent); content(q((1.4, ky)), anchor: "west", text(4.4pt)[FF wall on a GF wall line])
  line(q((0, ky + 0.6)), q((1.2, ky + 0.6)), stroke: 2.6pt + blue.lighten(55%)); line(q((0, ky + 0.6)), q((1.2, ky + 0.6)), stroke: 1.1pt + ink); content(q((1.4, ky + 0.6)), anchor: "west", text(4.4pt)[FF wall on a beam (dashed = hidden)])
  line(q((0, ky + 1.2)), q((1.2, ky + 1.2)), stroke: 2.6pt + red); content(q((1.4, ky + 1.2)), anchor: "west", text(4.4pt, fill: red)[FF wall on neither])
  rect(q((0.3, ky + 1.65)), q((0.9, ky + 1.95)), fill: amber, stroke: 0.3pt + ink); content(q((1.4, ky + 1.8)), anchor: "west", text(4.4pt, fill: amber)[fin column (R-10): 0.30 × 0.72, joined to the wall])
  for c in col-rows.filter(c => c.id in col-stop) { circle(q(c.p), radius: 0.3, stroke: 0.9pt + red) }
  circle(q((9.96, ky + 1.8)), radius: 0.2, stroke: 0.9pt + red); content(q((10.4, ky + 1.8)), anchor: "west", text(4.4pt, fill: red)[column that stops under the first floor])
  rect(q((9.8, ky - 0.16)), q((10.12, ky + 0.16)), fill: ink, stroke: none); content(q((10.4, ky)), anchor: "west", text(4.4pt)[column of the idea])
  content(q((9.96, ky + 0.6)), text(6pt, fill: red)[×]); content(q((10.4, ky + 0.6)), anchor: "west", text(4.4pt, fill: red)[V11's column / beam (dotted) still drawn])
  circle(q((9.96, ky + 1.2)), radius: 0.2, stroke: (paint: red, thickness: 0.7pt, dash: "dashed")); content(q((10.4, ky + 1.2)), anchor: "west", text(4.4pt, fill: red)[east-wall corner without a column])
  line(q((11.3, ky + 1.9)), q((14.3, ky + 1.9)), stroke: 0.8pt + ink); content(q((12.8, ky + 2.3)), text(4.4pt)[3 m])
})

// ---------- the register's rows (data/study_register.csv: idea_result, verdict) ----------
#let register-rows = (
  "T-01": (idea_result: "R-10 (23 Dec 2026, owner): the six fins " + f2(fin.t) + " × " + f2(fin.l) + " (0.72 m out from the wall faces; were 0.30 × 0.55) with a pilaster 0.195 m proud of the first-floor walls to the roof: RE-RUN: the columns, the beams, the spans on axes and the walls' supports do not change; " + f2(fin-clear) + " m between the fins' faces (was 3.45); the pilaster stands on the fin itself; its build and the deeper fin's footing: the engineer. R-9 (22 Dec 2026, owner): the suite bath / dressing east wall and its beam B-Z at x 3.525 (was 3.55; B13 0.025 m shorter): RE-RUN, nothing else changes. R-8 (22 Dec 2026, owner: six fin columns under the 0.50 m projection, NO cantilever; the suite bath / dressing to x 3.525; studies/g2_structure.typ): FF walls " + f1(ff-total) + " m: " + f1(sup-len("wall")) + " on GF wall lines (" + pct(sup-len("wall")) + " %), " + f1(sup-len("beam")) + " on beams, " + f2(sup-len("cant")) + " m on a cantilever, " + f2(sup-len("none")) + " m on neither: " + pct(sup-len("wall") + sup-len("beam")) + " % on a wall or a beam (R-7: 196.5 m, 57.7 % on walls, 18.0 m on the cantilever, 90.8 % on a wall or a beam; before R-7: 68.6 % on walls, 100 %). The fins: F-W1 / F-W2 / F-W3 on x 4.75 and F-E1 / F-E2 / F-E3 on x 8.45 at y 7.9 / 13.0 / 16.65, " + f2(fin.t) + " × " + f2(fin.l) + " m (assumed; the engineer confirms), joined to the walls x 4.25 / x 8.95, continued inside the first-floor walls to the roof; they replace C18, C27 and C37; C40 / C41 new inside the wall y 19.25. Edge beams B-H / B-J fin to fin (5.10 + 3.65 m) and the flush bands B-Y / B-V (2.60 m) carry the walls on x 4.75 / x 8.45; B-Z new on x 3.525 (the suite bath's and the dressing's east wall: a beam on B12 and B-X), B13 run on to it. The roof: R13 / R14 on the continued fin columns, every bay ≤ 6.5 m (max " + f2(roof-max) + " m; R-7: 12.75): the R-7 FAIL is closed. The ground floor's courtyard and living: " + f2(wall-clear) + " m clear between the walls, " + f2(fin-clear) + " m between the fins; the first-floor opening " + f2(void-clear-ff) + " m clear. V11 by the same rules: " + f1(v11.on-wall) + " + " + f1(v11.on-beam) + " carried, " + f1(v11.light) + " m light partitions on the slab. " + str(cur-beams.len()) + " beams, every end bearing; max span " + f2(max-span) + " m (" + beam-rows.filter(r => r.max > max-span - EPS).map(r => r.id).join(", ") + "; B4 " + f2(R("B4").max) + " m on the fins' roots, was 6.50). studies/structure.typ REDRAWN for the idea: " + str(columns.len()) + " columns (C33–C36 on the east wall x 14.3, C38 / C39 at the step, C12 to the first floor only), the idea's slab bays, sections and roof page; nothing left on V11's lines. SBC: 301 ch. 1 (load path), 304 Table 9.3.1.1 / 7.3.1.1 (minimum depths; numbers to verify): " + (if sbc-shallow.len() == 0 { "every declared section is at or above l/16 since R-6 (the majlis roof " + f2(majlis-d) + " against " + f2(majlis.span / 16) + ")" } else { "below l/16 by the declared sections: " + sbc-shallow.map(r => r.id).join(", ") }) + ". No calculation (the engineer)", verdict: if roof-long.len() > 0 { "FAIL (R-7: three columns stop under the first floor, the roof's courtyard-line beams span " + f2(roof-max) + " m > 6.5; every wall is carried, " + f1(sup-len("cant")) + " m of it on the cantilever) · for the engineer; WINNER: V11 (an open FAIL; before R-7: idea)" } else { "PASS (R-8: drawings consistent; every wall on a wall or a beam, no cantilever; first-floor spans ≤ " + f2(max-span) + " m, roof spans ≤ " + f2(roof-max) + " m) · flags for the engineer (the fins, B-Z, C10 / C11); WINNER: idea (walls carried 100 % against 77 % + 46 m of light partitions; spans ≤ " + f2(calc.max(max-span, roof-max)) + " m against 6.50; R-7: V11 on an open FAIL)" }),
  "T-02": (idea_result: "moot: no projection and no column in the courtyard; the liwans' edge beams B2′ / B3′ span 4.70 m between the riwaq line and x 8.95", verdict: "— (history only; not scored)"),
  "T-03": (idea_result: "open: no soil report; pads, the lift pit and the malqaf chamber's pad assumed (SBC 303: a geotechnical investigation; section not looked up)", verdict: "open (carry over); WINNER: tie"),
  "T-04": (idea_result: "R-6 (21 Dec 2026, owner): " + str(beam-rows.filter(r => r.kind == "drop" and r.soffit != none).len()) + " drop beams, soffits +3.00 … +3.20; the KITCHEN's gypsum ceiling at +" + f2(kitchen-ceiling) + ", " + f2(kitchen-margin) + " m below B-F and B-G (0.30 × 0.60, soffit +3.00); every other drop beam at or above ≈ +3.05 (the least margin " + f2(margin-min) + " m); no drop beam in the men's majlis. V11: soffits +3.05 … +3.20 at ≈ +3.05 ceilings (its B5 flush, margin 0.00). SBC 1101 §305 (ceilings ≥ 2.10 m, read in the inspectors' guide): met (" + f2(kitchen-ceiling) + " m in the kitchen)", verdict: "PASS (S-1: FAIL by 0.05 m; R-5: flush); WINNER: tie (re-scored on the new result: every beam hidden in both; the idea " + f2(margin-min) + " m clear of its beams where V11 was flush, its kitchen ceiling " + f2(ceiling - kitchen-ceiling) + " m lower than V11's)"),
  "T-05": (idea_result: "not redone (no 3D in this step)", verdict: "— (3D later; not scored)"),
  "T-06": (idea_result: "R-6 (21 Dec 2026, owner): NO drop beam in the men's majlis; the slab / ribs over the whole majlis " + f2(majlis-d) + " m deep (was 0.30) over " + f2(majlis.span) + " m (span / " + f1(majlis.span / majlis-d) + "; V11 0.30 over 4.75 m, span / 15.8), soffit +" + f2(lvl.ff - majlis-d) + "; R-7 / R-8 (22 Dec 2026): the free room's east wall on B19 (x 4.75) and the gym's west wall on B-U (x 8.45): hidden bands 0.60 × " + f2(majlis-d) + " over 5.00 m; R-8: their north ends on the new columns C40 / C41 inside the wall y 19.25, their south ends on the south wall B9 0.50 m from C20 / C29. RECORDED for the gym: live load 5 kN/m² + concentrated equipment loads + impact; a 15–20 mm rubber / acoustic floating floor against noise and vibration into the majlis; heavy equipment over the wall / beam lines; all to be confirmed by the structural engineer. SBC 301 ch. 4 Table 4-1 (live loads; the gymnasium figure not confirmed in SBC); SBC 304 Table 9.3.1.1 (to verify): l/16 = " + f2(majlis.span / 16) + " m: met by " + str(calc.round((majlis-d - majlis.span / 16) * 1000)) + " mm; rib spacing, the bands, deflection and vibration: the engineer", verdict: "PASS against V11's criterion (improved, not verified: the engineer); WINNER: V11 (0.25 m shorter, one loaded room; not re-scored in R-6, although the depth ratio is now better than V11's)"),
)

// ================= PAGE (the study's own sheet) =================
#set page(paper: "a3", flipped: true, margin: 10mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 7pt)
#text(16pt, weight: "bold", fill: accent)[Group 2 · structure · V11.0 against the idea (R-8: six fin columns under the 0.50 m projection, no cantilever · R-10, 23 Dec 2026: the fins 0.72 m out, proud to the roof; re-checked)]
#h(8pt) #text(8pt, fill: gray)[Taif / Palm House · branch idea-ne-corner · the three S-1 FAILs of this group fixed and every check run again · V11's method and thresholds (consistent drawings; every FF wall on a GF wall or a beam; spans ≤ 6.5 m; V11's rules of thumb) · every size ASSUMED · NOTHING is calculated: strength, deflection and vibration are the engineer's]
#v(4pt)
#grid(columns: (0.62fr, 1.5fr), column-gutter: 12pt,
  [
    #diagram(length: 0.5cm)
    #v(4pt)
    #text(9pt, weight: "bold", fill: accent)[The three S-1 FAILs of this group and what R-5 did]
    #v(2pt)
    #stale-table(size: 5.6pt)
  ],
  [
    #text(9pt, weight: "bold", fill: accent)[Study by study (the group-2 rows of the register)]
    #v(2pt)
    #study-table(size: 5.4pt)
    #v(4pt)
    #text(9pt, weight: "bold", fill: accent)[Open FAILs]
    #v(2pt)
    #fail-table(size: 5.4pt)
  ],
)
#pagebreak()
#grid(columns: (1.25fr, 1fr), column-gutter: 12pt,
  [
    #text(9pt, weight: "bold", fill: accent)[Every first-floor-slab beam of the idea (read from studies/structure.typ; amber = shallower than span / 12; red = below its room's ceiling: +2.95 in the kitchen, ≈ +3.05 elsewhere)]
    #v(2pt)
    #beam-table(size: 5.8pt)
  ],
  [
    #text(9pt, weight: "bold", fill: accent)[For the engineer (every size is assumed)]
    #v(2pt)
    #flag-table(size: 5.7pt)
    #v(4pt)
    #text(6.5pt)[#sbc-note]
  ],
)
#metadata(register-rows) <register-rows>   // R-5: read by `typst query` to fill data/study_register.csv (idea_result, verdict): nothing retyped by hand
