// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Which device made a contact and each version of it
// (docs/design/shared-operations.md §2). The traps: a tag computed any other
// way than LoFi's never matches a member list; a creator rewritten by an
// edit, or by a re-import whose merged record names none, hands the contact
// to whoever edited it; a revision stamped with no `changedBy`, or one left
// naming an earlier maker, is judged as the wrong device's change, which is
// why bookkeeping writes stamp too; and a version received from elsewhere
// must keep the maker it arrived with.

import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_core/src/repo/record_makers.dart' show makerStampFor;
import 'package:test/test.dart';

const _me = (deviceTag: 'a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1', accountTag: 'b2b2b2b2b2b2b2b2b2b2b2b2b2b2b2b2');
const _other = 'c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late HaLoDatabase db;
  late QsosRepository qsos;
  late OperationsRepository operations;
  RecordMaker? maker;

  setUp(() {
    maker = _me;
    db = HaLoDatabase(NativeDatabase.memory())..recordMaker = () => maker;
    qsos = QsosRepository(db);
    operations = OperationsRepository(db);
  });
  tearDown(() => db.close());

  Map<String, dynamic> changedBy(Map<String, dynamic> data, {String level = 'owner'}) => {
    'dev': _me.deviceTag,
    'acct': _me.accountTag,
    'level': level,
    'at': data['updatedAtMillis'],
  };

  test('the tags are LoFi\'s, byte for byte', () {
    const uuid = '3f2a6c1e-8b4d-4e7a-9c5f-0d1e2f3a4b5c';
    expect(accountTagOf(uuid), 'c71a042748808b24cc2860fcadba73d6');
    expect(deviceTagOf(uuid), '2743938fa99a95895ae952186b9e5514');
  });

  test('a contact this device logs names it as its creator and as the maker of the version', () async {
    final operation = await operations.create(stationCall: 'KI2D');

    final qso = await qsos.add(operation.uuid, {
      'their': {'call': 'W1AW'},
      'createdBy': _other,
    });

    final stored = (await qsos.get(qso.uuid))!.data;
    expect(stored['createdBy'], _me.deviceTag);
    expect(stored['changedBy'], changedBy(stored));
  });

  test('an edit names this device as the maker, and keeps the creator whatever the edit carries', () async {
    final operation = await operations.create(stationCall: 'KI2D');
    await qsos.mergeFromSync([
      {
        'uuid': 'q1',
        'operation': operation.uuid,
        'their': {'call': 'W1AW'},
        'createdBy': _other,
        'updatedAtMillis': 1000,
        'changedBy': {'dev': _other, 'acct': _me.accountTag, 'level': 'log', 'at': 1000},
      },
    ]);
    final received = (await qsos.get('q1'))!;
    expect(received.data['changedBy'], {'dev': _other, 'acct': _me.accountTag, 'level': 'log', 'at': 1000}, reason: 'a received version keeps its maker');

    await qsos.update(Qso(uuid: 'q1', operationUuid: operation.uuid, data: {...received.data, 'createdBy': _me.deviceTag, 'band': '20m'}));

    final stored = (await qsos.get('q1'))!.data;
    expect(stored['createdBy'], _other);
    expect(stored['changedBy'], changedBy(stored));
    expect(stored['updatedAtMillis'], greaterThan(1000));
  });

  test('a re-import whose merged record names no creator keeps the stored one', () async {
    final operation = await operations.create(stationCall: 'KI2D');
    await qsos.mergeFromSync([
      {'uuid': 'q1', 'operation': operation.uuid, 'createdBy': _other, 'updatedAtMillis': 1000},
    ]);

    await qsos.writeBatch(
      operationUuid: operation.uuid,
      inserts: [
        {'uuid': 'q2', 'band': '40m'},
      ],
      updates: [
        Qso(uuid: 'q1', operationUuid: operation.uuid, data: {'uuid': 'q1', 'band': '20m'}),
      ],
    );

    expect((await qsos.get('q1'))!.data['createdBy'], _other);
    final inserted = (await qsos.get('q2'))!.data;
    expect(inserted['createdBy'], _me.deviceTag);
    expect(inserted['changedBy'], changedBy(inserted));
  });

  test('a member writes at its own member row\'s level, and a request still waiting is stamped at watch', () async {
    final operation = await operations.create(stationCall: 'W1AW');
    final shared = SharedOperationsRepository(db);
    await shared.put(
      SharedOperationsCompanion.insert(
        uuid: operation.uuid,
        role: 'member',
        state: 'shared',
        learnedFrom: 'lofi',
        level: const Value('log'),
        status: const Value('active'),
      ),
    );

    final logged = await qsos.add(operation.uuid, {'band': '20m'});
    expect((logged.data['changedBy'] as Map)['level'], 'log');

    await shared.put(
      SharedOperationsCompanion.insert(
        uuid: operation.uuid,
        role: 'member',
        state: 'shared',
        learnedFrom: 'lofi',
        level: const Value(null),
        status: const Value('pending'),
      ),
    );
    // It may write nothing (member_write_gate_test.dart), so the stamp is
    // read as a write would take it.
    expect((await makerStampFor(db, operation.uuid))?.level, 'watch');
  });

  test('bookkeeping that restamps a contact stamps its maker at the same moment', () async {
    final operation = await operations.create(stationCall: 'KI2D');
    final qso = await qsos.add(operation.uuid, {'band': '20m'});
    maker = (deviceTag: _other, accountTag: _me.accountTag);

    await qsos.writeTransfers('qrz', {
      qso.uuid: {'status': 'sent'},
    });
    var stored = (await qsos.get(qso.uuid))!.data;
    expect(((stored['changedBy'] as Map)['dev'], (stored['changedBy'] as Map)['at']), (_other, stored['updatedAtMillis']));
    expect(stored['createdBy'], _me.deviceTag);

    await qsos.softDelete(Qso(uuid: qso.uuid, operationUuid: operation.uuid, data: stored));
    stored = (await qsos.get(qso.uuid))!.data;
    expect((stored['changedBy'] as Map)['at'], stored['updatedAtMillis']);
  });

  test('a device signed in to no account stamps nothing, and leaves no earlier maker on what it writes', () async {
    final operation = await operations.create(stationCall: 'KI2D');
    final qso = await qsos.add(operation.uuid, {'band': '20m'});
    maker = null;

    final fresh = await qsos.add(operation.uuid, {'band': '40m'});
    expect(fresh.data.containsKey('createdBy') || fresh.data.containsKey('changedBy'), isFalse);

    await qsos.update(Qso(uuid: qso.uuid, operationUuid: operation.uuid, data: {...qso.data, 'band': '17m'}));
    final stored = (await qsos.get(qso.uuid))!.data;
    expect(stored.containsKey('changedBy'), isFalse);
    expect(stored['createdBy'], _me.deviceTag, reason: 'a creator never changes');
  });

  test('the operation record names the maker of each version, and no creator', () async {
    final operation = await operations.create(stationCall: 'KI2D');
    expect(operation.data['changedBy'], changedBy(operation.data));

    await operations.saveData(Operation(uuid: operation.uuid, data: {...operation.data, 'userTitle': 'Field Day'}));
    final stored = (await operations.get(operation.uuid))!.data;
    expect(stored['changedBy'], changedBy(stored));
    expect(stored.containsKey('createdBy'), isFalse);
  });

  // Every write moves `changedBy.at`, so a history that counted it would
  // grow an entry on every save, and sync the noise to every device.
  test('a save that changes nothing but the maker adds nothing to the contact\'s history', () async {
    final operation = await operations.create(stationCall: 'KI2D');
    final qso = await qsos.add(operation.uuid, {'band': '20m'});
    maker = (deviceTag: _other, accountTag: _me.accountTag);

    await qsos.update(
      qso,
      basedOn: qso,
      source: QsoChangeSource.operator(deviceId: 'dev1', operator: 'KI2D'),
    );

    final stored = (await qsos.get(qso.uuid))!.data;
    expect((stored['changedBy'] as Map)['dev'], _other);
    expect(stored[qsoHistoryKey], isNull);
  });

  test('a batch reading the stored creator still writes over a contact whose data is no longer readable', () async {
    final operation = await operations.create(stationCall: 'KI2D');
    final good = await qsos.add(operation.uuid, {'band': '20m'});
    final broken = await qsos.add(operation.uuid, {'band': '40m'});
    await (db.update(db.qsos)..where((q) => q.uuid.equals(broken.uuid))).write(const QsosCompanion(data: Value('{not json')));

    final written = await qsos.writeBatch(
      operationUuid: operation.uuid,
      updates: [
        Qso(uuid: good.uuid, operationUuid: operation.uuid, data: {'band': '17m'}),
        Qso(uuid: broken.uuid, operationUuid: operation.uuid, data: {'band': '15m', 'createdBy': _other}),
      ],
    );

    expect(written, 2);
    expect((await qsos.get(good.uuid))!.data['createdBy'], _me.deviceTag);
    expect((await qsos.get(broken.uuid))!.data['createdBy'], isNull, reason: 'a creator nobody can read is not the caller\'s to name');
  });

  // Receivers judge a change by the level it carries alone, so a level kept
  // past the row's end is a removed manager's change taken as a manager's.
  test('a member row\'s level holds only while it is active and the sharing live', () async {
    final operation = await operations.create(stationCall: 'W1AW');
    final shared = SharedOperationsRepository(db);
    Future<String> levelWith({String status = 'active', bool removed = false, String state = 'shared'}) async {
      await shared.put(
        SharedOperationsCompanion.insert(
          uuid: operation.uuid,
          role: 'member',
          state: state,
          learnedFrom: 'lofi',
          level: const Value('manage'),
          status: Value(status),
          removed: Value(removed),
        ),
      );
      // The stamp a write would take: past the row's end, the gate refuses
      // the write itself (member_write_gate_test.dart).
      return (await makerStampFor(db, operation.uuid))!.level;
    }

    expect(await levelWith(), 'manage');
    expect(await levelWith(removed: true), 'watch');
    expect(await levelWith(status: 'left'), 'watch');
    expect(await levelWith(state: 'ended'), 'watch');
  });

  test('a contact moved out of a shared operation carries the lower of this device\'s two levels', () async {
    final shared = await operations.create(stationCall: 'W1AW');
    final own = await operations.create(stationCall: 'KI2D');
    await SharedOperationsRepository(db).put(
      SharedOperationsCompanion.insert(
        uuid: shared.uuid,
        role: 'member',
        state: 'shared',
        learnedFrom: 'lofi',
        level: const Value('log'),
        status: const Value('active'),
      ),
    );
    final qso = await qsos.add(shared.uuid, {'band': '20m'});

    await qsos.update(Qso(uuid: qso.uuid, operationUuid: own.uuid, data: qso.data));

    expect(((await qsos.get(qso.uuid))!.data['changedBy'] as Map)['level'], 'log');
  });
}
