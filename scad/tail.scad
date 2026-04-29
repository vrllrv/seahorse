// ============================================================
// SEAHORSE ROV — Tail Module (Segments 21-28)
// Tendon-driven prehensile curl, grip pads, micro turbine,
// FSR sensor at tip, tether exit port
// ============================================================

include <seahorse_dims.scad>
use <segment.scad>

// --- COMPLETE TAIL ASSEMBLY ---
module tail_assembly(explode=0) {
    for (s = [21:28]) {
        translate([0, 0, seg_z(s) - seg_z(21)])
        color(tail_color(s), 0.85) {
            if (s == 21)
                tail_segment_21(explode);
            else if (s == 23)
                tail_segment_23(explode);
            else if (s == 28)
                tail_segment_28(explode);
            else
                tail_segment_generic(s, explode);
        }

        // Spine section
        translate([0, 0, seg_z(s) - seg_z(21)])
        color("Silver", 0.4)
            spine_section(s);

        // Flex zones between segments
        if (s < 28)
            translate([0, 0, seg_z(s+1) - seg_z(21) - joint_flex_zone])
            color("OrangeRed", 0.5)
                tail_flex_zone(s);
    }
}

// Color gradient along tail
function tail_color(s) =
    let(t = (s - 21) / 7)
    [0.4 - t*0.15, 0.55 - t*0.2, 0.7 + t*0.1];

// --- SEGMENT 21: CURL SERVO MOUNT ---
// Houses the MG90S servo that drives tail curl via Dyneema tendons
module tail_segment_21(explode=0) {
    w = seg_width(21);
    h = seg_height(21);
    l = seg_length(21);

    difference() {
        union() {
            // Base segment shell
            segment_shell(w, h, l);

            // Servo mounting platform (internal shelf)
            translate([-servo_mg90s_w/2 - 1, -h/4, l/2 - servo_mg90s_l/2])
                cube([servo_mg90s_w + 2, wall_thickness + 1, servo_mg90s_l]);
        }

        // Spine bore
        translate([0, 0, -1])
            cylinder(d=spine_od + print_tol*2, h=l+2);

        // MG90S curl servo cavity
        translate([-servo_mg90s_w/2, -h/4 + wall_thickness, l/2 - servo_mg90s_l/2])
            cube([servo_mg90s_w, servo_mg90s_h, servo_mg90s_l]);

        // Servo flange slots
        translate([-servo_flange_w/2, -h/4 + wall_thickness + servo_mg90s_h/2 - servo_flange_t/2,
                   l/2 - servo_mg90s_l/2])
            cube([servo_flange_w, servo_flange_t, servo_mg90s_l]);

        // Servo horn exit (toward spine for tendon routing)
        translate([-servo_horn_r, -h/4 + wall_thickness + servo_mg90s_h - 2, l/2 - 1])
            cube([servo_horn_r * 2, 4, 2]);

        // Tendon exit channels from servo to spine channel
        // Curl tendon (inner face)
        translate([tendon_offset - tendon_channel_d/2, -5, l/2])
            cube([tendon_channel_d, 10, tendon_channel_d]);
        // Uncurl tendon (outer face)
        translate([-tendon_offset - tendon_channel_d/2, -5, l/2])
            cube([tendon_channel_d, 10, tendon_channel_d]);

        // Servo wire exit channel
        translate([-2, -h/4, l/2 - servo_mg90s_l/2 - 1])
            cube([4, 4, 4]);

        // O-ring grooves
        translate([0, 0, oring_groove_d/2])
            oring_groove_3d(w, h);
        translate([0, 0, l - oring_groove_d/2])
            oring_groove_3d(w, h);

        // Screw holes
        tail_screw_holes(w, h, l);
    }
}

// --- SEGMENT 23: TURBINE CAVITY ---
// Houses micro hydro turbine for energy harvesting
module tail_segment_23(explode=0) {
    w = seg_width(23);
    h = seg_height(23);
    l = seg_length(23);

    difference() {
        // Base segment shell
        segment_shell(w, h, l);

        // Spine bore
        translate([0, 0, -1])
            cylinder(d=spine_od + print_tol*2, h=l+2);

        // Turbine cavity (cylindrical, centered in segment)
        translate([0, -h/4, l/2])
            rotate([90, 0, 0])
                cylinder(d=turbine_dia + print_tol*2, h=turbine_length, center=true);

        // Water inlet port (ventral)
        translate([0, -h/2 - 1, l/2])
            rotate([90, 0, 0])
                cylinder(d=turbine_inlet_d, h=wall_thickness + 2);

        // Water outlet port (ventral, offset along body axis)
        translate([0, -h/2 - 1, l/2 + turbine_length/3])
            rotate([90, 0, 0])
                cylinder(d=turbine_outlet_d, h=wall_thickness + 2);

        // Wiring channel from turbine to spine
        translate([-2, -2, -1])
            cube([4, h/4, l + 2]);

        // Tendon guide channels (must pass through)
        translate([tendon_offset, 0, -1])
            cylinder(d=tendon_channel_d, h=l+2);
        translate([-tendon_offset, 0, -1])
            cylinder(d=tendon_channel_d, h=l+2);

        // Grip pad recess (this segment is in grip zone)
        grip_pad_recess(w, h, l);

        // O-ring grooves
        translate([0, 0, oring_groove_d/2])
            oring_groove_3d(w, h);
        translate([0, 0, l - oring_groove_d/2])
            oring_groove_3d(w, h);

        // Screw holes
        tail_screw_holes(w, h, l);
    }
}

// --- SEGMENT 28: TAIL TIP ---
// Final segment with FSR sensor, tether exit port
module tail_segment_28(explode=0) {
    w = seg_width(28);
    h = seg_height(28);
    l = seg_length(28);

    difference() {
        union() {
            // Base segment shell
            segment_shell(w, h, l);

            // Rounded tail tip cap
            translate([0, 0, l])
                tail_tip_cap(w, h);
        }

        // Spine bore (stops before tip cap)
        translate([0, 0, -1])
            cylinder(d=spine_od + print_tol*2, h=l + 1);

        // FSR sensor recess at tail tip
        translate([0, 0, l + 1])
            cylinder(d=fsr_dia + print_tol*2, h=fsr_recess_d + 1);

        // FSR wiring channel to spine
        translate([-1.5, -1.5, l - 3])
            cube([3, 3, 6]);

        // Tether exit port (through tail tip cap)
        translate([0, 0, l - 1])
            cylinder(d=tether_exit_dia + print_tol*2, h=10);

        // Tendon anchor points (Dyneema cables terminate here)
        // Curl tendon anchor slot
        translate([tendon_offset - 1.5, -1.5, l - 3])
            cube([3, 3, 3]);
        // Uncurl tendon anchor slot
        translate([-tendon_offset - 1.5, -1.5, l - 3])
            cube([3, 3, 3]);

        // Grip pad recess
        grip_pad_recess(w, h, l);

        // O-ring groove (front face only — back is the tip cap)
        translate([0, 0, oring_groove_d/2])
            oring_groove_3d(w, h);

        // Screw holes
        tail_screw_holes(w, h, l);
    }
}

// --- GENERIC TAIL SEGMENT ---
// For segments 22, 24-27 (standard tail segments with grip pads + tendon routing)
module tail_segment_generic(seg_n, explode=0) {
    w = seg_width(seg_n);
    h = seg_height(seg_n);
    l = seg_length(seg_n);

    difference() {
        // Base segment shell
        segment_shell(w, h, l);

        // Spine bore
        translate([0, 0, -1])
            cylinder(d=spine_od + print_tol*2, h=l+2);

        // Tendon guide channels
        translate([tendon_offset, 0, -1])
            cylinder(d=tendon_channel_d, h=l+2);
        translate([-tendon_offset, 0, -1])
            cylinder(d=tendon_channel_d, h=l+2);

        // Grip pad recess (if in grip zone)
        if (is_grip_seg(seg_n))
            grip_pad_recess(w, h, l);

        // O-ring grooves
        translate([0, 0, oring_groove_d/2])
            oring_groove_3d(w, h);
        translate([0, 0, l - oring_groove_d/2])
            oring_groove_3d(w, h);

        // Screw holes
        tail_screw_holes(w, h, l);
    }
}

// --- TAIL TIP CAP ---
// Rounded end cap for final segment
module tail_tip_cap(w, h) {
    cap_len = min(w, h) / 3;

    intersection() {
        // Ellipsoid for smooth rounding
        scale([w/2 / cap_len, h/2 / cap_len, 1])
            sphere(r=cap_len);

        // Clip to only the back hemisphere
        translate([-w, -h, 0])
            cube([w*2, h*2, cap_len]);
    }
}

// --- GRIP PAD RECESS ---
// Recess on ventral-inner face for TPU grip pads
module grip_pad_recess(w, h, l) {
    // Ventral face recess for grip pad
    translate([-w/2 + wall_thickness, -h/2 - 0.01, 1])
        cube([w - wall_thickness*2, grip_pad_thick + 0.01, l - 2]);

    // Micro-rib grooves for wet grip (along body axis)
    rib_count = floor((w - wall_thickness*4) / (grip_rib_spacing + 1));
    for (i = [0:rib_count-1]) {
        translate([-w/2 + wall_thickness*2 + i * (grip_rib_spacing + 1),
                   -h/2 - 0.01,
                   1])
            cube([1, grip_rib_depth + 0.01, l - 2]);
    }
}

// --- TAIL FLEX ZONE ---
// Higher flex angle than body zones for curl capability
module tail_flex_zone(seg_n) {
    w = seg_width(seg_n);
    h = seg_height(seg_n);
    t = joint_flex_zone;

    difference() {
        // Outer shell ring
        linear_extrude(t)
            rounded_rect(w, h, 2);

        // Inner bore
        translate([0, 0, -1])
            cylinder(d=spine_od + print_tol*2, h=t+2);

        // Wider flex cuts for increased tail articulation
        // More cuts + wider gaps = more flex range (28 deg target)
        for (a = [0:30:330]) {
            rotate([0, 0, a])
                translate([w/4, 0, -1])
                    cube([3, 1.5, t+2]);
        }

        // Tendon pass-through channels
        translate([tendon_offset, 0, -1])
            cylinder(d=tendon_channel_d + 0.5, h=t+2);
        translate([-tendon_offset, 0, -1])
            cylinder(d=tendon_channel_d + 0.5, h=t+2);
    }
}

// --- TAIL SCREW HOLES ---
// 4 screw holes per segment (one per quadrant)
module tail_screw_holes(w, h, l) {
    for (x = [-1, 1]) for (y = [-1, 1])
        translate([x * w/4, y * h/4, -1])
            cylinder(d=screw_dia + screw_hole_tol*2, h=l+2);
}

// --- GRIP PAD (separate TPU print) ---
module grip_pad(seg_n) {
    w = seg_width(seg_n) - wall_thickness*2;
    l = seg_length(seg_n) - 2;

    difference() {
        // Pad body
        cube([w, grip_pad_thick, l]);

        // Micro-rib grooves
        rib_count = floor(w / (grip_rib_spacing + 1));
        for (i = [0:rib_count-1]) {
            translate([wall_thickness + i * (grip_rib_spacing + 1),
                       grip_pad_thick - grip_rib_depth, -0.01])
                cube([grip_rib_spacing, grip_rib_depth + 0.01, l + 0.02]);
        }
    }
}

// --- TENDON SPOOL (for curl servo) ---
// Small spool that mounts on MG90S servo horn at segment 21
module tendon_spool() {
    spool_r = 5;
    spool_h = 4;
    hub_r = 2;

    difference() {
        union() {
            // Spool drum
            cylinder(r=spool_r, h=spool_h);
            // Flanges
            cylinder(r=spool_r + 1.5, h=1);
            translate([0, 0, spool_h - 1])
                cylinder(r=spool_r + 1.5, h=1);
        }
        // Servo horn bore
        translate([0, 0, -1])
            cylinder(r=hub_r, h=spool_h + 2);
        // Tendon anchor holes (2x, on opposite sides)
        translate([spool_r - 1, 0, spool_h/2])
            rotate([0, 90, 0])
                cylinder(d=tendon_dia + 0.3, h=3);
        translate([-(spool_r + 2), 0, spool_h/2])
            rotate([0, 90, 0])
                cylinder(d=tendon_dia + 0.3, h=3);
    }
}

// --- PREVIEW ---
if ($preview) {
    tail_assembly(explode=0);

    // Show a grip pad in position
    color("DarkGray", 0.7)
        translate([-seg_width(25)/2 + wall_thickness,
                   -seg_height(25)/2,
                   seg_z(25) - seg_z(21) + 1])
            grip_pad(25);

    // Show tendon spool
    color("Yellow", 0.8)
        translate([0, -seg_height(21)/4 + wall_thickness + servo_mg90s_h - 2,
                   seg_z(21) - seg_z(21) + seg_length(21)/2])
            tendon_spool();
}
