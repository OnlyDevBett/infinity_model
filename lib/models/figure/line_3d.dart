import 'dart:math';
import 'dart:ui';

import 'package:infinity_model/infinity_model.dart';
import 'package:vector_math/vector_math_64.dart';

/// A 3D line.
class Line3D with Line3DPainter implements Model3D<Line3D> {
  /// Start point.
  final Vector3 a;

  /// End point.
  final Vector3 b;

  /// Width of the line. Defaults to [DiTreDiConfig] setting.
  final double? width;

  /// Color of the line. Defaults to [DiTreDiConfig] setting.
  final Color? color;

  /// Optional text label for the line.
  final String? label;

  /// Position along the line where the label should appear (0.0 - 1.0).
  final double labelPosition;

  /// Optional 3D offset applied to the label position (in world coordinates).
  final Vector3? labelOffset;

  /// Creates a new line.
  Line3D(
    this.a,
    this.b, {
    this.width,
    this.color,
    this.label,
    this.labelPosition = 0.5,
    this.labelOffset,
  });

  @override
  int verticesCount() {
    return 6;
  }

  @override
  Line3D clone() {
    return Line3D(
      a.clone(),
      b.clone(),
      width: width,
      color: color,
      label: label,
      labelPosition: labelPosition,
      labelOffset: labelOffset == null ? null : labelOffset!.clone(),
    );
  }

  /// Copies the line.
  Line3D copyWith({
    Vector3? a,
    Vector3? b,
    double? width,
    Color? color,
    String? label,
    double? labelPosition,
    Vector3? labelOffset,
  }) {
    return Line3D(
      a ?? this.a,
      b ?? this.b,
      width: width ?? this.width,
      color: color ?? this.color,
      label: label ?? this.label,
      labelPosition: labelPosition ?? this.labelPosition,
      labelOffset: labelOffset ?? this.labelOffset,
    );
  }

  @override
  List<Line3D> toLines() => [this];

  @override
  List<Point3D> toPoints() {
    return [Point3D(a, color: color), Point3D(b, color: color)];
  }

  @override
  Aabb3 getBounds() {
    return Aabb3.minMax(
      Vector3(min(a.x, b.x), min(a.y, b.y), min(a.z, b.z)),
      Vector3(max(a.x, b.x), max(a.y, b.y), max(a.z, b.z)),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return identical(this, other) ||
        other is Line3D &&
            runtimeType == other.runtimeType &&
            other.a == a &&
            other.b == b &&
            other.width == width &&
            other.color == color &&
            other.label == label &&
            other.labelPosition == labelPosition &&
            other.labelOffset == labelOffset;
  }

  @override
  int get hashCode => Object.hashAll([
    a,
    b,
    width ?? -1,
    color?.value ?? -1,
    label ?? '',
    labelPosition,
    labelOffset ?? Vector3.zero(),
  ]);
}
