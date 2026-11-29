// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What Flutter draws over the native map's globe (its polar lines, its
// popup) goes where the engine draws the globe, and not past its horizon.

import 'dart:ui' show Offset, Size;

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart' show GridLocation;
import 'package:ham2k_logger/views/map/map_globe_projection.dart';
import 'package:ham2k_logger/views/map/map_zoom_controller.dart' show MapCameraPosition;

void main() {
  const camera = MapCameraPosition(latitude: 0, longitude: 0, zoom: 1);
  const size = Size(1000, 1000);

  test("the map's centre is the middle of the screen", () {
    expect(mapGlobePoint(camera, size, const GridLocation(0, 0)), const Offset(500, 500));
  });

  test('the horizon comes short of a quarter of the way round', () {
    // Seen from a camera a finite way off, the globe shows less than its
    // near half: a place 87° from the centre is on that half and still
    // out of sight. Tested against the half instead, it would show where
    // the engine draws nothing, as if seen through the globe.
    expect(mapGlobePoint(camera, size, const GridLocation(0, 80)), isNotNull);
    expect(mapGlobePoint(camera, size, const GridLocation(0, 87)), isNull);
    expect(mapGlobePoint(camera, size, const GridLocation(0, 180)), isNull);
  });

  test("the globe's outline passes through the last points before its horizon", () {
    // The engine shades the globe inside this outline, and the polar grayline
    // copies that shading: an outline of another size would light its night
    // where the picture beside it is in shadow.
    const camera = MapCameraPosition(latitude: 0, longitude: 0, zoom: 2);
    var (near, far) = (0.0, 90.0);
    while (far - near > 1e-6) {
      final mid = (near + far) / 2;
      if (mapGlobePoint(camera, size, GridLocation(0, mid)) == null) {
        far = mid;
      } else {
        near = mid;
      }
    }
    final edge = mapGlobePoint(camera, size, GridLocation(0, near))!;
    expect((edge - size.center(Offset.zero)).distance, closeTo(mapGlobeDiscRadius(camera, size), 0.5));
  });
}
