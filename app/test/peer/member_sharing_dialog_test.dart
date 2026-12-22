// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A shared operation as a member's device sees it
// (docs/design/shared-operations.md §7.6). The traps: a member who cannot
// find out whose operation it is, or who to ask for more; and a Leave that
// goes without its confirmation, or stays on a pane whose operation is
// leaving the device.

import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/shared_operations_service.dart';
import 'package:ham2k_logger/views/operation/member_sharing_dialog.dart';
import 'package:material_ui/material_ui.dart';

import '../support/halo_test_support.dart';

const _me = 'a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0';

void main() {
  late HaLoServices services;
  late String op;

  Map<String, dynamic> row(String tag, String call, {String level = 'log'}) => {
    'deviceTag': tag,
    'status': 'active',
    'level': level,
    'removed': false,
    'call': call,
    'at': {'status': 100, 'level': 100, 'removed': 100, 'call': 100},
  };

  Future<void> open(WidgetTester tester) async {
    await tester.runAsync(() async {
      services = (await makeHaLoServices(extensions: ExtensionServiceWithFakeHost())).services;
      services.db.recordMaker = () => (deviceTag: _me, accountTag: 'c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3');
      op = (await services.operations.create(stationCall: 'N0DEV', userTitle: 'at US-1234')).uuid;
      await services.sharedOperations.put(
        SharedOperationsCompanion.insert(
          uuid: op,
          role: 'member',
          state: 'shared',
          learnedFrom: 'lofi',
          ownerCall: const Value('KI2D'),
          level: const Value('log'),
          status: const Value('active'),
        ),
      );
      for (final member in [row(_me, 'W1AW'), row('d3', 'N0BOSS', level: 'manage'), row('d2', 'K1ABC')]) {
        await services.sharedOperations.putMember(op, member, synced: true);
      }
    });
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: TextButton(onPressed: () => showMemberSharingDialog(context, services, op), child: const Text('open')),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await settle(tester);
  }

  testWidgets('names the operation, this device\'s part in it, the owner and the managers, and no one else', (tester) async {
    await open(tester);
    final s = t.activitiesView;
    expect(find.text('N0DEV at US-1234'), findsOneWidget);
    expect(find.text('Your access level: ${s.sharingLogger}', findRichText: true), findsOneWidget);
    expect(find.text('KI2D'), findsOneWidget, reason: 'the owner');
    expect(find.textContaining('N0BOSS', findRichText: true), findsOneWidget, reason: 'who to ask for more');
    expect(find.textContaining('K1ABC', findRichText: true), findsNothing, reason: 'a logger is no one to ask');
    expect(find.text(s.sharingDeviceName), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('Leave asks first, then leaves and closes the pane', (tester) async {
    await open(tester);
    final s = t.activitiesView;
    await tester.ensureVisible(find.text(s.leaveSharedOperation));
    await tester.tap(find.text(s.leaveSharedOperation));
    await settle(tester);
    expect((await tester.runAsync(() => services.sharedOperations.get(op)))!.status, 'active', reason: 'nothing before the confirmation');

    await tester.tap(find.widgetWithText(FilledButton, s.leaveSharedOperationConfirm));
    await settle(tester);
    expect((await tester.runAsync(() => services.sharedOperations.get(op)))!.status, 'left');
    expect(find.text(s.sharingOwner), findsNothing, reason: 'the pane closes on an operation leaving the device');
    await unmount(tester);
  });
}

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 8; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 10));
  }
}
