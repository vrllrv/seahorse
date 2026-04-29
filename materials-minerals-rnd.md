# Materials & Minerals R&D — Electrochemical Mineralization

**Project:** Seahorse ROV MVP 1  
**Scope:** Bio-inspired mineral armor for modular body segments  
**Status:** Research & Prototyping  
**Last Updated:** 2026-02-25

---

## 01 — Concept Overview

The seahorse ROV body uses interlocking L-shaped plates that slide on impact, absorb crushing forces, and protect internal electronics. Bare ASA/PETG plates will wear, score, and deform over time in abrasive underwater environments (sand, rock, coral debris). Electrochemical mineral accretion (EMA) deposits a hard calcium carbonate / magnesium hydroxide shell onto plate surfaces, creating a ceramic-like armor layer bonded to the plastic core.

**Principle:** Low-voltage DC current passed through a conductive cathode (the plate) submerged in mineral-rich electrolyte causes dissolved calcium and magnesium ions to precipitate as solid mineral onto the cathode surface. No living organisms required.

**Inspiration:** Biorock reef restoration technology (Wolf Hilbertz, 1979). Adapted here from large-scale reef structures to precision-coated small parts.

**Target outcome:** A bio-composite plate — tough plastic core, hard mineral shell — that mimics the structure of natural seahorse bony armor and ceramic composite armor systems.

---

## 02 — Why Mineralize the ROV Body

| Benefit | Mechanism | Relevant Section |
|---|---|---|
| Impact hardness | Mineral crust absorbs and distributes contact force before plastic deforms | Body Ref §06 — Impact Behavior |
| Wear resistance | Sliding plate interfaces become mineral-on-mineral instead of plastic-on-plastic | Body Ref §03a — Gliding Joint |
| Integrated ballast | Mineral density (~2.9 g/cm³) adds mass precisely where deposited; tune crust thickness per freshwater/saltwater config | Body Ref §07 — Buoyancy System |
| Sacrificial armor | Cracked mineral can be re-grown by re-soaking damaged plates; plastic core stays intact | Body Ref §06 — Impact Behavior |
| UV / abrasion shield | Mineral layer protects underlying plastic from UV degradation and sand scoring | 3D Print Notes |
| Acoustic dampening | Dense mineral surface reduces plastic resonance — quieter operation near fish | Body Ref §05 — Dorsal Fin |

---

## 03 — What to Mineralize / What to Mask

### Mineralize (hard armor surfaces)

- All four L-shaped plates per segment (A, B, C, D) — outer faces
- Head plates around eye sockets (NOT the viewport glass)
- Tail segment outer plates
- Dorsal ridge / fin ray mount surfaces (optional — adds stiffness)

### Mask / Do NOT mineralize

- O-ring grooves (dimensional precision critical for seal)
- TPU 95A flex joints between segments (must stay elastic)
- Tail grip pads (ridged TPU must stay rubbery)
- Spine channel interior (tether + wiring clearance)
- Camera viewport recesses (optical clarity)
- Solar cell pockets (electrical contact surface)
- All internal electronics bays
- Fastener holes and threads (316 SS — maintain tolerances)

### Masking methods

- Kapton tape for flat surfaces and grooves
- Liquid latex / rubber cement for complex curves (peels off after)
- Wax fill for channels and holes (melts out with warm water post-process)

---

## 04 — Electrolyte Formulations

### 04a — Seawater Baseline (simplest)

| Component | Amount per 10L | Purpose |
|---|---|---|
| Tap water (dechlorinated) | 10 L | Solvent |
| Aquarium marine salt mix | 350 g (35 ppt salinity) | Ca²⁺, Mg²⁺, carbonate source |

Natural seawater contains ~400 ppm Ca²⁺ and ~1280 ppm Mg²⁺. Standard marine salt mix replicates this. Cheapest and easiest starting point. Deposits a mix of aragonite (CaCO₃) and brucite (Mg(OH)₂).

Expected deposition: ~0.5–2 mm/month at low voltage.

### 04b — Calcium-Enriched (faster, harder crust)

| Component | Amount per 10L | Purpose |
|---|---|---|
| Tap water (dechlorinated) | 10 L | Solvent |
| Aquarium marine salt mix | 350 g | Base mineral content |
| Calcium chloride (CaCl₂) | 10–20 g | Boost Ca²⁺ to ~800–1200 ppm |
| Sodium bicarbonate (NaHCO₃) | 5–10 g | Boost carbonate alkalinity |

Higher calcium concentration accelerates aragonite deposition and produces a denser, harder crust with less brucite (brucite is softer). Monitor pH — target 8.0–8.4. If pH drops below 7.8, add more sodium bicarbonate.

Expected deposition: ~1–4 mm/month at moderate voltage.

### 04c — Freshwater Mineral Bath (no salt, simplified)

| Component | Amount per 10L | Purpose |
|---|---|---|
| Distilled or RO water | 10 L | Clean solvent |
| Calcium chloride (CaCl₂) | 15–25 g | Ca²⁺ ion source |
| Sodium bicarbonate (NaHCO₃) | 10–15 g | Carbonate ion source |
| Magnesium sulfate (MgSO₄ / Epsom salt) | 5–10 g | Optional — adds brucite for texture |

For situations where marine salt is unavailable or undesirable. All components available at grocery/hardware stores. Produces primarily calcite (CaCO₃). Slightly softer than aragonite but still far harder than plastic.

---

## 05 — Electrical Setup

### Hardware

| Component | Specification | Approx. Cost |
|---|---|---|
| DC power supply | Adjustable 0–30V, 0–5A bench supply | $40–80 |
| Cathode | ROV plate (conductive-coated) | — |
| Anode | Titanium mesh or 316 stainless steel plate | $15–30 |
| Wiring | Silicone-insulated 18 AWG marine wire | $10 |
| Tank | Plastic storage bin, 20–40 L | $10–20 |
| Multimeter | For monitoring voltage and current | $15–30 |

### Making PETG/ASA Plates Conductive

The cathode must be electrically conductive. Options ranked by ease:

1. **Conductive spray paint** (graphite or nickel) — spray outer surfaces, connect wire with conductive epoxy or alligator clip. Easiest for prototyping. ~$15/can.
2. **Copper conductive paint** (MG Chemicals 843AR) — brush-on, better conductivity than graphite spray. ~$25.
3. **Conductive filament** — print plates directly in carbon-fiber-filled PETG. Marginal conductivity, may need supplemental coating. Variable results.
4. **Electroless copper plating** — chemical bath deposits thin copper layer on plastic. Best conductivity, most effort. Good for production runs.
5. **Wire wrap** — wrap fine copper or steel wire around/through plate geometry, connect as cathode. Crude but works for early tests.

### Voltage & Current Parameters

| Parameter | Conservative | Moderate | Aggressive |
|---|---|---|---|
| Voltage | 3–5 V | 6–9 V | 10–12 V |
| Current density | 0.5–1 A/m² | 1–3 A/m² | 3–5 A/m² |
| Deposition rate | Slow, dense, hard | Medium, good balance | Fast, more porous, softer |
| Crystal structure | Tight aragonite | Mixed | Loose, more brucite |
| Recommended for | Final production parts | General prototyping | Quick proof-of-concept |

**Key relationships:**

- Lower voltage → slower deposition, denser and harder crystal structure
- Higher voltage → faster deposition, more porous and chalky
- Sweet spot for armor application: 6V, ~2 A/m² — balances speed with material quality
- Temperature affects deposition: warmer water (25–30°C) accelerates slightly; keep below 35°C

---

## 06 — Experiment Plan — Phase 1 (Proof of Concept)

### Objective

Validate mineral deposition on conductive-coated PETG plate geometry. Measure deposition rate, adhesion, hardness, and sliding behavior.

### Test Specimens

Print 12 identical single-plate test coupons (simplified L-shape, ~40mm segment scale). Divide into 4 groups of 3 (triplicate for each condition).

| Group | Coating | Voltage | Electrolyte | Duration |
|---|---|---|---|---|
| A | Graphite spray | 3V | Seawater baseline (04a) | 14 days |
| B | Graphite spray | 6V | Seawater baseline (04a) | 14 days |
| C | Graphite spray | 6V | Calcium-enriched (04b) | 14 days |
| D | Copper paint | 6V | Calcium-enriched (04b) | 14 days |

### Measurements (Day 0, 7, 14)

- **Mass** (digital scale, 0.01g resolution) — track deposition rate
- **Thickness** (digital calipers at 3 marked points per coupon) — measure crust growth
- **Photos** (macro, consistent lighting) — document surface texture
- **Scratch test** (try to scratch crust with fingernail, copper coin, steel nail) — qualitative hardness
- **Adhesion test** (flex coupon, try to peel/flake crust) — coating bond strength

### Phase 1 Success Criteria

- Visible, adherent mineral crust ≥0.5mm on at least one group
- Crust survives moderate flexing without delaminating
- No degradation of underlying PETG geometry

### Timeline

| Week | Activity |
|---|---|
| 1 | Print coupons, acquire materials, prep conductive coatings |
| 2 | Coat coupons, set up tank, begin electrolysis |
| 3 | Day 7 measurements, adjust current if needed, photo documentation |
| 4 | Day 14 final measurements, pull all specimens, rinse + dry |
| 5 | Analysis, document results, plan Phase 2 |

---

## 07 — Experiment Plan — Phase 2 (Functional Segment Test)

### Objective

Mineralize a complete 4-plate segment assembly. Test sliding joint behavior, impact resistance, and o-ring seal integrity with mineralized plates.

### Specimens

- 3 complete segments (4 plates each), assembled with o-rings
- All plates coated with best-performing method from Phase 1
- O-ring grooves masked with Kapton tape
- Soaked at optimal voltage/electrolyte from Phase 1 results

### Tests

**Slide test:** Manually compress segment, measure force required vs bare PETG segment. Mineral-on-mineral sliding should be smooth, not gritty. If gritty, sand contact faces lightly before assembly.

**Impact test:** Drop 500g weight from 30cm onto segment, measure deformation. Compare mineralized vs bare PETG. Target: ≤50% deformation of bare PETG result.

**Seal test:** Submerge assembled segment to 1m depth for 1hr. Check for water ingress past o-rings. Mineral crust must not have encroached into o-ring grooves.

**Buoyancy measurement:** Weigh segment in air and submerged. Calculate displaced volume and effective density. Map crust thickness to added mass for ballast planning.

### Phase 2 Success Criteria

- Plates slide freely when compressed (no binding from crust)
- O-ring seal uncompromised
- Impact resistance improved over bare PETG
- Buoyancy delta is measurable and predictable

---

## 08 — Post-Processing Protocol

After pulling mineralized plates from the electrolyte bath:

1. **Fresh water rinse** — submerge in clean fresh water for 24 hours. Removes residual salt and electrolyte from pores.
2. **Light scrub** — soft nylon brush to remove any loose or flaky deposits. Do NOT wire brush — preserve crust integrity.
3. **Inspect** — check for crust intrusion into masked areas (o-ring grooves, fastener holes). Clean with dental pick or craft knife if needed.
4. **Dry** — air dry 24–48 hours in warm, ventilated space. Or 4–6 hours with fan/low heat (<50°C to avoid PETG warping).
5. **Optional: seal** — clear matte polyurethane spray or marine epoxy thin coat on outer surfaces. Prevents chalking, adds waterproofing to porous mineral layer, slight gloss. Skip if re-mineralization (repair soak) is planned later.
6. **Dimensional check** — calipers on critical interfaces. Crust adds thickness — if plates are too tight in assembly, light sanding on contact edges.

**Odor:** Electrochemical deposits are inorganic mineral — no biological tissue, no rot, no significant smell. A faint mineral/salt smell may be present when first pulled; gone after rinse and dry. No bleach soak required (unlike live coral specimens).

---

## 09 — Repair & Re-Mineralization

Damaged or cracked mineral crust can be repaired by re-soaking the affected plate.

1. Clean damaged area — remove loose fragments
2. Re-coat with conductive paint if the base coating is exposed or damaged
3. Re-mask protected areas
4. Submerge in electrolyte, connect as cathode, run for 7–14 days
5. New mineral deposits will fill cracks and rebuild the crust layer

This is a significant advantage over traditional coatings (paint, cerakote, anodizing) which require stripping and re-applying. Mineral crust self-heals by re-immersion. Field repair is theoretically possible with a portable tank and battery.

---

## 10 — Ballast Integration Strategy

Mineral crust density: ~2.9 g/cm³  
PETG density: ~1.27 g/cm³  
Seawater density: ~1.025 g/cm³  
Freshwater density: ~1.0 g/cm³

Every 1mm of mineral crust on a 40mm segment plate face adds approximately 2–4g of mass (depending on plate surface area and crust porosity). Across a full ROV body (estimated 20–28 plates), this translates to meaningful ballast.

| Crust Thickness | Est. Added Mass (full body) | Use Case |
|---|---|---|
| 0.5 mm | ~25–40 g | Light coating, UV/wear protection only |
| 1.0 mm | ~50–80 g | Moderate armor, partial ballast offset |
| 2.0 mm | ~100–160 g | Full armor, significant ballast — saltwater config |
| 3.0+ mm | ~150–240 g | Heavy armor — high-current / debris-heavy environments |

**Strategy:** Maintain two crust thickness specifications:

- **Freshwater variant:** Thinner crust (0.5–1.0 mm). Lighter body. Less ballast needed on ventral rail.
- **Saltwater variant:** Thicker crust (1.5–2.5 mm). Heavier body compensates for increased buoyancy. Reduces or eliminates need for external ballast weights.

Same printed plates, different soak durations. No design changes required.

---

## 11 — Material Properties Comparison

| Property | PETG (bare) | Mineral Crust (aragonite) | Composite (PETG + crust) |
|---|---|---|---|
| Density | 1.27 g/cm³ | 2.9 g/cm³ | 1.5–2.0 g/cm³ (varies) |
| Compressive strength | 50–75 MPa | 30–100 MPa | Combined: higher effective |
| Tensile strength | 50 MPa | ~5–10 MPa (brittle) | PETG dominates |
| Impact behavior | Deforms, recovers | Cracks, shatters | Crust absorbs + PETG holds |
| Hardness (Mohs) | ~2–3 | ~3.5–4 | Hard shell, tough core |
| UV resistance | Moderate (ASA better) | Excellent | Excellent |
| Abrasion resistance | Low–moderate | High | High |
| Saltwater resistance | Good (PETG/ASA) | Native mineral | Excellent |
| Thermal limit | ~70°C (PETG) | >300°C | Limited by PETG |
| Repairability | Reprint | Re-soak | Re-soak affected plates |

---

## 12 — Safety Notes

- Electrolysis produces small amounts of **chlorine gas** when using saltwater. Always run in a **well-ventilated area** or outdoors. Do not seal the tank.
- Avoid skin contact with concentrated calcium chloride — mild irritant. Gloves recommended when mixing electrolytes.
- Low voltage DC (3–12V) is safe to handle, but do not touch electrodes while energized in water.
- Titanium anodes are inert and preferred. If using steel anodes, they will corrode and release iron — electrolyte will turn brown/orange. Non-toxic but messy. Replace anodes periodically.
- Dispose of spent electrolyte responsibly — it's essentially salty mineral water. Safe for drain disposal in most jurisdictions. Check local regulations if using enriched formulations.

---

## 13 — Bill of Materials — Phase 1

| Item | Source | Est. Cost |
|---|---|---|
| Adjustable DC power supply (0–30V 5A) | Amazon / electronics supplier | $50 |
| Titanium mesh sheet (100×200mm) | Amazon / eBay | $20 |
| Graphite conductive spray (1 can) | Amazon (MG Chemicals) | $15 |
| Copper conductive paint (1 jar) | Amazon (MG Chemicals 843AR) | $25 |
| Aquarium marine salt mix (5 kg) | Pet store / Amazon | $15 |
| Calcium chloride (500g, food grade) | Homebrew supplier / Amazon | $8 |
| Sodium bicarbonate (500g) | Grocery store | $3 |
| Plastic storage bin (30–40 L) | Hardware store | $10 |
| Silicone wire (18 AWG, 3m) | Amazon | $8 |
| Alligator clips (10 pack) | Amazon | $5 |
| Digital calipers | Amazon | $15 |
| Kapton tape (roll) | Amazon | $8 |
| PETG filament (for test coupons) | Existing stock | — |
| **Total** | | **~$180** |

---

## 14 — Open Questions for Further Research

- **Crystal structure control:** Can electrolyte chemistry or pulsed current (rather than constant DC) encourage specific crystal orientations for improved hardness or texture?
- **Coloration:** Mineral deposits are naturally white/grey. Can metal salt additives (iron, copper, manganese) introduce color tinting during deposition? Could be useful for species-specific camouflage patterns.
- **Conductive filament direct printing:** If carbon-filled PETG achieves sufficient conductivity, the spray-coating step could be eliminated entirely. Needs resistivity testing.
- **Adhesion promoters:** Would a thin calcium phosphate primer (brushed on before conductive coat) improve mineral-to-plastic bond strength?
- **Long-term durability in field:** How does the mineral crust perform after 50+ dives? Wear rate on sliding joints? Crust integrity after repeated impacts?
- **Hybrid approach:** Electrochemical base layer (fast, controlled) followed by short-term biological immersion (coralline algae, biofilm) for natural camouflage texture on top?
- **Acoustic properties:** Does mineral crust change the acoustic signature of the ROV body? Potential benefit for stealth near fish. Worth measuring with hydrophone.

---

## References

- Hilbertz, W. (1979). Electrodeposition of minerals in sea water: Experiments and applications. *IEEE Journal of Oceanic Engineering*.
- Goreau, T.J. & Hilbertz, W. (2005). Marine ecosystem restoration: costs and benefits for coral reefs. *World Resource Review*.
- Porter, M.M., Adriaens, D., Hatton, R.L., Meyers, M.A., & McKittrick, J. (2015). Why the seahorse tail is square. *Science*, 349(6243).
- UCSD Seahorse Armor Research — https://today.ucsd.edu/story/seahorses_armor_gives_engineers_insight_into_robotics_designs
- Biorock Technology — https://www.biorock.org

---

*This document is part of the Seahorse ROV project documentation. See [Body & Propulsion Reference](body-reference.html) for segment geometry and assembly details.*
