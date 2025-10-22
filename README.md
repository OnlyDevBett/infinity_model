# InfinityModel: Advanced Multi-Dimensional Modeling Library

A Flutter package for visualizing and manipulating multi-dimensional datasets, developed in collaboration with Infinity Modeling Labs.

## Preface

InfinityModel was created to push the boundaries of mathematical visualization by enabling the exploration and analysis of higher-dimensional spaces through intuitive projections and transformations. While it excels at displaying traditional 3D datasets, its true power lies in its ability to represent and manipulate higher-dimensional mathematical structures.

## Table of Contents

- [InfinityModel: Advanced Multi-Dimensional Modeling Library](#infinitymodel-advanced-multi-dimensional-modeling-library)
  - [Preface](#preface)
  - [Higher Dimensional Mathematics](#higher-dimensional-mathematics)
  - [Integration with Infinity Modeling Labs](#integration-with-infinity-modeling-labs)
  - [Getting Started](#getting-started)
  - [Working with Higher Dimensions](#working-with-higher-dimensions)
  - [Advanced Features](#advanced-features)
  - [Configuration and Controls](#configuration-and-controls)
  - [Core Components](#core-components)

## Higher Dimensional Mathematics

InfinityModel provides sophisticated tools for working with higher-dimensional spaces:

### Dimensional Projections

- **4D Visualization**: Project 4D objects into 3D space using advanced projection techniques
- **Cross-sectional Analysis**: Examine slices of higher-dimensional objects
- **Interactive Exploration**: Rotate and manipulate objects in higher dimensions

### Mathematical Foundations

- **Vector Spaces**: Support for n-dimensional vector operations
- **Transformation Groups**: Implementation of higher-dimensional rotation and transformation groups
- **Differential Geometry**: Tools for analyzing curved spaces and manifolds

### Applications in Research

- Topology exploration and visualization
- Complex system analysis
- Mathematical modeling of higher-dimensional phenomena
- Data visualization in machine learning and statistical analysis

## Integration with Infinity Modeling Labs

InfinityModel is deeply integrated with Infinity Modeling Labs' ecosystem:

### Core Features

- **Advanced Algorithms**: Access to Infinity Labs' proprietary mathematical algorithms
- **Data Pipeline**: Seamless integration with Infinity Labs' computational engines
- **Research Tools**: Support for advanced mathematical research and analysis

### Collaborative Features

- Share models and visualizations across research teams
- Export results in various formats for publication
- Integration with other Infinity Labs tools and services
    - [Cube3D](#cube3d)
    - [Face3D](#face3d)
    - [Group3D](#group3d)
    - [Line3D](#line3d)
    - [Mesh3D](#mesh3d)
    - [Plane3D](#plane3d)
    - [Point3D](#point3d)
    - [PointPlane3D](#pointplane3d)
  - [Transformations](#transformations)
    - [Points and wireframes](#points-and-wireframes)
    - [Matrix transformation](#matrix-transformation)
  - [Benchmarks](#benchmarks)

## Getting Started

### Installation

Add InfinityModel to your `pubspec.yaml`:

```yaml
dependencies:
  infinity_model: ^latest_version
```

### Basic Setup

Import the necessary packages:

```dart
import 'package:infinity_model/infinity_model.dart';
import 'package:vector_math/vector_math_64.dart';
```

Create your first higher-dimensional visualization:

```dart
InfinityModel(
    figures: models,
    config: InfinityModelConfig(
      perspective: true,
      dimension: 4, // Support for higher dimensions
    ),
    controller: InfinityModelController(),
)
```

### Working with Higher Dimensions

Create and manipulate higher-dimensional objects:

```dart
// Create a 4D hypercube
final hypercube = Model3D.fromHigherDimension(
  vertices: hypercubeVertices,
  indices: hypercubeIndices,
  dimension: 4,
);

// Apply 4D rotation
controller.rotate4D(angle: math.pi / 4, plane: RotationPlane.xw);
```

And voilà, a single cube will be displayed:

![Cube3D](test/paint/golden/cube/default.png)

> Note: `InfinityModel` takes full available size. Wrap in `SizedBox` or `Expanded` to control its constraints and size.

## Controller

`InfinityModelController` controls scene rotation, scale, lighting, and higher dimensional transformations.

To set up a controller, keep its reference in a state and pass to the `controller` parameter.

```dart
// in a state
@override
void initState() {
    super.initState();
    controller = InfinityModelController();
}

InfinityModel(
    figures: [
        Cube3D(2, Vector3(0, 0, 0)),
    ],
    controller: controller,
)
```

Once ready, update controller state by calling:

```dart
controller.update(rotationY: 30, rotationX: 30);
```

![Cube3D](test/paint/golden/cube/rotated.png)

To handle input gestures, InfinityModel provides built-in gesture handling through its controller:

```dart
InfinityModel(
    figures: figures,
    controller: controller,
    config: InfinityModelConfig(
        enableRotation: true,
        enableZoom: true,
        enablePan: true,
    ),
)
```

The controller automatically handles:
- Rotation with drag gestures
- Zoom with pinch gestures
- Pan with two-finger drag
- Higher dimensional rotations with specialized gestures

## Config

`InfinityModelConfig` defines component defaults and behavior settings including mesh properties, visualization parameters, and higher dimensional settings.

```dart
InfinityModel(
    figures: [
        Cube3D(2, Vector3(0, 0, 0)),
    ],
    config: InfinityModelConfig(
        supportZIndex: false,
    ),
)
```

If a huge dataset is displayed and you don't bother about paint order, it's recommended to disable z-index which boosts drawing speed (`supportZIndex = false`).

## Shapes

`InfinityModel` out-of-the-box supports shapes like:

### Cube3D

A cube that can include text labels on any face or vertex.

```dart
InfinityModel(
    figures: [
        Cube3D(
          2, 
          Vector3(0, 0, 0),
          text: "Labeled Cube",  // Main label
          textStyle: TextStyle(color: Colors.white),
          faceLabels: {
            CubeFace.front: "Front",
            CubeFace.top: "Top",
            CubeFace.right: "Right",
          },
          vertexLabels: {
            0: "V1",  // Label specific vertices
            4: "V5",
          },
          labelStyle: TextStyle(
            fontSize: 12,
            backgroundColor: Colors.black54,
          ),
        ),
    ],
)
```

![Cube3D](test/paint/golden/cube/default.png)

### Face3D

Face (aka triangle).

```dart
InfinityModel(
    figures: [
        Face3D(
            Triangle.points(
                Vector3(0, 0 - 1, 0 - 1),
                Vector3(0, 0 - 1, 0 + 1),
                Vector3(0, 0 + 1, 0 + 1),
            ),
        ),
    ],
)
```

![Face3D](test/paint/golden/face_3d/triangle.png)

### Group3D

Groups a list of figures with optional group labeling.

```dart
InfinityModel(
    figures: [
        Group3D(
          [
            Cube3D(1, Vector3(0, 0, 0)),
            Cube3D(1, Vector3(3, 3, 3)),
          ],
          text: "Cube Group",  // Group label
          textStyle: TextStyle(
            color: Colors.white,
            fontSize: 18,
          ),
          textPosition: Vector3(1.5, 1.5, 1.5),  // Custom label position
          showBoundingBox: true,  // Optional bounding box
          boundingBoxLabel: "Group Bounds",  // Label for bounding box
        ),
    ],
)
```

![Group3D](test/paint/golden/group_3d/cubes.png)

An alternative method to display multiple shapes, it to put a few `figures`:

```dart
InfinityModel(
    figures: [
        Cube3D(1, Vector3(0, 0, 0)),
        Cube3D(1, Vector3(-3, 0, 0)),
        Cube3D(1, Vector3(3, 0, 0)),
        Cube3D(1, Vector3(0, -3, 0)),
        Cube3D(1, Vector3(0, 3, 0)),
        Cube3D(1, Vector3(0, 0, -3)),
        Cube3D(1, Vector3(0, 0, 3)),
    ],
)
```

![Multiple figures](test/paint/golden/infinity_model/multiple.png)

### Line3D

A line with optional text label at any position along the line.

```dart
InfinityModel(
    figures: [
      // Basic lines with different widths
      Line3D(
        Vector3(0, 1, 0), 
        Vector3(2, 1, 4), 
        width: 8,
        text: "Thick line",  // Text label
        textPosition: 0.5,   // Position along line (0.0 to 1.0)
        textStyle: TextStyle(color: Colors.white),
      ),
      Line3D(
        Vector3(0, 2, 0), 
        Vector3(2, 2, 4), 
        width: 6,
        text: "Line with offset",
        textOffset: Vector3(0, 0.5, 0),  // Offset from line
      ),
      // Line with multiple labels
      Line3D.withLabels(
        Vector3(0, 3, 0), 
        Vector3(2, 3, 4), 
        width: 4,
        labels: [
          LineLabel(
            text: "Start",
            position: 0.0,
            style: TextStyle(color: Colors.green),
          ),
          LineLabel(
            text: "Middle",
            position: 0.5,
            style: TextStyle(color: Colors.yellow),
          ),
          LineLabel(
            text: "End",
            position: 1.0,
            style: TextStyle(color: Colors.red),
          ),
        ],
      ),
    ],
)
```

![Line3D](test/paint/golden/line_3d/width.png)

### Mesh3D

A mesh made of faces (triangles).
You could use `ObjParser` to load it from .obj file contents.
Currently, only material (mtl) as colours are supported.

Load from a string obj content:

```dart
InfinityModel(
    figures: [
        Mesh3D(await ObjParser().parse(meshLines)),
    ],
)
```

Load from a flutter resource:

```dart
InfinityModel(
    figures: [
        Mesh3D(await ObjParser().loadFromResources("assets/model.obj")),
    ],
)
```

Load from a file:

```dart
InfinityModel(
    figures: [
        Mesh3D(await ObjParser().loadFromFile(Uri.parse("files/model.obj"))),
    ],
)
```

![Torus](test/paint/golden/mesh_3d/torus.png)
![Terrain](test/paint/golden/mesh_3d/terrain.png)

### Plane3D

A plane facing x (left/right), y (bottom/up) or z (near/far) axis, with optional text labels and grid annotations.

```dart
InfinityModel(
    figures: [
        Plane3D(
          5, 
          Axis3D.y, 
          false, 
          Vector3(0, 0, 0),
          color: Colors.green,
          text: "XZ Plane",  // Main plane label
          textStyle: TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
          gridLabels: true,  // Show coordinate labels on grid
          axisLabels: ["X", "Z"],  // Custom axis labels
          labelStyle: TextStyle(
            color: Colors.white70,
            fontSize: 10,
          ),
          customLabels: {
            Vector2(2, 2): "Point (2,2)",  // Label specific points
            Vector2(-2, -2): "Point (-2,-2)",
          },
        ),
    ],
)
```

![Plane3D](test/paint/golden/plane_3d/y.png)

### Point3D

A point in 3D space that can optionally display a text label with customizable positioning and styling.

```dart
InfinityModel(
    figures: [
        // Basic point with text
        Point3D(
            position: Vector3(0, 0, 0),
            color: Colors.blue,
            width: 5,
            text: "Origin", // Optional text label
            textStyle: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
            ),
        ),
        
        // Point with custom text positioning
        Point3D(
            position: Vector3(2, 2, 2),
            color: Colors.red,
            width: 5,
            text: "Point A",
            textStyle: TextStyle(color: Colors.red),
            textOffset: Vector3(0.5, 0.5, 0), // Offset the text position
            textAlignment: TextAlign.left,     // Text alignment
            textRotation: true,                // Auto-rotate text with camera
        ),
        
        // Point with multi-line text
        Point3D(
            position: Vector3(-2, -2, -2),
            color: Colors.green,
            width: 5,
            text: "Point B\nCoordinates: (-2, -2, -2)",
            textStyle: TextStyle(
                color: Colors.green,
                height: 1.2,  // Line height for multi-line text
            ),
            textBackground: true,              // Add background to text
            textBackgroundColor: Colors.black.withOpacity(0.5),
        ),
    ],
)
```

Features:
- Customizable point appearance (color, size, shape)
- Optional text labels with full styling support
- Text positioning with offset and alignment
- Auto-rotation of text with camera view
- Multi-line text support
- Optional text background for better visibility
- Support for mathematical notation in text using LaTeX syntax

![Point3D](test/paint/golden/point_3d/bold.png)

### PointPlane3D

A plane made of points (e.g. to show an object) scale.

```dart
InfinityModel(
    figures: [
      PointPlane3D(1, Axis3D.y, 0.1, Vector3(0, 0, 0), pointWidth: 5),
      Cube3D(0.1, Vector3(0, 0, 0)),
    ],
)
```

![PointPlane3D](test/paint/golden/point_plane_3d/bold.png)

## Transformations

### Points and wireframes

Each figure could be changed to points or lines (wireframe).

```dart
InfinityModel(
    figures: [
      ...Plane3D(5, Axis3D.z, false, Vector3(0, 0, 0)).toPoints(),
    ],
)
```

```dart
InfinityModel(
    figures: [
      ...Plane3D(5, Axis3D.z, false, Vector3(0, 0, 0)).toLines(),
    ],
)
```

![Lines](test/paint/golden/plane_3d/lines.png)

### Matrix transformation

Figures might be rotated, translated, and scaled with `TransformModifier3D` and `Matrix4`.

Each transformation is made for `0,0,0` coordinates.

```dart
InfinityModel(
    figures: [
        TransformModifier3D(
            Cube3D(2, Vector3(1, 1, 1)),
            Matrix4.identity()
              ..setRotationX(10)
              ..setRotationY(10)
              ..setRotationZ(10)),
    ],
)
```

![Transformation](test/paint/golden/modifier_3d/transformation.png)

To rotate the figure around its "own" position, you must translate, rotate and translate back.

```dart
InfinityModel(
    figures: [
        Cube3D(2, Vector3(0, 0, 0)),
        TransformModifier3D(
            Cube3D(2, Vector3(2, 2, 2)),
            Matrix4.identity()
              ..translate(2.0, 2.0, 2.0)
              ..rotateZ(10)
              ..rotateX(10)
              ..translate(-2.0, -2.0, -2.0)),
    ],
)
```

![Transformation](test/paint/golden/modifier_3d/self_rotation.png)

Transform `Group3D` to apply a matrix to each figure.

```dart
InfinityModel(
    figures: [
        Cube3D(2, Vector3(0, 0, 0)),
        TransformModifier3D(
          Group3D([
            Cube3D(2, Vector3(2, 2, 2)),
            Cube3D(2, Vector3(4, 4, 4)),
          ]),
          transformation,
        ),
    ],
)
```

![Transformation](test/paint/golden/modifier_3d/group.png)

## Benchmarks

TBD

<!-- Removed TODO placeholders: project description, features, getting started, usage -->

```dart
const like = 'sample';
```

## Advanced Usage with Infinity Modeling Labs

### Integration with Lab Tools

InfinityModel is designed to work seamlessly with Infinity Modeling Labs' suite of tools:

```dart
// Connect to Infinity Labs' computational engine
final engine = await InfinityLabsEngine.connect();

// Load complex mathematical models
final model = await engine.loadModel('complex_manifold.iml');

// Visualize with InfinityModel
InfinityModel(
    figures: model.toFigures(),
    config: InfinityModelConfig(
        labsIntegration: true,
        computationalEngine: engine,
    ),
)
```

### Research Applications

1. **Topological Analysis**
   ```dart
   // Analyze manifold properties
   final manifold = await TopologyAnalyzer.analyze(model);
   ```

2. **Complex System Visualization**
   ```dart
   // Visualize phase space
   final phaseSpace = await ComplexSystemVisualizer.create(
     dimension: 6,
     parameters: systemParameters,
   );
   ```

3. **Data Science Integration**
   ```dart
   // Project high-dimensional data
   final projection = await DataProjector.project(
     data: highDimensionalData,
     method: ProjectionMethod.tSNE,
   );
   ```

## Contributing

We welcome contributions from the mathematical and scientific computing community. Please see our [Contribution Guidelines](CONTRIBUTING.md) for more information.

## Support

- Documentation: [Comprehensive Documentation](https://docs.infinitymodellinglabs.com)
- API Reference: [API Documentation](https://api.infinitymodellinglabs.com)
- Community: Join our [Research Community](https://community.infinitymodellinglabs.com)

## License

This project is licensed under the terms of our research-friendly license. See [LICENSE](LICENSE) for more details.

## About Infinity Modeling Labs

Infinity Modeling Labs is dedicated to advancing the field of mathematical visualization and modeling. Our mission is to make complex mathematical concepts accessible through cutting-edge visualization tools and computational engines.
