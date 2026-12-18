// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// How fast the CW skimmer reads a busy band: IQ made here, with stations
// keyed across the middle of it, fed in 20 ms packets as an SDR's driver
// hands them on. Prints how many times real time the skimmer ran, counting
// only the time spent inside it, and what it found, so a faster skimmer that
// reads less shows as such.
//
//   tool/build_host.sh && dart run tool/skim_bench.dart [--rate 2400000] [--stations 32] [--seconds 10]

import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:halo_audio/halo_audio.dart';

const _morse = {
  'A': '.-', 'B': '-...', 'C': '-.-.', 'D': '-..', 'E': '.', 'F': '..-.', 'G': '--.', 'H': '....', 'I': '..', 'J': '.---', //
  'K': '-.-', 'L': '.-..', 'M': '--', 'N': '-.', 'O': '---', 'P': '.--.', 'Q': '--.-', 'R': '.-.', 'S': '...', 'T': '-', //
  'U': '..-', 'V': '...-', 'W': '.--', 'X': '-..-', 'Y': '-.--', 'Z': '--..', '0': '-----', '1': '.----', '2': '..---', //
  '3': '...--', '4': '....-', '5': '.....', '6': '-....', '7': '--...', '8': '---..', '9': '----.',
};

/// When [text], sent over and over, is keyed: one entry a dot, true for on.
List<bool> _keying(String text) {
  final out = <bool>[];
  for (final word in text.split(' ')) {
    for (final c in word.split('')) {
      for (final e in _morse[c]!.split('')) {
        out.addAll(List.filled(e == '.' ? 1 : 3, true));
        out.add(false);
      }
      out.addAll([false, false]);
    }
    out.addAll(List.filled(4, false));
  }
  return out;
}

class _Station {
  _Station(this.offsetHz, this.wpm, String call, int rate)
    : keying = _keying('CQ TEST $call $call'),
      dot = (1.2 / wpm * rate).round(),
      stepRe = math.cos(2 * math.pi * offsetHz / rate),
      stepIm = math.sin(2 * math.pi * offsetHz / rate);

  final double offsetHz;
  final double wpm;
  final List<bool> keying;
  final int dot;
  final double stepRe, stepIm;
  double re = 1, im = 0;
  double envelope = 0;
}

int _arg(List<String> args, String name, int fallback) {
  final at = args.indexOf('--$name');
  return at >= 0 && at + 1 < args.length ? int.parse(args[at + 1]) : fallback;
}

void main(List<String> args) {
  final rate = _arg(args, 'rate', 2400000);
  final count = _arg(args, 'stations', 32);
  final seconds = _arg(args, 'seconds', 10);
  if (rate < 8000 || seconds < 1 || count < 1) {
    stderr.writeln('--rate is at least 8000, --seconds and --stations at least 1');
    exit(64);
  }
  const center = 7030000.0;
  // Evenly across the middle 200 kHz, or what of it the IQ holds, each up to 100 Hz off its place.
  final span = math.min(200000.0, 0.8 * rate);
  final random = math.Random(1);
  final stations = [
    for (var i = 0; i < count; i++)
      _Station(-span / 2 + span * (i + 0.5) / count + random.nextDouble() * 200 - 100, 18 + random.nextDouble() * 14, 'K${i}ABC', rate),
  ];

  HaloAudio.useNullBackend();
  final modem = Modem.offlineIq('cwskim')..set('streams', 64);
  final packet = rate ~/ 50;
  final edge = 1 / (0.005 * rate);
  final iq = Float32List(packet * 2);
  final noise = math.Random(2);
  final watch = Stopwatch();
  final events = <ModemEvent>[];
  for (var at = 0; at < seconds * rate; at += packet) {
    // Noise 10 dB under a station across the whole IQ: much quieter, and the search
    // opens streams on the keying's own sidebands, timing channels nobody reads.
    for (var i = 0; i < packet; i++) {
      iq[2 * i] = 0.04 * (noise.nextDouble() - 0.5);
      iq[2 * i + 1] = 0.04 * (noise.nextDouble() - 0.5);
    }
    for (final s in stations) {
      var re = s.re, im = s.im, envelope = s.envelope;
      for (var i = 0; i < packet; i++) {
        // 5 ms edges: hard keying clicks across kilohertz, which the search takes for stations.
        final on = s.keying[((at + i) ~/ s.dot) % s.keying.length];
        envelope = on ? math.min(1.0, envelope + edge) : math.max(0.0, envelope - edge);
        if (envelope > 0) {
          iq[2 * i] += 0.05 * envelope * re;
          iq[2 * i + 1] += 0.05 * envelope * im;
        }
        final r = re * s.stepRe - im * s.stepIm;
        im = re * s.stepIm + im * s.stepRe;
        re = r;
      }
      s.envelope = envelope;
      final norm = math.sqrt(re * re + im * im);
      s.re = re / norm;
      s.im = im / norm;
    }
    watch.start();
    events.addAll(modem.feedIq(iq, rate: rate, centerHz: center));
    watch.stop();
  }
  modem.close();

  final streams = events.whereType<ModemStreamEvent>().map((e) => e.id).toSet();
  final texts = events.whereType<ModemTextEvent>();
  final read = <int, String>{};
  for (final t in texts) {
    read[t.streamId] = (read[t.streamId] ?? '') + t.text;
  }
  final calls = stations.indexed.where((e) => read.values.any((text) => text.contains('K${e.$1}ABC'))).length;
  final elapsed = watch.elapsedMicroseconds / 1e6;
  stdout.writeln(
    '$count stations at $rate Hz for $seconds s: ${(seconds / elapsed).toStringAsFixed(1)}x real time '
    '(${elapsed.toStringAsFixed(2)} s in the skimmer); ${streams.length} streams, $calls of $count calls read',
  );
  // A skimmer that reads nothing is fast: that is no result.
  if (calls == 0) exit(1);
}
