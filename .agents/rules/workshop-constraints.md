# Workshop Hardware & CAD Constraints

This project (`DeskCase`) builds physical parts using the hardware documented in `workshop/`. Keep `workshop/` read-only unless explicitly updating shop equipment specs; write all project CAD (`scad/*.scad`), manufacturing exports (`scad/exports/`), wiki notes (`wiki/`), and `BOM.md` files into this repository.

## Mandatory Pre-Design Checks

1. **Read Workshop Specs Before Sizing Parts or Writing CAD**:
   - Read `workshop/machines/lowrider-v4-cnc.md`, `workshop/machines/bambu-lab-a1.md`, and `workshop/materials/reference-tolerances.md` before sizing panels, brackets, fasteners, or joints.
2. **Enforce Machine Envelopes**:
   - **LowRider v4 CNC**: Max `1200 × 2400 mm` sheet (`1170 × 2370 mm` recommended net nesting area with `15 mm` edge margin, `~80 mm` Z). Call `assert_fits_lowrider_v4([x, y, z], "name")` from `workshop/scad-libs/workshop.scad`.
   - **Bambu Lab A1 (FDM)**: Max `256 × 256 × 256 mm`, `0.4 mm` nozzle, PLA/PETG/TPU only (no open-frame ABS/ASA/PC/PA). Call `assert_fits_bambu_a1([x, y, z], "name")` for 3D-printed cable management, fan ducts, sensor mounts, grommets, and routing jigs.
3. **CNC & 3D Print Geometry Rules**:
   - Reuse `workshop/scad-libs/workshop.scad`, `workshop/scad-libs/fasteners.scad` (metric clearances, counterbores, hex nut traps, heat-set insert bosses), and `scad/cnc_helpers.scad` / `workshop/scad-libs/cnc_helpers.scad`.
   - All internal CNC joinery corners receiving square tabs or brackets must include dogbone or T-bone reliefs sized to `cnc_bit_dia` (`6.35 mm` / `1/4"` for wood, `3.175 mm` / `1/8"` for aluminum/fine detail).
   - Always parameterize `wood_panel_thickness` / `alu_plate_thickness` in `scad/config.scad` rather than hardcoding nominal stock thickness.
4. **Deliverables Structure**:
   - Keep parametric OpenSCAD source files in `scad/`, generated `.dxf`/`.svg`/`.stl` artifacts in `scad/exports/`, and maintain `BOM.md` when hardware selections lock in.
