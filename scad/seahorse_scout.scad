// ============================================================
// SEAHORSE ROV — Scout Tier Full Assembly
// 28 segments: Head (1-3) + Body (4-10) + Mid (11-20) + Tail (21-28)
// ============================================================

include <seahorse_dims.scad>
use <segment.scad>
use <head.scad>
use <tail.scad>

// --- RENDER CONTROL ---
// Toggle these to show/hide sections
show_head    = true;
show_body    = true;
show_mid     = true;
show_tail    = true;
show_spine   = true;
show_flex    = true;

// Exploded view distance (0 = assembled)
explode      = 0;

// Cross-section cut (set to true to slice along XZ plane)
cross_section = false;

// --- FULL ASSEMBLY ---
module seahorse_scout(explode=0) {
    // HEAD MODULE (segments 1-3)
    if (show_head)
        head_assembly(explode);

    // BODY ZONE (segments 4-10)
    if (show_body)
        for (s = [4:10]) {
            translate([0, 0, seg_z(s)])
            body_segment(s, explode);
        }

    // MID ZONE (segments 11-20)
    if (show_mid)
        for (s = [11:20]) {
            translate([0, 0, seg_z(s)])
            mid_segment(s, explode);
        }

    // TAIL MODULE (segments 21-28)
    if (show_tail)
        translate([0, 0, seg_z(21)])
        tail_assembly(explode);
}

// --- BODY SEGMENT (4-10) ---
// Standard segments with full L-plate armor + dorsal fin rays
module body_segment(seg_n, explode=0) {
    // Segment armor plates
    color(body_color(seg_n), 0.85)
        segment(seg_n, explode=explode);

    // Spine section
    if (show_spine)
        color("Silver", 0.4)
            spine_section(seg_n);

    // Flex zone (between this segment and the next)
    if (show_flex && seg_n < 10)
        translate([0, 0, seg_length(seg_n)])
        color("OrangeRed", 0.5)
            flex_zone(seg_n);

    // Flex zone between head and body (segment 3→4 boundary)
    if (show_flex && seg_n == 4)
        translate([0, 0, -joint_flex_zone])
        color("OrangeRed", 0.5)
            flex_zone(3);
}

// --- MID SEGMENT (11-20) ---
// Transition zone: segments taper, dorsal fins continue through seg 19
module mid_segment(seg_n, explode=0) {
    // Segment armor plates
    color(mid_color(seg_n), 0.85)
        segment(seg_n, explode=explode);

    // Spine section
    if (show_spine)
        color("Silver", 0.4)
            spine_section(seg_n);

    // Flex zone
    if (show_flex && seg_n < 20)
        translate([0, 0, seg_length(seg_n)])
        color("OrangeRed", 0.5)
            flex_zone(seg_n);

    // Flex zone at body→mid boundary
    if (show_flex && seg_n == 11)
        translate([0, 0, -joint_flex_zone])
        color("OrangeRed", 0.5)
            flex_zone(10);
}

// --- COLOR FUNCTIONS ---
function body_color(s) =
    let(t = (s - 4) / 6)
    [0.27 + t*0.05, 0.51 + t*0.05, 0.71 - t*0.05];

function mid_color(s) =
    let(t = (s - 11) / 9)
    [0.35 + t*0.1, 0.58 - t*0.05, 0.65 - t*0.1];

// --- CROSS SECTION CUT ---
module cross_section_cut() {
    difference() {
        children();
        // Cut away the right half (positive X)
        translate([0, -200, -50])
            cube([400, 400, 500]);
    }
}

// --- OVERALL STATS (echoed to console) ---
module show_stats() {
    total_l = seg_z(28) + seg_length(28);
    echo(str("=== SEAHORSE SCOUT STATS ==="));
    echo(str("Total segments: ", total_segments));
    echo(str("Overall length: ", total_l, " mm"));
    echo(str("Head width: ", head_width, " mm"));
    echo(str("Tail tip width: ", tail_tip_width, " mm"));
    echo(str("Spine ID: ", spine_id, " mm"));
    echo(str("Wall thickness: ", wall_thickness, " mm"));
    echo(str("Fin ray count: ", fin_ray_count));
    echo(str("Fin ray segments: 5, 7, 9, 11, 13, 15, 17, 19"));
    echo(str("Grip segments: ", grip_seg_start, " to ", grip_seg_start + grip_seg_count - 1));
    echo(str("============================"));
}

// --- RENDER (preview + export) ---
show_stats();

if (cross_section) {
    cross_section_cut()
        seahorse_scout(explode=explode);
} else {
    seahorse_scout(explode=explode);
}
