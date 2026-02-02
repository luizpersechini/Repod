/*
 * Repod - Apple Watch Series 2 38mm iPod Classic Case
 *
 * A parametric 3D model for creating an iPod Classic-style case
 * for the Apple Watch Series 2 38mm.
 *
 * Author: Repod Project
 * License: Personal/Educational Use
 *
 * Usage:
 *   - Adjust parameters in the "Configuration" section
 *   - Render with F6 in OpenSCAD
 *   - Export as STL for 3D printing or STEP for CNC
 */

// ============================================
// CONFIGURATION - Adjust these parameters
// ============================================

// --- Apple Watch Series 2 38mm Dimensions ---
watch_height = 38.6;      // mm
watch_width = 33.3;       // mm
watch_depth = 11.4;       // mm

// --- Case Dimensions ---
case_height = 75.0;       // mm - overall height
case_width = 45.0;        // mm - overall width
case_depth = 15.0;        // mm - overall depth/thickness
case_corner_radius = 6.0; // mm - corner rounding (larger for modern look)

// --- Wall Thickness ---
wall_front = 1.5;         // mm - front face thickness
wall_side = 2.5;          // mm - side wall thickness
wall_back = 2.0;          // mm - back panel thickness

// --- Watch Pocket (Internal Cavity) ---
// IMPORTANT: Adjust clearance based on your manufacturing method!
// - SLA Resin: 0.3-0.4mm
// - FDM (well-tuned): 0.5mm
// - FDM (typical): 0.6-0.8mm
// - CNC Aluminum: 0.2-0.3mm
pocket_clearance = 0.5;   // mm - clearance around watch (MEASURE YOUR WATCH FIRST!)
pocket_height = watch_height + (pocket_clearance * 2);
pocket_width = watch_width + (pocket_clearance * 2);
pocket_depth = watch_depth + 1.0;  // Extra for gasket

// --- Display Window ---
// Modern design with larger display window (no click wheel)
display_width = 30.0;     // mm - visible display area width (increased)
display_height = 36.0;    // mm - visible display area height (increased)
display_corner_radius = 4.0; // mm - larger radius for modern look
display_offset_y = 12.0;  // mm - from top of case to top of window

// --- Click Wheel (REMOVED - using touchscreen instead) ---
// The modern design removes the decorative click wheel
// for a cleaner, minimal aesthetic

// --- Digital Crown Cutout ---
crown_diameter = 7.0;     // mm
crown_cutout_width = 10.0; // mm - cutout width
crown_cutout_height = 10.0; // mm - cutout height
crown_offset_y = 19.0;    // mm - from top of case

// --- Side Button Cutout ---
button_width = 8.0;       // mm
button_height = 4.0;      // mm
button_offset_y = 32.0;   // mm - from top of case

// --- Charging Port (Back) ---
charging_diameter = 32.0; // mm - magnetic charger diameter

// --- Manufacturing Settings ---
$fn = 64;                 // Circle resolution (higher = smoother)
tolerance = 0.2;          // mm - general tolerance for fits

// --- SAFETY CHECKS (will show warnings in console) ---
// Verify dimensions before printing!
echo("=== REPOD DIMENSION VERIFICATION ===");
echo(str("Case size: ", case_width, " x ", case_height, " x ", case_depth, " mm"));
echo(str("Watch pocket: ", pocket_width, " x ", pocket_height, " x ", pocket_depth, " mm"));
echo(str("Pocket clearance per side: ", pocket_clearance, " mm"));

// Check if watch fits
assert(pocket_width > watch_width, "ERROR: Pocket too narrow for watch!");
assert(pocket_height > watch_height, "ERROR: Pocket too short for watch!");
assert(pocket_depth >= watch_depth, "ERROR: Pocket too shallow for watch!");

// Check wall thickness minimums (for 3D printing)
min_wall = 1.2;  // Minimum for FDM printing
assert(wall_front >= min_wall, "WARNING: Front wall too thin for FDM!");
assert(wall_side >= min_wall, "WARNING: Side walls too thin for FDM!");
assert(wall_back >= min_wall, "WARNING: Back plate too thin for FDM!");

echo("=== ALL CHECKS PASSED ===");

// ============================================
// MODULES
// ============================================

// Rounded rectangle helper
module rounded_rect(width, height, depth, radius) {
    hull() {
        for (x = [radius, width - radius]) {
            for (y = [radius, height - radius]) {
                translate([x, y, 0])
                    cylinder(h = depth, r = radius);
            }
        }
    }
}

// Rounded cube helper
module rounded_cube(width, height, depth, radius) {
    hull() {
        for (x = [radius, width - radius]) {
            for (y = [radius, height - radius]) {
                for (z = [radius, depth - radius]) {
                    translate([x, y, z])
                        sphere(r = radius);
                }
            }
        }
    }
}

// Main case body (outer shell)
module case_body() {
    difference() {
        // Outer shell
        rounded_cube(case_width, case_height, case_depth, case_corner_radius);

        // Inner cavity for watch
        translate([
            (case_width - pocket_width) / 2,
            (case_height - pocket_height) / 2,
            wall_back
        ])
            cube([pocket_width, pocket_height, pocket_depth + 1]);
    }
}

// Display window cutout
module display_window() {
    translate([
        (case_width - display_width) / 2,
        case_height - display_offset_y - display_height,
        -1
    ])
        rounded_rect(display_width, display_height, wall_front + 2, display_corner_radius);
}

// Click wheel engraving (decorative)
module click_wheel() {
    translate([case_width / 2, case_height - wheel_offset_y, -0.1]) {
        // Outer ring groove
        difference() {
            cylinder(h = wheel_depth + 0.1, d = wheel_outer_diameter);
            translate([0, 0, -0.1])
                cylinder(h = wheel_depth + 0.3, d = wheel_outer_diameter - 3);
        }

        // Center button circle
        cylinder(h = wheel_depth + 0.1, d = wheel_inner_diameter);

        // Menu/Forward/Back/Play indicators (optional lines)
        for (angle = [0, 90, 180, 270]) {
            rotate([0, 0, angle])
                translate([0, (wheel_outer_diameter/2 + wheel_inner_diameter/2) / 2, 0])
                    cylinder(h = wheel_depth + 0.1, d = 1.5);
        }
    }
}

// Digital crown cutout
module crown_cutout() {
    translate([
        case_width - 0.1,
        case_height - crown_offset_y - crown_cutout_height/2,
        (case_depth - crown_cutout_height) / 2
    ])
        rotate([0, 90, 0])
            rounded_rect(crown_cutout_height, crown_cutout_height, wall_side + 0.2, 2);
}

// Side button cutout
module button_cutout() {
    translate([
        case_width - 0.1,
        case_height - button_offset_y - button_height/2,
        (case_depth - button_height) / 2
    ])
        rotate([0, 90, 0])
            rounded_rect(button_height, button_width, wall_side + 0.2, 1);
}

// Charging port cutout (back)
module charging_cutout() {
    translate([case_width / 2, case_height / 2, -0.1])
        cylinder(h = wall_back + 0.2, d = charging_diameter);
}

// ============================================
// MAIN ASSEMBLY
// ============================================

// Complete case front shell
module front_shell() {
    difference() {
        case_body();

        // Display window (larger for modern design)
        display_window();

        // Crown cutout
        crown_cutout();

        // Button cutout
        button_cutout();

        // Charging cutout (optional - can be separate back plate)
        // charging_cutout();
    }
}

// Back plate (separate piece for assembly)
module back_plate() {
    difference() {
        // Back plate body
        translate([wall_side/2, wall_side/2, 0])
            rounded_rect(
                case_width - wall_side,
                case_height - wall_side,
                wall_back,
                case_corner_radius - wall_side/2
            );

        // Charging cutout
        translate([case_width / 2, case_height / 2, -0.1])
            cylinder(h = wall_back + 0.2, d = charging_diameter);
    }
}

// Watch pocket insert (rubber gasket shape reference)
module gasket_reference() {
    color("gray", 0.5)
    translate([
        (case_width - pocket_width) / 2 + tolerance,
        (case_height - pocket_height) / 2 + tolerance,
        wall_back
    ])
        difference() {
            cube([pocket_width - tolerance*2, pocket_height - tolerance*2, 2]);
            translate([2, 2, -0.1])
                cube([pocket_width - 4 - tolerance*2, pocket_height - 4 - tolerance*2, 2.2]);
        }
}

// Watch visualization (for reference)
module watch_reference() {
    color("darkgray", 0.3)
    translate([
        (case_width - watch_width) / 2,
        (case_height - watch_height) / 2,
        wall_back + 0.5
    ])
        cube([watch_width, watch_height, watch_depth]);
}

// ============================================
// RENDER OPTIONS - Uncomment desired output
// ============================================

// Option 1: Complete assembled view (for visualization)
// front_shell();
// watch_reference();
// gasket_reference();

// Option 2: Front shell only (for export)
front_shell();

// Option 3: Back plate only (for separate print/machining)
// translate([case_width + 10, 0, 0])
//     back_plate();

// Option 4: Exploded view
// front_shell();
// translate([0, 0, -10]) back_plate();
// translate([0, 0, 15]) watch_reference();

// ============================================
// EXPORT NOTES
// ============================================
/*
 * For 3D Printing (STL Export):
 *   1. Set $fn = 64 or higher for smooth curves
 *   2. Use F6 to render, then File > Export > STL
 *   3. Print front_shell() with display window facing up (minimal supports)
 *   4. Print back_plate() flat
 *
 * For CNC Machining (STEP Export):
 *   1. Use OpenSCAD > File > Export > 3MF or AMF
 *   2. Import into FreeCAD/Fusion 360 for STEP conversion
 *   3. Consider 2-piece design: main body + back plate
 *   4. Add machining features (screw holes, etc.) in CAD software
 *
 * Modifications for your needs:
 *   - Adjust pocket_clearance for tighter/looser fit
 *   - Modify wheel_outer_diameter to change click wheel size
 *   - Change case_corner_radius for sharper/rounder edges
 *   - Uncomment charging_cutout() if using pass-through charging
 */
