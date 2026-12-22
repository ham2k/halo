// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The layout edit's keys on Home, where the edit shares the screen with
// things a panel never is: Quick Lookup, chrome outside the dock that keeps
// the keyboard while the panes give it up, and the other Home destinations,
// which cover Home inside its own route and leave its edit open underneath.
// Escape and the back belong to what the operator is looking at.

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/views/home_navigation_rail.dart';
import 'package:ham2k_logger/views/home_view.dart';

import '../support/halo_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final layout = AppLocale.en.buildSync().operation.layout;
  final home = AppLocale.en.buildSync().home;

  Future<HaLoServices> pumpHome(WidgetTester tester) async {
    final services = (await makeHaLoServices()).services;
    // Wide enough for the rail, which is what puts the layout button in
    // Home's header.
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    addTearDown(() => homeRail.destination = HomeDestination.operations);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: HomeRailShell(
            services: services,
            routes: HomeView(services: services),
          ),
        ),
      ),
    );
    await settleFrames(tester);
    return services;
  }

  /// Home's chained timers (the FAB settle deadline, the first-run nudge)
  /// assert as pending unless they are let run out.
  Future<void> endOfTest(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(seconds: 6));
    }
  }

  Future<void> startEditing(WidgetTester tester) async {
    await tester.tap(find.descendant(of: find.byType(AppBar), matching: find.widgetWithIcon(IconButton, MdiIcons.viewDashboard)));
    await settleFrames(tester);
    expect(find.text(layout.editingLayout), findsOneWidget, reason: 'sanity: editing');
  }

  Future<void> systemBack(WidgetTester tester) => tester.binding.defaultBinaryMessenger.handlePlatformMessage(
    'flutter/navigation',
    const JSONMethodCodec().encodeMethodCall(const MethodCall('popRoute')),
    (_) {},
  );

  testWidgets("Escape in Quick Lookup clears the field, and leaves Home's edit alone", (tester) async {
    await pumpHome(tester);
    await startEditing(tester);
    final lookup = find.widgetWithText(TextField, home.quickLookup);
    await tester.tap(lookup);
    await tester.enterText(lookup, 'K1ABC');
    await settleFrames(tester);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await settleFrames(tester);

    expect(tester.widget<TextField>(lookup).controller!.text, isEmpty, reason: "the field's own Escape");
    expect(find.text(layout.editingLayout), findsOneWidget, reason: 'one press, one meaning: clearing a lookup is not discarding a layout');
    await endOfTest(tester);
  });

  testWidgets("with another destination over Home, Escape and the back are that destination's", (tester) async {
    await pumpHome(tester);
    await startEditing(tester);

    homeRail.destination = HomeDestination.settings;
    await settleFrames(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await settleFrames(tester);
    await systemBack(tester);
    await settleFrames(tester);

    expect(homeRail.destination, HomeDestination.operations, reason: "the back left Settings, as it does without an edit under it");
    expect(find.text(layout.editingLayout), findsOneWidget, reason: 'the edit the operator could not see is as they left it');
    await endOfTest(tester);
  });
}
