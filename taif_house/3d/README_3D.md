# 3D model · Taif / Palm House · V11-idea (R-12, 24 Dec 2026; the design frozen in R-13 / R-14, 28 Dec 2026; the owner's decisions of R-15 / R-15b, 29–30 Dec 2026; the character study ported to the idea, 30 Dec 2026; R-16, 30 Dec 2026: the model data only, see the note below)

**R-12 (owner): this folder now holds the model of THE IDEA** (branch `idea-ne-corner`). Until R-12 it held V11's model
(the 1.55 m projection on a colonnade, the suite court and its ladder, the enclosure W3, the outdoor kitchen, V11's character
study). V11's model, its `params.yaml` and its long README are V11's record: branches `work` / `main` and the V11 tags.

## Run

```
python taif_house/3d/build_3d.py      # writes 3d/output/: the GLB, the viewer's data, model_summary.json
python taif_house/3d/check_3d.py      # ends with "ALL 3D CHECKS PASSED (39 checks)"
python taif_house/tools/check_idea.py # runs both, with the documents and the DXFs
```

Open `3d/viewer.html` in a browser (it works from the file, no server). Needs: `pip install trimesh shapely numpy pyyaml
mapbox_earcut`, and `typst` on PATH.

## The interactive viewer (data: final-4, R-16, 30 Dec 2026; its screenshots: final-3)

`3d/viewer/index.html`: the owner's orbit model (floors, hide roof, section cuts, labels, eight preset views, the sun for Taif),
built from the same frozen files by `3d/viewer/build_viewer.py`; checked and photographed by `3d/viewer/shots.py`
(`3d/viewer/shots/`). See `3d/viewer/README.md`. `3d/viewer.html` (below) stays the plain check model.

## The character study (style views) · now THE IDEA

> **R-16 (30 Dec 2026):** the model data (the GLB, `model_summary.json`, the viewer's `data.js`) is rebuilt for R-16, but NO image was
> re-shot (the owner's instruction). The ten `char_*.png`, `char_sheet.png` and the viewer's `shots/` still show the R-15b state: the back
> liwan's U bench and TV-lift cabinet, the living's two lower panes with a pier, no spandrel panel.

`3d/character_3d.py` + `3d/character.yaml`, ported from V11's on 30 Dec 2026: **a style study, provisional, not a design decision.**
The palette and the language are V11's, kept exactly: cream plaster; the honey-tone render of the plinth, the band, the main
cornice, the copings and the quoins; sand outdoor porcelain; light marble-look porcelain inside; walnut timber; black steel
divided-lite windows; the sun (21 December, noon) and its shadows. `build_3d.py` calls it; its meshes (`chr_*`) sit beside the
plain model in the same GLB and `viewer.html` shows them only with **character** on.

- **The idea's own elements, simple blocks:** the six fins and their first-floor pilasters in the honey render; the three tall
  narrow windows of the double height in black steel; the north liwan's near-U bench with seat and back
  cushions; since R-16 the LOOSE furniture (the back liwan's curved sofa and round table, the double height's two armchairs,
  one rug over both zones) and a hanging chandelier (a point light at night), the black spandrel panel and the fixed screen's
  mullions on the living's courtyard face (no TV cabinet, no built-in bench in the back liwan); the olive and the water trough in the courtyard; the malqaf head with timber
  louvres. The bench, the loose furniture's places, the trough and the pot are read from the plans; the heights and the loose
  items are in `character.yaml` (assumed).
- **Dropped with V11's house:** the projection's colonnade, arcade and soffit, the arched windows and W3, the suite court,
  the pergola, the sunken seating and the courtyard's furniture, the outdoor TV, the enclosure, the outdoor kitchen, the TV
  wall, the mashrabiya screens, the feature walls, the coat cupboard, the yard screen, the gas cabinet, the bins, the workers' path.
- **The site** is V11's (the same placement: the builder checks it): the existing farm, the driveway, the two entrance paths,
  the parking bay, the garden.

```
python taif_house/3d/render_views.py   # every picture (headless Edge, about 16 s each); or name some: char_courtyard.png
python taif_house/3d/char_sheet.py     # output/char_sheet.png: the ten views on one sheet, two columns, with labels
```

| Picture (`output/`, 1400 × 900) | View (level cameras, eye 1.60 standing / 1.10 seated, at most 10° of tilt) |
|---|---|
| `char_aerial_ne.png`, `char_aerial_sw.png` | the two aerials |
| `char_street_north.png` | the north facade and the family entrance, from the north strip |
| `char_street_west.png` | the west facade and the guest entrance, from the driveway |
| `char_courtyard.png` | the courtyard from the north liwan's bench, looking south |
| `char_north_liwan.png` | the north liwan and its bench from the courtyard, looking north |
| `char_back_liwan.png` | the back liwan and its bench from the double height, looking south |
| `char_double_height.png` | the double height and the courtyard from the back liwan's bench, looking north |
| `char_gallery.png` | the courtyard from the first-floor east gallery |
| `char_night.png` | as `char_double_height.png`, at night, the lights on |
| `char_sheet.png` | the contact sheet |

## Nothing is typed in twice

`build_3d.py` reads the same sources as the plans and the DXFs (listed in `params.yaml`, `sources`):

| Source | What |
|---|---|
| `data/rooms_gf.csv`, `data/rooms_ff.csv` | the rooms |
| `design_gf.typ` `outline-csv-gf-floor` | the idea's outline (both floors) |
| `studies/g2_structure.typ` `<wall-lines>` | the walls of both floors |
| `presentation.typ` `gf-doors`, `gf-windows` | the ground floor's doors, openings, windows |
| `design_ff.typ` `<ff-data>` | the first floor's doors, the voids, the stair and the lift |
| `data/windows_idea.csv` | every window's place, sill and head |
| `studies/structure.typ` `<dxf-structure>` | columns, fins, added columns, the RC lift core, the shear walls SW1–SW8 |
| `studies/g7_roof.typ` `<roof-data>` | the roof |

`params.yaml` holds only the model's own numbers (levels, finish, wall and slab thickness, door heads, the views), all
assumed unless a source is named.

## Modelled

Slabs (the first floor open over the courtyard, the double-height living, the stair, the lift and the malqaf shaft; the
south court a terrace; the roof open over the courtyard and the south court), walls with their door and window openings
and glass, room plates, the structure (existing columns, the six fins and their pilasters to +7.65, the 48 added columns,
the RC lift core, **the eight RC shear walls of the south half in purple**), the roofline (copings, the south wings'
parapets, the attic screen, the malqaf head, the hatch kerb, the kids' room's roof light, the service zones).

## Not modelled

The stair's flights and the lift car (their wells are open in the first-floor slab), door leaves, arches, beams,
furniture and fixtures, the roof's walkways, outlets and ladder, the site and the yard (R-13: the outdoor counter and the
grill are removed from the design), the facade's finishes. Two doors stand in a partition inside a room (the under-stair
store, the powder room's WC compartment): the CSVs hold no such wall, so the model draws none (`doors_in_partitions`).
Existing columns are 0.25 × 0.25 squares on their points; every structural size is assumed: the engineer's.

## Files

- `build_3d.py`, `check_3d.py`, `params.yaml`: the idea (R-12).
- `output/taif_house_V11.0.glb`, `.js`, `model_summary.json`: the idea (the file names are kept; `viewer.html` loads the `.js`).
- `output/view_*.png`, `plan_gf.png`, `plan_ff.png`, `eye1–3.png`, `sun_*.png`: the idea, rendered by
  `python 3d/render_views.py <names>` (headless Edge).
- `character_3d.py`, `character.yaml`, `char_sheet.py`, `output/char_*.png`: the character study of the idea (above); V11's
  twelve other `char_*.png` are removed (they showed V11's house; they stay in V11's record).
- **V11's, NOT rebuilt, kept as they were:** `open_edges.csv` (no longer read) and `output/plan_air.png` (it shows V11's house).
