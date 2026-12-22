// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Imports and exports on a shared operation, by this device's level
// (docs/design/shared-operations.md §6.2). The traps: a viewer, logger or
// editor offered an ADIF import the import itself then refuses, since below
// `manage` a whole log file is running the operation; a viewer or logger
// handed an export of a log that is not theirs to send; and the gate shut on
// the owner's own device, which is no member and holds no level.

import 'dart:typed_data';

import 'package:drift/drift.dart' show Value;
import 'package:file_selector/file_selector.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart' show MdiIcons;
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/shared_operations_service.dart';
import 'package:ham2k_logger/views/file_open/file_kind.dart';
import 'package:ham2k_logger/views/file_open/file_router.dart';
import 'package:ham2k_logger/views/operation_view.dart';
import 'package:material_ui/material_ui.dart';

import '../support/halo_test_support.dart';

void main() {
  Future<void> open(WidgetTester tester, {String? level, String? accountLevel}) async {
    tester.view.physicalSize = const Size(1000, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final HaLoHarness(:services, :settings) = await makeHaLoServices();
    await settings.setProfileOperatorCall(SettingsService.defaultProfileId, 'KI2D');
    await settings.recordOnboardingShown(OnboardingFlows.operationSheet);
    services.db.recordMaker = () => (deviceTag: 'a' * 32, accountTag: 'b' * 32);
    if (accountLevel != null) await setAccountLevel(settings, accountLevel);
    final operation = await services.operations.create(stationCall: 'N0DEV');
    if (level != null) {
      await services.sharedOperations.put(
        SharedOperationsCompanion.insert(
          uuid: operation.uuid,
          role: 'member',
          state: 'shared',
          learnedFrom: 'peer',
          level: Value(level),
          status: const Value('active'),
        ),
      );
    }
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: OperationView(services: services, operationUuid: operation.uuid),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  }

  final exportButton = find.ancestor(of: find.byIcon(MdiIcons.export), matching: find.byWidgetPredicate((w) => w is ButtonStyleButton || w is IconButton));

  /// Whether Exports, in the header or else in Tools, and Import ADIF in the
  /// Integrations pane, take a tap.
  Future<(bool, bool)> offered(WidgetTester tester) async {
    final bool exports;
    if (exportButton.evaluate().isNotEmpty) {
      final button = tester.widget(exportButton.first);
      exports = (button is ButtonStyleButton ? button.onPressed : (button as IconButton).onPressed) != null;
    } else {
      await tester.tap(find.byIcon(MdiIcons.tools).first);
      await tester.pumpAndSettle();
      exports = tester.widget<ListTile>(find.widgetWithText(ListTile, t.activitiesView.exportLogs)).enabled;
      Navigator.of(tester.element(find.widgetWithText(ListTile, t.activitiesView.exportLogs))).pop();
      await tester.pumpAndSettle();
    }
    await tester.tap(find.byIcon(MdiIcons.connection).first);
    await tester.pumpAndSettle();
    final imports = tester.widget<ListTile>(find.widgetWithText(ListTile, t.operation.import.importAdifAction)).enabled;
    return (exports, imports);
  }

  // The header's Exports is the owner's and the managers': a member below
  // them reaches it, where its level allows, only through Tools.
  testWidgets('below manage, Exports is not in the header', (tester) async {
    for (final level in ['watch', 'log', 'edit']) {
      await open(tester, level: level);
      expect(exportButton, findsNothing, reason: level);
      await unmount(tester);
    }
    await open(tester, level: 'manage');
    expect(exportButton, findsWidgets);
    await unmount(tester);
  });

  testWidgets('a viewer and a logger are offered neither', (tester) async {
    for (final level in ['watch', 'log']) {
      await open(tester, level: level);
      expect(await offered(tester), (false, false), reason: level);
      await unmount(tester);
    }
  });

  testWidgets('an editor is offered exports, not the import', (tester) async {
    await open(tester, level: 'edit');
    expect(await offered(tester), (true, false));
    await unmount(tester);
  });

  // Not offered to the operation, a member's dropped file goes to whatever
  // else takes ADIF, with no word that the operation refused it.
  testWidgets('a dropped ADIF file is offered to the operation at every level', (tester) async {
    for (final level in ['watch', 'log', 'edit']) {
      await open(tester, level: level);
      final destination = tester
          .widgetList<FileSuggestions>(find.byType(FileSuggestions))
          .expand((w) => w.suggestions)
          .singleWhere((d) => d.id.startsWith('adif:operation:'));
      expect(destination.accepts!(HaloFileKind.adif, XFile.fromData(Uint8List(0), path: 'log.adi')), isTrue, reason: level);
      await unmount(tester);
    }
  });

  testWidgets("a manager and the owner's own device are offered both", (tester) async {
    for (final level in ['manage', null]) {
      await open(tester, level: level);
      expect(await offered(tester), (true, true), reason: '$level');
      await unmount(tester);
    }
  });

  // A club station linked to its own account at log or edit imports no file
  // into the account's operations (imports.md §3); exports it keeps, since
  // the level for those is the operation's.
  testWidgets('a device below manage on its own account is offered exports, not the import', (tester) async {
    for (final level in ['log', 'edit']) {
      await open(tester, accountLevel: level);
      expect(await offered(tester), (true, false), reason: level);
      await unmount(tester);
    }
  });

  // The account data changes on a refresh, with the operation open: a menu
  // read once would go on offering an import the import itself refuses.
  testWidgets('the import follows the account level while the operation is open', (tester) async {
    await open(tester, accountLevel: 'manage');
    await setAccountLevel(tester.widget<OperationView>(find.byType(OperationView)).services.settings, 'log');
    await tester.pumpAndSettle();
    expect((await offered(tester)).$2, isFalse);
    await unmount(tester);
  });
}

Future<void> setAccountLevel(SettingsService settings, String level) => settings.setSyncState({
  'accountData': {
    'current_permission': {'level': level, 'status': 'active'},
  },
});
