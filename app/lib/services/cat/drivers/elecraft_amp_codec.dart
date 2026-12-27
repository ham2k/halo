// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The command set of Elecraft's KPA500 and KPA1500 amplifiers, as their
// programmer's references give it: the KPA500's rev A2, the KPA1500's revised
// 5/5/2024 for firmware 03.02 (docs/design/cat.md § Elecraft KPA500 and
// KPA1500). One set on the KPA500's PC serial port and on the KPA1500's USB
// port, its TCP server and its XCVR SERIAL port as host.
//
// Every command and reply is ASCII, a caret, two or three letters, its data,
// and a semicolon: `^OS1;`. A GET is the letters alone (`^OS;`) and is
// answered in the SET's own format; a SET is answered by nothing. A bare `;`
// is echoed. Neither amplifier has flow control, so the session waits for
// each answer before it sends the next GET.

import 'dart:convert';
import 'dart:typed_data';

import '../equipment.dart';

/// [body] as a command: `OS1` → `^OS1;`.
Uint8List elecraftAmpCommand(String body) => Uint8List.fromList(ascii.encode('^$body;'));

/// One reply: [command] the letters, upper case; [data] what follows them,
/// up to the semicolon.
typedef ElecraftAmpReply = ({String command, String data});

/// The letters of each command the session reads, longest first, so `RVM` is
/// not taken for `RV` with an `M` of data.
const _commands = ['RVM', 'OS', 'BN', 'AN', 'AI', 'WS', 'TM', 'VI', 'FL', 'FT', 'ON'];

/// Cuts the amplifier's stream into replies at each semicolon. What is not a
/// reply — the echo of a bare `;`, the boot block's lower-case `^kpa1500;`,
/// a line break between the parts of a multi-line answer — is dropped, as is
/// one this session never asks for.
class ElecraftAmpFramer {
  final _buffer = StringBuffer();

  /// Past this much without a semicolon, what arrived is not this protocol.
  static const _limit = 1024;

  List<ElecraftAmpReply> add(Uint8List chunk) {
    final replies = <ElecraftAmpReply>[];
    for (final byte in chunk) {
      if (byte != 0x3B) {
        if (byte >= 0x20 && byte < 0x7F) _buffer.writeCharCode(byte);
        if (_buffer.length > _limit) _buffer.clear();
        continue;
      }
      final text = _buffer.toString();
      _buffer.clear();
      final at = text.lastIndexOf('^');
      if (at < 0) continue;
      final reply = text.substring(at + 1);
      for (final command in _commands) {
        if (reply.startsWith(command)) {
          replies.add((command: command, data: reply.substring(command.length)));
          break;
        }
      }
    }
    return replies;
  }

  void reset() => _buffer.clear();
}

/// The band numbers of `^BN`, the K-line's: 00 is 160 m, 10 is 6 m.
const elecraftAmpBands = ['160m', '80m', '60m', '40m', '30m', '20m', '17m', '15m', '12m', '10m', '6m'];

/// `^WSppp sss;` (KPA500) or `^WSwwww sss;` (KPA1500): forward watts and the
/// SWR in tenths, `000` while receiving. Null for anything else.
({int watts, double swr})? parseElecraftAmpPowerSwr(String data) {
  final parts = data.trim().split(RegExp(r'\s+'));
  if (parts.length != 2) return null;
  final watts = int.tryParse(parts[0]);
  final tenths = int.tryParse(parts[1]);
  if (watts == null || tenths == null) return null;
  return (watts: watts, swr: tenths / 10);
}

/// `^VIvvv iii;`: the PA supply in tenths of a volt, and its current — in
/// tenths of an amp on a KPA500, in whole amps on a KPA1500 ([ampsInTenths]).
({double volts, double amps})? parseElecraftAmpVoltsAmps(String data, {required bool ampsInTenths}) {
  final parts = data.trim().split(RegExp(r'\s+'));
  if (parts.length != 2) return null;
  final volts = int.tryParse(parts[0]);
  final amps = int.tryParse(parts[1]);
  if (volts == null || amps == null) return null;
  return (volts: volts / 10, amps: ampsInTenths ? amps / 10 : amps.toDouble());
}

/// `^FLhh;`: what tripped, as the alarm the app names; null for `00`, none.
///
/// The KPA1500's codes are its reference's table, in hex. The KPA500's are
/// two digits the reference lists none of, so any but `00` is [AmplifierAlarm.other].
AmplifierAlarm? elecraftAmpAlarm(String data, {required bool kpa1500}) {
  final code = data.trim().toUpperCase();
  if (code.isEmpty || int.tryParse(code, radix: 16) == 0) return null;
  if (!kpa1500) return AmplifierAlarm.other;
  return switch (code) {
    // Reflected power, an SWR past about 18:1, and a tune that found no match.
    '90' || '91' || '92' => AmplifierAlarm.swr,
    '40' => AmplifierAlarm.overheating,
    // Input power too high, and forward power too high for the amplifier or for the tuner's setting.
    '60' || 'C0' || 'C1' => AmplifierAlarm.overdrive,
    // PA current, gain out of range, a supply out of range, dissipation.
    '20' || '61' || 'F0' || 'B0' || '80' || '81' || '82' || '83' || '84' || '85' => AmplifierAlarm.protection,
    _ => AmplifierAlarm.other,
  };
}
