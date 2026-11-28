---
title: LowRider v4 CNC Fabrication Guide
category: cnc
status: researching
updated: 2026-11-28
tags:
  - deskcase
  - cnc
  - lowrider-v4
---

# LowRider v4 CNC Fabrication Guide

Having a **V1 Engineering LowRider v4 CNC** configured for **`1200 × 2400 mm` full sheets** (`1170 × 2370 mm` net nested area with `15 mm` perimeter margin, `~80 mm` Z; full specs in `workshop/machines/lowrider-v4-cnc.md`) unlocks full-desk-scale single-piece joinery across plywood, hardwood, acrylic, and sheet aluminum—paired with the **Bambu Lab A1 (`256 × 256 × 256 mm`)** (`workshop/machines/bambu-lab-a1.md`) for 3D-printed drilling/routing jigs, cable grommets, and fan shrouds.

## Design-for-CNC Rules Used in `scad/`

### 1. Dogbone & T-Bone Inside Corners
A round endmill (`1/4"` / `6.35 mm` for wood; `1/8"` / `3.175 mm` for aluminum) cannot cut a sharp 90° internal pocket corner.
- All mortises, tab slots, and rectangular bracket pockets in `scad/` use `dogbone_rect_2d()` from `scad/cnc_helpers.scad`.
- Where cosmetics matter (visible exterior joints or the top glass rabbet), hide dogbones in blind half-blind dadoes on the underside, or round the mating tab corners to match the bit radius (`R = 3.2 mm`).

### 2. Torsion-Box Rigidity Without Sag
A `1500–1800 mm` wide desk with a large central cutout for glass has **no solid wooden top skin** to resist sagging!
- **Solution**: Design the front fascia, stepped riser wall, internal divider ribs, and rear cable-trough bulkhead with interlocking CNC tab-and-slot joinery (`18 mm` Baltic birch plywood + glue + pocket screws/threaded inserts), reinforced along the front glass span by a hidden steel/aluminum angle or square tube (`25 × 25 × 3 mm`).

### 3. Routing the Flush Glass Rabbet
- The LowRider v4 can pocket a dead-accurate perimeter step (`glass_thickness + gasket_compressed_thickness`, e.g., `8 mm glass + 1.5 mm EPDM/silicone strip = 9.5 mm` pocket depth) around the upper rim so the [[glass-top-and-ergonomics|tempered glass]] sits completely flush with the wood surround.
- Corner radius of the glass panel (typically `R5` or `R10` safety dub/radius from the glass shop) can be matched directly in the OpenSCAD pocket path!

### 4. Milling Aluminum on the LowRider v4
Great candidates for `2–3 mm` `5052` or `6061-T6` aluminum plates on the LowRider v4:
- Triple `120 mm` / `140 mm` radiator & fan mounting plates (`fan_mount_cutout_2d()` in `scad/cnc_helpers.scad`)
- Front I/O + standing-desk controller bezel
- Pass-through bulkhead grommet plates between the PC bay and [[cable-management-and-qol|rear cable trough]]
- **CAM Tips**: Single-flute Carbide `O-flute` (`3.175 mm` / `1/8"`), shallow DOC (`0.3–0.5 mm`) or adaptive/trochoidal slotting in Estlcam/Fusion, chip clearing via air blast / IPA mist, and blue-tape + CA glue (or screw-tab) workholding on a spoilboard.

## OpenSCAD -> LowRider v4 CAM Pipeline

1. Parameterize the 3D assembly in `scad/`.
2. Export flat 2D panels via OpenSCAD `projection()` to `.dxf` or `.svg` in `scad/exports/`.
3. Import `.dxf` into **Estlcam** (or VCarve / Fusion 360) -> assign inside holes, pockets, holding tabs, and outside perimeter toolpaths -> export Marlin/FluidNC `.gcode` for the LowRider v4.
