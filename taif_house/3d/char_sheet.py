"""char_sheet.py · Taif / Palm House · the idea · the character study's contact sheet.

Run from anywhere (after render_views.py):   python taif_house/3d/char_sheet.py
Reads the ten views of 3d/character.yaml (output/char_<view>.png, 1400 x 900) and writes output/char_sheet.png:
two columns, each picture with its name and its title. Needs Pillow.
"""
from pathlib import Path

import yaml
from PIL import Image, ImageDraw, ImageFont

HERE = Path(__file__).resolve().parent
OUT = HERE / "output"
C = yaml.safe_load((HERE / "character.yaml").read_text(encoding="utf-8"))
P = yaml.safe_load((HERE / "params.yaml").read_text(encoding="utf-8"))
COLS, W, H, PAD, LABEL, HEAD = 2, 1000, 643, 24, 64, 84      # each picture 1400 x 900 scaled to 1000 x 643
BG, INK, SOFT = (251, 250, 246), (34, 53, 46), (110, 110, 104)


def font(size, bold=False):
    for name in (("segoeuib.ttf", "arialbd.ttf") if bold else ("segoeui.ttf", "arial.ttf")):
        try:
            return ImageFont.truetype(name, size)
        except OSError:
            pass
    return ImageFont.load_default()


views = list(C["views"].items())
missing = [k for k, _ in views if not (OUT / f"char_{k}.png").exists()]
if missing:
    raise SystemExit(f"ERROR: run render_views.py first; missing: {missing}")
rows = -(-len(views) // COLS)
sheet = Image.new("RGB", (PAD + COLS * (W + PAD), HEAD + rows * (H + LABEL + PAD)), BG)
d = ImageDraw.Draw(sheet)
d.text((PAD, 20), "Taif / Palm House · the idea · character study (style views)", font=font(30, True), fill=INK)
d.text((PAD, 58), f"{P['version']} · STYLE STUDY, provisional: V11's palette and language on the idea's model · sun {C['sun'].replace('-', ' ')}:00 · 3d/character.yaml", font=font(15), fill=SOFT)
for i, (key, v) in enumerate(views):
    x, y = PAD + (i % COLS) * (W + PAD), HEAD + (i // COLS) * (H + LABEL + PAD)
    sheet.paste(Image.open(OUT / f"char_{key}.png").convert("RGB").resize((W, H), Image.LANCZOS), (x, y))
    d.rectangle([x, y, x + W - 1, y + H - 1], outline=(200, 196, 186))
    d.text((x, y + H + 8), f"{i + 1:02d} · {key}", font=font(19, True), fill=INK)
    title = v["title"]
    f = font(14)
    while d.textlength(title, font=f) > W and len(title) > 20:      # one line: shorten rather than wrap
        title = title[:-2].rstrip() + "…"
    d.text((x, y + H + 34), title, font=f, fill=SOFT)
sheet.save(OUT / "char_sheet.png", optimize=True)
print("wrote", (OUT / "char_sheet.png").relative_to(HERE.parent.parent), f"· {len(views)} views · {sheet.size[0]} x {sheet.size[1]}")
