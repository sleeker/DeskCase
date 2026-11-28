---
title: Open Questions & Decision Tracker
category: meta
status: researching
updated: 2026-11-27
tags:
  - deskcase
  - decisions
  - todo
---

# Open Questions & Decision Tracker

Active decisions to resolve through Q&A discussions and `../injest/` research before cutting final parts on the [[cnc-fabrication-lowrider-v4|LowRider v4 CNC]].

## Priority 1 — Architecture & Footprint Drivers

1. **Overall Desk Width & Depth** (`desk_width`, `desk_depth` in `scad/config.scad`)
   - *Room constraint*: What is the max width/depth of the room spot (and doorway clearance if assembled before moving)?
   - *Benchmarks*: Lian Li DK-02 (`1250 × 800 mm`), MAGNUS Pro (`1500 × 700 mm`), MAGNUS Pro XL (`1770 × 800 mm`).
   - *CNC bed check*: What is the exact X × Y cutting envelope of your LowRider v4 setup (`4'×8'` full sheet vs. smaller table)?

2. **Motorized Standing Desk Legs** ([[standing-desk-legs]])
   - 2-leg C-frame vs. 4-leg quad-motor (e.g., Apex Pro / E7Q) vs. independent OEM columns (Linak)?
   - Will legs mount under **outer side wings** (keeping sitting height low while the center PC tub hangs between them) or under the bottom of the full tub?

3. **Glass Sourcing Strategy** ([[glass-top-and-ergonomics]])
   - Order custom-cut tempered glass (`8 mm` or `10 mm`, low-iron clear vs. grey tint) to fit our CAD design, **or** source an off-the-shelf tempered glass panel first and parameterize the desk around its exact dimensions?
   - Full-width glass (minus rear cable tray) vs. centered glass window flanked by solid wood left/right speaker/mouse wings?

## Priority 2 — Internal PC & Cooling Layout

4. **GPU Orientation & Tub Depth** ([[atx-donor-parts]])
   - Upright GPU directly in motherboard slot (`~195 mm` exterior tub height) vs. horizontal GPU on PCIe riser (`~130–140 mm` ultra-slim tub height)?
5. **Donor ATX Case Details**
   - Once gutted, measure the exact harvested motherboard tray + rear PCIe assembly (`W × D × H`) and drop photos/dimensions into `../injest/`.
6. **Cooling Topology**
   - Air cooling vs. AIO (`240/360 mm`) vs. custom open loop?
   - Bottom filtered intake -> rear/side exhaust (keeps warm exhaust completely away from user's knees and monitors!).
7. **Single PC vs. Dual System**
   - Dedicated single ATX flagship rig, or space reserved for a secondary Mini-ITX / home-server / NAS node like the original DK-02?
