// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What an import learns before planning (docs/design/imports.md §3, §7):
// the rows a logger's id places, and whether the file was imported before.
// A key followed to the wrong contact merges a row into it; a deleted
// contact followed back to life undoes the operator's deletion.

import 'dart:convert';
import 'dart:typed_data';

import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

const _header = 'QRZLogbook download <adif_ver:5>3.1.1 <eoh>\n';

String _row(String call, {String band = '20m', String time = '1200', String? logid, String extra = ''}) =>
    '<call:${call.length}>$call <band:${band.length}>$band <mode:3>SSB <qso_date:8>20240101 <time_on:4>$time '
    '${logid == null ? '' : '<app_qrzlog_logid:${logid.length}>$logid '}$extra<eor>\n';

Uint8List _bytes(String text) => Uint8List.fromList(utf8.encode(text));

void main() {
  late HaLoDatabase db;
  late ImportsRepository imports;
  late QsosRepository qsos;
  late OperationsRepository operations;

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    db = HaLoDatabase(NativeDatabase.memory());
    imports = ImportsRepository(db);
    qsos = QsosRepository(db);
    operations = OperationsRepository(db);
  });
  tearDown(() => db.close());

  Future<ImportTriage> triage(String text, {void Function(int done, int total)? onProgress}) {
    final bytes = _bytes(text);
    return triageImport(
      imports: imports,
      qsos: qsos,
      operations: operations,
      bytes: bytes,
      log: parseAdifLogBytes(bytes),
      filename: 'log.adi',
      device: 'dev-1',
      onProgress: onProgress,
    );
  }

  /// What a confirmed import does once it has written: every planned row
  /// becomes a contact holding its logger's id, and the file is recorded.
  Future<Map<int, String>> confirm(ImportTriage triage, {String operation = ''}) async {
    final made = <int, String>{};
    for (final record in triage.toPlan) {
      tagLoggerId(record, stationCall: 'N0DEV');
      made[record.number] = triage.pinned[record.number] ?? (await qsos.add(operation, record.qso)).uuid;
    }
    await imports.recordFile(triage.draft!, counts: {'imported': made.length});
    return made;
  }

  test('a file the operator cancelled leaves nothing behind', () async {
    final file = _header + _row('W1AW');
    await triage(file);

    expect(await db.select(db.importFiles).get(), isEmpty);
    expect((await triage(file)).earlier, isNull);
  });

  test('the same file imported again finds its latest earlier import, and is planned all the same', () async {
    // Merges into what the first import wrote change nothing; planning the
    // rows again is what brings in references a failed hook missed.
    final file = _header + _row('W1AW') + _row('K1AB');
    final first = await triage(file);
    await confirm(first);
    final second = await triage(file);
    await confirm(second);

    final third = await triage(file);
    expect(third.earlier?.uuid, second.draft!.uuid);
    expect(third.toPlan, hasLength(2));
  });

  test('a file differing by one byte is not the same file', () async {
    // A QRZ export-all stamps each row with the day it was downloaded: two
    // of them are never one file, and saying so would be a lie.
    await confirm(await triage(_header + _row('W1AW')));
    expect((await triage(_header + _row('W1AW', time: '1201'))).earlier, isNull);
  });

  test("the file row is written under the draft's uuid, which contacts name before it exists", () async {
    final read = await triage(_header + _row('W1AW'));
    await confirm(read);
    expect((await db.select(db.importFiles).getSingle()).uuid, read.draft!.uuid);
  });

  test('rows with no callsign are the plan to report, not to match', () async {
    final read = await triage('$_header<band:3>20m <eor>\n${_row('W1AW')}');
    expect((read.unusable.length, read.toPlan.length), (1, 1));
  });

  test('comparing keeps counting while it looks keys and their contacts up', () async {
    // Loading the contacts the keys name takes longer than looking the keys
    // up. A count that stopped with the lookup would sit still, looking stuck.
    final file = _header + [for (var i = 0; i < 20; i++) _row('W${i}AW', logid: '${100 + i}')].join();
    await confirm(await triage(file));

    final dones = <int>[];
    await triage(file, onProgress: (done, total) => dones.add(done));
    expect(dones, orderedEquals([...dones]..sort()), reason: 'the count never goes back');
    expect(dones.where((done) => done > 0 && done < 20).toSet(), isNotEmpty, reason: 'it moves before the end');
    expect(dones.last, 20);
  });

  test('rows are planned in time order, whatever order the file holds them in', () async {
    // Two records of one contact fold with the later one winning; in file
    // order, a newest-first export would let the older record win.
    final rows = await triage(_header + _row('W1AW', time: '1203') + _row('W1AW', time: '1200'));
    expect([for (final r in rows.toPlan) r.number], [2, 1]);
  });

  group('a changed row with a logger key', () {
    test('merges into the contact its earlier version became', () async {
      // The change touches the band, which the contact matcher compares: only
      // the key can find this contact again.
      final made = await confirm(await triage(_header + _row('W1AW', logid: '111')));

      final changed = await triage(_header + _row('W1AW', band: '40m', logid: '111'));
      expect(changed.toPlan, hasLength(1));
      expect(changed.pinned, {changed.toPlan.single.number: made.values.single});
      expect(changed.pinnedQsos.single.uuid, made.values.single);
    });

    test('is skipped when the operator deleted that contact', () async {
      final made = await confirm(await triage(_header + _row('W1AW', logid: '111')));
      await qsos.softDelete((await qsos.get(made.values.single))!);

      final changed = await triage(_header + _row('W1AW', band: '40m', logid: '111'));
      expect(changed.toPlan, isEmpty);
      expect(changed.deleted, 1);
    });

    test('is new when that contact is gone from this device', () async {
      // A purge leaves tombstones until sync acknowledges it, which a device
      // that never syncs never sees: followed, the key would refuse the row
      // for good.
      final op = await operations.create(stationCall: 'N0DEV');
      await confirm(await triage(_header + _row('W1AW', logid: '111')), operation: op.uuid);
      await operations.purge(op.uuid);
      await qsos.purgeForOperation(op.uuid);

      final again = await triage(_header + _row('W1AW', logid: '111'));
      expect((again.deleted, again.pinned.length, again.toPlan.length), (0, 0, 1));
    });

    test('is skipped when that contact sits in a deleted operation', () async {
      // Pinned, its merge would land inside an operation no one can see.
      final op = await operations.create(stationCall: 'N0DEV');
      await confirm(await triage(_header + _row('W1AW', logid: '111')), operation: op.uuid);
      await operations.softDelete(op.uuid);

      final changed = await triage(_header + _row('W1AW', band: '40m', logid: '111'));
      expect((changed.pinned.length, changed.toPlan.length, changed.deleted), (0, 0, 1));
    });

    test('follows the contact that took the id last', () async {
      // Two contacts can claim one id: a pin refused for another station's
      // contact makes a new one holding it. The newer claim is the contact
      // the service's record is now.
      await qsos.add('', {
        'their': {'call': 'W1AW'},
        'transfer': {
          'qrz:n0dev': {'id': '111'},
        },
      });
      final later = await qsos.add('', {
        'their': {'call': 'W1AW'},
        'transfer': {
          'qrz:k1ab': {'id': '111'},
        },
      });

      expect(await qsos.contactsByExternalKey(['qrz:111']), {'qrz:111': later.uuid});
    });

    test('goes on to the plan when it has no date, which refuses it as undated', () async {
      // Pinned, the file would count it as changing a contact it never
      // touches; skipped as deleted, it would be reported for the wrong reason.
      final made = await confirm(await triage(_header + _row('W1AW', logid: '111')));
      const undatedRow = '$_header<call:4>W1AW <band:3>40m <mode:3>SSB <app_qrzlog_logid:3>111 <eor>\n';

      final live = await triage(undatedRow);
      expect(live.toPlan, hasLength(1));
      expect(live.pinned, isEmpty);
      expect(live.draft!.counts['changed'], 0);

      await qsos.softDelete((await qsos.get(made.values.single))!);
      final deleted = await triage(undatedRow);
      expect((deleted.toPlan.length, deleted.deleted), (1, 0));
    });

    test('is new when its key names no contact', () async {
      // A key no contact holds must neither pin the row nor skip it.
      final changed = await triage(_header + _row('W1AW', band: '40m', logid: '111'));
      expect(changed.toPlan, hasLength(1));
      expect(changed.pinned, isEmpty);
    });

    test('a cancelled merge is retried on the next import', () async {
      // Nothing is written until the operator confirms, so a cancel leaves
      // the key to find the same contact next time.
      await confirm(await triage(_header + _row('W1AW', logid: '111')));
      final changed = _header + _row('W1AW', band: '40m', logid: '111');
      await triage(changed);

      expect((await triage(changed)).pinned, hasLength(1));
    });
  });

  test('recording a file wakes sync', () async {
    // Unannounced, the file waits for the next periodic round, and a device
    // importing it meanwhile doesn't hear it was already imported.
    var nudges = 0;
    final watched = ImportsRepository(db, onChange: () => nudges++);
    final read = await triage(_header + _row('W1AW'));
    await watched.recordFile(read.draft!);
    expect(nudges, 1);
  });

  test("deleting an operation's files stamps past a faster clock's revision, and wakes sync once", () async {
    // Stamped behind the held revision, the deletion loses on every device
    // and on the server, and the file reads as already imported for good.
    var nudges = 0;
    final watched = ImportsRepository(db, onChange: () => nudges++);
    await watched.recordFile((await triage(_header + _row('W1AW'))).draft!, operation: 'op-1');
    final ahead = realNowMillis() + 60000;
    await db.update(db.importFiles).write(ImportFilesCompanion(updatedAtMillis: Value(ahead), synced: const Value(true)));

    await watched.deleteForOperation('op-1');
    await watched.deleteForOperation('op-1');

    final row = await db.select(db.importFiles).getSingle();
    expect((row.deleted, row.synced), (true, false));
    expect(row.updatedAtMillis, greaterThan(ahead));
    expect(nudges, 2, reason: 'one for the record, one for the deletion; the repeat changes nothing');
  });

  test('the import file keeps what it was read as', () async {
    await confirm(await triage(_header + _row('W1AW')));
    final file = (await db.select(db.importFiles).get()).single;
    expect(file.filename, 'log.adi');
    expect(file.device, 'dev-1');
    expect(jsonDecode(file.headers), {'adif_ver': '3.1.1'});
    expect(jsonDecode(file.counts), containsPair('rows', 1));
  });
}
