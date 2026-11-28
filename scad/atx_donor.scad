// ============================================================================
// Harvested Donor ATX Case Assembly Envelope (scad/atx_donor.scad)
// Models the salvaged motherboard tray + rear I/O + PCIe bracket datum unit,
// GPU clearance volume, and ATX PSU clearance volume for layout verification.
// ============================================================================

include <config.scad>

module donor_atx_assembly(show_envelopes = true) {
    // 1. Salvaged Steel Motherboard Tray (datum bottom at Z = 0)
    color(col_alu)
        translate([-atx_tray_w / 2, -atx_tray_d / 2, 0])
            cube([atx_tray_w, atx_tray_d, steel_bracket_thickness]);

    // Salvaged Rear I/O + 7-slot PCIe Bracket Wall (along left/rear edge of tray)
    color(col_alu)
        translate([-atx_tray_w / 2, -atx_tray_d / 2, 0])
            cube([steel_bracket_thickness, atx_tray_d, 135]);

    if (show_envelopes) {
        // 2. ATX Motherboard PCB on standoffs
        color(col_pcb)
            translate([-atx_mobo_w / 2 + 10, -atx_mobo_d / 2, atx_tray_standoff_z])
                cube([atx_mobo_w, atx_mobo_d, 2.0]);

        // 3. Full-length GPU Envelope (horizontal card upright on PCIe slot)
        color(col_gpu)
            translate([-atx_tray_w / 2 + steel_bracket_thickness, -45, atx_tray_standoff_z + 12])
                cube([gpu_max_length, 62, gpu_max_height - 12]);
    }
}

module donor_atx_psu_envelope() {
    // Laid flat (86mm height) to keep the PC tub as slim as possible
    color(col_psu)
        cube([psu_atx_w, psu_atx_l, psu_atx_h], center = false);
}
