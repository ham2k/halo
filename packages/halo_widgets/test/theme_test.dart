// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Fonts are bundled assets, not runtime-fetched (see theme.dart's comment on
// why), so these tests can't render real glyphs in a plain `flutter test`
// environment — they just verify the TextStyle wiring: family names, tabular
// figures on the numeric-heavy styles, and the app-bar title weight matching
// app-polo's "Roboto Slab Black".

import 'dart:math' as math;

import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart' show ColorMode, ThemeLiteral, ham2kThemeTokens, resolveTheme;
import 'package:halo_widgets/halo_widgets.dart';
import 'package:halo_widgets/src/logging_controls_metrics.dart' show LoggingPanelTheme;

// WCAG 2.1 relative luminance / contrast ratio (spec formula), so the color
// tests below pin an actual accessibility threshold, not just "some color".
double _linear(double c) => c <= 0.03928 ? c / 12.92 : math.pow((c + 0.055) / 1.055, 2.4).toDouble();
double _luminance(Color c) => 0.2126 * _linear(c.r) + 0.7152 * _linear(c.g) + 0.0722 * _linear(c.b);
double _contrast(Color a, Color b) {
  final la = _luminance(a), lb = _luminance(b);
  final hi = math.max(la, lb), lo = math.min(la, lb);
  return (hi + 0.05) / (lo + 0.05);
}

void main() {
  group('haloMonoStyle', () {
    testWidgets('uses RobotoMono with tabular figures', (tester) async {
      late TextStyle style;
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              style = haloMonoStyle(context, fontSize: 14, fontWeight: FontWeight.w500);
              return const SizedBox();
            },
          ),
        ),
      );

      expect(style.fontFamily, 'RobotoMono');
      expect(style.fontFeatures, contains(const FontFeature.tabularFigures()));
      // Names the emoji fallback ITSELF, which is redundant for a `Text` (the
      // ambient style supplies it) and load-bearing for a span: this is
      // InlineMarkdownText's codeStyle, and ParagraphBuilder.pushStyle builds
      // the family list from the span's own style, so naming a family replaces
      // the paragraph's list rather than extending it. Without this, an emoji
      // inside backticks in a spot note resolves to nothing on web — silently,
      // and only there. The markdown convention test cannot see this: it
      // resolves style names within a file, and this style lives here.
      expect(style.fontFamilyFallback, contains(emojiFontFamily));
    });

    testWidgets('does not pre-scale fontSize by the ambient text scaler', (tester) async {
      // Every `Text` widget resolves and applies `MediaQuery.textScalerOf`
      // itself by default — pre-multiplying fontSize here as well double-
      // applied the scale factor (mono text grew quadratically with the
      // app's font-scale setting instead of linearly, like the rest of the
      // UI's un-pre-scaled text styles).
      late TextStyle style;
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(2.0)),
          child: MaterialApp(
            home: Builder(
              builder: (context) {
                style = haloMonoStyle(context, fontSize: 14);
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      expect(style.fontSize, 14.0);
    });

    testWidgets('a field label and hint grow with the OS text scale once, like the value they sit by', (tester) async {
      // InputDecorator paints both through a Text, which applies the scaler
      // itself: a size pre-multiplied by it here grows with its square, and at
      // 1.3 the label stands larger than the value it names.
      Future<(double, double)> heightsAt(double scale) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: buildHaLoTheme(Brightness.light),
            home: MediaQuery(
              data: MediaQueryData(textScaler: TextScaler.linear(scale)),
              child: Material(
                child: Center(
                  child: SizedBox(
                    width: 200,
                    child: Builder(
                      builder: (context) => TextField(decoration: poloFieldDecoration(context, 'Call', hintText: 'W1AW')),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
        return (tester.getSize(find.text('Call')).height, tester.getSize(find.text('W1AW')).height);
      }

      final (label, hint) = await heightsAt(1.0);
      final (scaledLabel, scaledHint) = await heightsAt(1.3);
      expect(scaledLabel / label, moreOrLessEquals(1.3, epsilon: 0.1), reason: 'the label');
      expect(scaledHint / hint, moreOrLessEquals(1.3, epsilon: 0.1), reason: 'the hint');
    });
  });

  group('buildHaLoTheme', () {
    test('body text styles use Roboto with tabular figures', () {
      final theme = buildHaLoTheme(Brightness.light);
      final styles = [theme.textTheme.bodyLarge, theme.textTheme.bodyMedium, theme.textTheme.labelLarge, theme.textTheme.titleMedium];
      for (final style in styles) {
        expect(style!.fontFamily, 'Roboto', reason: '$style');
        expect(style.fontFeatures, contains(const FontFeature.tabularFigures()), reason: '$style');
      }
    });

    test('the base typography sets no font features for tabular figures to replace', () {
      // buildHaLoTheme sets tabular figures with TextTheme.apply, which
      // REPLACES each style's list. While the base sets none that loses
      // nothing; a material_ui release that gives a base style a feature of
      // its own would see it dropped from every style, and the check above
      // would still pass.
      for (final brightness in Brightness.values) {
        final base = ThemeData(brightness: brightness).textTheme;
        final styles = {
          'displayLarge': base.displayLarge,
          'displayMedium': base.displayMedium,
          'displaySmall': base.displaySmall,
          'headlineLarge': base.headlineLarge,
          'headlineMedium': base.headlineMedium,
          'headlineSmall': base.headlineSmall,
          'titleLarge': base.titleLarge,
          'titleMedium': base.titleMedium,
          'titleSmall': base.titleSmall,
          'bodyLarge': base.bodyLarge,
          'bodyMedium': base.bodyMedium,
          'bodySmall': base.bodySmall,
          'labelLarge': base.labelLarge,
          'labelMedium': base.labelMedium,
          'labelSmall': base.labelSmall,
        };
        for (final MapEntry(key: name, value: style) in styles.entries) {
          expect(style?.fontFeatures ?? const [], isEmpty, reason: '$brightness $name: append to it rather than replace it');
        }
      }
    });

    test('every text style falls back to the emoji font, in both brightnesses', () {
      // Roboto has no emoji at all. Without this fallback an emoji anywhere in
      // the app resolves to nothing on web — CanvasKit shapes text itself and
      // never reaches for an OS font — and on Windows to whatever Segoe UI
      // Emoji substitutes, which for a flag is the bare letters "US". The
      // failure is invisible: no error, no log, and correct-looking code.
      //
      // A fallback engages only where the primary font lacks the glyph, so
      // this costs nothing for text that has none.
      for (final brightness in Brightness.values) {
        final t = buildHaLoTheme(brightness).textTheme;
        // Spans the roles emoji actually turn up in: body copy, notice and
        // status titles, list labels, and the large styles an overlay uses.
        final styles = {
          'bodyLarge': t.bodyLarge,
          'bodyMedium': t.bodyMedium,
          'bodySmall': t.bodySmall,
          'titleSmall': t.titleSmall,
          'titleMedium': t.titleMedium,
          'labelSmall': t.labelSmall,
          'headlineSmall': t.headlineSmall,
        };
        styles.forEach((name, style) {
          expect(style!.fontFamilyFallback, contains(emojiFontFamily), reason: '$name ($brightness) drops the emoji fallback');
        });

        // AppBar and DefaultTextStyle REPLACE the ambient style rather than
        // merging with it, so this one does not inherit the fallback above —
        // and HaloDialog titles read from it, carrying extension- and
        // notice-authored text whose body markdown already resolves emoji.
        expect(
          buildHaLoTheme(brightness).appBarTheme.titleTextStyle?.fontFamilyFallback,
          contains(emojiFontFamily),
          reason: 'appBarTheme.titleTextStyle ($brightness) drops the emoji fallback',
        );
      }
    });

    // The theme's fallback is only as good as its reach. Every style in the app
    // that names a fontFamily of its own — haloMonoStyle above all, which the
    // QSO list's mono columns and the spots panel build from — depends on
    // `Text` merging onto the ambient DefaultTextStyle to keep it. Nothing in
    // the widget itself says so, so a change to how the theme supplies
    // DefaultTextStyle would drop the fallback from every one of them at once,
    // silently: the glyph just stops painting, on web with no error at all.
    testWidgets('a bare fontFamily style keeps the theme fallback, painted and measured', (tester) async {
      late double spaced;
      late double plain;

      await tester.pumpWidget(
        MaterialApp(
          theme: buildHaLoTheme(Brightness.light),
          home: Scaffold(
            body: Column(
              children: [
                Builder(builder: (context) => Text('K1ABC', style: haloMonoStyle(context, fontSize: 14))),
                // Measurement folds in the ambient style for the same reason
                // painting does, and letterSpacing is the probe for it:
                // haloMonoStyle never sets one, so a helper that ignored the
                // ambient style would measure these two identically. Glyph
                // COVERAGE cannot be asserted here at all — the test
                // environment's font maps every codepoint, so a flag measures
                // the same width with the fallback and without it.
                DefaultTextStyle.merge(
                  style: const TextStyle(letterSpacing: 8),
                  child: Builder(
                    builder: (context) {
                      spaced = textWidth(context, 'K1ABC', haloMonoStyle(context, fontSize: 14));
                      return const SizedBox.shrink();
                    },
                  ),
                ),
                Builder(
                  builder: (context) {
                    plain = textWidth(context, 'K1ABC', haloMonoStyle(context, fontSize: 14));
                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
          ),
        ),
      );

      final painted = tester.renderObject<RenderParagraph>(find.byType(RichText).first).text.style!;
      expect(painted.fontFamily, 'RobotoMono', reason: 'the mono family still wins');
      expect(painted.fontFamilyFallback, contains(emojiFontFamily), reason: 'a bare TextStyle lost the ambient emoji fallback — every mono column with it');
      expect(spaced, greaterThan(plain), reason: 'textWidth ignored the ambient style, so it measures without the fallback that paints');
    });

    test('app bar title uses Roboto Slab at Black (w900), matching app-polo', () {
      final theme = buildHaLoTheme(Brightness.light);
      expect(theme.appBarTheme.titleTextStyle!.fontFamily, 'RobotoSlab');
      expect(theme.appBarTheme.titleTextStyle!.fontWeight, FontWeight.w900);
    });

    test('app bar title is left-aligned, not centered per platform (issue #182)', () {
      // Mobile used to center per each platform's own convention
      // (`!isWindowedPlatform`) — every header now reads like a windowed
      // title bar regardless of platform.
      expect(buildHaLoTheme(Brightness.light).appBarTheme.centerTitle, isFalse);
    });

    test('dark and light themes both carry the band color extension', () {
      for (final brightness in Brightness.values) {
        final theme = buildHaLoTheme(brightness);
        final colors = theme.extension<HaLoColors>();
        expect(colors, isNotNull);
        expect(colors!.bandColor('20m'), isNot(colors.bandColor('40m')));
      }
    });

    test('secondary control row uses the tertiary family, matching app-polo\'s LoggerChip', () {
      // Values computed from app-polo's own formula (lightColors/darkColors
      // tertiary run through Color(...).lighten(1.3).desaturate(0.3) in
      // light mode, .darken(0.6).desaturate(0.1) in dark mode).
      expect(LoggingColors.fromTheme(buildHaLoTheme(Brightness.light)).chip, const Color(0xFFE6AB73));
      expect(LoggingColors.fromTheme(buildHaLoTheme(Brightness.dark)).chip, const Color(0xFF5D3918));

      // Dark mode previously had no tertiaryContainer/onTertiaryContainer at
      // all, silently falling back to Material's unrelated default — the
      // whole secondary-control-row background depends on this being set.
      final darkScheme = buildHaLoTheme(Brightness.dark).colorScheme;
      expect(darkScheme.tertiaryContainer, const Color(0xFF8C4F20));
      expect(darkScheme.onTertiaryContainer, const Color(0xFFFFDCC6));
    });

    test('tab bar labels use onPrimary, not Material3\'s primary-on-primary default', () {
      // A TabBar's default M3 selected-label color is colorScheme.primary,
      // which is invisible against this app's teal (primary-colored) AppBar
      // — every TabBar in the app sits inside one.
      final theme = buildHaLoTheme(Brightness.light);
      expect(theme.tabBarTheme.labelColor, theme.colorScheme.onPrimary);
    });

    test('the active-tab indicator is a token of its own, the same in both themes (issue #272)', () {
      // An indicator the near-white of the label text barely registers as its
      // own marker. A token of its own, not a ColorScheme role, deliberately:
      // colorScheme.onPrimaryContainer would look right in dark mode (it's
      // #BCE9FF there) but is a near-black #001F29 in light mode, since that
      // role's meaning flips across brightness.
      expect(HaloTokens.light['tab.indicator'], HaloTokens.dark['tab.indicator']);
      for (final brightness in Brightness.values) {
        final theme = buildHaLoTheme(brightness);
        expect(theme.tabBarTheme.indicatorColor, HaloTokens.fromTheme(theme)['tab.indicator']);
        expect(theme.tabBarTheme.indicatorColor, isNot(theme.tabBarTheme.labelColor));
      }
    });

    test('tab bar has no built-in bottom divider (issue #272)', () {
      // M3's TabBar paints its own 1px divider below itself by default —
      // a stray hairline under a bar that otherwise sits flush against the
      // AppBar/pane color.
      final theme = buildHaLoTheme(Brightness.light);
      expect(theme.tabBarTheme.dividerHeight, 0);
    });

    test('tab hover/focus/pressed states get a visible overlay on the teal bar (issue #272)', () {
      final theme = buildHaLoTheme(Brightness.light);
      final overlay = theme.tabBarTheme.overlayColor;
      expect(overlay, isNotNull);
      expect(overlay!.resolve({WidgetState.hovered}), isNotNull);
      expect(overlay.resolve({WidgetState.pressed}), isNotNull);
      // Pressed/focused reads more contrasting (higher alpha) than a mere hover.
      expect(overlay.resolve({WidgetState.pressed})!.a, greaterThan(overlay.resolve({WidgetState.hovered})!.a));
    });

    test('repeated calls return the identical cached instance (HALO-77)', () {
      // MaterialApp is rebuilt on every settings change (font scale steps
      // included). A freshly built ThemeData never compares equal to the
      // last one — closure-valued members like tabBarTheme.overlayColor have
      // fresh identity each call — so each rebuild would restart a 200ms
      // AnimatedTheme lerp, and mid-lerp AppBar action icons drop to the
      // default black87 (visible as a dark flicker on the teal header in
      // light mode).
      for (final brightness in Brightness.values) {
        expect(identical(buildHaLoTheme(brightness), buildHaLoTheme(brightness)), isTrue);
      }
    });

    test('app bar icon themes are explicit onPrimary, not the foregroundColor fallback', () {
      // During a genuine theme animation (light↔dark toggle) AppBarTheme.lerp
      // turns two null iconThemes into an empty non-null one, which shadows
      // foregroundColor in AppBar's resolution chain and drops header icons
      // to the default black87 mid-animation. Explicit endpoints lerp
      // onPrimary→onPrimary instead.
      for (final brightness in Brightness.values) {
        final theme = buildHaLoTheme(brightness);
        expect(theme.appBarTheme.iconTheme?.color, theme.colorScheme.onPrimary);
        expect(theme.appBarTheme.actionsIconTheme?.color, theme.colorScheme.onPrimary);
      }
    });

    testWidgets('app bar action icons hold onPrimary through every frame of a theme animation (HALO-77)', (tester) async {
      final mode = ValueNotifier<ThemeMode>(ThemeMode.light);
      await tester.pumpWidget(
        ValueListenableBuilder<ThemeMode>(
          valueListenable: mode,
          builder: (context, themeMode, _) => MaterialApp(
            theme: buildHaLoTheme(Brightness.light),
            darkTheme: buildHaLoTheme(Brightness.dark),
            themeMode: themeMode,
            home: Scaffold(
              appBar: AppBar(
                title: const Text('Home'),
                actions: [IconButton(key: const Key('gear'), icon: const Icon(MdiIcons.cog), onPressed: () {})],
              ),
            ),
          ),
        ),
      );

      Color iconColor() =>
          tester.widget<RichText>(find.descendant(of: find.byKey(const Key('gear')), matching: find.byType(RichText)).first).text.style!.color!;

      // onPrimary is the same #F0F0F0 in both themes, so even mid-lerp the
      // icon must read as that color — anything darker means the empty
      // lerped iconTheme let the default black87 leak in.
      // ARGB32 comparison: mid-lerp colors are float-rebuilt instances that
      // fail exact Color equality while being the same on-screen color.
      final onPrimary = buildHaLoTheme(Brightness.light).colorScheme.onPrimary.toARGB32();
      expect(iconColor().toARGB32(), onPrimary);
      mode.value = ThemeMode.dark;
      await tester.pump();
      for (var elapsed = 0; elapsed <= 300; elapsed += 16) {
        expect(iconColor().toARGB32(), onPrimary, reason: 'at ${elapsed}ms into the theme animation');
        await tester.pump(const Duration(milliseconds: 16));
      }
    });
  });

  group('HaLoColors.notice (the post-it, identical in both brightnesses)', () {
    test('paper and ink are the same colors in light and dark', () {
      // A post-it is a physical metaphor: it does not invert at night.
      // Swapping fill and ink in the dark variant — yellow text on dark
      // olive — reads as an error banner, not a note stuck to the app.
      expect(HaLoColors.dark.notice, HaLoColors.light.notice);
      expect(HaLoColors.dark.onNotice, HaLoColors.light.onNotice);
    });

    test('paper and ink are app-polo\'s eventRow/eventContent pair', () {
      // Pins the ported values themselves — app-polo's eventRow and
      // eventContent, not a hue somebody liked. AnnotationRow starts from the
      // same two colors but blends its paper into the surface, so this is not
      // a claim that the two yellows render alike.
      expect(HaLoColors.light.notice, const Color(0xFFFCF4A7));
      expect(HaLoColors.light.onNotice, const Color(0xFF15140A));
    });

    test('ink on paper clears WCAG AAA (7:1) in both brightnesses', () {
      for (final colors in [HaLoColors.light, HaLoColors.dark]) {
        expect(_contrast(colors.onNotice, colors.notice), greaterThanOrEqualTo(7.0));
      }
    });

    test('the dark theme carries the light post-it, not a surface-derived one', () {
      // HaLoColors.of falls back to `light` when the extension is missing, so
      // asserting on the constants alone would pass even if buildHaLoTheme
      // stopped attaching the dark extension.
      final darkColors = buildHaLoTheme(Brightness.dark).extension<HaLoColors>()!;
      expect(darkColors.notice, const Color(0xFFFCF4A7));
      // The paper must stay far from the dark surface it sits on — a notice
      // that blends into the chrome is not a notice.
      expect(_contrast(darkColors.notice, buildHaLoTheme(Brightness.dark).colorScheme.surface), greaterThanOrEqualTo(7.0));
    });
  });

  group('the accent (dark-mode contrast)', () {
    test('light mode is unchanged — same value colorScheme.primary already had', () {
      // Light mode's contrast was already fine (colorScheme.primary vs its
      // surface is ~6.3:1) — no reason to touch what users see there.
      expect(HaloTokens.light['accent'], buildHaLoTheme(Brightness.light).colorScheme.primary);
    });

    test('dark mode is lighter than colorScheme.primary — the reported bug', () {
      final darkScheme = buildHaLoTheme(Brightness.dark).colorScheme;
      // The bug: dark mode's colorScheme.primary was identical to light
      // mode's (#006783), so as foreground text on the dark surface it had
      // only ~2.67:1 contrast — well under WCAG AA's 4.5:1 floor for text.
      expect(_contrast(darkScheme.primary, darkScheme.surface), lessThan(3.0));
      // The fix must actually be lighter, not just a different hue.
      expect(HaloTokens.dark['accent'].computeLuminance(), greaterThan(darkScheme.primary.computeLuminance()));
    });

    test('dark mode meets WCAG AA text contrast (4.5:1) against the dark surface', () {
      final darkScheme = buildHaLoTheme(Brightness.dark).colorScheme;
      expect(_contrast(HaloTokens.dark['accent'], darkScheme.surface), greaterThanOrEqualTo(4.5));
    });

    test('does not touch colorScheme.primary itself — the AppBar/FAB fill stays exactly as before', () {
      // primary is a FILL color app-wide (AppBar, FAB, status bar, dock
      // chrome), paired with the near-white onPrimary; lightening it directly
      // would've broken that pairing everywhere. The accent is a separate
      // token precisely to avoid that.
      for (final brightness in Brightness.values) {
        final theme = buildHaLoTheme(brightness);
        expect(theme.appBarTheme.backgroundColor, theme.colorScheme.primary);
      }
      expect(buildHaLoTheme(Brightness.dark).colorScheme.primary, const Color(0xFF006783));
    });
  });

  // Material 3 hands an unstyled TextButton, OutlinedButton,
  // progress indicator and text cursor `colorScheme.primary` as a FOREGROUND
  // on `surface` — a pairing this scheme's dark variant cannot support (see
  // the group above). Each test below pins the WCAG threshold for what the
  // widget actually is, so reverting a theme slot to `primary` fails on the
  // real number rather than merely looking wrong: text/foreground needs
  // 4.5:1, a stroke or an indicator is a non-text UI component at 3:1.
  group('primary-as-foreground on the dark surface (HALO-167)', () {
    // What the disabled/hovered-free resting button actually paints.
    Color? resolveForeground(ButtonStyle? style) => style?.foregroundColor?.resolve(const <WidgetState>{});

    test('a bare TextButton clears AA text contrast in both brightnesses', () {
      for (final brightness in Brightness.values) {
        final theme = buildHaLoTheme(brightness);
        final foreground = resolveForeground(theme.textButtonTheme.style);
        expect(foreground, HaloTokens.fromTheme(theme)['accent'], reason: '$brightness');
        expect(_contrast(foreground!, theme.colorScheme.surface), greaterThanOrEqualTo(4.5), reason: '$brightness');
      }
    });

    test('a dialog footer Cancel is measured on the BAND it sits on, not on surface', () {
      // The motivating case of this whole change, and the one place the
      // obvious background is the wrong one: HaloDialog paints the footer in
      // `surfaceContainerHighest`, not `surface`, so a test that measures
      // `surface` reports 6.18:1 for a button that actually renders at 3.37:1.
      //
      // That is a 2.3x improvement on primary's 1.45:1 and the right direction,
      // but it does NOT reach AA, and this asserts the number that is true
      // rather than the one that flatters. Reaching 4.5:1 on the band needs a
      // lighter accent, which is an app-wide colour decision.
      for (final brightness in Brightness.values) {
        final theme = buildHaLoTheme(brightness);
        final band = theme.colorScheme.surfaceContainerHighest;
        expect(_contrast(resolveForeground(theme.textButtonTheme.style)!, band), greaterThanOrEqualTo(3.0), reason: '$brightness');
      }

      // Light mode's footer already cleared AA and is deliberately untouched
      // (its accent IS primary), so only dark mode moves — and only this far.
      final dark = buildHaLoTheme(Brightness.dark);
      final band = dark.colorScheme.surfaceContainerHighest;
      expect(_contrast(dark.colorScheme.primary, band), lessThan(2.0));
      expect(_contrast(resolveForeground(dark.textButtonTheme.style)!, band), greaterThan(3.0));
      expect(
        _contrast(
          resolveForeground(buildHaLoTheme(Brightness.light).textButtonTheme.style)!,
          buildHaLoTheme(Brightness.light).colorScheme.surfaceContainerHighest,
        ),
        greaterThanOrEqualTo(4.5),
      );
    });

    test('a bare OutlinedButton clears AA, and its outline clears the 3:1 UI floor', () {
      for (final brightness in Brightness.values) {
        final theme = buildHaLoTheme(brightness);
        final surface = theme.colorScheme.surface;
        expect(_contrast(resolveForeground(theme.outlinedButtonTheme.style)!, surface), greaterThanOrEqualTo(4.5), reason: '$brightness');

        // Focusing a button must not REDUCE the outline's contrast, which is
        // what M3's default does here: it swaps `outline` grey for `primary`.
        final side = theme.outlinedButtonTheme.style?.side;
        final resting = side!.resolve(const <WidgetState>{})!.color;
        final focused = side.resolve(const {WidgetState.focused})!.color;
        expect(_contrast(focused, surface), greaterThanOrEqualTo(3.0), reason: '$brightness');
        expect(
          _contrast(focused, surface),
          greaterThanOrEqualTo(_contrast(resting, surface)),
          reason: '$brightness: focus cue is weaker than the resting outline',
        );

        // The other two states are Material's own, deliberately left alone —
        // overriding `side` at all means restating them.
        expect(resting, theme.colorScheme.outline, reason: '$brightness');
        expect(side.resolve(const {WidgetState.disabled})!.color, theme.colorScheme.onSurface.withValues(alpha: 0.12), reason: '$brightness');
      }
    });

    test('progress indicators clear the 3:1 UI floor', () {
      // A spinner is a non-text UI component, and there are ~30 unstyled ones
      // — every "loading" state in settings, sync, exports and the station
      // panel — so this is the difference between a visible spinner and a
      // screen that looks frozen.
      for (final brightness in Brightness.values) {
        final theme = buildHaLoTheme(brightness);
        expect(_contrast(theme.progressIndicatorTheme.color!, theme.colorScheme.surface), greaterThanOrEqualTo(3.0), reason: '$brightness');
      }
    });

    test('the text cursor clears the 3:1 UI floor', () {
      for (final brightness in Brightness.values) {
        final theme = buildHaLoTheme(brightness);
        expect(_contrast(theme.textSelectionTheme.cursorColor!, theme.colorScheme.surface), greaterThanOrEqualTo(3.0), reason: '$brightness');
      }
    });

    test('the selection wash is left to Material, because a lighter one would hurt', () {
      // The trap: `selectionColor` looks like it belongs with the cursor, but
      // a wash is read THROUGH rather than ON, and every dark-mode surface
      // carrying a text field carries LIGHT text — so darkening under it
      // helps and lightening hurts. Moving this to the accent would drop the
      // logging panel's fields, where most of the app's typing happens, from
      // 5.63:1 to 4.05:1: under AA, caused by the "fix".
      final theme = buildHaLoTheme(Brightness.dark);
      expect(theme.textSelectionTheme.selectionColor, isNull);

      final scheme = theme.colorScheme;
      final accent = HaloTokens.fromTheme(theme)['accent'];
      for (final background in [scheme.surface, scheme.tertiaryContainer, scheme.secondaryContainer]) {
        final materialWash = Color.alphaBlend(scheme.primary.withValues(alpha: 0.4), background);
        final accentWash = Color.alphaBlend(accent.withValues(alpha: 0.4), background);
        expect(
          _contrast(scheme.onSurface, materialWash),
          greaterThanOrEqualTo(_contrast(scheme.onSurface, accentWash)),
          reason: 'accent wash would read better than Material\'s on $background',
        );
      }
      // …and Material's own clears AA on the tightest of them.
      expect(_contrast(scheme.onSurface, Color.alphaBlend(scheme.primary.withValues(alpha: 0.4), scheme.secondaryContainer)), greaterThanOrEqualTo(4.5));
    });

    // The ThemeData assertions above can all pass while the theme never
    // reaches a button — these two pump the real widget instead. The pairing
    // is the point of the bug report: Cancel and Save sit side by side in
    // every dialog footer, and Save (a FilledButton, primary as a FILL) was
    // always fine, which is what made Cancel's 2.67:1 obvious in use.
    // The color a label ACTUALLY paints. Not `Text.style`, which is null here
    // — a button's foreground arrives through the DefaultTextStyle its
    // Material installs, so reading the widget's own style would assert
    // null == null and pass no matter what the theme said.
    Color? paintedColor(WidgetTester tester, String label) => tester.renderObject<RenderParagraph>(find.text(label)).text.style?.color;

    testWidgets('a dialog footer\'s Cancel paints the accent, beside an unchanged Save', (tester) async {
      final theme = buildHaLoTheme(Brightness.dark);
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Scaffold(
            body: haloDialogFooterRow(
              cancel: TextButton(onPressed: () {}, child: const Text('Cancel')),
              actions: [FilledButton(onPressed: () {}, child: const Text('Save'))],
            ),
          ),
        ),
      );

      expect(paintedColor(tester, 'Cancel'), HaloTokens.fromTheme(theme)['accent']);
      // Save is untouched: it uses primary as a BACKGROUND under onPrimary, a
      // pairing with no contrast problem. This anchors the pairing rather than
      // the theme — nothing on this branch can move it, but a filledButtonTheme
      // added later could, and the two buttons sit side by side in every footer.
      expect(paintedColor(tester, 'Save'), theme.colorScheme.onPrimary);
    });

    testWidgets('a call site\'s own foregroundColor still wins over the theme', (tester) async {
      // ButtonStyle resolves widget.style before themeStyleOf, which is what
      // lets the deliberate exceptions survive this change — form_renderer's
      // `destructive` error red and status_bar's `onNotice` ink on the
      // post-it. A theme that overrode them would repaint a Remove button as
      // an ordinary Cancel.
      const destructive = Color(0xFFF79797);
      await tester.pumpWidget(
        MaterialApp(
          theme: buildHaLoTheme(Brightness.dark),
          home: Scaffold(
            body: TextButton(
              style: TextButton.styleFrom(foregroundColor: destructive),
              onPressed: () {},
              child: const Text('Remove'),
            ),
          ),
        ),
      );

      expect(paintedColor(tester, 'Remove'), destructive);
    });
  });

  group('poloFieldDecoration focus underline (HALO-167)', () {
    testWidgets('is a high-contrast underline in BOTH brightnesses, not a fixed black', (tester) async {
      // A single hardcoded Colors.black satisfies the "plain, high-contrast
      // you-are-here cue" intent only in light mode: on the dark surface
      // (#191C1E) it is black-on-near-black and the focus cue disappears.
      for (final brightness in Brightness.values) {
        final theme = buildHaLoTheme(brightness);
        late InputDecoration decoration;
        await tester.pumpWidget(
          MaterialApp(
            // Keyed per brightness so the second iteration builds a fresh tree.
            // Re-pumping the same one instead swaps the theme UNDER MaterialApp's
            // AnimatedTheme, and the first frame of that lerp still reports the
            // outgoing brightness while carrying the incoming surface — the
            // decoration would be read mid-transition against the wrong surface.
            key: ValueKey(brightness),
            theme: theme,
            home: Builder(
              builder: (context) {
                decoration = poloFieldDecoration(context, 'Call');
                return const SizedBox();
              },
            ),
          ),
        );

        final side = (decoration.focusedBorder as UnderlineInputBorder).borderSide;
        // BOTH backgrounds a field actually sits on, because the underline's
        // whole rationale is that it works on either: the plain surface, and
        // the tertiaryContainer tint under the logging panel's fields — the
        // one the comment names as the reason not to leave this to Material.
        for (final background in [theme.colorScheme.surface, theme.colorScheme.tertiaryContainer]) {
          expect(_contrast(side.color, background), greaterThanOrEqualTo(3.0), reason: '$brightness on $background');
        }
        // Not the theme's focus color either: primary would compete with that
        // tint, which is why this is spelled out rather than left to Material.
        expect(side.color, isNot(theme.colorScheme.primary), reason: '$brightness');
        // Material drops an overridden focusedBorder back to a plain
        // BorderSide's 1.0, so the house 3.0 weight — a point over Material's
        // own 2.0 — has to be stated explicitly.
        expect(side.width, 3.0, reason: '$brightness');
      }
    });

    test('the theme must NOT carry a focusedBorder — it reshapes fields, not just recolors them', () {
      // The tempting fix for the ~8 fields that build their own
      // InputDecoration, and a trap. `focusedBorder` is selected INSTEAD of
      // `border` while focused (`_InputDecoratorState.build`), and
      // `applyDefaults` fills it from the theme on every decoration that
      // didn't set one — so a theme-level underline turns each of those
      // OutlineInputBorder boxes into a bare line on focus, and gives the
      // command bar's `InputBorder.none` field a permanent one.
      for (final brightness in Brightness.values) {
        final theme = buildHaLoTheme(brightness);
        expect(theme.inputDecorationTheme.focusedBorder, isNull, reason: '$brightness');

        // The mechanism itself, so this test explains WHY rather than just
        // pinning null: an outlined field must keep its shape when focused.
        const outlined = InputDecoration(labelText: 'Search', border: OutlineInputBorder());
        expect(outlined.applyDefaults(theme.inputDecorationTheme).focusedBorder, isNot(isA<UnderlineInputBorder>()), reason: '$brightness');
      }
    });

    test("a focused field's label keeps the label's color, without flattening disabled or error", () {
      // The label is safe to set at the theme where the border is not — it
      // carries no geometry. But WidgetStateTextStyle.resolveWith cannot
      // return null to defer to Material, so every state it does not name is
      // silently overridden: a disabled field whose label stayed full-strength
      // would no longer read as disabled.
      for (final brightness in Brightness.values) {
        final theme = buildHaLoTheme(brightness);
        final scheme = theme.colorScheme;
        Color? at(Set<WidgetState> states) => WidgetStateProperty.resolveAs<TextStyle?>(theme.inputDecorationTheme.floatingLabelStyle, states)?.color;

        // Material's own is `primary`, 2.67:1 on the dark surface.
        expect(at({WidgetState.focused}), scheme.onSurfaceVariant, reason: '$brightness');
        expect(_contrast(at({WidgetState.focused})!, scheme.surface), greaterThanOrEqualTo(4.5), reason: '$brightness');
        expect(at({WidgetState.disabled}), scheme.onSurface.withValues(alpha: 0.38), reason: '$brightness');
        expect(at({WidgetState.error}), scheme.error, reason: '$brightness');
        expect(at({WidgetState.error, WidgetState.focused}), scheme.error, reason: '$brightness');
        expect(at(const {}), scheme.onSurfaceVariant, reason: '$brightness');
      }
    });
  });

  group('haloFocusedBorder (HALO-191)', () {
    // The escape hatch from the trap above: a field that builds its own
    // decoration can't take the fix from the theme, so it passes its own
    // border through this instead.

    /// The border the helper hands a field built under [appTheme], optionally
    /// with [pinned] wrapped around it the way an overlay pins its own Theme.
    /// Keyed per call: re-pumping the same MaterialApp swaps the theme under
    /// its AnimatedTheme, and the first lerp frame still reports the outgoing
    /// brightness (see the poloFieldDecoration test above).
    Future<InputBorder> resolve(WidgetTester tester, InputBorder base, {required ThemeData appTheme, ThemeData? pinned, required String key}) async {
      late InputBorder result;
      Widget probe = Builder(
        builder: (context) {
          result = haloFocusedBorder(base, context);
          return const SizedBox();
        },
      );
      if (pinned != null) probe = Theme(data: pinned, child: probe);
      await tester.pumpWidget(MaterialApp(key: ValueKey(key), theme: appTheme, home: probe));
      return result;
    }

    testWidgets('recolors without reshaping — the whole reason it takes the base border', (tester) async {
      // Returning haloFocusedInputBorder(...) here would satisfy every color
      // assertion below and still be wrong: a rounded search box would collapse
      // to a bare line the moment it took focus, which is exactly what stopped
      // this being a theme slot.
      final rounded = OutlineInputBorder(borderRadius: BorderRadius.circular(8));
      final focused = await resolve(tester, rounded, appTheme: buildHaLoTheme(Brightness.dark), key: 'shape');

      expect(focused, isA<OutlineInputBorder>());
      expect((focused as OutlineInputBorder).borderRadius, rounded.borderRadius);
      // Everything about the shape survives, not just the two fields above.
      expect(focused.copyWith(borderSide: rounded.borderSide), rounded);
    });

    testWidgets('carries the same high-contrast invariant as poloFieldDecoration, in BOTH brightnesses', (tester) async {
      for (final brightness in Brightness.values) {
        final theme = buildHaLoTheme(brightness);
        final border = await resolve(tester, const OutlineInputBorder(), appTheme: theme, key: 'contrast-$brightness');
        final side = border.borderSide;

        // 3:1 is the non-text-contrast floor a focus indicator has to clear.
        // `primary` is 2.67:1 on the dark surface, which is the defect: a
        // field decorated by hand focused dark teal while the one beside it,
        // decorated by poloFieldDecoration, focused white.
        expect(_contrast(side.color, theme.colorScheme.surface), greaterThanOrEqualTo(3.0), reason: '$brightness');
        expect(side.color, isNot(theme.colorScheme.primary), reason: '$brightness');
        // Same restoration as haloFocusedInputBorder: overriding focusedBorder
        // at all drops Material's 2.0 back to a plain BorderSide's 1.0.
        expect(side.width, 3.0, reason: '$brightness');
      }
    });

    testWidgets('follows a PINNED theme, not the app\'s — why this takes a context, not a bool', (tester) async {
      // The onboarding overlay pins itself to the light theme while the app
      // around it may be dark. A brightness resolved above that pin yields
      // white, and a white 2px border on the overlay's white dialog is the
      // focus cue silently disappearing — nothing throws, nothing logs.
      final light = buildHaLoTheme(Brightness.light);
      final border = await resolve(tester, const OutlineInputBorder(), appTheme: buildHaLoTheme(Brightness.dark), pinned: light, key: 'pinned');

      expect(_contrast(border.borderSide.color, light.colorScheme.surface), greaterThanOrEqualTo(3.0));
      expect(border.borderSide.color, isNot(Colors.white));
    });

    testWidgets('actually reaches the canvas — the slot is honored, not just set', (tester) async {
      // A focusedBorder Material declined to use would pass every assertion
      // above while the field on screen still focused teal. This decoration is
      // the app's search fields' shape exactly (rounded 8, no fill).
      final theme = buildHaLoTheme(Brightness.dark);
      final border = OutlineInputBorder(borderRadius: BorderRadius.circular(8));
      final node = FocusNode();
      addTearDown(node.dispose);

      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Scaffold(
            body: Builder(
              builder: (context) {
                return TextField(
                  focusNode: node,
                  decoration: InputDecoration(border: border, focusedBorder: haloFocusedBorder(border, context)),
                );
              },
            ),
          ),
        ),
      );
      node.requestFocus();
      await tester.pumpAndSettle();

      // Rounded, so the border paints as an RRect — a plain rect here would
      // mean the shape was lost on the way to the canvas.
      expect(find.byType(InputDecorator), paints..rrect(color: Colors.white, strokeWidth: 3.0));
      expect(find.byType(InputDecorator), isNot(paints..rrect(color: theme.colorScheme.primary)));
    });
  });

  group('haloInvalidDecoration', () {
    /// [build]'s decoration, built under [theme] — keyed so a second theme
    /// builds a fresh tree rather than lerping into it (see the focus
    /// underline group above).
    Future<(InputDecoration, InputDecoration)> decorate(WidgetTester tester, ThemeData theme, InputDecoration Function(BuildContext) build) async {
      late InputDecoration base;
      late InputDecoration invalid;
      await tester.pumpWidget(
        MaterialApp(
          key: ValueKey(theme),
          theme: theme,
          home: Builder(
            builder: (context) {
              base = build(context);
              invalid = haloInvalidDecoration(context, base, invalid: true);
              return const SizedBox();
            },
          ),
        ),
      );
      return (base, invalid);
    }

    testWidgets('a valid value leaves the decoration untouched', (tester) async {
      late InputDecoration base;
      late InputDecoration result;
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              base = poloFieldDecoration(context, 'Exch');
              result = haloInvalidDecoration(context, base, invalid: false);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(identical(result, base), isTrue);
    });

    testWidgets("the underline is twice the field's idle weight, and its own focus weight while focused", (tester) async {
      // Read off the field, not fixed: Material's 1 and 2 under the house
      // focus underline's 3 would make the invalid field the one whose
      // underline THINS as it takes focus.
      for (final brightness in Brightness.values) {
        final theme = buildHaLoTheme(brightness);
        final (base, invalid) = await decorate(tester, theme, (context) => poloFieldDecoration(context, 'Exch'));
        final idle = invalid.enabledBorder! as UnderlineInputBorder;
        final focused = invalid.focusedBorder! as UnderlineInputBorder;
        expect(idle.borderSide.color, theme.colorScheme.error, reason: '$brightness');
        expect(idle.borderSide.width, 2.0, reason: '$brightness: an unset idle underline is 1');
        expect(focused.borderSide.color, theme.colorScheme.error, reason: '$brightness');
        expect(focused.borderSide.width, base.focusedBorder!.borderSide.width, reason: '$brightness');
        expect(focused.borderSide.width, greaterThan(idle.borderSide.width), reason: '$brightness: focus still reads as focus');
      }

      // A field with heavier borders of its own keeps the proportion.
      final (_, heavy) = await decorate(
        tester,
        buildHaLoTheme(Brightness.light),
        (context) => const InputDecoration(
          enabledBorder: UnderlineInputBorder(borderSide: BorderSide(width: 2)),
          focusedBorder: UnderlineInputBorder(borderSide: BorderSide(width: 4)),
        ),
      );
      expect(heavy.enabledBorder!.borderSide.width, 4.0);
      expect(heavy.focusedBorder!.borderSide.width, 4.0);
    });

    testWidgets("the fill is the error tinted over the field's own, stronger in dark", (tester) async {
      // A share of red that reads on a light fill barely lifts a dark one.
      for (final (brightness, share) in [(Brightness.light, 0.10), (Brightness.dark, 0.20)]) {
        final theme = buildHaLoTheme(brightness);
        // The wash is a token, and a token's opacity is a whole step of 255.
        final wash = theme.colorScheme.error.withAlpha((share * 255).round());

        // Unfilled, the field shows the surface; the tint goes over that.
        final (_, plain) = await decorate(tester, theme, (context) => poloFieldDecoration(context, 'Exch'));
        expect(plain.filled, isTrue, reason: '$brightness');
        expect(plain.fillColor, Color.alphaBlend(wash, theme.colorScheme.surface), reason: '$brightness');

        // Filled, as the logging panel's fields are: the tint goes over that fill.
        const fill = Color(0xFF336699);
        final (_, filled) = await decorate(tester, theme, (context) => const InputDecoration(filled: true, fillColor: fill));
        expect(filled.fillColor, Color.alphaBlend(wash, fill), reason: '$brightness');

        // Filled by the theme around it, as the panel does it.
        final themed = theme.copyWith(inputDecorationTheme: theme.inputDecorationTheme.copyWith(filled: true, fillColor: fill));
        final (_, fromTheme) = await decorate(tester, themed, (context) => const InputDecoration());
        expect(fromTheme.fillColor, Color.alphaBlend(wash, fill), reason: '$brightness');
      }
    });
  });

  // What a theme other than the built-in one changes. Each test alters tokens
  // and reads the theme built from them, so a slot wired to a ColorScheme
  // role or a literal instead of its token keeps the built-in color and fails.
  group('buildHaLoThemeFrom', () {
    ThemeData themed(Map<String, int> changes, {ColorMode mode = ColorMode.light}) => buildHaLoThemeFrom(
      HaloTokens(
        resolveTheme(key: 'test', mode: mode, tokens: {...ham2kThemeTokens, for (final MapEntry(:key, :value) in changes.entries) key: ThemeLiteral(value)}),
      ),
    );
    const one = Color(0xFF123456), two = Color(0xFF654321), three = Color(0xFFABCDEF);

    test('takes its mode, and the colors of its extensions, from the tokens', () {
      final theme = themed({'devMode': 0xFF123456}, mode: ColorMode.dark);
      expect(theme.brightness, Brightness.dark);
      expect(theme.extension<HaloTokens>()!.resolved.mode, ColorMode.dark);
      expect(theme.extension<HaLoColors>()!.devMode, one);
    });

    test('the header, and what sits on it, follow the header tokens', () {
      final theme = themed({'header.background': 0xFF123456, 'header.text': 0xFF654321, 'tab.indicator': 0xFFABCDEF});
      expect(theme.appBarTheme.backgroundColor, one);
      expect(theme.appBarTheme.foregroundColor, two);
      expect(theme.appBarTheme.iconTheme?.color, two);
      expect(theme.appBarTheme.actionsIconTheme?.color, two);
      expect(theme.appBarTheme.titleTextStyle?.color, two);
      expect(theme.tabBarTheme.labelColor, two);
      expect(theme.tabBarTheme.indicatorColor, three);
      expect(theme.tabBarTheme.overlayColor?.resolve({WidgetState.hovered}), two.withValues(alpha: 0.16));

      // A theme that names only the header moves the bars that read as one
      // surface with it, and an unselected tab stays the header's text, dimmed.
      final tokens = HaloTokens.fromTheme(theme);
      expect(theme.tabBarTheme.unselectedLabelColor, const Color(0xB3654321));
      expect(tokens['statusBar.background'], one);
      expect(tokens['statusBar.text'], two);
      expect(tokens['splitter.background'], one);
      expect(tokens['splitter.grip'], two);
    });

    // The stock typography inks every style in Material's own onSurface: a
    // text that names no color (a settings row's title, a markdown body)
    // would stay near-white under a theme whose text is red.
    test('text that names no color of its own takes the text token', () {
      final theme = themed({'text': 0xFF123456}, mode: ColorMode.dark);
      for (final style in [theme.textTheme.bodyMedium, theme.textTheme.titleMedium, theme.textTheme.labelLarge, theme.textTheme.displaySmall]) {
        expect(style?.color, one);
      }
    });

    test('the page ground and the dividers follow their tokens', () {
      final theme = themed({'background': 0xFF123456, 'divider': 0xFF654321});
      expect(theme.scaffoldBackgroundColor, one);
      expect(theme.dividerTheme.color, two);
    });

    // `FilledButton.tonal` reads the same `FilledButtonTheme` as a plain
    // filled button, and a theme style outranks the variant's own defaults:
    // colors set there turn every tonal button in the app into a primary one.
    testWidgets('a tonal button keeps its own colors, apart from a filled one', (tester) async {
      for (final brightness in Brightness.values) {
        final theme = buildHaLoTheme(brightness);
        await tester.pumpWidget(
          MaterialApp(
            key: ValueKey(brightness),
            theme: theme,
            home: Scaffold(
              body: Column(
                children: [
                  FilledButton(onPressed: () {}, child: const Text('Save')),
                  FilledButton.tonal(onPressed: () {}, child: const Text('Sync')),
                ],
              ),
            ),
          ),
        );
        Color? fill(String label) => tester.widget<Material>(find.ancestor(of: find.text(label), matching: find.byType(Material)).first).color;
        expect(fill('Save'), theme.colorScheme.primary, reason: '$brightness');
        expect(fill('Sync'), theme.colorScheme.secondaryContainer, reason: '$brightness');
        expect(fill('Sync'), isNot(fill('Save')), reason: '$brightness');
      }
    });

    test('the accent and the text cursor are separate tokens', () {
      final theme = themed({'accent': 0xFF123456, 'field.cursor': 0xFF654321});
      expect(theme.textButtonTheme.style?.foregroundColor?.resolve(const {}), one);
      expect(theme.outlinedButtonTheme.style?.foregroundColor?.resolve(const {}), one);
      expect(theme.progressIndicatorTheme.color, one);
      expect(theme.textSelectionTheme.cursorColor, two);
      expect(theme.textSelectionTheme.selectionHandleColor, two);
    });

    // The line Material ends up painting under a field, read off its border
    // container: what the theme says and what reaches the canvas part ways
    // wherever Material takes a default of its own instead.
    Future<BorderSide> paintedLine(
      WidgetTester tester,
      ThemeData theme, {
      required String key,
      InputDecoration decoration = const InputDecoration(labelText: 'Call'),
      bool enabled = true,
      bool focused = false,
      bool hovered = false,
      Widget Function(Widget field)? around,
    }) async {
      final Widget field = SizedBox(
        width: 200,
        child: TextField(enabled: enabled, autofocus: focused, decoration: decoration),
      );
      await tester.pumpWidget(
        MaterialApp(
          key: ValueKey(key),
          theme: theme,
          home: Scaffold(body: Center(child: around == null ? field : around(field))),
        ),
      );
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: hovered ? tester.getCenter(find.byType(TextField)) : Offset.zero);
      await tester.pumpAndSettle();
      final container = tester.widget(find.byWidgetPredicate((widget) => widget.runtimeType.toString() == '_BorderContainer'));
      final side = ((container as dynamic).border as InputBorder).borderSide;
      await mouse.removePointer();
      return side;
    }

    testWidgets('a field that inherits its border wears the theme at rest, disabled and focused', (tester) async {
      final theme = themed({'field.border': 0xFF123456, 'field.disabled.border': 0xFF654321, 'field.focused.border': 0xFFABCDEF});
      expect(await paintedLine(tester, theme, key: 'resting'), const BorderSide(color: one));
      expect(await paintedLine(tester, theme, enabled: false, key: 'disabled'), const BorderSide(color: two));
      // As heavy as the app's own fields' focus line, not Material's 2px.
      expect(await paintedLine(tester, theme, focused: true, key: 'focused'), const BorderSide(color: three, width: 3));
      // Disabled outranks the rest, as in Material: a disabled field in error
      // still reads as disabled.
      expect(
        await paintedLine(
          tester,
          theme,
          enabled: false,
          decoration: const InputDecoration(labelText: 'Call', errorText: 'No'),
          key: 'disabled, error',
        ),
        const BorderSide(color: two),
      );
    });

    // Every state but the focused one restates Material's private defaults, so
    // it is held against what Material paints from them: the same field under
    // the same theme with a plain underline, which Material fills in itself. A
    // Material version that changes one of these states parts the two here; a
    // state it adds is not among them, and goes unseen.
    testWidgets("the built-in theme's field line is Material's own in every state but the focused one", (tester) async {
      for (final brightness in Brightness.values) {
        final ours = buildHaLoTheme(brightness);
        final stock = ours.copyWith(inputDecorationTheme: ours.inputDecorationTheme.copyWith(border: const UnderlineInputBorder()));
        const plain = InputDecoration(labelText: 'Call');
        const inError = InputDecoration(labelText: 'Call', errorText: 'No');
        final states = <String, ({InputDecoration decoration, bool enabled, bool focused, bool hovered})>{
          'resting': (decoration: plain, enabled: true, focused: false, hovered: false),
          'hovered': (decoration: plain, enabled: true, focused: false, hovered: true),
          'disabled': (decoration: plain, enabled: false, focused: false, hovered: false),
          'error': (decoration: inError, enabled: true, focused: false, hovered: false),
          'error, hovered': (decoration: inError, enabled: true, focused: false, hovered: true),
          'error, focused': (decoration: inError, enabled: true, focused: true, hovered: false),
        };
        final lines = <BorderSide>{};
        for (final MapEntry(key: name, value: (:decoration, :enabled, :focused, :hovered)) in states.entries) {
          final a = await paintedLine(
            tester,
            ours,
            decoration: decoration,
            enabled: enabled,
            focused: focused,
            hovered: hovered,
            key: '$brightness $name ours',
          );
          final b = await paintedLine(
            tester,
            stock,
            decoration: decoration,
            enabled: enabled,
            focused: focused,
            hovered: hovered,
            key: '$brightness $name stock',
          );
          expect(a, b, reason: '$brightness, $name');
          lines.add(a);
        }
        // The states are told apart at all: a probe that read one border for
        // every state would pass the comparison above with nothing compared.
        expect(lines, hasLength(states.length), reason: '$brightness');
      }
    });

    // Material paints a border that resolves by state as it is, ahead of the
    // line it draws for a filled field. A filled field left on the theme's
    // border wears the unfilled line: another color at rest, and 12% where its
    // own is 38% when disabled, as the logging fields are on a closed log.
    testWidgets("a filled field keeps Material's filled line, under the theme's state-resolving border", (tester) async {
      // Compared as eight-bit colors: Material rounds its opacities to them.
      for (final brightness in Brightness.values) {
        final theme = buildHaLoTheme(brightness);
        final scheme = theme.colorScheme;
        final filled = haloFilledDecoration(const InputDecoration(labelText: 'Call'), scheme.surface);

        expect(
          (await paintedLine(tester, theme, decoration: filled, key: '$brightness filled resting')).color.toARGB32(),
          scheme.onSurfaceVariant.toARGB32(),
          reason: '$brightness',
        );
        expect(
          (await paintedLine(tester, theme, decoration: filled, enabled: false, key: '$brightness filled disabled')).color.toARGB32(),
          scheme.onSurface.withValues(alpha: 0.38).toARGB32(),
          reason: '$brightness',
        );
        // The trap itself: filled, and left on the theme's border.
        expect(
          (await paintedLine(
            tester,
            theme,
            decoration: const InputDecoration(labelText: 'Call', filled: true),
            enabled: false,
            key: '$brightness inheriting',
          )).color.toARGB32(),
          scheme.onSurface.withValues(alpha: 0.12).toARGB32(),
          reason: '$brightness: a filled field on the theme border wears the unfilled line, which is why none may inherit it',
        );
        // The logging panel fills every field under it from its own theme.
        expect(
          (await paintedLine(
            tester,
            theme,
            enabled: false,
            around: (field) => LoggingPanelTheme(accentTheme: theme, child: field),
            key: '$brightness logging panel',
          )).color.toARGB32(),
          scheme.onSurface.withValues(alpha: 0.38).toARGB32(),
          reason: '$brightness: a closed log\'s fields',
        );
        // An invalid value fills the field it marks.
        late InputDecoration invalid;
        await tester.pumpWidget(
          MaterialApp(
            key: ValueKey('$brightness invalid'),
            theme: theme,
            home: Builder(
              builder: (context) {
                invalid = haloInvalidDecoration(context, const InputDecoration(labelText: 'Call'), invalid: true);
                return const SizedBox();
              },
            ),
          ),
        );
        expect(
          (await paintedLine(tester, theme, decoration: invalid, enabled: false, key: '$brightness invalid, disabled')).color.toARGB32(),
          scheme.onSurface.withValues(alpha: 0.38).toARGB32(),
          reason: '$brightness',
        );
      }
    });

    // The exchange row squares the corners of the border it finds, theme's
    // included. The inherited `copyWith` hands back a plain underline, which
    // Material repaints from its own defaults, and the inherited equality
    // calls any two of these the same border.
    test("the theme's field border keeps resolving when reshaped, and is not another theme's", () {
      final border = themed({'field.border': 0xFF123456}).inputDecorationTheme.border! as UnderlineInputBorder;
      final squared = border.copyWith(borderRadius: BorderRadius.zero);
      expect(
        WidgetStateProperty.resolveAs<InputBorder>(squared, const {}),
        const UnderlineInputBorder(
          borderSide: BorderSide(color: one),
          borderRadius: BorderRadius.zero,
        ),
      );
      expect(border, isNot(themed({'field.border': 0xFF654321}).inputDecorationTheme.border));
      expect(
        border.copyWith(borderSide: const BorderSide(color: three)),
        isNot(isA<WidgetStateProperty<InputBorder>>()),
        reason: 'given a side, it is that side',
      );
    });

    test("a focused stock field's label is the theme's", () {
      final style = themed({'field.focused.label': 0xFF123456, 'accent': 0xFF654321}).inputDecorationTheme.floatingLabelStyle;
      expect(WidgetStateProperty.resolveAs<TextStyle?>(style, {WidgetState.focused})?.color, one);
    });

    test('fields are unfilled until a theme gives one of their states a ground', () {
      // `filled` is more than a color: it changes a field's default padding
      // and paints its hover, so the built-in theme must leave it off.
      for (final brightness in Brightness.values) {
        final fields = buildHaLoTheme(brightness).inputDecorationTheme;
        expect(fields.filled, isFalse, reason: '$brightness');
        expect(fields.fillColor, isNull, reason: '$brightness');
      }

      final fields = themed({'field.focused.background': 0xFF123456, 'field.disabled.background': 0xFF654321}).inputDecorationTheme;
      expect(fields.filled, isTrue);
      Color? fill(Set<WidgetState> states) => WidgetStateProperty.resolveAs<Color?>(fields.fillColor, states);
      expect(fill({WidgetState.focused}), one);
      expect(fill({WidgetState.disabled}), two);
      expect(fill(const {}), const Color(0x00000000));
    });

    testWidgets("the app's own fields wear the theme by state: label and focused line", (tester) async {
      final theme = themed({
        'field.label': 0xFF123456,
        'field.focused.label': 0xFF654321,
        'field.disabled.label': 0xFFABCDEF,
        'field.focused.border': 0xFF0A0B0C,
      });
      late InputDecoration plain, tinted;
      late InputBorder boxed;
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Builder(
            builder: (context) {
              plain = poloFieldDecoration(context, 'Call');
              tinted = poloFieldDecoration(context, 'Call', labelColor: const Color(0xFF00FF00));
              boxed = haloFocusedBorder(const OutlineInputBorder(), context);
              return const SizedBox();
            },
          ),
        ),
      );
      Color? label(InputDecoration decoration, Set<WidgetState> states) =>
          WidgetStateProperty.resolveAs<TextStyle?>(decoration.floatingLabelStyle, states)?.color;

      expect(label(plain, const {}), one);
      expect(label(plain, {WidgetState.focused}), two);
      expect(label(plain, {WidgetState.disabled}), three);
      expect(label(plain, {WidgetState.disabled, WidgetState.focused}), three);
      expect(plain.focusedBorder?.borderSide.color, const Color(0xFF0A0B0C));
      expect(boxed.borderSide.color, const Color(0xFF0A0B0C));

      // A caller's own label color is chosen against the caller's ground, and
      // a theme's state colors laid over it would be chosen against another.
      for (final states in [
        const <WidgetState>{},
        {WidgetState.focused},
        {WidgetState.disabled},
      ]) {
        expect(label(tinted, states), const Color(0xFF00FF00), reason: '$states');
      }
    });

    testWidgets("an invalid field is marked in the theme's field error", (tester) async {
      late InputDecoration invalid;
      await tester.pumpWidget(
        MaterialApp(
          theme: themed({'field.error': 0xFF123456}),
          home: Builder(
            builder: (context) {
              invalid = haloInvalidDecoration(context, poloFieldDecoration(context, 'Exch'), invalid: true);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(invalid.enabledBorder?.borderSide.color, one);
      expect(invalid.focusedBorder?.borderSide.color, one);
    });
  });

  group('haloDialogConstraints', () {
    // The header clearance is the desktop rule; a test runs as Android by
    // default, where the cap is the plain mobile margin instead.
    final desktop = TargetPlatformVariant.only(TargetPlatform.macOS);

    // Captures the constraints plus the screen/header heights the helper saw,
    // so expectations derive from the same MediaQuery rather than hardcoded
    // numbers. [size] overrides the window via MediaQuery directly.
    Future<(BoxConstraints, double, double)> measure(WidgetTester tester, {Size? size}) async {
      late BoxConstraints constraints;
      late double screenHeight;
      late double headerHeight;
      Widget probe = Builder(
        builder: (context) {
          constraints = haloDialogConstraints(context);
          screenHeight = MediaQuery.sizeOf(context).height;
          headerHeight = Theme.of(context).appBarTheme.toolbarHeight ?? kToolbarHeight;
          return const SizedBox.shrink();
        },
      );
      if (size != null) {
        probe = MediaQuery(
          data: MediaQueryData(size: size),
          child: probe,
        );
      }
      await tester.pumpWidget(MaterialApp(theme: buildHaLoTheme(Brightness.light), home: probe));
      return (constraints, screenHeight, headerHeight);
    }

    testWidgets('caps width at 30% over a pane and leaves the header less the overlap at each end', (tester) async {
      final (constraints, screenHeight, headerHeight) = await measure(tester);

      expect(constraints.maxWidth, maxDialogWidth);
      expect(maxDialogWidth, idealPaneWidth * 1.3);
      expect(constraints.maxHeight, screenHeight - 2 * (headerHeight - dialogHeaderOverlap));
    }, variant: desktop);

    testWidgets('never goes negative on a window shorter than the header clearance', (tester) async {
      // No native min-size floor on web/Linux, and a large font scale divides
      // the logical height further — negative constraints would assert.
      final (constraints, _, _) = await measure(tester, size: const Size(400, 40));
      expect(constraints.maxHeight, 0.0);
    }, variant: desktop);
  });

  group('HaLoColors', () {
    test('compares by value, so a theme rebuilt around a fresh copy reads as unchanged', () {
      // ThemeData's own equality compares its extensions with ==. Without
      // this, a theme copied around a fresh HaLoColors on every build makes
      // `Theme` notify every dependent under it each time.
      final a = HaLoColors.light.copyWith(devMode: HaLoColors.light.alert);
      final b = HaLoColors.light.copyWith(devMode: HaLoColors.light.alert);
      expect(a, equals(b));
      expect(a.hashCode, b.hashCode);
      expect(a, isNot(equals(HaLoColors.light)));
      expect(a.copyWith(bands: {...a.bands, '2m': const Color(0xFF123456)}), isNot(equals(a)), reason: 'the band map is part of the value');

      final theme = buildHaLoTheme(Brightness.light);
      final colors = theme.extension<HaLoColors>()!;
      ThemeData copied() => theme.copyWith(extensions: [colors.copyWith(devMode: colors.alert)]);
      expect(copied(), equals(copied()));
    });
  });
}
