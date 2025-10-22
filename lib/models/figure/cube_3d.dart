// import 'dart:math' as math;
import 'package:flutter/material.dart' hide Colors;
import 'package:infinity_model/infinity_model.dart';
import 'package:vector_math/vector_math_64.dart';
import 'face_3d.dart';
import '../text_label_support.dart';

/// Enum for cube faces
enum CubeFace { front, back, left, right, top, bottom }

/// A 3D cube with optional text labels.
class Cube3D extends Group3D with TextLabelMixin {
  /// Cube size.
  final double size;

  /// Cube position.
  final Vector3 position;

  /// Cube color. Defaults to [InfinityModelConfig] setting.
  final Color? color;

  /// Main text label
  @override
  final String? text;

  /// Text style for main label
  @override
  final TextStyle? textStyle;

  /// Text offset from cube center
  @override
  final Vector3? textOffset;

  /// Whether text rotates with camera
  @override
  final bool textRotation;

  /// Whether to show text background
  @override
  final bool textBackground;

  /// Background color for text
  @override
  final Color textBackgroundColor;

  /// Text alignment
  @override
  final TextAlign textAlignment;

  /// Face-specific labels
  final Map<CubeFace, String>? faceLabels;

  /// Vertex-specific labels (0-7)
  final Map<int, String>? vertexLabels;

  /// Style for face and vertex labels
  @override
  final TextStyle? labelStyle;

  @override
  Map<Vector3, String>? get customLabels {
    if (faceLabels == null && vertexLabels == null) return null;

    final Map<Vector3, String> labels = {};

    faceLabels?.forEach((face, label) {
      final pos = _getFaceCenter(face);
      if (pos != null) labels[pos] = label;
    });

    vertexLabels?.forEach((index, label) {
      final pos = _getVertexPosition(index);
      if (pos != null) labels[pos] = label;
    });

    return labels.isEmpty ? null : labels;
  }

  /// Creates a cube with optional text labels.
  Cube3D(
    this.size,
    this.position, {
    this.color,
    this.text,
    this.textStyle,
    this.textOffset,
    this.faceLabels,
    this.vertexLabels,
    this.labelStyle,
    this.textRotation = true,
    this.textBackground = false,
    this.textBackgroundColor = const Color(0x8A000000),
    this.textAlignment = TextAlign.center,
  }) : super(_createCubeFacesStatic(size, position, color));

  /// Get the position of a cube vertex by index (0-7)
  Vector3? _getVertexPosition(int index) {
    if (index < 0 || index > 7) return null;
    final halfSize = size / 2;
    final x = (index & 1) != 0 ? halfSize : -halfSize;
    final y = (index & 2) != 0 ? halfSize : -halfSize;
    final z = (index & 4) != 0 ? halfSize : -halfSize;
    return position + Vector3(x, y, z);
  }

  // Helper methods are now static and only used in customLabels

  static List<Model3D> _createCubeFacesStatic(
    double size,
    Vector3 position,
    Color? color,
  ) {
    final halfSize = size / 2;
    return [
      // Front face
      Face3D.fromVertices(
        position + Vector3(-halfSize, -halfSize, halfSize),
        position + Vector3(halfSize, -halfSize, halfSize),
        position + Vector3(halfSize, halfSize, halfSize),
        color: color,
      ),
      Face3D.fromVertices(
        position + Vector3(halfSize, halfSize, halfSize),
        position + Vector3(-halfSize, halfSize, halfSize),
        position + Vector3(-halfSize, -halfSize, halfSize),
        color: color,
      ),
      // Back face
      Face3D.fromVertices(
        position + Vector3(halfSize, -halfSize, -halfSize),
        position + Vector3(-halfSize, -halfSize, -halfSize),
        position + Vector3(-halfSize, halfSize, -halfSize),
        color: color,
      ),
      Face3D.fromVertices(
        position + Vector3(-halfSize, halfSize, -halfSize),
        position + Vector3(halfSize, halfSize, -halfSize),
        position + Vector3(halfSize, -halfSize, -halfSize),
        color: color,
      ),
      // Right face
      Face3D.fromVertices(
        position + Vector3(halfSize, -halfSize, halfSize),
        position + Vector3(halfSize, -halfSize, -halfSize),
        position + Vector3(halfSize, halfSize, -halfSize),
        color: color,
      ),
      Face3D.fromVertices(
        position + Vector3(halfSize, halfSize, -halfSize),
        position + Vector3(halfSize, halfSize, halfSize),
        position + Vector3(halfSize, -halfSize, halfSize),
        color: color,
      ),
      // Left face
      Face3D.fromVertices(
        position + Vector3(-halfSize, -halfSize, -halfSize),
        position + Vector3(-halfSize, -halfSize, halfSize),
        position + Vector3(-halfSize, halfSize, halfSize),
        color: color,
      ),
      Face3D.fromVertices(
        position + Vector3(-halfSize, halfSize, halfSize),
        position + Vector3(-halfSize, halfSize, -halfSize),
        position + Vector3(-halfSize, -halfSize, -halfSize),
        color: color,
      ),
      // Top face
      Face3D.fromVertices(
        position + Vector3(-halfSize, halfSize, -halfSize),
        position + Vector3(-halfSize, halfSize, halfSize),
        position + Vector3(halfSize, halfSize, halfSize),
        color: color,
      ),
      Face3D.fromVertices(
        position + Vector3(halfSize, halfSize, halfSize),
        position + Vector3(halfSize, halfSize, -halfSize),
        position + Vector3(-halfSize, halfSize, -halfSize),
        color: color,
      ),
      // Bottom face
      Face3D.fromVertices(
        position + Vector3(-halfSize, -halfSize, halfSize),
        position + Vector3(-halfSize, -halfSize, -halfSize),
        position + Vector3(halfSize, -halfSize, -halfSize),
        color: color,
      ),
      Face3D.fromVertices(
        position + Vector3(halfSize, -halfSize, -halfSize),
        position + Vector3(halfSize, -halfSize, halfSize),
        position + Vector3(-halfSize, -halfSize, halfSize),
        color: color,
      ),
    ];
  }

  Vector3? _getFaceCenter(CubeFace face) {
    final halfSize = size / 2;
    switch (face) {
      case CubeFace.front:
        return position + Vector3(0, 0, halfSize);
      case CubeFace.back:
        return position + Vector3(0, 0, -halfSize);
      case CubeFace.left:
        return position + Vector3(-halfSize, 0, 0);
      case CubeFace.right:
        return position + Vector3(halfSize, 0, 0);
      case CubeFace.top:
        return position + Vector3(0, halfSize, 0);
      case CubeFace.bottom:
        return position + Vector3(0, -halfSize, 0);
    }
  }

  /// Get the position of a cube vertex by index (0-7)
  // ...existing code...

  @override
  Group3D clone() {
    return Cube3D(size, position);
  }

  /// Copies the cube.
  Cube3D copyWith({double? size, Vector3? position, Color? color}) {
    return Cube3D(
      size ?? this.size,
      position ?? this.position,
      color: color ?? this.color,
    );
  }

  @override
  int get hashCode => Object.hash(size, position, color);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is Cube3D &&
            runtimeType == other.runtimeType &&
            size == other.size &&
            position == other.position &&
            color == other.color;
  }
}
