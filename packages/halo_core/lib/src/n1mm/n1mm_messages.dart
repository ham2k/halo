// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Every N1MM Logger+ UDP message as fields, both ways, for extensions that
// speak the protocol themselves (`host.protocols`): what N1MM broadcasts,
// and the commands it takes on its port 13064. Element names and units are
// N1MM's "External UDP Messages" appendix's
// (https://n1mmwp.hamdocs.com/appendices/external-udp-broadcasts/).
//
// A message's fields keep N1MM's names, first letter lowercased (`RadioNr`
// is `radioNr`, `dxcall` is `dxCall`), with their values typed: numbers,
// true or false, a timestamp as milliseconds, a frequency in kHz as QSON
// has it where N1MM sends tens of Hz. The contact messages
// (n1mm_contact_info.dart, n1mm_contact_out.dart) carry their fields as N1MM
// sent them and the contact as QSON instead.

import 'n1mm_contact_info.dart';
import 'n1mm_contact_out.dart';

/// N1MM's messages, spelled as their root elements are: the contact
/// messages, the score report, and those read and written by [_messages].
final n1mmMessageTypes = [...n1mmContactMessageTypes, 'dynamicresults', ..._messages.keys];

/// The messages written from fields ([writeN1mmFields]).
final n1mmFieldMessageTypes = {..._messages.keys};

enum _Kind {
  text,
  whole,
  decimal,
  truth,

  /// Tens of Hz on the wire, kHz in the message.
  tensOfHz,
  timestamp,

  /// Whole numbers, comma separated.
  numbers,
}

/// Each message's fields, in N1MM's order: N1MM's element name, the
/// message's, and the kind of value; and those it cannot be written without.
const Map<String, ({Set<String> needs, List<(String, String, _Kind)> fields})> _messages = {
  'AppInfo': (
    needs: {},
    fields: [
      ('app', 'app', _Kind.text),
      ('dbname', 'dbName', _Kind.text),
      ('contestnr', 'contestNr', _Kind.whole),
      ('contestname', 'contestName', _Kind.text),
      ('StationName', 'stationName', _Kind.text),
      ('mycall', 'myCall', _Kind.text),
    ],
  ),
  'RadioInfo': (
    needs: {},
    fields: [
      ('app', 'app', _Kind.text),
      ('StationName', 'stationName', _Kind.text),
      ('RadioNr', 'radioNr', _Kind.whole),
      ('Freq', 'freq', _Kind.tensOfHz),
      ('TXFreq', 'txFreq', _Kind.tensOfHz),
      ('Mode', 'mode', _Kind.text),
      ('mycall', 'myCall', _Kind.text),
      ('OpCall', 'opCall', _Kind.text),
      ('IsRunning', 'isRunning', _Kind.truth),
      ('FocusEntry', 'focusEntry', _Kind.whole),
      ('EntryWindowHwnd', 'entryWindowHwnd', _Kind.whole),
      ('Antenna', 'antenna', _Kind.whole),
      ('Rotors', 'rotors', _Kind.text),
      ('FocusRadioNr', 'focusRadioNr', _Kind.whole),
      ('IsStereo', 'isStereo', _Kind.truth),
      ('IsSplit', 'isSplit', _Kind.truth),
      ('ActiveRadioNr', 'activeRadioNr', _Kind.whole),
      ('IsTransmitting', 'isTransmitting', _Kind.truth),
      ('FunctionKeyCaption', 'functionKeyCaption', _Kind.text),
      ('RadioName', 'radioName', _Kind.text),
      ('AuxAntSelected', 'auxAntSelected', _Kind.whole),
      ('AuxAntSelectedName', 'auxAntSelectedName', _Kind.text),
      ('IsConnected', 'isConnected', _Kind.truth),
    ],
  ),
  'spot': (
    needs: {'dxCall', 'frequency'},
    fields: [
      ('app', 'app', _Kind.text),
      ('StationName', 'stationName', _Kind.text),
      ('dxcall', 'dxCall', _Kind.text),
      ('frequency', 'frequency', _Kind.decimal),
      ('spottercall', 'spotterCall', _Kind.text),
      ('timestamp', 'timestamp', _Kind.timestamp),
      ('action', 'action', _Kind.text),
      ('mode', 'mode', _Kind.text),
      ('comment', 'comment', _Kind.text),
      ('status', 'status', _Kind.text),
      ('statuslist', 'statusList', _Kind.text),
    ],
  ),
  'radio_setfrequency': (
    needs: {'frequency'},
    fields: [
      ('app', 'app', _Kind.text),
      ('radionr', 'radioNr', _Kind.whole),
      ('frequency', 'frequency', _Kind.decimal),
      ('mousebutton', 'mouseButton', _Kind.text),
    ],
  ),
  'Spectrum': (
    needs: {'lowScopeFrequency', 'highScopeFrequency', 'spectrumData'},
    fields: [
      ('app', 'app', _Kind.text),
      ('Name', 'name', _Kind.text),
      ('LowScopeFrequency', 'lowScopeFrequency', _Kind.decimal),
      ('HighScopeFrequency', 'highScopeFrequency', _Kind.decimal),
      ('ScalingFactor', 'scalingFactor', _Kind.decimal),
      ('DataCount', 'dataCount', _Kind.whole),
      ('SpectrumData', 'spectrumData', _Kind.numbers),
    ],
  ),
};

/// The message [message] is, as an extension is handed it, or null for one
/// that is none of N1MM's. A contact message is its fields as N1MM sent
/// them, and the contact as `qso`; every other is its fields, typed.
Map<String, Object?>? readN1mmTyped(N1mmMessage message) {
  final type = n1mmMessageTypes.where((name) => name.toLowerCase() == message.type).firstOrNull;
  if (type == null) return null;
  if (type == 'dynamicresults') return {'type': type, ..._readResults(message)};
  final spec = _messages[type];
  if (spec == null) {
    final qso = type == 'contactdelete' ? null : n1mmContactFromFields(message.fields)?.qso;
    return {'type': type, 'fields': message.fields, 'qso': ?qso};
  }
  return {'type': type, for (final (wire, name, kind) in spec.fields) name: ?_read(kind, message.fields[wire.toLowerCase()])};
}

/// The datagram for a message of [type] (one of [n1mmFieldMessageTypes])
/// from [fields] by the names [readN1mmTyped] gives. A field left out is
/// left out of the datagram, and a `Spectrum`'s `dataCount` is its
/// `spectrumData`'s length unless given. Throws [FormatException] for a field
/// the message does not have, one of the wrong kind, or one it cannot go
/// without.
String writeN1mmFields(String type, Map<String, Object?> fields) {
  final spec = _messages[type];
  if (spec == null) throw FormatException('n1mm writes ${n1mmFieldMessageTypes.join(', ')} from fields');
  for (final name in fields.keys) {
    if (!spec.fields.any((field) => field.$2 == name)) throw FormatException('n1mm: $type has no $name');
  }
  for (final name in spec.needs) {
    if (fields[name] == null) throw FormatException('n1mm: $type needs $name');
  }
  final values = {
    ...fields,
    if (type == 'Spectrum' && fields['dataCount'] == null && fields['spectrumData'] is List) 'dataCount': (fields['spectrumData'] as List).length,
  };
  return encodeN1mmMessage(type, {
    for (final (wire, name, kind) in spec.fields)
      if (values[name] case final value?) wire: _write(kind, name, value),
  });
}

Object? _read(_Kind kind, String? text) {
  if (text == null) return null;
  final value = text.trim();
  if (kind == _Kind.text) return value;
  if (value.isEmpty) return null;
  return switch (kind) {
    _Kind.text => value,
    _Kind.whole => int.tryParse(value),
    _Kind.decimal => parseN1mmNumber(value),
    _Kind.truth => switch (value.toLowerCase()) {
      'true' || '1' => true,
      'false' || '0' => false,
      _ => null,
    },
    _Kind.tensOfHz => switch (parseN1mmNumber(value)) {
      final tens? => tens / 100,
      null => null,
    },
    _Kind.timestamp => parseN1mmTimestamp(value),
    _Kind.numbers => _wholeNumbers(value),
  };
}

/// Every number in a comma-separated list, or null when one is not a whole
/// number: a spectrum missing one value would put every value after it on
/// the wrong frequency.
List<int>? _wholeNumbers(String value) {
  final numbers = <int>[];
  for (final part in value.split(',')) {
    final number = int.tryParse(part.trim());
    if (number == null) return null;
    numbers.add(number);
  }
  return numbers;
}

/// The largest whole number every platform holds exactly.
const _largestWhole = 9007199254740991;

/// The times N1MM's four-digit years can say: 0001-01-01 to the last
/// millisecond of 9999.
const _earliestMillis = -62135596800000;
const _latestMillis = 253402300799999;

String _write(_Kind kind, String name, Object value) {
  Never wrong(String what) => throw FormatException('n1mm: $name must be $what');
  num number() => value is num && value.isFinite ? value : wrong('a number');
  bool whole(Object? item, num min, num max) => item is num && item == item.roundToDouble() && item >= min && item <= max;
  return switch (kind) {
    _Kind.text => value is String ? value : wrong('text'),
    _Kind.whole => whole(value, -_largestWhole, _largestWhole) ? '${(value as num).toInt()}' : wrong('a whole number'),
    _Kind.decimal => '${number()}',
    _Kind.truth => value is bool ? (value ? 'True' : 'False') : wrong('true or false'),
    _Kind.tensOfHz => switch (number() * 100) {
      final tens when tens.abs() <= _largestWhole => '${tens.round()}',
      _ => wrong('a frequency in kHz'),
    },
    _Kind.timestamp =>
      whole(value, _earliestMillis, _latestMillis) ? formatN1mmTimestamp((value as num).toInt()) : wrong('a time in milliseconds, in years 1 to 9999'),
    // N1MM reads a spectrum's values as 0 to 65535.
    _Kind.numbers =>
      value is List && value.every((item) => whole(item, 0, 65535))
          ? value.map((item) => (item as num).toInt()).join(',')
          : wrong('a list of whole numbers from 0 to 65535'),
  };
}

/// One tag, with its attributes after a space. A name cannot run on into
/// the attributes, so a tag that never closes costs one pass to the next
/// `<`, and the whole scan one pass over the message: a datagram anyone on
/// the network may send must not stall the app.
final _tag = RegExp(r'<(/?)([A-Za-z][\w:-]*)(\s[^<>]*)?>');

/// A tag's `name="value"` pairs, in one pass.
Map<String, String> _attributes(String? text) {
  final attributes = <String, String>{};
  if (text == null) return attributes;
  var from = 0;
  while (true) {
    final equals = text.indexOf('="', from);
    if (equals < 0) break;
    final close = text.indexOf('"', equals + 2);
    if (close < 0) break;
    final before = text.substring(from, equals).trimRight();
    final name = before.substring(before.lastIndexOf(' ') + 1).trim();
    if (name.isNotEmpty) attributes[name] = text.substring(equals + 2, close);
    from = close + 1;
  }
  return attributes;
}

/// A `dynamicresults` score report: its flat fields, its `class` attributes,
/// its `qth`, and its `breakdown` as the contacts and points it tallies by
/// band and mode.
Map<String, Object?> _readResults(N1mmMessage message) {
  final body = message.body;
  String? text(String name) => _read(_Kind.text, message.fields[name]) as String?;

  Map<String, String>? classAttributes;
  final tallies = {'qso': <Map<String, Object?>>[], 'point': <Map<String, Object?>>[]};
  (String, Map<String, String>, int)? tally;
  for (final tag in _tag.allMatches(body)) {
    final name = tag[2]!.toLowerCase();
    if (tag[1] != '/') {
      if (name == 'class') classAttributes ??= _attributes(tag[3]);
      tally = tallies.containsKey(name) ? (name, _attributes(tag[3]), tag.end) : null;
    } else if (tally != null && tally.$1 == name) {
      tallies[name]!.add({...tally.$2..remove('count'), 'count': ?int.tryParse(body.substring(tally.$3, tag.start).trim())});
      tally = null;
    }
  }

  final qthStart = body.indexOf('<qth>');
  final qthEnd = qthStart < 0 ? -1 : body.indexOf('</qth>', qthStart);
  return {
    'contest': ?text('contest'),
    'call': ?text('call'),
    'ops': ?text('ops'),
    'class': ?classAttributes,
    'club': ?text('club'),
    if (qthEnd >= 0) 'qth': {for (final MapEntry(:key, :value) in readN1mmFields(body.substring(qthStart + 5, qthEnd)).entries) ?_qthNames[key]: value},
    'breakdown': {'qsos': tallies['qso'], 'points': tallies['point']},
    'score': ?_read(_Kind.decimal, message.fields['score']),
    'timestamp': ?_read(_Kind.timestamp, message.fields['timestamp']),
  };
}

const _qthNames = {
  'dxcccountry': 'dxccCountry',
  'cqzone': 'cqZone',
  'iaruzone': 'iaruZone',
  'arrlsection': 'arrlSection',
  'stprvoth': 'stPrvOth',
  'grid6': 'grid6',
};
