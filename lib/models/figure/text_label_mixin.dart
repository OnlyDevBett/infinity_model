import 'package:flutter/material.dart';
import 'package:vector_math/vector_math_64.dart' hide Colors;

/// Mixin that provides text labeling capabilities to 3D models
mixin TextLabelMixin {
  /// Main text label for the model
  String? get text;

  /// Style for the main text label
  TextStyle? get textStyle;

  /// Offset for the text position
  Vector3? get textOffset;

  /// Whether the text should rotate with the camera
  bool get textRotation => true;

  /// Whether to show text background
  bool get textBackground => false;

  /// Color of text background
  Color get textBackgroundColor => Colors.black54;

  /// Text alignment
  TextAlign get textAlignment => TextAlign.center;

  /// Custom labels for specific positions
  Map<Vector3, String>? get customLabels;

  /// Style for custom labels
  TextStyle? get labelStyle;
}

/// Label information for line segments
class LineLabel {
  final String text;
  final double position; // 0.0 to 1.0
  final TextStyle? style;
  final Vector3? offset;

  const LineLabel({
    required this.text,
    required this.position,
    this.style,
    this.offset,
  });
}

/// Cube face enum for labeling
enum CubeFace { front, back, left, right, top, bottom }
