"""window_schedule.py · Taif / Palm House · V11-idea (S-3, 23 Dec 2026; R-15: the three tall windows above the living's glazed doors; R-10: the living's glass and the north gallery's windows at the new fin faces; R-11: the majlis window 4.00 m, the kids' roof light)
Writes data/windows_idea.csv: the WINDOW SCHEDULE of the idea.
The windows themselves are READ from the plans (presentation.typ `gf-windows`, studies/ff_family.typ `windows`):
this tool moves nothing. It adds, per window: the room, what it faces, the width, and the HEIGHTS.
The heights are ASSUMED by window type, as V11's schedule did (3d/params.yaml openings.windows); the owner sets
them with the facades. Run from taif_house/:  python tools/window_schedule.py
"""
import csv, io, re, sys

def strip_comments(t):
    return "\n".join(re.split(r"\s*//", l)[0] for l in t.split("\n"))

def block(path, start):
    t = io.open(path, encoding="utf-8").read().replace("\r\n", "\n")
    i = t.index(start); j = t.index("\n)", i)
    body = strip_comments(t[i + len(start):j])
    num = r"(-?\d+(?:\.\d+)?)"
    return [tuple(map(float, m)) for m in re.findall(r"\(\(%s, %s\), \(%s, %s\)\)" % (num, num, num, num), body)]

def rooms(path):
    out = []
    for r in csv.DictReader(io.open(path, encoding="utf-8", newline="")):
        if r["pts"].strip():
            P = [tuple(map(float, p.split())) for p in r["pts"].split(";")]
        else:
            x, y, w, d = (float(r[k]) for k in ("x", "y", "w", "d"))
            P = [(x - w / 2, y - d / 2), (x + w / 2, y - d / 2), (x + w / 2, y + d / 2), (x - w / 2, y + d / 2)]
        out.append((r["name"], P))
    return out

def inside(p, P):
    x, y = p; c = False
    for i in range(len(P)):
        xi, yi = P[i]; xj, yj = P[(i + 1) % len(P)]
        if (yi > y) != (yj > y) and x < (xj - xi) * (y - yi) / (yj - yi) + xi: c = not c
    return c

# what is not a CSV room: the wells of the first floor and the two open holes (studies/ff_family.typ, R-7 lines x 4.75 / x 8.45; R-11: the south court is a CSV room, x 4.25-8.95)
FF_EXTRA = [("Stair", [(0, -1), (2.75, -1), (2.75, 4.7), (0, 4.7)]), ("Lift shaft", [(0, 4.7), (2.25, 4.7), (2.25, 6.9), (0, 6.9)]),
            ("Malqaf shaft", [(8.95, 5.5), (10.35, 5.5), (10.35, 6.5), (8.95, 6.5)]),
            ("the courtyard (open to the sky)", [(4.75, 7.9), (8.45, 7.9), (8.45, 13.0), (4.75, 13.0)]),
            ("the double-height void over the living", [(4.75, 13.0), (8.45, 13.0), (8.45, 16.65), (4.75, 16.65)])]
OUTLINE = [(0, -1), (10.775, -1), (10.775, 4.3), (14.3, 4.3), (14.3, 24.25), (0, 24.25)]

def where(p, R):
    if not inside(p, OUTLINE): return "outside"
    for n, P in R:
        if inside(p, P): return n
    return "?"

def side_name(a, b):
    if a[0] == b[0]: return {0.0: "west", 14.3: "east", 10.775: "east (the notch)"}.get(a[0], "")
    return {-1.0: "north", 24.25: "south", 4.3: "north (the step wall)"}.get(a[1], "")

WET = ("bath", "WC", "Powder", "powder")
def kind(room, other, a, b, floor):
    w = abs(b[0] - a[0]) + abs(b[1] - a[1])
    x, y = a
    # explicit windows (first point), as V11's schedule named them
    special = {
        ("GF", 14.3, 7.9): ("escape casement", 1.10, 2.10, 1.0, "V11's maid escape window: one casement, sill 1.10 (SBC 1101 §310 limit)"),
        ("GF", 14.3, 4.6): ("vent window, obscured", 1.60, 2.10, 1.0, "V11: the maid bath's vent window"),
        ("GF", 4.6, 24.25): ("high window", 1.80, 2.90, 0.5, "V11: the men's majlis high south window (privacy from the garden); R-11 (owner): 4.00 m long (was 2.60), in the bay between the columns C20 and C29"),
        ("GF", 5.07, 13.0): ("fixed glazed screen, black frame, 7 lites", 0.0, 3.32, 0.0, "R-16 (owner): ONE fixed glazed screen fin to fin (x 5.07–8.13), no door leaf (the courtyard is entered from the riwaq); its six mullions on the jamb lines of the three tall windows above (x 5.4975, 5.9475, 6.375, 6.825, 7.2525, 7.7025: lites 0.4275 and 0.45 m); above it the edge beam B-N clad with a black glass / black metal spandrel panel (+3.32 to +3.75), the frames' colour: one glazed composition with W-F28–30, floor to ceiling. V11: the living's glass to the slab underside; R-10: between the fins' faces"),
        ("GF", 4.25, 10.7): ("fixed glass", 0.0, 2.90, 0.0, "V11: the riwaq's glass onto the courtyard"),
        ("GF", 4.6, 5.1): ("glass pane, sliding", 0.0, 2.90, 0.5, "V11: the women's majlis glass (then onto the courtyard, now onto the north liwan)"),
        ("GF", 6.85, 5.1): ("glass pane, sliding", 0.0, 2.90, 0.5, "V11: the women's majlis glass (then onto the courtyard, now onto the north liwan)"),
        ("GF", 0.0, 3.5): ("small window, obscured", 1.50, 2.10, 1.0, "the stair's start strip, west wall (V11's stair window was a high one at the half landing)"),
        ("FF", 0.4, 24.25): ("casement", 0.90, 2.40, 1.0, "V11: the habitable rooms' windows (0.90 / 2.40); R-14 (owner): 2.00 m wide (was 2.50 on the column C14), centred in the bay C7–C14, 0.10 m of wall to each column"),
        ("GF", 1.55, -1.0): ("small window, obscured", 1.50, 2.10, 1.0, "the stair, north wall (indicative)"),
        # R-15 (29 Dec 2026, owner): the three tall narrow windows in the solid wall above the living's glazed doors (y 13.0): sill and head above the first floor +3.60 (= +3.75 … +6.75)
        **{("FF", x, 13.0): ("tall narrow window, top-hung (motorised)", 0.15, 3.15, 1.0, "R-15 (owner): three tall narrow windows 0.45 × 3.00 in the solid wall above the living's glazing (R-16: a fixed screen whose mullions stand under these windows' jambs, a black spandrel panel on the edge beam between), between the pilasters (four equal walls of 0.4275 m): +3.75 to +6.75 under the roof edge beam R2; top-hung, openable for stack ventilation (the whole leaf counted as openable, as for the roof light; the real free area depends on the opening angle: actuators to detail)") for x in (5.4975, 6.375, 7.2525)},
    }
    k = special.get((floor, x, y))
    if k: return k
    courtside = other in ("the courtyard (open to the sky)", "the double-height void over the living", "Courtyard")
    if floor == "FF" and courtside:
        return ("casement above a fixed guard", 1.10, 2.40, 1.0, "R-7 (owner): a guard to +1.10 at every first-floor edge onto the courtyard / the void: the sill IS the guard")
    if other not in ("outside",) and not courtside and "Loggia" not in other and "South court" not in other:
        return ("internal glazed panel, fixed", 1.10, 2.40, 0.0, "borrowed light between two rooms: no outside air")
    if any(t in room for t in WET): return ("small window, obscured", 1.50, 2.10, 1.0, "V11: the baths' small high windows (1.50 / 2.10)")
    if room in ("Kitchen", "Laundry"): return ("casement over the counter", 1.10, 2.10, 1.0, "V11: the kitchen's windows over the counters")
    if room == "Maid room": return ("casement", 0.90, 2.10, 1.0, "V11's default window")
    if room == "Stair": return ("fixed glass above a guard", 1.10, 2.40, 0.0, "the stair well at first-floor level: fixed, sill at guard height")
    return ("casement", 0.90, 2.40, 1.0, "V11: the habitable rooms' windows (0.90 / 2.40)")

# R-14 (28 Dec 2026, owner): W-G15, the family entrance's side light, is REMOVED (the entrance door has a glazed leaf instead); the other ids keep their numbers
# R-16 (30 Dec 2026, owner): W-G11 (the living's east pane with its sliding leaf) is merged into W-G10: one fixed screen
RETIRED = {("GF", 15), ("GF", 11)}

def main():
    gf = block("presentation.typ", "#let gf-windows = ("); ff = block("studies/ff_family.typ", "#let windows = (")
    Rg = rooms("data/rooms_gf.csv"); Rf = rooms("data/rooms_ff.csv") + FF_EXTRA
    esc = {("GF", 14.3, 7.9), ("FF", 14.3, 5.2), ("FF", 14.3, 10.6), ("FF", 4.8, -1.0), ("FF", 0.0, 17.0)}
    rows = []
    for floor, L, R in (("GF", gf, Rg), ("FF", ff, Rf)):
        n = 0
        for (x0, y0, x1, y1) in L:
            n += 1
            while (floor, n) in RETIRED: n += 1   # a removed window's number is not given again
            a, b = (x0, y0), (x1, y1); mx, my = (x0 + x1) / 2, (y0 + y1) / 2
            if x0 == x1: s1, s2 = where((mx - 0.3, my), R), where((mx + 0.3, my), R)
            else: s1, s2 = where((mx, my - 0.3), R), where((mx, my + 0.3), R)
            open_side = ("outside", "the courtyard (open to the sky)", "the double-height void over the living", "Courtyard")
            if s1 in open_side or "Loggia" in s1 or "South court" in s1: room, other = s2, s1
            elif s2 in open_side or "Loggia" in s2 or "South court" in s2: room, other = s1, s2
            else: room, other = (s1, s2) if "gallery" in s2 or "living" in s2.lower() and "Family" not in s1 else (s2, s1)
            if floor == "FF" and y0 == y1 == 13.0: room, other = "Living (double height)", "the courtyard (open to the sky)"   # R-15: the tall windows light the ground-floor living through its double height
            typ, sill, head, op, basis = kind(room, other, a, b, floor)
            w = round(abs(x1 - x0) + abs(y1 - y0), 3)
            faces = (side_name(a, b) + " · outside") if other == "outside" else other
            if other == "Courtyard": faces = "the north liwan (covered, open to the courtyard)" if max(y0, y1) < 7.9 else "the courtyard"
            rows.append(dict(id="W-%s%02d" % (floor[0], n), floor=floor, room=room, faces=faces, x0=x0, y0=y0, x1=x1, y1=y1, width=w,
                             sill=sill, head=head, height=round(head - sill, 2), type=typ, openable=op,
                             glass_m2=round(w * (head - sill), 2), open_m2=round(w * (head - sill) * op, 2),
                             escape="yes" if (floor, x0, y0) in esc else "", basis=basis))
    # R-11 (24 Dec 2026, owner): the roof lights (studies/structure.typ `roof-lights`: the clear glass in plan, in the roof slab).
    # A roof light is a BOX in plan, not a wall segment: "width" = its x size, "height" = its y size (its length in plan),
    # sill = head = the glass level above the first floor (roof finish +7.30 + the 0.30 kerb - 3.60).
    for n, (x0, y0, x1, y1) in enumerate(block("studies/structure.typ", "#let roof-lights = ("), 1):
        w, l = round(x1 - x0, 3), round(y1 - y0, 3)
        rows.append(dict(id="W-R%02d" % n, floor="FF", room=where(((x0 + x1) / 2, (y0 + y1) / 2), Rf), faces="the sky (in the roof slab)",
                         x0=x0, y0=y0, x1=x1, y1=y1, width=w, sill=4.0, head=4.0, height=l, type="roof light, openable (top-hung, motorised)",
                         openable=1.0, glass_m2=round(w * l, 2), open_m2=round(w * l, 2), escape="",
                         basis="R-11 (owner): an openable roof light over the room; a box in plan: height = its length in plan, sill = head = the glass level above the first floor (on a 0.30 kerb)"))
    cols = list(rows[0].keys())
    out = io.StringIO(); wr = csv.DictWriter(out, cols, lineterminator="\r\n"); wr.writeheader(); wr.writerows(rows)
    io.open("data/windows_idea.csv", "w", encoding="utf-8", newline="").write(out.getvalue())
    sys.stdout.reconfigure(encoding="utf-8")
    for r in rows: print("%-6s %-2s %-34s %-42s %5.2f  %.2f–%.2f  %-30s %s" % (r["id"], r["floor"], r["room"][:34], r["faces"][:42], r["width"], r["sill"], r["head"], r["type"][:30], r["escape"]))
    print(len(rows), "windows written to data/windows_idea.csv")

if __name__ == "__main__": main()
