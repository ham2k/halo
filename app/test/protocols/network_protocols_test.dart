// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The messages `host.protocols` hands extensions and takes from them. What
// an extension transmits is written by the app, so a message the protocol
// cannot say must be refused rather than sent half-formed; what it hears
// must be what the program said, read back through the same codec.

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/protocols/network_protocols.dart';

Uint8List _text(String text) => Uint8List.fromList(utf8.encode(text));
String _sent(NetworkProtocol protocol, Map<String, Object?> message) => utf8.decode(protocol.encode(message));

void main() {
  final pst = networkProtocols['pstrotator']!;
  final n1mm = networkProtocols['n1mm']!;
  final wsjtx = networkProtocols['wsjtx']!;

  group('pstrotator', () {
    test('a command heard reads as where to turn, whether to stop and what to report', () {
      expect(pst.decode(_text('<PST><AZIMUTH>85</AZIMUTH><ELEVATION>23</ELEVATION></PST>')), {'type': 'command', 'azimuth': 85, 'elevation': 23});
      expect(pst.decode(_text('<PST><STOP>1</STOP></PST>')), {'type': 'command', 'stop': true});
      expect(pst.decode(_text('<PST>AZ?EL?</PST>')), {
        'type': 'command',
        'query': ['azimuth', 'elevation'],
      });
    });

    test('an answer heard reads as one axis', () {
      expect(pst.decode(_text('AZ:270.4\r')), {'type': 'position', 'azimuth': 270});
      expect(pst.decode(_text('EL:12.0\r')), {'type': 'position', 'elevation': 12});
      expect(pst.decode(_text('OK:ACQ')), isNull);
    });

    test('what is sent reads back as what was meant', () {
      for (final message in [
        {'type': 'command', 'azimuth': 85, 'elevation': 23},
        {'type': 'command', 'stop': true},
        {
          'type': 'command',
          'query': ['azimuth'],
        },
        {'type': 'position', 'elevation': 12},
      ]) {
        expect(pst.decode(pst.encode(message)), message);
      }
      expect(_sent(pst, {'type': 'position', 'azimuth': 85}), 'AZ:85.0\r');
    });

    // An azimuth past either end is a heading on no rotator, as the driver
    // holds it.
    test('a turn is held to 0–360', () {
      expect(_sent(pst, {'type': 'command', 'azimuth': 400}), '<PST><AZIMUTH>360</AZIMUTH></PST>');
    });

    test('a message that says nothing, or says it wrong, is refused', () {
      expect(() => pst.encode({'type': 'command'}), throwsFormatException);
      expect(() => pst.encode({'type': 'command', 'azimuth': 'north'}), throwsFormatException);
      expect(
        () => pst.encode({
          'type': 'command',
          'query': ['range'],
        }),
        throwsFormatException,
      );
      expect(() => pst.encode({'type': 'position', 'azimuth': 1, 'elevation': 2}), throwsFormatException);
      expect(() => pst.encode({'type': 'reset'}), throwsFormatException);
    });
  });

  group('n1mm', () {
    // The codec itself is halo_core's n1mm_messages_test.dart; these are the
    // protocol's ends of it.
    test('N1MM\'s messages are heard, typed, a contact also as a QSO, and nothing else is', () {
      expect(n1mm.decode(_text('<?xml version="1.0"?><RadioInfo><Freq>1420000</Freq></RadioInfo>')), {'type': 'RadioInfo', 'freq': 14200.0});
      final replace = n1mm.decode(_text('<contactreplace><call>W1AW</call><timestamp>2026-11-20 14:07:00</timestamp><ID>7</ID></contactreplace>'))!;
      expect(((replace['qso'] as Map)['their'] as Map)['call'], 'W1AW');
      expect(n1mm.decode(_text('<thermostat><setpoint>21</setpoint></thermostat>')), isNull);
    });

    test('N1MM\'s broadcasts and the commands it takes are sent from fields', () {
      expect(
        _sent(n1mm, {'type': 'RadioInfo', 'radioNr': 1, 'freq': 14025.4, 'isRunning': true}),
        allOf(contains('<RadioInfo>'), contains('<Freq>1402540</Freq>'), contains('<IsRunning>True</IsRunning>')),
      );
      expect(_sent(n1mm, {'type': 'radio_setfrequency', 'radioNr': 1, 'frequency': 14053.284}), contains('<frequency>14053.284</frequency>'));
      expect(() => n1mm.encode({'type': 'dynamicresults'}), throwsA(isA<FormatException>().having((e) => e.message, 'message', contains('lookupinfo'))));
    });

    test('the contact messages are sent from a QSO, with text, number or true/false fields', () {
      expect(
        _sent(n1mm, {
          'type': 'contactdelete',
          'fields': {'call': 'W1AW', 'contestnr': 73},
        }),
        contains('<contestnr>73</contestnr>'),
      );
      expect(() => n1mm.encode({'type': 'radioinfo'}), throwsFormatException, reason: 'spelled as N1MM spells it');
      expect(
        () => n1mm.encode({
          'type': 'contactinfo',
          'fields': {
            'call': ['W1AW'],
          },
        }),
        throwsFormatException,
      );
    });

    // Shaped like the typed messages, a lookup would go out to every N1MM
    // listener with no call in it.
    test('a contact message with anything beside its qso and fields is refused, naming it', () {
      expect(
        () => n1mm.encode({'type': 'lookupinfo', 'call': 'W1AW'}),
        throwsA(isA<FormatException>().having((e) => e.message, 'message', 'n1mm: a lookupinfo has no call, only qso and fields')),
      );
    });

    // Not a cast failure: the extension is told which field is wrong.
    test('a qso whose fields are not QSON is refused, naming the field', () {
      expect(
        () => n1mm.encode({
          'type': 'contactinfo',
          'qso': {'freq': '14074'},
        }),
        throwsA(isA<FormatException>().having((e) => e.message, 'message', 'n1mm: qso.freq must be a number')),
      );
      expect(
        () => n1mm.encode({
          'type': 'contactinfo',
          'qso': {'their': 'W1AW'},
        }),
        throwsA(isA<FormatException>().having((e) => e.message, 'message', 'n1mm: qso.their must be an object')),
      );
    });
  });

  group('wsjtx', () {
    test('a type a later WSJT-X added is heard as unknown, with its number', () {
      final bytes = BytesBuilder()
        ..add([0xad, 0xbc, 0xcb, 0xda])
        ..add([0, 0, 0, 3])
        ..add([0, 0, 0, 99])
        ..add([0, 0, 0, 6])
        ..add(utf8.encode('WSJT-X'));
      expect(wsjtx.decode(bytes.toBytes()), {'type': 'unknown', 'id': 'WSJT-X', 'code': 99});
    });

    test('a decode WSJT-X sends arrives with its fields', () {
      final message = wsjtx.decode(
        (_WsjtxBytes(2)
              ..boolean(true)
              ..uint32(51300000)
              ..int32(-12)
              ..float64(0.2)
              ..uint32(1234)
              ..text('~')
              ..text('CQ W1AW FN31')
              ..boolean(false)
              ..boolean(false))
            .bytes,
      );
      expect(message, {
        'type': 'decode',
        'id': 'WSJT-X',
        'new': true,
        'time': 51300000,
        'snr': -12,
        'deltaTime': 0.2,
        'deltaFrequency': 1234,
        'mode': '~',
        'message': 'CQ W1AW FN31',
        'lowConfidence': false,
        'offAir': false,
      });
    });

    // JSON has no NaN: one passed on would fail the message's delivery to
    // the sandbox, once per datagram, and the extension would hear nothing.
    test('a number the sender left as NaN arrives as none', () {
      final message = wsjtx.decode(
        (_WsjtxBytes(2)
              ..boolean(true)
              ..uint32(51300000)
              ..int32(-12)
              ..float64(double.nan)
              ..uint32(1234)
              ..text('~')
              ..text('CQ W1AW FN31')
              ..boolean(false)
              ..boolean(false))
            .bytes,
      )!;
      expect(message.containsKey('deltaTime'), isTrue);
      expect(message['deltaTime'], isNull);
      expect(() => jsonEncode(message), returnsNormally);
    });

    // A WSJT-X older than a field sends a shorter message, not a different one.
    test('a status from a WSJT-X older than its last fields arrives with those it sent', () {
      final message = wsjtx.decode(
        (_WsjtxBytes(1)
              ..uint64(14074000)
              ..text('FT8')
              ..text('W1AW')
              ..text('-10')
              ..text('FT8')
              ..boolean(true)
              ..boolean(false)
              ..boolean(true))
            .bytes,
      )!;
      expect(message['dialFrequency'], 14074000);
      expect(message['decoding'], true);
      expect(message.containsKey('rxDF'), isFalse);
    });

    // A reply answers a decode as a double-click on it would, so it carries
    // the decode's own fields back.
    test('a command written reads back as the same fields', () {
      for (final command in <Map<String, Object?>>[
        {
          'type': 'reply',
          'id': 'WSJT-X',
          'time': 51300000,
          'snr': -12,
          'deltaTime': 0.2,
          'deltaFrequency': 1234,
          'mode': '~',
          'message': 'CQ W1AW FN31',
          'lowConfidence': false,
          'modifiers': 0,
        },
        {'type': 'freeText', 'id': 'WSJT-X', 'text': 'TNX 73', 'send': true},
        {'type': 'haltTx', 'id': 'WSJT-X', 'autoTxOnly': true},
        {'type': 'highlightCallsign', 'id': 'WSJT-X', 'callsign': 'W1AW', 'background': '#ff8000', 'foreground': null, 'highlightLast': true},
      ]) {
        expect(wsjtx.decode(wsjtx.encode(command)), command);
      }
    });

    test('a configure leaves alone what it does not name', () {
      final read = wsjtx.decode(wsjtx.encode({'type': 'configure', 'id': 'WSJT-X', 'dxCall': 'W1AW'}))!;
      expect(read['dxCall'], 'W1AW');
      expect(read['trPeriod'], 0xffffffff, reason: "WSJT-X's own 'no change'");
      expect(read['rxDF'], 0xffffffff);
    });

    test('a command for no WSJT-X, one WSJT-X does not take, or a field of the wrong kind is refused', () {
      expect(() => wsjtx.encode({'type': 'haltTx'}), throwsFormatException);
      expect(() => wsjtx.encode({'type': 'heartbeat', 'id': 'WSJT-X'}), throwsFormatException);
      expect(() => wsjtx.encode({'type': 'freeText', 'id': 'WSJT-X', 'send': 'yes'}), throwsFormatException);
      expect(() => wsjtx.encode({'type': 'highlightCallsign', 'id': 'WSJT-X', 'callsign': 'W1AW', 'background': 'orange'}), throwsFormatException);
      expect(() => wsjtx.encode({'type': 'reply', 'id': 'WSJT-X', 'snr': 1.5}), throwsFormatException);
    });

    // A reply spread from the whole decode carries `new` and `offAir`, which
    // a reply does not have: dropped quietly, a misspelled field would send
    // WSJT-X a command that does not say what the extension meant.
    test('a field the command does not have is refused, naming it', () {
      expect(
        () => wsjtx.encode({'type': 'freeText', 'id': 'WSJT-X', 'txt': 'TNX 73'}),
        throwsA(isA<FormatException>().having((e) => e.message, 'message', 'wsjtx: freeText has no txt')),
      );
      expect(() => wsjtx.encode({'type': 'reply', 'id': 'WSJT-X', 'message': 'CQ W1AW FN31', 'new': true}), throwsFormatException);
    });
  });
}

/// A WSJT-X message of [type] from the program `WSJT-X`, built a field at a
/// time as Qt writes them.
class _WsjtxBytes {
  final _out = BytesBuilder();

  _WsjtxBytes(int type) {
    uint32(0xadbccbda);
    uint32(3);
    uint32(type);
    text('WSJT-X');
  }

  void _add(int bytes, void Function(ByteData data) write) {
    final data = ByteData(bytes);
    write(data);
    _out.add(data.buffer.asUint8List());
  }

  void boolean(bool value) => _out.add([value ? 1 : 0]);
  void uint32(int value) => _add(4, (d) => d.setUint32(0, value));
  void int32(int value) => _add(4, (d) => d.setInt32(0, value));
  void uint64(int value) => _add(8, (d) => d.setUint64(0, value));
  void float64(double value) => _add(8, (d) => d.setFloat64(0, value));
  void text(String value) {
    final encoded = utf8.encode(value);
    uint32(encoded.length);
    _out.add(encoded);
  }

  Uint8List get bytes => _out.toBytes();
}
