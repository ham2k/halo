// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Wrapped slides about who and where the operator reached: people,
// DXCC entities, the map, and distance.

import 'dart:math' as math;
import 'dart:typed_data';

import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../tools/distance_format.dart';
import 'wrapped_assets.dart';
import 'wrapped_canvas.dart';
import 'wrapped_palette.dart';

const _white = wrappedWhite;

Color _faint(Color color, double opacity) => color.withValues(alpha: opacity);

// ---------------------------------------------------------------------------
// People

class PeopleSlide extends StatelessWidget {
  static const colors = WrappedGradients.people;

  final WrappedSlideContext slide;

  const PeopleSlide({super.key, required this.slide});

  @override
  Widget build(BuildContext context) {
    final t = slide.t.wrapped.people;
    final stats = slide.counted;
    final bestie = stats.topCalls.firstOrNull;
    // A single contact doesn't make a bestie.
    final hasBestie = bestie != null && bestie.count > 1;
    final regulars = [
      for (final regular in stats.topCalls.skip(1))
        if (regular.count > 1) regular,
    ];
    final regularsY = bottomBlockBaseline(1080, 44, 80 + (regulars.length - 1) * 78.0);
    return SlideCanvas(
      colors: colors,
      slide: slide,
      children: [
        Reveal(
          children: [SlideText(t.kicker, x: slideMargin, y: 300, style: SlideFonts.body(58, _white))],
        ),
        NumberWithUnit(
          value: stats.uniqueCalls,
          unit: t.stations(count: stats.uniqueCalls),
          y: 520,
          fontSize: 200,
          color: wrappedLilac,
          unitY: 610,
          unitFontSize: 64,
        ),
        if (stats.onceCalls > 0)
          Reveal(
            delay: 600,
            children: [
              SlideText(
                t.once(fmtCount: fmtCount(stats.onceCalls)),
                x: slideMargin,
                y: 700,
                style: SlideFonts.body(50, _faint(_white, 0.85)),
                maxWidth: slideTextWidth,
              ),
            ],
          ),
        if (hasBestie)
          Reveal(
            delay: 1200,
            children: [
              SlideText(t.bestie, x: slideMargin, y: 860, style: SlideFonts.body(54, _white)),
              SlideText(bestie.key, x: slideMargin, y: 1000, style: SlideFonts.monoBold(130, wrappedYellow), maxWidth: slideTextWidth),
              SlideText(
                t.together(count: bestie.count, fmtCount: fmtCount(bestie.count)),
                x: slideMargin,
                y: 1080,
                style: SlideFonts.bold(54, _white),
              ),
            ],
          ),
        if (hasBestie && regulars.isNotEmpty)
          Reveal(
            delay: 1900,
            children: [
              SlideText(t.regulars, x: slideMargin, y: regularsY, style: SlideFonts.body(44, _faint(_white, 0.8))),
              for (final (i, regular) in regulars.indexed) ...[
                SlideText(regular.key, x: slideMargin, y: regularsY + 80 + i * 78, style: SlideFonts.monoBold(54, _white)),
                SlideText(
                  t.qsos(count: regular.count, fmtCount: fmtCount(regular.count)),
                  x: slideWidth - slideMargin,
                  y: regularsY + 80 + i * 78,
                  style: SlideFonts.body(46, _faint(_white, 0.85)),
                  align: TextAlign.right,
                ),
              ],
            ],
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// DXCC

class DxccSlide extends StatelessWidget {
  static const colors = WrappedGradients.dxcc;
  static const _newShown = 4;

  /// Flags get a column of their own, so names line up whether or not their
  /// entity has one.
  static const _nameX = 172.0;

  final WrappedSlideContext slide;

  const DxccSlide({super.key, required this.slide});

  static Widget _flag(String prefix, {required double y, required double fontSize}) {
    final flag = entityFlagByDxccCode[dxccCodeByEntityPrefix[prefix]];
    if (flag == null) return const SizedBox.shrink();
    return SlideBaseline(
      x: slideMargin,
      y: y,
      child: flagGlyph(flag, fontSize: fontSize),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = slide.t.wrapped.dxcc;
    final stats = slide.counted;
    String name(String prefix) => stats.entityNames[prefix] ?? prefix;
    final newEntities = stats.newEntities;
    // Long lists of new entities are cut short, so the most-worked list keeps its place.
    final newShown = newEntities.length > _newShown + 1 ? newEntities.take(_newShown).toList() : newEntities;
    final newRows = newShown.length + (newShown.length < newEntities.length ? 1 : 0);
    final above = newEntities.isNotEmpty ? 960.0 + (newRows - 1) * 62 : 700.0;
    // As many of the most worked as fit with comfortable room above and below.
    final room = footerTop - above - 2 * slideMargin - 44 * 0.71 - 72;
    final topShown = stats.topEntities.take(math.max(1, (room / 66).floor() + 1)).toList();
    final topY = bottomBlockBaseline(above, 44, 72 + (topShown.length - 1) * 66.0);
    const nameWidth = slideWidth - slideMargin - _nameX - 120;
    return SlideCanvas(
      colors: colors,
      slide: slide,
      children: [
        Reveal(
          children: [SlideText(t.kicker, x: slideMargin, y: 300, style: SlideFonts.body(58, _white))],
        ),
        NumberWithUnit(
          value: stats.entityCount,
          unit: t.entities(count: stats.entityCount),
          y: 520,
          fontSize: 220,
          color: wrappedSky,
          unitY: 610,
          unitFontSize: 64,
        ),
        Reveal(
          delay: 600,
          children: [
            SlideText(
              t.continents(count: stats.continents.length, fmtCount: fmtCount(stats.continents.length)),
              x: slideMargin,
              y: 700,
              style: SlideFonts.body(50, _faint(_white, 0.85)),
            ),
          ],
        ),
        if (newEntities.isNotEmpty)
          Reveal(
            delay: 1200,
            children: [
              SlideText(
                t.newToLog(fmtCount: fmtCount(newEntities.length)),
                x: slideMargin,
                y: 880,
                style: SlideFonts.bold(56, wrappedYellow),
              ),
              for (final (i, prefix) in newShown.indexed) ...[
                _flag(prefix, y: 960 + i * 62.0, fontSize: 46),
                SlideText(name(prefix), x: _nameX, y: 960 + i * 62.0, style: SlideFonts.body(46, _white), maxWidth: nameWidth + 120),
              ],
              if (newShown.length < newEntities.length)
                SlideText(
                  t.andMore(fmtCount: fmtCount(newEntities.length - newShown.length)),
                  x: _nameX,
                  y: 960 + newShown.length * 62.0,
                  style: SlideFonts.body(46, _faint(_white, 0.7)),
                ),
            ],
          ),
        Reveal(
          delay: 1900,
          children: [
            SlideText(t.mostWorked, x: slideMargin, y: topY, style: SlideFonts.body(44, _faint(_white, 0.8))),
            for (final (i, entity) in topShown.indexed) ...[
              _flag(entity.key, y: topY + 72 + i * 66, fontSize: 50),
              SlideText(name(entity.key), x: _nameX, y: topY + 72 + i * 66, style: SlideFonts.bold(50, _white), maxWidth: nameWidth),
              SlideText(
                fmtCount(entity.count),
                x: slideWidth - slideMargin,
                y: topY + 72 + i * 66,
                style: SlideFonts.body(46, _faint(_white, 0.85)),
                align: TextAlign.right,
              ),
            ],
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Map

/// An equirectangular world, slide-wide, from 80°N to 60°S, where nearly
/// everyone on the air is: faint coastlines under the Maidenhead fields (20°
/// by 10°) every ham knows their way around.
abstract final class _Map {
  static const top = 400.0;
  static const north = 80.0;
  static const south = -60.0;
  static const scale = slideWidth / 360;
  static const fieldLon = 20;
  static const fieldLat = 10;

  static double x(num lon) => (lon + 180) * scale;
  static double y(num lat) => top + (north - lat.clamp(south, north)) * scale;
  static final double bottom = y(south);
}

/// The land, drawn once for each set of outlines.
final _landPaths = Expando<Path>();

Path _landPath(List<Float32List> land) => _landPaths[land] ??= () {
  final path = Path()..fillType = PathFillType.evenOdd;
  for (final ring in land) {
    if (ring.length < 6) continue;
    final points = [for (var i = 0; i + 1 < ring.length; i += 2) Offset(_Map.x(ring[i]), _Map.top + (_Map.north - ring[i + 1]) * _Map.scale)];
    path.addPolygon(points, true);
    // A ring that runs on past +180 belongs at the left edge too.
    if (points.any((point) => point.dx > slideWidth)) path.addPolygon([for (final point in points) point.translate(-slideWidth, 0)], true);
  }
  return path;
}();

class MapSlide extends StatelessWidget {
  static const colors = WrappedGradients.map;
  static const _dot = wrappedCyan;

  final WrappedSlideContext slide;

  const MapSlide({super.key, required this.slide});

  /// Where a field like FN sits on the map, or null beyond its top and bottom.
  static ({String name, double x, double y})? _place(String name) {
    final col = name.codeUnitAt(0) - 65;
    final row = name.codeUnitAt(1) - 65;
    final south = row * _Map.fieldLat - 90;
    if (south < _Map.south || south + _Map.fieldLat > _Map.north) return null;
    return (name: name, x: _Map.x(col * _Map.fieldLon - 180), y: _Map.y(south + _Map.fieldLat));
  }

  @override
  Widget build(BuildContext context) {
    final t = slide.t.wrapped.map;
    final stats = slide.counted;
    final fields = [for (final name in stats.fields) ?_place(name)];
    final oursY = bottomBlockBaseline(1240, 50);
    final land = slide.assets.land;
    return SlideCanvas(
      colors: colors,
      slide: slide,
      children: [
        Reveal(
          children: [SlideText(t.kicker, x: slideMargin, y: 300, style: SlideFonts.body(58, _white))],
        ),
        Positioned.fill(child: CustomPaint(painter: _WorldPainter(land.isEmpty ? null : _landPath(land)))),
        Reveal(
          delay: 400,
          children: [Positioned.fill(child: CustomPaint(painter: _FieldsPainter(fields)))],
        ),
        // One circle a dot, its glow drawn as a wide faint stroke: a busy log has hundreds.
        Reveal(
          delay: 900,
          children: [Positioned.fill(child: CustomPaint(painter: _DotsPainter(stats.mapPoints)))],
        ),
        // Field names go over the dots, so they stay readable.
        Reveal(
          delay: 1100,
          children: [for (final field in fields) SlideText(field.name, x: field.x + 5, y: field.y + 20, style: SlideFonts.mono(17, _faint(_white, 0.7)))],
        ),
        Reveal(
          delay: 1400,
          children: [Positioned.fill(child: CustomPaint(painter: _OursPainter(stats.ourPoints)))],
        ),
        NumberWithUnit(
          value: stats.gridSquareCount,
          unit: t.gridSquares(count: stats.gridSquareCount),
          countDelay: 1200,
          unitDelay: 1400,
          y: 1060,
          fontSize: 200,
          color: _dot,
          unitY: 1150,
          unitFontSize: 64,
        ),
        Reveal(
          delay: 1800,
          children: [
            SlideText(
              t.fields(count: stats.fields.length, fmtCount: fmtCount(stats.fields.length)),
              x: slideMargin,
              y: 1240,
              style: SlideFonts.body(50, _faint(_white, 0.85)),
            ),
          ],
        ),
        if (stats.ourGridSquareCount > 0)
          Reveal(
            delay: 2200,
            children: [
              SlideText(
                t.ours(count: stats.ourGridSquareCount, fmtCount: fmtCount(stats.ourGridSquareCount)),
                x: slideMargin,
                y: oursY,
                style: SlideFonts.bold(50, wrappedYellow),
                maxWidth: slideTextWidth,
              ),
            ],
          ),
      ],
    );
  }
}

class _WorldPainter extends CustomPainter {
  final Path? land;

  const _WorldPainter(this.land);

  @override
  void paint(Canvas canvas, Size size) {
    final map = Rect.fromLTRB(0, _Map.top, slideWidth, _Map.bottom);
    final land = this.land;
    if (land != null) {
      canvas.save();
      canvas.clipRect(map);
      canvas.drawPath(land, Paint()..color = _faint(_white, 0.08));
      canvas.drawPath(
        land,
        Paint()
          ..color = _faint(_white, 0.3)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..strokeJoin = StrokeJoin.round,
      );
      canvas.restore();
    }
    final grid = Paint()
      ..color = _faint(_white, 0.1)
      ..strokeWidth = 2;
    for (var lon = 0; lon <= 360; lon += _Map.fieldLon) {
      canvas.drawLine(Offset(lon * _Map.scale, map.top), Offset(lon * _Map.scale, map.bottom), grid);
    }
    for (var lat = 0.0; lat <= _Map.north - _Map.south; lat += _Map.fieldLat) {
      canvas.drawLine(Offset(0, map.top + lat * _Map.scale), Offset(slideWidth, map.top + lat * _Map.scale), grid);
    }
  }

  @override
  bool shouldRepaint(_WorldPainter oldDelegate) => oldDelegate.land != land;
}

class _FieldsPainter extends CustomPainter {
  final List<({String name, double x, double y})> fields;

  const _FieldsPainter(this.fields);

  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()..color = _faint(MapSlide._dot, 0.18);
    for (final field in fields) {
      canvas.drawRect(Rect.fromLTWH(field.x, field.y, _Map.fieldLon * _Map.scale, _Map.fieldLat * _Map.scale), fill);
    }
  }

  @override
  bool shouldRepaint(_FieldsPainter oldDelegate) => oldDelegate.fields != fields;
}

class _DotsPainter extends CustomPainter {
  final List<WrappedPoint> points;

  const _DotsPainter(this.points);

  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()..color = _faint(MapSlide._dot, 0.9);
    for (final point in points) {
      final r = math.min(11.0, 3 + 1.5 * math.sqrt(point.count));
      final center = Offset(_Map.x(point.lon), _Map.y(point.lat));
      canvas.drawCircle(center, r * 1.2, fill);
      canvas.drawCircle(
        center,
        r * 1.2,
        Paint()
          ..color = _faint(MapSlide._dot, 0.15)
          ..style = PaintingStyle.stroke
          ..strokeWidth = r,
      );
    }
  }

  @override
  bool shouldRepaint(_DotsPainter oldDelegate) => oldDelegate.points != points;
}

class _OursPainter extends CustomPainter {
  final List<WrappedPoint> points;

  const _OursPainter(this.points);

  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()..color = wrappedYellow;
    final ring = Paint()
      ..color = MapSlide.colors.last
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;
    for (final point in points) {
      final center = Offset(_Map.x(point.lon), _Map.y(point.lat));
      canvas.drawCircle(center, 10, fill);
      canvas.drawCircle(center, 10, ring);
    }
  }

  @override
  bool shouldRepaint(_OursPainter oldDelegate) => oldDelegate.points != points;
}

// ---------------------------------------------------------------------------
// Distance

class DistanceSlide extends StatelessWidget {
  static const colors = WrappedGradients.distance;
  static const _earthKm = 40075;
  static const _moonKm = 384400;

  final WrappedSlideContext slide;

  const DistanceSlide({super.key, required this.slide});

  /// Some big-but-graspable way to picture all those kilometers.
  String _comparison(int totalKm) {
    final t = slide.t.wrapped.distance;
    final oneDecimal = NumberFormat('#,##0.0');
    if (totalKm >= _moonKm) return t.moon(fmtCount: oneDecimal.format(totalKm / _moonKm));
    if (totalKm >= _earthKm) return t.laps(fmtCount: oneDecimal.format(totalKm / _earthKm));
    return t.partLap(percent: (totalKm / _earthKm * 100).round());
  }

  @override
  Widget build(BuildContext context) {
    final t = slide.t.wrapped.distance;
    final stats = slide.counted;
    final totalKm = stats.distance.totalKm;
    final longest = stats.distance.longest;
    final longestY = bottomBlockBaseline(1330, 50, 90);
    final orbits = math.min(8, (totalKm / _earthKm).ceil());
    return SlideCanvas(
      colors: colors,
      slide: slide,
      children: [
        Reveal(
          children: [SlideText(t.kicker, x: slideMargin, y: 300, style: SlideFonts.body(58, _white))],
        ),
        NumberWithUnit(
          value: (slide.miles ? totalKm / kmPerMile : totalKm).round(),
          unit: slide.miles ? t.miles : t.km,
          y: 480,
          fontSize: 150,
          color: wrappedCyan,
          unitY: 570,
          unitFontSize: 64,
        ),
        for (var i = 0; i < orbits; i++)
          Reveal(
            delay: 800 + i * 180,
            children: [Positioned.fill(child: CustomPaint(painter: _OrbitPainter(i)))],
          ),
        Reveal(
          delay: 500,
          children: [Positioned.fill(child: CustomPaint(painter: const _EarthPainter()))],
        ),
        Reveal(
          delay: 1800,
          children: [
            SlideText(
              _comparison(totalKm),
              x: slideWidth / 2,
              y: 1330,
              style: SlideFonts.bold(58, wrappedYellow),
              align: TextAlign.center,
              maxWidth: slideTextWidth,
            ),
          ],
        ),
        if (longest != null)
          Reveal(
            delay: 2500,
            children: [
              SlideText(t.longest, x: slideMargin, y: longestY, style: SlideFonts.body(50, _white)),
              SlideText.rich(
                [TextSpan(text: longest.call, style: SlideFonts.monoBold(64, _white)), TextSpan(text: ', ${fmtDistance(longest.km, miles: slide.miles)}')],
                x: slideMargin,
                y: longestY + 90,
                style: SlideFonts.bold(64, _white),
                maxWidth: slideTextWidth,
              ),
            ],
          ),
      ],
    );
  }
}

class _OrbitPainter extends CustomPainter {
  final int ring;

  const _OrbitPainter(this.ring);

  @override
  void paint(Canvas canvas, Size size) {
    final oval = Rect.fromCenter(center: const Offset(slideWidth / 2, 960), width: 2 * (200 + ring * 45.0), height: 2 * (70 + ring * 22.0));
    final paint = Paint()
      ..color = _faint(wrappedYellow, 0.9 - ring * 0.09)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5;
    for (final metric in (Path()..addOval(oval)).computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += 32) {
        canvas.drawPath(metric.extractPath(d, math.min(d + 18, metric.length)), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_OrbitPainter oldDelegate) => oldDelegate.ring != ring;
}

class _EarthPainter extends CustomPainter {
  const _EarthPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawCircle(const Offset(slideWidth / 2, 960), 130, Paint()..color = wrappedGreen);
    final land = Paint()..color = wrappedTeal.withValues(alpha: 0.6);
    canvas.drawCircle(const Offset(slideWidth / 2 - 40, 920), 45, land);
    canvas.drawCircle(const Offset(slideWidth / 2 + 55, 1000), 35, land);
  }

  @override
  bool shouldRepaint(_EarthPainter oldDelegate) => false;
}
