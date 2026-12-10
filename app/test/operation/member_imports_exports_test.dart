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
  Future<void> open(WidgetTester tester, {String? level}) async {
    tester.view.physicalSize = const Size(1000, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final HaLoHarness(:services, :settings) = await makeHaLoServices();
    await settings.setProfileOperatorCall(SettingsService.defaultProfileId, 'KI2D');
    await settings.recordOnboardingShown(OnboardingFlows.operationSheet);
    services.db.recordMaker = () => (deviceTag: 'a' * 32, accountTag: 'b' * 32);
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

  /// Whether the header's Exports button, and Import ADIF in the
  /// Integrations pane, take a tap.
  Future<(bool, bool)> offered(WidgetTester tester) async {
    final exportButton = find.ancestor(of: find.byIcon(MdiIcons.export), matching: find.byWidgetPredicate((w) => w is ButtonStyleButton || w is IconButton));
    final button = tester.widget(exportButton.first);
    final exports = (button is ButtonStyleButton ? button.onPressed : (button as IconButton).onPressed) != null;
    await tester.tap(find.byIcon(MdiIcons.connection).first);
    await tester.pumpAndSettle();
    final imports = tester.widget<ListTile>(find.widgetWithText(ListTile, t.operation.import.importAdifAction)).enabled;
    return (exports, imports);
  }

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
}
