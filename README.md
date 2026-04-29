# SEAHORSE ROV

**Biomimetic seahorse-shaped underwater ROV for fishing scouting**

You're at the bank of a river. Pull the seahorse from your pack, power it on, toss it in. It rights itself and you're underwater -- 180° VR vision through the seahorse's eyes on your headset or phone. Look around freely while the depth pipeline maps structure in 3D behind the scenes. Steer it upstream, find a deep pool behind a boulder with fish holding, mark the GPS spot, recall the seahorse, and start casting to that exact position.

Works from a boat too -- drop it over the side and let it scout the area before you anchor up.

**NIR stealth vision** across all tiers -- 940nm IR LEDs invisible to fish. The seahorse sees what fish can't see. Night fishing, murky water, dawn/dusk -- NIR sees through it all.

---

## Key Specs (Scout / MVP 1)

| Parameter | Value |
|---|---|
| Overall length | 300 mm (28 segments) |
| Head width | 48 mm (sets stereo baseline) |
| Tail tip width | 15 mm |
| Wall thickness | 2.0 mm (ASA) |
| Spine bore | 10 mm ID / 12 mm OD |
| Vision | Dual IMX219 NoIR + fisheye lens adapters (190°+ FOV), dome viewports |
| NIR stealth | 940nm IR LED ring per eye -- invisible to fish, 2-5m stealth range |
| VR streaming | VR180 stereo via PiCam360 compression (~1.5 MBps over tether) |
| Depth mapping | Fisheye dewarp → OpenCV SGBM stereo disparity |
| Dorsal fin rays | 8 (MG90S servo each) |
| Max flex per joint | 15 deg body, 28 deg tail |
| Depth rating | 1-10 m (MVP 1) |
| Swim speed | ~0.2 m/s (fin-only) |
| Armor | Electrochemical mineral accretion (EMA) -- aragonite/brucite ceramic crust on PETG plates |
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
| Compute | Raspberry Pi 5 (4 GB), dual IMX219 NoIR cameras + fisheye lens adapters |
| Sensors | BNO085 IMU, MS5837-30BA depth, DS18B20 temp, FSR (tail tip) |
| Propulsion | 8x MG90S dorsal fin servos, 2x SG90 pectoral servos, 1x MG90S tail curl servo |
| Power | 2S 2200 mAh LiPo, PDB + BEC (5V/6V rails) |
| Harvesting | Flex solar cells (between fin rays), micro hydro turbine, BQ25570 MPPT |
| Structure | ASA 3D-printed plates, TPU 95A flex joints, 316 SS M2.5 fasteners |
| NIR Vision | 940nm IR LED rings (4-8x per eye socket), stealth illumination |
| Sealing | Silicone O-rings (1.5 mm cord), acrylic dome viewports, silicone fin membrane |
| EMA Armor | DC supply, Ti anode, conductive coat, marine salt electrolyte (one-time setup ~$130) |
| Tether | Cat5e (~5.5 mm OD), 50 m |

**Estimated BOM: ~$350-450 (Scout tier)** + ~$130 one-time EMA setup

Full BOM with part numbers and sources in `files/seahorse-mvp1.html` (BOM tab).

---

## Product Line

One modular platform, five configurations. Mini/Scout/Pro share the seahorse body platform. Sprint adds a rigid fairing + jet drive. Torpedo is a separate product line with shared electronics DNA.

| | Mini | Scout (MVP 1) | Pro | Sprint | Torpedo |
|---|---|---|---|---|---|
| **Product** | Seahorse | Seahorse | Seahorse | **Seahorse Sprint** | **Separate product** |
| **Size** | 15-20 cm | 25-35 cm | 40-50 cm | 35-45 cm (faired) | 50-80 cm (rigid) |
| **Body** | Segmented | Segmented | Segmented | **Faired seahorse** | **Rigid torpedo** |
| **Speed** | ~0.1 m/s | ~0.2 m/s | ~1 m/s | **~10 m/s burst (36 km/h)** | **~72 m/s burst (260 km/h)** |
| **Speed mode** | Patrol | Patrol | Patrol + thruster | **Patrol + burst escape** | **Burst transit → observe** |
| **Drone equiv.** | -- | -- | Slow walk | **DJI Mavic cruise (burst)** | **> DJI FPV manual (burst)** |
| **Camera** | 1x IMX219 NoIR | 2x IMX219 NoIR | 2x IMX219 NoIR | 2x IMX296 global shutter | IMX296 + sonar |
| **NIR** | 940nm ring (4 LEDs) | 940nm ring/eye | 940nm 8x LEDs/eye | 940nm flood + spot | 940nm terminal burst |
| **Shutter** | Rolling | Rolling | Rolling | **Global** | **Global** |
| **Framerate** | 30fps | 30fps | 30fps | **120-240fps** | **500fps burst** |
| **Compute** | Pi Zero 2W | Pi 5 | Pi 5 | **Jetson Orin Nano** | **FPGA + Jetson** |
| **Obstacle** | Visual | Visual + depth | Visual + depth | **Sonar 50m + visual** | **Sonar 100m+** |
| **Nav** | Tether 20-30m | Tether 50m | Tether/autonomous | **Autonomous (INS/DVL)** | **INS/DVL + wire-guide** |
| **VR** | Mono 360° | VR180 stereo | VR180 stereo | Recorded only | None (sonar display) |
| **Dorsal fins** | 4 rays | 8 rays | 12 rays + thruster | Fins (patrol) + jet (burst) | Rocket/turbine (burst) |
| **Battery** | 1S 1000 mAh | 2S 2200 mAh | 3S 4400 mAh | 3S-4S 4400+ mAh | 6S+ high-discharge |
| **Price est.** | ~$150-200 | ~$350-450 | ~$700-1000 | **~$2,000-3,000** | **~$15,000-30,000** |

**Stealth-first, burst when needed.** All tiers patrol on silent fins with NIR stealth (90%+ of operating time). Sprint adds burst escape (jet fires for 5-10s to dodge/reposition, then back to stealth). Torpedo adds burst transit (72 m/s to target zone, decelerate, observe). Like a real seahorse — 90%+ strike success rate because it hovers and waits, not because it's fast. Speed is defensive, not offensive.

**Upgrade path:** Mini → Scout → Pro → Sprint: same seahorse body, increasing capability. Sprint adds rigid fairing + burst jet over the same segments. Torpedo: separate product, shared vision stack.

---

## Roadmap

| Phase | Focus | Status |
|---|---|---|
| **Phase 1** | Fisheye stereo vision + VR + NIR -- Pi 5 + dual IMX219 NoIR fisheye, 940nm LED rings, calibration, VR180 via PiCam360, stealth mode validation | **Current** |
| **Phase 2** | Propulsion + tail -- dorsal fin wave, prehensile curl, buoyancy tuning | Next |
| **Phase 3** | Seahorse body + energy harvesting -- 3D printed segments, solar, turbine | Planned |
| **Phase 4** | Product -- waterproof integration, Mini/Scout/Pro configs, NIR across all tiers, field testing | Planned |
| **Phase 5** | Sprint -- rigid fairing, dual-mode (fin patrol + jet burst escape), global shutter + sonar during burst | Future |
| **Phase 6** | Torpedo -- supercavitation burst transit, two-phase mission (burst to target → observe) | Research |

---

## Design Principles

- **McKittrick & Meyers (UCSD)** -- Seahorse bony armor: 4 L-shaped interlocking plates per segment provide crush resistance + flex
- **Fin-only propulsion** -- Undulating dorsal fin wave for silent, low-turbidity movement (no propeller)
- **Prehensile tail** -- Tendon-driven curl for anchoring to structure during observation
- **Modular platform** -- Add/remove segments to resize; upgrade components without replacing the platform
- **Electrochemical mineral accretion** -- Biorock-inspired ceramic armor that self-heals by re-soaking; doubles as integrated ballast (2.9 g/cm³)

---

## License

Hardware design files: License TBD (considering [CERN-OHL-S-2.0](https://ohwr.org/cern_ohl_s_v2.txt))
Software: License TBD

---

*Active development project. Specifications subject to change.*
