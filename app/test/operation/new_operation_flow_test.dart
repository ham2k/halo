// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The new-operation flow asks for nothing up front: the station call comes
// from the active profile's callsign and the operation screen opens
// straight into the Activities pane (see HomeView._newOperation). The
// load-bearing guarantees: the profile call seeds `stationCall`, and the
// pane auto-opens exactly once — the operation stream re-emits on every
// QSO/rescore write, and each re-emission re-opening the modal would bury
// the screen under panes. With no profile callsign at all (fresh install,
// no onboarding flow yet), the callsign editor must take the pane's place,
// and its save must land on BOTH the profile and an operation created with
// no station call — otherwise the operation logs QSOs under an empty
// identity — but never over a station call the operation already has.

import 'package:material_ui/material_ui.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';

import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/shared_operations_service.dart';
import 'package:ham2k_logger/views/operation/activities_view.dart';
import 'package:ham2k_logger/views/operation_view.dart';

import '../support/halo_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a new operation takes the profile callsign and opens the Activities pane once', (tester) async {
    tester.view.physicalSize = const Size(1000, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final HaLoHarness(:services, :settings) = await makeHaLoServices();
    await settings.setProfileOperatorCall(SettingsService.defaultProfileId, 'KI2D');

    // What HomeView._newOperation does — no dialog, just the profile call.
    final operation = await services.operations.create(stationCall: settings.activeProfile.operatorCall);
    expect(operation.stationCall, 'KI2D');

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: OperationView(services: services, operationUuid: operation.uuid, openActivities: true),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(OperationSheet), findsOneWidget);
    // The new-operation path counts as having seen the 'operation-sheet'
    // onboarding (issue #348) — it genuinely showed.
    expect(settings.onboardingShownCount(OnboardingFlows.operationSheet), 1);

    // A later operation write re-emits the stream — the pane must not
    // stack a second copy.
    await services.operations.saveData(Operation(uuid: operation.uuid, data: {...operation.data, 'title': 'Edited'}));
    await tester.pumpAndSettle();
    expect(find.byType(OperationSheet), findsOneWidget);

    // Tear the tree down and drain the services' debounce timers (rescore,
    // lookup) so the binding's pending-timer invariant passes.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets("a shared operation, even the first ever opened, opens without the sheet, and the onboarding waits for one of the operator's own", (
    tester,
  ) async {
    // The sheet edits the owner's setup, which a joined member below edit
    // cannot save, and on a first join it would bury the log the operator
    // came for.
    tester.view.physicalSize = const Size(1000, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final HaLoHarness(:services, :settings) = await makeHaLoServices();
    await settings.setProfileOperatorCall(SettingsService.defaultProfileId, 'KI2D');
    final operation = await services.operations.create(stationCall: 'N0DEV');
    await services.sharedOperations.put(
      SharedOperationsCompanion.insert(
        uuid: operation.uuid,
        role: 'member',
        state: 'shared',
        learnedFrom: 'peer',
        level: const Value('watch'),
        status: const Value('active'),
      ),
    );
    expect(settings.onboardingShownCount(OnboardingFlows.operationSheet), 0);

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: OperationView(services: services, operationUuid: operation.uuid),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(OperationSheet), findsNothing);
    expect(settings.onboardingShownCount(OnboardingFlows.operationSheet), 0);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('with no profile callsign, the callsign editor opens instead and its save lands on both', (tester) async {
    tester.view.physicalSize = const Size(1000, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    // The fake secure storage keeps setOperatorCall's ensureSyncDeviceKey off
    // the (absent-in-tests) keychain platform channel.
    final HaLoHarness(:services, :settings) = await makeHaLoServices();

    final operation = await services.operations.create(stationCall: settings.activeProfile.operatorCall);
    expect(operation.stationCall, '');

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: OperationView(services: services, operationUuid: operation.uuid, openActivities: true),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(OperationSheet), findsNothing);
    expect(find.byType(HaloDialog), findsOneWidget);
    // The callsign prompt took the sheet's place — it must NOT count as
    // having seen the sheet (issue #348), or the independent "first ever
    // operation" trigger would never get a chance to show it for real.
    expect(settings.onboardingShownCount(OnboardingFlows.operationSheet), 0);
    expect(find.descendant(of: find.byType(HaloDialog), matching: find.text('Callsign')), findsWidgets);

    await tester.enterText(find.descendant(of: find.byType(HaloDialog), matching: find.byType(TextField)), 'ki2d');
    await tester.pump();
    expect(
      find.descendant(of: find.byType(HaloDialog), matching: find.text('KI2D')),
      findsOneWidget,
      reason: 'the typed callsign should be in the dialog field, uppercased as typed',
    );
    await tester.tap(find.descendant(of: find.byType(HaloDialog), matching: find.text('Save')));
    await tester.pumpAndSettle();
    expect(find.byType(HaloDialog), findsNothing);

    expect(settings.activeProfile.operatorCall, 'KI2D');
    expect((await services.operations.get(operation.uuid))!.stationCall, 'KI2D');

    // Tear the tree down and drain the services' debounce timers (rescore,
    // lookup) so the binding's pending-timer invariant passes.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('with no profile callsign, an operation that already names its station keeps it, and so do its contacts', (tester) async {
    // A fresh install linked to an account pulls the club's log, then the
    // operator types their own call into the prompt. Writing it over the
    // club call would restamp every contact in the log and move it out from
    // under the club's callsign.
    tester.view.physicalSize = const Size(1000, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final HaLoHarness(:services, :settings) = await makeHaLoServices();

    final operation = await services.operations.create(stationCall: 'EA3URC');
    await services.qsos.add(operation.uuid, {
      'their': {'call': 'W1AW'},
      'our': {'call': 'EA3URC'},
      'band': '20m',
      'startAtMillis': 1000,
    });

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: OperationView(services: services, operationUuid: operation.uuid, openActivities: true),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(HaloDialog), findsOneWidget);
    await tester.enterText(find.descendant(of: find.byType(HaloDialog), matching: find.byType(TextField)), 'EA3IZQ');
    await tester.pump();
    await tester.tap(find.descendant(of: find.byType(HaloDialog), matching: find.text('Save')));
    await tester.pumpAndSettle();

    expect(settings.activeProfile.operatorCall, 'EA3IZQ');
    expect((await services.operations.get(operation.uuid))!.stationCall, 'EA3URC');
    expect((await services.qsos.forOperation(operation.uuid)).map((qso) => qso.ourCall), everyElement('EA3URC'));

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });
}
