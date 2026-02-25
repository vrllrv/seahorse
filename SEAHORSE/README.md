# SEAHORSE ROV

**Biomimetic seahorse-shaped underwater ROV for fishing scouting**

You're at the bank of a river. Pull the seahorse from your pack, power it on, toss it in. It rights itself and you see a live stereo depth-mapped feed on your phone -- bottom structure, drop-offs, submerged logs, weed beds, and actual fish. Steer it upstream, find a deep pool behind a boulder with fish holding, mark the GPS spot, recall the seahorse, and start casting to that exact position.

Works from a boat too -- drop it over the side and let it scout the area before you anchor up.

---

## Key Specs (Scout / MVP 1)

| Parameter | Value |
|---|---|
| Overall length | 300 mm (28 segments) |
| Head width | 48 mm (sets stereo baseline) |
| Tail tip width | 15 mm |
| Wall thickness | 2.0 mm (ASA) |
| Spine bore | 10 mm ID / 12 mm OD |
| Dorsal fin rays | 8 (MG90S servo each) |
| Max flex per joint | 15 deg body, 28 deg tail |
| Depth rating | 1-10 m (MVP 1) |
| Swim speed | ~0.2 m/s (fin-only) |
| Battery | 2S 2200 mAh (~1.5 hr swim, 8-12 hr patrol) |

---

## Directory Structure

```
SEAHORSE/
  files/
    seahorse-mvp1.html              Full system design doc (8-tab interactive)
    seahorse-body-reference.html    Body & propulsion SVG reference diagrams
  scad/
    seahorse_dims.scad              Master parametric dimensions (all measurements)
    seahorse_scout.scad             Full 28-segment assembly (entry point)
    segment.scad                    Single body segment (4 L-plates, spine, flex zone)
    head.scad                       Head module (seg 1-3, eye sockets, pectoral fins)
    tail.scad                       Tail module (seg 21-28, tendon curl, grip pads)
    export_parts.scad               Part export dispatcher
    export_quick.scad               Low-res fast render for quoting
    export_stl.sh                   Batch STL export script
  stl/
    seahorse_scout_full.stl         Complete assembly (2.1 MB)
    head/head_assembly.stl          Head module
    body/body_seg10.stl             Sample body segment
    tail/tail_assembly.stl          Tail module
```

---

## Viewing the Design Documents

The HTML files are self-contained -- all CSS, JS, and SVG diagrams are inline. Open directly in any browser, no build step or server needed.

- **seahorse-mvp1.html** -- 8-tab system design document: system diagram, BOM, architecture, propulsion, body design, energy harvesting, product tiers, and development roadmap
- **seahorse-body-reference.html** -- SVG visual reference for segment cross-sections, side profile layout, fin mechanics, tail curl behavior, energy harvesting integration

---

## Working with the 3D Models

### Requirements
- [OpenSCAD](https://openscad.org/) (free, cross-platform)

### Getting Started
1. Open `scad/seahorse_scout.scad` in OpenSCAD
2. Press F5 for preview or F6 for full render

### Render Controls
Variables at the top of `seahorse_scout.scad`:

```openscad
show_head    = true;    // toggle head module
show_body    = true;    // toggle body segments 4-10
show_mid     = true;    // toggle mid segments 11-20
show_tail    = true;    // toggle tail module
show_spine   = true;    // toggle spine tubes
show_flex    = true;    // toggle TPU flex zones
explode      = 0;       // set > 0 for exploded view (try 10)
cross_section = false;  // set true for cutaway view
```

### Resolution
Change `$fn` in `seahorse_dims.scad` to control circle smoothness:
- `$fn = 16` -- fast preview (~seconds)
- `$fn = 48` -- production quality (~minutes)

### Parametric Dimensions
All measurements live in `scad/seahorse_dims.scad`. Change any parameter and all modules update automatically.

---

## STL Export

Pre-rendered STLs are in the `stl/` directory, ready for slicing in PrusaSlicer, Cura, or any slicer.

For batch export of all individual parts:
```bash
bash scad/export_stl.sh [path-to-openscad]
```

To view STL files without a slicer: drag and drop into [viewstl.com](https://www.viewstl.com/)

---

## BOM Summary

| Category | Components |
|---|---|
| Compute | Raspberry Pi 5 (4 GB), dual IMX219 cameras |
| Sensors | BNO085 IMU, MS5837-30BA depth, DS18B20 temp, FSR (tail tip) |
| Propulsion | 8x MG90S dorsal fin servos, 2x SG90 pectoral servos, 1x MG90S tail curl servo |
| Power | 2S 2200 mAh LiPo, PDB + BEC (5V/6V rails) |
| Harvesting | Flex solar cells (between fin rays), micro hydro turbine, BQ25570 MPPT |
| Structure | ASA 3D-printed plates, TPU 95A flex joints, 316 SS M2.5 fasteners |
| Sealing | Silicone O-rings (1.5 mm cord), acrylic viewports, silicone fin membrane |
| Tether | Cat5e (~5.5 mm OD), 50 m |

**Estimated BOM: ~$350-450 (Scout tier)**

Full BOM with part numbers and sources in `files/seahorse-mvp1.html` (BOM tab).

---

## Product Line

One modular platform, three configurations. Same L-plate geometry, spine channel, joint interface, and servo mounts across all tiers. Software auto-detects config and adapts.

| | Mini | Scout (MVP 1) | Pro |
|---|---|---|---|
| Size | 15-20 cm, 12-15 seg | 25-35 cm, 25-30 seg | 40-50 cm, 35+ seg |
| Dorsal fins | 4 rays | 8 rays | 12 rays + thruster |
| Speed | ~0.1 m/s | ~0.2 m/s | ~1 m/s transit, ~0.4 m/s silent |
| Battery | 1S 1000 mAh, ~30-45 min | 2S 2200 mAh, ~1.5 hr | 3S 4400 mAh, ~1 hr transit |
| Tail | Passive | Prehensile (tendon curl) | Advanced 2-axis |
| Harvesting | None | Solar + turbine | Solar + turbine + larger panels |
| Tether | 20-30 m | 50 m | 100 m or autonomous |
| Price est. | ~$150-200 | ~$350-450 | ~$700-1000 |

**Upgrade path:** A Mini buyer can add segments, battery, fin rays, and tail kit to upgrade to Scout. Same platform, separate SKUs.

---

## Roadmap

| Phase | Focus | Status |
|---|---|---|
| **Phase 1** | Stereo vision validation -- Pi 5 + dual IMX219, calibration, disparity maps | **Current** |
| **Phase 2** | Propulsion + tail -- dorsal fin wave, prehensile curl, buoyancy tuning | Next |
| **Phase 3** | Seahorse body + energy harvesting -- 3D printed segments, solar, turbine | Planned |
| **Phase 4** | Product -- waterproof integration, Mini/Scout/Pro configs, field testing | Planned |

---

## Design Principles

- **McKittrick & Meyers (UCSD)** -- Seahorse bony armor: 4 L-shaped interlocking plates per segment provide crush resistance + flex
- **Fin-only propulsion** -- Undulating dorsal fin wave for silent, low-turbidity movement (no propeller)
- **Prehensile tail** -- Tendon-driven curl for anchoring to structure during observation
- **Modular platform** -- Add/remove segments to resize; upgrade components without replacing the platform

---

## License

Hardware design files: License TBD (considering [CERN-OHL-S-2.0](https://ohwr.org/cern_ohl_s_v2.txt))
Software: License TBD

---

*Active development project. Specifications subject to change.*
