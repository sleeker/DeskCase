// ============================================================================
// DeskCase Master Parametric Configuration (scad/config.scad)
// All units in millimeters (mm). Parameters marked [TBD] are provisional
// placeholders until desk footprint, leg frame, and donor parts are finalized.
// ============================================================================

include <../workshop/scad-libs/workshop.scad>

$fn = 48;

// --- Overall Desk Footprint [TBD] ---
desk_width              = 1600;   // [TBD] Overall width (Lian Li DK-02 = 1250, MAGNUS Pro XL = 1770)
desk_depth              = 800;    // [TBD] Total depth including rear cable tray
rear_cable_tray_depth   = 120;    // Secretlab MAGNUS Pro-style full-width rear hinged trough

// --- Stepped Tub Profile (Knee Clearance vs PC Depth) [TBD] ---
// Keeping the front lip slimmer preserves ergonomic sit/stand wrist-to-thigh clearance,
// while stepping down in the rear/mid zone accommodates upright GPUs/PSUs/radiators.
front_knee_zone_depth   = 240;    // Slim front zone for knee/thigh comfort
tub_front_ext_height    = 95;     // Slim front profile height (mm)
tub_rear_ext_height     = 195;    // Deep PC chassis tub height (mm) - fits ATX PSU + horizontal mobo + tall cooler/GPU

// --- Material Thicknesses ---
wood_panel_thickness    = 18.0;   // 3/4" Baltic birch / cabinet plywood on LowRider v4 CNC
alu_plate_thickness     = 3.0;    // 3mm aluminum sheet for I/O plates, radiator brackets, reinforcement
steel_bracket_thickness = 1.5;    // Donor ATX case sheet steel / structural brackets
glass_thickness         = 8.0;    // [TBD] 8mm or 10mm low-iron tempered glass top
glass_rabbet_width      = 15.0;   // Perimeter support ledge width + silicone/neoprene gasket seat
glass_clearance_gap     = 1.5;    // Perimeter expansion/gasket tolerance around glass panel

// --- Motorized Standing Desk Legs [TBD] ---
// Critical constraint: choose C-frame, wide U-frame, or crossbeam-free 2-leg/4-leg columns
// so no center crossbar collides with the lowered rear PC tub.
leg_surface_height      = 730;    // Current simulated desktop top-surface Z height (sit ~680-740, stand ~1050-1180)
leg_column_width        = 75;     // Outer lifting column X width
leg_column_depth        = 125;    // Outer lifting column Y depth
leg_foot_length         = 700;    // Floor foot Y length
leg_inset_x             = 120;    // Inset from left/right desk edges to column center

// --- LowRider v4 CNC Parameters ---
cnc_bit_dia             = 6.35;   // 1/4" (6.35mm) endmill default for wood sheet goods
cnc_alu_bit_dia         = 3.175;  // 1/8" (3.175mm) single-flute O-flute endmill for aluminum
cnc_fit_clearance       = 0.20;   // Tab/dado slip-fit clearance per side

// --- Standard ATX & PC Hardware Reference Envelopes ---
atx_mobo_w              = 305;    // Standard ATX length (12")
atx_mobo_d              = 244;    // Standard ATX width (9.6")
atx_tray_w              = 340;    // Typical harvested donor motherboard tray width
atx_tray_d              = 285;    // Typical harvested donor motherboard tray depth (incl. PCIe Rear Bracket)
atx_tray_standoff_z     = 8.5;    // Tray sheet + brass standoff height
gpu_max_length          = 345;    // Modern flagship GPU clearance envelope
gpu_max_height          = 148;    // Vertical height above motherboard incl. 12V-2x6 bend radius
psu_atx_w               = 150;    // Standard ATX PSU width
psu_atx_h               = 86;     // Standard ATX PSU height (laid flat = 86mm Z!)
psu_atx_l               = 180;    // ATX PSU length (+ modular cable space)

// --- Visualization Colors ---
col_wood      = [0.24, 0.20, 0.17, 1.0];   // Dark walnut / stained birch
col_alu       = [0.76, 0.78, 0.80, 1.0];   // Brushed aluminum trim/brackets
col_steel     = [0.16, 0.17, 0.19, 1.0];   // Powder-coated black steel legs &cable tray
col_glass     = [0.55, 0.78, 0.85, 0.32];  // Tinted/low-iron tempered glass
col_pcb       = [0.12, 0.35, 0.24, 0.90];  // Donor ATX tray & motherboard envelope
col_gpu       = [0.28, 0.28, 0.34, 0.90];  // GPU clearance envelope
col_psu       = [0.22, 0.22, 0.25, 0.90];  // PSU clearance envelope
