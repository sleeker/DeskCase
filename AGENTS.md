# AGENTS.md — DeskCase AI Collaborator Guide

You are collaborating on **DeskCase**: a custom motorized sit-stand PC-in-desk inspired by the **Lian Li DK-02** (internal PC chassis + tempered glass top) and the **Secretlab MAGNUS Pro** (sit-stand height adjustability + rear full-width hinged cable trough + clean column power routing + magnetic/modular QoL features).

## Fabrication Context (`workshop/` Submodule)

Always check [`workshop/`](workshop/) before sizing parts, choosing fasteners, or writing OpenSCAD code (treat `workshop/` as read-only reference context unless explicitly asked to update shop specs):

- **Primary CNC**: **V1 Engineering LowRider v4 CNC** — **`1200 × 2400 mm`** full-sheet working envelope (`1170 × 2370 mm` net nested area with `15 mm` edge margin, `~80 mm` Z; see [`workshop/machines/lowrider-v4-cnc.md`](workshop/machines/lowrider-v4-cnc.md)). Handles full-width single-piece desk panels up to `2400 mm` wide without lengthwise splices, plus light `2–3 mm` aluminum plate milling.
- **3D Printer**: **Bambu Lab A1** — **`256 × 256 × 256 mm`** FDM build volume (`0.4 mm` nozzle, PLA/PETG/TPU; see [`workshop/machines/bambu-lab-a1.md`](workshop/machines/bambu-lab-a1.md)). Ideal for custom cable routing clips, magnetic MAGNUS-style cable anchors, fan/radiator shrouds, pass-through grommets, alignment jigs, and bezel housings.
- **Shared OpenSCAD Libraries**: Import [`workshop/scad-libs/workshop.scad`](workshop/scad-libs/workshop.scad) (included automatically via `scad/config.scad`), [`workshop/scad-libs/fasteners.scad`](workshop/scad-libs/fasteners.scad) (metric bolts, counterbores, hex traps, heat-set insert bosses), and [`workshop/materials/reference-tolerances.md`](workshop/materials/reference-tolerances.md).
- **Materials**: Wood (plywood/hardwood), aluminum sheet/extrusion/angle, steel brackets, PETG/PLA/TPU 3D prints, tempered glass top, and **salvaged parts from a gutted donor ATX case** (motherboard tray + rear I/O + PCIe slot assembly, PSU bracket, front I/O, power/reset switches).
- **Undecided Parameters**: Exact desk width/depth and off-the-shelf motorized standing desk leg frame are still being researched. Keep designs **parametric** so nothing has to be redrawn from scratch when dimensions lock in.

---

## Repository Conventions

### 1. `scad/` — OpenSCAD Parametric Models
- Place all OpenSCAD `.scad` files in `scad/`.
- **Units**: Millimeters (`mm`) everywhere.
- **Parametric Single Source of Truth**: Keep shared dimensions, tolerances, CNC endmill diameter, and material thicknesses in `scad/config.scad`. Avoid hardcoded magic numbers in part geometry.
- **CNC Design-for-Manufacturing (LowRider v4)**:
  - Inside corners that receive rectangular tabs, tenons, or ATX brackets must include **dogbone or T-bone fillets** sized to `cnc_bit_dia` (default `6.35` mm / 1/4" endmill, or `3.175` mm / 1/8" endmill for aluminum/detail passes).
  - Provide 2D `projection(cut = ...)` modes so flat panels can be exported directly to `.dxf` or `.svg` in `scad/exports/` for CAM (Estlcam / VCarve / Fusion).
- **Verification**: Whenever creating or editing `.scad` files, run `openscad` CLI to verify zero syntax/CSG warnings and render headless PNG previews via `xvfb-run -a openscad` so you can visually inspect geometry before presenting changes.

### 2. `wiki/` — Flat Obsidian Wiki
- **Strictly Flat Hierarchy**: Every wiki note lives directly inside `wiki/<kebab-case-slug>.md`. Do **not** create nested topic folders inside `wiki/` (only `.obsidian/` and an optional `wiki/assets/` folder for embedded images/diagrams are allowed).
- **Obsidian Linking & Frontmatter**:
  - Use YAML frontmatter at the top of every note:
    ```yaml
    ---
    title: Note Title
    category: structure | pc-chassis | cooling | ergonomics | legs | qol | cnc | reference | meta
    status: seed | researching | decided | archived
    updated: YYYY-MM-DD
    tags:
      - deskcase
    ---
    ```
  - Link between notes using bare Obsidian wikilinks: `[[note-slug]]` or `[[note-slug|Display Text]]`.
- **Living Memory**:
  - When the user asks questions, explores tradeoffs, or makes decisions in chat, capture the distilled insights, pros/cons, and action items into the relevant `wiki/` notes.
  - Keep `wiki/index.md` updated whenever a note is added, renamed, or changes status.
  - Append a brief dated entry to `wiki/log.md` after substantive research updates, design decisions, or `injest/` runs.

### 3. `injest/` — Raw Upload & Triage Inbox
- The user drops unorganized files, links, datasheets, screenshots, sketches, dimensions, and raw brainstorms into `injest/`.
- When asked to process `injest/` (or when new files are found in `injest/`):
  1. Read and analyze every unprocessed item in `injest/` (excluding `injest/README.md` and `injest/processed/`).
  2. Discuss key takeaways, compatibility checks (e.g., leg crossbar clearance vs PC tub depth, glass thickness vs span), and new ideas with the user.
  3. Create or update the relevant flat notes in `wiki/` and update `wiki/index.md` + `wiki/log.md`.
  4. If dimensions or part specs change CAD assumptions, update or note them in `scad/config.scad`.
  5. Move processed raw files into `injest/processed/` (preserving filenames, or copying visual assets needed by notes into `wiki/assets/`).
