# DeskCase

Custom sit-stand PC-in-desk build combining the showcase internal PC chassis and tempered glass top of the **Lian Li DK-02** with the motorized height adjustability, integrated cable management, and quality-of-life ecosystem of the **Secretlab MAGNUS Pro**.

Fabricated using the shop hardware documented in the [`workshop/`](workshop/) submodule: a **V1 Engineering LowRider v4 CNC (`1200 × 2400 mm` full-sheet capacity)** and a **Bambu Lab A1 (`256 × 256 × 256 mm` FDM 3D printer)**, across sheet wood/hardwood, aluminum, steel, 3D-printed brackets/cable guides, and harvested structural parts from a gutted donor ATX case.

> **Cloning Note**: Clone with `--recurse-submodules` (or run `git submodule update --init --recursive`) so `workshop/` is populated.

---

## Workspace Structure

```text
DeskCase/
├── AGENTS.md          # AI collaborator rules for CAD, injest, and flat wiki workflows
├── .agents/           # Antigravity rules (workshop-constraints.md) & skills (deskcase-workflow, workshop-cad)
├── workshop/          # Git submodule: machine specs (LowRider v4, Bambu Lab A1) & shared scad-libs/
├── scripts/           # Helper scripts (export-cad.sh for batch DXF/STL generation)
├── injest/            # Raw inbox: drop links, datasheets, sketches, photos, and rough ideas here
│   └── processed/     # Archived raw inputs after knowledge is synthesized into wiki/
├── scad/              # Parametric OpenSCAD 3D models, assemblies, and 2D CNC projections
│   ├── config.scad        # Master parametric dimensions & material thicknesses
│   ├── cnc_helpers.scad   # LowRider v4 CNC helpers (dogbone reliefs, kerf/panel utilities)
│   ├── atx_donor.scad     # Donor ATX tray, PCIe bracket, PSU & GPU clearance envelopes
│   ├── desk_concept.scad  # Master parametric concept assembly & 2D CNC cut-sheet mode
│   └── exports/           # Generated DXF / SVG / STL fabrication outputs
└── wiki/              # Flat Obsidian vault capturing research, Q&A discussions, and decisions
    ├── index.md           # Master catalog / Map of Content
    └── log.md             # Chronological engineering & injest log
```

---

## Core Workflows

### 1. Dropping Raw Material (`injest/`)
Upload datasheets, leg frame manuals, measurements, bookmarks, images, or brainstorm notes into [`injest/`](injest/). Ask the AI to process `injest/` to categorize and distill those inputs into interlinked notes in [`wiki/`](wiki/).

### 2. Knowledge Base (`wiki/`)
[`wiki/`](wiki/) is configured as a **flat Obsidian vault** (all `.md` notes live directly in `wiki/` with `[[wikilinks]]` and YAML frontmatter). Open `wiki/` as a vault in Obsidian and start at [`wiki/index.md`](wiki/index.md).

### 3. Parametric CAD & CNC (`scad/`)
All dimensions are parameterized in [`scad/config.scad`](scad/config.scad) so undecided choices (overall desk footprint, sit-stand leg frame geometry, glass size) can be updated in one place.

```bash
# Headless syntax/CSG check + isometric PNG preview
xvfb-run -a openscad -o /tmp/preview.png --imgsize=1600,1000 --viewall --autocenter scad/desk_concept.scad

# Export 2D DXF profile for LowRider v4 CNC CAM (e.g., Estlcam)
openscad -D 'export_2d_panel="bottom"' -o scad/exports/bottom_panel.dxf scad/desk_concept.scad
```