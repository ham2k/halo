// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Carrying and relaying (docs/design/peer-network.md §5, §5.1): a device
// carries every shared operation it holds, open or not, and passes on what
// it merged from one peer to the others.

import 'dart:async';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

import 'support/memory_link.dart';

const _ownerAccount = 'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa';
const _ownerDevice = 'a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0';
const _firstAccount = 'bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb';
const _firstDevice = 'b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0';
const _secondAccount = 'cccccccccccccccccccccccccccccccc';
const _secondDevice = 'c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0';

class _Device {
  _Device(this.deviceId, {required this.deviceTag, required this.accountTag}) {
    db = HaLoDatabase(NativeDatabase.memory())..recordMaker = () => (deviceTag: deviceTag, accountTag: accountTag);
    operations = OperationsRepository(db, onChange: () => outbox.notifyChanged());
    qsos = QsosRepository(db, onChange: () => outbox.notifyChanged());
    outbox = PeerOutbox(db)..onScanned = () => unawaited(_push());
    shared = SharedOperationsRepository(db);
  }

  final String deviceId;
  final String deviceTag;
  final String accountTag;
  late final HaLoDatabase db;
  late final OperationsRepository operations;
  late final QsosRepository qsos;
  late final PeerOutbox outbox;
  late final SharedOperationsRepository shared;
  final sessions = <PeerSession>[];

  Future<void> _push() async {
    for (final session in sessions) {
      await session.pushLocal();
    }
  }

  /// A session over [link], with [open] open and [carries] carried. Wired
  /// as the app wires it: a merged batch is scanned at once.
  PeerSession session(PeerLink link, {String? open, Set<String> carries = const {}}) {
    final session = PeerSession(
      link: link,
      localDeviceId: deviceId,
      localDeviceName: deviceId,
      localAccountTag: accountTag,
      localDeviceTag: deviceTag,
      sharedOperationUuid: open,
      carriedOperations: carries,
      outbox: outbox,
      cursors: PeerCursorStore(db),
      groups: PeerGroupStore(db, localDeviceId: deviceId),
      operations: operations,
      qsos: qsos,
      onMerged: (_) => unawaited(outbox.scanNow()),
    );
    sessions.add(session);
    return session;
  }

  Future<void> holds(String uuid, {required String role, String level = 'log'}) => shared.put(
    SharedOperationsCompanion.insert(
      uuid: uuid,
      role: role,
      state: 'shared',
      learnedFrom: 'lofi',
      ownerTag: const Value(_ownerAccount),
      level: Value(role == 'member' ? level : null),
      status: Value(role == 'member' ? 'active' : null),
    ),
  );

  Future<void> member(String uuid, String tag, {String level = 'log'}) =>
      shared.putMember(uuid, {'deviceTag': tag, 'status': 'active', 'level': level, 'removed': false}, synced: true);

  Future<String?> callOf(String uuid) async => (await qsos.byUuids([uuid])).firstOrNull?.theirCall;

  /// The outbox's debounce first: a scan it fires after the close would
  /// fail on a closed database.
  Future<void> dispose() async {
    outbox.dispose();
    await db.close();
  }
}

/// Links [a] and [b] and starts both sessions.
Future<void> _link(_Device a, _Device b, {String? aOpen, Set<String> aCarries = const {}, String? bOpen, Set<String> bCarries = const {}}) async {
  final links = MemoryLinkPair();
  await a.session(links.a, open: aOpen, carries: aCarries).start();
  await b.session(links.b, open: bOpen, carries: bCarries).start();
}

/// Settles until [check] holds, or gives up after a few rounds: a relay
/// crosses two links, each with its own database work.
Future<void> _until(Future<bool> Function() check) async {
  for (var i = 0; i < 20 && !await check(); i++) {
    await settle();
  }
}

void main() {
  // Three devices, three in-memory databases: on purpose.
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  group('the outbox', () {
    late _Device device;

    setUp(() => device = _Device('laptop', deviceTag: _ownerDevice, accountTag: _ownerAccount));
    tearDown(() => device.dispose());

    test('holds every operation it carries, and reads one that joins in full', () async {
      // The stamps are one counter for every operation: an operation joining
      // with the others' mark would lose everything stored before it.
      final first = await device.operations.create(stationCall: 'K1HQ');
      final second = await device.operations.create(stationCall: 'K1HQ');
      final early = await device.qsos.add(second.uuid, {
        'their': {'call': 'W1AW'},
      });
      device.outbox.carried = {first.uuid};
      await device.qsos.add(first.uuid, {
        'their': {'call': 'K2AA'},
      });
      await device.outbox.scanNow();

      device.outbox.carried = {first.uuid, second.uuid};
      await device.outbox.scanNow();
      expect((await device.outbox.eventsSince(second.uuid, 0)).map((e) => e.recordUuid), contains(early.uuid));

      device.outbox.carried = {second.uuid};
      final dropped = await device.qsos.add(first.uuid, {
        'their': {'call': 'K3BB'},
      });
      await device.outbox.scanNow();
      expect(
        (await device.outbox.eventsSince(first.uuid, 0)).map((e) => e.recordUuid),
        isNot(contains(dropped.uuid)),
        reason: 'what is not carried is not recorded',
      );
    });

    test('a scan asked for while one runs is run after it, not dropped', () async {
      // A batch merged from a peer is scanned at once (§5.1). Were the
      // second call a no-op, what arrived during the first scan would wait
      // for the next write.
      final op = await device.operations.create(stationCall: 'K1HQ');
      device.outbox.carried = {op.uuid};
      await device.outbox.scanNow();
      // Something for the first scan to write, so it is still writing when
      // the second is asked for.
      await device.qsos.add(op.uuid, {
        'their': {'call': 'K2AA'},
      });
      final running = device.outbox.scanNow();
      final late = await device.qsos.add(op.uuid, {
        'their': {'call': 'W1AW'},
      });
      unawaited(device.outbox.scanNow());
      await running;
      await settle();
      expect((await device.outbox.eventsSince(op.uuid, 0)).map((e) => e.recordUuid), contains(late.uuid));
    });

    /// The newest version of [uuid] the outbox holds for [op].
    Future<Map<String, dynamic>> latest(String op, String uuid) async =>
        jsonDecodeMap((await device.outbox.eventsSince(op, 0)).lastWhere((e) => e.recordUuid == uuid).data)!;

    test('records a version that wins a tie, though its stamp is the one already recorded', () async {
      // Every device keeps the tie's winner (shared-operations.md §6.4);
      // matched on its stamp alone, this one would keep it and pass on the
      // loser, and the room would stay split.
      final op = (await device.operations.create(stationCall: 'K1HQ')).uuid;
      device.outbox.carried = {op};
      Map<String, dynamic> version(String call, String dev) => {
        'uuid': 'q1',
        'operation': op,
        'their': {'call': call},
        'band': '20m',
        'mode': 'SSB',
        'startAtMillis': 1000,
        'updatedAtMillis': 5000,
        'changedBy': {'dev': dev, 'level': 'owner', 'at': 5000},
      };
      await device.qsos.mergeFromPeer([version('W1AW', _ownerDevice)]);
      await device.outbox.scanNow();
      await device.qsos.mergeFromPeer([version('W1AX', 'f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0')]);
      expect(await device.callOf('q1'), 'W1AX', reason: 'the higher maker wins the tie');

      await device.outbox.scanNow();
      expect(((await latest(op, 'q1'))['their'] as Map)['call'], 'W1AX');
    });

    test('records a deletion LoFi repairs at the stamp already recorded', () async {
      // An operation's contact deleted on the web comes back as a tombstone
      // at the live copy's own stamp (`inboundRepairsTombstone`). Missed, the
      // devices that are offline from LoFi keep the contact alive.
      final op = (await device.operations.create(stationCall: 'K1HQ')).uuid;
      device.outbox.carried = {op};
      final record = {
        'uuid': 'q1',
        'operation': op,
        'their': {'call': 'W1AW'},
        'band': '20m',
        'mode': 'SSB',
        'startAtMillis': 1000,
        'updatedAtMillis': 5000,
      };
      await device.qsos.mergeFromSync([record]);
      await device.outbox.scanNow();
      await device.qsos.mergeFromSync([
        {...record, 'deleted': true},
      ]);
      expect(
        (await (device.db.select(device.db.qsos)..where((q) => q.uuid.equals('q1'))).getSingle()).deleted,
        isTrue,
        reason: 'the tombstone repaired the row',
      );

      await device.outbox.scanNow();
      expect((await latest(op, 'q1'))['deleted'], isTrue);
    });

    test('announces what it recorded even when a later operation fails to record', () async {
      // The first operation's mark is already past its new rows: unannounced
      // now, no later scan would announce them, and its peers would not hear
      // of a contact until the next one.
      final first = (await device.operations.create(stationCall: 'K1HQ')).uuid;
      final second = (await device.operations.create(stationCall: 'K1HQ')).uuid;
      final broken = await device.qsos.add(second, {
        'their': {'call': 'K2AA'},
      });
      device.outbox.carried = {first, second};
      await device.outbox.scanNow();
      var announced = 0;
      device.outbox.onScanned = () => announced++;

      await device.qsos.add(first, {
        'their': {'call': 'W1AW'},
      });
      await device.db.customStatement("UPDATE qsos SET data = '{' WHERE uuid = ?", [broken.uuid]);
      await expectLater(device.outbox.scanNow(), throwsA(isA<FormatException>()));
      expect(announced, 1);
    });
  });

  group('carrying', () {
    late _Device owner;
    late _Device first;
    late String op;

    setUp(() async {
      owner = _Device('owner-laptop', deviceTag: _ownerDevice, accountTag: _ownerAccount);
      first = _Device('first-phone', deviceTag: _firstDevice, accountTag: _firstAccount);
      op = (await owner.operations.createFromData({
        'stationCall': 'K1HQ',
        'sharing': {'state': 'shared', 'ownerTag': _ownerAccount},
      })).uuid;
      await owner.holds(op, role: 'owner');
      await owner.member(op, _firstDevice);
      await first.operations.mergeFromSync([
        {...(await owner.operations.get(op))!.data, 'uuid': op},
      ]);
      await first.holds(op, role: 'member');
      await first.member(op, _firstDevice);
    });

    tearDown(() async {
      await owner.dispose();
      await first.dispose();
    });

    test("a member with its own log open still serves the shared one, and keeps its own log to itself", () async {
      // A member who switches to their own log keeps passing the shared one
      // on (§5). Served only while open, the contacts logged on the shared
      // operation would stay on this phone until it was opened again.
      final own = await first.operations.create(stationCall: 'K2AA');
      final logged = await first.qsos.add(op, {
        'their': {'call': 'W1AW'},
      });
      await first.qsos.add(own.uuid, {
        'their': {'call': 'N0OWN'},
      });
      first.outbox.carried = {op, own.uuid};
      await first.outbox.scanNow();
      owner.outbox.carried = {op};

      await _link(owner, first, aOpen: op, aCarries: {op}, bOpen: own.uuid, bCarries: {op});
      await _until(() async => await owner.callOf(logged.uuid) != null);

      expect(await owner.callOf(logged.uuid), 'W1AW');
      expect(await owner.operations.get(own.uuid), isNull, reason: 'an unshared operation does not cross accounts');
    });

    test('tells a peer only the operations it serves that peer, and a stranger none, never in the hello', () async {
      // The list names shared operations. The address book tells a stranger
      // none (peer-network.md §4.5), and a hello crosses before anything
      // says what the peer may be told.
      final other = (await owner.operations.createFromData({
        'stationCall': 'K1HQ',
        'sharing': {'state': 'shared', 'ownerTag': _ownerAccount},
      })).uuid;
      await owner.holds(other, role: 'owner');

      Future<List<PeerMessage>> told(String deviceTag, String accountTag) async {
        final links = MemoryLinkPair();
        links.b.inbound.listen((_) {});
        await owner.session(links.a, carries: {op, other}).start();
        links.b.send(PeerMessage.hello(deviceId: 'peer-$deviceTag', deviceName: 'Peer', accountTag: accountTag, deviceTag: deviceTag).encode());
        await settle();
        return links.a.sent;
      }

      final toMember = await told(_firstDevice, _firstAccount);
      expect(toMember.firstWhere((m) => m.type == PeerMessageType.hello).fields.containsKey('carries'), isFalse);
      expect(toMember.lastWhere((m) => m.type == PeerMessageType.sharing).carries, {op});

      final toStranger = await told('e0e0e0e0e0e0e0e0e0e0e0e0e0e0e0e0', 'eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee');
      expect(toStranger.where((m) => m.type == PeerMessageType.sharing).expand((m) => m.carries), isEmpty);
    });

    test('catches up on one operation at a time', () async {
      // Each catch-up's first batch is a full one: asked for all at once, a
      // device carrying many operations would hold a GPS fix or a radio
      // command behind one full batch per operation.
      final second = (await owner.operations.createFromData({
        'stationCall': 'K1HQ',
        'sharing': {'state': 'shared', 'ownerTag': _ownerAccount},
      })).uuid;
      await first.holds(second, role: 'member');
      await first.member(second, _firstDevice);
      final links = MemoryLinkPair();
      links.b.inbound.listen((_) {});
      await first.session(links.a).start();
      links.b.send(PeerMessage.hello(deviceId: 'owner', deviceName: 'Owner', accountTag: _ownerAccount, deviceTag: _ownerDevice).encode());
      links.b.send(PeerMessage.sharing(null, carries: {op, second}).encode());
      await settle();
      List<String?> asked() => [
        for (final m in links.a.sent)
          if (m.type == PeerMessageType.catchUp) m.operationUuid,
      ];
      expect(asked(), hasLength(1));

      links.b.send(PeerMessage.eventsBatch(asked().single!, const [], hasMore: false).encode());
      await settle();
      expect(asked().toSet(), {op, second});
    });

    test('a device that stops carrying an operation stops serving it, and the peer stops asking', () async {
      first.outbox.carried = {op};
      owner.outbox.carried = {op};
      final links = MemoryLinkPair();
      final firstSession = first.session(links.b, carries: {op});
      await owner.session(links.a, open: op, carries: {op}).start();
      await firstSession.start();
      await settle();
      expect(firstSession.state, PeerSessionState.live);

      await firstSession.setSharing(null, carries: const {});
      await settle();
      final before = links.b.sent.length;
      final logged = await first.qsos.add(op, {
        'their': {'call': 'W1AW'},
      });
      await first.outbox.scanNow();
      await settle();
      expect(await owner.callOf(logged.uuid), isNull);
      expect(links.b.sent.skip(before).where((m) => m.type == PeerMessageType.events && m.events.isNotEmpty), isEmpty, reason: 'nothing pushed for it');
      expect(owner.sessions.single.state, isNot(PeerSessionState.syncing), reason: 'nothing left in train for what is no longer carried');
    });
  });

  group('relaying', () {
    late _Device owner;
    late _Device first;
    late _Device second;
    late String op;

    setUp(() async {
      owner = _Device('owner-laptop', deviceTag: _ownerDevice, accountTag: _ownerAccount);
      first = _Device('first-phone', deviceTag: _firstDevice, accountTag: _firstAccount);
      second = _Device('second-phone', deviceTag: _secondDevice, accountTag: _secondAccount);
      op = (await owner.operations.createFromData({
        'stationCall': 'K1HQ',
        'sharing': {'state': 'shared', 'ownerTag': _ownerAccount},
      })).uuid;
      final record = {...(await owner.operations.get(op))!.data, 'uuid': op};
      await owner.holds(op, role: 'owner');
      for (final device in [first, second]) {
        await device.operations.mergeFromSync([record]);
      }
      await first.holds(op, role: 'member');
      await second.holds(op, role: 'member', level: 'edit');
      for (final device in [owner, first, second]) {
        await device.member(op, _firstDevice);
        await device.member(op, _secondDevice, level: 'edit');
        device.outbox.carried = {op};
      }
    });

    tearDown(() async {
      await owner.dispose();
      await first.dispose();
      await second.dispose();
    });

    test('a contact logged on a device the owner never links to reaches the owner through one that links to both', () async {
      // Each device links to a few others, not to every one (§5): what one
      // neighbour merges is passed on, or the group splits at the first
      // device that is out of range of the logger.
      await _link(owner, first, aOpen: op, aCarries: {op}, bOpen: op, bCarries: {op});
      await _link(first, second, aOpen: op, aCarries: {op}, bOpen: op, bCarries: {op});
      await settle();

      final logged = await second.qsos.add(op, {
        'their': {'call': 'W1AW'},
      });
      await second.outbox.scanNow();
      await _until(() async => await owner.callOf(logged.uuid) != null);

      expect(await owner.callOf(logged.uuid), 'W1AW');
    });

    test("an editor's fix passed on by a logger is taken: the maker's level counts, not the sender's", () async {
      // Held to the level of the device it arrived from, the second phone's
      // fix would stop at the first, which may only log (§5.1).
      final ownerContact = await owner.qsos.add(op, {
        'their': {'call': 'K1ABC'},
      });
      await owner.outbox.scanNow();
      await _link(owner, first, aOpen: op, aCarries: {op}, bOpen: op, bCarries: {op});
      await _link(first, second, aOpen: op, aCarries: {op}, bOpen: op, bCarries: {op});
      await _until(() async => await second.callOf(ownerContact.uuid) != null);
      expect(await second.callOf(ownerContact.uuid), 'K1ABC', reason: "the owner's contact reached the second phone through the first");

      final held = (await second.qsos.byUuids([ownerContact.uuid])).single;
      await second.qsos.update(
        Qso(
          uuid: held.uuid,
          operationUuid: op,
          data: {
            ...held.data,
            'their': {'call': 'K1XYZ'},
          },
        ),
      );
      await second.outbox.scanNow();
      await _until(() async => await owner.callOf(ownerContact.uuid) == 'K1XYZ');

      expect(await owner.callOf(ownerContact.uuid), 'K1XYZ');
    });
  });
}
