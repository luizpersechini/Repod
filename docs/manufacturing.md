# Manufacturing Guidelines

This document provides guidelines for producing the Repod case via 3D printing or CNC machining.

---

## 1. 3D Printing

### Recommended Settings

#### FDM (Fused Deposition Modeling)

| Parameter | Recommended Value | Notes |
|-----------|-------------------|-------|
| Layer Height | 0.2 mm | 0.12mm for finer detail |
| Nozzle | 0.4 mm | Standard |
| Infill | 20-40% | Higher for durability |
| Perimeters | 3-4 | Structural integrity |
| Top/Bottom Layers | 4-5 | Solid surface |
| Supports | Yes | For display window overhang |
| Support Type | Tree/Organic | Easier removal |
| Bed Adhesion | Brim | Prevents warping |

#### Material Recommendations

**PLA (Beginner-friendly)**
- Print temp: 200-220°C
- Bed temp: 60°C
- Good detail, easy to print
- Not heat-resistant (avoid leaving in hot car)

**PETG (Recommended)**
- Print temp: 230-250°C
- Bed temp: 70-80°C
- More durable and flexible than PLA
- Slight stringing, may need tuning

**ABS (Durable)**
- Print temp: 230-260°C
- Bed temp: 100-110°C
- Requires enclosure
- Heat-resistant, can be vapor-smoothed

#### SLA/Resin (High Detail)

| Parameter | Recommended Value |
|-----------|-------------------|
| Layer Height | 0.05 mm |
| Exposure Time | Per resin specs |
| Supports | Light/Medium |
| Orientation | 45° angle |

**Resin Types:**
- Standard: Good detail, brittle
- Tough/ABS-like: More durable
- Flexible: For gaskets

### Print Orientation

```
Front Shell:
- Print with front face UP (display window facing ceiling)
- Minimizes visible layer lines on exterior
- Supports only needed for internal cavity

Back Plate:
- Print flat on bed
- No supports needed
```

### Post-Processing

1. **Support Removal**: Carefully remove supports, sand if needed
2. **Sanding**: 220 → 400 → 800 grit for smooth finish
3. **Priming**: Use filler primer for painted finish
4. **Painting**: Spray paint for iPod-like finish (silver/black)
5. **Clear Coat**: Protect finish with matte/gloss clear coat

---

## 2. CNC Machining

### Material Selection

| Material | Thickness Required | Finish Options |
|----------|-------------------|----------------|
| Aluminum 6061-T6 | 20mm billet | Anodize, brush, polish |
| Aluminum 7075-T6 | 20mm billet | Anodize, brush, polish |
| Brass C360 | 20mm billet | Polish, patina |
| Stainless 304 | 20mm billet | Brush, polish |

### Machining Strategy

#### Two-Piece Design (Recommended)

**Front Shell:**
1. Start with 20mm thick billet
2. Machine front face features (display window, click wheel)
3. Flip and machine internal pocket
4. Machine side cutouts (crown, button)
5. Finish with edge chamfers

**Back Plate:**
1. Start with 3mm sheet stock
2. Profile cut outer shape
3. Machine charging port hole
4. Add retention features (magnets/screws)

#### Tooling Recommendations

| Operation | Tool | Speed/Feed |
|-----------|------|------------|
| Roughing | 6mm flat endmill | 10,000 RPM, 1000 mm/min |
| Finishing | 3mm ball endmill | 15,000 RPM, 800 mm/min |
| Pocketing | 4mm flat endmill | 12,000 RPM, 600 mm/min |
| Drilling | Various | Per drill charts |
| Engraving | 0.5mm V-bit | 20,000 RPM, 400 mm/min |

### Post-Machining

1. **Deburring**: Remove all sharp edges
2. **Tumbling**: Optional, for uniform surface
3. **Anodizing**: Type II for color, Type III for hardness
4. **Laser Engraving**: Optional branding/details

---

## 3. Assembly

### Components Required

| Part | Quantity | Source |
|------|----------|--------|
| Front Shell | 1 | 3D Print / CNC |
| Back Plate | 1 | 3D Print / CNC |
| Silicone Gasket | 1 | Cut from sheet / mold |
| M2 Screws (optional) | 4 | Hardware store |
| Magnets 3x1mm (optional) | 4-6 | For snap-fit back |

### Assembly Steps

1. **Test Fit**: Insert watch without gasket to check clearance
2. **Install Gasket**: Place silicone gasket in pocket
3. **Insert Watch**: Carefully place watch in pocket
4. **Attach Back**: Slide or snap back plate into position
5. **Verify Access**: Check crown and button accessibility

### Gasket Options

**DIY Silicone Gasket:**
- Cut from 1mm silicone sheet
- Inner dimensions: slightly smaller than watch
- Outer dimensions: match pocket walls

**3D Printed TPU Gasket:**
- Print in flexible TPU (95A shore)
- 0.8mm walls, 2mm height
- Snap-fit into pocket groove

---

## 4. Quality Checklist

### Before Assembly
- [ ] All surfaces smooth and free of defects
- [ ] Display window clear and clean
- [ ] Crown/button cutouts properly sized
- [ ] Internal pocket dimensions verified
- [ ] Back plate fits flush

### After Assembly
- [ ] Watch seats firmly without wobble
- [ ] Display fully visible through window
- [ ] Crown rotates freely
- [ ] Side button clicks properly
- [ ] Charging cable reaches through back
- [ ] Overall fit comfortable in hand

---

## 5. Troubleshooting

| Issue | Cause | Solution |
|-------|-------|----------|
| Watch too tight | Insufficient clearance | Increase pocket_clearance by 0.2mm |
| Watch loose/rattles | Too much clearance | Reduce clearance or add thicker gasket |
| Display not visible | Window too small | Increase display_width/height |
| Crown blocked | Cutout misaligned | Adjust crown_offset_y |
| Warping (3D print) | Cooling too fast | Use enclosure, reduce cooling |
| Layer separation | Under-extrusion | Increase flow rate, check nozzle |

---

## 6. File Export Guide

### From OpenSCAD

**For 3D Printing:**
```
1. Open repod_38mm.scad
2. Uncomment desired part (front_shell or back_plate)
3. Press F6 to render
4. File > Export > Export as STL
5. Name: repod_front_shell.stl or repod_back_plate.stl
```

**For CNC (via FreeCAD):**
```
1. Export from OpenSCAD as AMF or 3MF
2. Import into FreeCAD
3. Use Part > Convert to Solid if needed
4. File > Export > STEP (.stp)
5. Import STEP into CAM software
```

### Recommended Slicer Settings (Cura)

```json
{
  "layer_height": 0.2,
  "wall_thickness": 1.2,
  "top_bottom_thickness": 1.0,
  "infill_density": 25,
  "support_enable": true,
  "support_type": "tree",
  "adhesion_type": "brim"
}
```
