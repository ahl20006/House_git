// register.typ · Taif / Palm House · V11-idea · STAGE 0 (3 Dec 2026, branch idea-ne-corner): the STUDY REGISTER (compile THIS file; presentation.typ imports the tables)
// NO design change. The inventory of every study, check, verification, validation and A / B comparison V11 went through, read from git (branches work and archive, git show),
// with the same criteria and thresholds, and what each one needs for the idea design: REDO (depends on the layout: redo with the same criteria) · RE-COMPARE (an A / B choice
// whose conditions the idea changes: run the comparison again) · CARRY OVER (independent of the layout: V11's result stands) · HISTORY ONLY (its decision is built into the site
// or the design). Groups: 1 site & setback · 2 structure · 3 stair / lift / escape · 4 services · 5 environment · 6 rooms · 7 roof. 3D items are marked "excluded for now".
// Data: data/study_register.csv (one row per study) and data/space_opportunities.csv (every way the record shows to gain area WITHOUT a projection).
#let all-rows = csv("/data/study_register.csv", row-type: dictionary)
#let scores = all-rows.filter(r => r.type == "SCORE")   // R-5 (20 Dec 2026): the score rows (groups 2–3 against V11) are records, not studies: left out of every count
#let rows = all-rows.filter(r => r.type != "SCORE")
#let opps = csv("/data/space_opportunities.csv", row-type: dictionary).sorted(key: r => -float(r.gain_m2))
#let groups = ("1": "Site & setback", "2": "Structure", "3": "Stair / lift / escape", "4": "Services", "5": "Environment", "6": "Rooms", "7": "Roof")
#let statuses = ("REDO", "RE-COMPARE", "CARRY OVER", "HISTORY ONLY")
#let count(g, s) = rows.filter(r => r.group == g and r.status == s).len()
#let n-status(s) = rows.filter(r => r.status == s).len()
#let n-type(t) = rows.filter(r => r.type == t).len()
#let n-3d = rows.filter(r => r.note.contains("excluded for now")).len()
#let accent = rgb("#2f6b4f")
#let col-of(s) = if s == "REDO" { rgb("#b5452f") } else if s == "RE-COMPARE" { rgb("#c25b00") } else if s == "CARRY OVER" { rgb("#2f7a3f") } else { rgb("#6b7280") }
#let st(s) = text(weight: "bold", fill: col-of(s), s)
#let r1(v) = str(calc.round(v, digits: 1))

// ---------- the three tables (size = the text size; the presentation passes its own) ----------
#let counts-table(size: 7.5pt) = table(columns: (1.6fr,) + (auto,) * 5, inset: 3pt, stroke: 0.4pt + luma(170), align: (x, y) => if x == 0 { left } else { center },
  fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f1efe8") },
  ..([Group], ..statuses.map(s => [#s]), [Total]).map(c => text(size + 0.3pt, weight: "bold", fill: accent, c)),
  ..groups.pairs().map(((g, n)) => ([#text(size)[*#g* · #n]], ..statuses.map(s => text(size, fill: col-of(s))[#count(g, s)]), [#text(size)[*#rows.filter(r => r.group == g).len()*]])).flatten(),
  ..([#text(size)[*All groups*]], ..statuses.map(s => text(size, weight: "bold", fill: col-of(s))[#n-status(s)]), [#text(size)[*#rows.len()*]]))

#let register-table(size: 5.3pt) = table(columns: (auto, 1.25fr, 1.5fr, 1.3fr, 1.15fr, auto, auto), inset: 2pt, stroke: 0.3pt + luma(185),
  fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f3f1ea") },
  ..([Id], [Study / check · source], [What it checks], [Pass criterion / threshold], [V11's result], [Type], [Status]).map(c => text(size + 0.4pt, weight: "bold", fill: accent, c)),
  ..rows.map(r => ([#text(size, weight: "bold")[#r.id]], [#text(size)[*#r.name*\ #text(fill: luma(100))[#r.source]]], [#text(size)[#r.checks]], [#text(size)[#r.criterion]], [#text(size)[#r.v11_result]], [#text(size)[#r.type]], [#text(size, weight: "bold", fill: col-of(r.status))[#r.status]#if r.note != "" [#text(size - 0.3pt, fill: luma(90))[\ #r.note]]])).flatten())

// the compact register for the presentation's single sheet: id · name + source · criterion → V11's result · status (the notes stay in the CSV and on this study's own pages)
#let register-compact(size: 4.4pt) = table(columns: (auto, 1.35fr, 1.6fr, auto), inset: 1.6pt, stroke: 0.25pt + luma(190),
  fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f3f1ea") },
  ..([Id], [Study / check · source], [Criterion → V11's result], [Status]).map(c => text(size + 0.4pt, weight: "bold", fill: accent, c)),
  ..rows.map(r => ([#text(size, weight: "bold")[#r.id]], [#text(size)[*#r.name* · #text(fill: luma(100))[#r.source]]], [#text(size)[#r.criterion → *#r.v11_result*]], [#text(size, weight: "bold", fill: col-of(r.status))[#r.status.split(" ").first()]])).flatten())

#let opps-table(size: 6pt) = table(columns: (auto, 1.9fr, auto, 1.5fr, 1.1fr, auto), inset: 2.4pt, stroke: 0.3pt + luma(185),
  fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f3f1ea") },
  ..([Id], [Opportunity (no projection, no cantilever)], [Gain m²], [Limit], [What decides it], [Status]).map(c => text(size + 0.4pt, weight: "bold", fill: accent, c)),
  ..opps.map(r => ([#text(size, weight: "bold")[#r.id]], [#text(size)[*#r.opportunity*\ #text(fill: luma(100))[#r.where · #r.gain_note]]], [#text(size, weight: "bold")[#r1(float(r.gain_m2))]], [#text(size)[#r.limit]], [#text(size)[#r.decided_by]], [#text(size, fill: if r.status == "to read" { rgb("#b5452f") } else if r.status == "to study" or r.status == "to decide" { rgb("#c25b00") } else { luma(90) })[#r.status]])).flatten())

// ================= PAGE (the study's own sheet) =================
#set page(paper: "a3", flipped: true, margin: 10mm, fill: rgb("#fbfaf6"))
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 7pt)
#text(16pt, weight: "bold", fill: accent)[Study register · Stage 0 · V11-idea (3 Dec 2026)]
#h(8pt) #text(8pt, fill: gray)[Taif / Palm House · branch idea-ne-corner · NO design change · every study, check, verification, validation and A / B comparison of V11 (branches work and archive), with the same criteria and thresholds, and what the idea design needs: #rows.len() rows · #n-type("CHECK") checks, #n-type("STUDY") studies, #n-type("A-B COMPARISON") A / B comparisons · #n-3d 3D items excluded for now]
#v(4pt)
#grid(columns: (1fr, 1.6fr), column-gutter: 12pt,
  [
    #text(10pt, weight: "bold", fill: accent)[Counts per group and status]
    #v(2pt)
    #counts-table(size: 7.5pt)
    #for s in scores [#v(3pt) #text(7pt)[*#s.id · #s.name:* #s.idea_result. #s.verdict.]]
    #v(4pt)
    #text(7pt)[*REDO* depends on the layout: redo with the same criteria · *RE-COMPARE* an A / B choice whose conditions the idea changes · *CARRY OVER* independent of the layout (a material, a principle, a rule): V11's result stands · *HISTORY ONLY* its decision is already built into the site or the design (the site option, the shift south, the step).]
  ],
  [
    #text(10pt, weight: "bold", fill: accent)[Space without projection · the opportunities ranked by gain]
    #v(2pt)
    #opps-table(size: 6pt)
  ],
)
#v(6pt)
#text(10pt, weight: "bold", fill: accent)[The full register]
#v(2pt)
#register-table(size: 5.3pt)
