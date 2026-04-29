// ============================================================
// SEAHORSE ROV — Head Module (Segments 1-3)
// Rounded dome snout, side-mounted eye sockets with IMX219 +
// fisheye lens + dome viewport, flush pectoral fins, LED array
// ============================================================

include <seahorse_dims.scad>
use <segment.scad>

// --- COMPLETE HEAD ASSEMBLY ---
module head_assembly(explode=0) {
    // Segment 1 — Snout + front eye sockets
    color("CadetBlue", 0.85)
        head_segment_1(explode);

    // Segment 2 — Main eye cavity + pectoral fins
    translate([0, 0, seg_z(2)])
    color("SteelBlue", 0.85)
        head_segment_2(explode);

    // Segment 3 — Transition to body, ribbon cable routing
    translate([0, 0, seg_z(3)])
    color("SlateBlue", 0.85)
        head_segment_3(explode);

    // Spine sections
    color("Silver", 0.4) {
        spine_section(1);
        translate([0, 0, seg_z(2)]) spine_section(2);
        translate([0, 0, seg_z(3)]) spine_section(3);
    }

    // Flex zones between head segments
    color("OrangeRed", 0.5) {
        translate([0, 0, seg_z(2) - joint_flex_zone])
            flex_zone(1);
        translate([0, 0, seg_z(3) - joint_flex_zone])
            flex_zone(2);
    }
}

// --- SEGMENT 1: SNOUT ---
module head_segment_1(explode=0) {
    w = seg_width(1);
    h = seg_height(1);
    l = seg_length(1);

    difference() {
        union() {
            // Base segment shell (4 plates merged for snout)
            segment_shell(w, h, l);

            // Rounded dome snout extension
            translate([0, 0, -snout_extension])
                snout_dome(w, h);
        }

        // Spine bore
        translate([0, 0, -snout_extension - 1])
            cylinder(d=spine_od + print_tol*2, h=l + snout_extension + 2);

        // LED array recess in front face
        translate([-led_recess_w/2, -led_recess_h/2, -snout_extension - 0.01])
            cube([led_recess_w, led_recess_h, led_recess_d]);

        // O-ring groove on back face
        translate([0, 0, l - oring_groove_d/2])
            oring_groove_3d(w, h);
    }
}

// --- SEGMENT 2: EYE SOCKETS (dome viewport + fisheye) + PECTORAL FINS ---
module head_segment_2(explode=0) {
    w = seg_width(2);
    h = seg_height(2);
    l = seg_length(2);

    difference() {
        union() {
            // Base segment shell
            segment_shell(w, h, l);

            // Eye socket housings (protruding bulges on each side)
            // Right eye
            translate([w/2 - wall_thickness, 0, l/2])
                rotate([0, 90, 0])
                    eye_socket_housing();
            // Left eye
            translate([-(w/2 - wall_thickness), 0, l/2])
                rotate([0, -90, 0])
                    eye_socket_housing();
        }

        // Spine bore
        translate([0, 0, -1])
            cylinder(d=spine_od + print_tol*2, h=l+2);

        // Right eye socket cavity
        translate([w/2 + 2, 0, l/2])
            rotate([0, 90, 0])
                eye_socket_cavity();
        // Left eye socket cavity
        translate([-(w/2 + 2), 0, l/2])
            rotate([0, -90, 0])
                eye_socket_cavity();

        // CSI-2 ribbon cable channels from eyes to spine
        // Right
        translate([spine_od/2, -cam_ribbon_w/2, l/2 - cam_ribbon_slot/2])
            cube([w/2 - spine_od/2, cam_ribbon_w, cam_ribbon_slot]);
        // Left
        translate([-w/2, -cam_ribbon_w/2, l/2 - cam_ribbon_slot/2])
            cube([w/2 - spine_od/2, cam_ribbon_w, cam_ribbon_slot]);

        // Pectoral fin servo recesses (flush mount)
        // Right pectoral
        translate([w/2 - pec_fin_recess, -pec_fin_servo_l/2, l - pec_fin_servo_l - 2])
            cube([pec_fin_recess + 1, pec_fin_servo_l, pec_fin_servo_l]);
        // Left pectoral
        translate([-w/2 - 1, -pec_fin_servo_l/2, l - pec_fin_servo_l - 2])
            cube([pec_fin_recess + 1, pec_fin_servo_l, pec_fin_servo_l]);

        // O-ring grooves
        translate([0, 0, oring_groove_d/2])
            oring_groove_3d(w, h);
        translate([0, 0, l - oring_groove_d/2])
            oring_groove_3d(w, h);
    }
}

// --- SEGMENT 3: TRANSITION ---
module head_segment_3(explode=0) {
    w = seg_width(3);
    h = seg_height(3);
    l = seg_length(3);

    difference() {
        union() {
            // Base segment shell — starts tapering toward body width
            segment_shell(w, h, l);

            // Dorsal ridge begins here (no servo yet, just the ridge form)
            translate([0, h/2, 0])
                scale([1, 0.5, 1])
                    dorsal_ridge_stub(l);
        }

        // Spine bore
        translate([0, 0, -1])
            cylinder(d=spine_od + print_tol*2, h=l+2);

        // CSI-2 ribbon cable channel continues to spine
        translate([spine_od/2 + 1, -cam_ribbon_w/2, -1])
            cube([w/2 - spine_od/2, cam_ribbon_w, cam_ribbon_slot]);
        translate([-w/2, -cam_ribbon_w/2, -1])
            cube([w/2 - spine_od/2 - 1, cam_ribbon_w, cam_ribbon_slot]);

        // O-ring grooves
        translate([0, 0, oring_groove_d/2])
            oring_groove_3d(w, h);
        translate([0, 0, l - oring_groove_d/2])
            oring_groove_3d(w, h);

        // Screw holes (4 per segment — one per quadrant)
        for (x = [-1, 1]) for (y = [-1, 1])
            translate([x * w/4, y * h/4, -1])
                cylinder(d=screw_dia + screw_hole_tol*2, h=l+2);
    }
}

// --- EYE SOCKET HOUSING ---
// External bulge that holds the camera + rotation servo
module eye_socket_housing() {
    hull() {
        cylinder(d=eye_socket_dia + wall_thickness*2, h=wall_thickness);
        translate([0, 0, -eye_socket_depth/3])
            cylinder(d=eye_socket_dia + wall_thickness*4, h=1);
    }
}

// --- EYE SOCKET CAVITY ---
// Internal volume for IMX219 board + M12 fisheye lens adapter
// No rotation servo — fisheye 190°+ FOV covers full hemisphere
module eye_socket_cavity() {
    // Main cylindrical bore
    translate([0, 0, -eye_socket_depth])
        cylinder(d=eye_socket_dia, h=eye_socket_depth);

    // Dome viewport opening (wider than old flat viewport)
    cylinder(d=viewport_dia, h=wall_thickness + 2);

    // Dome retention lip recess (O-ring seat for dome rim)
    translate([0, 0, -viewport_recess])
        cylinder(d=viewport_dia + 2, h=viewport_recess);

    // Fisheye lens adapter bore (M12 mount, sits behind dome)
    translate([0, 0, -fisheye_length])
        cylinder(d=fisheye_od + print_tol*2, h=fisheye_length + 1);

    // CSI-2 ribbon cable exit channel (behind camera board)
    translate([-2, -2, -eye_socket_depth - 1])
        cube([4, 4, 5]);
}

// --- SNOUT DOME ---
// Rounded front cap
module snout_dome(w, h) {
    intersection() {
        // Sphere for dome shape
        scale([w/2 / snout_radius, h/2 / snout_radius, 1])
            sphere(r=snout_radius);

        // Clip to only the front hemisphere
        translate([-w, -h, -snout_extension])
            cube([w*2, h*2, snout_extension]);
    }
}

// --- DORSAL RIDGE STUB ---
// Start of dorsal ridge without servo slot (transition segment)
module dorsal_ridge_stub(l) {
    hull() {
        cube([dorsal_ridge_w, 1, l]);
        translate([dorsal_ridge_w/4, dorsal_ridge_h * 0.4, 0])
            cube([dorsal_ridge_w/2, 1, l]);
    }
}

// --- DOME VIEWPORT (acrylic hemisphere — separate part, not printed) ---
// Clear acrylic dome that seats into the eye socket retention lip.
// O-ring sealed at the rim. Houses the fisheye lens FOV.
module viewport_dome() {
    difference() {
        // Outer dome hemisphere
        intersection() {
            sphere(r=viewport_dome_r);
            // Clip to front hemisphere only
            translate([-viewport_dome_r, -viewport_dome_r, 0])
                cube([viewport_dia, viewport_dia, viewport_dome_h + 1]);
        }
        // Hollow interior (dome wall thickness)
        sphere(r=viewport_dome_r - viewport_wall);
    }
    // Flat rim flange for O-ring seat
    cylinder(d=viewport_dia, h=viewport_recess);
}

// --- PECTORAL FIN (separate print, flush mount) ---
module pectoral_fin() {
    // Simple paddle fin shape
    hull() {
        cube([pec_fin_w, 2, pec_fin_l]);
        translate([pec_fin_w/4, 0, pec_fin_l])
            cube([pec_fin_w/2, 1, 2]);
    }
}

// --- PREVIEW ---
if ($preview) {
    head_assembly(explode=0);

    // Show dome viewports (acrylic, translucent)
    color("LightCyan", 0.3) {
        w2 = seg_width(2);
        // Right dome — protruding outward (+X)
        translate([w2/2 + wall_thickness + 0.5, 0, seg_z(2) + seg_length(2)/2])
            rotate([0, 90, 0])
                viewport_dome();
        // Left dome — protruding outward (-X)
        translate([-(w2/2 + wall_thickness + 0.5), 0, seg_z(2) + seg_length(2)/2])
            rotate([0, -90, 0])
                viewport_dome();
    }
}
