// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The native map's lines over the poles (native_map_view.dart). MapLibre
// holds its data in Web Mercator tiles, which end at ±85.05°: a line point
// past that is clamped to the tiles' edge, so a great circle over a pole
// would run along the 85th parallel instead. The lines are cut where they
// cross it; MapLibre draws the parts inside, and on the globe Flutter draws
// the polar parts over the map, projected as the engine projects the globe.

import 'dart:math';

import 'package:halo_core/halo_core.dart' show GridLocation;
import 'package:material_ui/material_ui.dart';
import 'package:maplibre/maplibre.dart' as ml;

import 'map_globe_projection.dart';
import 'map_marker_data.dart';
import 'map_zoom_controller.dart' show MapCameraPosition;

/// The latitude where Web Mercator, and so MapLibre's tiles, end.
const nativePolarLatitude = 85.051128779806604;

/// A line's part past [nativePolarLatitude], close enough to straight
/// between its points to draw as a polyline on the globe.
typedef NativePolarArc = ({List<GridLocation> points, Color color, bool highlight});

/// [lines] cut at [nativePolarLatitude]: the parts MapLibre can draw, each
/// its own [MapLineData], and the parts past it.
({List<MapLineData> tiled, List<NativePolarArc> polar}) nativeSplitAtPoles(List<MapLineData> lines) {
  final tiled = <MapLineData>[];
  final polar = <NativePolarArc>[];
  for (final line in lines) {
    if (line.points.every((p) => p.latitude.abs() <= nativePolarLatitude)) {
      tiled.add(line);
      continue;
    }
    var run = <GridLocation>[];
    var inside = line.points.first.latitude.abs() <= nativePolarLatitude;
    void close() {
      if (run.length < 2) return;
      if (inside) {
        tiled.add(MapLineData(id: '${line.id}#${tiled.length}', points: run, color: line.color, highlight: line.highlight));
      } else {
        polar.add((points: _densified(run), color: line.color, highlight: line.highlight));
      }
    }

    for (final point in line.points) {
      final pointInside = point.latitude.abs() <= nativePolarLatitude;
      if (run.isNotEmpty && pointInside != inside) {
        final crossing = _crossing(run.last, point);
        run.add(crossing);
        close();
        run = [crossing];
        inside = pointInside;
      }
      run.add(point);
    }
    close();
  }
  return (tiled: tiled, polar: polar);
}

/// Where the great circle from [a] to [b] crosses [nativePolarLatitude].
GridLocation _crossing(GridLocation a, GridLocation b) {
  final polar = a.latitude.abs() > nativePolarLatitude ? a : b;
  final limit = nativePolarLatitude * polar.latitude.sign;
  final (va, vb) = (_vector(a), _vector(b));
  // The latitude climbs monotonically between two close points, so halving
  // the span finds the crossing.
  var (low, high) = (0.0, 1.0);
  final aInside = a.latitude.abs() <= nativePolarLatitude;
  for (var i = 0; i < 40; i++) {
    final middle = (low + high) / 2;
    final inside = _location(_slerp(va, vb, middle)).latitude.abs() <= nativePolarLatitude;
    if (inside == aInside) {
      low = middle;
    } else {
      high = middle;
    }
  }
  final crossing = _location(_slerp(va, vb, high));
  return GridLocation(limit, crossing.longitude);
}

/// [points] with points added along the great circle between them, a
/// degree of arc apart at most: the line's own points are as few as the
/// Mercator bend allows, and past the tiles' edge that bend is clamped away.
List<GridLocation> _densified(List<GridLocation> points) {
  final result = <GridLocation>[points.first];
  for (var i = 1; i < points.length; i++) {
    final (a, b) = (_vector(points[i - 1]), _vector(points[i]));
    final angle = acos(_dot(a, b).clamp(-1.0, 1.0));
    final steps = max(1, (angle * 180 / pi).ceil());
    for (var step = 1; step <= steps; step++) {
      result.add(step == steps ? points[i] : _location(_slerp(a, b, step / steps)));
    }
  }
  return result;
}

typedef _Vector = (double, double, double);

_Vector _vector(GridLocation p) {
  final (phi, lambda) = (p.latitude * pi / 180, p.longitude * pi / 180);
  return (cos(phi) * cos(lambda), cos(phi) * sin(lambda), sin(phi));
}

GridLocation _location(_Vector v) => GridLocation(atan2(v.$3, sqrt(v.$1 * v.$1 + v.$2 * v.$2)) * 180 / pi, atan2(v.$2, v.$1) * 180 / pi);

double _dot(_Vector a, _Vector b) => a.$1 * b.$1 + a.$2 * b.$2 + a.$3 * b.$3;

_Vector _slerp(_Vector a, _Vector b, double f) {
  final angle = acos(_dot(a, b).clamp(-1.0, 1.0));
  if (angle < 1e-12) return a;
  final (wa, wb) = (sin((1 - f) * angle) / sin(angle), sin(f * angle) / sin(angle));
  return (wa * a.$1 + wb * b.$1, wa * a.$2 + wb * b.$2, wa * a.$3 + wb * b.$3);
}

/// The polar parts of the lines, drawn over the globe in a [ml.MapLibreMap]'s
/// children, where the camera of the frame on screen is at hand. As the
/// lines' own layers draw them: the same widths, opacity and dimming.
class NativePolarLines extends StatelessWidget {
  final List<NativePolarArc> arcs;
  final double opacity;
  final bool highlighted;

  const NativePolarLines({super.key, required this.arcs, required this.opacity, required this.highlighted});

  /// The zoom from which the engine's globe turns into Web Mercator
  /// (mln-rs `ProjectionDefinition::at_zoom`), where this projection stops
  /// matching it.
  static const _flattensAtZoom = 11.0;

  @override
  Widget build(BuildContext context) {
    final camera = ml.CameraPosition.maybeOf(context);
    // A turned or tilted globe is not what the projection below draws; the
    // native map doesn't turn or tilt.
    if (camera == null || camera.zoom >= _flattensAtZoom || camera.bearing != 0 || camera.pitch != 0) return const SizedBox.shrink();
    return IgnorePointer(
      child: ClipRect(
        child: CustomPaint(
          size: Size.infinite,
          painter: _PolarLinesPainter(arcs: arcs, camera: camera, opacity: opacity, highlighted: highlighted),
        ),
      ),
    );
  }
}

class _PolarLinesPainter extends CustomPainter {
  final List<NativePolarArc> arcs;
  final ml.CameraPosition camera;
  final double opacity;
  final bool highlighted;

  _PolarLinesPainter({required this.arcs, required this.camera, required this.opacity, required this.highlighted});

  @override
  void paint(Canvas canvas, Size size) {
    final view = MapCameraPosition(latitude: camera.center.lat.toDouble(), longitude: camera.center.lon.toDouble(), zoom: camera.zoom);
    for (final arc in arcs) {
      final strength = arc.highlight ? opacity : opacity * (highlighted ? mapDimmedOpacity : 1);
      final paint = Paint()
        ..color = arc.color.withValues(alpha: strength)
        ..strokeWidth = arc.highlight ? 6 : 1.5
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      final path = Path();
      var drawing = false;
      for (final point in arc.points) {
        final at = mapGlobePoint(view, size, point);
        if (at == null) {
          drawing = false;
          continue;
        }
        if (drawing) {
          path.lineTo(at.dx, at.dy);
        } else {
          path.moveTo(at.dx, at.dy);
          drawing = true;
        }
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(_PolarLinesPainter old) => old.camera != camera || !identical(old.arcs, arcs) || old.opacity != opacity || old.highlighted != highlighted;
}
