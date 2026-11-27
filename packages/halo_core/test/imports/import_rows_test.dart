// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A re-import skips a row by its bytes (docs/design/imports.md §2–§3). A row
// whose slice drifts by one byte hashes differently on every import and is
// never recognized; a slice that drops bytes keeps a copy of the file that
// cannot be put back together.

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

Uint8List _bytes(String text) => Uint8List.fromList(utf8.encode(text));

void main() {
  group('segments', () {
    for (final sample in Directory('test/adif/samples').listSync().whereType<File>()) {
      test('${sample.uri.pathSegments.last} concatenates back to the file', () {
        final bytes = sample.readAsBytesSync();
        var at = 0;
        final rebuilt = BytesBuilder();
        for (final segment in parseAdifBytes(bytes)) {
          expect(segment.start, at, reason: 'a gap or an overlap between segments');
          rebuilt.add(bytes.sublist(segment.start, segment.end));
          at = segment.end;
        }
        rebuilt.add(bytes.sublist(at));
        expect(rebuilt.takeBytes(), bytes);
      });
    }

    test('a file cut off mid-record keeps the open record up to the end', () {
      final bytes = _bytes('<call:4>W1AW <band:3>20m');
      final segment = parseAdifBytes(bytes).single;
      expect((segment.start, segment.end), (0, bytes.length));
    });
  });

  test('a record uuid is the first 128 bits of its row hash, as a v8 uuid', () {
    // Pinned: every device derives the same record from the same row, so a
    // change here re-keys every record already synced.
    const hash = 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855';
    expect(importRecordUuid(hash), 'e3b0c442-98fc-8c14-9afb-f4c8996fb924');
    expect(importRecordUuid('f' * 64), 'ffffffff-ffff-8fff-bfff-ffffffffffff');
    expect(importRecordUuid('0' * 64), '00000000-0000-8000-8000-000000000000');
  });

  group('importRowsOf', () {
    const file =
        'header <adif_ver:5>3.1.1 <eoh>\n'
        '<call:4>W1AW <band:3>20m <mode:3>SSB <qso_date:8>20240101 <time_on:4>1200 <app_qrzlog_logid:3>111 <eor>\n'
        '<call:4>K1AB <band:3>40m <mode:2>CW <qso_date:8>20240101 <time_on:4>1300 <eor>\n'
        '<band:3>40m <eor>\n';

    Future<List<ImportRow>> rowsOf(String text) async {
      final bytes = _bytes(text);
      return (await importRowsOf(bytes, parseAdifLogBytes(bytes))).rows;
    }

    test('every row, refused ones included, in file order', () async {
      final rows = await rowsOf(file);
      expect([for (final row in rows) row.record.number], [1, 2, 3]);
      expect(utf8.decode(rows.first.raw), '\n<call:4>W1AW <band:3>20m <mode:3>SSB <qso_date:8>20240101 <time_on:4>1200 <app_qrzlog_logid:3>111 <eor>');
    });

    test('a changed row changes its own name and no other', () async {
      // The re-import premise: an export-all with one row edited in the
      // middle is every other row unchanged.
      final before = await rowsOf(file);
      final after = await rowsOf(file.replaceFirst('<band:3>40m <mode:2>CW', '<band:3>30m <mode:2>CW'));
      expect(after[0].uuid, before[0].uuid);
      expect(after[1].uuid, isNot(before[1].uuid));
      expect(after[2].uuid, before[2].uuid);
    });

    test('a row that is not UTF-8 is kept byte for byte', () async {
      // Latin-1 é (0xE9). Decoding it would store a replacement character.
      final bytes = Uint8List.fromList([...utf8.encode('<call:4>W1AW <name:4>Jos'), 0xe9, ...utf8.encode(' <eor>')]);
      final row = (await importRowsOf(bytes, parseAdifLogBytes(bytes))).rows.single;
      expect(row.raw, bytes);
      expect(row.sha256, sha256Of(bytes));
    });

    test('a row the file carries twice is two records, each copy named the same on every read', () async {
      // Named by its bytes alone, the second copy is the first record again:
      // the file keeps one, and no longer comes back as the operator had it.
      const row = '<call:4>W1AW <qso_date:8>20240101 <time_on:4>1200 <eor>\n';
      final rows = await rowsOf('<eoh>\n$row$row$row');
      expect({for (final r in rows) r.sha256}, hasLength(1), reason: 'the same bytes');
      expect({for (final r in rows) r.uuid}, hasLength(3));
      expect(rows.first.uuid, importRecordUuid(rows.first.sha256), reason: 'the first copy is named as any row is');
      expect([for (final r in await rowsOf('<eoh>\n$row$row$row')) r.uuid], [for (final r in rows) r.uuid]);
    });

    test("carries QRZ's id for the contact as its logger key", () async {
      final rows = await rowsOf(file);
      expect([for (final row in rows) row.loggerKey], ['qrz:111', null, null]);
    });

    test('hashes the whole file in the same pass, headers, empty records and trailing bytes too', () async {
      // The file hash is fed the bytes between rows: one gap missed and two
      // files that differ only there hash the same.
      final text = '$file<eor>\n<call:4>N0CA <qso_date:8>20240101 <time_on:4>1400 <eor>\ntrailing junk';
      final bytes = _bytes(text);
      expect((await importRowsOf(bytes, parseAdifLogBytes(bytes))).fileSha256, sha256Of(bytes));
    });

    test('the bytes before the first row and after the last make the file again with its rows', () async {
      // The empty `<eor>` reads as no record: sliced by segment, its bytes
      // belong to no row, and a file kept only as rows loses them.
      final bytes = _bytes('$file<eor>\n<call:4>N0CA <qso_date:8>20240101 <time_on:4>1400 <eor>\ntrailing junk');
      final (:rows, :headerRaw, :trailerRaw, fileSha256: _) = await importRowsOf(bytes, parseAdifLogBytes(bytes));
      expect([...headerRaw, for (final row in rows) ...row.raw, ...trailerRaw], bytes);
      expect(utf8.decode(trailerRaw), '\ntrailing junk');
    });
  });
}
