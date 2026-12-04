// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What a device records about the shared operations it holds
// (docs/design/shared-operations.md §6.1), and the ordinary operation list
// leaving them to the Shared group. The trap in the list: the owner's own
// operation leaves the ordinary list while shared, but must come back once
// the sharing ends — it is an ordinary operation of theirs again — while a
// member's stays out, read-only, until it is purged.

import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late HaLoDatabase db;
  late SharedOperationsRepository shared;
  late OperationsRepository operations;

  setUp(() {
    db = HaLoDatabase(NativeDatabase.memory());
    shared = SharedOperationsRepository(db);
    operations = OperationsRepository(db);
  });
  tearDown(() => db.close());

  SharedOperationsCompanion role(String uuid, {String role = 'member', String state = 'shared'}) =>
      SharedOperationsCompanion.insert(uuid: uuid, role: role, state: state, learnedFrom: 'lofi');

  Future<Set<String>> ordinaryList() async => {for (final op in await operations.watchAll(includeShared: false).first) op.uuid};

  test('the ordinary list leaves out what the Shared group shows, and takes the owner\'s back once its sharing ends', () async {
    final plain = await operations.create(stationCall: 'KI2D');
    final membership = await operations.create(stationCall: 'W1AW');
    final ownShared = await operations.create(stationCall: 'KI2D');
    final ownEnded = await operations.create(stationCall: 'KI2D');
    final endedMembership = await operations.create(stationCall: 'W1AW');
    await shared.put(role(membership.uuid));
    await shared.put(role(ownShared.uuid, role: 'owner'));
    await shared.put(role(ownEnded.uuid, role: 'owner', state: 'ended'));
    await shared.put(role(endedMembership.uuid, state: 'ended'));

    expect(await ordinaryList(), {plain.uuid, ownEnded.uuid});
    expect((await operations.watchAll().first).map((op) => op.uuid), hasLength(5), reason: 'every other list keeps them, links included');
  });

  // A caller that knows only part of the row, as LoFi's answer leaves out
  // what the device keeps for itself, must not wipe the rest.
  test('a membership is recorded, updated by the columns given, and forgetting it takes its member rows', () async {
    await shared.put(role('op-1').copyWith(level: const Value('log'), status: const Value('pending'), copy: const Value('declined')));
    await shared.put(role('op-1').copyWith(status: const Value('active')));
    await shared.putMember('op-1', {
      'deviceTag': 'a' * 32,
      'status': 'active',
      'at': {'status': 1764518400000, 'call': 1764518100000},
    }, synced: true);

    final held = await shared.get('op-1');
    expect((held?.status, held?.level, held?.copy), ('active', 'log', 'declined'));
    expect(await shared.watchMembers('op-1').first, hasLength(1));
    final stored = await db.select(db.sharedMembers).getSingle();
    expect(stored.updatedAtMillis, 1764518400000, reason: 'the latest of its field stamps');

    await shared.remove('op-1');
    expect(await shared.get('op-1'), isNull);
    expect(await shared.watchMembers('op-1').first, isEmpty);
  });

  test('a member row that names no device is refused rather than stored under an empty key', () async {
    expect(() => shared.putMember('op-1', {'status': 'active'}, synced: false), throwsArgumentError);
  });
}
