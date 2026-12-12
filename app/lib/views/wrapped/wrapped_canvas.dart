// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What every Wrapped slide is drawn on: a 1080×1920 poster, the shape of a
// phone story, so that what is on screen is exactly the image that gets
// shared. Its parts are placed in the poster's own units and the whole is
// scaled to fit; nothing inside reads the app's font scale.
//
// A slide animates on its own clock ([SlideTime]): fades and counts start
// when it comes on show. The shared image is the same slide with its clock
// settled, everything at its end.

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:halo_core/halo_core.dart' show NumberFormatting;
import 'package:intl/intl.dart' show NumberFormat;
import 'package:material_ui/material_ui.dart';

import 'wrapped_assets.dart';
import 'wrapped_palette.dart';

const slideWidth = 1080.0;
const slideHeight = 1920.0;
const slideSize = Size(slideWidth, slideHeight);

/// The left margin most lines start at.
const slideMargin = 90.0;

/// How wide a line between the margins can run.
const slideTextWidth = slideWidth - 2 * slideMargin;

/// The faces slides are set in. Roboto's files are variable fonts, so a
/// weight is asked of the `wght` axis as well as named.
abstract final class SlideFonts {
  static TextStyle title(double size, Color color) => _face('RobotoSlab', size, 900, color);
  static TextStyle body(double size, Color color) => _face('Roboto', size, 400, color);
  static TextStyle bold(double size, Color color) => _face('Roboto', size, 900, color);
  static TextStyle mono(double size, Color color) => _face('RobotoMono', size, 400, color);
  static TextStyle monoBold(double size, Color color) => _face('RobotoMono', size, 700, color);

  static TextStyle _face(String family, double size, int weight, Color color) => TextStyle(
    fontFamily: family,
    fontSize: size,
    fontWeight: FontWeight.values[(weight ~/ 100) - 1],
    fontVariations: [FontVariation('wght', weight.toDouble())],
    color: color,
    height: 1,
    // A shared image has no locale-dependent decorations to inherit.
    decoration: TextDecoration.none,
    leadingDistribution: TextLeadingDistribution.even,
  );
}

/// Roboto's capitals reach this far above the baseline, in ems.
const _capHeight = 0.71;

/// The logo sits left of the slide's center line, and the call and year right of it.
const footerTop = 1700.0;
const _footerHeight = 150.0;
const _footerGap = 28.0;

/// Where the first baseline of a slide's bottom block of text goes, so the
/// block sits midway between the baseline of what is above it and the
/// footer. [fontSize] is the first line's, and [span] how far the last
/// baseline is below the first.
double bottomBlockBaseline(double above, double fontSize, [double span = 0]) => (above + footerTop - span + fontSize * _capHeight) / 2;

/// A whole number in the device's own conventions ([NumberFormatting], as
/// `formatNumber` writes them), from one formatter kept per locale: a
/// count-up formats one every frame.
String fmtCount(num n) {
  final locale = NumberFormatting.instance.formattingLocale;
  if (locale != _countsLocale) {
    _counts = NumberFormat.decimalPattern(locale);
    _countsLocale = locale;
  }
  return _counts!.format(n.round());
}

NumberFormat? _counts;
String? _countsLocale;

/// How far a slide's clock has run, in milliseconds since it came on show.
/// [settled] is past every animation's end: the shared image, and a slide
/// drawn where nothing animates.
class SlideTime extends InheritedNotifier<ValueNotifier<double>> {
  static const settled = double.infinity;

  const SlideTime({super.key, required ValueNotifier<double> clock, required super.child}) : super(notifier: clock);

  static double of(BuildContext context) => context.dependOnInheritedWidgetOfExactType<SlideTime>()?.notifier?.value ?? settled;
}

/// How far, from 0 to 1, an animation of [duration] that starts [delay]
/// into the slide's clock has run at [now].
double _progress(double now, int delay, int duration) => ((now - delay) / duration).clamp(0.0, 1.0);

double _easeOutCubic(double t) => 1 - math.pow(1 - t, 3).toDouble();

/// A group of a slide's parts, each placed in poster units.
class SlideLayer extends StatelessWidget {
  final List<Widget> children;

  const SlideLayer({super.key, required this.children});

  @override
  Widget build(BuildContext context) => Positioned.fill(
    child: Stack(clipBehavior: Clip.none, children: children),
  );
}

/// Fades [children] in [delay] ms after the slide comes on show. Only
/// fades: they are laid out from the start, so nothing shifts as they appear.
class Reveal extends StatelessWidget {
  final int delay;
  final List<Widget> children;

  const Reveal({super.key, this.delay = 0, required this.children});

  @override
  Widget build(BuildContext context) {
    final opacity = _easeOutCubic(_progress(SlideTime.of(context), delay, 700));
    return Positioned.fill(
      child: Opacity(
        opacity: opacity,
        child: Stack(clipBehavior: Clip.none, children: children),
      ),
    );
  }
}

/// [value] counted up from 0 once the slide comes on show, ending on the
/// exact number.
int countUp(BuildContext context, int value, {int delay = 300, int duration = 1400}) =>
    (value * _easeOutCubic(_progress(SlideTime.of(context), delay, duration))).round();

/// When a count-up of [duration] after [delay] reaches [fraction] of its value.
double countReachedAt(double fraction, {int delay = 300, int duration = 1400}) => delay + (1 - math.pow(1 - fraction, 1 / 3).toDouble()) * duration;

/// A line of text whose baseline is at [y]. [x] is where it starts, ends or
/// is centered, as [align] says, in a poster-wide stack. [maxWidth] shrinks a long line (a long
/// translation) until it fits.
class SlideText extends StatelessWidget {
  final String text;
  final double x;
  final double y;
  final TextStyle style;
  final TextAlign align;
  final double? maxWidth;
  final List<InlineSpan>? spans;

  const SlideText(this.text, {super.key, required this.x, required this.y, required this.style, this.align = TextAlign.left, this.maxWidth}) : spans = null;

  /// Several runs in one line, each in its own style over [style].
  const SlideText.rich(this.spans, {super.key, required this.x, required this.y, required this.style, this.align = TextAlign.left, this.maxWidth}) : text = '';

  @override
  Widget build(BuildContext context) {
    final span = TextSpan(text: spans == null ? text : null, children: spans, style: style);
    // A scaler rather than a smaller style, so runs with sizes of their own
    // shrink with the rest.
    var scaler = TextScaler.noScaling;
    if (maxWidth != null) {
      final painter = TextPainter(text: span, textDirection: TextDirection.ltr, textScaler: TextScaler.noScaling)..layout();
      if (painter.width > maxWidth!) scaler = TextScaler.linear(maxWidth! / painter.width);
      painter.dispose();
    }
    final line = Text.rich(span, textScaler: scaler, maxLines: 1, softWrap: false, textAlign: align);
    const wide = slideWidth * 3;
    return switch (align) {
      TextAlign.right || TextAlign.end => Positioned(
        right: slideWidth - x,
        top: 0,
        child: Baseline(baseline: y, baselineType: TextBaseline.alphabetic, child: line),
      ),
      TextAlign.center => Positioned(
        left: x - wide / 2,
        top: 0,
        child: Baseline(
          baseline: y,
          baselineType: TextBaseline.alphabetic,
          child: SizedBox(width: wide, child: line),
        ),
      ),
      _ => Positioned(
        left: x,
        top: 0,
        child: Baseline(baseline: y, baselineType: TextBaseline.alphabetic, child: line),
      ),
    };
  }
}

/// A paragraph wrapped between the margins, centered, its first baseline
/// at [y].
class SlideParagraph extends StatelessWidget {
  final String text;
  final double y;
  final TextStyle style;
  final double lineHeight;

  const SlideParagraph(this.text, {super.key, required this.y, required this.style, this.lineHeight = 1.3});

  /// How far below [y] the last line's baseline falls.
  static double span(String text, TextStyle style, {double lineHeight = 1.3}) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: style.copyWith(height: lineHeight),
      ),
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
      textScaler: TextScaler.noScaling,
    )..layout(maxWidth: slideWidth - 2 * slideMargin);
    final lines = painter.computeLineMetrics().length;
    painter.dispose();
    return (lines - 1) * style.fontSize! * lineHeight;
  }

  @override
  Widget build(BuildContext context) => Positioned(
    left: slideMargin,
    right: slideMargin,
    top: 0,
    child: Baseline(
      baseline: y,
      baselineType: TextBaseline.alphabetic,
      child: Text(
        text,
        textAlign: TextAlign.center,
        textScaler: TextScaler.noScaling,
        style: style.copyWith(height: lineHeight),
      ),
    ),
  );
}

/// A big number with its unit on the line below, ending where the number
/// does. It counts up once the slide is on show; the layout follows the
/// final value, so nothing shifts while it counts. A unit wider than its
/// number starts where the number does, or is centered under a centered one.
class NumberWithUnit extends StatelessWidget {
  final int value;
  final String unit;
  final double y;
  final double unitY;
  final double fontSize;
  final double unitFontSize;
  final Color color;
  final Color unitColor;
  final bool centered;
  final int countDelay;
  final int unitDelay;

  const NumberWithUnit({
    super.key,
    required this.value,
    required this.unit,
    required this.y,
    required this.unitY,
    required this.fontSize,
    required this.unitFontSize,
    required this.color,
    this.unitColor = wrappedWhite,
    this.centered = false,
    this.countDelay = 300,
    this.unitDelay = 200,
  });

  @override
  Widget build(BuildContext context) {
    final numberStyle = SlideFonts.title(fontSize, color);
    final unitStyle = SlideFonts.bold(unitFontSize, unitColor);
    final width = measureText(fmtCount(value), numberStyle);
    final unitWidth = measureText(unit, unitStyle);
    final left = centered ? (slideWidth - width) / 2 : slideMargin;
    final right = left + width;
    final unitFits = unitWidth <= width;
    return SlideLayer(
      children: [
        SlideText(
          fmtCount(countUp(context, value, delay: countDelay)),
          x: right,
          y: y,
          style: numberStyle,
          align: TextAlign.right,
        ),
        Reveal(
          delay: unitDelay,
          children: [
            if (unitFits)
              SlideText(unit, x: right, y: unitY, style: unitStyle, align: TextAlign.right)
            else if (centered)
              SlideText(unit, x: slideWidth / 2, y: unitY, style: unitStyle, align: TextAlign.center, maxWidth: slideWidth - 2 * slideMargin)
            else
              SlideText(unit, x: left, y: unitY, style: unitStyle, maxWidth: slideWidth - 2 * slideMargin),
          ],
        ),
      ],
    );
  }
}

/// [child] with its alphabetic baseline at [y], starting at [x].
class SlideBaseline extends StatelessWidget {
  final double x;
  final double y;
  final Widget child;

  const SlideBaseline({super.key, required this.x, required this.y, required this.child});

  @override
  Widget build(BuildContext context) => Positioned(
    left: x,
    top: 0,
    child: Baseline(baseline: y, baselineType: TextBaseline.alphabetic, child: child),
  );
}

/// How wide [text] is set in [style].
double measureText(String text, TextStyle style) {
  final painter = TextPainter(
    text: TextSpan(text: text, style: style),
    textDirection: TextDirection.ltr,
    textScaler: TextScaler.noScaling,
  )..layout();
  final width = painter.width;
  painter.dispose();
  return width;
}

/// The poster: [colors] as a gradient top to bottom, [children] placed in
/// its units, and the footer that signs every shared image — the Ham2K mark,
/// whose year it was, and whose it was.
class SlideCanvas extends StatelessWidget {
  final List<Color> colors;
  final WrappedSlideContext slide;
  final List<Widget> children;

  const SlideCanvas({super.key, required this.colors, required this.slide, required this.children});

  @override
  Widget build(BuildContext context) {
    final call = slide.call;
    final footerX = slideWidth / 2 + _footerGap;
    // "KI2D's", split so the call is set in the callsign face while the
    // translation decides the words around it.
    const marker = '\u0000';
    final whose = call == null ? null : slide.t.wrapped.footer.whose(call: marker).split(marker);
    return SizedBox.fromSize(
      size: slideSize,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: colors),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            ...children,
            Positioned(
              left: slideWidth / 2 - _footerGap - _footerHeight,
              top: footerTop,
              width: _footerHeight,
              height: _footerHeight,
              child: CustomPaint(painter: _PicturePainter(slide.assets.logo)),
            ),
            Positioned(
              left: slideWidth / 2 - 1.5,
              top: footerTop + 20,
              width: 3,
              height: _footerHeight - 40,
              child: const ColoredBox(color: wrappedDivider),
            ),
            if (whose != null) ...[
              SlideText.rich(
                [
                  for (final (index, part) in whose.indexed) ...[
                    if (index > 0) TextSpan(text: call, style: SlideFonts.monoBold(52, wrappedWhite)),
                    if (part.isNotEmpty) TextSpan(text: part),
                  ],
                ],
                x: footerX,
                y: footerTop + 68,
                style: SlideFonts.bold(52, wrappedWhite),
                maxWidth: slideWidth / 2 - _footerGap - 40,
              ),
              SlideText('${slide.year}', x: footerX, y: footerTop + 128, style: SlideFonts.body(52, wrappedWhite.withValues(alpha: 0.8))),
            ] else
              SlideText('${slide.year}', x: footerX, y: footerTop + 98, style: SlideFonts.bold(52, wrappedWhite)),
          ],
        ),
      ),
    );
  }
}

class _PicturePainter extends CustomPainter {
  final ({ui.Picture picture, Size size})? art;

  const _PicturePainter(this.art);

  @override
  void paint(Canvas canvas, Size size) {
    final art = this.art;
    if (art == null) return;
    canvas.save();
    canvas.scale(size.width / art.size.width, size.height / art.size.height);
    canvas.drawPicture(art.picture);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_PicturePainter oldDelegate) => oldDelegate.art != art;
}
