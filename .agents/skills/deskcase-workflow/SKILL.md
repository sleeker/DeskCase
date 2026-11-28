---
name: deskcase-workflow
description: Workflow for DeskCase CAD modeling in scad/ (OpenSCAD + LowRider v4 CNC DXF/STL exports), triaging raw uploads in injest/, and maintaining the flat Obsidian knowledge base in wiki/.
---
# DeskCase Workflow Skill

Use this skill whenever working on the **DeskCase** repository (`sleeker/DeskCase`): designing OpenSCAD parts, preparing CNC cut files for the LowRider v4, answering hardware/ergonomic/fabrication questions, or processing files from `injest/` into `wiki/`.

## 1. Flat Obsidian Wiki (`wiki/`)

1. **Flat Structure Only**: Store every wiki note directly at `wiki/<kebab-case-slug>.md`. Never create topic subdirectories inside `wiki/` (only `wiki/.obsidian/` and `wiki/assets/` are permitted).
2. **Wikilinks & Frontmatter**:
   - Start notes with YAML frontmatter (`title`, `category`, `status`, `updated`, `tags`).
   - Cross-link notes with bare Obsidian wikilinks: `[[standing-desk-legs]]`, `[[atx-donor-parts]]`, etc.
3. **Continuous Capture**:
   - Whenever you and the user brainstorm ideas, evaluate parts, calculate clearances, or settle design questions, record the distilled knowledge in `wiki/`.
   - Update `wiki/index.md` whenever notes are created or change status, and append a dated summary entry to `wiki/log.md`.

## 2. Raw Inbox (`injest/`)

When the user uploads files to `injest/` or asks to process `injest/`:
1. Inspect all files in `injest/` (ignoring `README.md` and `processed/`).
2. Extract dimensions, constraints, pros/cons, and compatibility impacts (especially leg crossbar clearance, knee height, glass thickness/span, cooling airflow, and CNC machinability).
3. Synthesize into new or existing flat notes in `wiki/`, update `wiki/index.md` and `wiki/log.md`, and flag or update affected parameters in `scad/config.scad`.
4. Move processed files from `injest/` into `injest/processed/` (and copy any visual diagrams worth embedding into `wiki/assets/`).

## 3. OpenSCAD & LowRider v4 CNC (`scad/`)

1. **Parametric First**: Keep shared dimensions (desk width/depth, sheet thicknesses, glass thickness, leg mounting footprint, CNC bit diameter) in `scad/config.scad`.
2. **CNC Manufacturability**:
   - Add dogbone/T-bone corner reliefs (`cnc_helpers.scad`) sized to `cnc_bit_dia` on internal pockets/mortises receiving square tabs or brackets.
   - Support 2D `projection()` exports to `.dxf` / `.svg` in `scad/exports/` for sheet routing on the LowRider v4 CNC.
3. **Headless Verification**:
   - Compile and check every edited `.scad` file with `openscad` CLI.
   - Render PNG previews via `xvfb-run -a openscad -o /tmp/preview.png --imgsize=1600,1000 --viewall --autocenter <file.scad>` and inspect them with `view_file`.
