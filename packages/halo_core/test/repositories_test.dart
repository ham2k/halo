// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:convert';

import 'package:clock/clock.dart';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

import 'support/fake_clock.dart';

void main() {
  late HaLoDatabase db;
  late OperationsRepository operations;
  late QsosRepository qsos;

  setUp(() {
    db = HaLoDatabase(NativeDatabase.memory());
    operations = OperationsRepository(db);
    qsos = QsosRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  // The app marks a contest's refs on what it hands an extension, from the
  // extensions running then; one handing the record back must not store the
  // mark, or it syncs to a device where it is not true.
  test('a ref marked contest by the app is saved without the mark, on an operation and on a contact', () async {
    final op = await operations.createFromData({
      'stationCall': 'KI2D',
      'refs': [
        {'type': 'cqww', 'contest': true},
        {'type': 'potaActivation', 'ref': 'US-0001'},
      ],
    });
    expect(op.data['refs'], [
      {'type': 'cqww'},
      {'type': 'potaActivation', 'ref': 'US-0001'},
    ], reason: 'the operation handed back is the one stored');
    expect((await operations.get(op.uuid))!.data['refs'], [
      {'type': 'cqww'},
      {'type': 'potaActivation', 'ref': 'US-0001'},
    ]);

    final qso = await qsos.add(op.uuid, {
      'their': {'call': 'K1AB'},
      'refs': [
        {'type': 'cqww', 'contest': true, 'zone': '5'},
      ],
    });
    expect(qso.data['refs'], [
      {'type': 'cqww', 'zone': '5'},
    ], reason: 'the contact handed back is the one stored');
    expect((await qsos.get(qso.uuid))!.data['refs'], [
      {'type': 'cqww', 'zone': '5'},
    ]);
  });

  // A segmented log keeps each segment's operation on its start or break
  // row, rewritten from the operation as it is saved: the mark on either
  // would be stored there, and synced.
  test('a segment row and the save it is restamped from carry no contest mark', () async {
    Operation? restampedFrom;
    final watched = OperationsRepository(db, onLocalSave: (before, after) async => restampedFrom = after);
    final op = await watched.create(stationCall: 'KI2D');
    await watched.saveData(
      Operation(
        uuid: op.uuid,
        data: {
          ...op.data,
          'refs': [
            {'type': 'cqww', 'contest': true},
          ],
        },
      ),
    );
    expect(restampedFrom!.data['refs'], [
      {'type': 'cqww'},
    ]);

    final row = await qsos.add(op.uuid, {
      'band': 'event',
      'event': {
        'event': 'start',
        'operation': {
          'refs': [
            {'type': 'cqww', 'contest': true},
          ],
        },
      },
    });
    expect(((await qsos.get(row.uuid))!.data['event'] as Map)['operation'], {
      'refs': [
        {'type': 'cqww'},
      ],
    });
  });

  test('create and watch operations', () async {
    final op = await operations.create(stationCall: 'ki2d', userTitle: 'Test op');
    expect(op.stationCall, 'KI2D');

    final all = await operations.watchAll().first;
    expect(all, hasLength(1));
    expect(all.first.userTitle, 'Test op');
    expect(all.first.qsoCount, 0);
  });

  test('adding QSOs updates counters and indexed columns', () async {
    final op = await operations.create(stationCall: 'KI2D');

    await qsos.add(op.uuid, {
      'our': {'call': 'KI2D', 'sent': '59'},
      'their': {'call': 'W1AW', 'sent': '57'},
      'freq': 14285.0,
      'band': '20m',
      'mode': 'SSB',
      'startAtMillis': 1000,
    });
    await qsos.add(op.uuid, {
      'our': {'call': 'KI2D', 'sent': '599'},
      'their': {'call': 'EA4XYZ', 'sent': '579'},
      'freq': 7025.0,
      'band': '40m',
      'mode': 'CW',
      'startAtMillis': 2000,
    });

    final updated = await operations.get(op.uuid);
    expect(updated!.qsoCount, 2);
    expect(updated.startAtMillisMin, 1000);
    expect(updated.startAtMillisMax, 2000);

    final list = await qsos.watchForOperation(op.uuid).first;
    expect(list.map((q) => q.theirCall), ['W1AW', 'EA4XYZ']);
    expect(list.first.freq, 14285.0);
    expect(list.first.sentRST, '59');
    expect(list.first.receivedRST, '57');
  });

  // The home list, the operation's panels and the dialog that deletes it all
  // make dates of these, and a time past what a date can hold throws there.
  // Another device can send one, as an extension on this one can log one.
  test('a contact timed past what a date can hold leaves its operation the dates of the others', () async {
    final op = await operations.create(stationCall: 'KI2D');
    await qsos.mergeFromPeer([
      for (final (uuid, start) in [('good', 1000), ('late', 9000000000000000), ('early', -9000000000000000)])
        {
          'uuid': uuid,
          'operation': op.uuid,
          'their': {'call': 'W1AW'},
          'startAtMillis': start,
          'updatedAtMillis': 1000,
        },
    ]);

    final read = (await operations.get(op.uuid))!;
    expect((read.qsoCount, read.startAtMillisMin, read.startAtMillisMax), (3, 1000, 1000));
    expect((await qsos.get('late'))!.startAt, isNull);

    // Handed on as it is stored, which is not as it is read.
    final outbox = PeerOutbox(db)..activeOperationUuid = op.uuid;
    addTearDown(outbox.dispose);
    await outbox.scanNow();
    final handedOn = {for (final event in await outbox.eventsSince(op.uuid, 0)) event.recordUuid: jsonDecode(event.data) as Map};
    expect(handedOn['good'], containsPair('startAtMillis', 1000));
    expect(handedOn['late'], isNot(contains('startAtMillis')));
  });

  test('an operation that already holds such a time is read without it', () async {
    final op = await operations.create(stationCall: 'KI2D');
    await (db.update(db.operations)..where((row) => row.uuid.equals(op.uuid))).write(
      OperationsCompanion(
        startAtMillisMin: const Value(-9000000000000000),
        startAtMillisMax: const Value(9000000000000000),
        data: Value(jsonEncode({...op.data, 'processedAtMillis': 9000000000000000})),
      ),
    );
    final read = (await operations.get(op.uuid))!;
    expect((read.startAtMillisMin, read.startAtMax, read.processedAtMillis), (null, null, null));
  });

  // `NOT (band = 'event')` is NULL, not true, for a contact logged without a
  // band. A filter written that way drops the contact from the first-contact
  // time — so the start marker `addStart` places just before it lands AFTER
  // the operation's first contact — and from the cached count and bounds.
  test('a contact logged without a band opens the log and counts', () async {
    final op = await operations.create(stationCall: 'KI2D');
    await qsos.add(op.uuid, {
      'their': {'call': 'W1AW'},
      'startAtMillis': 1000,
    });
    await qsos.add(op.uuid, {
      'their': {'call': 'EA4XYZ'},
      'band': '40m',
      'startAtMillis': 2000,
    });
    await qsos.addEvent(op.uuid, kind: 'start', atMillis: 500);

    expect(await qsos.firstContactMillis(op.uuid), 1000);
    final updated = await operations.get(op.uuid);
    expect(updated!.qsoCount, 2, reason: 'the band-less contact counts, the marker does not');
    expect(updated.startAtMillisMin, 1000, reason: 'the marker is not where the log starts');
  });

  test('an event marker carries placeholder our/their calls', () async {
    // HALO-609. polo ingests every synced row through `qsoKey`, which
    // destructures `our.call` and `their.call`; a marker without them
    // throws, and that throw discards polo's whole sync round — every
    // contact on the page, the watermark, the cursor — forever. So a
    // marker is written in the shape polo's own `newEventQSO` uses, and
    // it must still be a marker (`isEvent`), never a contact.
    final op = await operations.create(stationCall: 'KI2D');
    final marker = await qsos.addEvent(op.uuid, kind: 'break', atMillis: 1000);

    expect(marker.data['our'], {'call': 'EVENT'});
    expect(marker.data['their'], {'call': 'BREAK'});
    expect(marker.isEvent, isTrue);
    expect(marker.isRealContact, isFalse);
    expect(await qsos.historyForCall('BREAK'), isEmpty, reason: 'a placeholder is not a worked callsign');
  });

  test('watch stream emits on new QSOs', () async {
    final op = await operations.create(stationCall: 'KI2D');
    final emissions = <int>[];
    final subscription = qsos.watchForOperation(op.uuid).listen((list) => emissions.add(list.length));

    await pumpEventQueue();
    await qsos.add(op.uuid, {
      'their': {'call': 'W1AW'},
      'mode': 'SSB',
    });
    await pumpEventQueue();

    expect(emissions, containsAllInOrder([0, 1]));
    await subscription.cancel();
  });

  test('soft delete hides QSO and refreshes counters', () async {
    final op = await operations.create(stationCall: 'KI2D');
    final qso = await qsos.add(op.uuid, {
      'their': {'call': 'W1AW'},
      'mode': 'CW',
    });

    await qsos.softDelete(qso);

    final list = await qsos.watchForOperation(op.uuid).first;
    expect(list, isEmpty);
    final updated = await operations.get(op.uuid);
    expect(updated!.qsoCount, 0);
  });

  test('soft deleted operations disappear from watchAll', () async {
    final op = await operations.create(stationCall: 'KI2D');
    await operations.softDelete(op.uuid);
    expect(await operations.watchAll().first, isEmpty);
  });

  test('watchOperation emits counter refreshes and localData updates', () async {
    final op = await operations.create(stationCall: 'KI2D', userTitle: 'Reactive');
    final emissions = <Operation?>[];
    final sub = operations.watchOperation(op.uuid).listen(emissions.add);
    await pumpEventQueue();

    // A QSO add refreshes the operation's counters — the stream must see it
    // without any manual re-fetch.
    await qsos.add(op.uuid, {
      'their': {'call': 'W1AW'},
      'startAtMillis': 1000,
    });
    await pumpEventQueue();

    // A localData write (the shape ScoringService uses for day/op summaries)
    // must flow through too — this is what keeps day-header badges fresh.
    await operations.updateLocalData(op.uuid, {
      'scoring': {
        'operationSummary': {'dupe': 0},
      },
    });
    await pumpEventQueue();

    expect(emissions.first?.userTitle, 'Reactive');
    expect(emissions.map((o) => o?.qsoCount), containsAllInOrder([0, 1]));
    expect(emissions.last?.localData['scoring'], isNotNull);
    await sub.cancel();
  });

  // Two writes made from one copy each start from it, and the second undoes
  // the first: a patch made from the row inside the transaction cannot.
  test('updateLocalDataWith makes its patch from the local data as it stands', () async {
    final op = await operations.create(stationCall: 'KI2D');
    List<String> listed(Map<String, dynamic> localData) => [...?(localData['on'] as List?)?.cast<String>()];
    await Future.wait([
      operations.updateLocalDataWith(
        op.uuid,
        (localData) => {
          'on': [...listed(localData), 'a'],
        },
      ),
      operations.updateLocalDataWith(
        op.uuid,
        (localData) => {
          'on': [...listed(localData), 'b'],
        },
      ),
    ]);
    await operations.updateLocalDataWith(op.uuid, (_) => null);

    expect((await operations.get(op.uuid))?.localData['on'], ['a', 'b']);
  });

  test('watchOperation emits null once the operation is hard-deleted', () async {
    final op = await operations.create(stationCall: 'KI2D');
    final emissions = <Operation?>[];
    final sub = operations.watchOperation(op.uuid).listen(emissions.add);
    await pumpEventQueue();
    await operations.backupAndClearAll('backup-1');
    await pumpEventQueue();

    expect(emissions.last, isNull);
    await sub.cancel();
  });

  test('a brand-new operation with no QSOs sorts to the top, not the bottom', () async {
    final active = await operations.create(stationCall: 'KI2D', userTitle: 'Active op');
    await qsos.add(active.uuid, {
      'their': {'call': 'W1AW'},
      'startAtMillis': 1000,
    });

    // New operation has a NULL startAtMillisMax; SQLite sorts NULLs last in
    // DESC by default, which would otherwise bury it at the end.
    final fresh = await operations.create(stationCall: 'KI2D', userTitle: 'Fresh op');

    final all = await operations.watchAll().first;
    expect(all.map((o) => o.userTitle), [fresh.userTitle, active.userTitle]);
  });

  test('multiple operations with no QSOs sort by createdAtMillis descending', () async {
    final op1 = await operations.create(stationCall: 'KI2D', userTitle: 'First created');
    await Future<void>.delayed(const Duration(milliseconds: 10));
    final op2 = await operations.create(stationCall: 'KI2D', userTitle: 'Second created');
    await Future<void>.delayed(const Duration(milliseconds: 10));
    final op3 = await operations.create(stationCall: 'KI2D', userTitle: 'Third created');

    final all = await operations.watchAll().first;
    expect(all.map((o) => o.userTitle).take(3), [op3.userTitle, op2.userTitle, op1.userTitle]);
  });

  test('update with basedOn keeps a concurrent sync revision where the edit did not touch it', () async {
    // The trap: an editor sitting open for minutes while a sync pull moves
    // the row. Saving the whole snapshot back — restamped newer — reverts
    // the pulled revision AND wins on every device at the next round.
    final op = await operations.create(stationCall: 'KI2D');
    final qso = await qsos.add(op.uuid, {
      'our': {'call': 'KI2D'},
      'their': {'call': 'W1AW', 'sent': '59'},
      'band': '20m',
    });
    final snapshot = (await qsos.get(qso.uuid))!;

    await qsos.mergeFromSync([
      {
        ...snapshot.data,
        'operation': op.uuid,
        'their': <String, dynamic>{...snapshot.data['their'] as Map<String, dynamic>, 'name': 'Hiram'},
        'updatedAtMillis': (snapshot.data['updatedAtMillis'] as int) + 60000,
      },
    ]);

    // The operator's own edit, composed from the stale snapshot.
    await qsos.update(
      Qso(
        uuid: qso.uuid,
        operationUuid: op.uuid,
        data: {
          ...snapshot.data,
          'their': <String, dynamic>{...snapshot.data['their'] as Map<String, dynamic>, 'sent': '55'},
        },
      ),
      basedOn: snapshot,
    );

    final stored = (await qsos.get(qso.uuid))!;
    expect((stored.data['their'] as Map)['sent'], '55');
    expect((stored.data['their'] as Map)['name'], 'Hiram');
    // And the merged result is a fresh local revision that will push.
    expect(stored.data['updatedAtMillis'], isNot(snapshot.data['updatedAtMillis']));
  });

  group('contactsNear', () {
    const minute = 60 * 1000;
    final noon = DateTime.utc(2024, 7, 23, 12).millisecondsSinceEpoch;
    const window = Duration(minutes: 5);

    Future<Qso> contact(String opUuid, String call, int atMillis) => qsos.add(opUuid, {
      'our': {'call': 'KI2D'},
      'their': {'call': call},
      'band': '20m',
      'mode': 'CW',
      'startAtMillis': atMillis,
    });

    Future<Set<String>> near(List<({String call, int atMillis})> contacts) async => {
      for (final qso in await qsos.contactsNear(contacts, window: window)) qso.uuid,
    };

    test('finds the contacts inside the window, in any operation, and none outside it', () async {
      final op = await operations.create(stationCall: 'KI2D');
      final other = await operations.create(stationCall: 'KI2D');
      final edge = await contact(op.uuid, 'W1AW', noon + 5 * minute);
      final elsewhere = await contact(other.uuid, 'W1AW', noon - 3 * minute);
      await contact(op.uuid, 'W1AW', noon + 5 * minute + 1);
      await contact(op.uuid, 'W1AW', noon - 400 * 24 * 60 * minute);
      await contact(op.uuid, 'K1ABC', noon);

      // The planner matches within the window inclusive; a lookup that stops
      // short of it hands the planner no candidate and the row is added twice.
      expect(await near([(call: 'w1aw ', atMillis: noon)]), {edge.uuid, elsewhere.uuid});
    });

    test('hidden: the contacts the operator removed, and never a purged one', () async {
      // A purged contact's tombstone only waits for sync: counted as
      // deleted, it would hold a re-imported row out of the log for good on
      // a device that never syncs.
      final op = await operations.create(stationCall: 'KI2D');
      final dropped = await operations.create(stationCall: 'KI2D');
      final purged = await operations.create(stationCall: 'KI2D');
      final live = await contact(op.uuid, 'W1AW', noon);
      final deleted = await contact(op.uuid, 'W1AW', noon + minute);
      await qsos.softDelete(deleted);
      final inDropped = await contact(dropped.uuid, 'W1AW', noon + 2 * minute);
      await operations.softDelete(dropped.uuid);
      await contact(purged.uuid, 'W1AW', noon + 3 * minute);
      await operations.purge(purged.uuid);
      await qsos.purgeForOperation(purged.uuid);

      final both = await qsos.contactsNearWithHidden([(call: 'W1AW', atMillis: noon)], window: window);
      expect({for (final qso in both.hidden) qso.uuid}, {deleted.uuid, inDropped.uuid});
      expect({for (final qso in both.live) qso.uuid}, {live.uuid});
      expect(await near([(call: 'W1AW', atMillis: noon)]), {live.uuid});
    });

    test('hidden: a tombstone that does not decode is passed over, not thrown', () async {
      // The operator cannot see a deleted contact to repair it: thrown, it
      // would fail every import with a row near it.
      final op = await operations.create(stationCall: 'KI2D');
      final broken = await contact(op.uuid, 'W1AW', noon);
      await qsos.softDelete(broken);
      await db.customStatement("UPDATE qsos SET data = 'not json' WHERE uuid = ?", [broken.uuid]);

      expect((await qsos.contactsNearWithHidden([(call: 'W1AW', atMillis: noon)], window: window)).hidden, isEmpty);
    });

    test('finds a contact whatever case or padding its call was stored with', () async {
      // The ADIF mapper keeps CALL as the file wrote it, and the matcher
      // compares calls trimmed and uppercased: a lookup comparing the stored
      // column as it is misses `k1abc`, and the file's own re-import adds it
      // again.
      final op = await operations.create(stationCall: 'KI2D');
      final lower = await contact(op.uuid, 'k1abc', noon);
      final padded = await contact(op.uuid, ' K1ABC ', noon + minute);
      // SQLite's own trim strips only spaces; the matcher's strips these too.
      final tabbed = await contact(op.uuid, 'K1ABC\t', noon + 2 * minute);
      final crlf = await contact(op.uuid, 'K1ABC\r\n', noon + 3 * minute);

      expect(await near([(call: 'K1ABC', atMillis: noon)]), {lower.uuid, padded.uuid, tabbed.uuid, crlf.uuid});
    });

    test('leaves out deleted contacts, contacts of a deleted operation, and event markers', () async {
      final op = await operations.create(stationCall: 'KI2D');
      final gone = await operations.create(stationCall: 'KI2D');
      final live = await contact(op.uuid, 'W1AW', noon);
      await qsos.softDelete(await contact(op.uuid, 'W1AW', noon + minute));
      await contact(gone.uuid, 'W1AW', noon - minute);
      await operations.softDelete(gone.uuid);
      final marker = await qsos.addEvent(op.uuid, kind: 'break', atMillis: noon);

      expect(await near([(call: 'W1AW', atMillis: noon), (call: 'BREAK', atMillis: noon)]), {live.uuid});
      expect(marker.isEvent, isTrue);
    });

    test('returns a contact once, however many lookups reach it', () async {
      final op = await operations.create(stationCall: 'KI2D');
      final reached = await contact(op.uuid, 'W1AW', noon);

      // More lookups than one query holds, all reaching one contact: each
      // query returns it, and only the merge across queries keeps it single.
      final found = await qsos.contactsNear([for (var i = 0; i < 400; i++) (call: 'W1AW', atMillis: noon + i)], window: window);
      expect(found.map((qso) => qso.uuid), [reached.uuid]);
    });

    test('finds every contact when the lookups span more than one query', () async {
      final op = await operations.create(stationCall: 'KI2D');
      const count = 700;
      await qsos.writeBatch(
        operationUuid: op.uuid,
        inserts: [
          for (var i = 0; i < count; i++)
            {
              'our': {'call': 'KI2D'},
              'their': {'call': 'W$i'},
              'band': '20m',
              'mode': 'CW',
              'startAtMillis': noon,
            },
        ],
      );
      final chunks = <int>[];
      final found = await qsos.contactsNear(
        [for (var i = 0; i < count; i++) (call: 'W$i', atMillis: noon)],
        window: window,
        onChunk: (done, total) => chunks.add(done),
      );
      expect(found, hasLength(count));
      expect(chunks.length, greaterThan(1));
      expect(chunks.last, count);
    });
  });

  group('writeBatch', () {
    Map<String, dynamic> qsoData(String call, {String? uuid}) => {
      'uuid': ?uuid,
      'our': {'call': 'KI2D'},
      'their': {'call': call},
      'band': '20m',
      'mode': 'SSB',
      'startAtMillis': DateTime.utc(2024, 7, 23, 12).millisecondsSinceEpoch,
    };

    test('inserts and updates together, refreshing counters once', () async {
      final op = await operations.create(stationCall: 'KI2D');
      final existing = await qsos.add(op.uuid, qsoData('W1AW'));

      var changes = 0;
      final counting = QsosRepository(db, onChange: () => changes++);

      final written = await counting.writeBatch(
        operationUuid: op.uuid,
        inserts: [qsoData('K1ABC'), qsoData('K2DEF')],
        updates: [
          Qso(uuid: existing.uuid, operationUuid: op.uuid, data: {...existing.data, 'notes': 'merged'}),
        ],
      );

      expect(written, 3);
      // One callback for the whole batch: per-QSO writes would rebuild the
      // QSO list once per contact while a large import ran.
      expect(changes, 1);

      final all = await qsos.watchForOperation(op.uuid).first;
      expect(all, hasLength(3));
      expect(all.firstWhere((q) => q.uuid == existing.uuid).notes, 'merged');

      // The counters are the reason the batch has to be one transaction.
      final reloaded = await operations.watchAll().first;
      expect(reloaded.single.qsoCount, 3);
    });

    test('a record carrying no uuid gets one, and it matches its QSON', () async {
      final op = await operations.create(stationCall: 'KI2D');

      await qsos.writeBatch(operationUuid: op.uuid, inserts: [qsoData('W1AW')]);

      final stored = (await qsos.watchForOperation(op.uuid).first).single;
      expect(stored.uuid, isNotEmpty);
      // Two identities for one record is what happens if the uuid is
      // generated separately for the row and for the data it carries.
      expect(stored.data['uuid'], stored.uuid);
    });

    test('an update whose row is gone is not counted as written', () async {
      // An import plan is built against a snapshot. If the target QSO is
      // deleted before the plan is applied, reporting "N imported" while N-1
      // landed hides a record that silently didn't make it.
      final op = await operations.create(stationCall: 'KI2D');

      final written = await qsos.writeBatch(
        operationUuid: op.uuid,
        updates: [Qso(uuid: 'not-in-the-table', operationUuid: op.uuid, data: qsoData('W1AW'))],
      );

      expect(written, 0);
    });

    test('an update from another operation is refused, not silently applied', () async {
      // A row carries its own operationUuid, so writing one from elsewhere
      // would MOVE it — and only this batch's operation gets its counters
      // refreshed, leaving the one the row came from permanently wrong.
      final from = await operations.create(stationCall: 'KI2D', userTitle: 'From');
      final to = await operations.create(stationCall: 'KI2D', userTitle: 'To');
      final qso = await qsos.add(from.uuid, qsoData('W1AW'));

      expect(
        () => qsos.writeBatch(
          operationUuid: to.uuid,
          updates: [Qso(uuid: qso.uuid, operationUuid: from.uuid, data: qso.data)],
        ),
        throwsArgumentError,
      );

      expect((await operations.get(from.uuid))!.qsoCount, 1);
    });

    test('a uuid already in the table rolls the whole batch back', () async {
      // The method documents this loudly, and it holds only because the
      // primary key is uuid and inserts use the default mode. A later switch
      // to insertOrReplace would turn a collision into silent data loss with
      // the suite still green.
      final op = await operations.create(stationCall: 'KI2D');
      final existing = await qsos.add(op.uuid, qsoData('W1AW'));

      await expectLater(
        qsos.writeBatch(
          operationUuid: op.uuid,
          inserts: [
            qsoData('K1ABC'),
            qsoData('K2DEF', uuid: existing.uuid),
          ],
        ),
        throwsA(anything),
      );

      // Half an import is worse than none: the good record must not have
      // landed either.
      expect(await qsos.watchForOperation(op.uuid).first, hasLength(1));
    });

    test('the same QSO twice in one batch is refused', () async {
      // Two updates for one row apply in order — the second discarding the
      // first's merge — and both would count as written.
      final op = await operations.create(stationCall: 'KI2D');
      final qso = await qsos.add(op.uuid, qsoData('W1AW'));
      Qso copy() => Qso(uuid: qso.uuid, operationUuid: op.uuid, data: qso.data);

      expect(() => qsos.writeBatch(operationUuid: op.uuid, updates: [copy(), copy()]), throwsArgumentError);
    });

    test("an update cannot give the row a uuid other than its own", () async {
      // A merged record takes the newer side's fields, uuid among them, so a
      // QSON import can hand back a map carrying the incoming file's uuid.
      final op = await operations.create(stationCall: 'KI2D');
      final qso = await qsos.add(op.uuid, qsoData('W1AW'));

      await qsos.writeBatch(
        operationUuid: op.uuid,
        updates: [
          Qso(uuid: qso.uuid, operationUuid: op.uuid, data: {...qso.data, 'uuid': 'from-the-file'}),
        ],
      );

      final stored = (await qsos.watchForOperation(op.uuid).first).single;
      expect(stored.uuid, qso.uuid);
      expect(stored.data['uuid'], qso.uuid);
    });

    test('a timestamp that arrived as a string is coerced, not thrown on', () async {
      // A file can carry "1721736000000". Drift's typed column would throw a
      // cast error partway through the batch rather than rejecting a record.
      final op = await operations.create(stationCall: 'KI2D');

      await qsos.writeBatch(
        operationUuid: op.uuid,
        inserts: [
          {...qsoData('W1AW'), 'startAtMillis': '1721736000000'},
        ],
      );

      final stored = (await qsos.watchForOperation(op.uuid).first).single;
      expect(stored.startAtMillis, 1721736000000);
    });

    test('an update whose row moved past its plan-time snapshot is re-merged, not clobbered', () async {
      // The trap: a sync pull landing while the import's confirm dialog sits
      // open. Writing the plan-time merge wholesale — restamped newer —
      // would revert the pulled revision on every device.
      final op = await operations.create(stationCall: 'KI2D');
      final target = await qsos.add(op.uuid, qsoData('W1AW'));
      final snapshot = (await qsos.get(target.uuid))!;

      // Concurrent remote revision: a name correction, strictly newer stamp.
      await qsos.mergeFromSync([
        {
          ...snapshot.data,
          'operation': op.uuid,
          'their': <String, dynamic>{...snapshot.data['their'] as Map<String, dynamic>, 'name': 'Hiram'},
          'updatedAtMillis': (snapshot.data['updatedAtMillis'] as int) + 60000,
        },
      ]);

      // The plan's merge, folded from the snapshot: the file adds a grid.
      final planned = Qso(
        uuid: target.uuid,
        operationUuid: op.uuid,
        data: {
          ...snapshot.data,
          'their': <String, dynamic>{...snapshot.data['their'] as Map<String, dynamic>, 'grid': 'FN31pr'},
        },
      );
      await qsos.writeBatch(operationUuid: op.uuid, updates: [planned], updateBases: {target.uuid: snapshot});

      final stored = (await qsos.get(target.uuid))!;
      expect((stored.data['their'] as Map)['grid'], 'FN31pr', reason: "the file's own addition must land");
      expect((stored.data['their'] as Map)['name'], 'Hiram', reason: 'the pulled name correction must survive');
    });

    test('an empty batch writes nothing and fires no change', () async {
      final op = await operations.create(stationCall: 'KI2D');
      var changes = 0;
      final counting = QsosRepository(db, onChange: () => changes++);

      expect(await counting.writeBatch(operationUuid: op.uuid), 0);
      expect(changes, 0);
    });

    test('an update batch bigger than one existence-check chunk still counts every row', () async {
      // The existence check for updates is chunked at inClauseChunkSize, as
      // every IN clause is — a caller that hands a large re-import's
      // merges straight through in one call (adif_import_flow.dart does) would
      // otherwise build one IN clause with one bound variable per update, past
      // SQLite's limit on a big enough operation. This spans more than one
      // chunk to prove the counts still add up across the boundary.
      final op = await operations.create(stationCall: 'KI2D');
      const total = 1200;
      await qsos.writeBatch(operationUuid: op.uuid, inserts: [for (var i = 0; i < total; i++) qsoData('W1AW$i')]);
      final existing = await qsos.watchForOperation(op.uuid).first;

      final written = await qsos.writeBatch(
        operationUuid: op.uuid,
        updates: [
          for (final qso in existing) Qso(uuid: qso.uuid, operationUuid: op.uuid, data: {...qso.data, 'notes': 'updated'}),
        ],
      );

      expect(written, total);
      final updated = await qsos.watchForOperation(op.uuid).first;
      expect(updated.every((qso) => qso.notes == 'updated'), isTrue);
    });
  });

  group('sync revision stamps (updatedAtMillis)', () {
    test('markSynced only flips rows whose revision stamp still matches the sent copy', () async {
      final op = await operations.create(stationCall: 'KI2D');
      final sent = await qsos.add(op.uuid, {
        'their': {'call': 'W1AW'},
      });

      // An edit lands while the sync round's network call is in flight: the
      // row is re-stamped after `sent` was snapshotted for the payload.
      await Future<void>.delayed(const Duration(milliseconds: 5));
      final edited = (await qsos.watchForOperation(op.uuid).first).single;
      await qsos.update(Qso(uuid: edited.uuid, operationUuid: edited.operationUuid, data: {...edited.data, 'notes': 'edited mid-flight'}));

      await qsos.markSynced([sent]);
      // The edit survives as dirty — marking it synced here would silently
      // swallow it forever (the server only ever saw the pre-edit copy).
      expect(await qsos.hasUnsynced(), isTrue);

      // An untouched row does get marked.
      final current = (await qsos.watchForOperation(op.uuid).first).single;
      await qsos.markSynced([current]);
      expect(await qsos.hasUnsynced(), isFalse);
    });

    test('markSynced (operations) respects the revision stamp the same way', () async {
      final op = await operations.create(stationCall: 'KI2D');
      await Future<void>.delayed(const Duration(milliseconds: 5));
      await operations.saveData(Operation(uuid: op.uuid, data: {...op.data, 'title': 'Renamed mid-flight'}));

      await operations.markSynced([op]);
      expect(await operations.hasUnsynced(), isTrue);

      final current = (await operations.byUuids([op.uuid])).single;
      await operations.markSynced([current]);
      expect(await operations.hasUnsynced(), isFalse);
    });

    // The clock frozen, as two writes in one millisecond see it: an edit
    // sharing the pushed copy's stamp is marked synced with it, and never sent.
    group('within one millisecond', () {
      setUp(followFakeClock);
      Future<void> frozen(Future<void> Function() body) => withClock(Clock.fixed(DateTime.utc(2026, 12, 13, 14)), body);

      test(
        'a contact edited right after it was pushed stays dirty',
        () => frozen(() async {
          final op = await operations.create(stationCall: 'KI2D');
          final sent = await qsos.add(op.uuid, {
            'their': {'call': 'W1AW'},
          });
          await qsos.update(Qso(uuid: sent.uuid, operationUuid: sent.operationUuid, data: {...sent.data, 'notes': 'edited'}));

          await qsos.markSynced([sent]);
          expect(await qsos.hasUnsynced(), isTrue);
        }),
      );

      test(
        'an operation saved right after it was pushed stays dirty',
        () => frozen(() async {
          final op = await operations.create(stationCall: 'KI2D');
          await operations.saveData(Operation(uuid: op.uuid, data: {...op.data, 'title': 'Renamed'}));

          await operations.markSynced([op]);
          expect(await operations.hasUnsynced(), isTrue);
        }),
      );

      test(
        'an operation deleted right after it was pushed stays dirty',
        () => frozen(() async {
          final op = await operations.create(stationCall: 'KI2D');
          await operations.softDelete(op.uuid);

          await operations.markSynced([op]);
          expect(await operations.hasUnsynced(), isTrue, reason: 'a tombstone marked synced unsent leaves the operation alive everywhere else');
        }),
      );
    });

    test('mergeFromSync never overwrites a newer local revision', () async {
      final op = await operations.create(stationCall: 'KI2D');
      final qso = await qsos.add(op.uuid, {
        'their': {'call': 'W1AW'},
        'notes': 'local edit',
      });

      // An older copy coming back down — e.g. this device's own earlier
      // push returning during a "combine" backfill. It must not clobber
      // the newer local row nor mark it synced.
      await qsos.mergeFromSync([
        {
          'uuid': qso.uuid,
          'operation': op.uuid,
          'their': {'call': 'W1AW'},
          'notes': 'stale server copy',
          'updatedAtMillis': qso.updatedAtMillis! - 1000,
          'syncedAtMillis': 1,
        },
      ]);
      expect((await qsos.watchForOperation(op.uuid).first).single.notes, 'local edit');
      expect(await qsos.hasUnsynced(), isTrue);

      // A genuinely newer inbound revision (another device's later edit)
      // does win.
      await qsos.mergeFromSync([
        {
          'uuid': qso.uuid,
          'operation': op.uuid,
          'their': {'call': 'W1AW'},
          'notes': 'newer from another device',
          'updatedAtMillis': qso.updatedAtMillis! + 1000,
          'syncedAtMillis': 2,
        },
      ]);
      expect((await qsos.watchForOperation(op.uuid).first).single.notes, 'newer from another device');
      expect(await qsos.hasUnsynced(), isFalse);
    });

    test('a record moving out of an operation leaves no stale count behind', () async {
      // `qsoCount` and the start/end bounds are cached COLUMNS, recomputed
      // only by an explicit refresh — so refreshing just the operation a
      // merged record arrives in leaves the one it left counting a contact
      // that is no longer there. Reachable now that a null operation is
      // honoured: an inbound copy can move a contact out into the general
      // log, where there is no destination operation to refresh at all.
      final op = await operations.create(stationCall: 'KI2D');
      final staying = await qsos.add(op.uuid, {
        'their': {'call': 'W1AW'},
      });
      final leaving = await qsos.add(op.uuid, {
        'their': {'call': 'K2ABC'},
      });
      await qsos.refreshOperationCounters(op.uuid);
      expect((await operations.byUuids([op.uuid])).single.qsoCount, 2);

      await qsos.mergeFromSync([
        {
          'uuid': leaving.uuid,
          'operation': null,
          'their': {'call': 'K2ABC'},
          'updatedAtMillis': leaving.updatedAtMillis! + 1000,
          'syncedAtMillis': 1,
        },
      ]);

      expect((await qsos.get(leaving.uuid))!.operationUuid, '');
      expect((await operations.byUuids([op.uuid])).single.qsoCount, 1, reason: 'the operation it left must stop counting it');
      expect((await qsos.watchForOperation(op.uuid).first).map((q) => q.uuid), [staying.uuid]);
    });

    test('a wrong-typed inbound record commits its round instead of retrying forever', () async {
      // The failure this exists to catch is NOT "one QSO renders wrong".
      // `mode` is an indexed column, so it is read by `_companionFor` INSIDE
      // mergeFromSync's transaction: a cast there rolls the whole round
      // back, the server serves the identical record next round, and sync
      // never advances again on that device — taking every good record
      // travelling alongside the bad one with it.
      final op = await operations.create(stationCall: 'KI2D');
      await qsos.mergeFromSync([
        {
          'uuid': 'bad-record',
          'operation': op.uuid,
          'their': {'call': 'W1AW'},
          'mode': true,
          'freq': '14074.5',
          'band': '20m',
          'startAtMillis': 1000,
          'updatedAtMillis': 1000,
          'syncedAtMillis': 1,
        },
        {
          'uuid': 'good-record',
          'operation': op.uuid,
          'their': {'call': 'K1ABC'},
          'mode': 'FT8',
          'band': '20m',
          'startAtMillis': 2000,
          'updatedAtMillis': 2000,
          'syncedAtMillis': 2,
        },
      ]);

      final stored = await qsos.watchForOperation(op.uuid).first;
      expect(stored, hasLength(2), reason: 'the good record must not be lost with the bad one');

      final bad = stored.firstWhere((q) => q.uuid == 'bad-record');
      expect(bad.mode, isNull, reason: 'an unusable mode is absent, never the string "true"');
      expect(bad.freq, 14074.5, reason: 'a numeric string names a real frequency, so it is kept');
      expect(bad.theirCall, 'W1AW', reason: 'the rest of the record survives the one bad field');
    });

    test('a wrong-typed field is normalized in the stored blob, not just on read', () async {
      // Read-side coercion alone would leave the bad value in the JSON
      // forever, so every future reader — including one that has not been
      // taught to coerce — trips over it again. The write is what heals it.
      final op = await operations.create(stationCall: 'KI2D');
      await qsos.mergeFromSync([
        {
          'uuid': 'bad-record',
          'operation': op.uuid,
          'their': {'call': 'W1AW', 'power': '5'},
          'mode': true,
          'updatedAtMillis': 1000,
        },
      ]);

      final stored = (await qsos.watchForOperation(op.uuid).first).single;
      expect(stored.data.containsKey('mode'), isFalse);
      expect((stored.data['their'] as Map)['power'], 5);
    });

    test('a wrong-typed field reports its write path and dotted field', () async {
      // Coercion alone fixes the symptom and leaves the WRITER unknown, so
      // this hook is the entire mechanism for identifying whatever produces
      // a bool mode. Untested, it can silently stop firing and the fix looks
      // fine from every other angle. The write path must distinguish a peer
      // from our own importer, or the report cannot answer that question.
      final seen = <String>[];
      onQsonTypeViolation = (context, violation) => seen.add('$context ${violation.path}');
      addTearDown(() => onQsonTypeViolation = null);

      final op = await operations.create(stationCall: 'KI2D');
      await qsos.mergeFromSync([
        {
          'uuid': 'bad-record',
          'operation': op.uuid,
          'their': {
            'call': 'W1AW',
            'guess': {'name': 7},
          },
          'mode': true,
          'updatedAtMillis': 1000,
        },
      ]);

      expect(seen, contains('qsos:mergeFromSync mode'));
      expect(seen, contains('qsos:mergeFromSync their.guess.name'));
    });

    test('a row stored BEFORE the writers coerced anything is healed on read', () async {
      // Written straight to the table, bypassing the repository — the only
      // way to produce what a device upgrading into this build actually
      // holds. The write-side normalizer cannot reach such a row: nothing
      // writes to it, so nothing heals it, and it is exactly the population
      // that reported the crash.
      final op = await operations.create(stationCall: 'KI2D');
      await db
          .into(db.qsos)
          .insert(
            QsosCompanion.insert(
              uuid: 'legacy-row',
              operation: op.uuid,
              data: Value(
                jsonEncode({
                  'their': {'call': 'W1AW'},
                  'mode': true,
                  'freq': '14074.5',
                  'band': '20m',
                  'startAtMillis': 1000,
                }),
              ),
            ),
          );

      final stored = (await qsos.get('legacy-row'))!;
      // `data` itself, not just the getters: SyncEngine._buildPayload and
      // ExportService both SPREAD this map, so a getter-only fix would still
      // hand the ADIF hook the raw value while the QSO list showed the
      // coerced one — the screen and the submitted log disagreeing silently.
      expect(stored.data.containsKey('mode'), isFalse);
      expect(stored.data['freq'], 14074.5);
      expect(stored.theirCall, 'W1AW');
    });

    test('an operation row is healed on read the same way', () async {
      await db
          .into(db.operations)
          .insert(
            OperationsCompanion.insert(uuid: 'legacy-op', data: Value(jsonEncode({'stationCall': 'KI2D', 'refs': 'POTA', 'createdAtMillis': '1721736000000'}))),
          );

      final stored = (await operations.get('legacy-op'))!;
      expect(stored.data.containsKey('refs'), isFalse, reason: 'a refs that is not a list drives no scoring and no export');
      expect(stored.data['createdAtMillis'], 1721736000000);
    });

    test('healing a stored row still reports it, on both sides of the isolate threshold', () async {
      // The trap this exists to catch: healing on read hands the WRITE path
      // a clean map, so an edit to a legacy bad record stops reporting it —
      // the fix would quietly cost the signal that says such records exist.
      //
      // And it must report the SAME either side of the 200-row isolate
      // threshold. `onQsonTypeViolation` is a top-level global and null in a
      // spawned isolate, so reporting in place would fire for a small
      // operation and silently not for a large one — which reads as
      // sampling of the damage rather than as a hole in the instrument.
      final seen = <String>[];
      onQsonTypeViolation = (context, violation) => seen.add('$context ${violation.path}');
      addTearDown(() => onQsonTypeViolation = null);

      final op = await operations.create(stationCall: 'KI2D');
      Future<void> insertBad(String uuid) => db
          .into(db.qsos)
          .insert(
            QsosCompanion.insert(
              uuid: uuid,
              operation: op.uuid,
              data: Value(
                jsonEncode({
                  'their': {'call': 'W1AW'},
                  'mode': true,
                }),
              ),
            ),
          );

      await insertBad('bad-0');
      await qsos.watchForOperation(op.uuid).first;
      expect(seen, contains('qsos:read mode'), reason: 'inline decode reports');

      // Past the threshold the decode moves to an isolate, and the
      // violations have to travel back as data to be reported at all.
      seen.clear();
      // Comfortably past the decoder's private 200-row isolate threshold.
      for (var i = 1; i <= 210; i++) {
        await insertBad('bad-$i');
      }
      await qsos.watchForOperation(op.uuid).first;
      expect(seen, contains('qsos:read mode'), reason: 'off-isolate decode reports too');
    });

    test('the Logs view read leaves out a row that does not decode, describes it, and reports it, either side of the isolate threshold', () async {
      // Without the skip, one row that fails to decode fails the whole read,
      // and the Logs view waits forever for a list that never comes. Left out
      // silently, the log comes up one short with nothing to say why — so the
      // row comes back described, for the screen, and reported, from a large
      // log too, where the decode runs in an isolate that cannot reach the
      // hook.
      final reported = <String>[];
      onUnreadableQsoRow = (row) => reported.add('${row.uuid} ${row.problem.name}');
      addTearDown(() => onUnreadableQsoRow = null);

      final op = await operations.create(stationCall: 'KI2D');
      Future<void> insert(String uuid, String data) => db
          .into(db.qsos)
          .insert(QsosCompanion.insert(uuid: uuid, operation: op.uuid, ourCall: const Value('KI2D'), theirCall: const Value('W1AW'), data: Value(data)));
      final good = jsonEncode({
        'our': {'call': 'KI2D'},
        'their': {'call': 'W1AW'},
      });

      await insert('good-0', good);
      await insert('corrupt', '{"their": {"call"');
      await insert('not-a-map', '[]');
      final small = await qsos.watchForAnyOurCall().first;
      expect([for (final qso in small.qsos) qso.uuid], ['good-0']);
      final described = {for (final row in small.unreadable) row.uuid: row};
      expect(described.keys, unorderedEquals(['corrupt', 'not-a-map']));
      expect(described['corrupt']!.problem, UnreadableQsoProblem.notJson);
      expect(described['corrupt']!.data, '{"their": {"call"', reason: 'the stored text, whole, is what reconstructs the contact');
      expect(described['corrupt']!.theirCall, 'W1AW', reason: 'the indexed columns outlive the data and say which contact it was');
      expect(described['not-a-map']!.problem, UnreadableQsoProblem.notAnObject);
      expect(reported, unorderedEquals(['corrupt notJson', 'not-a-map notAnObject']), reason: 'inline decode reports');

      reported.clear();
      // Comfortably past the decoder's private 200-row isolate threshold.
      for (var i = 1; i <= 210; i++) {
        await insert('good-$i', good);
      }
      final large = await qsos.watchForAnyOurCall().first;
      expect(large.qsos, hasLength(211));
      expect([for (final row in large.unreadable) row.uuid], unorderedEquals(['corrupt', 'not-a-map']));
      expect(reported, unorderedEquals(['corrupt notJson', 'not-a-map notAnObject']), reason: 'off-isolate decode reports too');
    });

    test('the Logs view read does not count a damaged event marker as a QSO it could not read', () async {
      // The view leaves event markers out of the log; a damaged one counted
      // in the banner tells the operator a contact is missing when none is.
      final op = await operations.create(stationCall: 'KI2D');
      await db
          .into(db.qsos)
          .insert(QsosCompanion.insert(uuid: 'marker', operation: op.uuid, ourCall: const Value('KI2D'), band: const Value('event'), data: const Value('[]')));
      final read = await qsos.watchForAnyOurCall().first;
      expect(read.unreadable, isEmpty);
    });

    test('an export\'s read still fails on a row that does not decode', () async {
      // The skip belongs to lists an operator looks at. An export, a
      // transfer or an import's duplicate check reading the same row must
      // fail rather than work on a log quietly missing a contact.
      final op = await operations.create(stationCall: 'KI2D');
      await db.into(db.qsos).insert(QsosCompanion.insert(uuid: 'corrupt', operation: op.uuid, data: const Value('not json')));
      await expectLater(qsos.forOperation(op.uuid), throwsA(isA<FormatException>()));
    });

    test('a batch of damage reports a sample, not one report per bad row', () async {
      // A log with thousands of bad rows must not build a violation list the
      // size of the damage, nor hand every entry to the reporter: the
      // question is WHICH fields arrive wrong-typed, and the first few
      // settle it.
      final seen = <String>[];
      onQsonTypeViolation = (context, violation) => seen.add(violation.path);
      addTearDown(() => onQsonTypeViolation = null);

      final op = await operations.create(stationCall: 'KI2D');
      for (var i = 0; i < 300; i++) {
        await db
            .into(db.qsos)
            .insert(
              QsosCompanion.insert(
                uuid: 'bad-$i',
                operation: op.uuid,
                data: Value(
                  jsonEncode({
                    'their': {'call': 'W1AW'},
                    'mode': true,
                  }),
                ),
              ),
            );
      }
      await qsos.watchForOperation(op.uuid).first;

      expect(seen, isNotEmpty);
      expect(seen.length, lessThan(300), reason: 'sampled, not one per row');
    });

    test('an operation row reports what healing it found', () async {
      final seen = <String>[];
      onQsonTypeViolation = (context, violation) => seen.add('$context ${violation.path}');
      addTearDown(() => onQsonTypeViolation = null);

      await db.into(db.operations).insert(OperationsCompanion.insert(uuid: 'legacy-op-2', data: Value(jsonEncode({'stationCall': 'KI2D', 'refs': 'POTA'}))));
      await operations.get('legacy-op-2');
      expect(seen, contains('operations:read refs'));
    });

    test('mergeFromSync (operations) applies the same staleness rule', () async {
      final op = await operations.create(stationCall: 'KI2D', userTitle: 'Local title');

      await operations.mergeFromSync([
        {'uuid': op.uuid, 'stationCall': 'KI2D', 'userTitle': 'Stale server title', 'updatedAtMillis': op.updatedAtMillis! - 1000, 'syncedAtMillis': 1},
      ]);
      expect((await operations.byUuids([op.uuid])).single.userTitle, 'Local title');
      expect(await operations.hasUnsynced(), isTrue);
    });

    test('an inbound record with no revision stamp only overwrites rows with nothing left to push', () async {
      final op = await operations.create(stationCall: 'KI2D');
      final qso = await qsos.add(op.uuid, {
        'their': {'call': 'W1AW'},
        'notes': 'unpushed edit',
      });

      // Dirty local row: protected from stampless (pre-stamp history) data.
      await qsos.mergeFromSync([
        {
          'uuid': qso.uuid,
          'operation': op.uuid,
          'their': {'call': 'W1AW'},
          'notes': 'stampless copy',
        },
      ]);
      expect((await qsos.watchForOperation(op.uuid).first).single.notes, 'unpushed edit');

      // Once pushed (clean), a stampless inbound record is accepted.
      await qsos.markSynced([qso]);
      await qsos.mergeFromSync([
        {
          'uuid': qso.uuid,
          'operation': op.uuid,
          'their': {'call': 'W1AW'},
          'notes': 'stampless copy',
        },
      ]);
      expect((await qsos.watchForOperation(op.uuid).first).single.notes, 'stampless copy');
    });

    test('softDelete re-stamps the record so the delete syncs as the newest revision', () async {
      final op = await operations.create(stationCall: 'KI2D');
      final qso = await qsos.add(op.uuid, {
        'their': {'call': 'W1AW'},
      });

      await Future<void>.delayed(const Duration(milliseconds: 5));
      await qsos.softDelete(qso);

      final deleted = (await qsos.watchForOperation(op.uuid, includeDeleted: true).first).single;
      expect(deleted.deleted, isTrue);
      expect(deleted.updatedAtMillis, greaterThan(qso.updatedAtMillis!));
    });

    test('undelete restores the QSO, refreshes counters, and re-stamps so it syncs newer than the tombstone', () async {
      final op = await operations.create(stationCall: 'KI2D');
      final qso = await qsos.add(op.uuid, {
        'their': {'call': 'W1AW'},
      });
      await qsos.softDelete(qso);
      final tombstone = (await qsos.watchForOperation(op.uuid, includeDeleted: true).first).single;
      await qsos.markSynced([tombstone]);

      await Future<void>.delayed(const Duration(milliseconds: 5));
      await qsos.undelete(tombstone);

      final restored = (await qsos.watchForOperation(op.uuid).first).single;
      expect(restored.deleted, isFalse);
      expect(restored.updatedAtMillis, greaterThan(tombstone.updatedAtMillis!));
      expect(await qsos.hasUnsynced(), isTrue); // dirty again, so the undelete pushes
      expect((await operations.get(op.uuid))!.qsoCount, 1);
    });

    test('undelete flips the flag on the row\'s current data, not the caller\'s stale snapshot', () async {
      // The UI holds the QSO selected at tap time, and a deleted QSO can sit
      // on screen indefinitely; if sync merges a newer revision meanwhile,
      // restoring must not restamp the stale snapshot over it — that would
      // silently revert the other device's edits everywhere.
      final op = await operations.create(stationCall: 'KI2D');
      final qso = await qsos.add(op.uuid, {
        'their': {'call': 'W1AW'},
        'notes': 'original',
      });
      await qsos.softDelete(qso);
      final tombstone = (await qsos.watchForOperation(op.uuid, includeDeleted: true).first).single;
      await qsos.markSynced([tombstone]);

      // Another device restored and edited this QSO; the merge lands while
      // the stale tombstone snapshot is still selected on this one.
      await qsos.mergeFromSync([
        {
          'uuid': qso.uuid,
          'operation': op.uuid,
          'their': {'call': 'W1AW'},
          'notes': 'edited remotely',
          'updatedAtMillis': tombstone.updatedAtMillis! + 1000,
        },
      ]);

      await qsos.undelete(tombstone);

      final restored = (await qsos.watchForOperation(op.uuid).first).single;
      expect(restored.deleted, isFalse);
      expect(restored.notes, 'edited remotely');
    });

    test('caching scores never bumps updatedAtMillis — the invariant live rescore depends on', () async {
      // OperationView drives live rescoring off a fingerprint built from
      // updatedAtMillis. A rescore writes score_cache and localData; if
      // either bumped updatedAtMillis the fingerprint would move and the
      // rescore would re-trigger itself forever. Guard that here.
      final op = await operations.create(stationCall: 'KI2D');
      final qso = await qsos.add(op.uuid, {
        'their': {'call': 'W1AW'},
        'startAtMillis': 1000,
      });
      final beforeQso = qso.updatedAtMillis;
      final beforeOp = (await operations.byUuids([op.uuid])).single.updatedAtMillis;

      await qsos.updateScoreCache(op.uuid, {qso.uuid: '{"dupe":false}'});
      await operations.updateLocalData(op.uuid, {
        'scoring': {
          'operationSummary': {'dupe': 0},
        },
      });

      final afterQso = (await qsos.watchForOperation(op.uuid).first).single;
      final afterOp = (await operations.byUuids([op.uuid])).single;
      expect(afterQso.updatedAtMillis, beforeQso);
      expect(afterQso.scores, {'dupe': false}); // the cache did land
      expect(afterOp.updatedAtMillis, beforeOp);
      expect(afterOp.localData['scoring'], isNotNull); // localData did land
    });
  });

  test('LookupRepository: insert, query, geo-query, delete stale', () async {
    final lookupRepo = LookupRepository(db);

    // Insert lookup batch.
    await lookupRepo.insertLookupBatch([
      LookupRow(category: 'sota', key: 'G/LD-001', name: 'Scafell Pike', lat: 54.45426, lon: -3.211682, updated: 1),
      LookupRow(category: 'sota', key: 'G/LD-002', name: 'Helvellyn', lat: 54.52688, lon: -3.01725, updated: 2),
    ]);

    // Query single lookup by key.
    final single = await lookupRepo.getLookup('sota', 'G/LD-001');
    expect(single, isNotNull);
    expect(single!.name, 'Scafell Pike');

    // Query wildcards on name/key.
    final match = await lookupRepo.queryLookups('sota', 'Pike');
    expect(match, hasLength(1));
    expect(match.first.key, 'G/LD-001');

    // Proximity lookup, closest first — callers (e.g. activity suggestions)
    // truncate this list, so ordering has to happen in the query itself
    // rather than relying on the caller to re-sort an already-capped result.
    final near = await lookupRepo.queryLookupsByLocation('sota', 54.5, -3.1, 0.2);
    expect(near.map((r) => r.key), ['G/LD-002', 'G/LD-001']);

    // Stale delete deletes updated=1 when keeping updated=2.
    await lookupRepo.deleteCategoryStale('sota', 2);
    final lookup1 = await lookupRepo.getLookup('sota', 'G/LD-001');
    final lookup2 = await lookupRepo.getLookup('sota', 'G/LD-002');
    expect(lookup1, isNull);
    expect(lookup2, isNotNull);
  });

  test('queryLookupsInBounds answers the whole box, nearest its centre first, and crosses the antimeridian', () async {
    final lookupRepo = LookupRepository(db);
    await lookupRepo.insertLookupBatch([
      LookupRow(category: 'pota', key: 'corner', lat: 40.9, lon: -75.9, updated: 1),
      LookupRow(category: 'pota', key: 'middle', lat: 40.5, lon: -75.5, updated: 1),
      LookupRow(category: 'pota', key: 'outside', lat: 42.0, lon: -75.5, updated: 1),
      LookupRow(category: 'sota', key: 'other-category', lat: 40.5, lon: -75.5, updated: 1),
      LookupRow(category: 'pota', key: 'fiji-east', lat: -17.0, lon: 179.5, updated: 1),
      LookupRow(category: 'pota', key: 'fiji-west', lat: -17.0, lon: -179.5, updated: 1),
    ]);

    // The corner is in: a view answered only around its centre leaves its
    // corners empty, which is the whole point of asking by box.
    final view = await lookupRepo.queryLookupsInBounds('pota', south: 40.0, west: -76.0, north: 41.0, east: -75.0);
    expect(view.map((r) => r.key), ['middle', 'corner']);

    // Capped, the rows past the cap are the ones farthest from the centre.
    final capped = await lookupRepo.queryLookupsInBounds('pota', south: 40.0, west: -76.0, north: 41.0, east: -75.0, limit: 1);
    expect(capped.map((r) => r.key), ['middle']);

    // West past east: the box spans 179°E..179°W, not the rest of the world.
    final dateline = await lookupRepo.queryLookupsInBounds('pota', south: -18.0, west: 179.0, north: -16.0, east: -179.0);
    expect(dateline.map((r) => r.key).toSet(), {'fiji-east', 'fiji-west'});
  });

  test('queryLookups treats a literal % or _ in the search term as text, not a SQL wildcard', () async {
    final lookupRepo = LookupRepository(db);
    await lookupRepo.insertLookupBatch([
      LookupRow(category: 'pota', key: 'US-0001', name: '100% Park', updated: 1),
      LookupRow(category: 'pota', key: 'US-0002', name: '100X Park', updated: 1),
      LookupRow(category: 'pota', key: 'US-0003', name: 'A_B Reserve', updated: 1),
      LookupRow(category: 'pota', key: 'US-0004', name: 'AZB Reserve', updated: 1),
    ]);

    // An unescaped '%' matches zero-or-more of anything, so 'Park' would
    // wrongly also match "100X Park" here — pinning that only the row with
    // the LITERAL '%' comes back.
    final percentMatch = await lookupRepo.queryLookups('pota', '100%');
    expect(percentMatch.map((r) => r.key), ['US-0001']);

    // An unescaped '_' matches exactly one of anything, so it would wrongly
    // also match "AZB Reserve" here.
    final underscoreMatch = await lookupRepo.queryLookups('pota', 'A_B');
    expect(underscoreMatch.map((r) => r.key), ['US-0003']);
  });

  group('restampSegmentStationCall', () {
    Future<Qso> contact(String operationUuid, String call, int atMillis, {String? ourCall}) => qsos.add(operationUuid, {
      'their': {'call': call},
      if (ourCall != null) 'our': {'call': ourCall},
      'band': '20m',
      'startAtMillis': atMillis,
    });

    test('an unsegmented log follows the call in full', () async {
      // No segment rows means one implicit segment covering everything, so
      // every contact is inside the stretch the call describes.
      final op = await operations.create(stationCall: 'N0DEV');
      await contact(op.uuid, 'W1AW', 1000, ourCall: 'N0DEV');
      await contact(op.uuid, 'K1ABC', 2000, ourCall: 'N0DEV');

      expect(await qsos.restampSegmentStationCall(op.uuid, 'KI2D'), 2);
      expect((await qsos.forOperation(op.uuid)).map((qso) => qso.ourCall), everyElement('KI2D'));
    });

    test('an earlier segment keeps the call it ran under', () async {
      // The whole point of the segment model: a log that genuinely changed
      // call at a BREAK made those earlier contacts under the earlier call,
      // and a restamp that reached back would be claiming otherwise.
      final op = await operations.create(stationCall: 'N0DEV');
      await contact(op.uuid, 'W1AW', 1000, ourCall: 'N0DEV');
      await qsos.addEvent(op.uuid, kind: 'break', atMillis: 1500);
      await contact(op.uuid, 'K1ABC', 2000, ourCall: 'N0DEV');

      expect(await qsos.restampSegmentStationCall(op.uuid, 'KI2D'), 1);
      final byCall = {
        for (final qso in await qsos.forOperation(op.uuid))
          if (qso.isRealContact) qso.theirCall: qso.ourCall,
      };
      expect(byCall['W1AW'], 'N0DEV', reason: 'made before the break, under the old call');
      expect(byCall['K1ABC'], 'KI2D');
    });

    test('a contact on the boundary belongs to the segment it opens', () async {
      final op = await operations.create(stationCall: 'N0DEV');
      await qsos.addEvent(op.uuid, kind: 'break', atMillis: 2000);
      await contact(op.uuid, 'W1AW', 2000, ourCall: 'N0DEV');

      expect(await qsos.restampSegmentStationCall(op.uuid, 'KI2D'), 1);
    });

    test('contacts already carrying the call are not rewritten', () async {
      // A restamp is a revision every other device receives; writing rows
      // that already agree is pure sync churn.
      final op = await operations.create(stationCall: 'KI2D');
      await contact(op.uuid, 'W1AW', 1000, ourCall: 'KI2D');

      expect(await qsos.restampSegmentStationCall(op.uuid, 'KI2D'), 0);
    });

    test('the break marker itself is left alone', () async {
      // An event row is not a contact and has no station to be wrong about.
      final op = await operations.create(stationCall: 'N0DEV');
      final marker = await qsos.addEvent(op.uuid, kind: 'break', atMillis: 1000);
      await contact(op.uuid, 'W1AW', 2000, ourCall: 'N0DEV');

      await qsos.restampSegmentStationCall(op.uuid, 'KI2D');
      expect((await qsos.get(marker.uuid))!.ourCall, 'EVENT', reason: 'the placeholder, not the restamped call');
    });

    test('an empty call writes nothing', () async {
      // An operation with no callsign is not saveable, but a save hook must
      // not blank a whole segment's contacts on the way to finding that out.
      final op = await operations.create(stationCall: 'N0DEV');
      await contact(op.uuid, 'W1AW', 1000, ourCall: 'N0DEV');

      expect(await qsos.restampSegmentStationCall(op.uuid, '  '), 0);
      expect((await qsos.forOperation(op.uuid)).single.ourCall, 'N0DEV');
    });

    test('a contact listing its own calls keeps the first of them', () async {
      // Made while N0DEV was off the air: its `our.call` is K1ABC, and a
      // restamp to the operation's first call would name a station that was
      // not on the air for it.
      final op = await operations.create(stationCall: 'N0DEV, K1ABC');
      await qsos.add(op.uuid, {
        'their': {'call': 'W1AW'},
        'our': {
          'call': 'K1ABC',
          ourStationCallsKey: ['K1ABC'],
        },
        'band': '20m',
        'startAtMillis': 1000,
      });

      expect(await qsos.restampSegmentStationCall(op.uuid, 'N0DEV'), 0);
      expect((await qsos.forOperation(op.uuid)).single.ourCall, 'K1ABC');
    });
  });

  group('freezeStationCalls', () {
    test('pins each unlisted contact to the calls its segment names, and leaves listed ones alone', () async {
      // The trap: a call added to the list from the logging controls must
      // not claim contacts made before it joined. An unlisted contact follows
      // its segment, so it is pinned to what the segment says NOW.
      final op = await operations.create(stationCall: 'N0DEV');
      await qsos.add(op.uuid, {
        'their': {'call': 'W1AW'},
        'our': {'call': 'N0DEV'},
        'band': '20m',
        'startAtMillis': 1000,
      });
      await qsos.addEvent(op.uuid, kind: 'break', atMillis: 1500, operation: {...segmentOverrideOf(op.data), 'stationCall': 'N0DEV, KI2D'});
      await qsos.add(op.uuid, {
        'their': {'call': 'K1ABC'},
        'our': {'call': 'N0DEV'},
        'band': '20m',
        'startAtMillis': 2000,
      });
      await qsos.add(op.uuid, {
        'their': {'call': 'K2XYZ'},
        'our': {
          'call': 'KI2D',
          ourStationCallsKey: ['KI2D'],
        },
        'band': '20m',
        'startAtMillis': 3000,
      });

      expect(await qsos.freezeStationCalls(op.uuid, op.data), 2);
      final byCall = {
        for (final qso in await qsos.forOperation(op.uuid))
          if (qso.isRealContact) qso.theirCall: stationCallsOfOur(asQsonMap(qso.data['our'])),
      };
      expect(byCall['W1AW'], ['N0DEV']);
      expect(byCall['K1ABC'], ['N0DEV', 'KI2D'], reason: "the break's calls, not the base operation's");
      expect(byCall['K2XYZ'], ['KI2D'], reason: 'already listed: never rewritten');
      expect(await qsos.freezeStationCalls(op.uuid, op.data), 0, reason: 'once pinned, a second change writes nothing');
    });
  });
}
