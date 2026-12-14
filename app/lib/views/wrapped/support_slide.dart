// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Wrapped's last slide thanks everyone for trusting the app with their year,
// then thanks a supporter of the current campaign, thanks a subscriber (who
// could still add the badge), or asks everyone else to contribute on the
// website.

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'wrapped_assets.dart';
import 'wrapped_canvas.dart';
import 'wrapped_palette.dart';

class SupportSlide extends StatelessWidget {
  static const colors = WrappedGradients.support;
  static const _trustingY = 540.0;
  static const _trustingSize = 62.0;
  static const _badgeSize = 340.0;
  static const _badgeTop = 680.0;
  static const _bodyTop = 1115.0;
  static const _buttonGap = 80.0;
  static const _buttonHeight = 150.0;
  static const _buttonDelay = 1700;

  final WrappedSlideContext slide;

  /// Draws the contribute button, which a shared image never carries.
  final bool interactive;

  const SupportSlide({super.key, required this.slide, this.interactive = false});

  @override
  Widget build(BuildContext context) {
    final t = slide.t.wrapped.support;
    final support = slide.support!;
    final status = support.status;
    final year = support.year;
    final lastChanceText = t.lastChance(year: year);
    final paragraphs = switch (status) {
      WrappedSupportStatus.supporter => [(t.isSupporter(year: year), true), (t.moreHelp, false)],
      WrappedSupportStatus.subscriber => [(t.isSubscriber, true), (support.lastChance ? lastChanceText : t.badgeToo(year: year), false)],
      WrappedSupportStatus.none => [(t.openSource, true), (t.relyOnYou, false)],
    };

    // Highlighted paragraphs are set larger; a new paragraph starts a little
    // further down than a new line.
    final lines = <({String text, double y, TextStyle style})>[];
    for (final (text, highlight) in paragraphs) {
      final style = highlight ? SlideFonts.bold(54, wrappedYellow) : SlideFonts.body(46, wrappedWhite.withValues(alpha: 0.85));
      for (final (j, line) in wrapEvenly(text, style, slideTextWidth).indexed) {
        final y = lines.isEmpty ? _bodyTop : lines.last.y + style.fontSize! * (j == 0 ? 1.8 : 1.3);
        lines.add((text: line, y: y, style: style));
      }
    }
    // Just below the last line's descenders.
    final buttonY = lines.last.y + 30 + _buttonGap;

    // "for trusting…" hangs from the title's right edge.
    final thankYouStyle = SlideFonts.title(150, wrappedYellow);
    final titleRight = slideMargin + math.min(measureText(t.thankYou, thankYouStyle), slideTextWidth);
    final trustingStyle = SlideFonts.bold(_trustingSize, wrappedWhite);
    final trusting = wrapEvenly(t.trusting, trustingStyle, titleRight - slideMargin);

    final badge = slide.assets.badge;
    return SlideCanvas(
      colors: colors,
      slide: slide,
      children: [
        Reveal(
          children: [
            SlideText(t.weWantTo, x: slideMargin, y: 280, style: SlideFonts.body(58, wrappedWhite)),
            SlideText(t.thankYou, x: slideMargin, y: 440, style: thankYouStyle, maxWidth: slideTextWidth),
            for (final (i, line) in trusting.indexed)
              SlideText(line, x: titleRight, y: _trustingY + i * _trustingSize * 1.25, style: trustingStyle, align: TextAlign.right),
          ],
        ),
        // Keyed by status, so after a purchase the thank-you fades in in place of the ask.
        if (badge != null)
          Reveal(
            key: ValueKey('badge-$status'),
            delay: 500,
            children: [
              Positioned(
                left: (slideWidth - _badgeSize) / 2,
                top: _badgeTop,
                width: _badgeSize,
                height: _badgeSize,
                // Earned in full color, and a faded promise otherwise.
                child: Opacity(
                  opacity: status == WrappedSupportStatus.supporter ? 1 : 0.3,
                  child: RawImage(image: badge, fit: BoxFit.contain, filterQuality: FilterQuality.medium),
                ),
              ),
            ],
          ),
        Reveal(
          key: ValueKey('body-$status'),
          delay: 1100,
          children: [for (final line in lines) SlideText(line.text, x: slideWidth / 2, y: line.y, style: line.style, align: TextAlign.center)],
        ),
        if (status == WrappedSupportStatus.none)
          Reveal(
            delay: _buttonDelay,
            children: [
              if (support.lastChance)
                for (final (i, line) in wrapEvenly(lastChanceText, SlideFonts.bold(40, wrappedYellow), slideTextWidth).indexed)
                  SlideText(
                    line,
                    x: slideWidth / 2,
                    y: buttonY + _buttonHeight + 70 + i * 48,
                    style: SlideFonts.bold(40, wrappedYellow),
                    align: TextAlign.center,
                  )
              else
                SlideText(
                  t.sharingHelps,
                  x: slideWidth / 2,
                  y: buttonY + _buttonHeight + 90,
                  style: SlideFonts.body(40, wrappedWhite.withValues(alpha: 0.7)),
                  align: TextAlign.center,
                  maxWidth: slideTextWidth,
                ),
            ],
          ),
        if (interactive)
          Reveal(
            delay: _buttonDelay,
            children: [
              Positioned(
                left: 0,
                right: 0,
                top: buttonY,
                height: _buttonHeight,
                child: Center(
                  child: _ContributeButton(
                    support: support,
                    label: status == WrappedSupportStatus.supporter ? t.contributeMore : t.become(year: year),
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}

/// Drawn in the poster's units, like everything else on the slide.
class _ContributeButton extends StatelessWidget {
  final WrappedSupport support;
  final String label;

  const _ContributeButton({required this.support, required this.label});

  @override
  Widget build(BuildContext context) {
    final asks = support.status == WrappedSupportStatus.none;
    final style = ButtonStyle(
      backgroundColor: WidgetStatePropertyAll(asks ? wrappedYellow : Colors.transparent),
      foregroundColor: WidgetStatePropertyAll(asks ? SupportSlide.colors.last : wrappedYellow),
      overlayColor: WidgetStatePropertyAll((asks ? SupportSlide.colors.last : wrappedYellow).withValues(alpha: 0.12)),
      side: asks ? null : const WidgetStatePropertyAll(BorderSide(color: wrappedYellow, width: 5)),
      padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 64, vertical: 28)),
      shape: const WidgetStatePropertyAll(StadiumBorder()),
      textStyle: WidgetStatePropertyAll(SlideFonts.bold(50, wrappedWhite)),
      minimumSize: const WidgetStatePropertyAll(Size(0, 120)),
    );
    return TextButton(
      style: style,
      onPressed: support.contribute,
      child: Text(label, textScaler: TextScaler.noScaling),
    );
  }
}

/// [text] broken into lines no wider than [width] in [style], about even
/// rather than full ones with a word or two left over.
///
/// The breaks are the text engine's, not the spaces': a language written
/// without them (Japanese, Chinese) breaks between the characters it may break
/// between. Split on spaces, its sentence comes back as one line far wider
/// than the slide, and the single-line [SlideText] it is drawn with cuts it
/// off.
List<String> wrapEvenly(String text, TextStyle style, double width) {
  final flat = text.split(RegExp(r'\s+')).where((word) => word.isNotEmpty).join(' ');
  List<String> breakAt(double width) {
    final painter = TextPainter(
      text: TextSpan(text: flat, style: style),
      textDirection: TextDirection.ltr,
      textScaler: TextScaler.noScaling,
    )..layout(maxWidth: width);
    final lines = <String>[];
    var offset = 0;
    while (offset < flat.length) {
      final range = painter.getLineBoundary(TextPosition(offset: offset));
      // A space a line ends on can report the line before it: step over it.
      if (range.end <= offset) {
        offset++;
        continue;
      }
      final line = flat.substring(range.start, range.end).trim();
      if (line.isNotEmpty) lines.add(line);
      offset = range.end;
    }
    painter.dispose();
    return lines;
  }

  final full = breakAt(width);
  var narrowest = width;
  while (narrowest > 40 && breakAt(narrowest - 20).length == full.length) {
    narrowest -= 20;
  }
  return breakAt(narrowest);
}
