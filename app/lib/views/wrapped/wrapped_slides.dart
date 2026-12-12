// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Wrapped slides about the operator's own year: the opener, the totals,
// bands and modes, the clock, and calls' last letters.

import 'dart:math' as math;

import 'package:halo_core/halo_core.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import 'wrapped_assets.dart';
import 'wrapped_canvas.dart';
import 'wrapped_palette.dart';

const _white = wrappedWhite;
const _wide = slideTextWidth;

Color _faint(Color color, double opacity) => color.withValues(alpha: opacity);

// ---------------------------------------------------------------------------
// Intro

/// `from` is the side each wave sweeps in from, and the way it keeps
/// drifting; `seconds` is how long it takes to drift one full wavelength.
const _waves = [
  (color: wrappedYellow, cycles: 3, amplitude: 90.0, y: 1250.0, from: -1, seconds: 9),
  (color: wrappedGreen, cycles: 5, amplitude: 60.0, y: 1310.0, from: 1, seconds: 5),
  (color: wrappedRed, cycles: 8, amplitude: 40.0, y: 1370.0, from: -1, seconds: 6),
];

class IntroSlide extends StatelessWidget {
  static const colors = WrappedGradients.intro;

  final WrappedSlideContext slide;

  /// Says to scroll rather than swipe, where there is no touch.
  final bool scrolls;

  const IntroSlide({super.key, required this.slide, this.scrolls = false});

  String _bottomLine() {
    final t = slide.t.wrapped.intro;
    final stats = slide.stats;
    if (slide.failed) return t.error;
    if (stats == null) return t.counting(percent: (slide.progress * 100).round());
    if (!stats.eligible) return t.notEnough(count: fmtCount(wrappedMinQsos), year: slide.year);
    return scrolls ? t.swipeDesktop : t.swipe;
  }

  @override
  Widget build(BuildContext context) {
    final t = slide.t.wrapped.intro;
    final yearStyle = SlideFonts.title(300, wrappedYellow);
    final yearWidth = measureText('${slide.year}', yearStyle);
    final left = (slideWidth - yearWidth) / 2;
    // "Swipe up" sits midway between the lowest wave's trough and the footer.
    // Waves only drift sideways, so their lowest point never changes.
    final wavesBottom = _waves.map((wave) => wave.y + wave.amplitude).reduce(math.max) + 5;
    const lineSize = 50.0;
    return SlideCanvas(
      colors: colors,
      slide: slide,
      children: [
        Reveal(
          children: [
            SlideText(t.kicker, x: left, y: 515, style: SlideFonts.body(96, _white)),
            SlideText('${slide.year}', x: left, y: 760, style: yearStyle),
            SlideText(t.onTheAir, x: left + yearWidth, y: 870, style: SlideFonts.body(96, _white), align: TextAlign.right),
          ],
        ),
        // Only the waves follow the clock frame by frame.
        Positioned.fill(
          child: Builder(builder: (context) => CustomPaint(painter: WrappedWavesPainter(SlideTime.of(context)))),
        ),
        Reveal(
          delay: slide.stats == null ? 300 : 1300,
          children: [
            SlideText(
              _bottomLine(),
              x: slideWidth / 2,
              y: (wavesBottom + footerTop) / 2 + lineSize * 0.711 / 2,
              style: SlideFonts.body(lineSize, _faint(_white, 0.8)),
              align: TextAlign.center,
              maxWidth: _wide,
            ),
          ],
        ),
      ],
    );
  }
}

/// Each wave sweeps in from its side, then drifts forever. A drift of
/// exactly one wavelength looks identical to where it started, so the loop
/// never shows a seam. In slide units: a smaller copy outside the deck moves
/// the first wave to [top] and scales the rest by [scale].
class WrappedWavesPainter extends CustomPainter {
  final double now;
  final double? top;
  final double scale;

  const WrappedWavesPainter(this.now, {this.top, this.scale = 1});

  @override
  void paint(Canvas canvas, Size size) {
    for (final (i, wave) in _waves.indexed) {
      final delay = 400 + i * 250;
      final wavelength = slideWidth / wave.cycles;
      double shift;
      if (now.isInfinite) {
        shift = 0;
      } else {
        final entry = 1 - math.pow(1 - ((now - delay) / 1800).clamp(0.0, 1.0), 3);
        // Three slides wide, so it starts two widths out to be fully off screen.
        final offScreen = wave.from * slideWidth * 2;
        final drifted = math.max(0.0, now - delay) / (wave.seconds * 1000) % 1;
        shift = offScreen * (1 - entry) - wave.from * wavelength * drifted;
      }
      final path = Path();
      for (var x = -slideWidth; x <= slideWidth * 2; x += 12) {
        final y = (top ?? _waves.first.y) + (wave.y - _waves.first.y) * scale + math.sin((x / slideWidth) * wave.cycles * 2 * math.pi) * wave.amplitude * scale;
        if (x == -slideWidth) {
          path.moveTo(x + shift, y);
        } else {
          path.lineTo(x + shift, y);
        }
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = wave.color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 10
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }
  }

  @override
  bool shouldRepaint(WrappedWavesPainter oldDelegate) => oldDelegate.now != now;
}

// ---------------------------------------------------------------------------
// Totals

class TotalsSlide extends StatelessWidget {
  static const colors = WrappedGradients.totals;
  static const _minutesInYear = 365 * 24 * 60;

  final WrappedSlideContext slide;

  const TotalsSlide({super.key, required this.slide});

  @override
  Widget build(BuildContext context) {
    final t = slide.t.wrapped.totals;
    final stats = slide.counted;
    final hours = stats.onAirMinutes ~/ 60;
    final everyMinutes = (_minutesInYear / stats.qsoCount).round();
    final everyHours = (everyMinutes / 60).round();
    final every = everyMinutes < 120
        ? t.everyMinutes(count: everyMinutes, fmtCount: fmtCount(everyMinutes))
        : t.everyHours(count: everyHours, fmtCount: fmtCount(everyHours));
    final everyY = bottomBlockBaseline(1340, 58, 80);
    final line = SlideFonts.body(54, _white);
    return SlideCanvas(
      colors: colors,
      slide: slide,
      children: [
        Reveal(
          children: [SlideText(t.kicker, x: slideMargin, y: 460, style: SlideFonts.body(60, _white))],
        ),
        NumberWithUnit(
          centered: true,
          value: stats.qsoCount,
          unit: t.qsos,
          y: 760,
          fontSize: 280,
          color: _white,
          unitY: 920,
          unitFontSize: 80,
          unitColor: wrappedYellow,
        ),
        Reveal(
          delay: 1600,
          children: [
            SlideText(
              t.operations(count: stats.operationCount, fmtCount: fmtCount(stats.operationCount)),
              x: slideMargin,
              y: 1160,
              style: line,
            ),
            SlideText(
              t.days(count: stats.activeDays, fmtCount: fmtCount(stats.activeDays)),
              x: slideMargin,
              y: 1250,
              style: line,
            ),
            // Scattered single contacts add up to little time on the air; under an hour, it says minutes.
            if (hours > 0)
              SlideText(
                t.hours(count: hours, fmtCount: fmtCount(hours)),
                x: slideMargin,
                y: 1340,
                style: line,
              )
            else if (stats.onAirMinutes > 0)
              SlideText(
                t.minutes(count: stats.onAirMinutes, fmtCount: fmtCount(stats.onAirMinutes)),
                x: slideMargin,
                y: 1340,
                style: line,
              ),
          ],
        ),
        Reveal(
          delay: 2400,
          children: [
            SlideText(
              t.every(every: every),
              x: slideMargin,
              y: everyY,
              style: SlideFonts.bold(58, wrappedYellow),
              maxWidth: _wide,
            ),
            SlideText(t.allYear, x: slideMargin, y: everyY + 80, style: SlideFonts.bold(58, wrappedYellow), maxWidth: _wide),
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Bands and modes

class BandsModesSlide extends StatelessWidget {
  static const colors = WrappedGradients.bandsModes;
  static const _heat = wrappedYellow;
  static const _chartTop = 560.0;
  static const _chartHeight = 840.0;
  static const _maxRows = 10;
  static const _maxPitch = 130.0;
  static const _barX = 250.0;
  static const _barRight = 860.0;
  static const _percentRight = slideWidth - slideMargin;

  /// The busiest frequency's marker and label, in the gap under each band's strip.
  static const _noteSize = 26.0;
  static const _marker = 10.0;
  static const _noteGap = 4.0;

  final WrappedSlideContext slide;

  const BandsModesSlide({super.key, required this.slide});

  /// The kHz a band's strip spans: its edges, or for a band without known
  /// edges, the contacts' own spread.
  static (double, double) _span(String band, Map<int, int> frequencies) {
    for (final info in bands) {
      if (info.name == band) return (info.minKHz, info.maxKHz);
    }
    final keys = frequencies.keys;
    return (keys.reduce(math.min) - 1.0, keys.reduce(math.max) + 1.0);
  }

  static String _percent(double fraction) => fraction < 0.005 ? '<1%' : NumberFormat.percentPattern().format(fraction);

  @override
  Widget build(BuildContext context) {
    final t = slide.t.wrapped.bandsModes;
    final stats = slide.counted;
    final topBand = stats.bands.first;
    final family = stats.modeFamilies.first;
    final (modeLine, persona) = switch (family.key) {
      'CW' => (t.cwLine(count: family.count, fmtCount: fmtCount(family.count)), t.cwPersona),
      'Phone' => (t.phoneLine(count: family.count, fmtCount: fmtCount(family.count)), t.phonePersona),
      _ => (t.dataLine(count: family.count, fmtCount: fmtCount(family.count)), t.dataPersona),
    };

    // The busiest bands, up to ten, in dial order.
    int dialOrder(String band) {
      final index = extendedBands.indexOf(band);
      return index < 0 ? extendedBands.length : index;
    }

    final rows = stats.bands.take(_maxRows).toList()..sort((a, b) => dialOrder(a.key).compareTo(dialOrder(b.key)));
    final pitch = math.min(_maxPitch, _chartHeight / rows.length);
    final barHeight = (pitch * 0.45).roundToDouble();
    final labelSize = math.min(46.0, barHeight * 0.9 + 8).roundToDouble();
    final modeY = bottomBlockBaseline(_chartTop + rows.length * pitch, 54, 100);

    return SlideCanvas(
      colors: colors,
      slide: slide,
      children: [
        Reveal(
          children: [
            SlideText(t.kicker, x: slideMargin, y: 300, style: SlideFonts.body(58, _white)),
            SlideText(topBand.key, x: slideMargin, y: 460, style: SlideFonts.title(170, _heat)),
          ],
        ),
        for (final (i, band) in rows.indexed)
          () {
            final barY = _chartTop + i * pitch + 6;
            final baseline = barY + barHeight / 2 + labelSize * 0.36;
            final color = band.key == topBand.key ? _heat : _white;
            final frequencies = stats.bandFrequencies[band.key] ?? const <int, int>{};
            final span = frequencies.isEmpty ? null : _span(band.key, frequencies);
            final busiest = span == null ? null : frequencies.entries.reduce((a, b) => b.value > a.value ? b : a);
            final busiestX = busiest == null || busiest.key < span!.$1 || busiest.key > span.$2
                ? null
                : _barX + (busiest.key - span.$1) / (span.$2 - span.$1) * (_barRight - _barX);
            final label = busiestX == null ? null : t.busiest(freq: fmtFreq(busiest!.key.toDouble()), count: busiest.value, fmtCount: fmtCount(busiest.value));
            final labelStyle = SlideFonts.body(_noteSize, _faint(_white, 0.8));
            final halfLabel = label == null ? 0.0 : measureText(label, labelStyle) / 2;
            final markerY = barY + barHeight + 2;
            return Reveal(
              delay: 500 + i * 120,
              children: [
                SlideText(band.key, x: slideMargin, y: baseline, style: SlideFonts.bold(labelSize, color)),
                Positioned.fill(
                  child: CustomPaint(
                    painter: _BandStripPainter(frequencies: frequencies, span: span, top: barY, height: barHeight, markerX: busiestX, markerY: markerY),
                  ),
                ),
                SlideText(
                  _percent(band.count / stats.qsoCount),
                  x: _percentRight,
                  y: baseline,
                  style: SlideFonts.bold(labelSize, color),
                  align: TextAlign.right,
                ),
                if (label != null)
                  SlideText(
                    label,
                    x: busiestX!.clamp(_barX + halfLabel, _barRight - halfLabel),
                    y: markerY + _marker + _noteGap + _noteSize * 0.75,
                    style: labelStyle,
                    align: TextAlign.center,
                  ),
              ],
            );
          }(),
        Reveal(
          delay: 1800,
          children: [
            SlideText(modeLine, x: slideMargin, y: modeY, style: SlideFonts.body(54, _white), maxWidth: _wide),
            SlideText(persona, x: slideMargin, y: modeY + 100, style: SlideFonts.title(76, wrappedGreen), maxWidth: _wide),
          ],
        ),
      ],
    );
  }
}

/// A band as a strip of the dial, its contacts as vertical strokes across
/// it, one slot per 5 poster units, brighter where busier: a one-line heat map.
class _BandStripPainter extends CustomPainter {
  static const _binWidth = 5.0;

  /// Four steps of brightness.
  static const _levels = [0.3, 0.5, 0.75, 1.0];

  final Map<int, int> frequencies;
  final (double, double)? span;
  final double top;
  final double height;
  final double? markerX;
  final double markerY;

  const _BandStripPainter({
    required this.frequencies,
    required this.span,
    required this.top,
    required this.height,
    required this.markerX,
    required this.markerY,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const left = BandsModesSlide._barX;
    const right = BandsModesSlide._barRight;
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTRB(left, top, right, top + height), const Radius.circular(8)), Paint()..color = _faint(_white, 0.1));
    final span = this.span;
    if (span == null) return;
    final (low, high) = span;
    final bins = ((right - left) / _binWidth).floor();
    final counts = List.filled(bins, 0);
    for (final MapEntry(key: khz, value: count) in frequencies.entries) {
      if (khz < low || khz > high) continue;
      counts[math.min(bins - 1, ((khz - low) / (high - low) * bins).floor())] += count;
    }
    final most = counts.reduce(math.max);
    if (most > 0) {
      final strokes = [for (final _ in _levels) Path()];
      for (final (i, count) in counts.indexed) {
        if (count == 0) continue;
        final level = math.min(_levels.length, (math.sqrt(count / most) * _levels.length).ceil()) - 1;
        final x = left + (i + 0.5) * _binWidth;
        strokes[level]
          ..moveTo(x, top + 6)
          ..lineTo(x, top + height - 6);
      }
      for (final (level, path) in strokes.indexed) {
        canvas.drawPath(
          path,
          Paint()
            ..color = _faint(BandsModesSlide._heat, _levels[level])
            ..style = PaintingStyle.stroke
            ..strokeWidth = _binWidth * 0.7,
        );
      }
    }
    final markerX = this.markerX;
    if (markerX != null) {
      const marker = BandsModesSlide._marker;
      canvas.drawPath(
        Path()
          ..moveTo(markerX, markerY)
          ..lineTo(markerX - marker * 0.7, markerY + marker)
          ..lineTo(markerX + marker * 0.7, markerY + marker)
          ..close(),
        Paint()..color = BandsModesSlide._heat,
      );
    }
  }

  @override
  bool shouldRepaint(_BandStripPainter oldDelegate) => oldDelegate.frequencies != frequencies || oldDelegate.top != top || oldDelegate.height != height;
}

// ---------------------------------------------------------------------------
// Time habits

class TimeHabitsSlide extends StatelessWidget {
  static const colors = WrappedGradients.timeHabits;
  static const _gridX = 150.0;
  static const _gridY = 820.0;
  static const _cell = 36.0;

  final WrappedSlideContext slide;

  const TimeHabitsSlide({super.key, required this.slide});

  @override
  Widget build(BuildContext context) {
    final t = slide.t.wrapped.time;
    final stats = slide.counted;
    final (title, line) = switch (wrappedTimePersona(stats.hourOfWeek)) {
      'nightOwl' => (t.nightOwl, t.nightOwlLine),
      'earlyBird' => (t.earlyBird, t.earlyBirdLine),
      'lunchBreak' => (t.lunchBreak, t.lunchBreakLine),
      'weekendWarrior' => (t.weekendWarrior, t.weekendWarriorLine),
      _ => (t.anytime, t.anytimeLine),
    };
    // Narrow weekday names in the app's language, Sunday first like the grid.
    final weekdays = [for (var i = 0; i < 7; i++) DateFormat('EEEEE', slide.locale).format(DateTime.utc(2026, 1, 4 + i))];
    final recordsY = bottomBlockBaseline(_gridY + 7 * _cell + 36, 50, 90);
    final small = SlideFonts.body(28, _faint(_white, 0.7));
    final bestHourAt = stats.bestHour.startAtMillis;
    final busiest = stats.busiestDay;
    final records = SlideFonts.body(50, _white);
    return SlideCanvas(
      colors: colors,
      slide: slide,
      children: [
        Reveal(
          children: [
            SlideText(t.kicker, x: slideMargin, y: 330, style: SlideFonts.body(58, _white)),
            SlideText(title, x: slideMargin, y: 470, style: SlideFonts.title(110, wrappedYellow), maxWidth: _wide),
            SlideText(line, x: slideMargin, y: 560, style: SlideFonts.body(48, _faint(_white, 0.85)), maxWidth: _wide),
          ],
        ),
        Reveal(
          delay: 600,
          children: [
            for (final (weekday, name) in weekdays.indexed)
              SlideText(name, x: _gridX - 30, y: _gridY + weekday * _cell + 27, style: small, align: TextAlign.right),
            Positioned.fill(child: CustomPaint(painter: _HourGridPainter(stats.hourOfWeek))),
            for (final hour in const [0, 6, 12, 18])
              SlideText('${hour.toString().padLeft(2, '0')}:00', x: _gridX + hour * _cell, y: _gridY + 7 * _cell + 36, style: small),
          ],
        ),
        Reveal(
          delay: 1600,
          children: [
            if (bestHourAt != null)
              () {
                // UTC, like the time beside it; a short month keeps the line within the slide.
                final at = DateTime.fromMillisecondsSinceEpoch(bestHourAt, isUtc: true);
                return SlideText(
                  t.bestHour(
                    count: stats.bestHour.count,
                    fmtCount: fmtCount(stats.bestHour.count),
                    date: DateFormat.MMMd(slide.locale).format(at),
                    time: '${DateFormat('HH:mm').format(at)}z',
                  ),
                  x: slideMargin,
                  y: recordsY,
                  style: records,
                  maxWidth: _wide,
                );
              }(),
            if (busiest != null)
              SlideText(
                t.busiestDay(
                  date: DateFormat.MMMMd(slide.locale).format(DateTime.parse('${busiest.key}T12:00:00Z')),
                  count: busiest.count,
                  fmtCount: fmtCount(busiest.count),
                ),
                x: slideMargin,
                y: recordsY + 90,
                style: records,
                maxWidth: _wide,
              ),
          ],
        ),
      ],
    );
  }
}

class _HourGridPainter extends CustomPainter {
  final List<List<int>> hourOfWeek;

  const _HourGridPainter(this.hourOfWeek);

  @override
  void paint(Canvas canvas, Size size) {
    const cell = TimeHabitsSlide._cell;
    final most = hourOfWeek.expand((hours) => hours).fold(0, math.max);
    for (final (weekday, hours) in hourOfWeek.indexed) {
      for (final (hour, count) in hours.indexed) {
        final color = count > 0 ? _faint(wrappedYellow, 0.2 + 0.8 * math.sqrt(count / most)) : _faint(_white, 0.08);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(TimeHabitsSlide._gridX + hour * cell, TimeHabitsSlide._gridY + weekday * cell, cell - 4, cell - 4),
            const Radius.circular(6),
          ),
          Paint()..color = color,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_HourGridPainter oldDelegate) => oldDelegate.hourOfWeek != hourOfWeek;
}

// ---------------------------------------------------------------------------
// Endings

class EndingsSlide extends StatelessWidget {
  static const colors = WrappedGradients.endings;
  static const _letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  static const _tileWidth = 132.0;
  static const _tileHeight = 150.0;
  static const _tileGap = 18.0;
  static const _columns = 6;
  static const _tilesTop = 540.0;

  /// Naming every missing letter only reads well while there are a few.
  static const _missingNamed = 8;

  final WrappedSlideContext slide;

  const EndingsSlide({super.key, required this.slide});

  @override
  Widget build(BuildContext context) {
    final t = slide.t.wrapped.endings;
    final endings = slide.counted.endings;
    final letters = _letters.split('');
    final missing = [
      for (final letter in letters)
        if (!endings.containsKey(letter)) letter,
    ];
    final count = endings.length;
    final rows = (letters.length / _columns).ceil();
    final verdictY = bottomBlockBaseline(_tilesTop + rows * (_tileHeight + _tileGap) - _tileGap, 54, missing.isEmpty ? 0 : 80);
    final numberStyle = SlideFonts.title(150, wrappedYellow);
    return SlideCanvas(
      colors: colors,
      slide: slide,
      children: [
        Reveal(
          children: [
            SlideText(missing.isEmpty ? t.kickerAll : t.kicker, x: slideMargin, y: 280, style: SlideFonts.body(58, _white), maxWidth: _wide),
            if (missing.isEmpty)
              SlideText(t.aToZ, x: slideMargin, y: 440, style: numberStyle, maxWidth: _wide)
            else ...[
              SlideText('$count', x: slideMargin, y: 440, style: numberStyle),
              SlideText(
                t.ofLetters(total: letters.length),
                x: slideMargin + measureText('$count', numberStyle) + 20,
                y: 440,
                style: SlideFonts.bold(64, _white),
              ),
            ],
          ],
        ),
        for (var row = 0; row < rows; row++)
          () {
            final inRow = letters.skip(row * _columns).take(_columns).toList();
            // A short last row is centered under the others.
            final left = (slideWidth - inRow.length * _tileWidth - (inRow.length - 1) * _tileGap) / 2;
            return Reveal(
              delay: 500 + row * 150,
              children: [
                for (final (i, letter) in inRow.indexed)
                  _tile(letter, endings[letter], left + i * (_tileWidth + _tileGap), _tilesTop + row * (_tileHeight + _tileGap)),
              ],
            );
          }(),
        Reveal(
          delay: 1600,
          children: [
            SlideText(
              missing.isEmpty
                  ? t.all
                  : (missing.length <= _missingNamed ? t.missing(letters: missing.join(', ')) : t.missingCount(fmtCount: fmtCount(missing.length))),
              x: slideMargin,
              y: verdictY,
              style: SlideFonts.bold(54, wrappedYellow),
              maxWidth: _wide,
            ),
            if (missing.isNotEmpty) SlideText(t.nextYear, x: slideMargin, y: verdictY + 80, style: SlideFonts.body(46, _faint(_white, 0.85)), maxWidth: _wide),
          ],
        ),
      ],
    );
  }

  /// A letter, lit with the call worked most that ends in it, or left dim.
  Widget _tile(String letter, String? call, double x, double y) => Positioned(
    left: x,
    top: y,
    width: _tileWidth,
    height: _tileHeight,
    child: CustomPaint(
      painter: _TilePainter(lit: call != null),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          SlideText(letter, x: _tileWidth / 2, y: 86, style: SlideFonts.title(76, _faint(_white, call != null ? 1 : 0.3)), align: TextAlign.center),
          if (call != null)
            SlideText(call, x: _tileWidth / 2, y: 128, style: SlideFonts.monoBold(26, wrappedYellow), align: TextAlign.center, maxWidth: _tileWidth - 12),
        ],
      ),
    ),
  );
}

class _TilePainter extends CustomPainter {
  final bool lit;

  const _TilePainter({required this.lit});

  @override
  void paint(Canvas canvas, Size size) {
    final tile = RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(18));
    final edge = Paint()
      ..color = _faint(_white, lit ? 0.5 : 0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    if (lit) {
      canvas.drawRRect(tile, Paint()..color = _faint(_white, 0.16));
      canvas.drawRRect(tile, edge);
      return;
    }
    for (final metric in (Path()..addRRect(tile)).computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += 18) {
        canvas.drawPath(metric.extractPath(d, math.min(d + 10, metric.length)), edge);
      }
    }
  }

  @override
  bool shouldRepaint(_TilePainter oldDelegate) => oldDelegate.lit != lit;
}
