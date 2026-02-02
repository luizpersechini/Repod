# Repod - Apple Watch Series 2 38mm Retro iPod Case

A 3D printable/CNC-machinable case that transforms an Apple Watch Series 2 38mm into a retro iPod Classic-style device.

## Project Overview

This project adapts the [BeaverLab RePod C1](https://beaverlabtech.com/products/repod-c1-bring-retro-style-to-your-apple-watch) design concept to fit the Apple Watch Series 2 38mm. The original RePod supports Series 4-10 (40-45mm), but this adaptation targets the smaller Series 2 38mm watch.

## Design Goals

- Recreate the iconic iPod Classic aesthetic
- Maintain access to Digital Crown and side button
- Support magnetic charging (pass-through or integrated)
- Proportionally scaled click wheel design (decorative)
- Clear display window for watch face visibility
- Manufacturable via 3D printing (FDM/SLA) or CNC machining

## Target Watch Specifications

**Apple Watch Series 2 38mm (Aluminum)**
- Height: 38.6 mm
- Width: 33.3 mm
- Depth: 11.4 mm
- Weight: 28.2 g

## Project Structure

```
Repod/
├── docs/                    # Documentation
│   ├── specifications.md    # Detailed dimensions & specs
│   ├── design-rationale.md  # Design decisions
│   └── manufacturing.md     # 3D printing/CNC guidelines
├── src/
│   ├── models/              # Final 3D model files
│   └── parametric/          # Parametric design source (OpenSCAD)
├── assets/
│   └── reference/           # Reference images & drawings
└── exports/                 # Export-ready files (STL, STEP)
```

## Manufacturing Options

### 3D Printing (Recommended for prototyping)
- **FDM**: PLA/PETG, 0.2mm layer height, supports required
- **SLA/Resin**: Higher detail, better for final product

### CNC Machining (Premium finish)
- Aluminum 6061-T6 recommended
- Anodizing available for color finish

## License

This is a personal/educational project. Not affiliated with Apple Inc. or BeaverLab.

## Sources

- [Apple Watch Series 2 Technical Specifications](https://support.apple.com/en-us/112022)
- [iPod Classic Wikipedia](https://en.wikipedia.org/wiki/IPod_Classic)
- [BeaverLab RePod C1](https://beaverlabtech.com/products/repod-c1)
