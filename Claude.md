# Cadova Library Reference

## Project Setup

This project uses **Xcode 26 `#Playground`** for live preview of 3D models. When editing models in `Playground3d/Playground.swift`, changes are displayed in real-time via a separate preview app.

```swift
import Playgrounds
import Cadova

#Playground {
    await Model("ModelName") {
        // geometry here
    }
}
```

## Wiki Documentation Paths

| File | Description |
|------|-------------|
| `Home.md` | Entry point - overview of Cadova as a Swift DSL for parametric 3D modeling |
| `What-is-Cadova?.md` | Philosophy and advantages over OpenSCAD, target audience |
| `Getting-Started.md` | Setup instructions for Swift packages with Cadova dependency |
| `Core-Concepts:-1.-Geometry.md` | `Geometry` protocol, `Shape2D`/`Shape3D`, composition, transformations |
| `Core-Concepts:-2.-Vector-and-Angle-types.md` | `Vector2D`, `Vector3D`, `Angle` types and operations |
| `Core-Concepts:-3.-Alignment-and-Stacking.md` | `.aligned(at:)` and `Stack` for positioning geometry |
| `Core-Concepts:-4.-Environment.md` | `EnvironmentValues` for segmentation, tolerance, and custom settings |
| `Core-Concepts:-5.-Model-and-Project.md` | `Model` and `Project` for output, file formats, metadata |
| `Working-with-Parts.md` | Named parts with `Part` and `.inPart()` for slicer integration |
| `Examples.md` | Code examples: chamfers, colors, text, loft, overhang-safe geometry |
| `Internals.md` | Architecture: abstract geometry -> geometry nodes -> concrete geometry |
| `Troubleshooting.md` | Debugging with `.highlighted()`, performance tips |

## Quick Reference

### Units
All measurements are in **millimeters** (Double values).

### Primitives

**2D:**
- `Circle(radius:)` / `Circle(diameter:)`
- `Rectangle(x:y:)` / `Rectangle([width, height])`
- `RegularPolygon(sideCount:, circumradius:)` / `RegularPolygon(sideCount:, widthAcrossFlats:)`
- `Stadium(size)` - rounded rectangle (capsule)
- `Text("string")` with `.withFont(...)`
- `Ring(outerDiameter:, innerDiameter:)`

**3D:**
- `Box(x:y:z:)` / `Box([x, y, z])` / `Box(size)`
- `Sphere(radius:)` / `Sphere(diameter:)`
- `Cylinder(radius:, height:)` / `Cylinder(diameter:, height:)`

### Boolean Operations

```swift
// Method chaining
shape.adding { otherShape }
shape.subtracting { otherShape }
shape.intersecting { otherShape }

// Freestanding
Union { shapeA; shapeB }
Intersection { shapeA; shapeB }
```

### Transformations

```swift
.translated(x:y:) / .translated(x:y:z:)
.translated(vector)
.rotated(angle)              // 2D
.rotated(x:y:z:)             // 3D Euler angles
.scaled(factor) / .scaled(x:y:z:)
.mirrored(over: .x)
.symmetry(over: .xy)
```

### 2D to 3D Conversion

```swift
.extruded(height:)
.extruded(height:, topEdge: .chamfer(depth:))
.extruded(height:, topEdge: .fillet(radius:))
.revolved()
.revolved(in: range)
.swept(along: path)
```

### Alignment

```swift
.aligned(at: .center)
.aligned(at: .centerX, .bottom)
.aligned(at: .minX, .maxY, .minZ)

// Presets: .left, .right, .top, .bottom, .center
// Axis-specific: .minX, .centerX, .maxX, .minY, .centerY, .maxY, .minZ, .centerZ, .maxZ
```

### Stacking

```swift
Stack(.x, spacing: 2) { shape1; shape2; shape3 }
Stack(.z, spacing: 1, alignment: .centerX) { ... }
```

### Angles

```swift
let angle = 90°                    // Using ° operator
let angle = Angle(degrees: 90)
let angle = Angle(radians: .pi/2)
```

### Vectors

```swift
let v2: Vector2D = [10, 20]
let v3: Vector3D = [5, 15, -3]
let up: Vector3D = .z(10)
```

### Edge Profiles

```swift
.cuttingEdgeProfile(.fillet(radius: 1), on: .top)
.cuttingEdgeProfile(.chamfer(depth: 2), on: .bottom)
```

### Measuring Bounds

```swift
shape.measuringBounds { innerShape, bounds in
    // bounds.size gives Vector2D/Vector3D
    // innerShape is the measured geometry
}
```

### Cloning & Repetition

```swift
.clonedAt(x: 10)                   // Clone at offset
.cloned { $0.rotated(90°) }        // Clone with transform
```

### Parts (for slicers)

```swift
let base = Part("Base", color: .blue)
shape.inPart(base)
```

### Materials & Colors

```swift
.colored(.darkOrange)
.withMaterial(.glossyPlastic(.mediumSeaGreen))
.withMaterial(.steel)
```

### Environment Settings

```swift
.withSegmentation(minAngle: 5°, minSize: 0.3)
.withTolerance(0.2)
```

### Debugging

```swift
.highlighted()    // Shows geometry in translucent red (even subtracted shapes)
```

### Loft

```swift
Loft(interpolation: .easeInOut) {
    layer(z: 0) { Circle(diameter: 20) }
    layer(z: 30) { Rectangle(x: 25, y: 6).aligned(at: .center) }
}
```

### Path-based Operations

```swift
BezierPath {
    curve(controlX:, controlY:, controlZ:, endX:, endY:, endZ:)
}
```

### 3D Printing Helpers

```swift
.overhangSafe(.teardrop)    // For holes
.overhangSafe(.bridge)      // For overhangs
```

### 2D Operations

```swift
.rounded(insideRadius: 2)   // Round inside corners
.offset(by: 1)              // Expand/contract 2D shape
```

## Custom Shapes

```swift
struct MyBracket: Shape3D {
    let size: Double

    var body: any Geometry3D {
        Box(x: size, y: size / 2, z: size / 4)
    }
}
```

## Output

Models generate `.3mf` files by default (also supports `.stl` and `.svg` for 2D).
