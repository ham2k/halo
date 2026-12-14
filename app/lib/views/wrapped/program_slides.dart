// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The activations and hunting slides, which share a shape: the main
// program's references as a big centered number, a picture, the other
// programs, and the favorite reference.

import 'dart:math' as math;

import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'wrapped_assets.dart';
import 'wrapped_canvas.dart';
import 'wrapped_palette.dart';

/// Each activity program's short name and icon, as its extension has them.
const _programs = <String, ({String name, String icon})>{
  'pota': (name: 'POTA', icon: 'pine-tree'),
  'sota': (name: 'SOTA', icon: 'image-filter-hdr'),
  'wwff': (name: 'WWFF', icon: 'flower'),
  'gma': (name: 'GMA', icon: 'summit'),
  'wwbota': (name: 'WWBOTA', icon: 'nuke'),
  'blha': (name: 'BLHA', icon: 'lighthouse'),
  'ela': (name: 'ELA', icon: 'lighthouse'),
  'bca': (name: 'BCA', icon: 'castle'),
  'eca': (name: 'ECA', icon: 'castle'),
  'wca': (name: 'WCA', icon: 'castle'),
  'llota': (name: 'LLOTA', icon: 'waves'),
  'siota': (name: 'SiOTA', icon: 'silo'),
  'tota': (name: 'TOTA', icon: 'tower-fire'),
  'mota': (name: 'MOTA', icon: 'wind-turbine'),
  'zlota': (name: 'ZLOTA', icon: 'fa-kiwi-bird'),
  'pga': (name: 'PGA', icon: 'map-outline'),
};

String programName(String program) => _programs[program]?.name ?? program.toUpperCase();

/// What [program]'s references are in plain words, for lines like "12 parks".
String programUnit(Translations t, String program, int count) {
  final units = t.wrapped.programs;
  return switch (program) {
    'pota' => units.pota(count: count),
    'sota' => units.sota(count: count),
    'wwff' => units.wwff(count: count),
    'gma' => units.gma(count: count),
    'wwbota' => units.wwbota(count: count),
    'blha' => units.blha(count: count),
    'ela' => units.ela(count: count),
    'bca' => units.bca(count: count),
    'eca' => units.eca(count: count),
    'wca' => units.wca(count: count),
    'llota' => units.llota(count: count),
    'siota' => units.siota(count: count),
    'tota' => units.tota(count: count),
    'mota' => units.mota(count: count),
    'zlota' => units.zlota(count: count),
    'pga' => units.pga(count: count),
    _ => units.generic(count: count),
  };
}

/// A Park–Miller sequence, so a slide scatters its pictures the same way
/// every time it is drawn, on screen and in the shared image alike.
double Function() _seeded(int seed) {
  var state = seed;
  return () {
    state = (state * 16807) % 2147483647;
    return (state - 1) / 2147483646;
  };
}

/// A big number and its unit on one line, "16 parks", centered together and
/// shrunk to fit when a long unit won't. The layout follows the final value,
/// so nothing shifts while it counts.
class _NumberAndUnit extends StatelessWidget {
  final int value;
  final String unit;
  final double y;
  final Color color;

  const _NumberAndUnit({required this.value, required this.unit, required this.y, required this.color});

  @override
  Widget build(BuildContext context) {
    const fontSize = 220.0;
    const unitFontSize = 144.0;
    const gap = unitFontSize * 0.35;
    final numberWidth = measureText(fmtCount(value), SlideFonts.title(fontSize, color));
    final unitWidth = measureText(unit, SlideFonts.bold(unitFontSize, wrappedWhite));
    final full = numberWidth + gap + unitWidth;
    final scale = math.min(1.0, (slideWidth - 2 * slideMargin) / full);
    final left = (slideWidth - full * scale) / 2;
    final numberRight = left + numberWidth * scale;
    return SlideLayer(
      children: [
        SlideText(fmtCount(countUp(context, value)), x: numberRight, y: y, style: SlideFonts.title(fontSize * scale, color), align: TextAlign.right),
        Reveal(
          delay: 200,
          children: [SlideText(unit, x: numberRight + gap * scale, y: y, style: SlideFonts.bold(unitFontSize * scale, wrappedWhite))],
        ),
      ],
    );
  }
}

class _ProgramSlide extends StatelessWidget {
  final WrappedSlideContext slide;
  final List<WrappedRefSummary> summaries;
  final List<Color> colors;
  final Color accent;
  final String kicker;
  final String countLine;
  final Widget picture;
  final String favoriteTitle;
  final String Function(int count) favoriteCount;

  const _ProgramSlide({
    required this.slide,
    required this.summaries,
    required this.colors,
    required this.accent,
    required this.kicker,
    required this.countLine,
    required this.picture,
    required this.favoriteTitle,
    required this.favoriteCount,
  });

  @override
  Widget build(BuildContext context) {
    final t = slide.t;
    final main = summaries.first;
    final others = summaries.skip(1).take(3).toList();
    final favorite = summaries.reduce((a, b) => b.topRefCount > a.topRefCount ? b : a);
    // Below the last of the other programs, or the picture's band when there are none.
    final favoriteY = bottomBlockBaseline(others.isNotEmpty ? 1290 + (others.length - 1) * 80 : 1220, 50, 85);
    final white = wrappedWhite;
    return SlideCanvas(
      colors: colors,
      slide: slide,
      children: [
        Reveal(
          children: [
            SlideText(kicker, x: slideWidth / 2, y: 300, style: SlideFonts.body(58, white), align: TextAlign.center, maxWidth: slideWidth - 2 * slideMargin),
          ],
        ),
        _NumberAndUnit(value: main.refCount, unit: programUnit(t, main.program, main.refCount), y: 560, color: accent),
        Reveal(
          delay: 600,
          children: [
            SlideText(
              countLine,
              x: slideWidth / 2,
              y: 670,
              style: SlideFonts.body(50, white.withValues(alpha: 0.85)),
              align: TextAlign.center,
              maxWidth: slideWidth - 2 * slideMargin,
            ),
          ],
        ),
        picture,
        for (final (i, other) in others.indexed)
          Reveal(
            delay: 1800 + i * 150,
            children: [
              SlideText(fmtCount(other.refCount), x: slideMargin, y: 1290 + i * 80, style: SlideFonts.title(64, accent)),
              SlideText(
                t.wrapped.programRefs(program: programName(other.program), unit: programUnit(t, other.program, other.refCount)),
                x: slideMargin + measureText(fmtCount(other.refCount), SlideFonts.title(64, accent)) + 18,
                y: 1290 + i * 80,
                style: SlideFonts.bold(54, white),
              ),
            ],
          ),
        // Once is no favorite.
        if (favorite.topRefCount > 1)
          Reveal(
            delay: 2400,
            children: [
              SlideText(favoriteTitle, x: slideMargin, y: favoriteY, style: SlideFonts.body(50, white)),
              SlideText.rich(
                [TextSpan(text: favorite.topRef, style: SlideFonts.monoBold(64, wrappedYellow)), TextSpan(text: '  ${favoriteCount(favorite.topRefCount)}')],
                x: slideMargin,
                y: favoriteY + 85,
                style: SlideFonts.bold(64, white),
                maxWidth: slideWidth - 2 * slideMargin,
              ),
            ],
          ),
      ],
    );
  }
}

/// Only complete activations count, as each program scores them.
class ActivationsSlide extends StatelessWidget {
  static const colors = WrappedGradients.activations;

  final WrappedSlideContext slide;

  const ActivationsSlide({super.key, required this.slide});

  @override
  Widget build(BuildContext context) {
    final t = slide.t.wrapped.activations;
    final summaries = slide.counted.activations;
    final main = summaries.first;
    return _ProgramSlide(
      slide: slide,
      summaries: summaries,
      colors: colors,
      accent: wrappedMint,
      kicker: t.kicker,
      countLine: t.countLine(count: main.count, fmtCount: fmtCount(main.count), program: programName(main.program)),
      picture: _Places(summaries: summaries),
      favoriteTitle: t.favorite,
      favoriteCount: (count) => t.favoriteCount(count: count, fmtCount: fmtCount(count)),
    );
  }
}

/// One icon per place activated, each in its program's icon, scattered in
/// rows that fill out as the count above them grows.
class _Places extends StatelessWidget {
  static const _inks = [wrappedMint, wrappedYellow, wrappedWhite, wrappedSeafoam, wrappedApricot];

  /// The picture's band, between the line under the number and the other programs.
  static const _top = 760.0;
  static const _bottom = 1220.0;
  static const _rowGap = 105.0;
  static const _maxBatches = 20;

  final List<WrappedRefSummary> summaries;

  const _Places({required this.summaries});

  @override
  Widget build(BuildContext context) {
    final places = [
      for (final (i, summary) in summaries.indexed)
        for (var n = 0; n < summary.refCount; n++) (program: summary.program, color: _inks[i % _inks.length]),
    ].take(60).toList();
    final rows = places.length <= 8 ? 1 : (places.length <= 20 ? 2 : (places.length <= 40 ? 3 : 4));
    final size = places.length <= 8 ? 120.0 : (places.length <= 20 ? 100.0 : 80.0);
    final firstTop = _top + (_bottom - _top - ((rows - 1) * _rowGap + size)) / 2;

    final random = _seeded(11);
    // Shuffled, so each program's places mix with the others' instead of bunching up.
    for (var i = places.length - 1; i > 0; i--) {
      final j = (random() * (i + 1)).floor();
      final swap = places[i];
      places[i] = places[j];
      places[j] = swap;
    }

    // Laid out row by row, but revealed in the shuffled order, so they pop
    // up all over and keep pace with the count above them.
    final icons = <({int index, Color color, String program, double x, double y, double size, double angle})>[];
    for (var row = 0; row < rows; row++) {
      final inRow = [for (var index = row; index < places.length; index += rows) index];
      final spacing = (slideWidth - 2 * slideMargin) / inRow.length;
      for (final (i, index) in inRow.indexed) {
        icons.add((
          index: index,
          color: places[index].color,
          program: places[index].program,
          x: slideMargin + spacing * (i + 0.5) + (random() - 0.5) * spacing * 0.6 + (row.isOdd ? spacing / 4 : 0),
          y: firstTop + size / 2 + row * _rowGap + (random() - 0.5) * _rowGap * 0.5,
          size: size * (0.8 + random() * 0.4),
          angle: (random() - 0.5) * 24 * math.pi / 180,
        ));
      }
    }

    final batches = math.min(icons.length, _maxBatches);
    return SlideLayer(
      children: [
        for (var batch = 0; batch < batches; batch++)
          Reveal(
            delay: countReachedAt((batch + 1) / batches).round(),
            children: [
              for (final icon in icons)
                if ((icon.index * batches) ~/ icons.length == batch)
                  Positioned(
                    left: icon.x - icon.size / 2,
                    top: icon.y - icon.size / 2,
                    width: icon.size,
                    height: icon.size,
                    child: Transform.rotate(
                      angle: icon.angle,
                      child: Icon(resolveIconName(_programs[icon.program]?.icon ?? 'map-outline'), size: icon.size, color: icon.color),
                    ),
                  ),
            ],
          ),
      ],
    );
  }
}

class HuntingSlide extends StatelessWidget {
  static const colors = WrappedGradients.hunting;

  final WrappedSlideContext slide;

  const HuntingSlide({super.key, required this.slide});

  @override
  Widget build(BuildContext context) {
    final t = slide.t.wrapped.hunting;
    final summaries = slide.counted.hunted;
    final main = summaries.first;
    final stamps = [
      for (final summary in summaries)
        for (final ref in summary.topRefs) (program: summary.program, key: ref.key, count: ref.count),
    ]..sort((a, b) => b.count.compareTo(a.count));
    return _ProgramSlide(
      slide: slide,
      summaries: summaries,
      colors: colors,
      accent: wrappedApricot,
      kicker: t.kicker,
      countLine: t.countLine(count: main.count, fmtCount: fmtCount(main.count), program: programName(main.program)),
      picture: _Stamps(stamps: stamps.take(9).toList()),
      favoriteTitle: t.favorite,
      favoriteCount: (count) => t.favoriteCount(count: count, fmtCount: fmtCount(count)),
    );
  }
}

/// The references hunted most, as stamps collected on a passport page, a
/// little askew: up to nine, clear of the line above them and the other
/// programs below.
class _Stamps extends StatelessWidget {
  static const _inks = [wrappedYellow, wrappedWhite, wrappedCream, wrappedSeafoam];
  static const _width = 250.0;
  static const _height = 118.0;
  static const _columns = 3;
  static const _pitchX = 295.0;
  static const _pitchY = 130.0;
  static const _centerY = 965.0;

  final List<({String program, String key, int count})> stamps;

  const _Stamps({required this.stamps});

  @override
  Widget build(BuildContext context) {
    final random = _seeded(5);
    final rows = (stamps.length / _columns).ceil();
    return SlideLayer(
      children: [
        for (final (i, stamp) in stamps.indexed)
          () {
            final row = i ~/ _columns;
            final inRow = math.min(_columns, stamps.length - row * _columns);
            final x = slideWidth / 2 + (i % _columns - (inRow - 1) / 2) * _pitchX + (random() - 0.5) * 24;
            final y = _centerY + (row - (rows - 1) / 2) * _pitchY + (random() - 0.5) * 20;
            final angle = (random() - 0.5) * 14 * math.pi / 180;
            final ink = _inks[i % _inks.length];
            return Reveal(
              delay: 900 + i * 120,
              children: [
                Positioned(
                  left: x - _width / 2,
                  top: y - _height / 2,
                  width: _width,
                  height: _height,
                  child: Transform.rotate(
                    angle: angle,
                    child: CustomPaint(
                      painter: _StampPainter(ink),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          SlideText(programName(stamp.program), x: _width / 2, y: _height / 2 - 12, style: SlideFonts.bold(24, ink), align: TextAlign.center),
                          SlideText(
                            stamp.key,
                            x: _width / 2,
                            y: _height / 2 + 30,
                            style: SlideFonts.monoBold(36, ink),
                            align: TextAlign.center,
                            maxWidth: _width - 30,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          }(),
      ],
    );
  }
}

class _StampPainter extends CustomPainter {
  final Color ink;

  const _StampPainter(this.ink);

  @override
  void paint(Canvas canvas, Size size) {
    final outer = RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(14));
    canvas.drawRRect(outer, Paint()..color = ink.withValues(alpha: 0.08));
    canvas.drawRRect(
      outer,
      Paint()
        ..color = ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5,
    );
    final inner = Path()..addRRect(RRect.fromRectAndRadius((Offset.zero & size).deflate(10), const Radius.circular(8)));
    final dashes = Paint()
      ..color = ink.withValues(alpha: 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    for (final metric in inner.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += 14) {
        canvas.drawPath(metric.extractPath(d, math.min(d + 8, metric.length)), dashes);
      }
    }
  }

  @override
  bool shouldRepaint(_StampPainter oldDelegate) => oldDelegate.ink != ink;
}
