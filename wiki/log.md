---
title: Engineering & Injest Log
category: meta
status: researching
updated: 2026-11-28
tags:
  - deskcase
  - log
---

# Engineering & Injest Log

Chronological record of design sessions, decisions, CAD updates, and `injest/` triage runs.

---

## 2026-11-28 — Local Checkout Setup & `workshop` Submodule Integration

- **Cloned locally** to `/home/stark/Projects/DeskCase` (replacing cloud-only remote setup) and attached [`sleeker/workshop`](https://github.com/sleeker/workshop) as a Git submodule at `workshop/`.
- **Confirmed exact shop machine envelopes**:
  - **LowRider v4 CNC**: **`1200 × 2400 mm`** sheet capacity (`1170 × 2370 mm` safe nested area, `~80 mm` Z) — confirms full-length `1500–2000 mm` desk panels can be routed in one continuous piece without splicing.
  - **Bambu Lab A1**: **`256 × 256 × 256 mm`** (`0.4 mm` nozzle, PLA/PETG/TPU) — available for modular cable management clips, grommets, brackets, fan ducts, and CNC jigs.
- **Wired OpenSCAD & Antigravity rules**: Included `workshop/scad-libs/workshop.scad` in `scad/config.scad`, added `assert_fits_lowrider_v4()` check in `scad/desk_concept.scad`, added `.agents/rules/workshop-constraints.md`, `.agents/skills.json`, and `scripts/export-cad.sh`.

---

## 2026-11-27 — Initial Workspace, Parametric CAD Skeleton & Seed Wiki

- **Workspace initialized** with `scad/` (parametric OpenSCAD + LowRider v4 CNC helpers), `wiki/` (flat Obsidian vault), and `injest/` (raw upload inbox).
- **Project parameters captured**:
  - Inspired by **Lian Li DK-02** (internal PC case + glass desktop) and **Secretlab MAGNUS Pro** (motorized sit-stand + rear hinged cable tray + magnetic/modular QoL).
  - Fabricated using a **LowRider v4 CNC** across wood, aluminum, steel, and harvested parts from a gutted ATX case.
  - Desk footprint and off-the-shelf standing desk legs remain undecided (`status: researching` in [[open-questions]] and [[standing-desk-legs]]).
- **Initial OpenSCAD concept** created in `scad/desk_concept.scad` demonstrating a stepped slim front knee-clearance zone + deeper rear PC chassis bay + rear hinged cable trough + 2D DXF CNC cut-sheet projection.
