// ============================================================================
// LowRider v4 CNC Joinery & Cutout Helpers (scad/cnc_helpers.scad)
// ============================================================================

include <config.scad>

// 2D rectangle with dogbone corner reliefs along the X or Y axis so square
// tabs, tenons, or ATX sheet-metal brackets seat flush after routing with a round endmill.
module dogbone_rect_2d(size = [100, 18], bit_dia = cnc_bit_dia, axis = "x", center = true) {
    w = size[0];
    h = size[1];
    r = bit_dia / 2;
    offset_xy = center ? [0, 0] : [w / 2, h / 2];

    translate(offset_xy) {
        union() {
            square([w, h], center = true);
            for (sx = [-1, 1], sy = [-1, 1]) {
                dx = (axis == "x") ? (w / 2 - r * 0.7071) : (w / 2);
                dy = (axis == "y") ? (h / 2 - r * 0.7071) : (h / 2);
                translate([sx * dx, sy * dy])
                    circle(d = bit_dia, $fn = 28);
            }
        }
    }
}

// Standard 120mm or 140mm PC fan / radiator cutout pattern (2D) for CNC routing
// in wood bottom/rear panels or 3mm aluminum radiator mounting plates.
module fan_mount_cutout_2d(fan_size = 120, count = 3, spacing = 120, screw_dia = 4.5) {
    hole_pitch = (fan_size == 140) ? 125 : 105;
    bore_dia   = fan_size - 6;
    total_span = (count - 1) * spacing;

    for (i = [0 : count - 1]) {
        cx = -total_span / 2 + i * spacing;
        translate([cx, 0]) {
            circle(d = bore_dia, $fn = 64);
            for (sx = [-1, 1], sy = [-1, 1]) {
                translate([sx * hole_pitch / 2, sy * hole_pitch / 2])
                    circle(d = screw_dia, $fn = 24);
            }
        }
    }
}
