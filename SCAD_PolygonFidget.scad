// Parametric Nested Polygon Fidget
// Based on "Polygon Fidgets" by Cheddah (Printables Model 1537410)
// Ported to OpenSCAD for easier customization.

// --- NESTED POLYGON FIDGET PARAMETERS ---
sides = 6;              // [3:1:12] - Number of polygon sides
outer_size = 50;        // Distance from center to the very outer wall
height = 10;            // Vertical thickness of the toy
segments = 17;          // Total number of nested rings
wall_width = 1.35;      // Thickness of each ring's wall
spacing = 1.1;          // Gap between rings (tolerance)
wall_angle = 120;       // 120 = standard flare, 240 = "Inside Out"

// Handle Settings
handle_radius = 3.5;    
handle_height = 100;    // As per "Medium" parameters

$fn = 64;

// --- GENERATOR LOOP ---
for (i = [0 : segments - 1]) {
    // Calculate the radius for this specific segment
    current_radius = outer_size - (i * (wall_width + spacing));
    
    // Check if this is the very last segment (the core)
    is_core = (i == segments - 1) || (current_radius - (wall_width + spacing) < handle_radius);
    
    if (current_radius > handle_radius) {
        if (is_core) {
            // 1. SOLID CORE CENTER
            union() {
                // Tapered Polygon Base
                cylinder(r1 = current_radius, 
                         r2 = current_radius + (height * cos(wall_angle)), 
                         h = height, $fn = sides);
                
                // Attached Handle
                if (handle_height > 0) {
                    translate([0, 0, height])
                        cylinder(r = handle_radius, h = handle_height - height);
                }
            }
        } else {
            // 2. NESTED HOLLOW RINGS
            difference() {
                // Outer part of the ring (tapered)
                cylinder(r1 = current_radius, 
                         r2 = current_radius + (height * cos(wall_angle)), 
                         h = height, $fn = sides);
                
                // Inner cutout (tapered to maintain wall_width)
                translate([0, 0, -1])
                    cylinder(r1 = current_radius - wall_width, 
                             r2 = (current_radius - wall_width) + (height * cos(wall_angle)), 
                             h = height + 2, $fn = sides);
            }
        }
    }
}