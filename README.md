# Parametric Nested Polygon Fidget (OpenSCAD Port)

A fully parametric, print-in-place fidget toy. This script generates nested geometric rings with tapered walls that stay "captive," allowing them to slide freely without falling apart.

## Credits & Inspiration
This project is an OpenSCAD port of the **Polygon Fidgets** originally created by **Cheddah** in FreeCAD.

* **Original Project:** [Polygon Fidgets on Printables](https://www.printables.com/model/1537410-polygon-fidgets-fully-customizable-trianglesquarep)
* **Original Author:** Cheddah

## Features
* **Web-Friendly:** Built for the MakerWorld/OpenSCAD Customizer—no software installation required.
* **Print-in-Place:** No assembly needed. The pieces are printed already interlocked.
* **Captive Geometry:** Tapered walls (dovetail effect) keep all segments locked together while allowing fluid movement.
* **Fully Parametric:** Customize everything from the number of sides (triangle/square/hex) to the size and spacing.

## How to Customize

### Option A: OpenSCAD (Recommended)
1. Open `nested_polygon_fidget.scad` in OpenSCAD.
2. Open the **Customizer** panel (Window -> Customizer).
3. Adjust the sliders for `sides`, `segments`, etc.
4. Press **F6** to Render, then **Export as STL**.

### Option B: FreeCAD (Original Source)
The original `nested_polygon_fidget.fcstd` is included for reference.
1. Open the file in FreeCAD.
2. Locate the **Spreadsheet** or **VarSet** in the project tree to edit parameters.
3. Recompute and Export.

## Parameters Reference

| Parameter | Default | Description |
| :--- | :--- | :--- |
| `sides` | 6 | Number of polygon sides (3=Triangle, 4=Square, 6=Hexagon, etc.). |
| `outer_size` | 50 | Radius from the center to the outermost wall (mm). |
| `height` | 10 | Vertical thickness of the toy (Z-height in mm). |
| `segments` | 17 | Total number of nested rings to generate. |
| `wall_angle` | 120 | Angle of the wall flare. Use **120** for standard or **240** for "Inside Out". |
| `spacing` | 1.1 | Print-in-place tolerance gap between rings (mm). |
| `wall_width` | 1.35 | Thickness of the solid plastic walls (mm). |
| `handle_radius` | 3.5 | Radius of the center handle rod (set to 0 to disable). |
| `handle_height` | 100 | Height of the handle sticking out of the center (mm). |

## Example Presets

| Preset | Sides | Segments | Height | Handle |
| :--- | :--- | :--- | :--- | :--- |
| **Small Triangle** | 3 | 8 | 10mm | 0 (None) |
| **Medium Hexagon** | 6 | 17 | 10mm | 100mm |
| **Inside Out** | 7 | 8 | 10mm | 0 (None) - Set Angle to 240 |

## License
This project honors the license of the original model. Please refer to the original Printables link for licensing details regarding commercial use or derivatives.
