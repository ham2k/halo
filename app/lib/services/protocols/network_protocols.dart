// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The network protocols the app speaks for extensions (`host.protocols`,
// docs/extensions/host.md#protocols). Each turns one program's datagrams
// into messages and messages back into datagrams, so an extension never
// handles bytes and never puts on the wire anything the protocol does not
// say. Adding a protocol is adding one here, with its row in the manifest
// rules (extensions/tools/h2kext.mjs `PROTOCOLS`) and its messages in the
// SDK's types.

import 'dart:convert';
import 'dart:typed_data';

import 'package:halo_core/halo_core.dart';

import '../cat/drivers/pstrotator_codec.dart';
import 'hdxip_protocol.dart';

/// One protocol: the directions an extension may be granted, and how its
/// datagrams read and are written.
abstract class NetworkProtocol {
  const NetworkProtocol();

  /// The program whose protocol this is, as the operator knows it: what the
  /// install screen names.
  String get program;

  /// `listen`, and `transmit` for a protocol the app can write.
  Set<String> get directions;

  /// The message one datagram carries, or null for one that is not this
  /// protocol's.
  Map<String, Object?>? decode(Uint8List data);

  /// The datagram for [message]. Throws [FormatException] saying what is
  /// wrong with it.
  Uint8List encode(Map<String, Object?> message);

  /// Whether [message] makes the program it is sent to tune, transmit, turn
  /// or change how it is set up, which nothing sent for someone who may only
  /// look does (docs/design/kiosk.md § What a viewer cannot move). A stop, a
  /// question and news of a contact do not.
  bool commands(Map<Object?, Object?> message) => false;
}

/// Every protocol, by the name a manifest and `host.protocols` use.
const networkProtocols = <String, NetworkProtocol>{
  'n1mm': N1mmProtocol(),
  'wsjtx': WsjtxProtocol(),
  'pstrotator': PstRotatorProtocol(),
  'hdxip': HdxipProtocol(),
};

/// N1MM Logger+'s XML messages, and only N1MM's: what it broadcasts, and
/// the commands it takes. A contact message arrives with its fields as N1MM
/// sent them and as a `qso`; every other with its fields typed
/// (n1mm_messages.dart). The app writes all of them but the score report.
class N1mmProtocol extends NetworkProtocol {
  const N1mmProtocol();

  @override
  String get program => 'N1MM Logger+';

  @override
  Set<String> get directions => const {'listen', 'transmit'};

  @override
  Map<String, Object?>? decode(Uint8List data) {
    final message = readN1mmMessage(utf8.decode(data, allowMalformed: true));
    return message == null ? null : readN1mmTyped(message);
  }

  @override
  Uint8List encode(Map<String, Object?> message) {
    final type = message['type'];
    if (type is String && n1mmFieldMessageTypes.contains(type)) {
      return utf8.encode(writeN1mmFields(type, {...message}..remove('type')));
    }
    if (type is! String || !n1mmContactMessageTypes.contains(type)) {
      throw FormatException('n1mm transmits ${[...n1mmContactMessageTypes, ...n1mmFieldMessageTypes].join(', ')}');
    }
    // A contact is written from its QSO and fields alone: anything else is
    // not part of the message, and dropping it would send less than meant.
    for (final key in message.keys) {
      if (key != 'type' && key != 'qso' && key != 'fields') throw FormatException('n1mm: a $type has no $key, only qso and fields');
    }
    final qso = message['qso'];
    if (qso != null && qso is! Map) throw const FormatException('n1mm: qso must be an object');
    // The QSON the fields are derived from, by the kinds it reads them as.
    for (final MapEntry(:key, :value) in ((qso as Map?) ?? const {}).entries) {
      final kind = switch (key) {
        'our' || 'their' when value != null && value is! Map => 'an object',
        'startAtMillis' || 'freq' when value != null && value is! num => 'a number',
        'band' || 'uuid' || 'mode' || 'notes' when value != null && value is! String => 'text',
        _ => null,
      };
      if (kind != null) throw FormatException('n1mm: qso.$key must be $kind');
    }
    final fields = message['fields'];
    if (fields != null && fields is! Map) throw const FormatException('n1mm: fields must be an object');
    final overrides = <String, String>{
      for (final MapEntry(:key, :value) in ((fields as Map?) ?? const {}).entries)
        '$key': switch (value) {
          String() => value,
          num() || bool() => '$value',
          _ => throw FormatException('n1mm: field $key must be text, a number or true/false'),
        },
    };
    final contact = n1mmFieldsForQso(type, (qso ?? const {}).cast<String, dynamic>(), overrides: overrides);
    return utf8.encode(encodeN1mmMessage(type, contact));
  }

  @override
  bool commands(Map<Object?, Object?> message) => message['type'] == 'radio_setfrequency';
}

/// WSJT-X's binary protocol. Every message arrives with its type, the
/// sending program's `id`, and its fields by NetworkMessage.hpp's names; QSO
/// Logged as a `qso`, and a type a later WSJT-X added as `unknown` with its
/// `code`. The app writes the commands WSJT-X takes from another program,
/// to the `id` that names it.
class WsjtxProtocol extends NetworkProtocol {
  const WsjtxProtocol();

  @override
  String get program => 'WSJT-X';

  @override
  Set<String> get directions => const {'listen', 'transmit'};

  @override
  Map<String, Object?>? decode(Uint8List data) {
    final header = readWsjtxHeader(data);
    if (header == null) return null;
    if (header.type >= wsjtxMessageTypes.length) return {'type': 'unknown', 'id': header.clientId, 'code': header.type};
    final type = wsjtxMessageTypes[header.type];
    if (type == 'qsoLogged') return {'type': type, 'id': header.clientId, 'qso': ?parseWsjtxQsoLogged(data)?.qso};
    return {...?readWsjtxFields(type, data), 'type': type, 'id': header.clientId};
  }

  @override
  Uint8List encode(Map<String, Object?> message) {
    final type = message['type'];
    final id = message['id'];
    if (type is! String || !wsjtxCommandTypes.contains(type)) throw FormatException('wsjtx transmits ${wsjtxCommandTypes.join(', ')}');
    if (id is! String || id.isEmpty) throw const FormatException('wsjtx: id names the WSJT-X a command is for');
    return writeWsjtxMessage(
      type,
      id,
      {...message}
        ..remove('type')
        ..remove('id'),
    );
  }

  @override
  bool commands(Map<Object?, Object?> message) => !const {'haltTx', 'replay', 'highlightCallsign'}.contains(message['type']);
}

/// PstRotator's UDP Control: `command` (where to turn, whether to stop,
/// which axes to report) both ways, and `position`, one axis per answer.
class PstRotatorProtocol extends NetworkProtocol {
  const PstRotatorProtocol();

  @override
  String get program => 'PstRotator';

  @override
  Set<String> get directions => const {'listen', 'transmit'};

  @override
  Map<String, Object?>? decode(Uint8List data) {
    final text = utf8.decode(data, allowMalformed: true);
    final command = parsePstCommand(text);
    if (command != null) {
      return {
        'type': 'command',
        'azimuth': ?command.azimuth,
        'elevation': ?command.elevation,
        if (command.stop) 'stop': true,
        if (command.askAzimuth || command.askElevation) 'query': [if (command.askAzimuth) 'azimuth', if (command.askElevation) 'elevation'],
      };
    }
    final reading = parsePstReading(text);
    if (reading == null) return null;
    return {'type': 'position', reading.elevation ? 'elevation' : 'azimuth': reading.degrees};
  }

  @override
  Uint8List encode(Map<String, Object?> message) {
    int? degrees(String key) {
      final value = message[key];
      if (value == null) return null;
      if (value is! num || !value.isFinite) throw FormatException('pstrotator: $key must be a number of degrees');
      return value.round();
    }

    switch (message['type']) {
      case 'command':
        final query = message['query'] ?? const [];
        if (query is! List || query.any((axis) => axis != 'azimuth' && axis != 'elevation')) {
          throw const FormatException('pstrotator: query lists "azimuth" and "elevation"');
        }
        final command = (
          azimuth: degrees('azimuth'),
          elevation: degrees('elevation'),
          stop: message['stop'] == true,
          askAzimuth: query.contains('azimuth'),
          askElevation: query.contains('elevation'),
        );
        if (command.azimuth == null && command.elevation == null && !command.stop && !command.askAzimuth && !command.askElevation) {
          throw const FormatException('pstrotator: a command turns, stops or asks');
        }
        return utf8.encode(pstCommand(command));
      case 'position':
        final azimuth = degrees('azimuth');
        final elevation = degrees('elevation');
        if ((azimuth == null) == (elevation == null)) throw const FormatException('pstrotator: a position gives azimuth or elevation');
        return utf8.encode(pstReading((elevation: elevation != null, degrees: (azimuth ?? elevation)!)));
      default:
        throw const FormatException('pstrotator transmits command and position');
    }
  }

  @override
  bool commands(Map<Object?, Object?> message) => message['type'] == 'command' && (message['azimuth'] != null || message['elevation'] != null);
}
