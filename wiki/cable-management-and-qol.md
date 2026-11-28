---
title: Cable Management & Quality-of-Life Features
category: qol
status: researching
updated: 2026-11-27
tags:
  - deskcase
  - qol
  - cable-management
  - magnus-pro
---

# Cable Management & Quality-of-Life Features

Inspired by the **Secretlab MAGNUS Pro** ([[reference-designs]]), DeskCase treats cable routing, monitor mounting, and daily usability as first-class structural features rather than afterthoughts.

## 1. Full-Width Rear Hinged Cable Trough

- **Geometry**: Rear `110–130 mm` of the desk (`rear_cable_tray_depth` in `scad/config.scad`) forms a dedicated steel/wood trough running the full width behind the tempered glass bulkhead.
- **Flip-Up Rear Cover**: Hinged along the back edge with a continuous `20–25 mm` front slot so monitor power/DP cables, speaker wires, webcam leads, and desk-lamp cords drop straight down anywhere along the desk.
- **Monitor Arm Safe Zone**: Because you **cannot** clamp a monitor C-clamp onto [[glass-top-and-ergonomics|tempered glass]], the solid structural bulkhead / rear lip inside the cable trough is engineered specifically to take heavy dual/ultrawide monitor arm clamps (`18 mm` birch + steel backing plate), completely hiding the clamp jaws under the hinged lid!

## 2. Internal PC-to-Trough Pass-Throughs

- Brush-lined or TPU-grommeted CNC slots in the rear PC bay bulkhead let DisplayPort/HDMI, USB peripherals, audio, and PC mains power pass *internally* straight from the [[atx-donor-parts|motherboard rear I/O and PSU]] into the hidden cable trough — zero external cables hanging off the back of your PC!

## 3. Single-Cord Sit-Stand Column Power

- Mount a rack-style metal surge PDU (with master switch + optional smart energy monitoring plug) inside the rear cable trough.
- Every desktop device (PC PSU, 2–3 monitors, phone charger, DAC/amp, lighting PSU) plugs in *inside* the moving desk.
- Only **one heavy-gauge IEC / mains power cord** (plus optional Cat6A Ethernet) exits down one [[standing-desk-legs|lifting column]] inside a magnetic vertical cable spine or weighted umbilical chain.

## 4. Hidden Magnetic Ecosystem

- Route `1.5 mm` shallow pockets on the [[cnc-fabrication-lowrider-v4|LowRider v4 CNC]] under the wooden front/side border rails (or top of the rear hinged lid) and epoxy in `1.2 mm` ferromagnetic steel strips before veneering/finishing.
- Allows Secretlab-style magnetic cable anchors, magnetic headphone hooks under the front cheeks, and magnetic controller/tool docks without visible screws!

## 5. Additional QoL Ideas Worth Exploring

- **Flush Front Control Pod**: Unified aluminum CNC faceplate housing:
  1. Standing desk up/down + 4 memory presets + height OLED
  2. PC power/reset + white/amber status ring
  3. High-speed front `USB-C` (`20 Gbps` / PD) + `2× USB-A` + `3.5 mm` combo jack
- **Quick-Slide Bottom Dust Filters**: Magnetic/track-mounted mesh filters under the bottom intake fan banks that slide forward/sideways for 10-second vacuuming without crawling under the desk.
- **Diffused Dual-Zone Lighting**:
  - *Internal showcase ARGB*: Angled aluminum LED channels tucked under the glass overhang so you see lit PC hardware, **not** raw LED hotspots reflected in the glass.
  - *Rear bias ambient light*: Warm/RGBW strip on the rear wall of the cable trough washing the room wall behind the monitors.
