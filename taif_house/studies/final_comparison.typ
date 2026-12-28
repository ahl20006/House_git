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
  "S-04": [Move two outdoor items (nothing in the house moves): the counter to the step wall beside the service door (x 12.10–13.90 · y 3.575–4.175), which also frees the maid room's escape casement, and the grill 0.85 m east: check 15 passes, 19 / 19.],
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
  "R-12": [Nine findings where V11's status is better, each with its own fix on the review's sheet (output/review\_idea.pdf). The cheapest are records or drawings: S-05 = the fix of S-04; Y-02 / Y-04 the courtyard's layout and its drain; E-08 the kids' room decision; F-09 shading or SHGC ≤ 0.25 for W-F26 / W-F27 in the window schedule.],
  "R-13": [DONE in R-12 (24 Dec 2026, owner): the 24 changed rows of data/decisions.csv are marked, each with the step that replaced it and the reason: a record only.],
  "R-14": [The fix of S-04 (the owner's decision on the outdoor counter and the grill): the check tool's last problem. DONE in R-12 (24 Dec 2026, owner): the fan 900 m³/h in studies/air\_system.typ; the DXFs and the 3D model regenerated for the idea and checked by the tool.],
  "R-15": [A lockable 0.90 m door in the kitchen's east wall south of the hob (x 14.3, about y 14.0–14.9, in place of the east window).],
)
#let v11-rows = scored.filter(r => winner-of(r) == "V11")
#let idea-rows = scored.filter(r => winner-of(r) == "idea")
#assert(v11-rows.all(r => r.id in fix), message: "ERROR: a row won by V11 has no smallest fix typed in studies/final_comparison.typ: " + v11-rows.filter(r => r.id not in fix).map(r => r.id).join(", "))

// ---------- TYPED: the open items ----------
#let open-engineer = (
  [the six fin columns (R-10: 0.30 × 0.72, the owner's figure) with their pilasters proud of the first-floor walls to the roof, their footings, and the edge beams fin to fin; the beam B-Z and the columns C10 / C11 at the first floor (T-01)],
  [R-11 (24 Dec 2026, owner): the 48 added columns hidden in the walls (every wall junction, four in the men's majlis's walls, 12 tie columns on beams) and the RC lift core: every size ASSUMED, the 12 pairs closer than 1.0 m (not merged: the engineer may merge), the footings; *R-12 (24 Dec 2026, owner): the eight RC shear walls SW1–SW8 in the south half* (thickness, reinforcement, footings; the balance is a count of wall lengths, not a calculation) and the lateral system as a whole (T-01); the roof light's slab opening and kerb],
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
  [the 1.00 m galleries as an exception or 1.20 m (E-06); *R-12's column check:* the columns C8 and C14 stand in a window (the family entrance's side light, the free room's south window), as in V11: the smallest fix of each is listed in studies/r8\_fins.typ, NOT applied],
)

// ---------- TYPED: the verdict and the five fixes ----------
#let lead = tot("V11") - tot("idea")
#let verdict-en = [*V11 is still ahead on the record: #tot("V11") rows to #tot("idea"), with #tot("tie") ties; the idea has #fail-rows.len() open FAIL#if fail-rows.len() != 1 [s] (#fail-rows.map(r => r.id).join(", ")).* *After R-12 (24 Dec 2026, owner) the only open FAIL is two outdoor items (S-04, the counter and the grill), kept open by the owner.* R-12 closed the two record FAILs (R-13 the decisions log, R-14 the fan, the DXFs and the 3D model), moved the suite bedroom's window clear of the column C5 and added eight RC shear walls in the south half (the engineer's to confirm); R-11 closed the one real design FAIL, light and air in the men's majlis and the kids' room. Of the rows V11 wins, most are ones where the idea passes with less spare (the galleries at 1.00 m, the set-out by 4 mm, the maid room at exactly 6.5 m², the air rate 9 % lower) or where a drawing is still missing (the courtyard's layout, the stacks' panels). *Three losses cannot be bought back without redesign:* the clerestory's winter light in the living (R-07, L-01), the kitchen's own outside door (R-15) and the larger maid room (R-04). What the idea buys is real: every first-floor wall on a wall or a beam with no cantilever, no wet room over the kitchen, three children's bedrooms that pass the two-children test (V11: two), a stair with a 0.30 going, and a roof reached from the family stair with all its equipment inside one guarded zone. *The idea is workable, but it is not yet V11's equal on the record:* V11 stays the reference until the three fixes still open below are made; with them the idea would have no open FAIL and the gap would close to about #calc.max(tot("V11") - 6, 0) rows to #tot("idea").]
#let verdict-ar = [ما زال V11 متقدمًا في السجل: #tot("V11") صفًا مقابل #tot("idea") للفكرة مع #tot("tie") تعادلًا، وللفكرة #fail-rows.len() بنود راسبة مفتوحة (#fail-rows.map(r => r.id).join("، ")). بعد R-12 لم يبقَ مفتوحًا إلا بند العنصرين الخارجيين (S-04: الكاونتر والشواية) بقرار المالك؛ ولا رسوب في الإنشاء أو الهروب أو الخدمات أو الغرف. أغلق R-12 بندي التوثيق (R-13 و R-14)، ونقل نافذة غرفة نوم الجناح بعيدًا عن العمود C5، وأضاف ثمانية جدران قص خرسانية في النصف الجنوبي (للمهندس). وأُغلق في R-11 البند التصميمي الوحيد: ضوء وتهوية مجلس الرجال (نافذة 4.00 م) وغرفة الأطفال (منور سقف). أغلب ما يتقدم فيه V11 بنود تنجح فيها الفكرة بهامش أقل أو ينقصها رسم. ثلاث خسائر لا تُستعاد دون إعادة تصميم: ضوء الشتاء من النافذة العلوية للمعيشة، باب المطبخ الخارجي، وغرفة العاملة الأكبر. وتكسب الفكرة: كل جدران الدور الأول على جدار أو جسر بلا كابولي، لا حمام فوق المطبخ، ثلاث غرف نوم للأولاد تنجح في الاختبار (V11: غرفتان)، درج بنائمة 0.30، وسطح يُصعد إليه من درج العائلة. الفكرة قابلة للتنفيذ لكنها لم تساوِ V11 في السجل بعد: يبقى V11 المرجع حتى تُنفذ الإصلاحات الثلاثة الباقية.]
#let top5 = (
  [*Move the outdoor counter to the step wall beside the service door and the grill 0.85 m east* (two yard items, nothing in the house): closes the FAIL of S-04 (19 / 19), the check tool's last problem (R-14) and the review's S-05, and frees the maid room's escape casement. *Kept open by the owner.*],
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
#let score-line = "Final comparison, groups 1–7 (S-3, re-run after R-12, 24 Dec 2026): " + str(scored.len()) + " scored rows: idea " + str(tot("idea")) + " · V11 " + str(tot("V11")) + " · tie " + str(tot("tie")) + " (" + groups.keys().map(g => "group " + g + ": " + str(n-of(g, "idea")) + " · " + str(n-of(g, "V11")) + " · " + str(n-of(g, "tie"))).join("; ") + "); open FAILs " + str(fail-rows.len())

// ====================================================================================== THE DOCUMENT
#set page(paper: "a4", flipped: true, margin: 10mm, fill: rgb("#fbfaf6"), footer: context text(6.5pt, fill: gray)[Taif / Palm House · the idea against V11 · final comparison (S-3, re-run after R-12, 24 Dec 2026) · the S-3 fixes not applied #h(1fr) #counter(page).display() / #counter(page).final().first()])
#set text(font: ("Segoe UI", "Arial", "DejaVu Sans"), size: 7.4pt)
#set par(leading: 0.52em)
#text(16pt, weight: "bold", fill: accent)[The idea against V11 · final comparison · groups 1–7]
#v(1pt)
#text(8pt, fill: gray)[S-3, 23 Dec 2026, re-run after R-12 (24 Dec 2026, owner: the C5 window, eight RC shear walls in the south half, the records, the fan 900, the DXFs and the 3D model for the idea: the FAILs of R-13 and R-14 closed) · branch idea-ne-corner, idea-frozen-9 · read from data/study\_register.csv (#rows.len() rows, #scored.len() scored) · one point per scored row to the better design by V11's own criterion; a tie where the result is the same or still open · every fix below is NOT applied, except where marked DONE]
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
