import 'package:infinity_model/infinity_model.dart';
import 'package:vector_math/vector_math_64.dart';

export 'package:infinity_model/models/figure/cube_3d.dart';
export 'package:infinity_model/models/figure/face_3d.dart';
export 'package:infinity_model/models/figure/group_3d.dart';
export 'package:infinity_model/models/figure/line_3d.dart';
export 'package:infinity_model/models/figure/mesh_3d.dart';
export 'package:infinity_model/models/figure/plane_3d.dart';
export 'package:infinity_model/models/figure/point_3d.dart';
export 'package:infinity_model/models/figure/point_plane_3d.dart';

/// Abstraction for all 3D figures.
abstract class Model3D<T extends Model3D<T>> implements Model3DPainter<T> {
  /// Makes a copy of this model.
  T clone();

  /// Returns number of vertices.
  int verticesCount();

  /// Converts model to a [List] of [Point3D].
  List<Point3D> toPoints();

  /// Converts model to a [List] of [Line3D].
  List<Line3D> toLines();

  /// Gets bounds of a model (min and max coordinates).
  Aabb3 getBounds();
}
