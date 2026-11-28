---
title: Glass Top & Ergonomics
category: ergonomics
status: researching
updated: 2026-11-27
tags:
  - deskcase
  - glass
  - ergonomics
---

# Glass Top & Ergonomics

The biggest challenge in any PC-in-desk is keeping your wrists low and relaxed while leaving room for thighs underneath *and* PC components inside.

## 1. The Ergonomic Stack-Up Equation

When seated comfortably, most users want:
- **Under-desk thigh clearance**: `>= 610–640 mm`
- **Top typing surface height**: `~690–740 mm`
- **Maximum allowable front edge thickness**: **`75–100 mm`** (`730 - 635 = 95 mm`!)

If the entire desk were `200 mm` thick front-to-back like an older box-style PC desk, you would either bang your knees or hike your shoulders up to an `830 mm` typing surface (even on standing legs!).

### Three Proven Solutions (Selectable in `scad/config.scad`)
1. **Stepped Knee-Zone Tub (Currently Modeled in `scad/desk_concept.scad`)**:
   - Front `220–260 mm` of depth is only `~85–95 mm` tall (plenty of room for front I/O, LED accent lighting, SSDs, or flat cable runs).
   - Steps down to `185–200 mm` behind your knees where the [[atx-donor-parts|motherboard, PSU, and radiators]] sit!
2. **Horizontal GPU on PCIe Riser (`Ultra-Slim Full-Depth Tub`)**:
   - Laying the GPU flat on a PCIe Gen 4/5 riser + laying the ATX PSU flat (`86 mm` tall) + AIO liquid cooler or low-profile cooler lets the *entire* PC bay shrink to `~125–135 mm` external thickness!
3. **Center Knee Cutout / Split Left-Right Bays**:
   - Thin center bridge (`~60 mm`) over the user's lap, with deeper `200 mm` left and right pods (e.g., PC on right showcase pod, PSU/radiators/storage on left pod).

---

## 2. Tempered Glass Specifications & Sourcing Tips

- **Always Tempered**: Annealed float glass is dangerous for a desktop; **tempered (toughened) safety glass** is ~4–5× stronger and crumbles into dull cubes if ever impacted. **Tempered glass cannot be cut or drilled after tempering** — finalize dimensions in OpenSCAD *before* ordering glass (or buy a stock tempered tabletop first and let `scad/config.scad` build the desk around it!).
- **Recommended Thickness**:
  - **`8 mm` (`5/16"`)** tempered glass for clear spans up to `~600 mm` deep supported continuously on 4 sides (with central divider ribs optional).
  - **`10 mm` (`3/8"`)** tempered glass if spanning wide unsupported openings (`> 1200 mm × 650 mm`) or resting heavy items directly on the glass.
- **Tint Options**:
  - **Low-Iron (Starphire / Ultra-Clear)**: Zero green edge cast; crystal-clear view of RGB/components even when internal LEDs are dim.
  - **Light Grey / Euro Bronze Smoke (DK-02 / MAGNUS aesthetic)**: Hides dust and cables cleanly when the PC is off, then glows dramatically when internal ARGB strips turn on!
- **Service Access**:
  - Suction-cup glass lifters (`2× heavy-duty vacuum cups` stored under the desk or in a drawer) are cleaner, stronger, and safer than drilling hinge holes into tempered glass.
  - Line the CNC rabbet ledge with `2 mm` closed-cell neoprene/EPDM foam tape + silicone bumpers around the vertical perimeter (`1.5 mm` gap per side so wood seasonal movement never pinches the glass!).
