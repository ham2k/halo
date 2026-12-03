// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An imported file's rows, named by their bytes (docs/design/imports.md §2–§3).

import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

import '../adif/adif_to_qson.dart';
import '../models/qson_values.dart';
import '../models/transfer.dart';
import 'sha256_hex.dart';

/// One row of a file: the record read from it and the bytes it was read from.
class ImportRow {
  final AdifRecord record;

  /// The row's exact bytes.
  final Uint8List raw;

  /// Of [raw], hex.
  final String sha256;

  /// [importRecordUuid] of [sha256], or for a row the file already carried
  /// earlier, of its [repeatSha256].
  final String uuid;

  /// See [adifLoggerKey].
  final String? loggerKey;

  const ImportRow({required this.record, required this.raw, required this.sha256, required this.uuid, this.loggerKey});
}

/// The uuid of the record holding the row whose bytes hash to [sha256]: the
/// hash's first 128 bits, marked as a version 8 uuid (RFC 9562 §5.8). Every
/// device importing the same row writes the same record. Changing it re-keys
/// every record on every device.
///
/// Not a name-based v5 uuid: that hashes the row a second time, and over a
/// whole-log file the second hash costs as much as the first.
String importRecordUuid(String sha256) {
  final hex = sha256.substring(0, 32).split('');
  hex[12] = '8';
  hex[16] = '89ab'[int.parse(hex[16], radix: 16) & 3];
  final s = hex.join();
  return '${s.substring(0, 8)}-${s.substring(8, 12)}-${s.substring(12, 16)}-${s.substring(16, 20)}-${s.substring(20)}';
}

/// What names the [copy]th copy (2 for the second) of the row whose bytes
/// hash to [sha256], within one file. Each copy is a record of its own, so
/// the file comes back with its repeats (imports.md §4); named by its rank,
/// every device names it the same, and a re-import of the file finds it.
String repeatSha256(String sha256, int copy) => sha256Of(utf8.encode('$sha256#$copy'));

/// The sha256 of [bytes], hex.
String sha256Of(List<int> bytes) => sha256.convert(bytes).toString();

/// The writing logger's own id for the contact, `<logger>:<id>`, when the
/// row carries one known to stay the same across exports of an edited
/// contact (imports.md §3). [fields] are an [AdifRecord]'s, names lowercased.
String? adifLoggerKey(Map<String, String> fields) {
  final qrz = fields['app_qrzlog_logid']?.trim();
  if (qrz != null && qrz.isNotEmpty) return 'qrz:$qrz';
  return null;
}

/// Gives [record] the writing logger's id ([adifLoggerKey]) as an external
/// id: a transfer record holding only that `id`, under the logger's service
/// and the station's logbook, `qrz:ki2d` (transfer.md §2). The logbook is
/// the row's own station call, [stationCall] (the one the import imposes)
/// only for a row with none: a QRZ logbook is named by its callsign, a file
/// never says which it came from, and a row moved to another station is
/// still in the logbook it came from. The write stamps the record sent as
/// of then (`QsosRepository`), so the contact is never pushed there as new.
/// A record with no station call at all is left alone: it names no logbook.
void tagLoggerId(AdifRecord record, {String? stationCall}) {
  final key = adifLoggerKey(record.fields);
  final own = asQsonString(asQsonMap(record.qso['our'])?['call'])?.trim();
  final call = own == null || own.isEmpty ? stationCall : own;
  if (key == null || call == null || call.trim().isEmpty) return;
  final colon = key.indexOf(':');
  record.qso[qsoTransferKey] = {
    ...?asQsonMap(record.qso[qsoTransferKey]),
    transferKey(key.substring(0, colon), call.trim()): {'id': key.substring(colon + 1)},
  };
}

/// Every record of [log] — contacts and refused rows alike — with its bytes
/// from [bytes], the file [log] was parsed from, in file order; the bytes
/// before the first row and after the last, which with the rows make
/// [bytes] again (imports.md §2); and the SHA-256
/// of the whole file. Reports [onProgress] in rows hashed.
Future<({List<ImportRow> rows, Uint8List headerRaw, Uint8List trailerRaw, String fileSha256})> importRowsOf(
  Uint8List bytes,
  AdifLog log, {
  void Function(int done, int total)? onProgress,
}) async {
  final records = [...log.qsos, ...log.errors]..sort((a, b) => a.number.compareTo(b.number));
  // A row starts where the row before it ended, not where its own segment
  // does: a segment that reads as no record (an empty `<EOR>`) otherwise
  // falls between two rows, and the file no longer comes back from them.
  final raws = [for (var i = 0; i < records.length; i++) Uint8List.sublistView(bytes, i == 0 ? records[i].start : records[i - 1].end, records[i].end)];
  final hashes = await sha256HexEach(raws, onProgress: onProgress);
  final copies = <String, int>{};
  return (
    rows: [
      for (var i = 0; i < records.length; i++)
        ImportRow(
          record: records[i],
          raw: raws[i],
          sha256: hashes[i],
          uuid: switch (copies[hashes[i]] = (copies[hashes[i]] ?? 0) + 1) {
            1 => importRecordUuid(hashes[i]),
            final copy => importRecordUuid(repeatSha256(hashes[i], copy)),
          },
          loggerKey: adifLoggerKey(records[i].fields),
        ),
    ],
    headerRaw: Uint8List.sublistView(bytes, 0, records.isEmpty ? bytes.length : records.first.start),
    trailerRaw: Uint8List.sublistView(bytes, records.isEmpty ? bytes.length : records.last.end),
    fileSha256: await sha256Hex(bytes),
  );
}
