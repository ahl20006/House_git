"""shots.py · Taif / Palm House · the idea (final-3) · checks the interactive viewer and takes one PNG per preset view.

Run from anywhere:   python taif_house/3d/viewer/shots.py            (or with preset keys to do only those)
For every preset view of data.js it opens 3d/viewer/index.html from the FILE (file://, no server) in headless Edge / Chrome (software WebGL,
as on a laptop without a graphics card), twice:
  1. --dump-dom: the page must report data-status="ready", data-errors="0" (window errors and console.error are counted by the page itself)
     and the view it was asked for; the browser's own log must hold no error from the page;
  2. --screenshot: 3d/viewer/shots/<key>.png (the controls hidden, the view's title in the corner).
Then the other controls are run once each (floors, hide roof, labels, shadows, the two section cuts, every sun position) and must also be clean;
a wrong view must be reported as an error (the check can fail); and the time of one frame in software drawing is printed.
Ends with "VIEWER CHECK PASSED" or lists what failed (exit 1).
"""
import json
import re
import subprocess
import sys
import tempfile
from pathlib import Path

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
HERE = Path(__file__).resolve().parent
BROWSER = [p for p in (r"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe", r"C:\Program Files\Microsoft\Edge\Application\msedge.exe",
                       r"C:\Program Files\Google\Chrome\Application\chrome.exe") if Path(p).exists()]
if not BROWSER:
    raise SystemExit("no Edge / Chrome found")
FLAGS = ["--headless=new", "--disable-gpu", "--use-angle=swiftshader", "--enable-unsafe-swiftshader", "--hide-scrollbars", "--window-size=1400,900",
         "--no-first-run", "--disable-extensions"]
data = json.loads((HERE / "data.js").read_text(encoding="utf-8").split("window.TAIF_VIEWER = ", 1)[1].rstrip().rstrip(";"))
PRESETS = [p["key"] for p in data["presets"]]
only = sys.argv[1:]
problems = []


def run(args, url):
    with tempfile.TemporaryDirectory() as prof:      # its own profile: never the user's browser session
        try:
            return subprocess.run([BROWSER[0], *FLAGS, f"--user-data-dir={prof}", "--enable-logging=stderr", "--v=0", *args, url],
                                  capture_output=True, text=True, encoding="utf-8", errors="replace", timeout=180)
        except subprocess.TimeoutExpired as e:
            return subprocess.CompletedProcess(e.cmd, 1, e.stdout or "", (e.stderr or "") + "\nTIMEOUT")


def page_log(stderr):
    """The page's own console lines in the browser's log (file:// sources only)."""
    return [l for l in stderr.splitlines() if "CONSOLE" in l and ("viewer/index.html" in l or "viewer/data.js" in l or "viewer/lib/" in l)]


def check(query, expect_view=None):
    url = (HERE / "index.html").as_uri() + "?" + query
    r = run(["--timeout=6000", "--dump-dom"], url)
    body = re.search(r"<body[^>]*>", r.stdout or "")
    attrs = dict(re.findall(r'data-([\w-]+)="([^"]*)"', body.group(0))) if body else {}
    bad = []
    if attrs.get("status") != "ready":
        bad.append("the page did not reach 'ready'")
    if attrs.get("errors") != "0":
        m = re.search(r'<div id="error"[^>]*>(.*?)</div>', r.stdout or "", re.S)
        bad.append(f"errors on the page: {attrs.get('errors')} {(m.group(1).strip()[:300] if m else '')}")
    if expect_view and attrs.get("view") != expect_view:
        bad.append(f"view is {attrs.get('view')}, asked {expect_view}")
    if int(attrs.get("frames", "0")) < 1:
        bad.append("no frame was drawn")
    log = [l for l in page_log(r.stderr or "") if re.search(r"error|uncaught|failed|warning", l, re.I)]
    if log:
        bad.append("console: " + " | ".join(l[-200:] for l in log[:3]))
    if bad:
        problems.append(f"{query}: " + "; ".join(bad))
    return attrs, not bad


print(f"viewer: {HERE / 'index.html'}  ·  browser: {Path(BROWSER[0]).name}")
(HERE / "shots").mkdir(exist_ok=True)
for key in PRESETS:
    if only and key not in only:
        continue
    attrs, ok = check(f"view={key}&ui=0&aa=1", key)
    out = HERE / "shots" / f"{key}.png"
    out.unlink(missing_ok=True)
    for attempt in (1, 2):
        run(["--timeout=6000", f"--screenshot={out}"], (HERE / "index.html").as_uri() + f"?view={key}&ui=0&aa=1")   # aa=1: smoothed edges in the pictures (in software the page leaves them off)
        if out.exists():
            break
    if not out.exists():
        problems.append(f"{key}: no screenshot")
    print(f"  {'ok ' if ok and out.exists() else 'BAD'} {key}: {attrs.get('status', '?')}, errors {attrs.get('errors', '?')}, {attrs.get('meshes', '?')} meshes, "
          f"{attrs.get('triangles', '?')} triangles, {attrs.get('gl', '?')} · shots/{out.name}{'' if out.exists() else ' MISSING'}")
if not only:
    x0, x1 = data["extent"]["x"]
    y0, y1 = data["extent"]["y"]
    others = ["floors=gf&labels=1", "floors=ff&labels=1", "floors=roof&labels=1", "floors=all&roof=0&labels=1", "shadows=1", f"cutx={(x0 + x1) / 2:.2f}",
              f"cuty={(y0 + y1) / 2:.2f}", f"cutx={(x0 + x1) / 2:.2f}&cuty={(y0 + y1) / 2:.2f}&shadows=1&roof=0"] + [f"sun={k}&shadows=1" for k in data["sun"]]
    for q in others:
        attrs, ok = check(q + "&view=birds_eye")
        print(f"  {'ok ' if ok else 'BAD'} {q}: {attrs.get('status', '?')}, errors {attrs.get('errors', '?')}")
if not only:   # the check must also FAIL when something is wrong (an unknown view is an error on the page), and how long one frame takes in software
    before = len(problems)
    check("view=no_such_view")
    caught = len(problems) > before
    del problems[before:]
    if not caught:
        problems.append("the check did not notice a page error (view=no_such_view)")
    print(f"  {'ok ' if caught else 'BAD'} a wrong view is reported as an error by the page")
    attrs, ok = check("view=birds_eye&selftest=1")
    if attrs.get("selftest") != "ok":
        problems.append(f"the mouse-wheel self-test: {attrs.get('selftest')}")
    print(f"  {'ok ' if ok and attrs.get('selftest') == 'ok' else 'BAD'} the wheel moves the camera; coarse while moving on a slow machine, sharp when it stops: {attrs.get('selftest', '?')}")
    print("  one frame in SOFTWARE drawing (no graphics chip at all; the page's own choice: no edge smoothing):")
    for q, what in (("view=birds_eye&bench=1", "bird's eye, standing still"), ("view=birds_eye&bench=1&moving=1", "bird's eye, while turning (coarse)"),
                    ("view=court_liwan&bench=1", "in the courtyard, standing still"), ("view=court_liwan&bench=1&moving=1", "in the courtyard, while turning (coarse)")):
        attrs, ok = check(q)
        print(f"    {'ok ' if ok else 'BAD'} {what}: {attrs.get('frame-ms', '?')} ms, canvas {attrs.get('canvas', '?')}")
if problems:
    print("\nVIEWER CHECK FAILED:")
    for p in problems:
        print("  -", p)
    sys.exit(1)
print(f"\nVIEWER CHECK PASSED · {len(PRESETS) if not only else len(only)} preset views, each opened from the file with no error and one screenshot")
