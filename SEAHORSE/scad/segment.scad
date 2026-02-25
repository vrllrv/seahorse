// ============================================================
// SEAHORSE ROV — Single Body Segment Module
// 4 L-shaped interlocking plates around central spine channel
// Based on McKittrick & Meyers seahorse armor research (UCSD)
// ============================================================

include <seahorse_dims.scad>

// --- MAIN MODULE ---
// seg_n: segment number (1-28)
// show_plates: which plates to render [true,true,true,true] = all 4
// explode: explosion distance for assembly view
module segment(seg_n, show_plates=[true,true,true,true], explode=0) {
    w = seg_width(seg_n);
    h = seg_height(seg_n);
    l = seg_length(seg_n);
    has_dorsal = has_fin_ray(seg_n);
    has_grip = is_grip_seg(seg_n);

    // Plate positions: Dorsal-Right, Dorsal-Left, Ventral-Right, Ventral-Left
    // Each L-plate covers one quadrant + overlap into adjacent quadrant
    if (show_plates[0]) translate([explode, explode, 0])
        l_plate(w, h, l, seg_n, quadrant=0, has_dorsal=has_dorsal);
    if (show_plates[1]) translate([-explode, explode, 0])
        l_plate(w, h, l, seg_n, quadrant=1, has_dorsal=has_dorsal);
    if (show_plates[2]) translate([explode, -explode, 0])
        l_plate(w, h, l, seg_n, quadrant=2, has_grip=has_grip);
    if (show_plates[3]) translate([-explode, -explode, 0])
        l_plate(w, h, l, seg_n, quadrant=3, has_grip=has_grip);
}

// --- SINGLE L-PLATE ---
// quadrant: 0=DR, 1=DL, 2=VR, 3=VL
module l_plate(w, h, l, seg_n, quadrant=0, has_dorsal=false, has_grip=false) {
    hw = w/2;  // half width
    hh = h/2;  // half height
    t = wall_thickness;
    ov = plate_overlap;

    // Mirror for left-side plates
    mx = (quadrant == 1 || quadrant == 3) ? -1 : 1;
    // Mirror for ventral plates
    my = (quadrant >= 2) ? -1 : 1;

    mirror_v = (quadrant >= 2) ? [0,1,0] : [0,0,0];

    // The L-shape: one arm along the top/bottom, one arm along the side
    // Dorsal plates (0,1): horizontal arm on top, vertical arm on side
    // Ventral plates (2,3): horizontal arm on bottom, vertical arm on side
    scale([mx, my, 1])
    difference() {
        union() {
            // Vertical arm (side wall) — from midline to top/bottom
            translate([0, 0, 0])
                cube([t, hh + ov, l]);

            // Horizontal arm (top/bottom wall) — from side to midline overlap
            translate([0, hh - t, 0])
                cube([hw + ov, t, l]);

            // Corner reinforcement fillet
            translate([t, hh - t, 0])
                cube([3, 3, l]);

            // Dorsal ridge (only on dorsal plates, quadrant 0 and 1)
            if (has_dorsal && quadrant <= 1) {
                translate([-dorsal_ridge_w/4, hh, 0])
                    dorsal_ridge_half(l, seg_n);
            }

            // Ballast rail (only on ventral plates)
            if (quadrant >= 2) {
                translate([0, -hh - ballast_rail_d, l/2 - ballast_slot_l/2])
                    cube([ballast_rail_w/2, ballast_rail_d, ballast_slot_l]);
            }

            // Joint alignment keys
            translate([hw/3, hh/3, -joint_key_d])
                cylinder(d=joint_key_w, h=joint_key_d);
            translate([hw/3, hh/3, l])
                cylinder(d=joint_key_w, h=joint_key_d);
        }

        // Spine channel bore
        translate([0, 0, -1])
            cylinder(d=spine_od + print_tol*2, h=l+2);

        // O-ring grooves on both mating faces (front and back)
        translate([0, 0, oring_groove_d/2])
            oring_groove(w, h);
        translate([0, 0, l - oring_groove_d/2])
            oring_groove(w, h);

        // Fin ray servo slot (dorsal plates only)
        if (has_dorsal && quadrant <= 1) {
            translate([0, hh - 2, l/2])
                fin_ray_slot(l);
        }

        // Screw holes — 2 per plate for inter-segment fastening
        translate([hw/2, hh/2, -1]) {
            cylinder(d=screw_dia + screw_hole_tol*2, h=l+2);
        }
        // Countersink on front face
        translate([hw/2, hh/2, -0.01])
            cylinder(d=screw_head_dia, h=screw_head_h);
        // Heat-set insert pocket on back face
        translate([hw/2, hh/2, l - insert_depth])
            cylinder(d=insert_dia, h=insert_depth + 1);

        // Grip pad recess (ventral-inner face of tail segments)
        if (has_grip && quadrant >= 2) {
            translate([-1, -hh, l/2 - l/2 + 1])
                cube([hw + ov + 2, grip_pad_thick, l - 2]);
        }
    }
}

// --- DORSAL RIDGE HALF ---
// Half of the dorsal ridge (one per dorsal L-plate, mirrored)
module dorsal_ridge_half(l, seg_n) {
    ridge_h = dorsal_ridge_h;
    ridge_w = dorsal_ridge_w / 2;

    difference() {
        // Tapered ridge profile
        hull() {
            cube([ridge_w, 1, l]);
            translate([ridge_w/4, ridge_h, 0])
                cube([ridge_w/2, 1, l]);
        }

        // Solar cell recess between fin rays
        translate([0, ridge_h - solar_recess_d, 2])
            cube([ridge_w + 1, solar_recess_d + 1, l - 4]);
    }
}

// --- FIN RAY SERVO SLOT ---
// Cavity for MG90S servo in dorsal ridge
module fin_ray_slot(seg_l) {
    // Servo body cavity
    translate([-servo_mg90s_w/2, 0, -servo_mg90s_l/2])
        cube([servo_mg90s_w, servo_mg90s_h, servo_mg90s_l]);

    // Servo horn exit slot
    translate([-servo_horn_r, servo_mg90s_h - 2, -1])
        cube([servo_horn_r * 2, 4, seg_l + 2]);

    // Flange mounting slots
    translate([-servo_flange_w/2, servo_mg90s_h/2 - servo_flange_t/2, -servo_mg90s_l/2])
        cube([servo_flange_w, servo_flange_t, servo_mg90s_l]);

    // Wire exit channel
    translate([-2, -5, -servo_mg90s_l/2 - 1])
        cube([4, 8, 4]);
}

// --- O-RING GROOVE ---
// 3D groove cut on mating face of segment
module oring_groove(w, h) {
    hw = w/2 - oring_id_offset;
    hh = h/2 - oring_id_offset;

    // Groove as a 3D extruded ring shape
    translate([0, 0, -oring_groove_d/2])
    linear_extrude(oring_groove_d)
    difference() {
        rounded_rect(hw*2 + oring_groove_w, hh*2 + oring_groove_w, 2);
        rounded_rect(hw*2 - oring_groove_w, hh*2 - oring_groove_w, 1.5);
    }
}

// --- TPU FLEX ZONE ---
// Printed separately in TPU 95A, bonds between segments
module flex_zone(seg_n) {
    w = seg_width(seg_n);
    h = seg_height(seg_n);
    t = joint_flex_zone;

    difference() {
        // Outer shell ring
        hull() {
            linear_extrude(t)
                rounded_rect(w, h, 3);
        }

        // Inner bore matches spine
        translate([0, 0, -1])
            cylinder(d=spine_od + print_tol*2, h=t+2);

        // Flex cuts — thin bridges that allow bending
        for (a = [0:45:315]) {
            rotate([0, 0, a])
                translate([w/4, 0, -1])
                    cube([2, 1, t+2]);
        }
    }
}

// --- SPINE TUBE SECTION ---
// Central sealed spine tube for one segment length
module spine_section(seg_n) {
    l = seg_length(seg_n);

    difference() {
        cylinder(d=spine_od, h=l);
        translate([0, 0, -1])
            cylinder(d=spine_id, h=l+2);

        // Tendon guide channels (2x, offset from center)
        // Inner face channel (curl tendon)
        translate([tendon_offset, 0, -1])
            cylinder(d=tendon_channel_d, h=l+2);
        // Outer face channel (uncurl tendon)
        translate([-tendon_offset, 0, -1])
            cylinder(d=tendon_channel_d, h=l+2);
    }
}

// --- SEGMENT SHELL ---
// Outer shell without features (used as base for head/tail segments)
module segment_shell(w, h, l) {
    t = wall_thickness;

    difference() {
        // Outer rounded rectangle
        linear_extrude(l)
            rounded_rect(w, h, 4);

        // Inner cavity
        translate([0, 0, -1])
        linear_extrude(l + 2)
            rounded_rect(w - t*2, h - t*2, 3);
    }
}

// --- O-RING GROOVE (3D) ---
// Full 3D groove for head/tail segments (vs the 2D oring_groove for L-plates)
module oring_groove_3d(w, h) {
    hw = w/2 - oring_id_offset;
    hh = h/2 - oring_id_offset;

    // Rectangular path groove extruded to depth
    translate([0, 0, -oring_groove_d/2])
    linear_extrude(oring_groove_d)
    difference() {
        rounded_rect(w - oring_id_offset*2, h - oring_id_offset*2, 3);
        rounded_rect(w - oring_id_offset*2 - oring_groove_w*2,
                     h - oring_id_offset*2 - oring_groove_w*2, 2);
    }
}

// --- UTILITY ---
module rounded_rect(w, h, r) {
    offset(r=r)
        square([w - r*2, h - r*2], center=true);
}

// --- PREVIEW ---
// Render segment 15 (mid-body) as example
if ($preview) {
    color("SteelBlue", 0.8)
        segment(15, explode=5);

    // Show spine
    color("Silver", 0.5)
        spine_section(15);

    // Show flex zone
    color("DarkOrange", 0.6)
        translate([0, 0, seg_length(15)])
            flex_zone(15);
}
