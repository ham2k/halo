// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An FT4 transmission played into the engine as a radio would hear it
// (docs/design/modems.md § FT8 and FT4).

import 'dart:math' as math;
import 'dart:typed_data';

import 'package:halo_audio/halo_audio.dart';
import 'package:halo_core/halo_core.dart' show realNowMillis;

/// Plays [message] as FT4 at [audioHz] into [source], half a second into the
/// next slot on the system's clock, and returns that slot's start in UTC
/// milliseconds once the slot has been heard to its end. [nearSlotEnd] runs
/// once, 7.3 s into the slot: after the signal, before the slot is decoded.
///
/// In real time, about eight to fifteen seconds: the modem reads its slots
/// off the stamp each push of audio carries, and audio played faster than it
/// is heard moves the slot boundaries with every push.
Future<int> playFt4Slot(AudioEndpoint source, String message, {double audioHz = 1200, void Function()? nearSlotEnd}) async {
  const rate = AudioEngine.rate;
  final signal = Modem.synthesize('ft4', message, audioHz: audioHz);
  final start = realNowMillis();
  final slot = ((start + 300) / 7500).ceil() * 7500;
  final at = ((slot + 500 - start) * rate / 1000).round();
  final audio = Float32List(((slot + 7700 - start) * rate / 1000).round())..setRange(at, at + signal.length, signal);
  var pushed = 0;
  var late = nearSlotEnd;
  while (pushed < audio.length && !source.isClosed) {
    if (late != null && realNowMillis() >= slot + 7300) {
      late();
      late = null;
    }
    final due = math.min(audio.length, ((realNowMillis() - start) * rate / 1000).round());
    if (due > pushed) source.push(Float32List.sublistView(audio, pushed, due));
    pushed = math.max(pushed, due);
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
  return slot;
}
