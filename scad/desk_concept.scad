// ============================================================================
// DeskCase Master Parametric Concept Assembly (scad/desk_concept.scad)
// Combines:
//   - Lian Li DK-02 style internal PC bay + flush tempered glass top
//   - Stepped slim front knee-clearance profile
//   - Secretlab MAGNUS Pro style full-width rear hinged cable trough
//   - Crossbeam-free motorized sit-stand legs
//   - 2D CNC panel projection export mode for LowRider v4 CNC
// ============================================================================

include <config.scad>
use <cnc_helpers.scad>
use <atx_donor.scad>

// Set to "none" for full 3D assembly, or "bottom" / "glass" for 2D DXF/SVG CNC projection
export_2d_panel = "none";
show_glass      = true;
show_pc_parts   = true;
hinge_open_deg  = 0;     // Set e.g. 35 to preview MAGNUS-style hinged rear cover opening

// Derived coordinates
body_depth      = desk_depth - rear_cable_tray_depth;
front_y         = -desk_depth / 2;
step_y          = front_y + front_knee_zone_depth;
tray_split_y    = front_y + body_depth;
rear_y          = desk_depth / 2;
top_z           = leg_surface_height;
rear_tub_bot_z  = top_z - tub_rear_ext_height;
front_tub_bot_z = top_z - tub_front_ext_height;

// --- 2D Bottom Rear PC Tub Panel (with triple-120mm intake fan cutouts on both sides) ---
module rear_tub_bottom_panel_2d() {
    panel_w = desk_width - 2 * wood_panel_thickness;
    panel_d = tray_split_y - step_y;
    assert_fits_lowrider_v4([panel_w, panel_d, wood_panel_thickness], "rear_tub_bottom_panel");
    difference() {
        square([panel_w, panel_d], center = true);
        // Dual 360mm (3x120mm) filtered bottom intake/radiator cutouts in outer clear bays
        translate([-panel_w * 0.33, 0])
            fan_mount_cutout_2d(fan_size = 120, count = 3, spacing = 125);
        translate([panel_w * 0.33, 0])
            fan_mount_cutout_2d(fan_size = 120, count = 3, spacing = 125);
    }
}

// --- 2D Tempered Glass Panel ---
module glass_panel_2d() {
    gw = desk_width - 2 * (wood_panel_thickness - glass_rabbet_width) - 2 * glass_clearance_gap;
    gd = body_depth - 2 * (wood_panel_thickness - glass_rabbet_width) - 2 * glass_clearance_gap;
    square([gw, gd], center = true);
}

// --- 3D Stepped Desk Chassis ---
module desk_chassis_3d() {
    rear_zone_d = tray_split_y - step_y;
    rear_zone_cy = (step_y + tray_split_y) / 2;
    front_zone_cy = (front_y + step_y) / 2;

    color(col_wood) {
        // Left & Right stepped side cheeks (routed on LowRider v4 CNC)
        for (sx = [-1, 1]) {
            cheek_x = sx * (desk_width / 2 - wood_panel_thickness / 2);
            // Front slim knee zone
            translate([cheek_x, front_zone_cy, (front_tub_bot_z + top_z) / 2])
                cube([wood_panel_thickness, front_knee_zone_depth, tub_front_ext_height], center = true);
            // Rear deep PC bay zone
            translate([cheek_x, rear_zone_cy, (rear_tub_bot_z + top_z) / 2])
                cube([wood_panel_thickness, rear_zone_d, tub_rear_ext_height], center = true);
        }

        // Front slim bevel/fascia wall (holds front I/O & power button from donor ATX case)
        translate([0, front_y + wood_panel_thickness / 2, (front_tub_bot_z + top_z - glass_thickness) / 2])
            cube([desk_width - 2 * wood_panel_thickness, wood_panel_thickness, tub_front_ext_height - glass_thickness], center = true);

        // Front knee-zone bottom skin
        translate([0, front_zone_cy, front_tub_bot_z + wood_panel_thickness / 2])
            cube([desk_width - 2 * wood_panel_thickness, front_knee_zone_depth, wood_panel_thickness], center = true);

        // Step riser wall between knee zone and deep PC bay
        step_h = tub_rear_ext_height - tub_front_ext_height + wood_panel_thickness;
        translate([0, step_y + wood_panel_thickness / 2, rear_tub_bot_z + step_h / 2])
            cube([desk_width - 2 * wood_panel_thickness, wood_panel_thickness, step_h], center = true);

        // Rear PC bay bottom floor (with CNC fan/radiator cutouts)
        translate([0, rear_zone_cy, rear_tub_bot_z])
            linear_extrude(height = wood_panel_thickness)
                rear_tub_bottom_panel_2d();

        // Rear bulkhead separating PC bay from MAGNUS-style cable trough
        translate([0, tray_split_y - wood_panel_thickness / 2, (rear_tub_bot_z + top_z - glass_thickness) / 2])
            cube([desk_width - 2 * wood_panel_thickness, wood_panel_thickness, tub_rear_ext_height - glass_thickness], center = true);
    }

    // Aluminum perimeter glass-support angle trim
    color(col_alu) {
        for (sy = [front_y + wood_panel_thickness, tray_split_y - wood_panel_thickness]) {
            translate([0, sy, top_z - glass_thickness - alu_plate_thickness / 2])
                cube([desk_width - 2 * wood_panel_thickness, glass_rabbet_width, alu_plate_thickness], center = true);
        }
    }
}

// --- Secretlab MAGNUS Pro Style Full-Width Rear Cable Trough & Hinged Lid ---
module magnus_cable_trough_3d() {
    trough_cy = (tray_split_y + rear_y) / 2;
    trough_h  = 115;
    trough_bot_z = top_z - trough_h;

    color(col_steel) {
        // Bent steel / aluminum U-channel cable tray suspended across the rear
        translate([0, trough_cy, trough_bot_z + steel_bracket_thickness / 2])
            cube([desk_width, rear_cable_tray_depth, steel_bracket_thickness], center = true);
        translate([0, rear_y - steel_bracket_thickness / 2, trough_bot_z + trough_h / 2])
            cube([desk_width, steel_bracket_thickness, trough_h], center = true);

        // Rear-hinged flip-top access cover (leaves a 22mm full-width cable pass-through gap)
        lid_d = rear_cable_tray_depth - 22;
        translate([0, rear_y, top_z])
            rotate([-hinge_open_deg, 0, 0])
                translate([0, -lid_d / 2, -wood_panel_thickness / 4])
                    cube([desk_width, lid_d, wood_panel_thickness / 2], center = true);
    }
}

// --- Crossbeam-Free Motorized Sit-Stand Legs (Placeholder Envelope) ---
module standing_legs_3d() {
    col_top_z = rear_tub_bot_z; // Mounts under side cheeks / outer wings so center PC tub stays unobstructed
    color(col_steel) {
        for (sx = [-1, 1]) {
            lx = sx * (desk_width / 2 - leg_inset_x);
            // Floor foot
            translate([lx, 0, 16])
                cube([leg_column_width + 20, leg_foot_length, 32], center = true);
            // Telescoping lifting column
            translate([lx, 40, col_top_z / 2 + 16])
                cube([leg_column_width, leg_column_depth, col_top_z - 16], center = true);
            // Top mounting plate bolted under outer structural bay
            translate([lx, 0, col_top_z - 4])
                cube([leg_column_width + 40, body_depth * 0.65, 8], center = true);
        }
    }
}

// --- Master Render Switch ---
if (export_2d_panel == "bottom") {
    rear_tub_bottom_panel_2d();
} else if (export_2d_panel == "glass") {
    glass_panel_2d();
} else {
    standing_legs_3d();
    desk_chassis_3d();
    magnus_cable_trough_3d();

    if (show_pc_parts) {
        rear_zone_cy = (step_y + tray_split_y) / 2;
        // Donor ATX tray + motherboard + GPU in right-center showcase zone
        translate([115, rear_zone_cy, rear_tub_bot_z + wood_panel_thickness + 4])
            donor_atx_assembly(show_envelopes = true);

        // ATX PSU laid flat in left-center zone
        translate([-250, rear_zone_cy - psu_atx_l / 2, rear_tub_bot_z + wood_panel_thickness + 4])
            donor_atx_psu_envelope();
    }

    if (show_glass) {
        color(col_glass)
            translate([0, (front_y + tray_split_y) / 2, top_z - glass_thickness])
                linear_extrude(height = glass_thickness)
                    glass_panel_2d();
    }
}
