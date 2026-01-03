# Parametric Nested Polygon Fidget (OpenSCAD)

A fully parametric, print-in-place fidget toy. This script generates nested geometric rings with tapered walls that stay "captive," allowing them to slide freely without falling apart.

## Credits & Inspiration
This OpenSCAD script is a functional port of the **Polygon Fidgets** project originally created by **Cheddah** in FreeCAD. 

* **Original Project:** [Polygon Fidgets on Printables](https://www.printables.com/model/1537410-polygon-fidgets-fully-customizable-trianglesquarep)
* **Original Author:** Cheddah

## Features
* **Web-Friendly:** Unlike the original FreeCAD project which requires software to modify, this script is designed for the MakerWorld/OpenSCAD web customizer.
* **Print-in-Place:** No assembly required.
* **Captive Geometry:** Tapered walls (dovetail effect) keep all segments locked together.

## How to Customize
1. Open `nested_polygon_fidget.scad` in OpenSCAD.
2. Adjust variables like `sides`, `outer_size`, and `spacing`.
3. Render (F6) and Export as STL.

## Parameters Reference
| Parameter | Description |
| :--- | :--- |
| `sides` | Number of sides (3=Triangle, 4=Square, etc.) |
| `segments` | Number of nested rings |
| `wall_angle` | Use 120 for standard or 240 for "Inside Out" |
| `spacing` | The print-in-place tolerance (1.1mm recommended) |