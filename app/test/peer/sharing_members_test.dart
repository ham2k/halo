// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The requests and members in the sharing dialog
// (docs/design/shared-operations.md §7.2). The traps: a manager offered
// Manager, or controls on a manager's row, which LoFi and every peer would
// refuse with nothing on screen saying why; and a removed device listed to
// anyone but the owner, the only one who can let it back.

import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/shared_operations_service.dart';
import 'package:ham2k_logger/views/operation/join_code_dialog.dart';
import 'package:material_ui/material_ui.dart';

import '../support/halo_test_support.dart';

const _account = 'b2b2b2b2b2b2b2b2b2b2b2b2b2b2b2b2';

void main() {
  late HaLoServices services;
  late String op;

  Map<String, dynamic> row(String tag, String call, {String status = 'active', String level = 'log', bool removed = false}) => {
    'deviceTag': tag,
    'status': status,
    'level': level,
    'removed': removed,
    'call': call,
    'at': {'status': 100, 'level': 100, 'removed': 100, 'call': 100},
  };

  Future<void> open(WidgetTester tester, {required String role, String account = _account}) async {
    await tester.runAsync(() async {
      services = (await makeHaLoServices(extensions: ExtensionServiceWithFakeHost())).services;
      services.db.recordMaker = () => (deviceTag: 'a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0', accountTag: account);
      op = (await services.operations.create(stationCall: 'KI2D')).uuid;
      await services.sharedOperations.put(
        SharedOperationsCompanion.insert(
          uuid: op,
          role: role,
          state: 'shared',
          learnedFrom: 'lofi',
          ownerTag: const Value(_account),
          code: const Value('K7Q2XM'),
          level: Value(role == 'member' ? 'manage' : null),
          status: Value(role == 'member' ? 'active' : null),
        ),
      );
      for (final member in [
        row('d1', 'W1AW', status: 'pending', level: 'watch'),
        row('d2', 'K1ABC'),
        row('d3', 'N0BOSS', level: 'manage'),
        row('d4', 'K9GONE', removed: true),
      ]) {
        await services.sharedOperations.putMember(op, member, synced: true);
      }
    });
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: JoinCodeDialog(services: services, operationUuid: op),
          ),
        ),
      ),
    );
    await settle(tester);
  }

  testWidgets('the owner approves a request at a level, and it moves to the members', (tester) async {
    await open(tester, role: 'owner');
    final s = t.activitiesView;
    expect(find.text(s.sharingRequests), findsOneWidget);
    expect(find.text('W1AW'), findsOneWidget);
    expect(find.text(s.sharingManager), findsWidgets, reason: 'the owner grants every level');
    expect(find.text('K9GONE'), findsOneWidget, reason: 'the owner sees who was removed');

    await tester.tap(find.widgetWithText(TextButton, s.sharingLogger).first);
    await settle(tester);
    final approved = (await tester.runAsync(() => services.sharedOperations.member(op, 'd1')))!;
    expect((approved['status'], approved['level']), ('active', 'log'));
    expect(find.text(s.sharingRequests), findsNothing);
    await unmount(tester);
  });

  testWidgets("a manager grants below manage, leaves a manager's row alone, and sees no removed list", (tester) async {
    await open(tester, role: 'member');
    final s = t.activitiesView;
    expect(find.widgetWithText(TextButton, s.sharingManager), findsNothing);
    expect(find.text('K9GONE'), findsNothing);
    // Remove on N0BOSS's row would be refused by every peer and by LoFi.
    expect(find.widgetWithText(TextButton, s.sharingRemove), findsOneWidget, reason: "K1ABC's alone");
    await unmount(tester);
  });

  testWidgets("on a phone, every one of a request's buttons takes its tap", (tester) async {
    // Beside the callsign they ran past a ListTile's trailing slot, where
    // Decline painted over the next row and took no tap.
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await open(tester, role: 'owner');
    await tester.tap(find.widgetWithText(TextButton, t.activitiesView.sharingDecline));
    await settle(tester);
    expect((await tester.runAsync(() => services.sharedOperations.member(op, 'd1')))!['status'], 'declined');
    await unmount(tester);
  });

  testWidgets('a decision the rules refuse says so, rather than snapping back unexplained', (tester) async {
    // Owner's controls on a device that is not the owner's account: every
    // receiver, this one included, refuses its decisions as not_owner.
    await open(tester, role: 'owner', account: 'someone-else');
    await tester.tap(find.widgetWithText(TextButton, t.activitiesView.sharingLogger).first);
    await settle(tester);
    expect(services.statusBar.activeNotices.map((n) => n.title), contains(t.activitiesView.sharingRefusedTitle));
    await unmount(tester);
  });
}

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
    await tester.pump();
  }
}

Future<void> unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 10));
  }
}
