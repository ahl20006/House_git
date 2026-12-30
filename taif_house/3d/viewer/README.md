# Interactive 3D viewer · Taif / Palm House · the idea (final-4, R-16)

Open **`index.html`** in a browser (double-click: Edge or Chrome). It works from the file: no server, no internet.
Drag to orbit, right-drag to move, wheel to zoom.

No design change: the model is built from the frozen files (`idea-final-4`; the `shots/` are still those of `idea-final-3`). Nothing is typed in twice.

## Controls

- **Show:** All · Ground floor · First floor · Roof; *Hide the roof* (look into the first floor); *Room labels*; *Shadows* (slower).
- **Section cut:** two sliders, east–west and north–south; *keep the east / south part* turns a cut around; *Cut off*.
- **Views:** eight preset views (below). **Sun:** Taif, 21 June and 21 December at 09:00, 12:00 and 15:00 solar time.
- **Floors by use:** the legend of the floor tints.

## Preset views (one screenshot each in `shots/`)

| Key | View |
|---|---|
| `street_north` | North facade, from the street side |
| `street_east` | East facade, from the lane |
| `street_south` | South facade, from the south |
| `street_west` | West facade, from the driveway side |
| `court_liwan` | The courtyard from the north liwan |
| `court_above` | The courtyard from above |
| `double_height` | The double-height living from the back liwan |
| `birds_eye` | Bird's eye, from the north-east |

## Files

- `index.html`: the page (all its own code inside).
- `data.js`: the model, written by `build_viewer.py`. Do not edit.
- `lib/three.min.js`, `lib/OrbitControls.js`: three.js r147 (MIT, `lib/LICENSE-three.txt`), the same files as `3d/lib/`.
- `build_viewer.py`: reads the frozen files and writes `data.js`. Its header lists every source.
- `shots.py`: opens every preset view from the file in headless Edge / Chrome (software drawing, as with no graphics chip),
  fails on any page or console error, runs every other control once, and writes `shots/<key>.png`.

```
python taif_house/3d/viewer/build_viewer.py   # after 3d/build_3d.py: writes data.js
python taif_house/3d/viewer/shots.py          # ends with "VIEWER CHECK PASSED"
```

## Kept light (a laptop without a graphics card)

- About 20,000 triangles in 38 merged meshes (one per floor and material); each is the outer surface of its solid only.
- The light is worked out once per face and stored as a colour: no lighting sum per pixel. Shadows are off by default.
- A frame is drawn only when something changes. On a slow machine the picture is drawn coarser while turning and
  sharpened when the mouse stops; with software drawing the edge smoothing is left off.
- Measured by `shots.py` in pure software drawing (no graphics chip at all), 1376 × 808: about 40 ms a frame for the
  bird's eye, 90 ms inside the courtyard; 20 and 40 ms while turning. With the shadows on: about 0.5 s a frame.

## What is not modelled, what is assumed

The page lists these under *What is not modelled · assumed*; the list is `NOTES` and `ASSUMED` in `build_viewer.py`.
Since R-15 (29 Dec 2026, the owner's decisions) the viewer no longer differs from the plans: the back liwan is open to the
double height in the wall lines themselves (`VIEWER["open_edges"]` is empty), the solid wall with three tall windows above
the living's glazing (R-16: one fixed screen), the north liwan's near-U bench (R-15b) and, since R-16, the loose furniture (no TV cabinet, no back liwan bench; `data.js` rebuilt, the `shots/` NOT re-taken: they show R-15b) come from
the same files as the plans.
