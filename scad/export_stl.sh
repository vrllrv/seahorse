#!/bin/bash
# ============================================================
# SEAHORSE ROV — Batch STL Export Script
# Renders individual STL files from OpenSCAD modules
# Usage: bash export_stl.sh [openscad_path]
# ============================================================

OPENSCAD="${1:-openscad}"
OUTDIR="$(dirname "$0")/../stl"
SCADDIR="$(dirname "$0")"

mkdir -p "$OUTDIR/head"
mkdir -p "$OUTDIR/body"
mkdir -p "$OUTDIR/tail"
mkdir -p "$OUTDIR/flex"
mkdir -p "$OUTDIR/spine"
mkdir -p "$OUTDIR/accessories"

echo "=== SEAHORSE ROV STL Export ==="
echo "Output: $OUTDIR"
echo ""

# --- HEAD MODULE ---
echo "--- Head Module ---"

# Head segments 1-3 (full shell per segment)
for s in 1 2 3; do
    echo "  Rendering head segment $s..."
    "$OPENSCAD" -o "$OUTDIR/head/head_seg${s}.stl" \
        -D "render_part=\"head_seg${s}\"" \
        "$SCADDIR/export_parts.scad" 2>/dev/null
done

# Dome viewports (acrylic hemisphere — reference geometry for mold/procurement)
echo "  Rendering dome viewport..."
"$OPENSCAD" -o "$OUTDIR/head/viewport_dome.stl" \
    -D "render_part=\"viewport_dome\"" \
    "$SCADDIR/export_parts.scad" 2>/dev/null

# Pectoral fins
echo "  Rendering pectoral fin..."
"$OPENSCAD" -o "$OUTDIR/head/pectoral_fin.stl" \
    -D "render_part=\"pectoral_fin\"" \
    "$SCADDIR/export_parts.scad" 2>/dev/null

# --- DORSAL FIN ASSEMBLY ---
echo ""
echo "--- Dorsal Fin ---"

echo "  Rendering dorsal fin assembly..."
"$OPENSCAD" -o "$OUTDIR/body/dorsal_fin_assembly.stl" \
    -D "render_part=\"dorsal_fin_assembly\"" \
    "$SCADDIR/export_parts.scad" 2>/dev/null

# Individual fin rays (8 rays, for separate printing)
mkdir -p "$OUTDIR/body/fin_rays"
for i in $(seq 0 7); do
    echo "  Rendering fin ray $i..."
    "$OPENSCAD" -o "$OUTDIR/body/fin_rays/fin_ray_${i}.stl" \
        -D "render_part=\"fin_ray\"" \
        -D "render_seg=$i" \
        "$SCADDIR/export_parts.scad" 2>/dev/null
done

# --- BODY SEGMENTS (4-20) ---
echo ""
echo "--- Body & Mid Segments ---"

for s in $(seq 4 20); do
    # Each segment has 4 L-plates
    for q in 0 1 2 3; do
        qname=("DR" "DL" "VR" "VL")
        echo "  Rendering segment $s plate ${qname[$q]}..."
        "$OPENSCAD" -o "$OUTDIR/body/seg${s}_plate_${qname[$q]}.stl" \
            -D "render_part=\"segment_plate\"" \
            -D "render_seg=$s" \
            -D "render_quad=$q" \
            "$SCADDIR/export_parts.scad" 2>/dev/null
    done
done

# --- TAIL MODULE (21-28) ---
echo ""
echo "--- Tail Module ---"

for s in $(seq 21 28); do
    echo "  Rendering tail segment $s..."
    "$OPENSCAD" -o "$OUTDIR/tail/tail_seg${s}.stl" \
        -D "render_part=\"tail_seg\"" \
        -D "render_seg=$s" \
        "$SCADDIR/export_parts.scad" 2>/dev/null
done

# Grip pads (TPU)
for s in $(seq 23 28); do
    echo "  Rendering grip pad for segment $s (TPU)..."
    "$OPENSCAD" -o "$OUTDIR/tail/grip_pad_seg${s}_TPU.stl" \
        -D "render_part=\"grip_pad\"" \
        -D "render_seg=$s" \
        "$SCADDIR/export_parts.scad" 2>/dev/null
done

# Tendon spool
echo "  Rendering tendon spool..."
"$OPENSCAD" -o "$OUTDIR/tail/tendon_spool.stl" \
    -D "render_part=\"tendon_spool\"" \
    "$SCADDIR/export_parts.scad" 2>/dev/null

# --- FLEX ZONES (TPU) ---
echo ""
echo "--- Flex Zones (TPU) ---"

for s in $(seq 1 27); do
    echo "  Rendering flex zone $s (TPU)..."
    "$OPENSCAD" -o "$OUTDIR/flex/flex_zone_seg${s}_TPU.stl" \
        -D "render_part=\"flex_zone\"" \
        -D "render_seg=$s" \
        "$SCADDIR/export_parts.scad" 2>/dev/null
done

# --- SPINE SECTIONS ---
echo ""
echo "--- Spine Sections ---"

for s in $(seq 1 28); do
    echo "  Rendering spine section $s..."
    "$OPENSCAD" -o "$OUTDIR/spine/spine_seg${s}.stl" \
        -D "render_part=\"spine\"" \
        -D "render_seg=$s" \
        "$SCADDIR/export_parts.scad" 2>/dev/null
done

echo ""
echo "=== Export complete ==="
echo "Total files generated in: $OUTDIR"
find "$OUTDIR" -name "*.stl" | wc -l
echo "STL files"
