// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What a re-import skips, and what it still imports (docs/design/imports.md
// §3, §7). Skipping too little re-imports a whole export-all to land three
// new contacts; skipping too much loses a changed row, or brings back a
// contact the operator deleted.

import 'dart:convert';
import 'dart:typed_data';

import 'package:drift/drift.dart' show OrderingTerm, Value, driftRuntimeOptions;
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
  /// becomes a contact, and the file is recorded with each row naming its
  /// contact.
  Future<Map<int, String>> confirm(ImportTriage triage, {String operation = '', bool keepBytes = true}) async {
    final qsoFor = <String, String>{};
    final made = <int, String>{};
    for (final record in triage.toPlan) {
      final uuid = triage.pinned[record.number] ?? (await qsos.add(operation, record.qso)).uuid;
      made[record.number] = uuid;
      qsoFor[triage.recordByNumber[record.number]!] = uuid;
    }
    await imports.recordFile(triage.draft!, keepBytes: keepBytes, qsoFor: qsoFor, counts: {'imported': made.length});
    return made;
  }

  test('a re-import of an unchanged file imports nothing', () async {
    final file = _header + _row('W1AW') + _row('K1AB');
    await confirm(await triage(file));

    final again = await triage(file);
    expect(again.toPlan, isEmpty);
    expect(again.unchanged, 2);
  });

  test('an export-all that grew imports only its new row', () async {
    await confirm(await triage(_header + _row('W1AW') + _row('K1AB')));

    final grown = await triage(_header + _row('W1AW') + _row('K1AB') + _row('N0CALL'));
    expect([for (final r in grown.toPlan) r.qso['their']['call']], ['N0CALL']);
    expect(grown.unchanged, 2);
  });

  test('a file the operator cancelled leaves nothing behind, and is all new the next time', () async {
    final file = _header + _row('W1AW');
    await triage(file);

    expect(await db.select(db.importFiles).get(), isEmpty);
    expect(await db.select(db.importRecords).get(), isEmpty);
    expect((await triage(file)).toPlan, hasLength(1));
  });

  test('a re-import writes only the rows no earlier import holds', () async {
    // Rows already held would be ignored by the insert anyway; sending them
    // costs a whole-log file's bytes on every re-import for nothing.
    await confirm(await triage(_header + _row('W1AW') + _row('K1AB')));

    final again = await triage(_header + _row('W1AW') + _row('K1AB') + _row('N0CALL'));
    expect([for (final row in again.draft!.rows) row.record.number], [3]);
  });

  test('without a copy, a re-import still skips what it imported', () async {
    // The bytes are what the operator opts out of. The links are what let a
    // re-import of an export-all skip its rows: dropped with the bytes, the
    // next one would match every row again.
    final file = _header + _row('W1AW') + _row('K1AB', logid: '222');
    await confirm(await triage(file), keepBytes: false);

    final kept = (await db.select(db.importFiles).getSingle());
    expect((kept.headerRaw, kept.trailerRaw), (null, null));
    final records = await db.select(db.importRecords).get();
    expect([for (final r in records) r.raw], [null, null]);
    expect([for (final r in records) r.qso], everyElement(isNotNull));

    expect((await triage(file)).unchanged, 2);
    final changed = await triage(_header + _row('K1AB', band: '40m', logid: '222'));
    expect(changed.pinned, hasLength(1), reason: 'the logger key still finds its contact');
  });

  test('with a copy, the file is its header, its rows in order and its trailer', () async {
    // What the file keeps beside its rows is only what no row holds. Missing
    // a byte between them, the copy is no longer the file the operator had.
    final file = '$_header${_row('W1AW')}${_row('K1AB')}\ntrailing junk';
    await confirm(await triage(file));

    final kept = await db.select(db.importFiles).getSingle();
    final rows = await (db.select(db.importRecords)..orderBy([(r) => OrderingTerm.asc(r.position)])).get();
    expect(utf8.decode([...kept.headerRaw!, for (final r in rows) ...r.raw!, ...kept.trailerRaw!]), file);
    // A row runs from the end of the marker before it (imports.md §2).
    expect(utf8.decode(rows.first.raw!), '\n${_row('W1AW').trimRight()}');
  });

  test('a file that repeats a row comes back with the repeat, and a re-import holds both', () async {
    final file = _header + _row('W1AW') + _row('W1AW') + _row('K1AB');
    final read = await triage(file);
    await confirm(read);

    final kept = await db.select(db.importFiles).getSingle();
    final rows = await (db.select(db.importRecords)..orderBy([(r) => OrderingTerm.asc(r.position)])).get();
    expect(utf8.decode([...kept.headerRaw!, for (final r in rows) ...r.raw!, ...kept.trailerRaw!]), file);
    final again = await triage(file);
    expect(again.toPlan, isEmpty);
    expect(again.unchanged, 3);
    // What the summary counts contacts from: a held row left out would make
    // a re-import's file look more unique than its first import did.
    expect(again.heldContacts.keys, unorderedEquals([1, 2, 3]));
  });

  test('a save that stops partway leaves no file claiming the rows it missed', () async {
    // Written first, the file row would carry a header and trailer that,
    // with the rows that did land, look like the whole file with rows gone.
    final file = _header + [for (var i = 0; i < 600; i++) _row('W${i}AW')].join();
    final read = await triage(file);
    await expectLater(imports.recordFile(read.draft!, keepBytes: true, onProgress: (done, total) => throw StateError('disk full')), throwsStateError);

    expect(await db.select(db.importFiles).get(), isEmpty);
    expect(await db.select(db.importRecords).get(), isNotEmpty, reason: 'the first batch did land');
    expect((await triage(file)).toPlan, isNotEmpty, reason: 'the rows that did not are new again');
  });

  test('comparing keeps counting while it looks rows and their contacts up', () async {
    // On a re-import, loading the contacts the rows name takes longer than
    // naming the rows. A count that stopped with the naming would sit still
    // through all of it, looking stuck.
    final file = _header + [for (var i = 0; i < 20; i++) _row('W${i}AW')].join();
    await confirm(await triage(file));

    final dones = <int>[];
    await triage(file, onProgress: (done, total) => dones.add(done));
    final named = dones.indexOf(dones.firstWhere((done) => done > 0));
    expect(dones, orderedEquals([...dones]..sort()), reason: 'the count never goes back');
    expect(dones.sublist(named).toSet().length, greaterThanOrEqualTo(3), reason: 'the held-row lookup and the contact load each move it');
    expect(dones.last, 20);
  });

  test('a re-import keeps the bytes of its new rows, never a second copy of the file', () async {
    // An export-all is the whole logbook every time: a re-import that kept
    // the file again would store the log once more for each import.
    await confirm(await triage(_header + _row('W1AW') + _row('K1AB')));
    await confirm(await triage(_header + _row('W1AW') + _row('K1AB') + _row('N0CALL')));

    final files = await db.select(db.importFiles).get();
    expect(files, hasLength(2));
    final records = await db.select(db.importRecords).get();
    expect(records, hasLength(3), reason: 'a row is one record however many files carry it');
    final later = files.singleWhere((f) => f.uuid != records.firstWhere((r) => r.position == 1).file);
    expect([for (final r in records.where((r) => r.file == later.uuid)) r.position], [3]);
    expect(utf8.decode(later.headerRaw!), _header.trimRight(), reason: "the newline after <EOH> opens the first row");
  });

  test('a row refused before is reported, not read again', () async {
    final file = '$_header<band:3>20m <eor>\n${_row('W1AW', extra: '')}';
    final first = await triage(file);
    expect(first.unusable, hasLength(1));
    await confirm(first);

    final again = await triage(file);
    expect(again.unusable, isEmpty);
    expect(again.refusedBefore, 1);
  });

  test('a row with no date is refused once, and reported after that', () async {
    final file = '$_header<call:4>W1AW <band:3>20m <mode:3>SSB <eor>\n';
    final first = await triage(file);
    // The plan refuses it; the row still reaches it, so the summary says why.
    expect(first.toPlan, hasLength(1));
    await confirm(first);

    expect((await triage(file)).refusedBefore, 1);
  });

  test('a row whose contact was deleted is not imported again', () async {
    final file = _header + _row('W1AW');
    final made = await confirm(await triage(file));
    await qsos.softDelete((await qsos.get(made.values.single))!);

    final again = await triage(file);
    expect(again.toPlan, isEmpty);
    expect(again.deleted, 1);
    expect(again.unchanged, 0);
  });

  test('a later file that repeats a row whose contact was deleted does not bring it back', () async {
    // The repeat is a record no import holds yet. Planned, it matches no
    // live contact, and the deleted one comes back as new.
    final made = await confirm(await triage(_header + _row('W1AW')));
    final contact = made.values.single;
    await qsos.softDelete((await qsos.get(contact))!);

    final again = await triage(_header + _row('W1AW') + _row('W1AW'));
    expect(again.toPlan, isEmpty);
    expect(again.deleted, 2);
    expect(again.heldContacts, {1: contact, 2: contact});
  });

  test('a row whose contact this device no longer holds is imported again', () async {
    // Replacing the log with another account's wipes the contacts and leaves
    // the records. Counting those rows as deleted would refuse the file
    // forever on a device that has none of its contacts.
    final file = _header + _row('W1AW');
    final made = await confirm(await triage(file));
    await db.delete(db.qsos).go();

    final again = await triage(file);
    expect(again.toPlan, hasLength(1));
    expect(again.deleted, 0);

    // And once imported again, the record names the new contact.
    final remade = await confirm(again);
    expect(remade.values.single, isNot(made.values.single));
    expect((await triage(file)).unchanged, 1);
  });

  test('a row whose operation was deleted is not imported again', () async {
    // Deleting an operation leaves its contacts undeleted. Counted live, the
    // file would read "already imported" while none of it shows anywhere.
    final op = await operations.create(stationCall: 'N0DEV');
    final file = _header + _row('W1AW');
    await confirm(await triage(file), operation: op.uuid);
    await operations.softDelete(op.uuid);

    final again = await triage(file);
    expect((again.unchanged, again.deleted, again.toPlan.length), (0, 1, 0));
  });

  test('a row whose Test Operation was purged is new again', () async {
    // A purge leaves tombstones until sync acknowledges it, which a device
    // that never syncs never sees: the rows would be refused for good.
    final op = await operations.create(stationCall: 'N0DEV');
    final file = _header + _row('W1AW');
    await confirm(await triage(file), operation: op.uuid);
    await operations.purge(op.uuid);
    await qsos.purgeForOperation(op.uuid);

    final again = await triage(file);
    expect((again.deleted, again.toPlan.length), (0, 1));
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

      final changed = _header + _row('W1AW', band: '40m', logid: '111');
      final first = await triage(changed);
      expect(first.toPlan, isEmpty);
      expect(first.deleted, 1);
      // Named with the file, so the next import skips it as the same row,
      // not by its key.
      await confirm(first);
      expect((await triage(changed)).deleted, 1);
      expect((await imports.records([first.recordByNumber[1]!])).values.single.qso, made.values.single);
    });

    test('with no date, is skipped as deleted rather than refused', () async {
      // Refused AND named, the record would read as refused on the next
      // import, and the operator be told about a row they deleted.
      final made = await confirm(await triage(_header + _row('W1AW', logid: '111')));
      await qsos.softDelete((await qsos.get(made.values.single))!);

      final undated = await triage('$_header<call:4>W1AW <band:3>20m <mode:3>SSB <app_qrzlog_logid:3>111 <eor>\n');
      expect(undated.deleted, 1);
      await confirm(undated);
      final record = (await imports.records([undated.recordByNumber[1]!])).values.single;
      expect((record.qso, record.refused), (made.values.single, null));
    });

    test('is skipped when that contact sits in a deleted operation', () async {
      // Pinned, its merge would land inside an operation no one can see.
      final op = await operations.create(stationCall: 'N0DEV');
      await confirm(await triage(_header + _row('W1AW', logid: '111')), operation: op.uuid);
      await operations.softDelete(op.uuid);

      final changed = await triage(_header + _row('W1AW', band: '40m', logid: '111'));
      expect((changed.pinned.length, changed.toPlan.length, changed.deleted), (0, 0, 1));
    });

    test('follows the record of its key written last', () async {
      // Two versions of one row can name different contacts: a pin refused
      // for another station's contact makes a new one. Read in index order,
      // the older record inserted last would win whenever a later write
      // re-stamped the other.
      Future<void> record(String uuid, String qso, int stamp) => db
          .into(db.importRecords)
          .insert(
            ImportRecordsCompanion.insert(
              uuid: uuid,
              sha256: uuid,
              file: 'f',
              position: 1,
              loggerKey: const Value('qrz:111'),
              qso: Value(qso),
              updatedAtMillis: Value(stamp),
            ),
          );
      await record('a', 'renamed-later', 300);
      await record('b', 'named-first', 200);

      expect(await imports.qsosByLoggerKey(['qrz:111']), {'qrz:111': 'renamed-later'});
    });

    test('is new when its key names no contact', () async {
      // Recorded by an import whose reference hook failed: the key's record
      // names no contact.
      await imports.recordFile((await triage(_header + _row('W1AW', logid: '111'))).draft!, keepBytes: true);

      final changed = await triage(_header + _row('W1AW', band: '40m', logid: '111'));
      expect(changed.toPlan, hasLength(1));
      expect(changed.pinned, isEmpty);
    });

    test('a cancelled merge is retried on the next import', () async {
      // A pinned row is named only once confirmed, or a cancel would leave it
      // skipped as unchanged without its change ever landing.
      await confirm(await triage(_header + _row('W1AW', logid: '111')));
      final changed = _header + _row('W1AW', band: '40m', logid: '111');
      await triage(changed);

      expect((await triage(changed)).pinned, hasLength(1));
    });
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
