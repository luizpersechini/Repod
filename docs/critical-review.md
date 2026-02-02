# Critical Design Review & Manufacturing Guide

## STOP - Read This Before Manufacturing

This document identifies potential issues, risks, and solutions for manufacturing the Repod case. Review thoroughly before ordering any prints or machining.

---

## 1. CRITICAL MEASUREMENTS TO VERIFY

### Before Spending Any Money:

#### A. Verify Your Watch Dimensions
```
REQUIRED: Measure YOUR specific watch with calipers!

Apple's specs say 38.6 × 33.3 × 11.4 mm, but:
- Cases/screen protectors add thickness
- Manufacturing tolerances vary
- Wear/damage may affect fit
```

**Action Items:**
- [ ] Measure watch height with calipers: _____ mm
- [ ] Measure watch width with calipers: _____ mm
- [ ] Measure watch depth with calipers: _____ mm
- [ ] Measure with any screen protector installed
- [ ] Note band lug protrusion if keeping band

#### B. Verify Your Charger Dimensions
```
CRITICAL: Apple chargers vary in size!

Different generations have different diameters:
- Original puck: ~28mm
- Some third-party: 30-35mm
- Current design assumes: 32mm hole
```

**Action Items:**
- [ ] Measure charger puck diameter: _____ mm
- [ ] Measure cable thickness: _____ mm
- [ ] Test if charger reaches through 2mm back plate

#### C. Paper/Cardboard Mockup Test
```
HIGHLY RECOMMENDED: Before printing, make a cardboard mockup!

1. Print 2D template at 100% scale
2. Cut out and fold into box shape
3. Test watch fit and access points
4. Verify it fits in pocket/on desk comfortably
```

---

## 2. POTENTIAL FAILURE POINTS

### HIGH RISK Issues

#### Issue #1: Watch Won't Fit
**Problem:** Pocket too small due to printing tolerances
**Likelihood:** HIGH if using FDM printing
**Impact:** Unusable print, wasted material/money

**Prevention:**
- Add 0.3-0.5mm extra clearance for FDM
- Use 0.2mm clearance for SLA/CNC
- Print a test pocket piece first (just the cavity)

**OpenSCAD Parameter to Adjust:**
```scad
pocket_clearance = 0.7;  // Increase from 0.5 to 0.7 for FDM
```

#### Issue #2: Crown Access Blocked
**Problem:** Can't rotate Digital Crown or press it
**Likelihood:** MEDIUM
**Impact:** Major functionality loss

**Prevention:**
- Cutout is 10×10mm - should be adequate
- Verify crown position on YOUR watch
- Consider enlarging to 12×12mm for safety

**OpenSCAD Parameter to Adjust:**
```scad
crown_cutout_width = 12.0;   // Increase from 10.0
crown_cutout_height = 12.0;  // Increase from 10.0
```

#### Issue #3: Display Not Visible
**Problem:** Window misaligned with watch screen
**Likelihood:** LOW (centered design)
**Impact:** Defeats purpose of case

**Prevention:**
- Window is 28×24mm, screen is ~27×22mm visible
- Should have 0.5-1mm margin for alignment
- Test with paper mockup first

#### Issue #4: Charger Won't Fit
**Problem:** Charging port too small or misaligned
**Likelihood:** MEDIUM-HIGH
**Impact:** Can't charge without removing watch

**Prevention:**
- Measure YOUR charger before printing
- Current design: 32mm hole
- Consider increasing to 35mm for universal fit

**OpenSCAD Parameter to Adjust:**
```scad
charging_diameter = 35.0;  // Increase from 32.0
```

### MEDIUM RISK Issues

#### Issue #5: Warping During Print
**Problem:** Case warps, won't sit flat, watch won't fit
**Likelihood:** MEDIUM for large flat surfaces
**Impact:** Unusable print

**Prevention:**
- Use heated bed: 60°C for PLA, 80°C for PETG
- Use brim (5-8mm) for bed adhesion
- Enclose printer for ABS
- Avoid drafts during printing
- Cool slowly (don't open enclosure immediately)

#### Issue #6: Layer Separation
**Problem:** Layers delaminate under stress
**Likelihood:** MEDIUM for thin walls
**Impact:** Structural failure

**Prevention:**
- Print at higher temperature (upper range)
- Increase flow rate 2-5%
- Use 3-4 perimeters (our walls are 2.5mm = good)
- Avoid under-extrusion

#### Issue #7: Click Wheel Detail Lost
**Problem:** Fine engraving fills in or doesn't print clearly
**Likelihood:** HIGH for FDM at 0.8mm depth
**Impact:** Cosmetic only

**Prevention:**
- Increase engraving depth to 1.2mm for FDM
- Use SLA resin for fine detail
- Consider painting/filling after print
- Post-process with fine needle file

**OpenSCAD Parameter to Adjust:**
```scad
wheel_depth = 1.2;  // Increase from 0.8 for FDM
```

### LOW RISK Issues

#### Issue #8: Rough Surface Finish
**Problem:** Visible layer lines, not smooth
**Likelihood:** HIGH for FDM (expected)
**Impact:** Cosmetic

**Prevention:**
- Use 0.12mm layer height for finer finish
- Sand with 220→400→800 grit
- Use filler primer and paint
- Consider SLA for smooth finish

#### Issue #9: Support Removal Damage
**Problem:** Marks left from removing supports
**Likelihood:** MEDIUM for display window overhang
**Impact:** Cosmetic

**Prevention:**
- Use tree supports (better surface finish)
- Set support Z distance 0.2mm
- Orient print with display window UP
- Post-process with fine sanding

---

## 3. 3D PRINTING REQUIREMENTS

### Minimum Equipment Needed

| Item | Purpose | Cost (Brazil) |
|------|---------|---------------|
| FDM Printer 180mm+ bed | Fits 75mm case | R$ 1.500 - 8.000 |
| Calipers (digital) | Measuring | R$ 50 - 150 |
| PLA/PETG filament 1kg | Material | R$ 100 - 200 |
| Sandpaper set | Finishing | R$ 30 - 50 |
| Primer spray | Finishing | R$ 40 - 80 |

### Recommended Print Settings

#### For FDM (Ender 3, Prusa, etc.)

```
Material: PETG (recommended) or PLA+
Layer Height: 0.2mm (0.12mm for detail)
Nozzle: 0.4mm
Infill: 25-30%
Perimeters: 3-4
Top/Bottom: 4 layers
Print Speed: 50mm/s
First Layer Speed: 25mm/s

Bed Temperature:
  PLA: 60°C
  PETG: 75°C
  ABS: 100°C (with enclosure)

Nozzle Temperature:
  PLA: 210°C
  PETG: 240°C
  ABS: 245°C

Supports: YES
  Type: Tree or Organic
  Overhang Angle: 45°
  Z Distance: 0.2mm
  Support Interface: Yes

Adhesion: Brim
  Brim Width: 6mm
```

#### For SLA/Resin

```
Layer Height: 0.05mm
Exposure Time: Per resin specs
Bottom Exposure: 35-60s
Lift Speed: 1-2mm/s
Orientation: 45° angle
Support Density: Medium
Support Tip: 0.3mm

Post-Processing:
  1. IPA wash 3-5 minutes
  2. UV cure 10-20 minutes
  3. Remove supports
  4. Sand if needed
  5. Final UV cure 5 minutes
```

### Print Orientation

```
RECOMMENDED: Front face UP

     ┌─────────────┐
     │   Display   │  ← Window facing ceiling
     │   Window    │
     │             │
     │  ○ Click ○  │
     │    Wheel    │
     └─────────────┘
          ↑
    Build plate (flat bottom)

Benefits:
- Best surface on visible face
- Supports only inside cavity
- Easy support removal
- Minimal visible artifacts
```

---

## 4. WHAT CAN GO WRONG - COMPLETE LIST

### Pre-Print Failures

| Issue | Cause | Solution |
|-------|-------|----------|
| Wrong scale | Slicer rescaled | Verify 75mm height in slicer |
| Model errors | Non-manifold mesh | Repair with Meshmixer/Netfabb |
| Missing features | Export incomplete | Re-render in OpenSCAD (F6) |

### During Print Failures

| Issue | Cause | Solution |
|-------|-------|----------|
| First layer fails | Bed leveling | Re-level, use glue stick |
| Spaghetti mess | Adhesion loss | Stop, re-level, clean bed |
| Warping | Temp differential | Use enclosure, slower cooling |
| Layer shifts | Belt slip | Tighten belts, reduce speed |
| Under-extrusion | Clog/heat | Clear nozzle, check temp |
| Stringing | Retraction | Increase retraction 1-2mm |
| Blobs | Over-extrusion | Reduce flow 2-5% |

### Post-Print Failures

| Issue | Cause | Solution |
|-------|-------|----------|
| Watch doesn't fit | Shrinkage/tolerance | Reprint with +0.3mm clearance |
| Brittle walls | Under-cured (resin) | More UV cure time |
| Cracks | Stress + thin walls | Increase wall thickness |
| Color uneven | Inconsistent extrusion | Better quality filament |

---

## 5. BRAZILIAN MANUFACTURING OPTIONS

### Option A: Online 3D Printing Services

#### 1. JLC3DP (International - Ships to Brazil)
- **Website:** https://jlc3dp.com
- **Materials:** SLA, SLS, MJF, FDM
- **Pros:** Low cost, professional quality, fast
- **Cons:** Shipping 2-3 weeks, import taxes (~60% IPI+ICMS)
- **Estimated Cost:** $5-15 USD + $20-40 shipping + taxes
- **Best For:** High-quality SLA prototypes

#### 2. Craftcloud (International Network)
- **Website:** https://craftcloud3d.com
- **Materials:** Wide variety, CNC available
- **Pros:** Compares multiple manufacturers
- **Cons:** Shipping and import considerations
- **Best For:** Comparing options

#### 3. Indusmart (Brazilian - São Paulo)
- **Website:** https://indusmart.com.br
- **Services:** CNC, 3D printing, injection molding
- **Pros:** Local, no import taxes, Portuguese
- **Cons:** Higher base cost, need to request quote
- **Best For:** CNC aluminum prototypes

#### 4. Coupelab (São Paulo - Campos Elíseos)
- **Website:** https://www.coupelab.com.br
- **Services:** Laser cutting, CNC, 3D printing
- **Pros:** Local, consultancy available
- **Cons:** Artisan focus, may be pricier
- **Best For:** Design consultation + production

#### 5. Brazil Metal Parts
- **Website:** https://www.brazilmetalparts.com
- **Services:** Metal 3D printing, CNC, finishing
- **Pros:** One-stop for metal production
- **Cons:** Industrial focus, minimum orders possible
- **Best For:** Final aluminum production

#### 6. HFG3D
- **Website:** https://hfg3d.com
- **Services:** CNC, 3D printing (PLA/ABS/SLA)
- **Pros:** Wide capabilities, prototyping focus
- **Cons:** Need to contact for quote
- **Best For:** Multi-material prototypes

### Option B: Local Makerspaces/FabLabs

Search for these in your city:
- FabLab (many Brazilian cities)
- Makerspace local
- SENAI facilities (often have CNC/3D printing)
- University engineering departments

**Advantages:**
- Lower cost (often just material cost)
- Expert help available
- Multiple iterations possible
- No shipping/import fees

### Option C: Buy Your Own Printer

| Printer | Price (Brazil) | Suitability |
|---------|----------------|-------------|
| Creality Ender 3 | R$ 1.200-1.800 | Good for prototypes |
| Creality Ender 3 V3 | R$ 2.000-2.800 | Better quality |
| Anycubic Kobra 2 | R$ 1.800-2.500 | Fast, reliable |
| Elegoo Mars 3 (SLA) | R$ 1.500-2.000 | Best detail |
| Bambu Lab A1 Mini | R$ 2.500-3.500 | Excellent quality |

**Break-even Analysis:**
- Service print cost: ~R$ 80-150 per print
- Own printer: R$ 2.000 + R$ 50/print material
- Break-even: ~15-20 prints

### Option D: CNC Aluminum (Premium)

**Brazilian CNC Services:**
1. **Indusmart** - Full service
2. **Coupelab** - Laser + CNC
3. **HFG3D** - Multi-axis CNC

**Estimated Costs:**
- Setup fee: R$ 150-300
- Per piece (aluminum): R$ 200-500
- Anodizing: R$ 50-100 additional
- Minimum order: Often 5-10 pieces

**International Alternative:**
- JLCCNC (https://jlccnc.com) - Cheaper per-unit
- But: Import taxes will add 60-100%

---

## 6. RECOMMENDED APPROACH

### Phase 1: Validate Design (Low Cost)
1. Print paper template at 100% scale
2. Make cardboard mockup
3. Test watch fit and feel
4. Identify needed adjustments

### Phase 2: FDM Prototype (R$ 80-200)
1. Order from local service OR
2. Print at makerspace
3. Material: PETG or PLA+
4. Test all functions
5. Note issues for revision

### Phase 3: Refined Prototype (R$ 100-250)
1. Fix issues from Phase 2
2. Print final plastic version
3. Full function test
4. Paint/finish for appearance test

### Phase 4: Final Production (R$ 300-1000+)
Choose based on needs:
- **Personal use:** Keep plastic version
- **Gift quality:** SLA resin print + painting
- **Premium:** CNC aluminum + anodizing

---

## 7. COST SUMMARY (Brazil - 2025/2026)

### DIY 3D Printing
| Item | Cost (R$) |
|------|-----------|
| FDM printer (entry) | 1.500-2.500 |
| PETG filament 1kg | 100-150 |
| Tools/supplies | 100-200 |
| **Total setup** | **1.700-2.850** |
| Per additional print | 15-30 |

### Service 3D Printing
| Service | Per Print (R$) |
|---------|----------------|
| Local FDM | 60-120 |
| Local SLA | 100-200 |
| International + import | 150-400 |

### CNC Aluminum
| Service | Per Unit (R$) |
|---------|---------------|
| Local (1 piece) | 400-800 |
| Local (10 pieces) | 200-400 each |
| International + import | 300-600 |

---

## 8. FINAL CHECKLIST

Before ordering any print/machining:

- [ ] Measured watch with calipers
- [ ] Measured charger diameter
- [ ] Made paper/cardboard mockup
- [ ] Tested watch fit in mockup
- [ ] Verified crown access in mockup
- [ ] Chose manufacturing method
- [ ] Got quote from service
- [ ] Adjusted tolerances if needed
- [ ] Exported correct file format

After receiving print:

- [ ] Visual inspection for defects
- [ ] Test watch insertion/removal
- [ ] Test crown rotation
- [ ] Test side button press
- [ ] Test charger fit (if applicable)
- [ ] Test comfort in hand
- [ ] Note improvements for v2

---

## Sources

- [Markforged - 3D Print Warping](https://markforged.com/resources/blog/3d-printed-part-warping)
- [Wevolver - 3D Print Supports Guide](https://www.wevolver.com/article/3d-print-supports-a-guide-for-engineers)
- [Bambu Lab Wiki - Warping Solutions](https://wiki.bambulab.com/en/knowledge-sharing/printed-model-warping)
- [Indusmart Brazil](https://indusmart.com.br/)
- [Coupelab São Paulo](https://www.coupelab.com.br/)
- [JLC3DP](https://jlc3dp.com/)
- [MatterHackers - SLA Design Guide](https://www.matterhackers.com/articles/designing-for-sla-printing)
