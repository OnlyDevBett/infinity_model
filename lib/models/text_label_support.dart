import 'package:flutter/material.dart' hide Colors;
import 'package:vector_math/vector_math_64.dart';

/// Abstract class for text label support
abstract class TextLabelSupport {
  /// Main text label
  String? get text;

  /// Text style
  TextStyle? get textStyle;

  /// Text offset
  Vector3? get textOffset;

  /// Whether text rotates with camera
  bool get textRotation;

  /// Whether to show text background
  bool get textBackground;

  /// Text background color
  Color get textBackgroundColor;

  /// Text alignment
  TextAlign get textAlignment;

  /// Additional position-specific labels
  Map<Vector3, String>? get customLabels;

  /// Style for custom labels
  TextStyle? get labelStyle;
}

/// Information for text labels on lines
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

/// Enumeration of cube faces for labeling
enum CubeFace { front, back, left, right, top, bottom }

/// Mixin providing default implementations for text labeling
mixin TextLabelMixin implements TextLabelSupport {
  @override
  bool get textRotation => true;

  @override
  bool get textBackground => false;

  @override
  Color get textBackgroundColor => const Color(0x8A000000);

  @override
  TextAlign get textAlignment => TextAlign.center;

  @override
  Map<Vector3, String>? get customLabels => null;
}
