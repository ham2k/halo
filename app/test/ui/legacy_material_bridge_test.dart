// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The packages still built on the framework's own Material (flutter_map,
// qr_flutter, …) read its `Theme` and `MaterialLocalizations`, which are
// different types from the app's `material_ui` ones. The app's root hands
// them across; the test harnesses pump a bare MaterialApp without it, so
// only a test of the app itself sees it go.

// ignore: deprecated_member_use -- what the bridge hands across is what is tested
import 'package:flutter/material.dart' as legacy show Theme, MaterialLocalizations, Localizations;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ham2k_logger/config/release_notes.dart';
import 'package:ham2k_logger/config/tester_notes.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';

import '../support/halo_test_support.dart';

void main() {
  // Without it, such a widget draws in a default light theme in a dark app,
  // and one that builds a menu (a right-click on selectable text) finds no
  // localizations and fails.
  testWidgets("the app's content hands the framework's own Material its theme and localizations", (tester) async {
    SharedPreferences.setMockInitialValues({});
    setReleaseNotesForTesting(const []);
    setTesterNotesForTesting(const []);
    final HaLoHarness(:services) = await makeHaLoServices(prefs: null);
    await services.settings.setThemeMode(ThemeMode.dark);

    await tester.pumpWidget(TranslationProvider(child: HaLoApp(services: services)));
    await tester.pumpAndSettle();

    // Asserted inside the app's content, below the navigator, where those
    // widgets are drawn: a bridge placed beside the navigator misses them.
    final inside = tester.element(find.byType(Scaffold).first);
    expect(legacy.Theme.of(inside).brightness, Brightness.dark);
    expect(legacy.Localizations.of<legacy.MaterialLocalizations>(inside, legacy.MaterialLocalizations), isNotNull);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });
}
