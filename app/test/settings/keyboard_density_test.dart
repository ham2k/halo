// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The on-screen keyboard counts against the height the density ladder sees,
// but only for the route that owns it: the app root keeps the window's rung
// (the header, and every route behind a dialog) and publishes the keyboard's
// position beside it, blended between the two rungs while it slides. Driven through the REAL HaLoApp, since the rungs are resolved in
// its private window wrapper.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ham2k_logger/config/release_notes.dart';
import 'package:ham2k_logger/config/tester_notes.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';

import '../support/halo_test_support.dart';

/// Desktop, so the heights below are not divided by the mobile base scale.
final _desktop = TargetPlatformVariant.only(TargetPlatform.macOS);

void main() {
  testWidgets('the keyboard position follows the keyboard between rungs, holds through the suggestion bar, and leaves the app rung alone', (tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    setReleaseNotesForTesting(const []);
    setTesterNotesForTesting(const []);
    final HaLoHarness(:services) = await makeHaLoServices(prefs: null);
    await tester.pumpWidget(TranslationProvider(child: HaLoApp(services: services)));
    await tester.pumpAndSettle();

    BuildContext root() => tester.element(find.byType(Navigator).first);
    final header = Theme.of(root()).appBarTheme.toolbarHeight;

    Future<void> keyboard(double height) async {
      tester.view.viewInsets = FakeViewPadding(bottom: height);
      await tester.pump();
    }

    double keyboardPosition() => KeyboardDensityScope.maybeOf(root())!;
    final normal = LayoutDensity.normal.index.toDouble();
    final dense = LayoutDensity.dense.index.toDouble();

    expect(LayoutDensity.of(root()), LayoutDensity.normal);
    expect(keyboardPosition(), normal);

    // 900 − 300 = 600: the dense band.
    await keyboard(300);
    expect(keyboardPosition(), dense);
    // The trap: the app's rung following the keyboard re-lays out every
    // route behind a dialog and drops the header under a phone's 48pt.
    expect(LayoutDensity.of(root()), LayoutDensity.normal);
    expect(Theme.of(root()).appBarTheme.toolbarHeight, header);

    // 900 − 240 = 660 would be normal again. The inset shrinks like this as
    // the iOS suggestion bar goes between fields: following it would flip
    // the panel's fields back and forth on every Tab.
    await keyboard(240);
    expect(keyboardPosition(), dense);

    // Halfway down, halfway between: the layout moves with the keyboard
    // rather than jumping when it is gone.
    await keyboard(150);
    final halfway = keyboardPosition();
    expect(halfway, allOf(greaterThan(dense), lessThan(normal)));
    // Every change of position rebuilds the whole route, so it moves in a few
    // steps rather than with every frame of the slide: blended per frame, the
    // rebuilds alone drop the slide well under the display's frame rate.
    await keyboard(155);
    expect(keyboardPosition(), halfway);
    await keyboard(0);
    expect(keyboardPosition(), normal);

    // The next keyboard is expected at the last one's height, so it blends
    // on the way up too instead of stepping when it crosses a band.
    await keyboard(150);
    expect(keyboardPosition(), allOf(greaterThan(dense), lessThan(normal)));

    // One that stops there — shorter than the last — is re-measured once it
    // rests, rather than leaving the layout between two rungs.
    await tester.pump(const Duration(seconds: 1));
    expect(keyboardPosition(), normal);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  }, variant: _desktop);

  testWidgets('a keyboard that comes to rest short of the expected height is re-measured, and the last one is still remembered', (tester) async {
    // 680 is normal; 680 − 400 is densest; 680 − 200 and 680 − 50 are dense.
    tester.view.physicalSize = const Size(1280, 680);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    setReleaseNotesForTesting(const []);
    setTesterNotesForTesting(const []);
    final HaLoHarness(:services) = await makeHaLoServices(prefs: null);
    await tester.pumpWidget(TranslationProvider(child: HaLoApp(services: services)));
    await tester.pumpAndSettle();

    BuildContext root() => tester.element(find.byType(Navigator).first);
    double keyboardPosition() => KeyboardDensityScope.maybeOf(root())!;
    Future<void> keyboard(double height) async {
      tester.view.viewInsets = FakeViewPadding(bottom: height);
      await tester.pump();
    }

    final densest = LayoutDensity.densest.index.toDouble();
    final dense = LayoutDensity.dense.index.toDouble();
    final normal = LayoutDensity.normal.index.toDouble();

    // An IME switching to a shorter panel, within one showing. Re-measured
    // from its tallest inset rather than from where it rests, the route stays
    // between rungs and the re-measure repeats for as long as it is up.
    await keyboard(400);
    expect(keyboardPosition(), densest);
    await keyboard(200);
    await tester.pump(const Duration(seconds: 1));
    expect(keyboardPosition(), dense);
    await keyboard(0);

    // An iPad's shortcut bar after an on-screen keyboard: under a fifth of
    // the expected height, which reads as the window's rung until it rests.
    await keyboard(50);
    expect(keyboardPosition(), normal);
    await tester.pump(const Duration(seconds: 1));
    expect(keyboardPosition(), dense);
    await keyboard(0);

    // A hide whose last few points linger long enough to be re-measured must
    // not become the next keyboard's expected height, or that keyboard steps
    // instead of blending.
    await keyboard(400);
    await keyboard(3);
    await tester.pump(const Duration(seconds: 1));
    await keyboard(0);
    await keyboard(200);
    expect(keyboardPosition(), allOf(greaterThan(densest), lessThan(normal)));

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  }, variant: _desktop);

  testWidgets('the blend spans the whole stretch it is documented to, and rebuilds for anything else do not hold off the re-measure', (tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    setReleaseNotesForTesting(const []);
    setTesterNotesForTesting(const []);
    final HaLoHarness(:services) = await makeHaLoServices(prefs: null);
    await tester.pumpWidget(TranslationProvider(child: HaLoApp(services: services)));
    await tester.pumpAndSettle();

    BuildContext root() => tester.element(find.byType(Navigator).first);
    double keyboardPosition() => KeyboardDensityScope.maybeOf(root())!;
    Future<void> keyboard(double height) async {
      tester.view.viewInsets = FakeViewPadding(bottom: height);
      await tester.pump();
    }

    final dense = LayoutDensity.dense.index.toDouble();
    final normal = LayoutDensity.normal.index.toDouble();

    // 900 − 300 is dense; the next keyboard is expected at 300.
    await keyboard(300);
    await keyboard(0);

    // Rounded to the nearest step, the blend leaves the window's rung half a
    // step late and reaches the keyboard's half a step early — and a keyboard
    // resting in that early stretch is never re-measured, since it already
    // reads as at rest.
    await keyboard(48);
    expect(keyboardPosition(), lessThan(normal), reason: 'past 15% of the expected height, the blend has begun');
    await keyboard(222);
    expect(keyboardPosition(), greaterThan(dense), reason: 'short of 75%, the blend is not over');
    await keyboard(225);
    expect(keyboardPosition(), dense);
    await keyboard(300);
    await keyboard(0);

    // A keyboard resting halfway, while settings changes keep rebuilding the
    // root more often than the re-measure waits: restarted by each rebuild,
    // the re-measure never comes and the route stays between rungs.
    await keyboard(150);
    expect(keyboardPosition(), allOf(greaterThan(dense), lessThan(normal)));
    for (var i = 0; i < 4; i++) {
      await services.settings.setUseCompactFileNames(i.isEven);
      await tester.pump(const Duration(milliseconds: 300));
    }
    expect(keyboardPosition(), normal);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  }, variant: _desktop);
}
