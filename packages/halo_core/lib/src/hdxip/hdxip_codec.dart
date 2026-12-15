// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// HDXIP's messages: ADIF records as flat JSON objects, the header that
// opens a batch, the query that asks a peer for records, and the
// acknowledgements of its UDP exchange. The spec is "HDXIP Specification
// Draft 2026-01" (https://epichamsoftware.com/hdxip-protocol); its section
// numbers are cited as §n.
//
// A record's keys are ADIF field names, upper case; its values are ADIF's
// strings except for the numeric fields, which are JSON numbers (§2.2).
// Enumerations stay strings, DXCC included: ADIF types it as an
// enumeration of entity codes, not as a number.

import 'dart:convert';

import '../adif/adif_parser.dart';

/// The ADIF version every header this app writes declares.
const hdxipAdifVersion = '3.1.7';

/// The version an mDNS advertisement's `version` key names (§7.2).
const hdxipDiscoveryVersion = '1';

/// The ADIF fields typed Number, Integer or PositiveInteger: written as
/// JSON numbers, every other field as a string.
const hdxipNumericFields = {
  'A_INDEX',
  'AGE',
  'ALTITUDE',
  'ANT_AZ',
  'ANT_EL',
  'CQZ',
  'DISTANCE',
  'FISTS',
  'FISTS_CC',
  'FREQ',
  'FREQ_RX',
  'IOTA_ISLAND_ID',
  'ITUZ',
  'K_INDEX',
  'MAX_BURSTS',
  'MY_ALTITUDE',
  'MY_CQ_ZONE',
  'MY_FISTS',
  'MY_IOTA_ISLAND_ID',
  'MY_ITU_ZONE',
  'NR_BURSTS',
  'NR_PINGS',
  'RX_PWR',
  'SFI',
  'SRX',
  'STX',
  'TEN_TEN',
  'TX_PWR',
  'UKSMG',
};

/// The header that opens a batch of records (§2.1).
class HdxipHeader {
  final String adifVersion;
  final String programId;
  final String programVersion;
  final int recordCount;

  const HdxipHeader({this.adifVersion = hdxipAdifVersion, required this.programId, required this.programVersion, required this.recordCount});

  Map<String, Object?> toJson() => {'ADIF_VER': adifVersion, 'PROGRAMID': programId, 'PROGRAMVERSION': programVersion, 'RECORD_COUNT': recordCount};

  /// The header [json] holds, or null when it is not one: a header names
  /// its record count, and a query (`HDXIP_QUERY`) is never a header.
  static HdxipHeader? fromJson(Map<String, Object?> json) {
    if (json.containsKey('HDXIP_QUERY')) return null;
    final count = json['RECORD_COUNT'];
    final records = count is num ? count.toInt() : int.tryParse('${count ?? ''}');
    if (records == null || records < 0) return null;
    return HdxipHeader(
      adifVersion: '${json['ADIF_VER'] ?? ''}',
      programId: '${json['PROGRAMID'] ?? ''}',
      programVersion: '${json['PROGRAMVERSION'] ?? ''}',
      recordCount: records,
    );
  }
}

/// One record as HDXIP writes it, from ADIF [fields]: numeric fields as
/// numbers where their value reads as one, every other as given.
Map<String, Object?> hdxipRecordOf(Map<String, String> fields) => {
  for (final MapEntry(:key, :value) in fields.entries)
    key.toUpperCase(): switch (hdxipNumericFields.contains(key.toUpperCase()) ? num.tryParse(value.trim()) : null) {
      final num number when number.isFinite => number,
      _ => value,
    },
};

/// One record's ADIF fields, as strings, from what a peer sent. A number
/// is written as ADIF writes one, a boolean as `Y` or `N`; a null, an
/// object or a list is no ADIF value and is left out, as is a key that is
/// no ADIF field name.
Map<String, String> adifFieldsOfHdxipRecord(Map<String, Object?> record) => {
  for (final MapEntry(:key, :value) in record.entries)
    if (_isFieldName(key))
      if (switch (value) {
            String() => value,
            int() => '$value',
            double() when value.isFinite => value == value.roundToDouble() && value.abs() < 1e15 ? '${value.toInt()}' : '$value',
            bool() => value ? 'Y' : 'N',
            _ => null,
          }
          case final String text)
        key.toUpperCase(): text,
};

bool _isFieldName(String key) => key.isNotEmpty && RegExp(r'^[A-Za-z][A-Za-z0-9_]*$').hasMatch(key) && key.toUpperCase() != 'SEQ';

/// ADIF text for [records]: what an ADIF import reads them from.
String adifTextOfHdxipRecords(Iterable<Map<String, Object?>> records, {HdxipHeader? header}) {
  final out = StringBuffer();
  if (header != null) out.write(adifHeaderOfHdxip(header));
  for (final record in records) {
    out.write(adifRecordOfHdxipRecord(record));
  }
  return '$out';
}

/// An ADIF file's header for a batch [header] opens.
String adifHeaderOfHdxip(HdxipHeader header) {
  final out = StringBuffer()..writeln('HDXIP from ${header.programId}');
  for (final (name, value) in [('ADIF_VER', header.adifVersion), ('PROGRAMID', header.programId), ('PROGRAMVERSION', header.programVersion)]) {
    if (value.isNotEmpty) out.writeln(_adifField(name, value));
  }
  out.writeln('<EOH>');
  return '$out';
}

/// [record] as one line of ADIF, ending in `<EOR>`; empty for a record
/// with no ADIF fields.
String adifRecordOfHdxipRecord(Map<String, Object?> record) {
  final fields = adifFieldsOfHdxipRecord(record);
  if (fields.isEmpty) return '';
  return '${[for (final MapEntry(:key, :value) in fields.entries) _adifField(key, value)].join(' ')} <EOR>\n';
}

String _adifField(String name, String value) => '<$name:${utf8.encode(value).length}>$value';

/// The ADIF fields of each record in [adif], one or more records written
/// as ADIF text, as a transfer push hands them over.
List<Map<String, String>> adifFieldsOfAdifText(String adif) => [
  for (final segment in parseAdifSegments(adif))
    if (segment.type == AdifSegmentType.record && segment.fields.isNotEmpty) {for (final field in segment.fields) field.name.toUpperCase(): field.value},
];

/// A query for a peer's records (§3): every filter must match, an empty
/// one matches everything. A range field takes `[start, end]`, either end
/// null for open; any other field a list of values, any of which matches.
Map<String, Object?> hdxipQuery(Map<String, Object?> filters) => {'HDXIP_QUERY': true, 'ADIF_VER': hdxipAdifVersion, 'FILTERS': filters};

/// The fields a query filters by range rather than by a list of values
/// (§3.2).
const hdxipRangeFilterFields = {'QSO_DATE', 'QSO_DATE_OFF', 'TIME_ON', 'TIME_OFF'};

/// What is wrong with [filters] as a query's, or null. Read for an
/// extension's query before it goes out, so a malformed one is refused
/// here rather than ignored by the peer.
String? hdxipFiltersProblem(Map<String, Object?> filters) {
  for (final MapEntry(:key, :value) in filters.entries) {
    if (!_isFieldName(key)) return 'a filter names an ADIF field, not $key';
    if (value is! List) return 'the $key filter is a list';
    if (hdxipRangeFilterFields.contains(key.toUpperCase())) {
      if (value.length != 2 || value.any((end) => end != null && end is! String)) return 'the $key filter is [start, end], each text or null';
    } else if (value.any((item) => item is! String && item is! num)) {
      return 'the $key filter lists text or numbers';
    }
  }
  return null;
}

/// Whether [json] is a query (§3.1).
bool isHdxipQuery(Map<String, Object?> json) => json['HDXIP_QUERY'] == true;

/// The UDP exchange's acknowledgements (§5.2): the header's, one per
/// record by its `SEQ`, and the closing count.
Map<String, Object?> hdxipHeaderAck() => {'ACK': 'HEADER', 'READY': true};
Map<String, Object?> hdxipRecordAck(int seq) => {'ACK': seq};
Map<String, Object?> hdxipCompletion({required int expected, required int received}) => {'EXPECTED': expected, 'RCVD': received};

/// What one UDP datagram of the exchange says.
sealed class HdxipDatagram {
  const HdxipDatagram();

  /// [data] read as one of the exchange's messages, or null for a datagram
  /// that is not HDXIP's.
  static HdxipDatagram? parse(List<int> data) {
    final Object? json;
    try {
      json = jsonDecode(utf8.decode(data));
    } on FormatException {
      return null;
    }
    if (json is! Map) return null;
    final message = json.cast<String, Object?>();
    if (isHdxipQuery(message)) return HdxipQueryDatagram(message);
    final ack = message['ACK'];
    if (ack == 'HEADER') return HdxipHeaderAck(ready: message['READY'] != false);
    if (ack is num) return HdxipRecordAck(ack.toInt());
    if (message.containsKey('EXPECTED') && message['EXPECTED'] is num) {
      final received = message['RCVD'];
      return HdxipCompletionDatagram(expected: (message['EXPECTED']! as num).toInt(), received: received is num ? received.toInt() : null);
    }
    if (HdxipHeader.fromJson(message) case final header?) return HdxipHeaderDatagram(header);
    final seq = message['SEQ'];
    if (seq is num && seq >= 1) return HdxipRecordDatagram(seq.toInt(), {...message}..remove('SEQ'));
    return null;
  }
}

class HdxipHeaderDatagram extends HdxipDatagram {
  final HdxipHeader header;
  const HdxipHeaderDatagram(this.header);
}

class HdxipRecordDatagram extends HdxipDatagram {
  final int seq;
  final Map<String, Object?> record;
  const HdxipRecordDatagram(this.seq, this.record);
}

class HdxipHeaderAck extends HdxipDatagram {
  final bool ready;
  const HdxipHeaderAck({required this.ready});
}

class HdxipRecordAck extends HdxipDatagram {
  final int seq;
  const HdxipRecordAck(this.seq);
}

class HdxipCompletionDatagram extends HdxipDatagram {
  final int expected;
  final int? received;
  const HdxipCompletionDatagram({required this.expected, this.received});
}

class HdxipQueryDatagram extends HdxipDatagram {
  final Map<String, Object?> query;
  const HdxipQueryDatagram(this.query);
}
