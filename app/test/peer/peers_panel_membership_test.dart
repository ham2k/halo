// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A Peers row for a device admitted by a shared operation's member list
// (docs/design/shared-operations.md §6.6). Membership never prompts, so the
// row is the only way to pair it, and the only place either operator sees
// that a pairing is being asked. The traps: a connected row with no Link
// (nothing on screen could ever pair the two), and a row reading Connected
// while the far operator waits on an answer.

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/peer/peer_service.dart';
import 'package:ham2k_logger/views/peers_panel.dart';
import 'package:material_ui/material_ui.dart';

import '../support/halo_test_support.dart';
import '../support/peer_network_fakes.dart';
import '../support/wait_for.dart';

const _ownerTag = 'owner-account';
const _memberTag = 'b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0';

void main() {
  late HaLoServices services;
  late PeerService laptop;
  late PeerService phone;
  late HaLoDatabase phoneDb;

  PeerService serviceOn(HaLoDatabase db, FakeLan lan, String deviceId, String name, String accountTag) {
    final service = PeerService(
      db: db,
      outbox: PeerOutbox(db),
      operations: OperationsRepository(db),
      qsos: QsosRepository(db),
      localDeviceId: deviceId,
      localDeviceName: name,
      beaconPort: fakeBeaconPort,
      network: lan.host().network,
    );
    service.localAccountTag = () => accountTag;
    return service;
  }

  /// The laptop owns operation X and lists the phone as an active logger;
  /// the phone holds X as that member. Each admits the other for X alone.
  Future<void> bothAdmitted(WidgetTester tester) => tester.runAsync(() async {
    final harness = await makeHaLoServices(extensions: ExtensionServiceWithFakeHost());
    await harness.settings.setExperimentEnabled('p2p', true);
    await harness.settings.setPeerSyncEnabled(true);
    final lan = FakeLan();
    final laptopDb = harness.db..recordMaker = () => (deviceTag: 'a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0', accountTag: _ownerTag);
    phoneDb = HaLoDatabase(NativeDatabase.memory())..recordMaker = () => (deviceTag: _memberTag, accountTag: 'member-account');
    laptop = serviceOn(laptopDb, lan, 'device-a', 'Laptop', _ownerTag);
    phone = serviceOn(phoneDb, lan, 'device-b', 'Phone', 'member-account');

    final op = (await OperationsRepository(laptopDb).create(stationCall: 'KI2D')).uuid;
    await OperationsRepository(phoneDb).mergeFromPeer([
      {'uuid': op, 'stationCall': 'KI2D', 'updatedAtMillis': 1},
    ]);
    for (final (db, role) in [(laptopDb, 'owner'), (phoneDb, 'member')]) {
      final shared = SharedOperationsRepository(db);
      await shared.put(
        SharedOperationsCompanion.insert(
          uuid: op,
          role: role,
          state: 'shared',
          learnedFrom: 'lofi',
          ownerTag: const Value(_ownerTag),
          level: Value(role == 'member' ? 'log' : null),
          status: Value(role == 'member' ? 'active' : null),
        ),
      );
      await shared.putMember(op, {'deviceTag': _memberTag, 'status': 'active', 'level': 'log'}, synced: true);
    }
    services = HaLoServices(harness.db, harness.settings, extensions: ExtensionServiceWithFakeHost()..settings = harness.settings, peerService: laptop);
    await laptop.setOpenOperation(op);
    await phone.setOpenOperation(op);
    await waitFor('both admitted', () => [laptop, phone].every((s) => s.peers.values.any((r) => r.session?.admitted == true)));
  });

  /// Until [condition] holds, alternating pumps with real time: a tap starts
  /// its work in the test's fake-time zone, and the links answer in real
  /// time, so each needs the other to move.
  Future<void> until(WidgetTester tester, String what, bool Function() condition) async {
    for (var i = 0; i < 200 && !condition(); i++) {
      await tester.pump();
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
    }
    expect(condition(), isTrue, reason: 'timed out waiting for $what');
  }

  Future<void> pump(WidgetTester tester, {ThemeData? theme}) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          theme: theme,
          home: Scaffold(body: PeersPanel(services: services)),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
  }

  /// Unmounts the panel, then stops both services and closes the phone's
  /// database: left running, their beacons and dials outlive the test and
  /// cross-wire the next one.
  Future<void> shutDown(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 10));
    }
    await tester.runAsync(() async {
      for (final service in [laptop, phone]) {
        await service.setEnabled(false);
        service.dispose();
      }
      await phoneDb.close();
    });
  }

  /// [body] with both devices admitted, shut down whether or not it passes.
  Future<void> withBothAdmitted(WidgetTester tester, Future<void> Function() body) async {
    await bothAdmitted(tester);
    try {
      await body();
    } finally {
      await shutDown(tester);
    }
  }

  testWidgets('a connected member offers Add and Join, and an Add waits on the other operator, who is asked to join', (tester) async {
    await withBothAdmitted(tester, () async {
      await pump(tester);
      final peers = t.settings.peers;
      expect(find.text(peers.connected), findsOneWidget);
      expect(find.widgetWithText(TextButton, peers.add), findsOneWidget);
      expect(find.widgetWithText(TextButton, peers.join), findsOneWidget);

      await tester.tap(find.widgetWithText(TextButton, peers.add));
      await until(tester, 'the phone to be asked', () => phone.pendingPairing != null);
      await tester.pump();
      expect(phone.pendingPairing!.session!.peerOffer, isNotNull, reason: "the phone's operator is asked to join, not to add");
      expect(find.text(peers.waitingForThem), findsOneWidget);
      expect(find.widgetWithText(TextButton, peers.add), findsNothing);
    });
  });

  testWidgets('a connected member wears the connected dot', (tester) async {
    // `connected` is `positive` in the built-in theme, as `solar.good` is, and
    // `pending` is `tertiary`: a dot on either of those, or the two tokens
    // swapped, passes on the built-in colors.
    const connected = Color(0xFF7A1FA2), pending = Color(0xFF1FA27A);
    await withBothAdmitted(tester, () async {
      await pump(tester, theme: haloThemeWith({'connected': connected.toARGB32(), 'pending': pending.toARGB32()}));
      expect(find.text(t.settings.peers.connected), findsOneWidget);

      final dot = find.descendant(
        of: find.widgetWithText(ListTile, 'Phone'),
        matching: find.byWidgetPredicate((w) => w is Container && w.decoration is BoxDecoration && (w.decoration! as BoxDecoration).shape == BoxShape.circle),
      );
      expect((tester.widget<Container>(dot).decoration! as BoxDecoration).color, connected);
    });
  });

  testWidgets("the far operator's Add puts Join on this row, saying who offers", (tester) async {
    await withBothAdmitted(tester, () async {
      phone.requestLink('device-a');
      await until(tester, 'the laptop to be asked', () => laptop.pendingPairing != null);
      await pump(tester);
      expect(find.text('Phone ${t.settings.peers.offersToAdd}'), findsOneWidget);
      expect(find.widgetWithText(FilledButton, t.settings.peers.join), findsOneWidget);
    });
  });

  testWidgets("the far operator's Join puts Add on this row, saying who asks", (tester) async {
    await withBothAdmitted(tester, () async {
      phone.requestLink('device-a', join: true);
      await until(tester, 'the laptop to be asked', () => laptop.pendingPairing != null);
      await pump(tester);
      expect(find.text('Phone ${t.settings.peers.asksToJoin}'), findsOneWidget);
      expect(find.widgetWithText(FilledButton, t.settings.peers.add), findsOneWidget);
    });
  });
}
