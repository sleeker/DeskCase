# OpenSCAD Workspace (`scad/`)

Parametric 3D CAD models and 2D CNC cut-sheet projections for **DeskCase**.

## Conventions

- **Units**: Millimeters (`mm`).
- **Axes**:
  - `X`: Left (`-`) to Right (`+`) across desk width (centered at `X = 0`)
  - `Y`: Front user edge (`-`) to Rear wall edge (`+`) (centered at `Y = 0`)
  - `Z`: Floor (`0` in full-desk assembly) upward (`+`)
- **Libraries Available**:
  - `workshop/scad-libs/` (`../workshop/scad-libs/workshop.scad`, `fasteners.scad`, `cnc_helpers.scad` — shared machine envelopes, fit assertions, metric bolts, and heat-set insert bosses)
  - `MCAD` (`/usr/share/openscad/libraries/MCAD`)
  - `BOSL2` (`~/.local/share/OpenSCAD/libraries/BOSL2` — `include <BOSL2/std.scad>`)

## Files

| File | Purpose |
| :--- | :--- |
| [`config.scad`](config.scad) | Single source of truth for provisional desk dimensions, material thicknesses, ATX clearances, and LowRider v4 CNC bit parameters |
| [`cnc_helpers.scad`](cnc_helpers.scad) | CNC joinery utilities (dogbone pockets, rabbeted ledges, ventilation fan/radiator cutouts) |
| [`atx_donor.scad`](atx_donor.scad) | Parametric reference envelopes for a harvested ATX motherboard tray, PCIe slot assembly, GPU, and ATX PSU |
| [`desk_concept.scad`](desk_concept.scad) | Master parametric concept assembly (stepped knee-clearance tub, flush glass top, MAGNUS-style rear cable tray, sit-stand legs) + 2D DXF panel projection mode |
| [`exports/`](exports/) | Output folder for `.dxf`, `.svg`, and `.stl` files ready for CAM / 3D printing |

## Common CLI Commands

```bash
# Render isometric 3D preview PNG (headless)
xvfb-run -a openscad -o /tmp/desk_iso.png --imgsize=1600,1000 --viewall --autocenter scad/desk_concept.scad

# Export 2D bottom CNC panel to DXF for LowRider v4 CAM
openscad -D 'export_2d_panel="bottom"' -o scad/exports/bottom_panel.dxf scad/desk_concept.scad

# Override provisional desk dimensions on the command line
xvfb-run -a openscad -D 'desk_width=1800' -D 'desk_depth=850' -o /tmp/desk_1800.png --imgsize=1600,1000 --viewall --autocenter scad/desk_concept.scad
```
