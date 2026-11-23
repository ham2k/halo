// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Every WSJT-X UDP message as fields, both ways, for extensions that speak
// the protocol themselves (`host.protocols`). Field order and types are
// NetworkMessage.hpp's, named as it names them, first letter lowercased.
//
// A field a later WSJT-X appended to a message is read when present and
// left out when an older one sent nothing there, as WSJT-X itself does. QSO
// Logged is read by wsjtx_qso_logged.dart into QSON instead.

import 'dart:typed_data';

import 'qdatastream.dart';
import 'wsjtx_qso_logged.dart';

/// The schema written: WSJT-X 2.0 and later read it.
const _schema = 3;

/// Each message's fields after the common header, in wire order.
const Map<String, List<(String, _Kind)>> _fields = {
  'heartbeat': [('maxSchema', _Kind.uint32), ('version', _Kind.utf8), ('revision', _Kind.utf8)],
  'status': [
    ('dialFrequency', _Kind.uint64),
    ('mode', _Kind.utf8),
    ('dxCall', _Kind.utf8),
    ('report', _Kind.utf8),
    ('txMode', _Kind.utf8),
    ('txEnabled', _Kind.bool),
    ('transmitting', _Kind.bool),
    ('decoding', _Kind.bool),
    ('rxDF', _Kind.uint32),
    ('txDF', _Kind.uint32),
    ('deCall', _Kind.utf8),
    ('deGrid', _Kind.utf8),
    ('dxGrid', _Kind.utf8),
    ('txWatchdog', _Kind.bool),
    ('subMode', _Kind.utf8),
    ('fastMode', _Kind.bool),
    ('specialOperationMode', _Kind.uint8),
    ('frequencyTolerance', _Kind.uint32),
    ('trPeriod', _Kind.uint32),
    ('configurationName', _Kind.utf8),
    ('txMessage', _Kind.utf8),
  ],
  'decode': [
    ('new', _Kind.bool),
    ('time', _Kind.time),
    ('snr', _Kind.int32),
    ('deltaTime', _Kind.double),
    ('deltaFrequency', _Kind.uint32),
    ('mode', _Kind.utf8),
    ('message', _Kind.utf8),
    ('lowConfidence', _Kind.bool),
    ('offAir', _Kind.bool),
  ],
  'clear': [('window', _Kind.uint8)],
  'reply': [
    ('time', _Kind.time),
    ('snr', _Kind.int32),
    ('deltaTime', _Kind.double),
    ('deltaFrequency', _Kind.uint32),
    ('mode', _Kind.utf8),
    ('message', _Kind.utf8),
    ('lowConfidence', _Kind.bool),
    ('modifiers', _Kind.uint8),
  ],
  'close': [],
  'replay': [],
  'haltTx': [('autoTxOnly', _Kind.bool)],
  'freeText': [('text', _Kind.utf8), ('send', _Kind.bool)],
  'wsprDecode': [
    ('new', _Kind.bool),
    ('time', _Kind.time),
    ('snr', _Kind.int32),
    ('deltaTime', _Kind.double),
    ('frequency', _Kind.uint64),
    ('drift', _Kind.int32),
    ('callsign', _Kind.utf8),
    ('grid', _Kind.utf8),
    ('power', _Kind.int32),
    ('offAir', _Kind.bool),
  ],
  'location': [('location', _Kind.utf8)],
  'loggedAdif': [('adif', _Kind.utf8)],
  'highlightCallsign': [('callsign', _Kind.utf8), ('background', _Kind.color), ('foreground', _Kind.color), ('highlightLast', _Kind.bool)],
  'switchConfiguration': [('configurationName', _Kind.utf8)],
  'configure': [
    ('mode', _Kind.utf8),
    ('frequencyTolerance', _Kind.uint32),
    ('subMode', _Kind.utf8),
    ('fastMode', _Kind.bool),
    ('trPeriod', _Kind.uint32),
    ('rxDF', _Kind.uint32),
    ('dxCall', _Kind.utf8),
    ('dxGrid', _Kind.utf8),
    ('generateMessages', _Kind.bool),
  ],
};

/// The messages WSJT-X acts on when another program sends them to it.
const wsjtxCommandTypes = {'clear', 'reply', 'close', 'replay', 'haltTx', 'freeText', 'location', 'highlightCallsign', 'switchConfiguration', 'configure'};

enum _Kind { uint8, bool, uint32, int32, uint64, double, utf8, time, color }

/// What a `configure` field left out means to WSJT-X: keep the current
/// value. Its numbers say so with the largest quint32.
const _keep = 0xffffffff;

/// The fields of a message [type] ([readWsjtxHeader]) after its header, as
/// far as [bytes] carries them, or null for a type it does not know.
Map<String, Object?>? readWsjtxFields(String type, Uint8List bytes) {
  final spec = _fields[type];
  if (spec == null) return null;
  final r = QDataStreamReader(bytes);
  final out = <String, Object?>{};
  try {
    r
      ..readUint32() // magic
      ..readUint32() // schema
      ..readUint32() // type
      ..readUtf8(); // id
    for (final (name, kind) in spec) {
      out[name] = switch (kind) {
        _Kind.uint8 => r.readUint8(),
        _Kind.bool => r.readBool(),
        _Kind.uint32 => r.readUint32(),
        _Kind.int32 => r.readInt32(),
        _Kind.uint64 => r.readUint64(),
        // JSON has no NaN or infinity: a sender's has no number to give.
        _Kind.double => switch (r.readDouble()) {
          final value when value.isFinite => value,
          _ => null,
        },
        _Kind.utf8 => r.readUtf8(),
        _Kind.time => r.readQTime(),
        _Kind.color => r.readQColor(),
      };
    }
  } on QDataStreamTruncated {
    // A WSJT-X older than the rest of the fields sent none of them.
  }
  return out;
}

/// A message to WSJT-X: one of [wsjtxCommandTypes], addressed to the
/// program whose `id` it names, with [fields] by the names
/// [readWsjtxFields] gives. A field left out is false, zero or empty; in
/// `configure`, a number or text left out keeps the program's current value,
/// while its true-or-false fields (`fastMode`, `generateMessages`) WSJT-X
/// always applies. Throws [FormatException] for a field the message does
/// not have, or one of the wrong kind.
Uint8List writeWsjtxMessage(String type, String id, Map<String, Object?> fields) {
  if (!wsjtxCommandTypes.contains(type)) throw FormatException('wsjtx sends ${wsjtxCommandTypes.join(', ')}');
  final spec = _fields[type]!;
  for (final name in fields.keys) {
    if (!spec.any((field) => field.$1 == name)) throw FormatException('wsjtx: $type has no $name');
  }
  final w = QDataStreamWriter()
    ..writeUint32(0xadbccbda)
    ..writeUint32(_schema)
    ..writeUint32(wsjtxMessageTypes.indexOf(type))
    ..writeUtf8(id);
  final keep = type == 'configure';
  for (final (name, kind) in spec) {
    final value = fields[name];
    int whole(int max, {int min = 0}) {
      if (value == null) return keep && kind == _Kind.uint32 ? _keep : 0;
      if (value is! num || value != value.roundToDouble() || value < min || value > max) {
        throw FormatException('wsjtx: $name must be a whole number from $min to $max');
      }
      return value.toInt();
    }

    switch (kind) {
      case _Kind.uint8:
        w.writeUint8(whole(0xff));
      case _Kind.bool:
        if (value != null && value is! bool) throw FormatException('wsjtx: $name must be true or false');
        w.writeBool(value == true);
      case _Kind.uint32:
        w.writeUint32(whole(0xffffffff));
      case _Kind.int32:
        w.writeInt32(whole(0x7fffffff, min: -0x80000000));
      case _Kind.uint64:
        // The largest whole number every platform holds exactly; a dial
        // frequency in Hz is far below it.
        w.writeUint64(whole(9007199254740991));
      case _Kind.double:
        if (value != null && value is! num) throw FormatException('wsjtx: $name must be a number');
        w.writeDouble(((value as num?) ?? 0).toDouble());
      case _Kind.utf8:
        if (value != null && value is! String) throw FormatException('wsjtx: $name must be text');
        w.writeUtf8((value as String?) ?? '');
      case _Kind.time:
        w.writeUint32(whole(Duration.millisecondsPerDay - 1));
      case _Kind.color:
        if (value != null && (value is! String || !RegExp(r'^#[0-9a-fA-F]{6}$').hasMatch(value))) {
          throw FormatException('wsjtx: $name must be a colour as #rrggbb, or null for none');
        }
        w.writeQColor(value as String?);
    }
  }
  return w.toBytes();
}
