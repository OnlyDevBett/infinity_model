import 'package:flutter/widgets.dart';
import 'package:vector_math/vector_math_64.dart';
import 'package:infinity_model/infinity_model.dart';

/// A widget that controls [InfinityModel] camera state - position, rotation, zoom.
class InfinityModelController extends ChangeNotifier {
  /// Scale factor for the model to fit in [-1, 1] bounds.
  double modelScale;

  /// Scale factor for the screen to draw [-1, 1] bounded model.
  double viewScale;

  /// User scale. By default it's 1.0.
  double userScale;

  /// Minimum scale applied by user. By default it's 0.8.
  double minUserScale;

  /// Maximum scale applied by user. By default it's 3.0.
  double maxUserScale;

  /// Camera rotation around X-axis (vertical) in degrees (0-360).
  /// Minus moves camera "above" the model, with plus it's "below".
  double rotationX;

  /// Camera rotation around Y-axis (horizontal) in degrees (0-360).
  double rotationY;

  /// Camera rotation around Z-axis (roll) in degrees (0-360).
  double rotationZ;

  /// Translation of the displayed model on the screen.
  Offset translation;

  /// Internal method to normalize an angle to 0-360 range
  static double _normalizeAngle(double angle) {
    angle = angle % 360;
    if (angle < 0) angle += 360;
    return angle;
  }

  /// Sets absolute rotation angles in degrees, normalized to 0-360 range.
  void setRotation({double? x, double? y, double? z}) {
    update(
      rotationX: x != null ? _normalizeAngle(x) : null,
      rotationY: y != null ? _normalizeAngle(y) : null,
      rotationZ: z != null ? _normalizeAngle(z) : null,
    );
  }

  /// Adds relative rotation in degrees to current rotation.
  void addRotation({double x = 0, double y = 0, double z = 0}) {
    setRotation(
      x: rotationX + x,
      y: rotationY + y,
      z: rotationZ + z,
    );
  }

  /// Light direction for 3D objects.
  Vector3 light;

  /// [light] strength.
  /// Varies from 0.0 to infinity.
  /// Defaults to 1.0.
  double lightStrength;

  /// Ambient light strength.
  /// Varies from 0.0 to 1.0.
  /// Set to 1.0 to use colors without light effect.
  /// Defaults to 0.1.
  double ambientLightStrength;

  /// Creates a new [InfinityModelController] instance.
  InfinityModelController({
    this.modelScale = 1,
    this.viewScale = 1,
    this.userScale = 1,
    this.minUserScale = 0.8,
    this.maxUserScale = 3.0,
    double rotationX = -45,
    double rotationY = 45,
    double rotationZ = 0,
    this.translation = const Offset(0, 0),
    Vector3? light,
    this.lightStrength = 1.0,
    this.ambientLightStrength = 0.1,
  })  : rotationX = 0,
        rotationY = 0,
        rotationZ = 0,
        light = light ?? Vector3(10, -20, 20).normalized() {
    // Set initial normalized rotation values
    update(
      rotationX: rotationX,
      rotationY: rotationY,
      rotationZ: rotationZ,
    );

    assert(
    ambientLightStrength >= 0 && ambientLightStrength <= 1,
    "ambientLight should be between 0.0 and 1.0",
    );
  }

  /// Updates controller and notifies listeners (including [DiTreDi] widget).
  void update({
    double? viewScale,
    double? userScale,
    double? minUserScale,
    double? maxUserScale,
    double? rotationX,
    double? rotationY,
    double? rotationZ,
    Offset? translation,
    Vector3? light,
    double? lightStrength,
    double? ambientLightStrength,
  }) {
    assert(
    ambientLightStrength == null ||
        ambientLightStrength >= 0 && ambientLightStrength <= 1,
    "ambientLight should be between 0.0 and 1.0",
    );

    this.viewScale = viewScale ?? this.viewScale;
    this.minUserScale =
        (minUserScale ?? this.minUserScale).clamp(0, double.infinity);
    this.maxUserScale = (maxUserScale ?? this.maxUserScale)
        .clamp(this.minUserScale, double.infinity);
    this.userScale = (userScale ?? this.userScale)
        .clamp(this.minUserScale, this.maxUserScale);
    this.rotationX = _normalizeAngle(rotationX ?? this.rotationX);
    this.rotationY = _normalizeAngle(rotationY ?? this.rotationY);
    this.rotationZ = _normalizeAngle(rotationZ ?? this.rotationZ);
    this.translation = translation ?? this.translation;
    this.lightStrength =
        (lightStrength ?? this.lightStrength).clamp(0, double.infinity);
    this.ambientLightStrength =
        (ambientLightStrength ?? this.ambientLightStrength).clamp(0, 1);
    if (light != null) {
      light.normalizeInto(this.light);
    }
    notifyListeners();
  }

  /// Combination of all scale factors to pixel coordinates.
  double get scale => modelScale * viewScale * userScale;
}



// import 'package:flutter/widgets.dart';
// import 'package:vector_math/vector_math_64.dart';
//
//
// /// A widget that controls [Infinity] camera state - position, rotation, zoom.
// class InfinityModelController extends ChangeNotifier {
//   /// Scale factor for the model to fit in [-1, 1] bounds.
//   double modelScale;
//
//   /// Scale factor for the screen to draw [-1, 1] bounded model.
//   double viewScale;
//
//   /// User scale. By default it's 1.0.
//   double userScale;
//
//   /// Minimum scale applied by user. By default it's 0.8.
//   double minUserScale;
//
//   /// Maximum scale applied by user. By default it's 3.0.
//   double maxUserScale;
//
//   /// Camera rotation around X-axis (vertical).
//   /// Minus moves camera "above" the model, with plus it's "below".
//   double rotationX;
//
//   /// Camera rotation around Y-axis (horizontal).
//   double rotationY;
//
//   /// Camera rotation around Z-axis (roll).
//   double rotationZ;
//
//   /// Translation of the displayed model on the screen.
//   Offset translation;
//
//   /// Light direction for 3D objects.
//   Vector3 light;
//
//   /// [light] strength.
//   /// Varies from 0.0 to infinity.
//   /// Defaults to 1.0.
//   double lightStrength;
//
//   /// Ambient light strength.
//   /// Varies from 0.0 to 1.0.
//   /// Set to 1.0 to use colors without light effect.
//   /// Defaults to 0.1.
//   double ambientLightStrength;
//
//   /// Creates a new [DiTreDiController] instance.
//   InfinityModelController({
//     this.modelScale = 1,
//     this.viewScale = 1,
//     this.userScale = 1,
//     this.minUserScale = 0.8,
//     this.maxUserScale = 3.0,
//     this.rotationX = -45,
//     this.rotationY = 45,
//     this.rotationZ = 0,
//     this.translation = const Offset(0, 0),
//     Vector3? light,
//     this.lightStrength = 1.0,
//     this.ambientLightStrength = 0.1,
//   }) : light = light ?? Vector3(10, -20, 20).normalized() {
//     assert(
//     ambientLightStrength >= 0 && ambientLightStrength <= 1,
//     "ambientLight should be between 0.0 and 1.0",
//     );
//   }
//
//   /// Updates controller and notifies listeners (including [InfinityController] widget).
//   void update({
//     double? viewScale,
//     double? userScale,
//     double? minUserScale,
//     double? maxUserScale,
//     double? rotationX,
//     double? rotationY,
//     double? rotationZ,
//     Offset? translation,
//     Vector3? light,
//     double? lightStrength,
//     double? ambientLightStrength,
//   }) {
//     assert(
//     ambientLightStrength == null ||
//         ambientLightStrength >= 0 && ambientLightStrength <= 1,
//     "ambientLight should be between 0.0 and 1.0",
//     );
//
//     this.viewScale = viewScale ?? this.viewScale;
//     this.minUserScale =
//         (minUserScale ?? this.minUserScale).clamp(0, double.infinity);
//     this.maxUserScale = (maxUserScale ?? this.maxUserScale)
//         .clamp(this.minUserScale, double.infinity);
//     this.userScale = (userScale ?? this.userScale)
//         .clamp(this.minUserScale, this.maxUserScale);
//     this.rotationX = rotationX ?? this.rotationX;
//     this.rotationY = rotationY ?? this.rotationY;
//     this.rotationZ = rotationZ ?? this.rotationZ;
//     this.translation = translation ?? this.translation;
//     this.lightStrength =
//         (lightStrength ?? this.lightStrength).clamp(0, double.infinity);
//     this.ambientLightStrength =
//         (ambientLightStrength ?? this.ambientLightStrength).clamp(0, 1);
//     if (light != null) {
//       light.normalizeInto(this.light);
//     }
//     notifyListeners();
//   }
//
//   /// Combination of all scale factors to pixel coordinates.
//   double get scale => modelScale * viewScale * userScale;
// }
