---
title: Harvesting Parts from a Gutted ATX Case
category: pc-chassis
status: researching
updated: 2026-11-27
tags:
  - deskcase
  - atx
  - donor-case
---

# Harvesting Parts from a Gutted ATX Case

Salvaging precision-stamped sheet metal from an old ATX tower saves hours of fussy tolerancing — ATX PCIe slot spacing relative to motherboard standoffs has sub-millimeter tolerances (`±0.25 mm`) that a factory stamping gives you for free.

## High-Value Parts to Harvest Together

### 1. Motherboard Tray + Rear I/O Cutout + 7-Slot PCIe Assembly (Keep as ONE Piece!)
- **Crucial Tip**: Drill out the spot welds / pop rivets holding the motherboard tray *and* the rear panel (I/O shield opening + PCIe expansion slots) to the outer case frame **without separating the tray from the rear PCIe wall**.
- Keeping that L-shaped steel assembly intact guarantees:
  - Every ATX / mATX / ITX brass standoff aligns with the motherboard.
  - The rear motherboard I/O shield snaps straight in.
  - GPU brackets drop cleanly into the PCIe thumbscrew rail with zero sag or twist.
- **Slide-Out / Lift-Out Upgrade**: Bolt aluminum angle rails or low-profile drawer slides to the CNC wood floor (`scad/atx_donor.scad`) so the entire donor tray lifts or slides out for easy PC builds/upgrades.

### 2. PSU Mounting Bezel / Plate
- Cut or unbolt the rear ATX PSU rectangular frame (with the standard asymmetric 4-hole #6-32 pattern).
- Or mill an exact `3 mm` aluminum ATX PSU adapter plate on the [[cnc-fabrication-lowrider-v4|LowRider v4 CNC]]!
- **Height Saver**: Lay the ATX PSU on its `150 mm` wide side (`86 mm` vertical height instead of `150 mm`) to save `64 mm` of desk thickness!

### 3. Front Panel Switch & I/O Harness
- Power switch, reset switch, HDD/power LED leads (`2.54 mm` DuPont headers).
- USB 3.0 (`19-pin`), USB-C (`Key-A 20-pin`), and HD Audio front-panel PCB block — can be flush-mounted into a CNC-pocketed wood/aluminum faceplate along the front edge right next to the sit-stand height controller.

### 4. Storage Sleds & Dust Filters
- `2.5"` SSD / `3.5"` HDD vibration-damped trays.
- Magnetic PVC mesh fan dust filters (great templates or direct reuse under bottom intake fans).

## Orientation & Clearance Checklist (Once Donor Case Is Chosen)

Drop photos + caliper measurements of the harvested tray into `../injest/` to lock in `scad/config.scad`:
1. Overall tray footprint (`atx_tray_w × atx_tray_d`) and rear PCIe wall height.
2. **Vertical GPU vs. Riser Cable**:
   - *Upright card in motherboard slot*: Needs `~155–170 mm` internal Z height (including stiff `12V-2x6` power cable bend radius beneath the [[glass-top-and-ergonomics|tempered glass]]!).
   - *Horizontal GPU on PCIe Gen 4/5 riser*: Lets the entire PC bay shrink to `~105–120 mm` internal Z height **and** points the GPU fans/shroud straight up toward the glass showcase!
3. Internal motherboard rear I/O access: Leave `~80–100 mm` inside the tub behind the motherboard I/O shield for DisplayPort, USB, and Ethernet plugs to turn gently into the [[cable-management-and-qol|rear cable trough]].
