# SEAHORSE ROV Scout — Print & Assembly Guide

**156 STL files | 28 segments | 300mm nose-to-tail**

This guide walks you through printing every part and assembling the full Seahorse Scout ROV step by step. Parts are organized by print material so you can batch prints on the same filament.

---

## Bill of Print Materials

| Material | Parts | Nozzle | Bed | Notes |
|---|---|---|---|---|
| **ASA** | Body plates, head shells, tail segments, tendon spool | 240-260°C | 100-110°C | UV-resistant, outdoor/underwater rated. Enclosed printer required |
| **TPU 95A** | Flex zones (27), grip pads (6) | 220-230°C | 50-60°C | Direct drive extruder recommended. Print slow (20-30mm/s) |
| **PETG** (alt) | Any ASA part if no enclosure | 230-245°C | 75-85°C | Acceptable substitute, less UV stable |

### Print Settings (all parts)

| Setting | ASA/PETG | TPU 95A |
|---|---|---|
| Layer height | 0.2mm | 0.2mm |
| Perimeters | 3 | 2 |
| Infill | 20% gyroid | 15% gyroid |
| Top/bottom layers | 4 | 3 |
| Supports | Only where noted | None |
| Print tolerance | 0.2mm per side (built into models) | — |
| Orientation | Flat face down unless noted | Flat |

---

## Part Inventory

### HEAD MODULE — ASA — 5 parts

| # | File | Description | Print Time | Supports? |
|---|---|---|---|---|
| H1 | `stl/head/head_seg1.stl` | Snout — rounded dome, LED recess, spine bore | ~45min | Yes (dome overhang) |
| H2 | `stl/head/head_seg2.stl` | Eye sockets — dome viewport bores, pec fin recesses, CSI-2 channels | ~55min | Yes (socket bores) |
| H3 | `stl/head/head_seg3.stl` | Transition — tapers to body width, dorsal ridge stub, screw holes | ~35min | No |
| H4 | `stl/head/pectoral_fin.stl` | Pectoral fin paddle (print 2, one per side) | ~8min | No |
| H5 | `stl/head/viewport_dome.stl` | Dome viewport (reference only — actual part is clear acrylic) | ~20min | Yes (hemisphere) |

### BODY L-PLATES — ASA — 28 parts (segments 4-10)

Each body segment = 4 L-plates (Dorsal Right, Dorsal Left, Ventral Right, Ventral Left).
Print all 4 plates for one segment, assemble, then move to the next.

| Segment | Files | Size (w×h×l) | Has Dorsal Ridge? | Notes |
|---|---|---|---|---|
| **Seg 4** | `seg4_plate_DR/DL/VR/VL.stl` | 42×40×12mm | No | First body segment after head |
| **Seg 5** | `seg5_plate_DR/DL/VR/VL.stl` | 42×40×12mm | Yes — fin ray 0 | First dorsal servo slot |
| **Seg 6** | `seg6_plate_DR/DL/VR/VL.stl` | 42×40×12mm | No | Standard body |
| **Seg 7** | `seg7_plate_DR/DL/VR/VL.stl` | 42×40×12mm | Yes — fin ray 1 | Dorsal servo slot |
| **Seg 8** | `seg8_plate_DR/DL/VR/VL.stl` | 42×40×12mm | No | Standard body |
| **Seg 9** | `seg9_plate_DR/DL/VR/VL.stl` | 42×40×12mm | Yes — fin ray 2 | Dorsal servo slot |
| **Seg 10** | `seg10_plate_DR/DL/VR/VL.stl` | 42×40×12mm | No | Last body segment |

**Print orientation**: Lay each L-plate flat with the mating face (O-ring groove side) facing up. No supports needed — the L-shape prints flat.

**Per-plate print time**: ~12-15min. **Total for 28 plates**: ~6-7 hours.

### MID L-PLATES — ASA — 40 parts (segments 11-20)

Same 4-plate-per-segment structure. Segments taper from 42mm down to ~27mm width.

| Segment | Files | Approx Width | Has Dorsal Ridge? | Notes |
|---|---|---|---|---|
| **Seg 11** | `seg11_plate_DR/DL/VR/VL.stl` | 40mm | Yes — fin ray 3 | Body-to-mid transition |
| **Seg 12** | `seg12_plate_DR/DL/VR/VL.stl` | 38mm | No | |
| **Seg 13** | `seg13_plate_DR/DL/VR/VL.stl` | 37mm | Yes — fin ray 4 | |
| **Seg 14** | `seg14_plate_DR/DL/VR/VL.stl` | 35mm | No | |
| **Seg 15** | `seg15_plate_DR/DL/VR/VL.stl` | 33mm | Yes — fin ray 5 | |
| **Seg 16** | `seg16_plate_DR/DL/VR/VL.stl` | 31mm | No | |
| **Seg 17** | `seg17_plate_DR/DL/VR/VL.stl` | 30mm | Yes — fin ray 6 | |
| **Seg 18** | `seg18_plate_DR/DL/VR/VL.stl` | 28mm | No | |
| **Seg 19** | `seg19_plate_DR/DL/VR/VL.stl` | 26mm | Yes — fin ray 7 (last) | |
| **Seg 20** | `seg20_plate_DR/DL/VR/VL.stl` | 25mm | No | Last mid segment |

**Per-plate print time**: ~10-12min (shrinking). **Total for 40 plates**: ~7-8 hours.

### TAIL SEGMENTS — ASA — 8 parts

Tail segments are full shells (not 4-plate construction). Printed whole.

| # | File | Description | Print Time | Supports? |
|---|---|---|---|---|
| T21 | `stl/tail/tail_seg21.stl` | Curl servo mount — MG90S servo cavity, tendon channels | ~30min | Yes (servo cavity) |
| T22 | `stl/tail/tail_seg22.stl` | Standard tail, tendon routing | ~25min | No |
| T23 | `stl/tail/tail_seg23.stl` | Turbine cavity — water inlet/outlet ports | ~20min | Yes (turbine bore) |
| T24 | `stl/tail/tail_seg24.stl` | Standard tail + grip pad recess | ~25min | No |
| T25 | `stl/tail/tail_seg25.stl` | Standard tail + grip pad recess | ~25min | No |
| T26 | `stl/tail/tail_seg26.stl` | Standard tail + grip pad recess | ~25min | No |
| T27 | `stl/tail/tail_seg27.stl` | Standard tail + grip pad recess | ~25min | No |
| T28 | `stl/tail/tail_seg28.stl` | Tail tip — FSR recess, tether exit port, rounded end cap | ~40min | Yes (end cap) |

**Total tail**: ~3.5 hours.

### DORSAL FIN — 8 individual rays + 1 assembly

| # | File | Description | Print Time |
|---|---|---|---|
| F0-F7 | `stl/body/fin_rays/fin_ray_0.stl` through `fin_ray_7.stl` | Individual carbon fiber rod + servo horn hub + tip cap | ~5min each |
| F-ALL | `stl/body/dorsal_fin_assembly.stl` | All 8 rays + membrane (reference/display) | ~25min |

**Note**: The actual fin rays are carbon fiber rods press-fit into 3D-printed servo horn hubs. Print the hubs, insert 1.5mm carbon fiber rods. The STL includes the full geometry for reference.

### GRIP PADS — TPU 95A — 6 parts

| # | File | Segment | Print Time |
|---|---|---|---|
| G23 | `stl/tail/grip_pad_seg23_TPU.stl` | Seg 23 | ~8min |
| G24 | `stl/tail/grip_pad_seg24_TPU.stl` | Seg 24 | ~7min |
| G25 | `stl/tail/grip_pad_seg25_TPU.stl` | Seg 25 | ~7min |
| G26 | `stl/tail/grip_pad_seg26_TPU.stl` | Seg 26 | ~6min |
| G27 | `stl/tail/grip_pad_seg27_TPU.stl` | Seg 27 | ~6min |
| G28 | `stl/tail/grip_pad_seg28_TPU.stl` | Seg 28 | ~5min |

**Total grip pads**: ~40min. Print all 6 on one plate.

### FLEX ZONES — TPU 95A — 27 parts

One flex zone ring between every pair of adjacent segments (1-2, 2-3, ... 27-28).

| File Pattern | Description | Print Time Each |
|---|---|---|
| `stl/flex/flex_zone_seg1_TPU.stl` through `seg27_TPU.stl` | Ring gaskets with flex cuts. 2mm thick, diameter matches segment cross-section at that joint | ~4-5min |

**Total flex zones**: ~2 hours. Batch print — fit 6-8 per plate.

### SPINE SECTIONS — Reference Only — 28 parts

| File Pattern | Description |
|---|---|
| `stl/spine/spine_seg1.stl` through `seg28.stl` | 316SS stainless steel tube sections (12mm OD, 10mm ID) with tendon channels |

**Do not print these.** The spine is cut from 12mm OD / 10mm ID stainless steel tubing. The STLs are provided as dimensional reference for cutting lengths and drilling tendon guide holes.

### ACCESSORIES — ASA — 1 part

| # | File | Description | Print Time |
|---|---|---|---|
| A1 | `stl/tail/tendon_spool.stl` | Tendon spool — mounts on MG90S servo horn in seg 21. Two holes for Dyneema anchor | ~10min |

---

## Printing Order (recommended batches)

Print in assembly order so you can test-fit as you go.

### Batch 1 — Spine + Flex Zones (TPU)
**Material**: TPU 95A
**Why first**: These are the backbone. Everything threads onto the spine.

- [ ] Print all 27 flex zones — batch 6-8 per plate
- [ ] Cut 28 spine tube sections from 316SS tubing (lengths: 14mm×3, 12mm×7, 11mm×10, 8mm×8)
- [ ] Dry-fit spine sections with flex zones to verify total length (~300mm)

### Batch 2 — Head Module (ASA)
**Material**: ASA

- [ ] Print `head_seg1.stl` (supports on)
- [ ] Print `head_seg2.stl` (supports on)
- [ ] Print `head_seg3.stl`
- [ ] Print `pectoral_fin.stl` × 2
- [ ] Print `viewport_dome.stl` (reference — order acrylic domes separately)
- [ ] Dry-fit head segments onto spine sections 1-3 with flex zones

### Batch 3 — Body Segments 4-10 (ASA)
**Material**: ASA

For each segment (4 through 10):
- [ ] Print 4 L-plates (DR, DL, VR, VL)
- [ ] Assemble around spine section — plates interlock at overlaps
- [ ] Seat O-rings in grooves (1.5mm cord, silicone)
- [ ] Fasten with M2.5 screws + heat-set inserts

**Tip**: Print all DR plates first, then all DL, etc. — same orientation = same support settings.

### Batch 4 — Mid Segments 11-20 (ASA)
**Material**: ASA

Same as Batch 3, segments 11-20. Parts get progressively smaller.

- [ ] Print 40 L-plates (10 segments × 4 plates)
- [ ] Assemble each segment around spine + flex zone
- [ ] Install MG90S servos in dorsal ridge slots (segments 11, 13, 15, 17, 19)

### Batch 5 — Tail Segments 21-28 (ASA)
**Material**: ASA

- [ ] Print all 8 tail segments
- [ ] Print tendon spool
- [ ] Assemble onto spine sections 21-28 with flex zones
- [ ] Install MG90S curl servo in seg 21
- [ ] Route Dyneema tendon through spine tendon channels
- [ ] Attach tendon spool to servo horn

### Batch 6 — Grip Pads (TPU)
**Material**: TPU 95A

- [ ] Print all 6 grip pads on one plate
- [ ] Press-fit into ventral recesses of tail segments 23-28
- [ ] Verify micro-rib texture faces inward (grip surface)

### Batch 7 — Dorsal Fin Rays
**Material**: ASA (hubs only — rods are carbon fiber)

- [ ] Print 8 fin ray hub/tip assemblies
- [ ] Cut 8 carbon fiber rods (1.5mm dia, length per ray ~35mm)
- [ ] Press-fit rods into printed hubs
- [ ] Press-fit hub bases onto MG90S servo horns in segments 5,7,9,11,13,15,17,19
- [ ] Attach silicone membrane between ray tips (not printed — cast or sheet)

---

## Assembly Sequence

### Phase 1 — Spine Assembly

```
[Spine 1]—[Flex]—[Spine 2]—[Flex]—[Spine 3]—[Flex]—...—[Spine 28]
```

1. Thread tether cable (Cat5e) through all 28 spine sections
2. Thread 2× Dyneema tendons (0.5mm) through tendon channels
3. Slide flex zone rings between each spine section
4. Verify total assembled length is ~300mm
5. The spine is now a complete flexible backbone

### Phase 2 — Head Assembly

1. Slide `head_seg1` (snout) onto spine section 1
   - LED strip mounts in front face recess (20×6×3mm)
   - O-ring in rear groove
2. Place flex zone between seg 1 and seg 2
3. Slide `head_seg2` onto spine section 2
   - Insert IMX219 + fisheye lens into each eye socket bore (30mm dia)
   - Route CSI-2 ribbon cables through channels to spine
   - Seat acrylic dome viewports into retention lips, O-ring seal
   - Mount pectoral fins into flush recesses (one per side)
4. Place flex zone between seg 2 and seg 3
5. Slide `head_seg3` onto spine section 3
   - Route ribbon cables through to body
6. Fasten segments with M2.5 screws (4 per segment, one per quadrant)

### Phase 3 — Body Assembly (segments 4-10)

For each segment:

1. Place flex zone ring onto spine
2. Slide spine section into position
3. Assemble 4 L-plates around spine:
   - Start with **DR** (Dorsal Right) — vertical arm on right side, horizontal arm on top
   - Add **DL** (Dorsal Left) — mirrors DR, horizontal arms overlap at dorsal midline
   - Add **VR** (Ventral Right) — vertical arm on right, horizontal arm on bottom
   - Add **VL** (Ventral Left) — mirrors VR, horizontal arms overlap at ventral midline
4. Seat O-rings in both mating face grooves (front and back)
5. Insert alignment keys into key holes
6. Fasten with M2.5 pan-head screws into heat-set inserts
7. For segments with dorsal ridges (5, 7, 9): install MG90S servo into slot before closing dorsal plates

### Phase 4 — Mid Section Assembly (segments 11-20)

Same process as Phase 3. Segments taper — plates get smaller.

- Segments 11, 13, 15, 17, 19 have dorsal fin servo slots
- Install servos before closing dorsal plates
- Verify fin ray servo horn exits through slot

### Phase 5 — Tail Assembly (segments 21-28)

1. Install MG90S curl servo into `tail_seg21` cavity
2. Attach tendon spool to servo horn
3. Anchor Dyneema tendons to spool (2 holes — curl and uncurl)
4. Stack tail segments onto spine with flex zones
5. Press-fit TPU grip pads into ventral recesses (seg 23-28)
6. Install micro hydro turbine in seg 23 cavity
7. Install FSR pressure sensor in seg 28 tip recess
8. Route tether cable out through seg 28 exit port (8mm dia)
9. Pot tether exit with marine epoxy for waterproof seal

### Phase 6 — Dorsal Fin Installation

1. Press-fit fin ray hubs onto MG90S servo horns
2. Verify each ray sweeps freely (±45° from vertical)
3. Attach silicone membrane between ray tips
4. Test wave propagation: servos should produce traveling wave front-to-back

### Phase 7 — Sealing & Test

1. Verify all O-rings are seated (54 total — 2 per segment face × 27 joints)
2. Apply thin layer of silicone grease to all O-ring grooves
3. Tighten all M2.5 screws to snug (do not overtorque — ASA threads)
4. Pressure test: submerge head-first in bucket, watch for bubbles at joints
5. Electrical test: verify IMX219 feeds, servo sweep, LED ring, FSR response
6. Buoyancy check: should be slightly negative (sinks slowly). Adjust via ventral ballast rail weights

---

## Fastener & Seal Kit

| Item | Spec | Qty | Where |
|---|---|---|---|
| M2.5×8mm pan head screw | 316 SS | ~112 | 4 per segment × 28 segments |
| M2.5 heat-set insert | Brass, 3.5mm OD × 4mm deep | ~112 | Back face of each screw hole |
| O-ring | 1.5mm cord dia, silicone | ~54 | One per mating face groove |
| Silicone grease | Food-grade | 1 tube | All O-ring grooves |

---

## Time Estimates

| Phase | Print Time | Assembly Time |
|---|---|---|
| Flex zones (TPU) | ~2hr | — |
| Head module (ASA) | ~2.5hr | 30min |
| Body plates (ASA) | ~6.5hr | 1.5hr |
| Mid plates (ASA) | ~7.5hr | 1.5hr |
| Tail segments (ASA) | ~3.5hr | 45min |
| Grip pads (TPU) | ~40min | 10min |
| Fin ray hubs (ASA) | ~40min | 20min |
| Tendon spool (ASA) | ~10min | 5min |
| **Total** | **~23.5hr** | **~4.5hr** |

---

## File Tree

```
stl/
  seahorse_scout_full.stl          ← Full assembly (reference/display)
  head/
    head_assembly.stl              ← Head assembly (reference)
    head_seg1.stl                  ← Snout
    head_seg2.stl                  ← Eye sockets
    head_seg3.stl                  ← Transition
    pectoral_fin.stl               ← Paddle fin (print ×2)
    viewport_dome.stl              ← Dome viewport (acrylic reference)
  body/
    dorsal_fin_assembly.stl        ← All 8 rays + membrane (reference)
    seg4_plate_DR.stl              ← Segment 4, Dorsal Right
    seg4_plate_DL.stl              ← Segment 4, Dorsal Left
    seg4_plate_VR.stl              ← Segment 4, Ventral Right
    seg4_plate_VL.stl              ← Segment 4, Ventral Left
    ...                            ← Segments 5-20 (same pattern)
    seg20_plate_VL.stl
    fin_rays/
      fin_ray_0.stl                ← Ray 0 (mounts on seg 5)
      fin_ray_1.stl                ← Ray 1 (mounts on seg 7)
      fin_ray_2.stl                ← Ray 2 (mounts on seg 9)
      fin_ray_3.stl                ← Ray 3 (mounts on seg 11)
      fin_ray_4.stl                ← Ray 4 (mounts on seg 13)
      fin_ray_5.stl                ← Ray 5 (mounts on seg 15)
      fin_ray_6.stl                ← Ray 6 (mounts on seg 17)
      fin_ray_7.stl                ← Ray 7 (mounts on seg 19)
  tail/
    tail_assembly.stl              ← Tail assembly (reference)
    tail_seg21.stl                 ← Curl servo mount
    tail_seg22.stl
    tail_seg23.stl                 ← Turbine cavity
    tail_seg24.stl
    tail_seg25.stl
    tail_seg26.stl
    tail_seg27.stl
    tail_seg28.stl                 ← Tail tip + FSR + tether exit
    grip_pad_seg23_TPU.stl         ← TPU grip pad
    grip_pad_seg24_TPU.stl
    grip_pad_seg25_TPU.stl
    grip_pad_seg26_TPU.stl
    grip_pad_seg27_TPU.stl
    grip_pad_seg28_TPU.stl
    tendon_spool.stl               ← Servo horn spool
  flex/
    flex_zone_seg1_TPU.stl         ← Joint 1-2
    flex_zone_seg2_TPU.stl         ← Joint 2-3
    ...                            ← 27 total
    flex_zone_seg27_TPU.stl        ← Joint 27-28
  spine/
    spine_seg1.stl                 ← Reference for SS tube cutting
    ...                            ← 28 total
    spine_seg28.stl
```

---

## Troubleshooting

**L-plates don't interlock**: Check print tolerance. Sand overlap edges lightly. The 0.2mm tolerance per side assumes well-calibrated FDM.

**O-rings don't seat**: Groove is 1.8mm wide × 1.1mm deep for 1.5mm cord. If groove is too tight, run a 1.5mm drill bit through it. If too loose, use next cord size up (1.78mm / AS568-010).

**Flex zones too stiff**: The 8 flex cuts at 45° intervals create thin bridges. If too rigid, slice every other bridge with a razor. If too floppy, print with 3 perimeters instead of 2.

**Segments won't slide onto spine**: Spine bore is 12.4mm (12mm OD + 0.2mm tolerance per side). If tight, ream with a 12.5mm drill bit. Never force — cracking ASA is irreversible.

**Dorsal servo won't fit**: Servo slot is 12.2 × 28 × 22.5mm (MG90S exact dims + tolerance). If tight, check for support material in the slot. Sand or file as needed.

**Tail won't curl**: Check tendon routing — both tendons must be free through all spine channels. Check spool attachment to servo horn. Verify servo is getting PWM signal (500-2400μs range).
