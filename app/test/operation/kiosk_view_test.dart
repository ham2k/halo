// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The window in kiosk mode (docs/design/kiosk.md). The traps: a home view
// still under the operation for a back key to reach; a page some code nobody
// thought of pushes over it; a header still offering the exports; an owner
// with the PIN and no way to give it; and a dialog that closes what is under
// it as the kiosk goes.

import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:drift/drift.dart' show Variable;
import 'package:flutter/services.dart' show SystemChannels;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart' show HaloDialog, MdiIcons, NoticeStack, SecretTextField;
import 'package:ham2k_logger/config/experiments.dart' show kKioskExperiment;
import 'package:ham2k_logger/config/navigation.dart';
import 'package:ham2k_logger/services/cat/equipment.dart' show kCategoryAntenna;
import 'package:ham2k_logger/services/command_actions.dart';
import 'package:ham2k_logger/services/error_reporting_service.dart';
import 'package:ham2k_logger/services/halo_services.dart';
import 'package:ham2k_logger/services/panel_service.dart' show PanelDefinition;
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/shared_operations_service.dart';
import 'package:ham2k_logger/services/status_bar_service.dart' show StatusBarAction;
import 'package:ham2k_logger/views/app_shell/home_rail_state.dart';
import 'package:ham2k_logger/views/app_shell/kiosk_home.dart';
import 'package:ham2k_logger/views/app_shell/status_bar_overlay.dart';
import 'package:ham2k_logger/views/command_dialog.dart';
import 'package:ham2k_logger/views/dock_host.dart';
import 'package:ham2k_logger/views/home_view.dart';
import 'package:ham2k_logger/views/kiosk_start_dialog.dart';
import 'package:ham2k_logger/views/operation/activities_view.dart';
import 'package:ham2k_logger/views/operation/log_find_bar.dart' show findMenuItemLabel;
import 'package:ham2k_logger/views/operation/panel_settings.dart';
import 'package:ham2k_logger/views/operation/remote_screen/remote_screen_picker.dart';
import 'package:ham2k_logger/views/operation/website/website_panel.dart';
import 'package:ham2k_logger/views/operation_view.dart';
import 'package:ham2k_logger/views/sheet_header_dots.dart';
import 'package:ham2k_logger/views/station_panel.dart' show addEquipmentFromPicker;
import 'package:material_ui/material_ui.dart';

import '../support/halo_test_support.dart';

void main() {
  late HaLoServices services;
  late Operation operation;

  Future<void> open(WidgetTester tester, {double width = 1400}) async {
    tester.view.physicalSize = Size(width, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final HaLoHarness(services: made, :settings) = await makeHaLoServices();
    services = made;
    await settings.setProfileOperatorCall(SettingsService.defaultProfileId, 'KI2D');
    await settings.recordOnboardingShown(OnboardingFlows.operationSheet);
    services.db.recordMaker = () => (deviceTag: 'a' * 32, accountTag: 'b' * 32);
    operation = await services.operations.createFromData({'stationCall': 'N0DEV', 'userTitle': 'Field Day'});
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          navigatorKey: navigatorKey,
          navigatorObservers: [homeRouteObserver, KioskRouteGuard()],
          home: KioskHome(services: services),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> lock(WidgetTester tester, {bool canLog = true}) async {
    await services.kiosk.start(pin: '2468', operationUuid: operation.uuid, canLog: canLog);
    await tester.pumpAndSettle();
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  }

  Finder inDialog(Finder finder) => find.descendant(of: find.byType(HaloDialog), matching: finder);

  // On Android it closes the app from the first route, and a closed kiosk is
  // an open device.
  testWidgets('Back leaves the app from the home view and never from a kiosk', (tester) async {
    await open(tester);
    var left = 0;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'SystemNavigator.pop') left++;
      return null;
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));
    await tester.binding.handlePopRoute();
    expect(left, 1);
    await lock(tester);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(left, 1);
    expect(find.byType(OperationView), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('starting takes the owner\'s pages down and leaves the operation with nothing under it', (tester) async {
    await open(tester);
    navigatorKey.currentState!.push(MaterialPageRoute<void>(builder: (_) => const Text('settings')));
    await tester.pumpAndSettle();
    await lock(tester);
    expect(find.text('settings', skipOffstage: false), findsNothing);
    expect(find.byType(HomeView, skipOffstage: false), findsNothing);
    expect(find.byType(OperationView), findsOneWidget);
    expect(navigatorKey.currentState!.canPop(), isFalse);
    await unmount(tester);
  });

  testWidgets('a page pushed over it, or put in its place, does not stay', (tester) async {
    await open(tester);
    await lock(tester);
    navigatorKey.currentState!.push(MaterialPageRoute<void>(builder: (_) => const Text('elsewhere')));
    await tester.pumpAndSettle();
    expect(find.text('elsewhere', skipOffstage: false), findsNothing);
    expect(find.byType(OperationView), findsOneWidget);
    await unmount(tester);
  });

  for (final width in [1400.0, 420.0]) {
    testWidgets('the header at $width: Tools, reset, and the lock last against the edge', (tester) async {
      await open(tester, width: width);
      await lock(tester);
      final lockIcon = find.byIcon(MdiIcons.lock);
      final x = [
        for (final icon in [MdiIcons.tools, MdiIcons.restore, MdiIcons.lock]) tester.getCenter(find.byIcon(icon)).dx,
      ];
      expect(x, [...x]..sort());
      expect(tester.getRect(lockIcon).right, greaterThan(width - 40));
      for (final icon in [MdiIcons.export, MdiIcons.connection, MdiIcons.accountGroup, MdiIcons.arrowLeft, MdiIcons.close]) {
        expect(find.descendant(of: find.byType(AppBar), matching: find.byIcon(icon)), findsNothing);
      }

      await tester.tap(find.byIcon(MdiIcons.tools));
      await tester.pumpAndSettle();
      final rows = tester.widgetList<ListTile>(inDialog(find.byType(ListTile))).map((row) => (row.title! as Text).data);
      expect(rows, [t.activitiesView.integrations, t.operation.layout.editLayout]);
      await unmount(tester);
    });
  }

  // Panes are the visitor's to set up, but not every setting in one is: a list of the station's
  // equipment can add to it, and two panes show whatever they are pointed at.
  group("in a pane's settings", () {
    testWidgets('a list of radios adds none', (tester) async {
      await open(tester);
      Future<List<Object?>> offered() async {
        final fields = await panelFormElements(services.systemLists, services.panels['radio']!);
        return [for (final option in fields.first['options'] as List) (option as Map)['label']];
      }

      final before = await offered();
      expect(before, contains(t.settings.station.addNewEquipment));
      await lock(tester);
      expect(await offered(), [...before]..remove(t.settings.station.addNewEquipment));

      unawaited(addEquipmentFromPicker(tester.element(find.byType(OperationView)), services, {kCategoryAntenna}));
      await tester.pumpAndSettle();
      expect(find.byType(HaloDialog), findsNothing);
      expect(services.cat.nodes, isEmpty);
      await unmount(tester);
    });

    // The form's result has no value for a field it never showed: written, that empties the
    // owner's page as the visitor names the tab.
    testWidgets("a Website pane keeps the owner's page, whatever else is changed", (tester) async {
      await open(tester);
      await lock(tester);
      const page = 'https://example.com/scoreboard';
      final website = services.panels[websitePanelId]!;
      Future<void> store(String key, Object value) => services.extensions.commitSettingsFieldValue(
        kind: 'simple',
        hookKey: website.id,
        panelKey: website.id,
        fieldKey: key,
        value: value,
        state: {key: value},
        isSecret: false,
      );
      await store(websiteUrlKey, page);
      unawaited(showPanelSettings(tester.element(find.byType(OperationView)), services: services, panel: website));
      await tester.pumpAndSettle();
      expect(find.text(t.operation.layout.panels.websiteUrl), findsNothing);
      expect(find.text(page), findsNothing);
      await tester.tap(find.text(t.operation.layout.panels.websiteTitle));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(EditableText).last, 'Scores');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.common.save).last);
      await tester.pumpAndSettle();
      expect(find.byType(HaloDialog), findsNothing);
      final config = await services.panels.configFor(website);
      expect((config[websiteTitleKey], config[websiteUrlKey]), ('Scores', page));
      await unmount(tester);
    });

    // Kept in the keychain, which no reset puts back: a visitor who could type
    // over one would leave the owner's extension signed out for good.
    testWidgets('a password or key is neither shown nor lost', (tester) async {
      FlutterSecureStorage.setMockInitialValues({});
      await open(tester);
      final panel = PanelDefinition.fromExtensionEntry(const {
        'hookKey': 'board',
        'key': 'sample',
        'title': 'Sample',
        'form': [
          {'type': 'field', 'fieldType': 'text', 'key': 'city', 'label': 'City'},
          {
            'type': 'row',
            'elements': [
              {'type': 'field', 'fieldType': 'secret', 'key': 'token', 'label': 'Token'},
              {'type': 'field', 'fieldType': 'text', 'key': 'unit', 'label': 'Unit'},
            ],
          },
          {
            'type': 'row',
            'elements': [
              {'type': 'field', 'fieldType': 'secret', 'key': 'other', 'label': 'Other'},
            ],
          },
        ],
      })!;
      Future<List<Object?>> labels() async => [
        for (final element in await panelFormElements(services.systemLists, panel))
          for (final field in (element['elements'] as List?) ?? [element]) (field as Map)['label'],
      ];
      expect(await labels(), ['City', 'Token', 'Unit', 'Other']);
      await services.extensions.commitSettingsFieldValue(
        kind: 'simple',
        hookKey: 'board',
        panelKey: panel.id,
        fieldKey: 'token',
        value: 'sesame',
        state: const {},
        isSecret: true,
      );
      await lock(tester);
      expect(await labels(), ['City', 'Unit']);

      unawaited(showPanelSettings(tester.element(find.byType(OperationView)), services: services, panel: panel));
      await tester.pumpAndSettle();
      await tester.tap(find.text('City'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(EditableText).last, 'Ithaca');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.common.save).last);
      await tester.pumpAndSettle();
      final config = await services.panels.configFor(panel);
      expect((config['city'], config['token']), ('Ithaca', 'sesame'));
      await unmount(tester);
    });

    // Its menu would be empty, which the menu refuses to open.
    testWidgets('a pane whose settings are only a file, or a password, has no button for them', (tester) async {
      await open(tester);
      final panel = PanelDefinition.fromExtensionEntry(const {
        'hookKey': 'board',
        'key': 'sample',
        'title': 'Sample',
        'config': ['text'],
        'file': {'key': 'text', 'extension': 'txt'},
      })!;
      DockHost view() => tester.state<State<OperationView>>(find.byType(OperationView)) as DockHost;
      navigatorKey.currentState!.push(
        MaterialPageRoute<void>(
          builder: (_) => OperationView(services: services, operationUuid: operation.uuid),
        ),
      );
      await tester.pumpAndSettle();
      final secret = PanelDefinition.fromExtensionEntry(const {
        'hookKey': 'board',
        'key': 'signedIn',
        'title': 'Signed In',
        'form': [
          {'type': 'field', 'fieldType': 'secret', 'key': 'token', 'label': 'Token'},
        ],
      })!;
      expect([view().paneHasSettings(panel), view().paneHasSettings(secret)], [true, true]);
      await lock(tester);
      expect([view().paneHasSettings(panel), view().paneHasSettings(secret)], [false, false]);
      await unmount(tester);
    });

    testWidgets('no other screen is chosen for a Remote Screen pane', (tester) async {
      await open(tester);
      await lock(tester);
      final choosing = showRemoteScreenPicker(tester.element(find.byType(OperationView)), views: services.peerScreenViews);
      await tester.pumpAndSettle();
      expect(find.byType(HaloDialog), findsNothing);
      expect(await choosing, isNull);
      await unmount(tester);
    });
  });

  // Deleted from another device meanwhile: bringing it back is the owner's to do, so nothing here
  // says to.
  testWidgets('an operation deleted meanwhile says so, and no more', (tester) async {
    await open(tester);
    await lock(tester);
    await services.db.customUpdate(
      'UPDATE operations SET deleted = 1 WHERE uuid = ?',
      variables: [Variable.withString(operation.uuid)],
      updates: {services.db.operations},
    );
    await tester.pumpAndSettle();
    expect(find.text(t.kiosk.operationDeleted), findsOneWidget);
    expect(find.text(t.operation.deletedReadOnly), findsNothing);
    expect(find.text(t.activitiesView.undeleteOperation), findsNothing);
    await unmount(tester);
  });

  // What went wrong is the visitor's to know of; what the app offers to do is the owner's.
  for (final canLog in const [true, false]) {
    testWidgets('notices, for a ${canLog ? 'logger' : 'viewer'}', (tester) async {
      await open(tester);
      final bar = services.statusBar;
      ErrorReportingService.report(
        StateError('wire'),
        StackTrace.current,
        context: 'test',
        notice: ErrorNotice(bar, key: 'failed', text: 'It failed'),
      );
      bar
        ..showNotice(
          key: 'offer',
          text: 'A new version',
          actions: [StatusBarAction(label: 'Get it', onTap: () {})],
        )
        ..showNotice(key: 'plain', text: 'By the way');
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: StatusBarOverlay(services: services, child: const SizedBox.expand()),
          ),
        ),
      );
      Future<Map<String, int>> shown() async {
        // Fixed: the chrome's clock never settles.
        await tester.pump(const Duration(milliseconds: 400));
        return {for (final notice in tester.widget<NoticeStack>(find.byType(NoticeStack)).notices) notice.key: notice.actions.length};
      }

      expect(await shown(), {'failed': 1, 'offer': 1, 'plain': 0});
      await services.kiosk.start(pin: '2468', operationUuid: operation.uuid, canLog: canLog);
      expect(await shown(), {'failed': canLog ? 1 : 0, 'plain': 0});
      await unmount(tester);
    });
  }

  testWidgets('a wrong PIN stays, the right one leads home with nothing left open', (tester) async {
    await open(tester);
    await lock(tester);
    await tester.tap(find.byIcon(MdiIcons.lock));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(SecretTextField), '1111');
    await tester.pump();
    await tester.tap(find.text(t.kiosk.leaveAction));
    await tester.pumpAndSettle();
    expect(find.text(t.kiosk.wrongPin), findsOneWidget);
    expect(services.kiosk.active, isTrue);

    await tester.enterText(find.byType(SecretTextField), '2468');
    await tester.pump();
    await tester.tap(find.text(t.kiosk.leaveAction));
    await tester.pumpAndSettle();
    expect(find.byType(HaloDialog), findsNothing);
    expect(find.byType(HomeView), findsOneWidget);
    expect(find.byType(OperationView, skipOffstage: false), findsNothing);
    await unmount(tester);
  });

  testWidgets('a reset is asked for first, and stays in the kiosk', (tester) async {
    await open(tester);
    await lock(tester);
    await services.settings.prefs.setStringList('hiddenSecondaryControls', ['power']);
    await tester.tap(find.byIcon(MdiIcons.restore));
    await tester.pumpAndSettle();
    expect(services.settings.prefs.containsKey('hiddenSecondaryControls'), isTrue);
    await tester.tap(find.text(t.kiosk.resetAction));
    await tester.pumpAndSettle();
    expect(services.settings.prefs.containsKey('hiddenSecondaryControls'), isFalse);
    expect(find.byType(HaloDialog), findsNothing);
    expect(find.byType(OperationView), findsOneWidget);
    await unmount(tester);
  });

  // It writes to every contact in the log, the other operators' among them.
  testWidgets('the logging settings look nothing up for the whole log', (tester) async {
    await open(tester);
    Future<void> menu() async {
      final label = MaterialLocalizations.of(tester.element(find.byType(OperationView))).showMenuTooltip;
      await tester.tap(find.byWidgetPredicate((w) => w is Icon && w.icon == MdiIcons.tune && w.semanticLabel == label));
      await tester.pumpAndSettle();
    }

    navigatorKey.currentState!.push(
      MaterialPageRoute<void>(
        builder: (_) => OperationView(services: services, operationUuid: operation.uuid),
      ),
    );
    await tester.pumpAndSettle();
    await menu();
    expect(find.text(t.operation.menu.lookupAllQsos), findsOneWidget);
    await lock(tester);
    await menu();
    expect(find.text(findMenuItemLabel(t)), findsOneWidget);
    expect(find.text(t.operation.menu.lookupAllQsos), findsNothing);
    await unmount(tester);
  });

  testWidgets('a kiosk whose operation is gone still has its way out', (tester) async {
    await open(tester);
    await lock(tester);
    await (services.db.delete(services.db.operations)..where((row) => row.uuid.equals(operation.uuid))).go();
    // No settling: the view waits for its operation under a spinner.
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          navigatorKey: navigatorKey,
          home: KioskHome(services: services),
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    expect(find.byIcon(MdiIcons.lock), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('a logger\'s tap on the title offers the operator call and nothing else of the setup', (tester) async {
    await open(tester);
    await lock(tester);
    await tester.tap(find.textContaining('N0DEV').first);
    await tester.pumpAndSettle();
    expect(find.byType(OperationSheet), findsNothing);
    expect(inDialog(find.byType(TextField)), findsOneWidget);
    await tester.enterText(inDialog(find.byType(TextField)), 'w1aw');
    await tester.tap(inDialog(find.text(t.common.save)));
    await tester.pumpAndSettle();
    expect(operatorCallFor((await services.operations.get(operation.uuid))!), 'W1AW');
    await unmount(tester);
  });

  testWidgets('a viewer\'s opens nothing and says why, and its Tools holds no contacts to add', (tester) async {
    await open(tester);
    await lock(tester, canLog: false);
    await tester.tap(find.textContaining('N0DEV').first);
    await tester.pumpAndSettle();
    expect(find.byType(HaloDialog), findsNothing);
    expect(find.byType(SheetHeaderDots), findsNothing, reason: 'the dots offer a sheet there is not');
    expect(find.text(t.kiosk.viewOnly), findsWidgets, reason: 'the fields are off with no word of why');
    await tester.tap(find.byIcon(MdiIcons.tools));
    await tester.pumpAndSettle();
    expect(inDialog(find.text(t.activitiesView.integrations)), findsNothing);
    await unmount(tester);
  });

  testWidgets('the command dialog finds no other operation and no way to one', (tester) async {
    await open(tester);
    await services.operations.createFromData({'stationCall': 'N0DEV', 'userTitle': 'Secret Settings Weekend'});
    await lock(tester);
    unawaited(showCommandDialog(tester.element(find.byType(OperationView)), services));
    await tester.pumpAndSettle();
    for (final text in ['secret', 'settings', 'home', 'new']) {
      await tester.enterText(find.byType(TextField).last, text);
      await tester.pumpAndSettle();
      expect(find.textContaining('Secret Settings Weekend'), findsNothing, reason: text);
      expect(find.text(t.commandDialog.goSettings), findsNothing, reason: text);
      expect(find.text(t.commandDialog.goHome), findsNothing, reason: text);
      expect(find.text(t.commandDialog.goNewOperation), findsNothing, reason: text);
    }
    await unmount(tester);
  });

  group('the KIOSK command', () {
    Future<void> openDialog(WidgetTester tester) async {
      await tester.runAsync(() => services.settings.setExperimentEnabled(kKioskExperiment, true));
      expect(await runCommandAction(services, 'navigate', {'to': 'kiosk'}), isFalse);
      // The log is read over the real event loop.
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      await tester.pumpAndSettle();
      expect(find.text(t.kiosk.start), findsOneWidget);
    }

    Future<Operation> share(String title, {required String level, DateTime? joined}) async {
      final shared = await services.operations.createFromData({'stationCall': 'K2SUL', 'userTitle': title, 'createdAtMillis': 1000});
      await services.sharedOperations.put(
        SharedOperationsCompanion.insert(
          uuid: shared.uuid,
          role: 'member',
          state: 'shared',
          learnedFrom: 'lofi',
          level: Value(level),
          status: const Value('active'),
        ),
      );
      await services.sharedOperations.putMember(shared.uuid, {'deviceTag': 'a' * 32, 'requestedAt': ?joined?.toIso8601String()}, synced: true);
      return shared;
    }

    // Started there, the kiosk takes the progress dialog down with the rest,
    // and the import ends by popping what is then on top: the kiosk itself.
    testWidgets('waits for a dialog that refuses to close, one under another dialog too', (tester) async {
      await open(tester);
      await tester.runAsync(() => services.settings.setExperimentEnabled(kKioskExperiment, true));
      final navigator = navigatorKey.currentState!;
      Future<void> show(Widget child) async {
        unawaited(showDialog<void>(context: navigator.context, builder: (_) => child));
        await tester.pumpAndSettle();
      }

      await show(const PopScope(canPop: false, child: Text('importing')));
      await show(const Text('another'));
      expect(await runCommandAction(services, 'navigate', {'to': 'kiosk'}), isTrue);
      await tester.pumpAndSettle();
      expect(find.byType(KioskStartDialog), findsNothing);
      expect(find.text('importing', skipOffstage: false), findsOneWidget);

      navigator.pop();
      navigator.pop();
      await tester.pumpAndSettle();
      await openDialog(tester);
      await unmount(tester);
    });

    testWidgets('leads with the last operation created or shared', (tester) async {
      await open(tester);
      // Created long before the one of this device's own, and joined after.
      await share('Club Night', level: 'log', joined: DateTime.utc(2999));
      await openDialog(tester);
      expect(inDialog(find.textContaining('Club Night')), findsOneWidget);
      expect(inDialog(find.textContaining('Field Day')), findsNothing);

      await tester.tap(inDialog(find.textContaining('Club Night')));
      await tester.pumpAndSettle();
      await tester.tap(inDialog(find.textContaining('Field Day')));
      await tester.pumpAndSettle();
      expect(inDialog(find.textContaining('Club Night')), findsNothing);
      expect(inDialog(find.textContaining('Field Day')), findsOneWidget);
      await unmount(tester);
    });

    testWidgets('never grants more than a shared operation granted this device', (tester) async {
      await open(tester);
      final shared = await share('Club Night', level: 'watch', joined: DateTime.utc(2999));
      await openDialog(tester);
      await tester.tap(find.text(t.kiosk.logger));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(SecretTextField).first, '2468');
      await tester.enterText(find.byType(SecretTextField).last, '2468');
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.kiosk.start));
      await tester.pumpAndSettle();
      expect(services.kiosk.lock, KioskLock(operationUuid: shared.uuid, canLog: false));
      await unmount(tester);
    });

    testWidgets('starts only on a PIN typed the same twice', (tester) async {
      await open(tester);
      await openDialog(tester);
      FilledButton button() => tester.widget(find.ancestor(of: find.text(t.kiosk.start), matching: find.bySubtype<FilledButton>()));
      expect(button().onPressed, isNull);
      await tester.enterText(find.byType(SecretTextField).first, '2468');
      await tester.enterText(find.byType(SecretTextField).last, '2469');
      await tester.pumpAndSettle();
      expect(find.text(t.kiosk.pinMismatch), findsOneWidget);
      expect(button().onPressed, isNull);
      await tester.enterText(find.byType(SecretTextField).last, '2468');
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.kiosk.start));
      await tester.pumpAndSettle();
      expect(services.kiosk.lock, KioskLock(operationUuid: operation.uuid, canLog: true));
      expect(find.byType(KioskStartDialog, skipOffstage: false), findsNothing);
      await unmount(tester);
    });

    Future<void> startNow(WidgetTester tester) async {
      await tester.enterText(find.byType(SecretTextField).first, '2468');
      await tester.enterText(find.byType(SecretTextField).last, '2468');
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.kiosk.start));
      await tester.pumpAndSettle();
      expect(services.kiosk.active, isTrue);
    }

    // What each says is the owner's only word on what is left open there.
    for (final (platform, said) in [
      (TargetPlatform.macOS, t.kiosk.keepOnScreenMacos),
      (TargetPlatform.windows, t.kiosk.keepOnScreenDesktop),
      (TargetPlatform.linux, t.kiosk.keepOnScreenDesktop),
      (TargetPlatform.android, t.kiosk.keepOnScreenAndroid),
      (TargetPlatform.iOS, t.kiosk.keepOnScreenIos),
    ]) {
      testWidgets('keeps the app on screen, on ${platform.name}', (tester) async {
        final canKeep = platform != TargetPlatform.iOS;
        await open(tester);
        await openDialog(tester);
        expect(find.text(said), findsOneWidget);
        expect(inDialog(find.byType(Switch)), canKeep ? findsOneWidget : findsNothing);
        await startNow(tester);
        expect(services.kiosk.keptOnScreen, canKeep);
        await unmount(tester);
      }, variant: TargetPlatformVariant.only(platform));
    }

    testWidgets('leaves the screen alone where the owner said so', (tester) async {
      await open(tester);
      await openDialog(tester);
      await tester.tap(find.text(t.kiosk.keepOnScreen));
      await startNow(tester);
      expect(services.kiosk.keptOnScreen, isFalse);
      await unmount(tester);
    });

    // The view it was typed in goes with the home view under it: left there,
    // it would be a second one on the same log, and the one a back reaches.
    testWidgets('typed in an open operation, leaves one view of it and nothing behind', (tester) async {
      await open(tester);
      navigatorKey.currentState!.push(
        MaterialPageRoute<void>(
          builder: (_) => OperationView(services: services, operationUuid: operation.uuid),
        ),
      );
      await tester.pumpAndSettle();
      await openDialog(tester);
      await tester.enterText(find.byType(SecretTextField).first, '2468');
      await tester.enterText(find.byType(SecretTextField).last, '2468');
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.kiosk.start));
      await tester.pumpAndSettle();
      expect(find.byType(OperationView, skipOffstage: false), findsOneWidget);
      expect(find.byType(HomeView, skipOffstage: false), findsNothing);
      expect(navigatorKey.currentState!.canPop(), isFalse);
      expect(services.openOperationUuids, [operation.uuid]);
      await unmount(tester);
    });
  });
}
