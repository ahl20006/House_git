# 3D model · Taif / Palm House · V11-idea (R-12, 24 Dec 2026; the design frozen in R-13 / R-14, 28 Dec 2026; the owner's decisions of R-15, 29 Dec 2026)

**R-12 (owner): this folder now holds the model of THE IDEA** (branch `idea-ne-corner`). Until R-12 it held V11's model
(the 1.55 m projection on a colonnade, the suite court and its ladder, the enclosure W3, the outdoor kitchen, the character
study). V11's model, its `params.yaml` and its long README are V11's record: branches `work` / `main` and the V11 tags.

## Run

```
python taif_house/3d/build_3d.py      # writes 3d/output/: the GLB, the viewer's data, model_summary.json
python taif_house/3d/check_3d.py      # ends with "ALL 3D CHECKS PASSED (36 checks)"
python taif_house/tools/check_idea.py # runs both, with the documents and the DXFs
```

Open `3d/viewer.html` in a browser (it works from the file, no server). Needs: `pip install trimesh shapely numpy pyyaml
mapbox_earcut`, and `typst` on PATH.

## The interactive viewer (final-3, 29 Dec 2026)

`3d/viewer/index.html`: the owner's orbit model (floors, hide roof, section cuts, labels, eight preset views, the sun for Taif),
built from the same frozen files by `3d/viewer/build_viewer.py`; checked and photographed by `3d/viewer/shots.py`
(`3d/viewer/shots/`). See `3d/viewer/README.md`. `3d/viewer.html` (below) stays the plain check model.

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
- **V11's, NOT rebuilt, kept as they were:** `character_3d.py`, `character.yaml` (the character style study),
  `open_edges.csv` (no longer read), `output/char_*.png` and `output/plan_air.png` (they show V11's house).
