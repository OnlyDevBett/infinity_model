

import 'package:infinity_model/models/figure/face_3d.dart';
import 'package:infinity_model/parser/obj_parser.dart';

/// Abstraction over file loading to support web platform.
Future<List<Face3D>> parseFromFileUri(ObjParser parser, Uri uri) =>
    throw "File loading is unsupported on web";
