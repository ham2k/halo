// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Home's Shared group (docs/design/shared-operations.md §7.4). The traps: a
// shared operation listed twice, or not at all; an owner's ended sharing
// stuck in the group; a request with no log behind it that opens nothing and
// cannot be taken back; a nearby share of a log this device already holds;
// and bands that show on a list with nothing shared, or with the experiment
// off.

import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/config/experiments.dart' show kSharedOperationsExperiment;
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/shared_operations_service.dart';
import 'package:ham2k_logger/views/home_view.dart';
import 'package:ham2k_logger/views/shared_group.dart';
import 'package:material_ui/material_ui.dart';

import '../support/halo_test_support.dart';

const _me = 'a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0';

SharedOperationRow _row(String uuid, {String role = 'member', String state = 'shared', String? status = 'active', bool removed = false}) => SharedOperationRow(
  uuid: uuid,
  role: role,
  level: role == 'member' ? 'log' : null,
  status: role == 'member' ? status : null,
  removed: removed,
  state: state,
  ownerCall: 'KI2D',
  learnedFrom: 'lofi',
);

Operation _operation(String uuid) => Operation(uuid: uuid, data: {'stationCall': 'N0DEV'});

void main() {
  group('splitSharedGroup', () {
    test('the group takes shared operations from the list, and only those', () {
      final ops = [
        for (final uuid in ['mine', 'theirs', 'ended', 'private']) _operation(uuid),
      ];
      final split = splitSharedGroup(ops, [_row('mine', role: 'owner'), _row('theirs'), _row('ended', role: 'owner', state: 'ended')], const []);

      expect(split.group.map((e) => e.operation?.uuid), ['mine', 'theirs']);
      expect(split.rest.map((o) => o.uuid), ['ended', 'private'], reason: "an owner's operation is ordinary again once its sharing ended");
    });

    test("a member's log stays in the group whatever became of the membership, until it is purged", () {
      final ops = [_operation('removed'), _operation('left')];
      final split = splitSharedGroup(ops, [_row('removed', removed: true), _row('left', status: 'left')], const []);

      expect(split.group.map((e) => e.operation?.uuid), ['removed', 'left'], reason: 'read-only, handing its contacts over');
      expect(split.rest, isEmpty);
    });

    test('a request with no log yet is in the group; one declined or withdrawn is not', () {
      final split = splitSharedGroup(const [], [_row('asked', status: 'pending'), _row('no', status: 'declined'), _row('gone', status: 'left')], const []);

      expect(split.group.map((e) => (e.operation, e.row?.uuid)), [(null, 'asked')]);
    });

    test('a nearby share of a log this device holds, or asked to join, is not offered again', () {
      PeerShare share(String uuid) => PeerShare(operationUuid: uuid, code: 'K7Q2XM', call: 'KI2D', title: 'Field Day');
      final split = splitSharedGroup([_operation('held')], [_row('held'), _row('asked', status: 'pending')], [share('held'), share('asked'), share('new')]);

      expect(split.group.map((e) => e.nearby?.operationUuid).nonNulls, ['new']);
    });
  });

  group('the list', () {
    late HaLoServices services;
    final created = <String>[];
    setUp(created.clear);

    Future<void> ordinary(String title) async => created.add((await services.operations.create(stationCall: 'N0DEV', userTitle: title)).uuid);

    Future<void> show(WidgetTester tester, {bool experiment = true, Future<void> Function()? seed}) async {
      await tester.runAsync(() async {
        services = (await makeHaLoServices(extensions: ExtensionServiceWithFakeHost())).services;
        services.db.recordMaker = () => (deviceTag: _me, accountTag: 'c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3');
        await services.settings.setExperimentEnabled(kSharedOperationsExperiment, experiment);
        await seed?.call();
      });
      final operations = await tester.runAsync(() async => [for (final uuid in created) ?await services.operations.get(uuid)]) ?? const <Operation>[];
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Scaffold(
              body: OperationListPanel(services: services, operations: operations, loading: false),
            ),
          ),
        ),
      );
      await settle(tester);
    }

    Future<String> member(String title, {String status = 'active'}) async {
      final uuid = (await services.operations.create(stationCall: 'N0DEV', userTitle: title)).uuid;
      created.add(uuid);
      await services.sharedOperations.put(
        SharedOperationsCompanion.insert(
          uuid: uuid,
          role: 'member',
          state: 'shared',
          learnedFrom: 'lofi',
          ownerCall: const Value('KI2D'),
          level: const Value('log'),
          status: Value(status),
        ),
      );
      return uuid;
    }

    testWidgets("a shared log sits under the Shared band, saying whose it is and this device's level", (tester) async {
      await show(
        tester,
        seed: () async {
          await member('Field Day');
          await ordinary('Park');
        },
      );
      final s = t.home.shared;

      expect(find.text(s.band), findsOneWidget);
      expect(find.text(s.others), findsOneWidget);
      expect(find.textContaining(s.member(call: 'KI2D', level: t.activitiesView.sharingLogger)), findsOneWidget);
      expect(find.textContaining('Field Day', findRichText: true), findsOneWidget, reason: 'listed once, in the group');
      expect(tester.getTopLeft(find.text(s.band)).dy, lessThan(tester.getTopLeft(find.textContaining('Park', findRichText: true)).dy));
      await unmount(tester);
    });

    testWidgets('a list with nothing shared has no bands', (tester) async {
      await show(tester, seed: () => ordinary('Park'));

      expect(find.text(t.home.shared.band), findsNothing);
      expect(find.text(t.home.shared.others), findsNothing);
      await unmount(tester);
    });

    testWidgets('with the experiment off, nothing of the sharing shows', (tester) async {
      await show(tester, experiment: false, seed: () => member('Field Day'));

      expect(find.text(t.home.shared.band), findsNothing);
      expect(find.textContaining(t.home.shared.member(call: 'KI2D', level: t.activitiesView.sharingLogger)), findsNothing);
      await unmount(tester);
    });

    testWidgets('a request waiting is withdrawn with a long-press, after asking, and leaves the group', (tester) async {
      late String uuid;
      await show(
        tester,
        seed: () async {
          uuid = '0f0f0f0f-0000-4000-8000-000000000001';
          await services.sharedOperations.put(
            SharedOperationsCompanion.insert(
              uuid: uuid,
              role: 'member',
              state: 'shared',
              learnedFrom: 'lofi',
              ownerCall: const Value('KI2D'),
              status: const Value('pending'),
            ),
          );
        },
      );
      final s = t.home.shared;
      expect(find.text(s.waiting), findsOneWidget);

      await tester.longPress(find.text(s.waiting));
      await settle(tester);
      expect(find.text(s.cancelRequestTitle), findsOneWidget, reason: 'a withdrawal is not taken back');
      await tester.tap(find.widgetWithText(FilledButton, s.cancelRequest));
      await settle(tester);
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      await settle(tester);

      expect((await tester.runAsync(() => services.sharedOperations.get(uuid)))?.status, 'left');
      expect(find.text(s.waiting), findsNothing);
      await unmount(tester);
    });

    // The owner's other devices hold no row until their sync brings one; the
    // record already says whose sharing it is.
    testWidgets("the owner's other device groups a shared operation on the record's word, before any row", (tester) async {
      await show(
        tester,
        seed: () async {
          final operation = await services.operations.createFromData({
            'stationCall': 'N0DEV',
            'userTitle': 'Field Day',
            'sharing': {'state': 'shared', 'ownerTag': 'c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3'},
          });
          created.add(operation.uuid);
          await ordinary('Park');
        },
      );

      expect(find.text(t.home.shared.band), findsOneWidget);
      expect(find.textContaining(t.home.shared.owner), findsOneWidget);
      expect(tester.getTopLeft(find.textContaining('Field Day', findRichText: true)).dy, lessThan(tester.getTopLeft(find.text(t.home.shared.others)).dy));
      await unmount(tester);
    });

    // A cancel the device's row refuses must say so: the row staying put on
    // its own reads as a tap that did nothing.
    testWidgets('a cancel refused leaves the request waiting, and says so', (tester) async {
      const uuid = '0f0f0f0f-0000-4000-8000-000000000002';
      await show(
        tester,
        seed: () => services.sharedOperations.put(
          SharedOperationsCompanion.insert(
            uuid: uuid,
            role: 'member',
            state: 'shared',
            learnedFrom: 'lofi',
            ownerCall: const Value('KI2D'),
            status: const Value('pending'),
          ),
        ),
      );
      final s = t.home.shared;
      // Signed out meanwhile: the write is refused as not allowed.
      services.db.recordMaker = null;

      await tester.longPress(find.text(s.waiting));
      await settle(tester);
      await tester.tap(find.widgetWithText(FilledButton, s.cancelRequest));
      await settle(tester);

      expect((await tester.runAsync(() => services.sharedOperations.get(uuid)))?.status, 'pending');
      expect(find.text(s.waiting), findsOneWidget);
      expect(services.statusBar.activeNotices.map((n) => n.title), contains(s.cancelRequestFailed));
      await unmount(tester);
    });

    testWidgets('a share heard nearby offers Join', (tester) async {
      await show(tester);
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Scaffold(
              body: SharedGroupExtraRow(
                services: services,
                entry: (operation: null, row: null, nearby: const PeerShare(operationUuid: 'x', code: 'K7Q2XM', call: 'KI2D', title: 'Field Day')),
              ),
            ),
          ),
        ),
      );

      expect(find.textContaining('KI2D Field Day', findRichText: true), findsOneWidget);
      expect(find.text(t.home.shared.nearby), findsOneWidget);
      expect(find.widgetWithText(FilledButton, t.home.shared.join), findsOneWidget);
      await unmount(tester);
    });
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
