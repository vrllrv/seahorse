// ============================================================
// SEAHORSE ROV — Parametric Dimensions
// Tier: Scout (MVP 1 baseline)
// All units in mm unless noted
// ============================================================

// --- GLOBAL ---
total_segments   = 28;
overall_length   = 300;       // total nose-to-tail
print_tol        = 0.2;       // FDM print tolerance per side
$fn              = 48;        // circle resolution (16=quick, 48=production)

// --- SEGMENT CROSS SECTION ---
head_width       = 48;        // widest segment (seg 1-2), sets stereo baseline
head_height      = 44;        // head height at widest
body_width       = 42;        // body zone (seg 4-10)
body_height      = 40;
tail_tip_width   = 15;        // final tail segment
tail_tip_height  = 13;
wall_thickness   = 2.0;       // ASA shell wall
plate_overlap    = 3.0;       // L-plate interlocking overlap

// --- SEGMENT LENGTH ---
// Each segment length = overall_length / total_segments (~10.7mm)
// Head segments are slightly longer, tail slightly shorter
seg_length_head  = 14;        // seg 1-3
seg_length_body  = 12;        // seg 4-10
seg_length_mid   = 11;        // seg 11-20
seg_length_tail  = 8;         // seg 21-28

// --- SPINE CHANNEL ---
spine_od         = 12;        // outer diameter (tube wall)
spine_id         = 10;        // inner diameter (clear bore)
// Contents: tether Cat5e (~5.5mm) + 2x Dyneema 0.5mm + flex wiring
// Total fill ~7mm, leaves ~1.5mm clearance per side

// --- O-RING SEALS ---
oring_cord_dia   = 1.5;       // cord cross section (standard 1.5mm)
oring_groove_w   = 1.8;       // groove width (cord + stretch)
oring_groove_d   = 1.1;       // groove depth (70% of cord dia)
oring_id_offset  = 1.0;       // inset from outer edge of mating face

// --- INTER-SEGMENT JOINTS ---
joint_flex_zone  = 2.0;       // TPU flex zone thickness between segments
body_flex_angle  = 15;        // max flex per joint, body zone (deg)
tail_flex_angle  = 28;        // max flex per joint, tail zone (deg)
joint_key_w      = 3.0;       // alignment key width
joint_key_d      = 1.5;       // alignment key depth

// --- DORSAL FIN SYSTEM ---
// MG90S servo: 22.5 x 12.2 x 28mm
servo_mg90s_l    = 22.5;      // length (along body axis)
servo_mg90s_w    = 12.2;      // width
servo_mg90s_h    = 28.0;      // height (drives dorsal ridge min height)
servo_flange_w   = 32.5;      // mounting flange width
servo_flange_t   = 2.5;       // flange thickness
servo_horn_r     = 10;        // horn radius

dorsal_ridge_h   = 32;        // total dorsal ridge height (servo 28 + 4mm clearance)
dorsal_ridge_w   = 16;        // ridge width at base
fin_ray_slot_w   = 14;        // slot width for servo + horn
fin_ray_slot_d   = 30;        // slot depth into ridge
fin_ray_height   = 25;        // exposed fin ray above ridge
fin_ray_count    = 8;         // Scout tier
fin_ray_spacing  = 2;         // segments between fin rays
fin_ray_first    = 5;         // first fin ray at segment 5
// Fin ray segments: 5, 7, 9, 11, 13, 15, 17, 19

// Solar cell recess between fin rays
solar_recess_d   = 0.8;       // flush-mount pocket depth
solar_cell_w     = 20;        // cell width between rays

// --- BALLAST RAIL (ventral) ---
ballast_rail_w   = 10;        // rail channel width
ballast_rail_d   = 4;         // rail depth
ballast_slot_l   = 8;         // weight slot length (Velcro mount)

// --- HEAD MODULE (seg 1-3) ---
// Eye sockets — side mounted, dome viewport + fisheye lens
eye_socket_dia   = 30;        // bore diameter for IMX219 + fisheye adapter
eye_socket_depth = 28;        // depth into head wall (no rotation servo needed)
viewport_dia     = 22;        // dome viewport outer diameter (hemisphere rim)
viewport_dome_r  = 11;        // dome hemisphere radius (viewport_dia / 2)
viewport_dome_h  = 8;         // dome protrusion height above head wall
viewport_wall    = 1.5;       // acrylic dome wall thickness
viewport_recess  = 1.5;       // recess lip for dome retention + O-ring seat
fisheye_od       = 14;        // M12 fisheye lens adapter outer diameter
fisheye_length   = 12;        // fisheye lens adapter length (behind dome)

// SG90 pectoral servo (eye rotation servo removed — fisheye covers 190°+)
servo_sg90_l     = 23.0;
servo_sg90_w     = 12.2;
servo_sg90_h     = 29.0;

// IMX219 camera board
cam_board_w      = 25;        // board width
cam_board_h      = 24;        // board height
cam_board_t      = 1.0;       // PCB thickness
cam_lens_dia     = 8;         // lens module diameter
cam_ribbon_w     = 16;        // CSI-2 ribbon cable width
cam_ribbon_slot  = 2;         // ribbon cable channel height

// Pectoral fins (flush mount)
pec_fin_w        = 12;        // fin width
pec_fin_l        = 20;        // fin length
pec_fin_servo_l  = 23;        // SG90 micro servo
pec_fin_recess   = 14;        // recess depth in head wall

// Snout
snout_radius     = 20;        // dome radius for rounded snout
snout_extension  = 10;        // how far snout extends beyond seg 1

// LED array
led_recess_w     = 20;        // LED strip pocket width
led_recess_h     = 6;         // pocket height
led_recess_d     = 3;         // pocket depth into front face

// --- TAIL MODULE (seg 21-28) ---
// Tendon curl mechanism
tendon_dia       = 0.5;       // Dyneema cable diameter
tendon_channel_d = 2.0;       // tendon guide channel diameter
tendon_offset    = 3.0;       // offset from spine center (inner/outer face)
curl_servo_seg   = 21;        // segment where MG90S curl servo mounts

// Grip pads
grip_seg_start   = 23;        // first grip pad segment
grip_seg_count   = 6;         // last 6 segments have grip pads
grip_pad_thick   = 1.5;       // TPU pad thickness
grip_rib_spacing = 0.5;       // micro-rib spacing for wet grip
grip_rib_depth   = 0.3;       // rib groove depth

// FSR sensor at tail tip
fsr_dia          = 12;        // FSR sensor diameter
fsr_recess_d     = 1.5;       // recess depth at tail tip

// Micro hydro turbine
turbine_dia      = 22;        // turbine outer diameter
turbine_length   = 15;        // turbine housing length
turbine_seg      = 23;        // segment where turbine sits (still 20-25mm interior)
turbine_inlet_d  = 8;         // water inlet diameter
turbine_outlet_d = 8;         // water outlet diameter

// Tether exit
tether_exit_dia  = 8;         // tether exit port diameter (Cat5e + potting)
tether_exit_seg  = 28;        // final segment

// --- FASTENERS ---
screw_dia        = 2.5;       // M2.5 316 SS
screw_head_dia   = 4.5;       // M2.5 pan head
screw_head_h     = 1.7;
screw_hole_tol   = 0.15;      // hole oversize for threading into ASA
insert_dia       = 3.5;       // heat-set insert OD (M2.5)
insert_depth     = 4.0;       // insert pocket depth

// --- DERIVED VALUES ---
// Taper function: width at segment n
// Linear taper from head_width (seg 1) to tail_tip_width (seg 28)
function seg_width(n) =
    (n <= 3) ? head_width - (n-1) * (head_width - body_width) / 3 :
    (n <= 10) ? body_width :
    body_width - (n - 10) * (body_width - tail_tip_width) / 18;

function seg_height(n) =
    (n <= 3) ? head_height - (n-1) * (head_height - body_height) / 3 :
    (n <= 10) ? body_height :
    body_height - (n - 10) * (body_height - tail_tip_height) / 18;

function seg_length(n) =
    (n <= 3)  ? seg_length_head :
    (n <= 10) ? seg_length_body :
    (n <= 20) ? seg_length_mid :
    seg_length_tail;

// Does this segment have a fin ray?
function has_fin_ray(n) =
    (n >= fin_ray_first) &&
    (n <= fin_ray_first + (fin_ray_count-1) * fin_ray_spacing) &&
    ((n - fin_ray_first) % fin_ray_spacing == 0);

// Is this segment in the grip zone?
function is_grip_seg(n) = (n >= grip_seg_start) && (n < grip_seg_start + grip_seg_count);

// Z position (cumulative) of segment n start
function seg_z(n) =
    (n <= 1) ? 0 :
    seg_z(n-1) + seg_length(n-1) + joint_flex_zone;
