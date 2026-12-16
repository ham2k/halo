// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// FT8 and FT4 (docs/design/modems.md § FT8 and FT4). The decoder is fed
// slots of messages made here by the same library's encoder, each at a
// known time, frequency and SNR, in white noise of a known level, so each
// test names what it must read and where.

import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart';

import 'modem_test.dart' show noise, rate;

/// The amplitude that puts a signal at [snrDb] over white noise of [sigma]
/// at the engine's rate, counted in 2500 Hz as WSJT-X counts it.
double amplitudeFor(double snrDb, double sigma) => math.sqrt(2 * math.pow(10, snrDb / 10) * sigma * sigma * 2500 / (rate / 2));

/// [count] slots of [kind], each signal (slot, seconds into it, message,
/// lowest tone, SNR) sent where it says, over noise of [sigma].
Float32List slots(String kind, int count, List<(int, double, String, double, double)> signals, {double sigma = 0.1, int seed = 1}) {
  final slotS = kind == 'ft8' ? 15.0 : 7.5;
  final out = noise((count * slotS * rate).round(), sigma, seed: seed);
  for (final (slot, start, text, hz, snr) in signals) {
    final sent = Modem.synthesize(kind, text, audioHz: hz);
    final amplitude = amplitudeFor(snr, sigma);
    final at = ((slot * slotS + start) * rate).round();
    for (var i = 0; i < sent.length && at + i < out.length; i++) {
      out[at + i] += amplitude * sent[i];
    }
  }
  return out;
}

List<ModemDecodeEvent> decode(String kind, Float32List audio) {
  final modem = Modem.offline(kind);
  try {
    return modem.feed(audio).whereType<ModemDecodeEvent>().toList();
  } finally {
    modem.close();
  }
}

void main() {
  for (final (kind, mode, slotMillis) in [('ft8', 'FT8', 15000), ('ft4', 'FT4', 7500)]) {
    group(mode, () {
      // A decode's time and frequency are what a reply is sent on: a DT or
      // tone off by a fraction of a symbol puts the answer beside the caller.
      test('reads a station calling CQ, in its slot, at its tone and time', () {
        final decodes = decode(kind, slots(kind, 3, [(1, 0.8, 'CQ K1ABC FN42', 1234, 0)]));
        expect(decodes, hasLength(1));
        final d = decodes.single;
        expect(d.message, 'CQ K1ABC FN42');
        expect(d.mode, mode);
        expect(d.slotMillis, slotMillis);
        expect(d.deltaTime, closeTo(0.3, 0.02));
        expect(d.audioHz, closeTo(1234, 1));
      });

      // A sequence answers a slot once it is read: a slot that heard
      // nobody must say so too, or the answer waits on decodes that never
      // come, and one said before its decodes answers without them.
      test('says each slot it read, after its decodes, an empty one too', () {
        final modem = Modem.offline(kind);
        final List<ModemEvent> events;
        try {
          events = modem.feed(slots(kind, 3, [(1, 0.8, 'CQ K1ABC FN42', 1234, 0)])).where((e) => e is ModemDecodeEvent || e is ModemSlotEvent).toList();
        } finally {
          modem.close();
        }
        final read = events.whereType<ModemSlotEvent>().toList();
        expect(read.map((e) => (e.mode, e.slotMillis, e.decodes)), [(mode, 0, 0), (mode, slotMillis, 1), (mode, 2 * slotMillis, 0)]);
        expect(events.indexWhere((e) => e is ModemDecodeEvent), events.indexOf(read[1]) - 1, reason: 'its decode comes just before it');
      });

      test('gives its SNR in 2500 Hz, as WSJT-X does', () {
        for (final snr in [-12.0, 0.0, 10.0]) {
          final d = decode(kind, slots(kind, 2, [(0, 0.5, 'CQ K1ABC FN42', 1000, snr)])).single;
          expect(d.snrDb, closeTo(snr, 1.5), reason: '$snr dB');
        }
      });

      // The weaker station's tones sit among the louder one's: only once the
      // louder is made again and taken out of the slot does the weaker read.
      test('reads a station under a louder one 20 Hz from it, once the louder is taken out', () {
        final decodes = decode(kind, slots(kind, 2, [(0, 0.5, 'CQ DX W1AW FN31', 1520, 12), (0, 0.6, 'N0DEV K1ABC -12', 1500, -2)]));
        expect(decodes.map((d) => d.message), unorderedEquals(['CQ DX W1AW FN31', 'N0DEV K1ABC -12']));
        expect(decodes.singleWhere((d) => d.message.startsWith('N0DEV')).snrDb, closeTo(-2, 2));
      });

      test('reads nothing from noise alone', () {
        for (var seed = 1; seed <= 3; seed++) {
          expect(decode(kind, slots(kind, 3, [], seed: seed)), isEmpty, reason: 'seed $seed');
        }
      });
    });
  }

  // Where ft8_lib reads to, measured: WSJT-X reads about 3 dB deeper.
  test('reads FT8 at -17 dB in 2500 Hz, and FT4 at -12', () {
    for (var seed = 1; seed <= 4; seed++) {
      expect(decode('ft8', slots('ft8', 2, [(0, 0.5, 'CQ K1ABC FN42', 1200, -17)], seed: seed)), hasLength(1), reason: 'FT8, seed $seed');
      expect(decode('ft4', slots('ft4', 2, [(0, 0.5, 'CQ K1ABC FN42', 1200, -12)], seed: seed)), hasLength(1), reason: 'FT4, seed $seed');
    }
  });

  // A busy band in a contest: thirty stations at once, over 2400 Hz, from
  // -15 to +10 dB. A decode that names no station sent is the failure worth
  // the most: a spot for a station that was never there.
  test('reads thirty FT8 stations calling at once, and none that did not', () {
    final random = math.Random(7);
    final signals = [
      for (var i = 0; i < 30; i++)
        (
          0,
          0.3 + random.nextDouble() * 0.6,
          'CQ K${String.fromCharCode(65 + i % 26)}${i ~/ 26}ABC FN42',
          300 + random.nextDouble() * 2400,
          -15 + random.nextDouble() * 25,
        ),
    ];
    final decodes = decode('ft8', slots('ft8', 2, signals));
    expect(decodes.map((d) => d.message).toSet(), signals.map((s) => s.$3).toSet());
  });

  // A reply names a station with a long call by its hash; the call reads
  // whole only once it was heard whole, in an earlier slot.
  test('reads a call sent as its hash once the station was heard whole', () {
    final heard = decode('ft8', slots('ft8', 3, [(0, 0.5, 'CQ PJ4/K1ABC', 1000, 5), (1, 0.5, 'W9XYZ PJ4/K1ABC -10', 1000, 5)]));
    expect(heard.map((d) => d.message), ['CQ PJ4/K1ABC', 'W9XYZ <PJ4/K1ABC> -10']);

    final unheard = decode('ft8', slots('ft8', 2, [(0, 0.5, 'W9XYZ PJ4/K1ABC -10', 1000, 5)]));
    expect(unheard.single.message, 'W9XYZ <...> -10');
  });

  test('makes no audio for a mode there is none of, or a message the mode cannot carry', () {
    expect(() => Modem.synthesize('psk31', 'CQ K1ABC', audioHz: 1000), throwsA(isA<HaloAudioException>()));
    expect(() => Modem.synthesize('ft8', 'THIS IS NOT ANY MESSAGE AT ALL', audioHz: 1000), throwsA(isA<HaloAudioException>()));
    expect(Modem.synthesize('ft8', 'CQ K1ABC FN42', audioHz: 1000), hasLength(79 * 7680));
  });

  // Audio from a LAN radio arrives late by a different amount each packet.
  // A modem that took each arrival as the audio's time would move the slot
  // under what it had already gathered, again and again, and read nothing
  // whole. In real time, one FT4 slot: eight to fifteen seconds.
  test('reads FT4 from audio heard live, each packet arriving up to 150 ms late', () async {
    final engine = AudioEngine();
    addTearDown(engine.close);
    final source = engine.addPushed();
    final modem = engine.openModem(source, 'ft4');
    addTearDown(modem.close);
    final decodes = <ModemDecodeEvent>[];
    modem.events.listen((event) {
      if (event is ModemDecodeEvent) decodes.add(event);
    });

    final signal = Modem.synthesize('ft4', 'CQ N0DEV FN42', audioHz: 1200);
    final start = DateTime.now().millisecondsSinceEpoch;
    final slot = ((start + 300) / 7500).ceil() * 7500;
    final at = ((slot + 500 - start) * rate / 1000).round();
    // Near the weakest FT4 reads, where audio moved about under the slot
    // costs the decode.
    final audio = noise(((slot + 7700 - start) * rate / 1000).round(), 0.1);
    final amplitude = amplitudeFor(-10, 0.1);
    for (var i = 0; i < signal.length; i++) {
      audio[at + i] += amplitude * signal[i];
    }
    final random = math.Random(3);
    var pushed = 0;
    while (pushed < audio.length) {
      final late = random.nextInt(150);
      final due = math.min(audio.length, ((DateTime.now().millisecondsSinceEpoch - late - start) * rate / 1000).round());
      if (due > pushed) source.push(Float32List.sublistView(audio, pushed, due));
      pushed = math.max(pushed, due);
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    final deadline = DateTime.now().add(const Duration(seconds: 10));
    while (decodes.isEmpty && DateTime.now().isBefore(deadline)) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    expect(decodes.map((d) => d.message), ['CQ N0DEV FN42']);
    expect(decodes.single.slotMillis, slot);
    // Late by 75 ms on average, as heard.
    expect(decodes.single.deltaTime, closeTo(0.075, 0.075));
  }, timeout: const Timeout(Duration(seconds: 40)));
}
