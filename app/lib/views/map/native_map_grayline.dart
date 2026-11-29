// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The native map's grayline (native_map_view.dart): map_grayline.dart's caps
// painted on one Web Mercator picture of the world, laid under the basemap's
// labels as an image source. The same picture as the GL script's
// `graylinePicture` (map_gl_overlays_script.dart), which says why a picture
// and not fill polygons: a change to one is a change to the other. Past the
// tiles' edge round each pole, where the picture ends, Flutter shades the
// globe's polar caps over the map.

import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:halo_core/halo_core.dart' show GridLocation;
import 'package:material_ui/material_ui.dart';
import 'package:maplibre/maplibre.dart' as ml;

import 'map_globe_projection.dart';
import 'map_grayline.dart';
import 'native_map_layers.dart' show nativeGlobeShading;
import 'map_zoom_controller.dart' show MapCameraPosition;

/// The picture's width and height, in pixels.
const nativeGraylineSize = 1024;

/// How far north and south the picture reaches: as far as the basemap's
/// tiles do, so the last few degrees round a pole stay unshaded.
const nativeGraylineLimit = 85.051129;

/// The night side at [utc] as a PNG of the whole world, each step of
/// [graylineCaps] laid over the ones before it.
Future<Uint8List> nativeGraylinePng(DateTime utc, {required bool dark}) async {
  const size = nativeGraylineSize;
  double x(double lon) => (lon + 180) / 360 * size;
  double y(double lat) {
    final r = lat.clamp(-nativeGraylineLimit, nativeGraylineLimit) * math.pi / 180;
    return (0.5 - math.log(math.tan(math.pi / 4 + r / 2)) / (2 * math.pi)) * size;
  }

  final recorder = ui.PictureRecorder();
  final canvas = ui.Canvas(recorder);
  final paint = ui.Paint()..color = graylineColor.withValues(alpha: graylineStepOpacity(dark: dark));
  for (final ring in graylineCaps(utc)) {
    // A ring's longitudes run on past ±180, so it is drawn a world to either
    // side as well, in one path: the copies of a cap round a pole meet edge
    // to edge, and a single fill leaves no seam where they do.
    final path = ui.Path();
    for (final shift in const [-360.0, 0.0, 360.0]) {
      path.addPolygon([for (final p in ring) ui.Offset(x(p.longitude + shift), y(p.latitude))], true);
    }
    canvas.drawPath(path, paint);
  }
  final picture = recorder.endRecording();
  final image = await picture.toImage(size, size);
  try {
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    if (png == null) throw StateError('grayline picture: no PNG');
    return png.buffer.asUint8List();
  } finally {
    image.dispose();
    picture.dispose();
  }
}

/// The grid [nativePolarNight] lays over each polar cap: columns of 2° of
/// longitude, rows of about a quarter degree of latitude.
const _polarColumns = 180;
const _polarRows = 20;

/// The night past [nativeGraylineLimit], where the picture ends and the
/// globe draws the cap round each pole by itself: for each pole, the steps of
/// [graylineSunAltitudes] the sun is under at each cell of a grid, row by row
/// from the picture's edge to the pole.
typedef NativePolarNight = ({List<List<int>> north, List<List<int>> south});

NativePolarNight nativePolarNight(DateTime utc) {
  final sun = subsolarPoint(utc);
  double rad(double degrees) => degrees * math.pi / 180;
  final (sinSun, cosSun) = (math.sin(rad(sun.latitude)), math.cos(rad(sun.latitude)));
  List<List<int>> pole(double sign) => [
    for (var row = 0; row < _polarRows; row++)
      [
        for (var column = 0; column < _polarColumns; column++)
          () {
            final lat = rad(sign * _polarLatitude(row + 0.5));
            final lon = rad(_polarLongitude(column + 0.5) - sun.longitude);
            final altitude = math.asin(math.sin(lat) * sinSun + math.cos(lat) * cosSun * math.cos(lon)) * 180 / math.pi;
            return graylineSunAltitudes.where((step) => altitude < step).length;
          }(),
      ],
  ];
  return (north: pole(1), south: pole(-1));
}

double _polarLatitude(double row) => nativeGraylineLimit + (90 - nativeGraylineLimit) * row / _polarRows;
double _polarLongitude(double column) => -180 + 360 * column / _polarColumns;

/// [night] drawn over the globe in a [ml.MapLibreMap]'s children, where the
/// camera of the frame on screen is at hand, as native_map_poles.dart draws
/// the lines over the poles: shaded as the picture shades the rest.
class NativePolarGrayline extends StatelessWidget {
  final NativePolarNight night;
  final bool dark;

  const NativePolarGrayline({super.key, required this.night, required this.dark});

  @override
  Widget build(BuildContext context) {
    final camera = ml.CameraPosition.maybeOf(context);
    // As NativePolarLines: the projection draws a north-up, flat globe.
    if (camera == null || camera.zoom >= mapGlobeFlattensAtZoom || camera.bearing != 0 || camera.pitch != 0) return const SizedBox.shrink();
    return IgnorePointer(
      child: ClipRect(
        child: CustomPaint(
          size: Size.infinite,
          painter: _PolarGraylinePainter(night: night, dark: dark, camera: camera),
        ),
      ),
    );
  }
}

class _PolarGraylinePainter extends CustomPainter {
  final NativePolarNight night;
  final bool dark;
  final ml.CameraPosition camera;

  _PolarGraylinePainter({required this.night, required this.dark, required this.camera});

  @override
  void paint(Canvas canvas, Size size) {
    final view = MapCameraPosition(latitude: camera.center.lat.toDouble(), longitude: camera.center.lon.toDouble(), zoom: camera.zoom);
    final shading = _GlobeShading(size.center(Offset.zero), mapGlobeDiscRadius(view, size));
    final opacity = graylineStepOpacity(dark: dark);
    final alphas = [for (var steps = 0; steps <= graylineSunAltitudes.length; steps++) 1 - math.pow(1 - opacity, steps).toDouble()];
    final positions = <double>[];
    final colors = <int>[];
    for (final (sign, grid) in [(1.0, night.north), (-1.0, night.south)]) {
      if (grid.every((row) => row.every((steps) => steps == 0))) continue;
      // Each corner of the grid projected and shaded once, row by row; null
      // past the horizon.
      final corners = <Offset?>[];
      final shades = <Color?>[];
      for (var row = 0; row <= _polarRows; row++) {
        for (var column = 0; column <= _polarColumns; column++) {
          final at = mapGlobePoint(view, size, GridLocation(sign * _polarLatitude(row.toDouble()), _polarLongitude(column.toDouble())));
          corners.add(at);
          shades.add(at == null ? null : shading.over(graylineColor, at));
        }
      }
      for (var row = 0; row < _polarRows; row++) {
        for (var column = 0; column < _polarColumns; column++) {
          final steps = grid[row][column];
          if (steps == 0) continue;
          final first = row * (_polarColumns + 1) + column;
          final quad = [first, first + 1, first + _polarColumns + 2, first + _polarColumns + 1];
          if (quad.any((corner) => corners[corner] == null)) continue;
          for (final corner in const [0, 1, 2, 0, 2, 3]) {
            final at = corners[quad[corner]]!;
            positions
              ..add(at.dx)
              ..add(at.dy);
            colors.add(shades[quad[corner]]!.withValues(alpha: alphas[steps]).toARGB32());
          }
        }
      }
    }
    if (positions.isEmpty) return;
    final vertices = ui.Vertices.raw(ui.VertexMode.triangles, Float32List.fromList(positions), colors: Int32List.fromList(colors));
    canvas.drawVertices(vertices, BlendMode.dst, Paint());
    vertices.dispose();
  }

  @override
  bool shouldRepaint(_PolarGraylinePainter old) => old.camera != camera || !identical(old.night, night) || old.dark != dark;
}

/// The engine's globe shading ([nativeGlobeShading]; mln-rs
/// `GLOBE_SHADING_SHADER`), which lays its highlight and shadow over the
/// map's layers, the grayline's picture among them, but under what Flutter
/// draws. Laid over the shading, the polar night takes its color through it
/// instead, as the picture beside it does: the shading darkens whatever is
/// under it by its shadow and then lays white over it by its highlight, so a
/// shade of color c and opacity a laid under it ends up as one of color
/// [over] (c) and opacity a laid over it.
class _GlobeShading {
  final Offset center;
  final double radius;

  _GlobeShading(this.center, this.radius);

  static double _value(String key) => (nativeGlobeShading[key]! as num).toDouble();
  static final _gradient = [for (final value in nativeGlobeShading['center']! as List) (value as num).toDouble()];
  static final _gradientRadius = _value('radius');
  static final _highlight = _value('highlight-opacity');
  static final _highlightEnd = _value('highlight-end');
  static final _shadow = _value('shadow-opacity');
  static final _shadowStart = _value('shadow-start');

  Color over(Color color, Offset at) {
    final offset = (at - center) / radius;
    final t = (offset - Offset(_gradient[0], _gradient[1])).distance / _gradientRadius;
    final highlight = _highlight * (1 - t / _highlightEnd).clamp(0.0, 1.0);
    final ramp = ((t - _shadowStart) / (1 - _shadowStart)).clamp(0.0, 1.0);
    final keep = (1 - highlight) * (1 - _shadow * ramp * ramp);
    return Color.from(alpha: 1, red: color.r * keep + highlight, green: color.g * keep + highlight, blue: color.b * keep + highlight);
  }
}
