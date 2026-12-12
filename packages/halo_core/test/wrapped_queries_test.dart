// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Which contacts Wrapped counts as the operator's year. A deck shared to the
// world that counts another operator's contacts, a test run or an imported
// archive overstates what the operator did.

import 'package:drift/native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

int _at(String iso) => DateTime.parse(iso).millisecondsSinceEpoch;

void main() {
  late HaLoDatabase db;
  late OperationsRepository operations;
  late QsosRepository qsos;

  setUp(() {
    db = HaLoDatabase(NativeDatabase.memory());
    operations = OperationsRepository(db);
    qsos = QsosRepository(db);
  });

  tearDown(() async => db.close());

  Future<void> contact(String operation, String iso, String call, [Map<String, dynamic> their = const {}]) => qsos.add(operation, {
    'startAtMillis': _at(iso),
    'band': '20m',
    'mode': 'CW',
    'their': {'call': call, ...their},
  });

  test("counts the year's contacts in the operator's own operations, deleted ones and other years left out", () async {
    final own = await operations.create(stationCall: 'N0DEV');
    await contact(own.uuid, '2026-03-01T10:00:00Z', 'K1A');
    await contact(own.uuid, '2025-12-31T23:59:00Z', 'K1OLD');
    await contact(own.uuid, '2027-01-01T00:00:00Z', 'K1NEW');
    final deletedContact = await qsos.add(own.uuid, {
      'startAtMillis': _at('2026-03-01T10:01:00Z'),
      'their': {'call': 'K1GONE'},
    });
    await qsos.softDelete(deletedContact);
    final gone = await operations.create(stationCall: 'N0DEV');
    await contact(gone.uuid, '2026-03-02T10:00:00Z', 'K1B');
    await operations.softDelete(gone.uuid);

    expect(await qsos.wrappedContactCount(2026), 1);
    final log = await qsos.wrappedYearLog(2026);
    expect([for (final q in log.qsos) q.theirCall], ['K1A']);
    expect(log.operations.keys, [own.uuid]);
  });

  test("leaves out an operation shared in from another account, whose contacts are mostly other operators'", () async {
    final mine = await operations.create(stationCall: 'N0DEV');
    final theirs = await operations.create(stationCall: 'W1AW');
    final sharedOut = await operations.create(stationCall: 'N0DEV');
    await contact(mine.uuid, '2026-03-01T10:00:00Z', 'K1A');
    await contact(theirs.uuid, '2026-03-01T11:00:00Z', 'K1B');
    await contact(sharedOut.uuid, '2026-03-01T12:00:00Z', 'K1C');
    await db.into(db.sharedOperations).insert(SharedOperationsCompanion.insert(uuid: theirs.uuid, role: 'member', state: 'shared', learnedFrom: 'lofi'));
    // Shared out by the operator: still their own operation.
    await db.into(db.sharedOperations).insert(SharedOperationsCompanion.insert(uuid: sharedOut.uuid, role: 'owner', state: 'shared', learnedFrom: 'lofi'));

    final log = await qsos.wrappedYearLog(2026);
    expect({for (final q in log.qsos) q.theirCall}, {'K1A', 'K1C'});
    expect(await qsos.wrappedContactCount(2026), 2);
  });

  test("leaves out test operations, whose contacts were never made, and loose imported contacts, which weren't made with the app", () async {
    final real = await operations.create(stationCall: 'N0DEV');
    final test = await operations.create(stationCall: 'N0DEV/T');
    await contact(real.uuid, '2026-03-01T10:00:00Z', 'K1A');
    await contact(test.uuid, '2026-03-01T11:00:00Z', 'K1T');
    await contact('', '2026-03-01T12:00:00Z', 'K1IMPORT');

    final log = await qsos.wrappedYearLog(2026);
    expect([for (final q in log.qsos) q.theirCall], ['K1A']);
    // The count says whether there is a deck: counting what the deck leaves
    // out would offer a deck that then says there aren't enough contacts.
    expect(await qsos.wrappedContactCount(2026), 1);
  });

  test("reads a rover's earlier stop rows, which say where the year's first contacts were made", () async {
    final rover = await operations.create(stationCall: 'N0DEV');
    await qsos.add(rover.uuid, {
      'startAtMillis': _at('2025-12-31T22:00:00Z'),
      'band': 'event',
      'event': {
        'event': 'break',
        'operation': {'grid': 'FN31'},
      },
    });
    await contact(rover.uuid, '2026-01-01T10:00:00Z', 'K1A');

    final log = await qsos.wrappedYearLog(2026);
    expect(log.qsos.where((q) => q.isEvent), hasLength(1));
    final stats = computeWrappedStats(qsos: log.qsos, year: 2026, operations: log.operations);
    expect(stats.qsoCount, 1);
    expect(stats.ourGridSquareCount, 1);
  });

  test('knows the entities worked before the year, imported history and DXCC codes included, to tell which are new', () async {
    final own = await operations.create(stationCall: 'N0DEV');
    await contact(own.uuid, '2025-06-01T10:00:00Z', 'G4ABC', {
      'guess': {'entityPrefix': 'G'},
    });
    // An ADIF import carries a DXCC code (339 is Japan), and is in no operation.
    await contact('', '2024-06-01T10:00:00Z', 'JA1ABC', {'dxccCode': 339});
    await contact(own.uuid, '2026-06-01T10:00:00Z', 'DL1ABC', {'entityPrefix': 'DL'});

    final log = await qsos.wrappedYearLog(2026);
    expect(log.priorEntities, {'G', 'JA'});
  });

  test('an entity is new unless the operator really worked it before, read as the contact list reads it', () async {
    final own = await operations.create(stationCall: 'N0DEV');
    final gone = await operations.create(stationCall: 'N0DEV');
    final test = await operations.create(stationCall: 'N0DEV/T');
    final theirs = await operations.create(stationCall: 'W1AW');
    // Deleting an operation leaves its contacts' own rows as they were.
    await contact(gone.uuid, '2025-06-01T10:00:00Z', 'JA1ABC', {'entityPrefix': 'JA'});
    await operations.softDelete(gone.uuid);
    await contact(test.uuid, '2025-06-01T10:00:00Z', 'DL1ABC', {'entityPrefix': 'DL'});
    await contact(theirs.uuid, '2025-06-01T10:00:00Z', 'VK2ABC', {'entityPrefix': 'VK'});
    await db.into(db.sharedOperations).insert(SharedOperationsCompanion.insert(uuid: theirs.uuid, role: 'member', state: 'shared', learnedFrom: 'lofi'));
    // An ADIF PFX is a WPX prefix: KP4 on a station in DXCC 291 is in the US.
    await contact(own.uuid, '2025-06-01T10:00:00Z', 'KP4ABC', {'entityPrefix': 'KP4', 'dxccCode': 291});

    final log = await qsos.wrappedYearLog(2026);
    expect(log.priorEntities, {'K'});
  });
}
