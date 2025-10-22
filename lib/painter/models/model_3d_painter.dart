import 'dart:typed_data';
import 'dart:ui';

import 'package:infinity_model/infinity_model.dart';
import 'package:vector_math/vector_math_64.dart';

export 'package:infinity_model/painter/models/face_3d_painter.dart';
export 'package:infinity_model/painter/models/group_3d_painter.dart';
export 'package:infinity_model/painter/models/line_3d_painter.dart';
export 'package:infinity_model/painter/models/point_3d_painter.dart';

/// Abstraction for painting a [Model3D] in a drawer buffer.
abstract class Model3DPainter<T extends Model3D<T>> {
  /// Fills the buffer with the [Model3D] data.
  void paint(
    InfinityModelConfig config,
    InfinityModelController controller,
    PaintViewPort viewPort,
    T model,
    Matrix4 matrix,
    int vertexIndex,
    Float32List zIndices,
    Int32List colors,
    Float32List vertices,
  );
}

/// Describes painting ViewPort (ViewPort is a rectangle in the buffer).
abstract class PaintViewPort {
  /// Checks if vector is visible in the current viewport.
  bool isVectorVisible(Vector3 vector);

  /// Checks if line is visible in the current viewport.
  bool isLineVisible(Vector3 a, Vector3 b);

  /// Checks if triangle is visible in the current viewport.
  bool isTriangleVisible(Triangle t);

  /// Adds a label to be rendered on top of the scene. Coordinates are in
  /// transformed screen space (pixels) where origin is the center of canvas.
  /// [rotation] is an optional clockwise rotation in radians to rotate the text
  /// (useful for drawing labels parallel to lines).
  void addLabel(
    String text,
    double x,
    double y,
    Color color, {
    double? fontSize,
    double rotation = 0.0,
  });
}
