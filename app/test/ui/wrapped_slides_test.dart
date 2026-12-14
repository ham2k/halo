// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Wrapped's slides, drawn as a shared image is: off screen, in one pass, with
// nothing the app's theme or localizations provide.

import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ham2k_logger/views/operation/postcard_summary.dart' show paintOffscreen;
import 'package:ham2k_logger/views/wrapped/support_slide.dart' show wrapEvenly;
import 'package:ham2k_logger/views/wrapped/wrapped_assets.dart';
import 'package:ham2k_logger/views/wrapped/wrapped_canvas.dart';
import 'package:ham2k_logger/views/wrapped/wrapped_view.dart' show wrappedSlides;

void main() {
  // The app's localizations load these; the slides read them for dates.
  setUpAll(initializeDateFormatting);

  final t = AppLocale.en.buildSync();
  final demo = demoWrappedData(2026);
  final stats = computeWrappedStats(qsos: demo.qsos, year: 2026, operations: demo.operations, priorEntities: demo.priorEntities);

  WrappedSlideContext context(WrappedStats? stats, {WrappedSupport? support}) =>
      WrappedSlideContext(stats: stats, year: 2026, call: 'KI2D', t: t, locale: 'en', assets: WrappedAssets.empty, support: support);

  WrappedSupport support(WrappedSupportStatus status) => (status: status, year: 2026, lastChance: false, contribute: () async {});

  test('the demo year has every slide, so the tests below draw them all', () {
    final keys = [for (final slide in wrappedSlides(stats, support(WrappedSupportStatus.none))) slide.key];
    expect(keys, ['intro', 'totals', 'bands', 'activations', 'hunting', 'people', 'dxcc', 'map', 'distance', 'time', 'endings', 'support']);
  });

  test('a year too short for Wrapped, or still being counted, is the opener alone', () {
    final short = computeWrappedStats(qsos: demo.qsos.take(10).toList(), year: 2026);
    expect(short.eligible, isFalse);
    expect([for (final slide in wrappedSlides(short, null)) slide.key], ['intro']);
    expect([for (final slide in wrappedSlides(null, null)) slide.key], ['intro']);
  });

  test('no last slide until it is known whether to thank or to ask', () {
    expect([for (final slide in wrappedSlides(stats, null)) slide.key], isNot(contains('support')));
  });

  for (final status in WrappedSupportStatus.values) {
    testWidgets('every slide draws off screen as a whole poster, thanking or asking a ${status.name}', (tester) async {
      final slide = context(stats, support: support(status));
      for (final entry in wrappedSlides(stats, slide.support)) {
        final image = await tester.runAsync(
          () => paintOffscreen(
            SlideTime(clock: ValueNotifier(SlideTime.settled), child: entry.build(slide, interactive: false)),
            size: slideSize,
            pixelRatio: 1,
            view: tester.view,
          ),
        );
        expect((image!.width, image.height), (1080, 1920), reason: entry.key);
        // The poster's own gradient reaches its corner: nothing failed to draw.
        final pixels = await tester.runAsync(() => image.toByteData(format: ui.ImageByteFormat.rawRgba));
        expect(pixels!.getUint8(3), 0xFF, reason: '${entry.key} is opaque');
        image.dispose();
        expect(tester.takeException(), isNull, reason: entry.key);
      }
    });
  }

  testWidgets('the contribute button is on screen and never in a shared image', (tester) async {
    Future<void> show({required bool interactive}) => tester.pumpWidget(
      MaterialApp(
        home: FittedBox(
          child: SlideTime(
            clock: ValueNotifier(SlideTime.settled),
            child: wrappedSlides(
              stats,
              support(WrappedSupportStatus.none),
            ).last.build(context(stats, support: support(WrappedSupportStatus.none)), interactive: interactive),
          ),
        ),
      ),
    );
    await show(interactive: true);
    expect(find.text(t.wrapped.support.become(year: 2026)), findsOneWidget);
    await show(interactive: false);
    expect(find.text(t.wrapped.support.become(year: 2026)), findsNothing);
  });

  testWidgets('the opener says how far the count has gone, then what to do next', (tester) async {
    Future<void> show(WrappedSlideContext slide) => tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: FittedBox(
          child: SlideTime(clock: ValueNotifier(SlideTime.settled), child: wrappedSlides(slide.stats, null).first.build(slide, interactive: true)),
        ),
      ),
    );
    await show(WrappedSlideContext(stats: null, year: 2026, call: null, t: t, locale: 'en', assets: WrappedAssets.empty, progress: 0.42));
    expect(find.text(t.wrapped.intro.counting(percent: 42)), findsOneWidget);
    await show(context(computeWrappedStats(qsos: demo.qsos.take(10).toList(), year: 2026)));
    expect(find.text(t.wrapped.intro.notEnough(count: '$wrappedMinQsos', year: 2026)), findsOneWidget);
  });

  testWidgets('a slide comes on show with its parts hidden, then fades them in', (tester) async {
    // A slide drawn at its clock's start hides what Reveal fades in, so the
    // next one is never seen finished before it is swiped to.
    final clock = ValueNotifier<double>(0);
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: FittedBox(
          child: SlideTime(clock: clock, child: wrappedSlides(stats, null)[1].build(context(stats), interactive: true)),
        ),
      ),
    );
    Opacity kicker() => tester.widget<Opacity>(find.ancestor(of: find.text(t.wrapped.totals.kicker), matching: find.byType(Opacity)).first);
    expect(kicker().opacity, 0);
    clock.value = 10000;
    await tester.pump();
    expect(kicker().opacity, 1);
  });

  group('the thank-you lines are broken to fit the slide', () {
    // Each line is drawn on its own, unwrapped and unshrunk, so a line wider
    // than the column runs off the poster.
    const style = TextStyle(fontSize: 46);

    test('in a language written without spaces, between characters', () async {
      for (final locale in [AppLocale.ja, AppLocale.zh]) {
        final support = (await locale.build()).wrapped.support;
        for (final text in [support.relyOnYou, support.moreHelp, support.isSubscriber, support.isSupporter(year: 2026)]) {
          final lines = wrapEvenly(text, style, slideTextWidth);
          for (final line in lines) {
            expect(measureText(line, style), lessThanOrEqualTo(slideTextWidth), reason: '${locale.languageTag}: $line');
          }
          // Nothing dropped or doubled at a break.
          expect(lines.join().replaceAll(' ', ''), text.replaceAll(' ', ''), reason: locale.languageTag);
        }
      }
    });

    test('in a language with spaces, between whole words', () {
      final text = List.filled(30, 'word').join(' ');
      final lines = wrapEvenly(text, style, slideTextWidth);
      expect(lines.length, greaterThan(1));
      for (final line in lines) {
        expect(measureText(line, style), lessThanOrEqualTo(slideTextWidth), reason: line);
      }
      // Joined back with single spaces: no word was cut at a break.
      expect(lines.join(' '), text);
    });
  });

  testWidgets('a line too long for its room shrinks whole, runs in sizes of their own too', (tester) async {
    // The call or a reference sits in a run with its own size: shrinking only
    // the line's base style leaves that run full size, past the margin.
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Stack(
          children: [
            SlideText.rich(
              [TextSpan(text: 'W7W/LC-001', style: SlideFonts.monoBold(64, Colors.white)), const TextSpan(text: '  12 activations')],
              x: 0,
              y: 100,
              style: SlideFonts.bold(64, Colors.white),
              maxWidth: 300,
            ),
          ],
        ),
      ),
    );
    expect(tester.getSize(find.byType(RichText)).width, lessThanOrEqualTo(300.5));
  });
}
