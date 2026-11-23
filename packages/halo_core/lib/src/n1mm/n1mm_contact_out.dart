// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Builds N1MM Logger+'s contact datagrams (`<contactinfo>`,
// `<contactreplace>`, `<contactdelete>`, `<lookupinfo>`) from QSON, the inverse of
// n1mm_contact_info.dart's mapping, for extensions that transmit the
// protocol (`host.protocols`). Programs listening for N1MM match an edit or a
// delete to the contact by its `ID`, so every message carries one, from the
// QSO's `uuid` unless the caller names another. Which program a message
// says it comes from (`<app>`) is the caller's to say: the app adds none.

import '../ham/radio.dart';

/// The contact messages an N1MM datagram may carry when the app builds it
/// from a QSO; a `lookupinfo` carries what a `contactinfo` does.
const n1mmContactMessageTypes = {'contactinfo', 'contactreplace', 'contactdelete', 'lookupinfo'};

final _tagName = RegExp(r'^[A-Za-z][A-Za-z0-9_-]*$');

/// One datagram: `<[type]>` holding [fields] in their order, each name as
/// spelled and each value escaped. Throws [FormatException] for a name that
/// is not an XML tag name.
String encodeN1mmMessage(String type, Map<String, String> fields) {
  if (!_tagName.hasMatch(type)) throw FormatException('not an N1MM message type: $type');
  final out = StringBuffer('<?xml version="1.0" encoding="utf-8"?>\n<$type>\n');
  fields.forEach((name, value) {
    if (!_tagName.hasMatch(name)) throw FormatException('not an N1MM field name: $name');
    out.write('\t<$name>${_escape(value)}</$name>\n');
  });
  out.write('</$type>');
  return out.toString();
}

/// The fields N1MM sends for a contact, from QSON: what `<contactinfo>` and
/// `<contactreplace>` carry for [type] of either, and the few that identify
/// it for `<contactdelete>`. [overrides] are laid over them, a name matching
/// one already there in any case replacing it: the caller's contest fields,
/// its own `ID` or `StationName`.
Map<String, String> n1mmFieldsForQso(String type, Map<String, dynamic> qso, {Map<String, String> overrides = const {}}) {
  final our = (qso['our'] as Map?)?.cast<String, dynamic>() ?? const {};
  final their = (qso['their'] as Map?)?.cast<String, dynamic>() ?? const {};
  final startAtMillis = (qso['startAtMillis'] as num?)?.toInt();
  final uuid = qso['uuid'] is String ? (qso['uuid'] as String).replaceAll('-', '') : null;
  final freq = (qso['freq'] as num?)?.toDouble();
  final bandCode = _n1mmBandCode(qso['band'] as String?) ?? _n1mmBandCode(freq == null ? null : bandForFrequency(freq));

  String? text(Object? value) => value is String && value.trim().isNotEmpty ? value.trim() : null;

  final fields = <String, String>{};
  void put(String name, String? value) {
    if (value != null) fields[name] = value;
  }

  put('timestamp', startAtMillis == null ? null : formatN1mmTimestamp(startAtMillis));
  if (type == 'contactdelete') {
    put('call', text(their['call']));
  } else {
    put('mycall', text(our['call']));
    put('band', bandCode);
    // Tens of Hz, as N1MM sends them: 14.200 MHz is "1420000".
    final deciHz = freq == null ? null : (freq * 100).round().toString();
    put('rxfreq', deciHz);
    put('txfreq', deciHz);
    put('operator', text(our['operatorCall']) ?? text(our['call']));
    put('mode', text(qso['mode']));
    put('call', text(their['call']));
    put('snt', text(our['sent']));
    put('rcv', text(their['sent']));
    put('name', text(their['name']));
    put('comment', text(qso['notes']));
  }
  put('ID', uuid);
  if (type != 'contactdelete') fields['IsOriginal'] = 'True';

  overrides.forEach((name, value) {
    fields.removeWhere((existing, _) => existing.toLowerCase() == name.toLowerCase());
    fields[name] = value;
  });
  // First, where N1MM puts it.
  final app = fields.keys.where((name) => name.toLowerCase() == 'app').firstOrNull;
  return app == null ? fields : {app: fields[app]!, ...fields..remove(app)};
}

/// N1MM's band code, as N1MM writes it: the band's lower edge in MHz, whole
/// from 5 MHz up (`"14"` for 20m, `"18"` for 17m, `"10"` for 30m) and as it
/// is below (`"1.8"` for 160m, `"3.5"` for 80m). n1mm_contact_info.dart
/// reads it back to the same band.
String? _n1mmBandCode(String? band) {
  for (final info in bands) {
    if (info.name == band) {
      final mhz = info.minKHz / 1000;
      if (mhz >= 5) return mhz.floor().toString();
      return mhz.toStringAsFixed(4).replaceFirst(RegExp(r'\.?0+$'), '');
    }
  }
  return null;
}

/// `yyyy-MM-dd HH:mm:ss`, UTC, as N1MM writes it.
String formatN1mmTimestamp(int millis) {
  final t = DateTime.fromMillisecondsSinceEpoch(millis, isUtc: true);
  String two(int n) => n.toString().padLeft(2, '0');
  return '${t.year.toString().padLeft(4, '0')}-${two(t.month)}-${two(t.day)} ${two(t.hour)}:${two(t.minute)}:${two(t.second)}';
}

String _escape(String value) =>
    value.replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;').replaceAll('"', '&quot;').replaceAll("'", '&apos;');
