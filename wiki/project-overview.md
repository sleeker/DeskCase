---
title: Project Overview
category: meta
status: researching
updated: 2026-11-27
tags:
  - deskcase
  - overview
---

# Project Overview

**DeskCase** is a custom-fabricated sit-stand PC-in-desk designed around two primary inspirations (see [[reference-designs]]):

1. **Lian Li DK-02**: Integrated full-size PC chassis inside the desktop enclosure, showcased under a flush tempered glass surface.
2. **Secretlab MAGNUS Pro**: Motorized height adjustability paired with best-in-class quality-of-life details — full-length rear hinged cable management trough, clean single-cable power column routing, monitor arm compatibility, and magnetic cable/accessory organization (see [[cable-management-and-qol]]).

![Initial Parametric Concept](assets/desk-concept-initial.png)

## Hybrid Material & Build Strategy

Rather than bending an all-aluminum monocoque (which requires an industrial press brake), DeskCase uses each material where it shines:

| Material / Source | Role in DeskCase | Fabrication Method |
| :--- | :--- | :--- |
| **Wood (Plywood / Hardwood)** | Structural stepped tub, exterior side cheeks, rabbeted framing, acoustic damping | Routed on [[cnc-fabrication-lowrider-v4\|LowRider v4 CNC]] |
| **Gutted ATX Case Parts** | Pre-aligned motherboard standoff tray + rear I/O + PCIe slot assembly, PSU bezel, front I/O, power/reset switches | Harvested from donor chassis ([[atx-donor-parts]]) |
| **Aluminum (Sheet / Angle / Extrusion)** | Perimeter glass support ledge, radiator/fan mounting plates, custom I/O bezels, stiffening rails | Milled/drilled on LowRider v4 CNC + standard miter cuts |
| **Steel** | Ready-made motorized lifting columns ([[standing-desk-legs]]), hidden steel strips under veneer/paint for MAGNUS-style magnetic accessories | Off-the-shelf + bolt-in |
| **Tempered Glass** | Flush showcase top panel over PC bay ([[glass-top-and-ergonomics]]) | Custom cut & tempered (or DeskCase sized to stock tempered panel) |

## Undecided Core Parameters

Tracked in [[open-questions]] and parameterized in `../scad/config.scad`:
- **Overall width & depth** (`desk_width`, `desk_depth`)
- **Off-the-shelf standing desk leg model** (`leg_*` parameters)
- **Glass panel dimensions & thickness** (`8mm` vs `10mm` low-iron tempered)
- **Single-system vs. dual-system (ATX + ITX) & air vs. liquid cooling**
