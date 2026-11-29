// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/views/map/map_grayline.dart';
import 'package:ham2k_logger/views/map/native_map_grayline.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the picture shades the night where the map lays it, and leaves the day clear', () async {
    // The map lays the picture as Web Mercator from ±85.05°: a picture drawn
    // in another projection, or flipped, would shade a place the sun is
    // over. Each step is laid over the ones before it, so full night is
    // darker than any one step.
    final at = DateTime.utc(2026, 11, 27, 13, 4);
    final png = await nativeGraylinePng(at, dark: false);
    final codec = await ui.instantiateImageCodec(png);
    final image = (await codec.getNextFrame()).image;
    final pixels = (await image.toByteData(format: ui.ImageByteFormat.rawStraightRgba))!;
    int alphaAt(double lat, double lon) {
      final r = lat * math.pi / 180;
      final x = ((lon + 180) / 360 * nativeGraylineSize).floor();
      final y = ((0.5 - math.log(math.tan(math.pi / 4 + r / 2)) / (2 * math.pi)) * nativeGraylineSize).floor();
      return pixels.getUint8((y * nativeGraylineSize + x) * 4 + 3);
    }

    final sun = subsolarPoint(at);
    final night = antisolarPoint(at);
    expect(alphaAt(sun.latitude, sun.longitude), 0);
    final full = 1 - math.pow(1 - graylineStepOpacity(dark: false), graylineSunAltitudes.length);
    expect(alphaAt(night.latitude, night.longitude), closeTo(full * 255, 3));
    // Late November: the far north is in its polar night at noon, and the
    // far south in its midnight sun.
    expect(alphaAt(80, sun.longitude), greaterThan(0));
    expect(alphaAt(-80, sun.longitude + 180), 0);
  });

  test('the polar caps the picture leaves out are shaded by the same steps', () {
    // Past ±85.05° the globe draws the caps without tiles, and the picture
    // with them: with no shading of their own, the polar night shows as an
    // unshaded hole. In late November the sun is 21° south: round the north
    // pole it is 16° to 26° under the horizon, past three steps or all four,
    // and round the south pole it is up all day.
    final night = nativePolarNight(DateTime.utc(2026, 11, 27, 13, 4));
    expect(night.north.expand((row) => row).toSet(), {graylineSunAltitudes.length - 1, graylineSunAltitudes.length});
    expect(night.north.last.toSet(), {graylineSunAltitudes.length});
    expect(night.south.expand((row) => row).toSet(), {0});
  });

  test('the polar shading changes step where the picture does, at the edge of the tiles', () {
    // At an equinox the terminator crosses the poles: along the picture's
    // edge the sun stands 5° up facing it and 5° down away from it, past the
    // first step only. At 18:00 UTC the sun is near 90° W: a cell's sun
    // computed with the wrong sign of longitude would face 90° E instead,
    // and put night where the picture beside it has day.
    final at = DateTime.utc(2026, 3, 20, 18);
    final night = nativePolarNight(at);
    final sun = subsolarPoint(at);
    expect(sun.longitude, closeTo(-90, 3));
    // The row along the picture's edge, the column facing the sun: day.
    final facing = ((sun.longitude + 180) / 2).floor();
    expect(night.north.first[facing], 0);
    expect(night.north.first[(facing + 90) % 180], 1);
  });
}
