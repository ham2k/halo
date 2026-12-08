// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Tapping the header of a shared operation, by this device's level
// (docs/design/shared-operations.md §2, §6.2). The traps: a viewer handed a
// setup sheet whose every change is refused; a logger or editor handed the
// same sheet, when the one thing at its level is who is at its own key; and
// that operator written into the record, which LoFi refuses from a member
// below manage, instead of kept on the device.

import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart' show HaloDialog;
import 'package:ham2k_logger/services/halo_services.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/shared_operations_service.dart';
import 'package:ham2k_logger/views/operation/activities_view.dart';
import 'package:ham2k_logger/views/operation_view.dart';
import 'package:material_ui/material_ui.dart';

import '../support/halo_test_support.dart';

void main() {
  Future<(HaLoServices, String)> open(WidgetTester tester, {String? level}) async {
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
    await tester.tap(find.textContaining('N0DEV').first);
    await tester.pumpAndSettle();
    return (services, operation.uuid);
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  }

  testWidgets('a viewer opens nothing', (tester) async {
    await open(tester, level: 'watch');
    expect(find.byType(OperationSheet), findsNothing);
    expect(find.text(t.activitiesView.operatorTitle), findsNothing);
    await unmount(tester);
  });

  testWidgets('a logger names its own operator, kept on this device', (tester) async {
    final (services, op) = await open(tester, level: 'log');
    expect(find.byType(OperationSheet), findsNothing);
    expect(find.text(t.activitiesView.operatorTitle), findsOneWidget);

    await tester.enterText(find.descendant(of: find.byType(HaloDialog), matching: find.byType(TextField)), 'w1aw');
    await tester.tap(find.descendant(of: find.byType(HaloDialog), matching: find.text(t.common.save)));
    await tester.pumpAndSettle();
    final operation = (await services.operations.get(op))!;
    expect(operatorCallFor(operation), 'W1AW');
    expect(operation.data[operatorCallKey], isNull, reason: "the record is the owner's: LoFi refuses it from a logger");
    await unmount(tester);
  });

  testWidgets("an editor gets the same dialog; a manager and the owner's own device get the sheet", (tester) async {
    await open(tester, level: 'edit');
    expect(find.text(t.activitiesView.operatorTitle), findsOneWidget);
    await unmount(tester);

    await open(tester, level: 'manage');
    expect(find.byType(OperationSheet), findsOneWidget);
    await unmount(tester);

    await open(tester);
    expect(find.byType(OperationSheet), findsOneWidget);
    await unmount(tester);
  });
}
