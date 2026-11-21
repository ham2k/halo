// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Parses WSJT-X's own UDP protocol (magic 0xadbccbda, Qt QDataStream
// big-endian binary framing) — specifically the "QSO Logged" message (type
// 5), sent once when the operator accepts the Log QSO dialog. The capture
// ignores every other message type (Heartbeat, Status, Decode, ...), the same
// way `n1mm_contact_info.dart` ignores every N1MM datagram but
// `<contactinfo>`; [readWsjtxHeader] names any message's type and client, for
// extensions that listen to the protocol themselves (`host.protocols`).
//
// Field order confirmed against NetworkMessage.hpp's header comment
// (WSJT-X's own protocol spec) — see "Listen for other apps"
// (HALO-306). This is a DIFFERENT protocol from N1MM's XML broadcast, not a
// variant of it: multicast rather than plain broadcast, and binary rather
// than XML.

import 'dart:typed_data';

import '../ham/radio.dart';
import 'qdatastream.dart';

const _magicNumber = 0xadbccbda;
const _qsoLoggedMessageType = 5;

/// WSJT-X's message types by number, named as NetworkMessage.hpp names them,
/// first letter lowercased.
const wsjtxMessageTypes = [
  'heartbeat',
  'status',
  'decode',
  'clear',
  'reply',
  'qsoLogged',
  'close',
  'replay',
  'haltTx',
  'freeText',
  'wsprDecode',
  'location',
  'loggedAdif',
  'highlightCallsign',
  'switchConfiguration',
  'configure',
];

/// The common header every WSJT-X message opens with: its type (an index
/// into [wsjtxMessageTypes], or past it for a type a later WSJT-X added) and
/// the sending client's `Id`. Null for bytes that are not a WSJT-X message.
({int type, String clientId})? readWsjtxHeader(Uint8List bytes) {
  final r = QDataStreamReader(bytes);
  try {
    if (r.readUint32() != _magicNumber) return null;
    r.readUint32(); // schema version
    final type = r.readUint32();
    return (type: type, clientId: r.readUtf8());
  } on QDataStreamTruncated {
    return null;
  }
}

/// A WSJT-X "QSO Logged" message, decoded into QSON.
class WsjtxQsoLogged {
  /// QSON: same shape `Qso.data` uses.
  final Map<String, dynamic> qso;

  /// The `Id` field WSJT-X's common message header carries — its CLIENT
  /// instance name (`"WSJT-X"` by default, or `--rig-name`), byte-identical
  /// across every message type that instance sends: Heartbeat, Status,
  /// Decode, and every QSO Logged alike. NOT a per-QSO identifier, despite
  /// the field's own name — see [wsjtxDedupeKey], which does not use this
  /// alone for exactly that reason.
  final String clientId;

  const WsjtxQsoLogged({required this.qso, required this.clientId});
}

/// Parses [bytes] as a WSJT-X UDP datagram. Returns null for anything that
/// isn't a "QSO Logged" message: wrong magic number, a Heartbeat/Status/
/// Decode/... message, or a truncated/malformed read — nothing capturable
/// either way.
WsjtxQsoLogged? parseWsjtxQsoLogged(Uint8List bytes) {
  final r = QDataStreamReader(bytes);
  try {
    if (r.readUint32() != _magicNumber) return null;
    r.readUint32(); // schema version — nothing here depends on it
    if (r.readUint32() != _qsoLoggedMessageType) return null;

    final clientId = r.readUtf8();
    final dateTimeOff = r.readQDateTime();
    final dxCall = r.readUtf8();
    final dxGrid = r.readUtf8();
    final txFrequencyHz = r.readUint64();
    final mode = r.readUtf8();
    final reportSent = r.readUtf8();
    final reportReceived = r.readUtf8();
    final txPower = r.readUtf8();
    final comments = r.readUtf8();
    final name = r.readUtf8();
    final dateTimeOn = r.readQDateTime();
    final operatorCall = r.readUtf8();
    final myCall = r.readUtf8();
    final myGrid = r.readUtf8();
    final exchangeSent = r.readUtf8();
    final exchangeReceived = r.readUtf8();

    if (dxCall.isEmpty || dateTimeOn == null) return null;

    final our = <String, dynamic>{if (myCall.isNotEmpty) 'call': myCall};
    // Only a call DIFFERENT from the station's says something the station
    // call did not — and case-insensitively, since neither value is
    // normalized on its way off the wire.
    _put(our, 'operatorCall', operatorCall.toUpperCase() != myCall.toUpperCase() ? operatorCall : null);
    _put(our, 'grid', myGrid);
    _put(our, 'sent', reportSent);

    final their = <String, dynamic>{'call': dxCall};
    _put(their, 'grid', dxGrid);
    _put(their, 'sent', reportReceived);
    _put(their, 'name', name);

    final qso = <String, dynamic>{'our': our, 'their': their, 'startAtMillis': dateTimeOn};
    if (dateTimeOff != null && dateTimeOff != dateTimeOn) qso['endAtMillis'] = dateTimeOff;
    if (mode.isNotEmpty) qso['mode'] = mode;

    if (txFrequencyHz > 0) {
      final freqKHz = txFrequencyHz / 1000;
      qso['freq'] = freqKHz;
      final band = bandForFrequency(freqKHz);
      if (band != null) qso['band'] = band;
    }

    final power = num.tryParse(txPower);
    // "NaN" and "Infinity" parse, and are no power QSON can carry.
    if (power != null && power.isFinite) qso['power'] = power;

    final notes = _notesFor(comments: comments, exchangeSent: exchangeSent, exchangeReceived: exchangeReceived);
    if (notes != null) qso['notes'] = notes;

    return WsjtxQsoLogged(qso: qso, clientId: clientId);
  } on QDataStreamTruncated {
    return null;
  }
}

/// The dedupe key for a capture: same client, same station worked on the
/// same band/mode at the same second is the same QSO. [WsjtxQsoLogged.clientId]
/// alone can't serve this — it's the same value for every message a WSJT-X
/// instance sends — so it's one ingredient among the QSO's own identifying
/// fields, the same role N1MM's `<mycall>` plays in `n1mmDedupeKey`.
String wsjtxDedupeKey(WsjtxQsoLogged info) {
  final their = info.qso['their'] as Map<String, dynamic>;
  return [info.clientId, their['call'], info.qso['band'], info.qso['mode'], info.qso['startAtMillis']].join('|');
}

/// Free-text comment plus the contest exchange, same reasoning as
/// `n1mm_contact_info.dart`'s `_notesFor`: QSON has no structured field for
/// a contest exchange, so it's preserved as text.
String? _notesFor({required String comments, required String exchangeSent, required String exchangeReceived}) {
  final parts = <String>[];
  if (comments.isNotEmpty) parts.add(comments);
  final exchangeParts = <String>[if (exchangeSent.isNotEmpty) 'Sent: $exchangeSent', if (exchangeReceived.isNotEmpty) 'Rcvd: $exchangeReceived'];
  if (exchangeParts.isNotEmpty) parts.add('WSJT-X exchange — ${exchangeParts.join(', ')}');
  return parts.isEmpty ? null : parts.join('\n');
}

void _put(Map<String, dynamic> dest, String key, String? value) {
  if (value != null && value.isNotEmpty) dest[key] = value;
}
