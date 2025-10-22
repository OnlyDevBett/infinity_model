import 'package:infinity_model/infinity_model.dart';
import 'package:flutter/material.dart' as m;
import 'package:vector_math/vector_math_64.dart';

import '../extensions.dart';

void main() {
  diTreDiDrawTest('models/empty.png', (tester, controller) async {
    await tester.pumpWidget(InfinityModel(figures: const [], controller: controller));
  });

  diTreDiDrawTest('models/color.png', (tester, controller) async {
    await tester.pumpWidget(InfinityModel(
      figures: [
        Cube3D(1, Vector3(0, 0, 0)),
      ],
      controller: controller,
      config: const InfinityModelConfig(
        defaultColorMesh: m.Colors.red,
      ),
    ));
  });

  diTreDiDrawTest('models/multiple.png', (tester, controller) async {
    await tester.pumpWidget(InfinityModel(
      figures: [
        Cube3D(1, Vector3(0, 0, 0)),
        Cube3D(1, Vector3(-3, 0, 0)),
        Cube3D(1, Vector3(3, 0, 0)),
        Cube3D(1, Vector3(0, -3, 0)),
        Cube3D(1, Vector3(0, 3, 0)),
        Cube3D(1, Vector3(0, 0, -3)),
        Cube3D(1, Vector3(0, 0, 3)),
      ],
      controller: controller,
    ));
  });

  diTreDiDrawTest('models/ortho.png', (tester, controller) async {
    await tester.pumpWidget(InfinityModel(
      figures: [
        Cube3D(1, Vector3(0, 0, 0)),
      ],
      controller: controller,
      config: const InfinityModelConfig(
        perspective: false,
      ),
    ));
  });

  diTreDiDrawTest('models/x_rotation.png', (tester, controller) async {
    controller.update(
      rotationX: 30,
      rotationY: 0,
      rotationZ: 0,
    );
    await tester.pumpWidget(InfinityModel(
      figures: [
        Cube3D(1, Vector3(0, 0, 0)),
      ],
      controller: controller,
      config: const InfinityModelConfig(),
    ));
  });

  diTreDiDrawTest('models/y_rotation.png', (tester, controller) async {
    controller.update(
      rotationX: 0,
      rotationY: 30,
      rotationZ: 0,
    );
    await tester.pumpWidget(InfinityModel(
      figures: [
        Cube3D(1, Vector3(0, 0, 0)),
      ],
      controller: controller,
      config: const InfinityModelConfig(),
    ));
  });

  diTreDiDrawTest('models/z_rotation.png', (tester, controller) async {
    controller.update(
      rotationX: 0,
      rotationY: 0,
      rotationZ: 30,
    );
    await tester.pumpWidget(InfinityModel(
      figures: [
        Cube3D(1, Vector3(0, 0, 0)),
      ],
      controller: controller,
      config: const InfinityModelConfig(),
    ));
  });

  diTreDiDrawTest('models/190_x_rotation.png', (tester, controller) async {
    controller.update(
      rotationX: 190,
      rotationY: 0,
      rotationZ: 0,
    );
    await tester.pumpWidget(InfinityModel(
      figures: [
        Cube3D(1, Vector3(0, 0, 0)),
      ],
      controller: controller,
      config: const InfinityModelConfig(),
    ));
  });

  diTreDiDrawTest('models/190_y_rotation.png', (tester, controller) async {
    controller.update(
      rotationX: 0,
      rotationY: 190,
      rotationZ: 0,
    );
    await tester.pumpWidget(InfinityModel(
      figures: [
        Cube3D(1, Vector3(0, 0, 0)),
      ],
      controller: controller,
      config: const InfinityModelConfig(),
    ));
  });

  diTreDiDrawTest('models/190_z_rotation.png', (tester, controller) async {
    controller.update(
      rotationX: 0,
      rotationY: 0,
      rotationZ: 190,
    );
    await tester.pumpWidget(InfinityModel(
      figures: [
        Cube3D(1, Vector3(0, 0, 0)),
      ],
      controller: controller,
      config: const InfinityModelConfig(),
    ));
  });
}
