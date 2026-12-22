// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The operation header's Sharing button (docs/design/shared-operations.md
// §7.1). The traps: a private operation, or one whose sharing ended, with a
// Sharing button that opens nothing worth opening; a member without the way
// to its own pane; and the button showing with the experiment off.

import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart' show MdiIcons;
import 'package:ham2k_logger/config/experiments.dart' show kSharedOperationsExperiment;
import 'package:ham2k_logger/main.dart' show HaLoServices;
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/shared_operations_service.dart';
import 'package:ham2k_logger/views/operation_view.dart';
import 'package:material_ui/material_ui.dart';

import '../support/halo_test_support.dart';

Future<void> putRow(HaLoServices services, String uuid, {required String role, String state = 'shared'}) => services.sharedOperations.put(
  SharedOperationsCompanion.insert(
    uuid: uuid,
    role: role,
    state: state,
    learnedFrom: 'lofi',
    ownerCall: const Value('KI2D'),
    level: Value(role == 'member' ? 'log' : null),
    status: Value(role == 'member' ? 'active' : null),
  ),
);

void main() {
  Future<({HaLoServices services, String uuid})> open(
    WidgetTester tester, {
    String? role,
    String state = 'shared',
    bool experiment = true,
    String? title,
    double width = 1400,
    bool recordShared = false,
    bool deleted = false,
  }) async {
    tester.view.physicalSize = Size(width, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final HaLoHarness(:services, :settings) = await makeHaLoServices();
    await settings.setProfileOperatorCall(SettingsService.defaultProfileId, 'KI2D');
    await settings.recordOnboardingShown(OnboardingFlows.operationSheet);
    await settings.setExperimentEnabled(kSharedOperationsExperiment, experiment);
    services.db.recordMaker = () => (deviceTag: 'a' * 32, accountTag: 'b' * 32);
    final operation = await services.operations.createFromData({
      'stationCall': 'N0DEV',
      'userTitle': title ?? '',
      if (recordShared) 'sharing': {'state': 'shared', 'ownerTag': 'b' * 32},
    });
    if (role != null) await putRow(services, operation.uuid, role: role, state: state);
    if (deleted) await services.operations.softDelete(operation.uuid);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: OperationView(services: services, operationUuid: operation.uuid),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return (services: services, uuid: operation.uuid);
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  }

  // Labeled or not, by the room the title leaves it.
  final sharingButton = find.byWidgetPredicate((w) => (w is Text && w.data == 'Sharing') || (w is Icon && w.semanticLabel == 'Sharing'));

  testWidgets("a shared operation's header has Sharing, the owner's and a member's alike", (tester) async {
    for (final role in ['owner', 'member']) {
      await open(tester, role: role);
      expect(sharingButton, findsOneWidget, reason: role);
      await unmount(tester);
    }
  });

  testWidgets('a private operation, an ended sharing, or the experiment off has none', (tester) async {
    for (final (role, state, experiment) in [(null, 'shared', true), ('owner', 'ended', true), ('owner', 'shared', false)]) {
      await open(tester, role: role, state: state, experiment: experiment);
      expect(sharingButton, findsNothing, reason: '$role $state $experiment');
      await unmount(tester);
    }
  });

  // A title too long to sit beside its buttons at its natural width shrinks
  // and ellipsizes; it must not cost the header Sharing as well.
  testWidgets('a long title still leaves Sharing, ahead of Exports and Integrations', (tester) async {
    await open(tester, role: 'owner', width: 1000, title: 'Captain John Smith Chesapeake National Historic Trail and then some more words');
    expect(sharingButton, findsOneWidget);
    await unmount(tester);
  });

  testWidgets('a narrow header keeps Sharing, as an icon alone', (tester) async {
    await open(tester, role: 'owner', width: 420);
    expect(find.byWidgetPredicate((w) => w is Icon && w.semanticLabel == 'Sharing'), findsOneWidget);
    expect(find.text('Sharing'), findsNothing, reason: 'no room for its label beside the title');
    await unmount(tester);
  });

  testWidgets("a member's Sharing opens its own pane", (tester) async {
    await open(tester, role: 'member');
    await tester.tap(sharingButton);
    await tester.pumpAndSettle();
    expect(find.text(t.activitiesView.sharingOwner), findsOneWidget);
    await unmount(tester);
  });
  // The owner's other device holds no row until its sync brings one; the
  // record already says the operation is shared from this account.
  testWidgets("the owner's other device has Sharing on the record's word, before any row", (tester) async {
    await open(tester, recordShared: true);
    expect(sharingButton, findsOneWidget);
    await unmount(tester);
  });

  testWidgets('a deleted operation has none, shared or not', (tester) async {
    await open(tester, role: 'owner', deleted: true);
    expect(sharingButton, findsNothing);
    await unmount(tester);
  });

  // Nothing else rebuilds the header when only the row changes: the
  // operation's record is untouched by a sharing starting.
  testWidgets('Sharing appears when the sharing starts while the operation is open', (tester) async {
    final (:services, :uuid) = await open(tester);
    expect(sharingButton, findsNothing);

    await putRow(services, uuid, role: 'owner');
    await tester.pumpAndSettle();
    expect(sharingButton, findsOneWidget);
    await unmount(tester);
  });

  // Whatever the header leaves out for room must still be reachable.
  testWidgets('what a long title crowds out of the header is in Tools', (tester) async {
    await open(tester, role: 'owner', width: 1000, title: 'Captain John Smith Chesapeake National Historic Trail and then some more words');
    final a = t.activitiesView;
    expect(sharingButton, findsOneWidget);
    expect(find.byIcon(MdiIcons.connection), findsOneWidget, reason: 'Integrations comes second');
    expect(find.byIcon(MdiIcons.export), findsNothing, reason: 'the third gives way to the title');

    await tester.tap(find.byIcon(MdiIcons.tools).first);
    await tester.pumpAndSettle();
    expect(find.widgetWithText(ListTile, a.exportLogs), findsOneWidget);
    expect(find.widgetWithText(ListTile, a.integrations), findsNothing, reason: 'the header holds it');
    Navigator.of(tester.element(find.widgetWithText(ListTile, a.exportLogs))).pop();
    await tester.pumpAndSettle();
    await unmount(tester);
  });
}
