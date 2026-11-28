// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/views/map/map_marker_data.dart';
import 'package:ham2k_logger/views/map/native_map_poles.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  MapLineData lineFor(GridLocation a, GridLocation b) {
    final segments = greatCirclePoints(a, b);
    return MapLineData(id: 'qso', points: [for (final segment in segments) ...segment], color: const Color(0xFF3366CC));
  }

  test('a line over the pole leaves nothing past the tiles for MapLibre to clamp', () {
    // MapLibre clamps a point past ±85.05° to the tiles' edge: a tiled part
    // that reached past it would draw along the 85th parallel, the very
    // detour the split exists to remove.
    final line = lineFor(const GridLocation(60, 10), const GridLocation(60, -170));
    final split = nativeSplitAtPoles([line]);
    for (final part in split.tiled) {
      for (final point in part.points) {
        expect(point.latitude.abs(), lessThanOrEqualTo(nativePolarLatitude + 1e-9));
      }
    }
    expect(split.polar, hasLength(1));
    final top = split.polar.single.points.map((p) => p.latitude).reduce((a, b) => a > b ? a : b);
    expect(top, greaterThan(89));
  });

  test('the polar part starts and ends where the tiled parts stop', () {
    // A gap or an overlap at the cut shows as a break or a blob in the line.
    final line = lineFor(const GridLocation(60, 10), const GridLocation(60, -170));
    final split = nativeSplitAtPoles([line]);
    final polar = split.polar.single.points;
    final ends = [
      for (final part in split.tiled) ...[part.points.first, part.points.last],
    ];
    for (final end in [polar.first, polar.last]) {
      expect(end.latitude, closeTo(nativePolarLatitude, 1e-9));
      expect(ends.any((p) => (p.latitude - end.latitude).abs() < 1e-9 && (p.longitude - end.longitude).abs() < 1e-9), isTrue);
    }
  });

  test('a line that stays inside the tiles is passed through unchanged', () {
    final line = lineFor(const GridLocation(40.7, -74), const GridLocation(51.5, -0.13));
    final split = nativeSplitAtPoles([line]);
    expect(split.polar, isEmpty);
    expect(split.tiled.single, same(line));
  });
}
