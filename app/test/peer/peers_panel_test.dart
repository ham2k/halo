// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Peer Devices settings panel (HALO-310). The service beneath it has its
// own end-to-end tests; these cover what those cannot — that the panel
// reflects the switch, lists what is paired, and that the destructive action
// asks first.

import 'dart:convert';

import 'package:drift/native.dart';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/peer/peer_beacon_types.dart';
import 'package:ham2k_logger/services/peer/peer_service.dart';
import 'package:ham2k_logger/views/peers_panel.dart';

import '../support/peer_network_fakes.dart';

import '../support/halo_test_support.dart';
import '../support/wait_for.dart';

void main() {
  late HaLoDatabase db;
  late SettingsService settings;
  late HaLoServices services;

  setUp(() async {
    final harness = await makeHaLoServices(extensions: ExtensionServiceWithFakeHost());
    services = harness.services;
    db = harness.db;
    settings = harness.settings;
  });

  /// Explicit pumps, never pumpAndSettle: the paired-device list is a
  /// StreamBuilder over a live drift query, which keeps the tree scheduling
  /// frames — pumpAndSettle waits out its full 10-minute budget and then
  /// fails, naming whatever test happened to be running.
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

  /// Tears the tree down INSIDE the test body.
  ///
  /// The paired-device list holds a drift query stream, and drift schedules a
  /// zero-duration timer from `StreamQueryStore.markAsClosed` when that
  /// stream is cancelled. Left to teardown, that timer is still pending when
  /// the binding checks, and every test fails with "A Timer is still pending"
  /// naming nothing useful. Unmounting here lets it fire first.
  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    // Several: drift's close path schedules a timer whose handler can
    // schedule the next step of the same teardown, so one pump is not
    // enough to drain it.
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 10));
    }
  }

  group('the EXP P2P gate', () {
    /// A services bundle whose peer service runs on an in-memory segment, so
    /// the "gate open" case can actually start without touching the real
    /// discovery port (or another HaLo running on this machine).
    Future<HaLoServices> servicesOnFakeLan() async {
      final peer = PeerService(
        db: db,
        outbox: PeerOutbox(db),
        operations: OperationsRepository(db),
        qsos: QsosRepository(db),
        localDeviceId: 'local',
        localDeviceName: 'Local',
        network: FakeLan().host().network,
      );
      addTearDown(() async {
        await peer.setEnabled(false);
        peer.dispose();
      });
      return HaLoServices(db, settings, extensions: ExtensionServiceWithFakeHost()..settings = settings, peerService: peer);
    }

    test('with the experiment off, an open operation and the switch on start nothing', () async {
      final withPeer = await servicesOnFakeLan();
      await settings.setPeerSyncEnabled(true);
      withPeer.openOperationContext('op-1');
      // Not merely "no UI": nothing may bind, announce, or be reachable.
      expect(withPeer.peerService.running, isFalse);
    });

    test('with the experiment on, the same state does start sharing', () async {
      await settings.setExperimentEnabled('p2p', true);
      final withPeer = await servicesOnFakeLan();
      await settings.setPeerSyncEnabled(true);
      withPeer.openOperationContext('op-1');
      await waitFor('sharing to start', () => withPeer.peerService.running);
      expect(withPeer.peerService.sharedOperationUuid, 'op-1');
    });

    test('turning the experiment back off tears down a running session', () async {
      await settings.setExperimentEnabled('p2p', true);
      final withPeer = await servicesOnFakeLan();
      await settings.setPeerSyncEnabled(true);
      withPeer.openOperationContext('op-1');
      await waitFor('sharing to start', () => withPeer.peerService.running);

      await settings.setExperimentEnabled('p2p', false);
      withPeer.updatePeerSharing();
      // A device already on the network must leave it when the gate closes.
      await waitFor('sharing to stop', () => !withPeer.peerService.running);
    });
  });

  testWidgets('the switch is off by default, and says what turning it on would do', (tester) async {
    await pump(tester);
    final toggle = tester.widget<SwitchListTile>(find.byType(SwitchListTile));
    expect(toggle.value, isFalse);
    // One description in both states: it describes what the switch is FOR,
    // so an operator deciding whether to turn it on reads the same promise
    // the one who already did sees.
    expect(find.text(t.settings.peers.enableDescription), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('turning the switch on persists it', (tester) async {
    await pump(tester);
    await tester.tap(find.byType(SwitchListTile));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(settings.peerSyncEnabled, isTrue);
    expect(find.text(t.settings.peers.enableDescription), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('with no device added it says so, rather than showing an empty space', (tester) async {
    await pump(tester);
    expect(find.text(t.settings.peers.noDevicesYet), findsOneWidget);
    await unmount(tester);
  });

  testWidgets("a guest is listed by name, with a short id to check against, and who added it", (tester) async {
    // A real device id is a v4 UUID, and the row shows only its first group:
    // an 8-character fixture would pass whether the shortening works, breaks,
    // or is deleted.
    const deviceId = '6f1c2a90-8f3e-4d21-9b77-2ce20b8dff84';
    final groups = services.peerService.groups;
    await groups.approve('${peerGroupPrefix}test', deviceId: deviceId, name: 'Phone', localName: 'Laptop');
    await pump(tester);

    expect(find.text('Phone'), findsOneWidget);
    expect(find.text('6f1c2a90'), findsOneWidget);
    expect(find.text(deviceId), findsNothing, reason: 'the full id belongs to no row — it is what the short form replaces');
    expect(find.textContaining(t.settings.peers.guestAddedBy(name: 'Laptop')), findsOneWidget);
    expect(find.text(t.settings.peers.noDevicesYet), findsNothing);
    await unmount(tester);
  });

  testWidgets('a Bluetooth failure is on screen — it is the only signal there is', (tester) async {
    // The panel has no positive "Bluetooth is on" row any more, so this
    // string is the ONLY thing that distinguishes a refused radio from an
    // empty room. Deleting the row would otherwise break nothing visible.
    await settings.setPeerSyncEnabled(true);
    services.peerService.bleError = 'Bluetooth is turned off';
    await pump(tester);

    expect(find.text(t.settings.peers.bleProblem(error: 'Bluetooth is turned off')), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('a device whose hello is still unanswered wears the pending dot', (tester) async {
    // `pending` is `tertiary` in the built-in theme, as `self` and the logging
    // area's accent are, and `connected` is `positive`: a dot on any of
    // those, or the two tokens swapped, passes on the built-in colors.
    const pending = Color(0xFF7A1FA2), connected = Color(0xFF1FA27A);
    final lan = FakeLan();
    PeerService? peer;
    try {
      // Built in real time, not only started there: constructed in the test's
      // fake-time zone, the service never comes up.
      await tester.runAsync(() async {
        final started = peer = PeerService(
          db: db,
          outbox: PeerOutbox(db),
          operations: OperationsRepository(db),
          qsos: QsosRepository(db),
          localDeviceId: 'device-a',
          localDeviceName: 'Laptop',
          beaconPort: fakeBeaconPort,
          network: lan.host().network,
        );
        services = HaLoServices(db, settings, extensions: ExtensionServiceWithFakeHost()..settings = settings, peerService: started);
        await settings.setExperimentEnabled('p2p', true);
        await settings.setPeerSyncEnabled(true);
        services.openOperationContext('op-1');
        await waitFor('sharing to start', () => started.running);
        // A far end that takes the link and says nothing: the session stays
        // where every session starts.
        final silent = lan.host();
        final server = await silent.network.bindLinkServer();
        final beacon = PeerBeacon(deviceId: 'device-b', deviceName: 'Phone', port: server.port);
        lan.sendRaw(utf8.encode(jsonEncode(beacon.toJson())), port: fakeBeaconPort, from: silent.address);
        await waitFor('the dial', () => started.peers['device-b']?.session?.state == PeerSessionState.handshaking);
      });
      await pump(tester, theme: haloThemeWith({'pending': pending.toARGB32(), 'connected': connected.toARGB32()}));

      final dot = find.descendant(
        of: find.widgetWithText(ListTile, 'Phone'),
        matching: find.byWidgetPredicate((w) => w is Container && w.decoration is BoxDecoration && (w.decoration! as BoxDecoration).shape == BoxShape.circle),
      );
      expect((tester.widget<Container>(dot).decoration! as BoxDecoration).color, pending);
    } finally {
      // Whether or not it passes, and whether or not the unmount does: left
      // running, the service's beacons and retries outlive the test.
      try {
        await unmount(tester);
      } finally {
        await tester.runAsync(() async {
          await peer?.setEnabled(false);
          peer?.dispose();
        });
      }
    }
  });

  testWidgets('a device met with nothing asked either way reads as not added, not as waiting', (tester) async {
    // Strangers meet quietly until one operator taps Add or Join: "Waiting
    // for the other device" would claim a request nobody made.
    final lan = FakeLan();
    final phoneDb = HaLoDatabase(NativeDatabase.memory());
    PeerService? laptop;
    PeerService? phone;
    PeerService on(HaLoDatabase db, String id, String name) => PeerService(
      db: db,
      outbox: PeerOutbox(db),
      operations: OperationsRepository(db),
      qsos: QsosRepository(db),
      localDeviceId: id,
      localDeviceName: name,
      beaconPort: fakeBeaconPort,
      network: lan.host().network,
    );
    try {
      await tester.runAsync(() async {
        final started = laptop = on(db, 'device-a', 'Laptop');
        phone = on(phoneDb, 'device-b', 'Phone');
        services = HaLoServices(db, settings, extensions: ExtensionServiceWithFakeHost()..settings = settings, peerService: started);
        await settings.setExperimentEnabled('p2p', true);
        await settings.setPeerSyncEnabled(true);
        services.openOperationContext('op-1');
        await phone!.setOpenOperation('op-1');
        await waitFor('the two to meet', () => started.peers['device-b']?.session?.state == PeerSessionState.needsPairing);
      });
      await pump(tester);
      expect(find.text(t.settings.peers.notAdded), findsOneWidget);
      expect(find.text(t.settings.peers.waitingForThem), findsNothing);
    } finally {
      try {
        await unmount(tester);
      } finally {
        await tester.runAsync(() async {
          for (final service in [laptop, phone]) {
            await service?.setEnabled(false);
            service?.dispose();
          }
          await phoneDb.close();
        });
      }
    }
  });

  testWidgets('a device of the group heard only through another reads as linked indirectly, by name', (tester) async {
    // The ring links a device to four others: read as "Not connected", every
    // further one would look like a fault, with its radio on the list.
    final lan = FakeLan();
    final (dbB, dbC) = (HaLoDatabase(NativeDatabase.memory()), HaLoDatabase(NativeDatabase.memory()));
    final hosts = [lan.host(), lan.host(), lan.host()];
    hosts[0].unreachable.add(hosts[2].address);
    hosts[2].unreachable.add(hosts[0].address);
    final started = <PeerService>[];
    try {
      await tester.runAsync(() async {
        for (final (i, db) in [db, dbB, dbC].indexed) {
          started.add(
            PeerService(
              db: db,
              outbox: PeerOutbox(db),
              operations: OperationsRepository(db),
              qsos: QsosRepository(db),
              localDeviceId: 'device-$i',
              localDeviceName: 'Device $i',
              beaconPort: fakeBeaconPort,
              network: hosts[i].network,
            ),
          );
          for (var other = 0; other < 3; other++) {
            if (other != i) await started[i].groups.groupWith('device-$other', name: 'Device $other');
          }
        }
        services = HaLoServices(db, settings, extensions: ExtensionServiceWithFakeHost()..settings = settings, peerService: started.first);
        await settings.setExperimentEnabled('p2p', true);
        await settings.setPeerSyncEnabled(true);
        services.openOperationContext('op-1');
        await started[1].setEnabled(true);
        await started[2].setEnabled(true);
        await waitFor('the far one to be heard', () => started.first.isPresent('device-2'));
        await waitFor('the near one', () => started.first.peers['device-1']?.session?.established ?? false);
      });
      await pump(tester);
      expect(find.descendant(of: find.widgetWithText(ListTile, 'Device 2'), matching: find.textContaining(t.settings.peers.linkedIndirectly)), findsOneWidget);
      expect(find.textContaining(t.settings.peers.linkedIndirectly), findsOneWidget, reason: 'the near one has a link of its own');
    } finally {
      try {
        await unmount(tester);
      } finally {
        await tester.runAsync(() async {
          for (final service in started) {
            await service.setEnabled(false);
            service.dispose();
          }
          await dbB.close();
          await dbC.close();
        });
      }
    }
  });

  group('the nearby group', () {
    test('a linked device that is also beaconing is not listed a second time', () {
      // It belongs to the linked group, which carries its live status.
      // Listing it here too shows one box as two — what a Nearby section
      // beside an Allowed Devices one did.
      expect(unlinkedPeerDeviceIds({'mine'}, ['mine', 'stranger']), ['stranger']);
    });

    test('a device nobody has linked is listed', () {
      expect(unlinkedPeerDeviceIds(const <String>{}, ['stranger']), ['stranger']);
    });
  });

  testWidgets('an address typed for a device no beacon reaches is kept, listed, and can be removed', (tester) async {
    // Kept across restarts: a device across a VPN has no other way to be
    // found again (docs/design/peer-network.md §4.3).
    await settings.setPeerSyncEnabled(true);
    await pump(tester);
    final strings = t.settings.peers;

    await tester.ensureVisible(find.text(strings.addAddress));
    await tester.pump();
    await tester.tap(find.text(strings.addAddress));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.enterText(find.widgetWithText(TextField, strings.addressLabel), '  shack-laptop.example.ts.net ');
    await tester.tap(find.widgetWithText(FilledButton, strings.addAddressButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(settings.peerTypedAddresses, ['shack-laptop.example.ts.net']);
    expect(find.text('shack-laptop.example.ts.net'), findsOneWidget);
    expect(find.text(strings.addressNotFound), findsOneWidget);

    await tester.tap(find.widgetWithText(TextButton, strings.removeAddress));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    expect(settings.peerTypedAddresses, isEmpty);
    expect(find.text('shack-laptop.example.ts.net'), findsNothing);
    await unmount(tester);
  });

  testWidgets('an address with a port is refused in the dialog, not kept to go unfound forever', (tester) async {
    await settings.setPeerSyncEnabled(true);
    await pump(tester);
    final strings = t.settings.peers;

    await tester.ensureVisible(find.text(strings.addAddress));
    await tester.pump();
    await tester.tap(find.text(strings.addAddress));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.enterText(find.widgetWithText(TextField, strings.addressLabel), 'shack-laptop.example.ts.net:7373');
    await tester.tap(find.widgetWithText(FilledButton, strings.addAddressButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text(strings.addressInvalid), findsOneWidget);
    expect(settings.peerTypedAddresses, isEmpty);
    await tester.tap(find.text(t.common.cancel));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await unmount(tester);
  });

  testWidgets('removing a guest asks first, and cancelling really does nothing', (tester) async {
    final groups = services.peerService.groups;
    await groups.approve('${peerGroupPrefix}test', deviceId: 'device-b', name: 'Phone', localName: 'Laptop');
    await pump(tester);

    await tester.tap(find.byIcon(MdiIcons.close));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text(t.settings.peers.removeTitle(name: 'Phone')), findsOneWidget);

    await tester.tap(find.text(t.common.cancel));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(
      (await groups.all()).firstWhere((r) => r.deviceId == 'device-b').status,
      PeerGuestStatus.active,
      reason: 'cancelling a destructive confirm must not perform it',
    );

    await tester.tap(find.byIcon(MdiIcons.close));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.widgetWithText(FilledButton, t.settings.peers.remove));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(
      (await groups.all()).firstWhere((r) => r.deviceId == 'device-b').status,
      PeerGuestStatus.removed,
      reason: 'removed, not deleted: the removal has to reach the group and stick',
    );
    await unmount(tester);
  });
}
