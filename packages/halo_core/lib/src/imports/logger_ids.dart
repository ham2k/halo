// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The ids a logger writes for its own contacts, which an import keeps on
// the contact as external ids (docs/design/imports.md §3).

import '../adif/adif_to_qson.dart';
import '../models/qson_values.dart';
import '../models/transfer.dart';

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
