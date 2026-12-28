// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The control port of SPE's Expert 1.3K-FA, 1.5K-FA and 2K-FA amplifiers,
// as SPE's Application Programmer's Guide rev 1.1 gives it
// (docs/design/cat.md § SPE Expert). One protocol on the USB port and the
// RS-232 one alike: 8-N-1, up to 115200 baud.
//
// A frame is three sync bytes, a count, that many bytes, and a checksum:
// `55 55 55` from the computer, `AA AA AA` from the amplifier. Every command
// is one byte, a front-panel key or the status request, and the amplifier
// answers a key by echoing it and the request with its status: 67 characters
// of comma-separated fields, a two-byte checksum, CR LF.

import 'dart:convert';
import 'dart:math' show max;
import 'dart:typed_data';

import '../driver.dart' show AmplifierKey;
import '../equipment.dart';

const _hostSync = 0x55;
const _ampSync = 0xAA;

/// The count byte of a status reply: its 67 characters.
const speStatusLength = 0x43;

const speStatusRequestCode = 0x90;
const speSwitchOffCode = 0x0A;

/// Each key's code, from the guide's command set.
const speKeyCodes = {
  AmplifierKey.input: 0x01,
  AmplifierKey.bandDown: 0x02,
  AmplifierKey.bandUp: 0x03,
  AmplifierKey.antenna: 0x04,
  AmplifierKey.tune: 0x09,
  AmplifierKey.level: 0x0B,
  AmplifierKey.operate: 0x0D,
};

/// One command, framed. The checksum of a single byte is the byte.
Uint8List speCommand(int code) => Uint8List.fromList([_hostSync, _hostSync, _hostSync, 1, code, code]);

/// A frame from the amplifier: its status, or the echo of a key it took.
sealed class SpeFrame {
  const SpeFrame();
}

class SpeStatusFrame extends SpeFrame {
  /// The 67 characters, as sent.
  final String text;
  const SpeStatusFrame(this.text);
}

class SpeAckFrame extends SpeFrame {
  final int code;
  const SpeAckFrame(this.code);
}

/// Cuts the amplifier's byte stream into frames.
///
/// Counted, never split on line endings: the status's checksum comes before
/// its CR LF, and its high byte is the sum of 67 characters over 256 — about
/// 13, which is CR itself. A frame that fails its checksum is dropped and the
/// stream searched again from the byte after its sync, which is where a
/// frame torn by a chunk that never arrived picks up again. A frame of any
/// other count — the display frames of SPE's own remote program, which no
/// command here asks for — is skipped the same way.
class SpeFramer {
  final _buffer = <int>[];

  /// Past this much without a frame, what arrived is not this protocol.
  static const _limit = 4096;

  List<SpeFrame> add(Uint8List chunk) {
    _buffer.addAll(chunk);
    final frames = <SpeFrame>[];
    var at = 0;
    while (true) {
      final sync = _syncFrom(at);
      if (sync < 0) {
        // Up to two sync bytes may be the head of a frame still arriving —
        // never ones a frame already taken ended with: a checksum can be AA.
        at = max(at, _buffer.length - _trailingSyncBytes());
        break;
      }
      if (sync + 4 > _buffer.length) {
        at = sync;
        break;
      }
      final count = _buffer[sync + 3];
      if (count == speStatusLength) {
        final end = sync + 4 + speStatusLength + 2;
        if (end > _buffer.length) {
          at = sync;
          break;
        }
        final data = _buffer.sublist(sync + 4, sync + 4 + speStatusLength);
        // Only the low byte is checked: the guide's own example proves it,
        // and nothing has shown the high one on the wire.
        if (data.fold<int>(0, (sum, b) => sum + b) % 256 == _buffer[sync + 4 + speStatusLength]) {
          frames.add(SpeStatusFrame(latin1.decode(data)));
          at = end;
        } else {
          rejected++;
          at = sync + 1;
        }
      } else if (count == 1) {
        if (sync + 6 > _buffer.length) {
          at = sync;
          break;
        }
        final code = _buffer[sync + 4];
        if (_buffer[sync + 5] == code) {
          frames.add(SpeAckFrame(code));
          at = sync + 6;
        } else {
          rejected++;
          at = sync + 1;
        }
      } else {
        at = sync + 1;
      }
    }
    _buffer.removeRange(0, at.clamp(0, _buffer.length));
    if (_buffer.length > _limit) _buffer.clear();
    return frames;
  }

  /// Frames dropped for a checksum that did not match, since the caller last
  /// took the count: an amplifier whose every frame fails reads as silent,
  /// and this is the one trace that it is talking.
  int rejected = 0;

  void reset() {
    _buffer.clear();
    rejected = 0;
  }

  int _syncFrom(int from) {
    for (var i = from; i + 2 < _buffer.length; i++) {
      if (_buffer[i] == _ampSync && _buffer[i + 1] == _ampSync && _buffer[i + 2] == _ampSync) return i;
    }
    return -1;
  }

  int _trailingSyncBytes() {
    var n = 0;
    while (n < 2 && n < _buffer.length && _buffer[_buffer.length - 1 - n] == _ampSync) {
      n++;
    }
    return n;
  }
}

/// The band codes, `00` for 160 m up to `11` for 4 m; a 2K-FA stops at 6 m.
const _speBands = ['160m', '80m', '60m', '40m', '30m', '20m', '17m', '15m', '12m', '10m', '6m', '4m'];

/// The bands [model] covers.
Iterable<String> speBandsOf(String model) => model == _speTwoHeatsinkModel ? _speBands.where((band) => band != '4m') : _speBands;

const _speWarnings = {
  'M': AmplifierWarning.amplifierAlarm,
  'A': AmplifierWarning.noAntenna,
  'S': AmplifierWarning.antennaSwr,
  'B': AmplifierWarning.noBand,
  'P': AmplifierWarning.powerLimit,
  'O': AmplifierWarning.overheating,
  'Y': AmplifierWarning.tunerUnavailable,
  'W': AmplifierWarning.tuningWithoutPower,
  'K': AmplifierWarning.tunerBypassed,
  'R': AmplifierWarning.heldByRemote,
  'T': AmplifierWarning.combinerOverheating,
  'C': AmplifierWarning.combinerFault,
};

const _speAlarms = {
  'S': AmplifierAlarm.swr,
  'A': AmplifierAlarm.protection,
  'D': AmplifierAlarm.overdrive,
  'H': AmplifierAlarm.overheating,
  'C': AmplifierAlarm.combinerFault,
};

/// The model whose report carries a second heatsink and a combiner; the
/// others send `000` for both.
const _speTwoHeatsinkModel = '20K';

/// What each model is sold as, by the name its report gives it. Not
/// localized: a product name is spelled the same in every language.
const _speModelNames = {'13K': 'Expert 1.3K-FA', '15K': 'Expert 1.5K-FA', '20K': 'Expert 2K-FA'};

/// The antenna ports each model has, by the name its report gives it: the guide's TX Antenna field
/// runs "from 0 to 4 for 1.3K-FA or to 6 for 2K-FA". It says nothing of the 1.5K-FA.
const speAntennaPorts = {'13K': 4, '20K': 6};

/// The status's 19 fields, or null when [text] is not a status the guide
/// describes. Its fields sit between commas, with one at each end.
///
/// The fields that say what the amplifier is DOING — operate, transmit, the
/// level — must hold one of their letters, or the whole report is refused:
/// a field shifted by a torn frame that passed its checksum would otherwise
/// read as standby in the middle of an over.
AmplifierStatus? parseSpeStatus(String text) {
  final parts = text.split(',');
  if (parts.length != 21 || parts.first.isNotEmpty || parts.last.isNotEmpty) return null;
  final f = [for (final part in parts.sublist(1, 20)) part.trim()];
  final operate = switch (f[1]) {
    'O' => true,
    'S' => false,
    _ => null,
  };
  final transmitting = switch (f[2]) {
    'T' => true,
    'R' => false,
    _ => null,
  };
  final level = switch (f[8]) {
    'L' => AmplifierLevel.low,
    'M' => AmplifierLevel.mid,
    'H' => AmplifierLevel.high,
    _ => null,
  };
  final input = int.tryParse(f[4]);
  if (operate == null || transmitting == null || level == null || input == null || f[0].isEmpty) return null;
  // Readings too: one that does not parse would otherwise show as a real
  // 0 W or SWR 0.00.
  final watts = int.tryParse(f[9]), swr = double.tryParse(f[10]), antennaSwr = double.tryParse(f[11]);
  final volts = double.tryParse(f[12]), amps = double.tryParse(f[13]), temperature = int.tryParse(f[14]);
  if (watts == null || swr == null || antennaSwr == null || volts == null || amps == null || temperature == null) return null;
  final bandCode = int.tryParse(f[5]);
  final antenna = f[6].isEmpty ? null : int.tryParse(f[6].substring(0, 1));
  final receiveAntenna = f[7].isEmpty ? null : int.tryParse(f[7].substring(0, 1));
  final twoHeatsinks = f[0] == _speTwoHeatsinkModel;
  return AmplifierStatus(
    model: f[0],
    modelName: _speModelNames[f[0]],
    operate: operate,
    transmitting: transmitting,
    input: input,
    band: bandCode != null && bandCode >= 0 && bandCode < _speBands.length ? _speBands[bandCode] : null,
    antenna: antenna == null || antenna == 0 ? null : antenna,
    tuner: antenna == null || antenna == 0 || f[6].length < 2
        ? null
        : switch (f[6][1]) {
            'a' => AmplifierTuner.inline,
            'b' => AmplifierTuner.bypassed,
            't' => AmplifierTuner.tunableAntenna,
            _ => null,
          },
    receiveAntenna: receiveAntenna == null || receiveAntenna == 0 ? null : receiveAntenna,
    level: level,
    outputWatts: watts,
    swr: swr,
    antennaSwr: antennaSwr,
    volts: volts,
    amps: amps,
    temperature: temperature,
    lowerTemperature: twoHeatsinks ? int.tryParse(f[15]) : null,
    combinerTemperature: twoHeatsinks ? int.tryParse(f[16]) : null,
    warning: f[17] == 'N' || f[17].isEmpty ? null : (_speWarnings[f[17]] ?? AmplifierWarning.other),
    alarm: f[18] == 'N' || f[18].isEmpty ? null : (_speAlarms[f[18]] ?? AmplifierAlarm.other),
  );
}
