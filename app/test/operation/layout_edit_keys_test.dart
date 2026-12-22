// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The keys out of a layout edit, through the real operation view: Escape and
// the system back discard it, ⌘S (Ctrl+S off a Mac) saves it, and none of
// them reaches past what stands in front of the edit — the Add a Panel
// sheet, or a transmission Escape stops (docs/design/layouts.md § The edit
// is a draft).

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/app_shell/system_back.dart';
import 'package:ham2k_logger/views/dock_host.dart' show saveLayoutEditOnScreen;
import 'package:ham2k_logger/views/operation/layout_sheet.dart';
import 'package:ham2k_logger/views/operation_view.dart';

import '../support/halo_test_support.dart';

void main() {
  final t = AppLocale.en.buildSync().operation.layout;
  final tabs = AppLocale.en.buildSync().operation.tabs;

  /// Whether a back reached the platform as leaving the app.
  late List<MethodCall> platformCalls;

  Future<HaLoServices> pumpOperation(WidgetTester tester, {bool withRadio = false}) async {
    platformCalls = [];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      platformCalls.add(call);
      return null;
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));
    final HaLoHarness(:services, :settings) = await makeHaLoServices();
    await settings.setProfileOperatorCall(SettingsService.defaultProfileId, 'KI2D');
    await settings.recordOnboardingShown(OnboardingFlows.operationSheet);
    if (withRadio) {
      final node = await services.cat.addNode(typeKey: 'placeholder-radio', name: 'Bench Rig', config: placeholderRadioModel.variants.single.defaultConfig);
      await tester.runAsync(() => services.cat.connect(node.uuid));
      services.radio.setVfo('vfoA', freq: 14030, mode: 'CW');
    }
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final operation = await services.operations.create(stationCall: 'KI2D');
    systemBack.attach();
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          onNavigationNotification: systemBack.onNavigationNotification,
          home: OperationView(services: services, operationUuid: operation.uuid),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return services;
  }

  /// The view's drift subscriptions schedule their cleanup on a timer, which
  /// the framework reports as a leak unless it is allowed to run — and so do
  /// the radio's, so it is disconnected first.
  Future<void> unmount(WidgetTester tester, HaLoServices services) async {
    await tester.runAsync(() async {
      for (final node in services.cat.nodes) {
        await services.cat.disconnect(node.uuid);
      }
    });
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  }

  Future<void> startEditing(WidgetTester tester) async {
    await tester.tap(find.widgetWithIcon(IconButton, MdiIcons.viewDashboard));
    await tester.pumpAndSettle();
  }

  bool editing() => find.text(t.editingLayout).evaluate().isNotEmpty;

  /// Drops the pane named [tabLabel] on the dock's delete target: the only
  /// way a pane leaves, and an edit a discard has to undo.
  Future<void> dragToDelete(WidgetTester tester, String tabLabel) async {
    final gesture = await tester.startGesture(tester.getCenter(find.text(tabLabel).first));
    await gesture.moveBy(const Offset(0, 90));
    await tester.pump();
    await gesture.moveTo(tester.getCenter(find.byIcon(MdiIcons.trashCanOutline)));
    await tester.pump();
    await gesture.up();
    await tester.pumpAndSettle();
  }

  Future<void> pressSave(WidgetTester tester) async {
    final modifier = isApplePlatform() ? LogicalKeyboardKey.metaLeft : LogicalKeyboardKey.controlLeft;
    await tester.sendKeyDownEvent(modifier);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyS);
    await tester.sendKeyUpEvent(modifier);
    await tester.pumpAndSettle();
  }

  testWidgets('Escape discards the edit, as Discard does', (tester) async {
    final services = await pumpOperation(tester);
    await startEditing(tester);
    await dragToDelete(tester, tabs.info);
    expect(find.text(tabs.info), findsNothing);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();

    expect(editing(), isFalse);
    expect(find.text(tabs.info), findsOneWidget, reason: 'the pane the edit dropped is back');
    expect(services.settings.layoutData(LayoutKeys.operationDock), isNull, reason: 'a discard writes nothing');
    await unmount(tester, services);
  });

  // The modifier is the platform's: ⌘ where the keyboard has one, Ctrl
  // elsewhere. Asked for one everywhere, a Mac's ⌘S or a PC's Ctrl+S would
  // be a key that does nothing.
  testWidgets('⌘S, Ctrl+S off a Mac, saves the edit, as Save does', (tester) async {
    final services = await pumpOperation(tester);
    await startEditing(tester);
    await dragToDelete(tester, tabs.info);

    await pressSave(tester);

    expect(editing(), isFalse);
    expect(DockNode.fromJson(services.settings.layoutData(LayoutKeys.operationDock))!.collectModules(), ['logging', 'spots', 'map']);
    await unmount(tester, services);
  }, variant: const TargetPlatformVariant({TargetPlatform.android, TargetPlatform.macOS}));

  // An iPad's UIKit takes ⌘S before it is a key event, and sends it as a
  // native key command (AppDelegate.swift); the key handler never hears it.
  testWidgets("an iPad's ⌘S, arriving as a key command, saves the edit on screen", (tester) async {
    final services = await pumpOperation(tester);
    await startEditing(tester);
    await dragToDelete(tester, tabs.info);

    saveLayoutEditOnScreen();
    await tester.pumpAndSettle();

    expect(editing(), isFalse);
    expect(DockNode.fromJson(services.settings.layoutData(LayoutKeys.operationDock))!.collectModules(), ['logging', 'spots', 'map']);
    await unmount(tester, services);
  });

  testWidgets('outside an edit, Escape and ⌘S leave the layout alone', (tester) async {
    final services = await pumpOperation(tester);
    await startEditing(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(editing(), isFalse);

    await pressSave(tester);
    expect(services.settings.layoutData(LayoutKeys.operationDock), isNull, reason: 'a save chord after the edit ended saves nothing');
    await unmount(tester, services);
  });

  // The sheet is a route over the view, and the keyboard is the front
  // route's: an Escape meant to close it must not also throw away the edit
  // under it.
  testWidgets('Escape closes the Add a Panel sheet over an edit, and only the sheet', (tester) async {
    final services = await pumpOperation(tester);
    await startEditing(tester);
    await dragToDelete(tester, tabs.info);
    await tester.tap(find.widgetWithIcon(IconButton, MdiIcons.plus));
    await tester.pumpAndSettle();
    expect(find.byType(LayoutSheet), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();

    expect(find.byType(LayoutSheet), findsNothing);
    expect(editing(), isTrue, reason: 'the edit under the sheet goes on');
    expect(find.text(tabs.info), findsNothing, reason: 'with what it had done');
    await unmount(tester, services);
  });

  // At the first route, a back nothing refuses leaves the app — taking the
  // edit, and the operator, with it.
  testWidgets('the system back discards the edit, and stays in the view', (tester) async {
    final services = await pumpOperation(tester);
    await startEditing(tester);
    // With nothing refusing the pop, a predictive back never reaches the app
    // at all: the system leaves it, and no handler below gets a say.
    final dockPopScope = find.ancestor(of: find.byType(DockLayoutView), matching: find.byType(PopScope)).first;
    expect(tester.widget<PopScope>(dockPopScope).canPop, isFalse, reason: 'the edit refuses the pop, which tells the system the app takes the back');
    await dragToDelete(tester, tabs.info);

    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      'flutter/navigation',
      const JSONMethodCodec().encodeMethodCall(const MethodCall('popRoute')),
      (_) {},
    );
    await tester.pumpAndSettle();

    expect(platformCalls.where((c) => c.method == 'SystemNavigator.pop'), isEmpty, reason: "the back was the edit's, not the app's");
    expect(find.byType(OperationView), findsOneWidget);
    expect(editing(), isFalse);
    expect(find.text(tabs.info), findsOneWidget);
    await unmount(tester, services);
  });

  // Escape stops a transmission before it does anything else (cat.md), and
  // the keyer hears it from a handler the view added before the edit began.
  // Read the other way round, the press that stops a CQ would also throw
  // away the operator's layout.
  testWidgets('an Escape that stops a transmission does only that', (tester) async {
    final services = await pumpOperation(tester, withRadio: true);
    await startEditing(tester);
    await dragToDelete(tester, tabs.info);
    services.cat.sendCw('CQ CQ TEST');
    await tester.pump();
    expect(services.cat.operatorKeyer.cwSending, isTrue, reason: 'sanity: something to stop');

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump();
    expect(services.cat.operatorKeyer.cwSending, isFalse);
    expect(editing(), isTrue, reason: 'the press that stopped the CQ is spent');

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(editing(), isFalse, reason: 'the next one, with nothing to stop, discards');
    await unmount(tester, services);
  }, timeout: const Timeout(Duration(seconds: 60)));
}
