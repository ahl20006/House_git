// final_comparison.typ · Taif / Palm House · THE IDEA AGAINST V11 · FINAL COMPARISON, groups 1–7 (S-3, 23 Dec 2026, branch idea-ne-corner, on the tag idea-frozen-6) · STUDY only.
// Compiled to output/idea_vs_v11_final.pdf. EVERYTHING in the tables is READ from data/study_register.csv: the winner of a row is the word after "WINNER:" in its verdict
// (idea / V11 / tie); a row without it is not scored (history only, 3D later, the owner's decisions, idea-only checks). One point per scored row to the better design by V11's
// own criterion; a tie where the result is the same or still open. TYPED here: the smallest fix of every row V11 wins (asserted: none missing), the open items, the verdict's words.
#let all-rows = csv("/data/study_register.csv", row-type: dictionary)
#let rows = all-rows.filter(r => r.type != "SCORE")
#let groups = ("1": "Site & setback", "2": "Structure", "3": "Stair / lift / escape", "4": "Services", "5": "Environment", "6": "Rooms", "7": "Roof")
#let accent = rgb("#2f6b4f"); #let red = rgb("#b5452f"); #let amber = rgb("#c25b00"); #let blue = rgb("#1f4e79")
#let winner-of(r) = { let m = r.verdict.match(regex("WINNER: (idea|V11|tie)")); if m == none { none } else { m.captures.at(0) } }
#let why-of(r) = { let m = r.verdict.match(regex("WINNER: (?:idea|V11|tie)\s*\(([^)]*)\)")); if m == none { "" } else { m.captures.at(0) } }
#let head-of(r) = { let v = r.verdict.split("; WINNER:").at(0).split(" · WINNER:").at(0); if v.len() > 230 { v.codepoints().slice(0, 228).join() + "…" } else { v } }
#let scored = rows.filter(r => winner-of(r) != none)
#let n-of(g, w) = scored.filter(r => r.group == g and winner-of(r) == w).len()
#let tot(w) = scored.filter(r => winner-of(r) == w).len()
#let fail-rows = rows.filter(r => r.verdict.starts-with("FAIL") and not r.id.starts-with("N3A"))
#let wcol(w) = if w == "idea" { accent } else if w == "V11" { red } else if w == "tie" { luma(90) } else { luma(150) }
#let wtxt(w) = text(weight: "bold", fill: wcol(w), if w == none [—] else [#w])
#let tbl(cols, head, body, size: 6.2pt) = table(columns: cols, inset: 2.4pt, stroke: 0.3pt + luma(180), fill: (_, y) => if y == 0 { rgb("#e4eedf") } else if calc.even(y) { rgb("#f3f1ea") },
  ..head.map(c => text(size + 0.3pt, weight: "bold", fill: accent, c)), ..body.map(r => r.map(c => text(size, c))).flatten())
#let H(body) = text(10pt, weight: "bold", fill: accent, body)

// ---------- TYPED: the smallest fix for the idea, for every row V11 wins ----------
#let fix = (
  "S-04": [DONE in R-13 (28 Dec 2026, owner): the outdoor counter and the grill are removed from the design (they can be added later); the site plan passes its 17 checks.],
  "S-12": [None needed: the palms stay 5.0 / 5.8 m from the walls (V11 6.0 / 6.8); it is the price of the east wall on x 14.3.],
  "T-06": [Nothing to build: the engineer verifies the 0.35 m ribbed slab over the 5.0 m majlis under the gym; the row turns to a tie when it is verified.],
  "E-03": [Record "the kids' room is never a bedroom" as an owner's decision (it has no outside wall); or give it an opening casement onto the north gallery's courtyard window line.],
  "E-05": [Nothing to build: the eight recorded owner exceptions (0.70 bath doors and the like) stand against V11's two; widen a door only where the owner withdraws an exception.],
  "E-06": [The galleries are 1.00 m clear (V11 1.405): record 1.00 m as the owner's exception to R-07 (1.20), or move the gallery walls 0.20 m (a design change).],
  "M-02": [None needed (both pass): a 0.1 m taller outlet would bring the air speed further under 2.5 m/s.],
  "M-03": [Accept the dry equipment room (the owner's N-3a decision, the cooler at the roof head) and adopt the roof study's head, cooler and vent positions: the three CHECKs close.],
  "M-08": [Draw the access panels of the two inside stacks (one per floor per stack): a drawing.],
  "L-01": [Define the upper glazing of the living's north wall (y 13.0, +3.60 … +6.75) and the blank courtyard wall's windows: the idea has no clerestory, its light is the courtyard's.],
  "L-03": [Re-plan the courtyard's layout on the 4.70 × 7.90 floor (seating, the olive, the trough, drains, light and power) and re-run the 22 checks.],
  "R-04": [None needed to pass (6.51 m² for ≥ 6.5, 2.10 m for ≥ 2.10: nothing to spare). For a margin: her south wall 0.10 m south (y 9.3 → 9.4, about +0.2 m², the fridge moves with it); the 2.10 m width has no spare.],
  "R-07": [None without a redesign: the idea has no clerestory. The nearest is a high fixed light in the loggia's roof over the folding doors.],
  "R-10": [Draw 1.8 m of tall pantry units on the kitchen's south run and a TV wall with its sofa in the living (two of the weaker requirements); the others follow the fixes of R-11, R-15 and L-03.],
  "R-11": [R-11 (24 Dec 2026, owner): APPLIED: the men's majlis's high south window 4.00 m long and an openable roof light over the kids' room: every habitable room meets 8 % / 4 %. Still open in this row: the energy code (the envelope, with the facades), as V11.],
  "R-12": [Eight findings where V11's status is better, each with its own fix on the review's sheet (output/review\_idea.pdf). The cheapest are records or drawings: Y-02 / Y-04 the courtyard's layout and its drain; E-08 the kids' room decision; F-09 shading or SHGC ≤ 0.25 for W-F26 / W-F27 in the window schedule. (S-05 is resolved since R-13.)],
  "R-13": [DONE in R-12 (24 Dec 2026, owner): the 24 changed rows of data/decisions.csv are marked, each with the step that replaced it and the reason: a record only.],
  "R-14": [DONE in R-13 (28 Dec 2026, owner): with the outdoor counter and the grill removed the check tool reports no problem (29 documents, the DXFs and the 3D model).],
  "R-15": [A lockable 0.90 m door in the kitchen's east wall south of the hob (x 14.3, about y 14.0–14.9, in place of the east window).],
)
#let v11-rows = scored.filter(r => winner-of(r) == "V11")
#let idea-rows = scored.filter(r => winner-of(r) == "idea")
#assert(v11-rows.all(r => r.id in fix), message: "ERROR: a row won by V11 has no smallest fix typed in studies/final_comparison.typ: " + v11-rows.filter(r => r.id not in fix).map(r => r.id).join(", "))

// ---------- TYPED: the open items ----------
#let open-engineer = (
  [the six fin columns (R-10: 0.30 × 0.72, the owner's figure) with their pilasters proud of the first-floor walls to the roof, their footings, and the edge beams fin to fin; the beam B-Z and the columns C10 / C11 at the first floor (T-01)],
  [R-11 (24 Dec 2026, owner): the 48 added columns hidden in the walls (every wall junction, four in the men's majlis's walls, 12 tie columns on beams) and the RC lift core: every size ASSUMED, the 12 pairs closer than 1.0 m (not merged: the engineer may merge), the footings; *R-12 (24 Dec 2026, owner): the eight RC shear walls SW1–SW8 in the south half* (thickness, reinforcement, footings; the balance is a count of wall lengths, not a calculation) and the lateral system as a whole (T-01); the roof light's slab opening and kerb],
  [*R-13's window check:* the orientation of the existing columns (the check takes their long side along the window's wall); C14, which stands in the free room's south window: whether it may stop under the first-floor slab; the 16 windows with a jamb at the face of a column, a fin or a shear wall (no 0.10 m of wall): the jamb detail],
  [the men's majlis roof: the 0.35 m ribbed slab under the gym, 5.0 m (T-06); the frame beam R8 over the south court],
  [the roof: the hatch's trimmers, the tank's and the water heater's loads, two short beams under the malqaf head's south part, the AC pads on the ribbed slab],
  [MEP: the malqaf's fan and cooler (water, drain, power, weight at the head); the roof drains and the overflow scuppers (SBC 701 §1106 / §1108, the rainfall rate for Taif); the vent and extract terminals; the stacks' access panels; the LPG sizing and the kitchen's make-up air; the AC units' number and places],
  [the lift supplier's drawing: 3.40 m headroom, the pit (E-04)],
  [every SBC clause marked "to verify" or (b) in the studies: none is taken as settled],
)
#let open-survey = (
  [the lane wall as built (the 0.62 m offset): the idea passes reading B by 4 mm at the north wall's east end (S-02)],
  [the sight distances to the north boundary and the lane (5.09 m and ≈ 1.5 m assumed from V11's)],
  [the existing buildings, the tanks, the septic and the well: placed from the owner's answers (S-13)],
  [the east manhole's place and levels, the drains' falls to the septic],
)
#let open-owner = (
  [the window heights: all assumed by type in data/windows\_idea.csv],
  [the suite passage's wall onto the courtyard (no window) and the upper part of the living's glass wall (not defined)],
  [a PV zone on the roof: none in the owner's list (V11 reserved 30 m²; 150 m² of the service roof stay free)],
  [the kids' room: a playroom, never a bedroom (the condition of E-03): to record as a decision (its light and air: met by the roof light, R-11)],
  [the 1.00 m galleries as an exception or 1.20 m (E-06)],
  [*R-13's window check: two windows clash with a column and cannot be shifted along their wall under the owner's rule* (the same size, 0.10 m of wall, no split), so they are NOT moved: *W-G15*, the family entrance's side light, on C8 (leave it out, or glaze the door's leaf) and *W-F25*, the free room's south window, on C14 (a window of 2.00 m at most between C7 and C14, or C14 stopped under the first-floor slab if the engineer agrees)],
  [the outdoor counter and the grill: removed in R-13; if they are added later, re-run the site plan's checks (the service door, the maid room's escape casement, 3 m from every opening and from the LPG cabinet)],
)

// ---------- TYPED: the verdict and the five fixes ----------
#let lead = tot("V11") - tot("idea")
#let verdict-en = [*V11 is still ahead on the count: #tot("V11") rows to #tot("idea"), with #tot("tie") ties; the idea has #if fail-rows.len() == 0 [NO open FAIL] else [#fail-rows.len() open FAIL#if fail-rows.len() != 1 [s] (#fail-rows.map(r => r.id).join(", "))].* *R-13 (28 Dec 2026, the owner's decision): the outdoor counter and the grill are removed from the design (they can be added later): the site plan passes (S-04) and the check tool reports no problem (R-14); both rows turn from V11 to a tie. THE DESIGN IS FROZEN AT THIS STATE.* Every window was checked against every column, fin and shear wall: two clash and cannot be shifted along their wall (W-G15 on C8, W-F25 on C14): reported for the owner, not moved. R-11 and R-12 had closed the other FAILs (light and air; the records) and added eight RC shear walls in the south half (the engineer's to confirm). Of the rows V11 wins, most are ones where the idea passes with less spare (the galleries at 1.00 m, the set-out by 4 mm, the maid room at exactly 6.5 m², the air rate 9 % lower) or where a drawing is still missing (the courtyard's layout, the stacks' panels). *Three losses cannot be bought back without redesign:* the clerestory's winter light in the living (R-07, L-01), the kitchen's own outside door (R-15) and the larger maid room (R-04). What the idea buys is real: every first-floor wall on a wall or a beam with no cantilever, no wet room over the kitchen, three children's bedrooms that pass the two-children test (V11: two), a stair with a 0.30 going, and a roof with all its equipment inside one guarded zone. *The idea is workable and has no open FAIL; on the count V11 stays ahead:* with the two fixes still open below the gap would close to about #calc.max(tot("V11") - 4, 0) rows to #tot("idea").]
#let verdict-ar = [ما زال V11 متقدمًا في العدّ: #tot("V11") صفًا مقابل #tot("idea") للفكرة مع #tot("tie") تعادلًا، #if fail-rows.len() == 0 [وليس للفكرة أي بند راسب مفتوح] else [وللفكرة #fail-rows.len() بنود راسبة مفتوحة (#fail-rows.map(r => r.id).join("، "))]. R-13 (قرار المالك، 28 ديسمبر 2026): أُزيل الكاونتر الخارجي والشواية من التصميم (يمكن إضافتهما لاحقًا) فنجح فحص المخطط العام (S-04) وأداة الفحص بلا مشاكل (R-14)، وتحوّل الصفّان إلى تعادل. التصميم مجمَّد عند هذه الحالة. فُحصت كل نافذة مقابل كل عمود وجدار قص: نافذتان تتعارضان ولا يمكن إزاحتهما على جدارهما (W-G15 مع C8 و W-F25 مع C14): أُبلغ عنهما للمالك ولم تُحرَّكا. وكان R-11 و R-12 قد أغلقا البنود الأخرى وأضافا ثمانية جدران قص في النصف الجنوبي (للمهندس). أغلب ما يتقدم فيه V11 بنود تنجح فيها الفكرة بهامش أقل أو ينقصها رسم. ثلاث خسائر لا تُستعاد دون إعادة تصميم: ضوء الشتاء من النافذة العلوية للمعيشة، باب المطبخ الخارجي، وغرفة العاملة الأكبر. وتكسب الفكرة: كل جدران الدور الأول على جدار أو جسر بلا كابولي، لا حمام فوق المطبخ، ثلاث غرف نوم للأولاد تنجح في الاختبار (V11: غرفتان)، ودرج بنائمة 0.30. الفكرة قابلة للتنفيذ وبلا بنود راسبة، ويبقى V11 متقدمًا في العدّ.]
#let top5 = (
  [*DONE in R-13 (28 Dec 2026, owner): the outdoor counter and the grill removed from the design* (they can be added later): the FAIL of S-04 is closed, the check tool passes (R-14), the review's S-05 is resolved and the maid room's escape casement is free.],
  [*DONE in R-11 (24 Dec 2026, owner): light and air for the two rooms that failed* (the majlis's 4.00 m window, the kids' roof light): the FAIL of R-11 is closed.],
  [*DONE in R-12 (24 Dec 2026, owner): the records* (the decisions log marked, the fan 900 m³/h, the DXFs and the 3D model for the idea): the FAILs of R-13 and R-14 are closed.],
  [*Draw what is still missing on the courtyard side and the stacks:* the courtyard's layout with its drain (L-03, the review's Y-02 / Y-04), the stacks' access panels (M-08), and adopt the roof study's head, cooler and vent positions (M-03): three rows can turn to ties.],
  [*A service door in the kitchen's east wall* (0.90 m, south of the hob): R-15 turns to a tie and two of the weaker requirements of R-10 are met.],
)

// ====================================================================================== tables
#let group-table(size: 7.5pt) = tbl((1.6fr, auto, auto, auto, auto, auto), ([Group], [Scored rows], [Idea], [V11], [Tie], [Not scored]),
  groups.pairs().map(((g, n)) => ([*#g* · #n], [#scored.filter(r => r.group == g).len()], text(fill: accent, weight: "bold")[#n-of(g, "idea")], text(fill: red, weight: "bold")[#n-of(g, "V11")], [#n-of(g, "tie")], [#(rows.filter(r => r.group == g).len() - scored.filter(r => r.group == g).len())]))
  + (([*All groups*], [*#scored.len()*], text(fill: accent, weight: "bold")[#tot("idea")], text(fill: red, weight: "bold")[#tot("V11")], [*#tot("tie")*], [#(rows.len() - scored.len())]),), size: size)
#let row-table(gs, size: 5.6pt) = tbl((auto, 1.1fr, 1.2fr, 2.1fr, auto), ([Id], [Study / check], [V11], [The idea: verdict], [Winner]),
  rows.filter(r => r.group in gs).map(r => ([*#r.id*], [#r.name], [#(if r.v11_result.len() > 130 { r.v11_result.codepoints().slice(0, 128).join() + "…" } else { r.v11_result })], [#head-of(r)#if why-of(r) != "" [ · _#why-of(r)_]], wtxt(winner-of(r)))), size: size)
#let v11-table(size: 6.2pt) = tbl((auto, 1.1fr, 1.5fr, 1.7fr), ([Id], [Row], [Why V11 is better], [The smallest fix for the idea (not applied)]),
  v11-rows.map(r => ([*#r.id*], [#r.name], [#(if why-of(r) != "" { why-of(r) } else { head-of(r) })], fix.at(r.id))), size: size)
#let idea-table(size: 6.2pt) = tbl((auto, 1.1fr, 2.4fr), ([Id], [Row], [Why the idea is better]),
  idea-rows.map(r => ([*#r.id*], [#r.name], [#(if why-of(r) != "" { why-of(r) } else { head-of(r) })])), size: size)
#let score-line = "Final comparison, groups 1–7 (S-3, re-run after R-13, 28 Dec 2026, the design frozen): " + str(scored.len()) + " scored rows: idea " + str(tot("idea")) + " · V11 " + str(tot("V11")) + " · tie " + str(tot("tie")) + " (" + groups.keys().map(g => "group " + g + ": " + str(n-of(g, "idea")) + " · " + str(n-of(g, "V11")) + " · " + str(n-of(g, "tie"))).join("; ") + "); open FAILs " + str(fail-rows.len())

// ====================================================================================== THE DOCUMENT
#set page(paper: "a4", flipped: true, margin: 10mm, fill: rgb("#fbfaf6"), footer: context text(6.5pt, fill: gray)[Taif / Palm House · the idea against V11 · final comparison (S-3, re-run after R-13, 28 Dec 2026 · the design frozen) · the S-3 fixes not applied #h(1fr) #counter(page).display() / #counter(page).final().first()])
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 7.4pt)
#set par(leading: 0.52em)
#text(16pt, weight: "bold", fill: accent)[The idea against V11 · final comparison · groups 1–7]
#v(1pt)
#text(8pt, fill: gray)[S-3, 23 Dec 2026, re-run after R-13 (28 Dec 2026, the owner's decisions: no outdoor counter and no grill; every window checked against every column; THE DESIGN FROZEN) · branch idea-ne-corner, idea-frozen-10 = idea-final-1 · read from data/study\_register.csv (#rows.len() rows, #scored.len() scored) · one point per scored row to the better design by V11's own criterion; a tie where the result is the same or still open · every fix below is NOT applied, except where marked DONE]
#v(4pt)
#grid(columns: (1fr, 1.25fr), gutter: 14pt,
  [
    #H[The score]
    #v(2pt)
    #group-table()
    #v(3pt)
    #box(fill: rgb("#eef3ea"), inset: 6pt, radius: 3pt, width: 100%)[#text(11pt, weight: "bold")[Idea #text(fill: accent)[#tot("idea")] · V11 #text(fill: red)[#tot("V11")] · tie #tot("tie")] #h(8pt) #text(8pt)[open FAILs: *#fail-rows.len()*#if fail-rows.len() > 0 [ (#fail-rows.map(r => r.id).join(", "))]]]
    #v(3pt)
    #text(6.6pt, fill: gray)[Not scored: the history-only rows (their decisions are built into both designs), the 3D / DXF rows (redone in R-12: a tool's output), L-02 (the owner's decision on the open liwan), L-04 (a check the idea alone has), the rejected N-3a options. R-12 is ONE row here; the design review's own 55 findings are counted on their sheet (docs/review/review\_idea.typ).]
  ],
  [
    #H[The verdict]
    #v(2pt)
    #text(8pt)[#verdict-en]
    #v(3pt)
    #align(right, text(8.4pt, lang: "ar", dir: rtl, font: ("Segoe UI", "Arial"))[#verdict-ar])
    #v(3pt)
    #H[The five fixes that would most improve the idea's score]
    #v(1pt)
    #text(7.6pt)[#enum(..top5)]
  ],
)
#pagebreak()
#H[Every row · groups 1–3]
#v(2pt)
#row-table(("1", "2", "3"))
#pagebreak()
#H[Every row · groups 4–5]
#v(2pt)
#row-table(("4", "5"))
#pagebreak()
#H[Every row · groups 6–7]
#v(2pt)
#row-table(("6", "7"))
#pagebreak()
#H[(a) Where V11 is still better (#v11-rows.len() rows), with the smallest fix for the idea]
#v(2pt)
#v11-table(size: 6.4pt)
#pagebreak()
#grid(columns: (1.15fr, 1fr), gutter: 14pt,
  [
    #H[(b) Where the idea is better (#idea-rows.len() rows)]
    #v(2pt)
    #idea-table(size: 6.4pt)
    #v(4pt)
    #H[(c) Open items · the survey and the owner]
    #v(2pt)
    *For the survey*
    #for t in open-survey [- #t]
    *For the owner, with the facades*
    #for t in open-owner [- #t]
  ],
  [
    #H[(c) Open items · the engineers]
    #v(2pt)
    #for t in open-engineer [- #t]
  ],
)
#metadata((line: score-line, idea: tot("idea"), v11: tot("V11"), tie: tot("tie"), scored: scored.len(), fails: fail-rows.map(r => r.id), groups: groups.keys().map(g => (g, n-of(g, "idea"), n-of(g, "V11"), n-of(g, "tie"))))) <final>
