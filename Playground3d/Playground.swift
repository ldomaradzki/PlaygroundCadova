import Playgrounds
import Cadova

#Playground {
    await Model("Screw Plate") {
        let plateWidth = 25.0
        let plateDepth = 15.0
        let plateHeight = 10.0

        let holeDiameter = 4.5      // clearance for 4mm IKEA screws
        let holeInset = 6.5         // distance from edge to hole center
        let chamferDepth = 1.0
        let chamferDiameter = 7.0   // wider opening for screw head

        Rectangle(x: plateWidth, y: plateDepth)
            .aligned(at: .center)
            .extruded(height: plateHeight, topEdge: .chamfer(depth: 1))
            .subtracting {
                for xPos in [-plateWidth/2 + holeInset, plateWidth/2 - holeInset] {
                    // Main hole
                    Cylinder(diameter: holeDiameter, height: plateHeight)
                        .translated(x: xPos)
                    // Chamfer at top
                    Cylinder(bottomDiameter: holeDiameter, topDiameter: chamferDiameter, height: chamferDepth)
                        .translated(x: xPos, z: plateHeight - chamferDepth)
                }
            }
    }
}
