// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The external-id index (`external_ids`, docs/design/transfer.md §2): what a
// pull or an import finds by the service's own id before any matching. What
// these guard: a contact written by any path is findable by its id; a
// deleted contact is still found, so it stays deleted instead of coming back
// as new; and an id a contact no longer holds finds nothing.

import 'dart:convert';
import 'dart:typed_data';

import 'package:clock/clock.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

void main() {
  late HaLoDatabase db;
  late QsosRepository qsos;

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    db = HaLoDatabase(NativeDatabase.memory());
    qsos = QsosRepository(db);
  });
  tearDown(() => db.close());

  Map<String, dynamic> contact(String call, Map<String, dynamic> transfer) => {
    'their': {'call': call},
    'startAtMillis': 1704110400000,
    'transfer': transfer,
  };

  test("a pull finds a contact by the id in that destination's record", () async {
    // Ids are the service's to number: another destination's 42 can be a
    // different contact.
    final qso = await qsos.add(
      '',
      contact('W1AW', {
        'qrz:ki2d': {'id': '629033963'},
      }),
    );
    await qsos.add(
      '',
      contact('K1AB', {
        'qrz:n0club': {'id': '17'},
      }),
    );

    expect((await qsos.withExternalIds('qrz:ki2d', ['629033963']))['629033963']?.uuid, qso.uuid);
    expect(await qsos.withExternalIds('qrz:ki2d', ['17']), isEmpty, reason: "N0CLUB's 17 is not KI2D's");
    expect(await qsos.withExternalIds('wavelog:main', ['629033963']), isEmpty);
  });

  test("an import's logger key finds its contact whichever logbook holds the id", () async {
    // QRZ's log ids are unique across its logbooks: a row from the KI2D
    // export finds the contact an earlier import filed under KI2D/P.
    final qso = await qsos.add(
      '',
      contact('W1AW', {
        'qrz:ki2d/p': {'id': '629033963'},
      }),
    );

    expect(await qsos.contactsByExternalKey(['qrz:629033963']), {'qrz:629033963': qso.uuid});
  });

  test('of two contacts holding one id, the live one is found', () async {
    // Duplicates imported on two devices both hold QRZ's id. Deleting one
    // must not hide the other: a pull would skip QRZ's copy as deleted, and
    // the survivor would never get its updates.
    final a = await qsos.add(
      '',
      contact('W1AW', {
        'qrz:ki2d': {'id': '42'},
      }),
    );
    final b = await qsos.add(
      '',
      contact('W1AW', {
        'qrz:ki2d': {'id': '42'},
      }),
    );
    await qsos.softDelete((await qsos.get(b.uuid))!);

    expect((await qsos.withExternalIds('qrz:ki2d', ['42']))['42']?.uuid, a.uuid);
    expect(await qsos.contactsByExternalKey(['qrz:42']), {'qrz:42': a.uuid});
  });

  test('an id written by an edit is found, as one written when logged', () async {
    // The triggers keep the index, so no writer has to remember it: an edit,
    // a push writing back, a sync merge.
    final qso = await qsos.add('', contact('W1AW', {}));
    await qsos.update(
      Qso(
        uuid: qso.uuid,
        operationUuid: qso.operationUuid,
        data: {
          ...qso.data,
          'transfer': {
            'qrz:ki2d': {'id': '42'},
          },
        },
      ),
    );

    expect((await qsos.withExternalIds('qrz:ki2d', ['42']))['42']?.uuid, qso.uuid);
  });

  test('a deleted contact is found among the gone, not the live', () async {
    final qso = await qsos.add(
      '',
      contact('W1AW', {
        'qrz:ki2d': {'id': '42'},
      }),
    );
    await qsos.softDelete(qso);

    expect(await qsos.withExternalIds('qrz:ki2d', ['42']), isEmpty);
    expect((await qsos.withExternalIds('qrz:ki2d', ['42'], gone: true))['42']?.uuid, qso.uuid);
    expect(await qsos.contactsByExternalKey(['qrz:42']), {'qrz:42': qso.uuid}, reason: 'the import sorts deleted contacts itself');
  });

  test('an id the contact no longer holds finds nothing', () async {
    // The index only ever adds; the contact's own record is the truth.
    final qso = await qsos.add(
      '',
      contact('W1AW', {
        'qrz:ki2d': {'id': '42'},
      }),
    );
    await qsos.update(
      Qso(
        uuid: qso.uuid,
        operationUuid: qso.operationUuid,
        data: {
          ...qso.data,
          'transfer': {
            'qrz:ki2d': {'id': '43'},
          },
        },
      ),
    );

    expect(await qsos.withExternalIds('qrz:ki2d', ['42']), isEmpty);
    expect(await qsos.contactsByExternalKey(['qrz:42']), isEmpty);
    expect((await qsos.withExternalIds('qrz:ki2d', ['43']))['43']?.uuid, qso.uuid);
  });

  test('a numeric id is found by its text', () async {
    // A file or an extension can write the id as a number.
    final qso = await qsos.add(
      '',
      contact('W1AW', {
        'qrz:ki2d': {'id': 42},
      }),
    );

    expect((await qsos.withExternalIds('qrz:ki2d', ['42']))['42']?.uuid, qso.uuid);
  });

  test('a contact whose data is not JSON is still written, and names no id', () async {
    // The trigger runs inside every contact write: failing on a damaged
    // blob would refuse the write that carries it.
    await db.customStatement("INSERT INTO qsos (uuid, operation, data) VALUES ('bad', '', 'not json')");

    expect(await db.select(db.externalIds).get(), isEmpty);
  });

  // A merge writes with an upsert, and SQLite runs a trigger under the
  // conflict policy of the statement that fired it, not the trigger's own
  // `OR REPLACE`. Rewriting a row the contact already has then aborts the
  // whole page, and sync retries that page forever.
  group('a contact already holding an id takes an update', () {
    Map<String, dynamic> synced(int at) => {
      'uuid': 'held',
      'operation': '',
      'their': {'call': 'W1AW'},
      'startAtMillis': 1704110400000,
      'updatedAtMillis': at,
      'transfer': {
        'qrz:ki2d': {'id': '42'},
      },
    };

    test('pulled from LoFi', () async {
      await qsos.mergeFromSync([synced(1000)]);
      await qsos.mergeFromSync([synced(2000)]);

      expect((await qsos.get('held'))?.data['updatedAtMillis'], 2000);
      expect((await qsos.withExternalIds('qrz:ki2d', ['42']))['42']?.uuid, 'held');
    });

    test('from a peer', () async {
      await qsos.mergeFromPeer([synced(1000)]);
      await qsos.mergeFromPeer([synced(2000)]);

      expect((await qsos.get('held'))?.data['updatedAtMillis'], 2000);
      expect((await qsos.withExternalIds('qrz:ki2d', ['42']))['42']?.uuid, 'held');
    });
  });

  group('an id an import learned', () {
    test('counts as sent as of the write that stored it', () async {
      // The id came from the service's own file: the contact is there
      // already, and pushing every imported contact again would be news to
      // no one.
      final qso = await qsos.add(
        '',
        contact('W1AW', {
          'qrz:ki2d': {'id': '42'},
        }),
      );

      expect(transferIsBehind(qso.data, 'qrz:ki2d'), isFalse);
      expect(transferRecordOf(qso.data, 'qrz:ki2d'), {'id': '42', 'sentRevision': qso.data['updatedAtMillis']});
    });

    test('is behind once the contact is edited', () async {
      final qso = await qsos.add(
        '',
        contact('W1AW', {
          'qrz:ki2d': {'id': '42'},
        }),
      );
      await qsos.update(Qso(uuid: qso.uuid, operationUuid: qso.operationUuid, data: {...qso.data, 'notes': 'worked again'}));

      expect(transferIsBehind((await qsos.get(qso.uuid))!.data, 'qrz:ki2d'), isTrue);
    });

    test('in a batch write, counts as sent as of that write', () async {
      await qsos.writeBatch(
        operationUuid: '',
        inserts: [
          contact('W1AW', {
            'qrz:ki2d': {'id': '42'},
          }),
        ],
      );

      final stored = (await qsos.withExternalIds('qrz:ki2d', ['42']))['42']!;
      expect(transferIsBehind(stored.data, 'qrz:ki2d'), isFalse);
    });
  });

  test('merged into a contact by an import, counts as sent as of that write', () async {
    // An import's batch re-reads each contact it merges into and stamps it
    // again. Stamped twice, the record carries the first stamp and the
    // contact the second, and reads behind. A clock that moves on every read
    // makes the two stamps differ, as a slow write does.
    final qso = await qsos.add('', contact('W1AW', {}));
    var at = DateTime.utc(2026, 12, 3);
    AppClock.followZoneClock = true;
    addTearDown(() => AppClock.followZoneClock = false);
    await withClock(Clock(() => at = at.add(const Duration(milliseconds: 1))), () async {
      await qsos.writeBatch(
        operationUuid: '',
        updates: [
          Qso(
            uuid: qso.uuid,
            operationUuid: '',
            data: {
              ...qso.data,
              'transfer': {
                'qrz:ki2d': {'id': '42'},
              },
            },
          ),
        ],
        updateBases: {qso.uuid: qso},
        source: const QsoChangeSource('import:adif'),
      );
    });

    expect(transferIsBehind((await qsos.get(qso.uuid))!.data, 'qrz:ki2d'), isFalse);
  });

  group('tagLoggerId', () {
    AdifRecord record(String fields) => parseAdifLogBytes(Uint8List.fromList(utf8.encode('<eoh>$fields<eor>'))).qsos.single;

    test("files QRZ's log id under the logbook of the station call", () {
      final tagged = record('<call:4>W1AW<station_callsign:4>KI2D<qso_date:8>20240101<time_on:4>1200<app_qrzlog_logid:3>111');
      tagLoggerId(tagged);

      expect(transferRecordOf(tagged.qso, 'qrz:ki2d'), {'id': '111'});
    });

    test('keeps the logbook of the row even when the import moves it to another station', () {
      // KI2D's export imported into an N0CLUB operation: the ids are still
      // KI2D's logbook's. Filed under N0CLUB's and stamped sent, a push there
      // would never send these contacts as new.
      final tagged = record('<call:4>W1AW<station_callsign:4>KI2D<qso_date:8>20240101<time_on:4>1200<app_qrzlog_logid:3>111');
      tagLoggerId(tagged, stationCall: 'N0CLUB');

      expect(asQsonMap(tagged.qso['transfer'])?.keys, ['qrz:ki2d']);
    });

    test('files a row with no station call under the one the import gives it', () {
      final tagged = record('<call:4>W1AW<qso_date:8>20240101<time_on:4>1200<app_qrzlog_logid:3>111');
      tagLoggerId(tagged, stationCall: 'N0CLUB');

      expect(asQsonMap(tagged.qso['transfer'])?.keys, ['qrz:n0club']);
    });

    test('leaves a row with no station call alone: it names no logbook', () {
      final tagged = record('<call:4>W1AW<qso_date:8>20240101<time_on:4>1200<app_qrzlog_logid:3>111');
      tagLoggerId(tagged);

      expect(tagged.qso['transfer'], isNull);
    });
  });
}
