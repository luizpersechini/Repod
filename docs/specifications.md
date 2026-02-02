# Repod Specifications Document

## 1. Apple Watch Series 2 38mm Dimensions

### Watch Body (Aluminum Case)
| Dimension | Value (mm) | Value (inches) |
|-----------|------------|----------------|
| Height    | 38.6       | 1.52           |
| Width     | 33.3       | 1.31           |
| Depth     | 11.4       | 0.45           |
| Weight    | 28.2 g     | 0.99 oz        |

### Display
| Specification | Value |
|---------------|-------|
| Size          | 1.337" (34 mm) diagonal |
| Resolution    | 272 × 340 pixels |
| PPI           | 326 ppi |
| Type          | OLED Retina with Force Touch |
| Brightness    | 1000 nits |
| Glass         | Ion-X (Aluminum), Sapphire (Steel) |

### Band Attachment
- Proprietary Apple Watch band connector
- Lug width: ~20mm (measured at band slot)
- Band release button on back

### Sensors & Controls
- Digital Crown: Right side, ~7mm diameter
- Side Button: Right side, below crown
- Heart Rate Sensor: Back, optical
- Charging: Magnetic inductive, back

---

## 2. iPod Classic Reference Dimensions (6th/7th Gen)

### Body
| Dimension | Value (mm) | Value (inches) |
|-----------|------------|----------------|
| Height    | 103.5      | 4.1            |
| Width     | 61.8       | 2.4            |
| Depth     | 10.5       | 0.41           |

### Display
| Specification | Value |
|---------------|-------|
| Size          | 2.5" diagonal |
| Resolution    | 320 × 240 pixels |
| PPI           | 163 ppi |
| Type          | Color LCD with LED backlight |

### Click Wheel
| Component | Diameter (mm) | Diameter (inches) |
|-----------|---------------|-------------------|
| Outer Ring | 31.75        | 1.25              |
| Center Button | 13.72     | 0.54              |

### Design Proportions (Original iPod)
- Screen occupies top ~45% of front face
- Click wheel occupies bottom ~45% of front face
- Margins: ~5mm on sides, ~8mm top/bottom
- Corner radius: ~5mm

---

## 3. Repod Case Dimensions (Scaled for 38mm Watch)

### Scaling Strategy
The original RePod C1 is designed for 44-45mm watches. For the 38mm Series 2, we need to:
1. Scale proportionally to maintain iPod Classic aesthetic
2. Ensure adequate material thickness for structural integrity
3. Maintain practical size for handling

### Calculated Case Dimensions

**Scale Factor Calculation:**
- Original iPod aspect ratio: 103.5 / 61.8 = 1.675:1
- Watch display area: ~34mm diagonal within 38.6 × 33.3mm body

**Proposed Case Dimensions:**
| Dimension | Value (mm) | Notes |
|-----------|------------|-------|
| Height    | 75.0       | Maintains ~iPod proportions |
| Width     | 45.0       | Proportional to height (1.67:1) |
| Depth     | 15.0       | Watch depth + walls + back clearance |
| Corner Radius | 4.0   | Slightly rounded for comfort |

### Internal Cavity (Watch Pocket)
| Dimension | Value (mm) | Notes |
|-----------|------------|-------|
| Height    | 40.0       | Watch + 0.7mm clearance each side |
| Width     | 34.5       | Watch + 0.6mm clearance each side |
| Depth     | 12.5       | Watch depth + gasket space |

### Click Wheel (Decorative)
| Component | Diameter (mm) | Notes |
|-----------|---------------|-------|
| Outer Ring | 24.0        | Proportionally scaled |
| Center Button | 10.0    | Proportionally scaled |
| Wheel Position | 50.0   | Center Y from top |

### Display Window
| Dimension | Value (mm) | Notes |
|-----------|------------|-------|
| Height    | 28.0       | Visible watch face area |
| Width     | 24.0       | Visible watch face area |
| Position Y | 16.0      | Top edge from case top |
| Corner Radius | 2.0    | Slightly rounded |

### Wall Thickness
| Location | Thickness (mm) | Notes |
|----------|----------------|-------|
| Front Face | 1.5        | Around display window |
| Side Walls | 2.5        | Structural + aesthetics |
| Back Panel | 2.0        | Removable/sliding |
| Click Wheel Area | 1.0  | Decorative overlay |

### Access Cutouts
| Feature | Dimensions (mm) | Notes |
|---------|-----------------|-------|
| Digital Crown | 10.0 × 10.0 | Right side, centered on crown |
| Side Button | 8.0 × 4.0 | Right side, below crown |
| Charging Port | 32.0 diameter | Back, centered |
| Speaker Grille | 15.0 × 3.0 | Optional, decorative |

---

## 4. Tolerances & Clearances

### 3D Printing Tolerances
| Fit Type | Clearance (mm) | Use Case |
|----------|----------------|----------|
| Tight/Press | 0.1 - 0.2 | Snap-fit components |
| Sliding | 0.3 - 0.5 | Moving parts, watch insertion |
| Loose | 0.5 - 0.8 | Easy assembly |

### CNC Machining Tolerances
| Fit Type | Clearance (mm) | Use Case |
|----------|----------------|----------|
| Tight | 0.05 - 0.1 | Press-fit, threaded inserts |
| Standard | 0.1 - 0.2 | General assembly |
| Loose | 0.2 - 0.3 | Easy insertion |

### Watch Insertion Clearance
- Use **0.5mm** clearance on all sides for comfortable insertion
- Add **1.0mm** at entry point for easy alignment
- Consider chamfer/fillet at entry edges

---

## 5. Material Considerations

### 3D Printing Materials
| Material | Pros | Cons |
|----------|------|------|
| PLA | Easy to print, low cost | Brittle, heat-sensitive |
| PETG | Durable, flexible | Slight stringing |
| ABS | Durable, heat-resistant | Warping, fumes |
| Resin (SLA) | High detail, smooth | Brittle, UV-sensitive |

### CNC Materials
| Material | Pros | Cons |
|----------|------|------|
| Aluminum 6061 | Light, strong, anodizable | Higher cost |
| Aluminum 7075 | Stronger | More expensive |
| Brass | Premium feel | Heavy |
| Acrylic | Transparent options | Brittle |

---

## 6. Assembly Notes

### Watch Retention
- Friction fit with rubber/silicone gasket
- OR snap-fit with flexible retaining clips
- OR screw-retained back plate

### Click Wheel (Decorative)
- Non-functional decorative element
- Can be separate piece for color contrast
- Consider metallic finish for authenticity
