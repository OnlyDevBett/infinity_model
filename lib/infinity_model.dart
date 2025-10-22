import 'package:infinity_model/controllers/infinity_controller.dart';
import 'package:infinity_model/extensions/double_extensions.dart';
import 'package:infinity_model/models/infinity_config.dart';
import 'package:infinity_model/models/model_3d.dart';
import 'package:infinity_model/painter/canvas_model_painter.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:vector_math/vector_math_64.dart';
import 'dart:math' as math;

export 'package:infinity_model/extensions/double_extensions.dart';
export 'package:infinity_model/extensions/iterable_extensions.dart';
export 'package:infinity_model/extensions/vector_extensions.dart';
export 'package:infinity_model/models/axis.dart';
export 'package:infinity_model/models/model_3d.dart';
export 'package:infinity_model/models/infinity_config.dart';
export 'package:infinity_model/models/modifier_3d.dart';
export 'package:infinity_model/models/vertices/line_3.dart';
export 'package:infinity_model/models/vertices/poly_line3.dart';
export 'package:infinity_model/parser/csv_parser.dart';
export 'package:infinity_model/parser/obj_parser.dart';
export 'package:infinity_model/controllers/infinity_controller.dart';
export 'package:infinity_model/painter/models/face_3d_painter.dart';
export 'package:infinity_model/painter/models/group_3d_painter.dart';
export 'package:infinity_model/painter/models/line_3d_painter.dart';
export 'package:infinity_model/painter/models/model_3d_painter.dart';


/// A widget that displays a 3D objects.
class InfinityModel extends StatelessWidget {
  /// List of [Model3D] to display.
  final List<Model3D> figures;

  /// Bounds of the 3D space.
  final Aabb3? bounds;

  /// The [InfinityModelConfig] to use.
  final InfinityModelConfig config;

  /// The controller to controll the camera.
  final InfinityModelController controller;

  /// Creates a [InfinityModel] widget.
  InfinityModel({
    Key? key,
    required this.figures,
    InfinityModelController? controller,
    this.config = const InfinityModelConfig(),
    this.bounds,
  })  : controller = controller ?? InfinityModelController(),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: CustomPaint(
        size: Size.infinite,
        painter: CanvasModelPainter(
          figures,
          bounds,
          controller,
          config,
        ),
      ),
    );
  }
}

/// A widget that controls the [InfinityModel] camera with gestures.
class InfinityModelDraggable extends StatefulWidget {
  /// The [InfinityModelController] to control.
  /// Should be the same as the one used in the [InfinityModel] widget.
  final InfinityModelController controller;

  /// The [InfinityModel] widget or its container.
  final Widget child;

  /// If true, the camera will be rotated with the finger.
  final bool rotationEnabled;

  /// If true, the zoom will be changed with the mouse scroll.
  final bool scaleEnabled;

  /// Creates a [InfinityModelDraggable] widget.
  const InfinityModelDraggable({
    Key? key,
    required this.controller,
    required this.child,
    this.rotationEnabled = true,
    this.scaleEnabled = true,
  }) : super(key: key);

  @override
  State<InfinityModelDraggable> createState() => _DiTreDiDraggableState();
}

class _DiTreDiDraggableState extends State<InfinityModelDraggable> {
  var _lastX = 0.0;
  var _lastY = 0.0;
  var _scaleBase = 0.0;

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerSignal: (pointerSignal) {
        if (widget.scaleEnabled && pointerSignal is PointerScrollEvent) {
          final scaledDy =
              pointerSignal.scrollDelta.dy / widget.controller.viewScale;
          widget.controller.update(
            userScale: widget.controller.userScale - scaledDy,
          );
        }
      },
      child: GestureDetector(
        onScaleStart: (data) {
          _scaleBase = widget.controller.userScale;
          _lastX = data.localFocalPoint.dx;
          _lastY = data.localFocalPoint.dy;
        },
        onScaleUpdate: (data) {
          final controller = widget.controller;

          final dx = data.localFocalPoint.dx - _lastX;
          final dy = data.localFocalPoint.dy - _lastY;

          _lastX = data.localFocalPoint.dx;
          _lastY = data.localFocalPoint.dy;

          controller.update(
            userScale: _scaleBase * data.scale,
            rotationX: widget.rotationEnabled
                ? (controller.rotationX - dy / 2).clamp(-90, -20)
                : null,
            rotationY: widget.rotationEnabled
                ? ((controller.rotationY - dx / 2 + 360) % 360).clamp(0, 360)
                : null,
          );
        },
        child: widget.child,
      ),
    );
  }
}


class UnlimitedInfinityModelDraggable extends StatefulWidget {
  final InfinityModelController controller;
  final Widget child;
  final bool rotationEnabled;
  final bool scaleEnabled;

  const UnlimitedInfinityModelDraggable({
    Key? key,
    required this.controller,
    required this.child,
    this.rotationEnabled = true,
    this.scaleEnabled = true,
  }) : super(key: key);

  @override
  State<UnlimitedInfinityModelDraggable> createState() => _UnlimitedInfinityModelDraggableState();
}

class _UnlimitedInfinityModelDraggableState extends State<UnlimitedInfinityModelDraggable> {
  var _lastX = 0.0;
  var _lastY = 0.0;
  var _scaleBase = 0.0;

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerSignal: (pointerSignal) {
        if (widget.scaleEnabled && pointerSignal is PointerScrollEvent) {
          final scaledDy =
              pointerSignal.scrollDelta.dy / widget.controller.viewScale;
          widget.controller.update(
            userScale: widget.controller.userScale - scaledDy,
          );
        }
      },
      child: GestureDetector(
        onScaleStart: (data) {
          _scaleBase = widget.controller.userScale;
          _lastX = data.localFocalPoint.dx;
          _lastY = data.localFocalPoint.dy;
        },
        onScaleUpdate: (data) {
          final controller = widget.controller;

          final dx = data.localFocalPoint.dx - _lastX;
          final dy = data.localFocalPoint.dy - _lastY;

          _lastX = data.localFocalPoint.dx;
          _lastY = data.localFocalPoint.dy;

          controller.update(
            userScale: _scaleBase * data.scale,
            rotationX: widget.rotationEnabled
                ? (controller.rotationX - dy / 2) % 360
                : null,
            rotationY: widget.rotationEnabled
                ? (controller.rotationY - dx / 2) % 360
                : null,
          );
        },
        child: widget.child,
      ),
    );
  }
}


/// A widget that controls the [InfinityModel] camera with gestures.
class DInfinityModelAlternativeDraggable extends StatefulWidget {
  /// The [InfinityModelController] to control.
  /// Should be the same as the one used in the [InfinityModel] widget.
  final InfinityModelController controller;

  /// The [InfinityModel] widget or its container.
  final Widget child;

  /// If true, the camera will be rotated with the finger.
  final bool rotationEnabled;

  /// If true, the zoom will be changed with the mouse scroll.
  final bool scaleEnabled;

  /// The sensitivity of the rotation.
  final double rotationSensitivity;

  /// Creates a [DInfinityModelAlternativeDraggable] widget.
  const DInfinityModelAlternativeDraggable({
    Key? key,
    required this.controller,
    required this.child,
    this.rotationEnabled = true,
    this.scaleEnabled = true,
    this.rotationSensitivity = 0.01,
  }) : super(key: key);

  @override
  State<DInfinityModelAlternativeDraggable> createState() =>
      _DiTreDiAlternativeDraggableState();
}

class _DiTreDiAlternativeDraggableState
    extends State<DInfinityModelAlternativeDraggable> {
  var _lastX = 0.0;
  var _lastY = 0.0;
  var _scaleBase = 0.0;
  final _rotationMatrix = Matrix3.identity();

  @override
  void initState() {
    super.initState();

    double initialRadZ = widget.controller.rotationZ.toRadians();
    double initialRadY = widget.controller.rotationY.toRadians();
    double initialRadX = widget.controller.rotationX.toRadians();

    _rotationMatrix.multiply(Matrix3.rotationZ(initialRadZ));
    _rotationMatrix.multiply(Matrix3.rotationY(initialRadY));
    _rotationMatrix.multiply(Matrix3.rotationX(initialRadX));
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerSignal: (pointerSignal) {
        if (widget.scaleEnabled && pointerSignal is PointerScrollEvent) {
          final scaledDy =
              pointerSignal.scrollDelta.dy / widget.controller.viewScale;
          widget.controller.update(
            userScale: widget.controller.userScale - scaledDy,
          );
        }
      },
      child: GestureDetector(
        onScaleStart: (data) {
          _scaleBase = widget.controller.userScale;
          _lastX = data.localFocalPoint.dx;
          _lastY = data.localFocalPoint.dy;
        },
        onScaleUpdate: (data) {
          final controller = widget.controller;

          final dx = data.localFocalPoint.dx - _lastX;
          final dy = data.localFocalPoint.dy - _lastY;

          _lastX = data.localFocalPoint.dx;
          _lastY = data.localFocalPoint.dy;

          var (degX, degY, degZ) = computeNewControllerRotations(dx, dy);

          controller.update(
            userScale: _scaleBase * data.scale,
            rotationX: degX,
            rotationY: degY,
            rotationZ: degZ,
          );
        },
        child: widget.child,
      ),
    );
  }

  (double?, double?, double?) computeNewControllerRotations(
      double dx, double dy) {
    if (!widget.rotationEnabled) {
      return (null, null, null);
    }

    final sensitivity = widget.rotationSensitivity;
    _rotationMatrix.multiply(Matrix3.rotationX(-dy * sensitivity));
    _rotationMatrix.multiply(Matrix3.rotationY(-dx * sensitivity));

    double r11 = _rotationMatrix.entry(0, 0);
    double r21 = _rotationMatrix.entry(1, 0);
    double r31 = _rotationMatrix.entry(2, 0);
    double r32 = _rotationMatrix.entry(2, 1);
    double r33 = _rotationMatrix.entry(2, 2);

    double radX = math.atan2(r32, r33);
    double radY = math.asin(r31);
    double radZ = math.atan2(r21, r11);

    double degX = degrees(radX);
    double degY = (degrees(radY) + 360) % 360;
    double degZ = degrees(radZ);

    return (degX, degY, degZ);
  }
}
