// ============================================================
// SEAHORSE ROV — Dorsal Fin Assembly
// 8 servo-driven fin rays with silicone membrane envelope
// Mounts along dorsal ridge of segments 5-19
// ============================================================

include <seahorse_dims.scad>
use <segment.scad>

// --- FIN RAY DIMENSIONS ---
fin_ray_dia      = 1.5;       // carbon fiber rod diameter
fin_ray_base_dia = 3.0;       // base hub (press-fit into servo horn)
fin_ray_base_h   = 4.0;       // base hub height
fin_ray_tip_dia  = 0.8;       // tapered tip diameter

// Membrane
membrane_thick   = 0.5;       // silicone membrane thickness (visual only)
membrane_sag     = 3.0;       // membrane sag between rays (catenary approx)

// --- SINGLE FIN RAY ---
// Tapered carbon fiber rod with servo horn base
module fin_ray(ray_index=0) {
    total_h = fin_ray_height + dorsal_ridge_h * 0.3;  // exposed height

    // Base hub (cylindrical, sits on servo horn)
    color("DarkSlateGray", 0.9)
    cylinder(d=fin_ray_base_dia, h=fin_ray_base_h, $fn=24);

    // Main ray shaft — tapered cylinder
    color("DimGray", 0.95)
    translate([0, 0, fin_ray_base_h])
    cylinder(d1=fin_ray_dia, d2=fin_ray_tip_dia, h=total_h - fin_ray_base_h, $fn=16);

    // Tip cap
    color("Silver", 0.8)
    translate([0, 0, total_h - 0.5])
    sphere(d=fin_ray_tip_dia + 0.3, $fn=12);
}

// --- FIN RAY ARRAY ---
// All 8 fin rays positioned at their segment locations
module fin_ray_array() {
    for (i = [0 : fin_ray_count - 1]) {
        seg_n = fin_ray_first + i * fin_ray_spacing;
        z_pos = seg_z(seg_n) + seg_length(seg_n) / 2;
        y_pos = seg_height(seg_n) / 2 + dorsal_ridge_h;

        translate([0, y_pos, z_pos])
        rotate([-90, 0, 0])  // Point upward (+Y)
            fin_ray(i);
    }
}

// --- SILICONE MEMBRANE ---
// Translucent membrane stretched between fin ray tips
// Modeled as a thin hull between consecutive ray pairs
module fin_membrane() {
    color("LightSkyBlue", 0.25)
    for (i = [0 : fin_ray_count - 2]) {
        seg_a = fin_ray_first + i * fin_ray_spacing;
        seg_b = fin_ray_first + (i + 1) * fin_ray_spacing;

        za = seg_z(seg_a) + seg_length(seg_a) / 2;
        zb = seg_z(seg_b) + seg_length(seg_b) / 2;
        ya = seg_height(seg_a) / 2 + dorsal_ridge_h;
        yb = seg_height(seg_b) / 2 + dorsal_ridge_h;

        total_ha = fin_ray_height + dorsal_ridge_h * 0.3;
        total_hb = fin_ray_height + dorsal_ridge_h * 0.3;

        // Hull between base and tip of consecutive rays
        hull() {
            // Ray A base
            translate([0, ya, za])
                cube([membrane_thick, 1, 1], center=true);

            // Ray A tip
            translate([0, ya + total_ha, za])
                cube([membrane_thick, 1, 1], center=true);

            // Ray B base
            translate([0, yb, zb])
                cube([membrane_thick, 1, 1], center=true);

            // Ray B tip
            translate([0, yb + total_hb, zb])
                cube([membrane_thick, 1, 1], center=true);
        }
    }
}

// --- DORSAL RIDGE STRIP ---
// Visual reference: the ridge profile running along segments 5-19
// (The actual ridge geometry is built into each segment's L-plates,
//  this is a continuous reference strip for assembly context)
module dorsal_ridge_strip() {
    color("SteelBlue", 0.3)
    for (i = [0 : fin_ray_count - 1]) {
        seg_n = fin_ray_first + i * fin_ray_spacing;
        z_pos = seg_z(seg_n);
        y_pos = seg_height(seg_n) / 2;
        l = seg_length(seg_n);

        translate([-dorsal_ridge_w/2, y_pos, z_pos])
            dorsal_ridge_half(l, seg_n);
        // Mirror for other half
        mirror([1, 0, 0])
        translate([-dorsal_ridge_w/2, y_pos, z_pos])
            dorsal_ridge_half(l, seg_n);
    }
}

// --- COMPLETE DORSAL FIN ASSEMBLY ---
module dorsal_fin_assembly() {
    fin_ray_array();
    fin_membrane();
}

// --- SINGLE FIN RAY EXPORT ---
// Individual fin ray centered at origin for STL printing
module fin_ray_export(ray_index=0) {
    fin_ray(ray_index);
}

// --- EXPORT-READY MODULE ---
// Standalone geometry for STL export (no context segments)
module dorsal_fin_export() {
    // Center the fin assembly at origin for clean STL export
    // Translate so the assembly is centered around Z=0
    center_z = seg_z(fin_ray_first + (fin_ray_count/2) * fin_ray_spacing);
    center_y = body_height / 2 + dorsal_ridge_h + fin_ray_height / 2;

    translate([0, -center_y, -center_z])
        dorsal_fin_assembly();
}

// --- PREVIEW ---
if ($preview) {
    // Show fin assembly in context with body outline
    dorsal_fin_assembly();

    // Ghost body outline for reference
    color("SteelBlue", 0.15)
    for (s = [fin_ray_first : fin_ray_first + (fin_ray_count-1) * fin_ray_spacing]) {
        translate([0, 0, seg_z(s)])
        linear_extrude(seg_length(s))
            rounded_rect(seg_width(s), seg_height(s), 3);
    }

    // Show ridge strip
    dorsal_ridge_strip();
}
