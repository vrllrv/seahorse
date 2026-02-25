// ============================================================
// SEAHORSE ROV — Quick Export for Print Shop Quoting
// Simplified geometry, lower resolution for fast STL generation
// ============================================================

$fn = 16;  // Low res for fast render — increase to 48 for final

include <seahorse_dims.scad>
use <segment.scad>
use <head.scad>
use <tail.scad>

// Override show flags
show_head  = true;
show_body  = true;
show_mid   = true;
show_tail  = true;

// --- SIMPLIFIED FULL ASSEMBLY ---
// Outer shells only, no spine/flex internals — for visualization
module seahorse_quick() {
    // HEAD (seg 1-3)
    head_assembly(explode=0);

    // BODY (seg 4-10) — simplified as segment shells only
    for (s = [4:10]) {
        translate([0, 0, seg_z(s)])
            segment_shell(seg_width(s), seg_height(s), seg_length(s));
    }

    // MID (seg 11-20)
    for (s = [11:20]) {
        translate([0, 0, seg_z(s)])
            segment_shell(seg_width(s), seg_height(s), seg_length(s));
    }

    // TAIL (seg 21-28)
    translate([0, 0, seg_z(21)])
        tail_assembly(explode=0);
}

seahorse_quick();
