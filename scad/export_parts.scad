// ============================================================
// SEAHORSE ROV — Part Export Dispatcher
// Called by export_stl.sh with -D render_part="..." -D render_seg=N
// Renders individual parts for STL export
// ============================================================

include <seahorse_dims.scad>
use <segment.scad>
use <head.scad>
use <tail.scad>
use <dorsal_fin.scad>

// --- COMMAND LINE PARAMETERS ---
render_part = "none";   // overridden via -D
render_seg  = 1;        // segment number
render_quad = 0;        // quadrant (0=DR, 1=DL, 2=VR, 3=VL)

// --- DISPATCHER ---
if (render_part == "head_seg1")
    head_segment_1();

if (render_part == "head_seg2")
    head_segment_2();

if (render_part == "head_seg3")
    head_segment_3();

if (render_part == "viewport_dome")
    viewport_dome();

if (render_part == "pectoral_fin")
    pectoral_fin();

if (render_part == "segment_plate") {
    plates = [
        [render_quad == 0, false, false, false],
        [false, render_quad == 1, false, false],
        [false, false, render_quad == 2, false],
        [false, false, false, render_quad == 3]
    ];
    segment(render_seg, show_plates=plates[render_quad]);
}

if (render_part == "tail_seg") {
    if (render_seg == 21)
        tail_segment_21();
    else if (render_seg == 23)
        tail_segment_23();
    else if (render_seg == 28)
        tail_segment_28();
    else
        tail_segment_generic(render_seg);
}

if (render_part == "grip_pad")
    grip_pad(render_seg);

if (render_part == "tendon_spool")
    tendon_spool();

if (render_part == "flex_zone") {
    if (render_seg >= 21)
        tail_flex_zone(render_seg);
    else
        flex_zone(render_seg);
}

if (render_part == "spine")
    spine_section(render_seg);

if (render_part == "dorsal_fin")
    dorsal_fin_export();

if (render_part == "dorsal_fin_assembly")
    dorsal_fin_assembly();

if (render_part == "fin_ray")
    fin_ray_export(render_seg);
