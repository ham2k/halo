// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Modems (docs/design/modems.md). The CW decoder is fed Morse made here, at
// a known speed, pitch and level, and the RTTY decoder RTTY made here the
// same way, so each test names the text it must read;
// the live tests run a modem on an engine's tap, on its own thread.

import 'dart:async';
import 'dart:ffi';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:ffi/ffi.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart';

const rate = AudioEngine.rate;

const _morse = {
  'A': '.-', 'B': '-...', 'C': '-.-.', 'D': '-..', 'E': '.', 'F': '..-.', 'G': '--.', 'H': '....', 'I': '..', 'J': '.---', //
  'K': '-.-', 'L': '.-..', 'M': '--', 'N': '-.', 'O': '---', 'P': '.--.', 'Q': '--.-', 'R': '.-.', 'S': '...', 'T': '-', //
  'U': '..-', 'V': '...-', 'W': '.--', 'X': '-..-', 'Y': '-.--', 'Z': '--..', '0': '-----', '1': '.----', '2': '..---', //
  '3': '...--', '4': '....-', '5': '.....', '6': '-....', '7': '--...', '8': '---..', '9': '----.', '/': '-..-.', '?': '..--..',
  '<BK>': '-...-.-', '<AS>': '.-...', '<KN>': '-.--.', '<SK>': '...-.-',
};

/// Keying for [text] at [wpm]: on/off runs in dots, standard spacing.
List<(bool, int)> _keying(String text) {
  final runs = <(bool, int)>[];
  final words = text.split(' ');
  for (var w = 0; w < words.length; w++) {
    final chars = RegExp(r'<[A-Z]+>|.').allMatches(words[w]).map((m) => m[0]!).toList();
    for (var c = 0; c < chars.length; c++) {
      final pattern = _morse[chars[c]]!;
      for (var e = 0; e < pattern.length; e++) {
        runs.add((true, pattern[e] == '.' ? 1 : 3));
        if (e < pattern.length - 1) runs.add((false, 1));
      }
      if (c < chars.length - 1) runs.add((false, 3));
    }
    if (w < words.length - 1) runs.add((false, 7));
  }
  return runs;
}

/// [text] as CW at [hz] and [wpm], [amplitude] at its peak, with half a
/// second of silence before and [tail] after; each edge a 5 ms raised cosine,
/// as a transmitter shapes it.
/// [text] keyed at [wpm], or [keying] given whole: each run on or off, in
/// dots.
Float32List cw(String text, {double hz = 700, double wpm = 20, double amplitude = 0.3, double lead = 0.5, double tail = 1.5, List<(bool, num)>? keying}) {
  final dot = (1.2 / wpm * rate).round();
  final runs = keying ?? _keying(text);
  final keyed = runs.fold(0, (sum, r) => sum + (r.$2 * dot).round());
  final total = ((lead + tail) * rate).round() + keyed;
  final out = Float32List(total);
  final edge = (0.005 * rate).round();
  var at = (lead * rate).round();
  for (final (on, dots) in runs) {
    final length = (dots * dot).round();
    if (on) {
      for (var i = 0; i < length; i++) {
        final shape = i < edge
            ? 0.5 - 0.5 * math.cos(math.pi * i / edge)
            : i >= length - edge
            ? 0.5 - 0.5 * math.cos(math.pi * (length - i) / edge)
            : 1.0;
        out[at + i] = (amplitude * shape * math.sin(2 * math.pi * hz * (at + i) / rate)).toDouble();
      }
    }
    at += length;
  }
  return out;
}

/// [text] keyed by hand: each mark and space strays from its length by
/// [jitter] (natural log, spaces a little more), the letters [letter] dots
/// apart and the words [word], the same every run for a [seed].
List<(bool, num)> handKeyed(String text, {required int seed, double jitter = 0.12, double letter = 4, double word = 8}) {
  final random = math.Random(seed);
  double stray(double dots, [double more = 1]) {
    final u = 1 - random.nextDouble(), v = random.nextDouble();
    return dots * math.exp(jitter * more * math.sqrt(-2 * math.log(u)) * math.cos(2 * math.pi * v));
  }

  final runs = <(bool, num)>[];
  final words = text.split(' ');
  for (var w = 0; w < words.length; w++) {
    for (var c = 0; c < words[w].length; c++) {
      final pattern = _morse[words[w][c]]!;
      for (var e = 0; e < pattern.length; e++) {
        runs.add((true, stray(pattern[e] == '.' ? 1 : 3)));
        if (e < pattern.length - 1) runs.add((false, stray(1, 1.3)));
      }
      if (c < words[w].length - 1) runs.add((false, stray(letter, 1.2)));
    }
    if (w < words.length - 1) runs.add((false, stray(word)));
  }
  return runs;
}

/// What a strong station keying [text] at [wpm] puts out at [hz] as it
/// clicks: a burst [burstSeconds] long at each edge of its keying, timed as
/// [cw] keys it with the same [lead].
Float32List clicks(
  String text, {
  required double hz,
  double wpm = 20,
  double amplitude = 0.01,
  double lead = 0.5,
  double tail = 1.5,
  double burstSeconds = 0.02,
}) {
  final dot = (1.2 / wpm * rate).round();
  final runs = _keying(text);
  final keyed = runs.fold(0, (sum, r) => sum + r.$2 * dot);
  final out = Float32List(((lead + tail) * rate).round() + keyed);
  final burst = (burstSeconds * rate).round();
  var at = (lead * rate).round();
  for (final (on, dots) in runs) {
    if (on) {
      for (final edge in [at, at + dots * dot]) {
        for (var i = 0; i < burst && edge + i < out.length; i++) {
          final shape = math.sin(math.pi * i / burst);
          out[edge + i] += (amplitude * shape * math.sin(2 * math.pi * hz * (edge + i) / rate)).toDouble();
        }
      }
    }
    at += dots * dot;
  }
  return out;
}

/// Gaussian noise of standard deviation [sigma], the same every run.
Float32List noise(int frames, double sigma, {int seed = 1}) {
  final random = math.Random(seed);
  final out = Float32List(frames);
  for (var i = 0; i < frames; i += 2) {
    final u = 1 - random.nextDouble(), v = random.nextDouble();
    final r = sigma * math.sqrt(-2 * math.log(u));
    out[i] = r * math.cos(2 * math.pi * v);
    if (i + 1 < frames) out[i + 1] = r * math.sin(2 * math.pi * v);
  }
  return out;
}

Float32List mix(List<Float32List> parts) {
  final length = parts.map((p) => p.length).reduce(math.max);
  final out = Float32List(length);
  for (final part in parts) {
    for (var i = 0; i < part.length; i++) {
      out[i] += part[i];
    }
  }
  return out;
}

/// [parts] one after another.
Float32List concat(List<Float32List> parts) {
  final out = Float32List(parts.fold(0, (sum, p) => sum + p.length));
  var at = 0;
  for (final part in parts) {
    out.setAll(at, part);
    at += part.length;
  }
  return out;
}

/// A steady tone of [seconds] at [hz], as a station tuning up sends.
Float32List carrier(double seconds, {double hz = 700, double amplitude = 0.3}) {
  final out = Float32List((seconds * rate).round());
  for (var i = 0; i < out.length; i++) {
    out[i] = amplitude * math.sin(2 * math.pi * hz * i / rate);
  }
  return out;
}

// ITA2 by code, its first bit the lowest, with the US figures.
const _letters = [
  null, 'E', '\n', 'A', ' ', 'S', 'I', 'U', '\r', 'D', 'R', 'J', 'N', 'F', 'C', 'K', //
  'T', 'Z', 'L', 'W', 'H', 'Y', 'P', 'Q', 'O', 'B', 'G', null, 'M', 'X', 'V', null,
];
const _figures = [
  null, '3', '\n', '-', ' ', null, '8', '7', '\r', '\$', '4', "'", ',', '!', ':', '(', //
  '5', '"', ')', '2', '#', '6', '0', '1', '9', '?', '&', null, '.', '/', ';', null,
];
const _ltrs = 31, _figs = 27;

/// [text] in ITA2 codes as a sender with unshift-on-space sends it: LTRS
/// first, a shift wherever the next character needs one, and CR LF for a
/// new line.
List<int> _ita2(String text) {
  final codes = [_ltrs];
  var figures = false;
  for (final c in text.split('')) {
    if (c == '\n') {
      codes.addAll([8, 2]);
      continue;
    }
    if (c == ' ') {
      codes.add(4);
      figures = false;
      continue;
    }
    final letter = _letters.indexOf(c), figure = _figures.indexOf(c);
    if (letter > 0) {
      if (figures) codes.add(_ltrs);
      figures = false;
      codes.add(letter);
    } else {
      if (!figures) codes.add(_figs);
      figures = true;
      codes.add(figure);
    }
  }
  return codes;
}

/// [text] as RTTY, 45.45 baud, its mark at [mark] and its space 170 Hz
/// above, or below when [reverse]: [lead] seconds of silence, a quarter
/// second of mark, the characters (a start bit, five bits, a stop bit and
/// a half), a tenth of a second of mark, and [tail] of silence.
Float32List rtty(String text, {double mark = 2125, bool reverse = false, double amplitude = 0.3, double lead = 0.5, double tail = 1.0}) {
  const bit = rate / 45.45;
  final keying = <(bool, double)>[(true, 0.25 * rate)];
  for (final code in _ita2(text)) {
    keying.add((false, bit));
    for (var b = 0; b < 5; b++) {
      keying.add(((code >> b) & 1 == 1, bit));
    }
    keying.add((true, 1.5 * bit));
  }
  keying.add((true, 0.1 * rate));
  final keyed = keying.fold(0.0, (sum, k) => sum + k.$2).round();
  final from = (lead * rate).round();
  final out = Float32List(from + keyed + (tail * rate).round());
  final space = reverse ? mark - 170 : mark + 170;
  var phase = 0.0, at = 0.0;
  for (final (isMark, length) in keying) {
    final end = at + length;
    final step = 2 * math.pi * (isMark ? mark : space) / rate;
    for (var i = at.round(); i < end.round(); i++) {
      out[from + i] = amplitude * math.sin(phase);
      phase += step;
    }
    at = end;
  }
  return out;
}

/// Noise spread evenly over [low] to [high] Hz alone, as a radio's narrow
/// filter passes it: random tones 5 Hz apart, [sigma] in all.
Float32List bandNoise(int frames, double low, double high, double sigma, {int seed = 1}) {
  final random = math.Random(seed);
  final out = Float32List(frames);
  final count = ((high - low) / 5).floor() + 1;
  final each = sigma * math.sqrt(2 / count);
  for (var t = 0; t < count; t++) {
    final step = 2 * math.pi * (low + 5 * t) / rate;
    final start = 2 * math.pi * random.nextDouble();
    for (var i = 0; i < frames; i++) {
      out[i] += each * math.sin(start + step * i);
    }
  }
  return out;
}

typedef _SetLocaleNative = Pointer<Utf8> Function(Int32, Pointer<Utf8>);
typedef _SetLocale = Pointer<Utf8> Function(int, Pointer<Utf8>);

/// Sets the process's C numeric locale to one written with a decimal comma,
/// as GTK does on a German Linux desktop; false when the machine has none.
bool useDecimalComma() {
  final setlocale = DynamicLibrary.process().lookupFunction<_SetLocaleNative, _SetLocale>('setlocale');
  final numeric = Platform.isLinux ? 1 : 4; // LC_NUMERIC
  for (final name in ['de_DE.UTF-8', 'de_DE.utf8', 'fr_FR.UTF-8', 'de_DE']) {
    final set = using((arena) => setlocale(numeric, name.toNativeUtf8(allocator: arena)));
    if (set != nullptr) {
      addTearDown(() => using((arena) => setlocale(numeric, 'C'.toNativeUtf8(allocator: arena))));
      return true;
    }
  }
  return false;
}

/// The text heard on [stream], without the word space that ends it: its
/// final segments in order, then the provisional one after them, which
/// the next segment replaces.
String heard(List<ModemEvent> events, int stream) {
  final copy = StringBuffer();
  var pending = '';
  for (final e in events.whereType<ModemTextEvent>().where((e) => e.streamId == stream)) {
    if (e.isFinal) {
      copy.write(e.text);
      pending = '';
    } else {
      pending = e.text;
    }
  }
  return '$copy$pending'.trimRight();
}

void main() {
  setUpAll(HaloAudio.useNullBackend);

  group('CW on a tracked pitch', () {
    late Modem modem;
    setUp(() => modem = Modem.offline('cw'));
    tearDown(() => modem.close());

    test('reads clean Morse at its pitch', () {
      final stream = modem.track(700);
      final events = modem.feed(cw('CQ CQ DE N0DEV K'));
      expect(heard(events, stream), 'CQ CQ DE N0DEV K');
    });

    // Starting from 20 wpm, a dot-length estimate that only nudged towards
    // each mark would take every 35 wpm dash for a dot and never recover.
    test('learns a speed far from its first guess, from the first characters', () {
      final stream = modem.track(700);
      final events = modem.feed(cw('TEST N0DEV 5NN', wpm: 35));
      expect(heard(events, stream), 'TEST N0DEV 5NN');
    });

    // A prosign is keyed as one character: read as the letters it is made
    // of, <BK> is a B and a K run together, which no table holds.
    test('reads prosigns, and the reports a fist sends for 5NN', () {
      final stream = modem.track(700);
      final events = modem.feed(cw('R 55N <BK> 57N 599 <AS> <KN> <SK>', wpm: 24));
      expect(heard(events, stream), 'R 55N <BK> 57N 599 <AS> <KN> <SK>');
    });

    test('learns a slow one too', () {
      final stream = modem.track(700);
      final events = modem.feed(cw('QRL? DE N0DEV', wpm: 12));
      expect(heard(events, stream), 'QRL? DE N0DEV');
    });

    test('reports the speed it reads', () {
      final stream = modem.track(700);
      final events = modem.feed(cw('PARIS PARIS PARIS', wpm: 28));
      final wpm = events.whereType<ModemTextEvent>().where((e) => e.streamId == stream && e.isFinal && e.text != ' ').last.wpm!;
      expect(wpm, closeTo(28, 2.5));
    });

    // A burst of a few short marks, as noise keys, says little of a speed:
    // taken at its word, it reads as 60 wpm, a speed no one is keying.
    test('leans on the speed it expects while it has heard few marks', () {
      modem
        ..set('wpm', 28)
        ..set('wpm_low', 25)
        ..set('wpm_high', 35);
      final stream = modem.track(700);
      final events = modem.feed(cw('EE', wpm: 60, tail: 2.5));
      final read = events.whereType<ModemTextEvent>().where((e) => e.streamId == stream && e.isFinal && e.text != ' ').map((e) => e.wpm!).toList();
      expect(read, isNotEmpty);
      expect(read.every((wpm) => wpm < 50), isTrue, reason: '$read');
    });

    // The range is the speeds usual for the operation, not a limit: a
    // station past it, heard long enough, is read at its own speed.
    test('reads a station well past the speed it expects at its own, once it has heard enough of it', () {
      modem.set('wpm', 20);
      final stream = modem.track(700);
      final events = modem.feed(cw('TEST N0DEV 5NN TEST N0DEV 5NN TEST N0DEV 5NN', wpm: 40));
      expect(heard(events, stream), 'TEST N0DEV 5NN TEST N0DEV 5NN TEST N0DEV 5NN');
      final wpm = events.whereType<ModemTextEvent>().where((e) => e.streamId == stream && e.isFinal && e.text != ' ').last.wpm!;
      expect(wpm, closeTo(40, 3));
    });

    // Expecting a contest's speed, a slow station's first letters read at
    // a guess far too fast; said for good as they were read, they would
    // stay wrong after the speed is learnt.
    test('reads its provisional text again when the speed it learns moves', () {
      modem
        ..set('wpm', 40)
        ..set('wpm_low', 36)
        ..set('wpm_high', 44);
      final stream = modem.track(700);
      final events = modem.feed(cw('CQ TEST N0DEV', wpm: 16, tail: 2.5));
      final said = events.whereType<ModemTextEvent>().where((e) => e.streamId == stream).toList();
      expect(heard(events, stream), 'CQ TEST N0DEV');
      expect(said.where((e) => e.isFinal).map((e) => e.text).join().trim(), 'CQ TEST N0DEV', reason: 'a pause makes it final');
      expect(said.where((e) => !e.isFinal).any((e) => !'CQ TEST N0DEV '.startsWith(e.text)), isTrue, reason: 'read wrong at first, then again');
      // A word held provisional ended at a gap: the next word's letters
      // after it are another word, not more of it.
      expect(said.where((e) => !e.isFinal).map((e) => e.text), everyElement(isNot(anyOf(contains('CQT'), contains('TESTN')))));
    });

    // A run station and its caller take turns well inside a pause, at
    // their own speeds: read at the caller's, the run station's copy would
    // turn to nonsense, and the caller's at the run station's.
    test('reads a run station and a slower caller inside one pause, each at its own speed', () {
      final stream = modem.track(700);
      final events = modem.feed(concat([cw('TEST K1ABC K1ABC', wpm: 32, tail: 0.4), cw('N0DEV N0DEV', wpm: 16, lead: 0, tail: 2.5)]));
      expect(heard(events, stream), 'TEST K1ABC K1ABC N0DEV N0DEV');
    });

    // A hand fist runs letters together: the gap between TEST's E and S a
    // little nearer a dot's than a letter's, so its timing alone reads THT.
    test('reads a known word through a gap run short', () {
      final stream = modem.track(700);
      final keying = <(bool, num)>[
        (true, 3), (false, 3), // T
        (true, 1), (false, 1.6), // E, and the short gap
        (true, 1), (false, 1), (true, 1), (false, 1), (true, 1), (false, 3), // S
        (true, 3), // T
      ];
      final events = modem.feed(cw('', keying: keying, tail: 2.5));
      expect(heard(events, stream), 'TEST');
    });

    // 9A7DX, the dash of its A keyed 1.6 dots long.
    const shortDash = <(bool, num)>[
      (true, 3), (false, 1), (true, 3), (false, 1), (true, 3), (false, 1), (true, 3), (false, 1), (true, 1), (false, 3), // 9
      (true, 1), (false, 1), (true, 1.6), (false, 3), // A, its dash short
      (true, 3), (false, 1), (true, 3), (false, 1), (true, 1), (false, 1), (true, 1), (false, 1), (true, 1), (false, 3), // 7
      (true, 3), (false, 1), (true, 1), (false, 1), (true, 1), (false, 3), // D
      (true, 3), (false, 1), (true, 1), (false, 1), (true, 1), (false, 1), (true, 3), // X
    ];

    // A dash keyed short reads as a dot, and 9I7DX is as much a call as
    // 9A7DX: only the operation's word for the call it expects tells them
    // apart. Each modem hears the same keying, one told the call first.
    test('reads a call it was told to expect through a dash keyed short', () {
      final stream = modem.track(700);
      expect(heard(modem.feed(cw('', keying: shortDash, tail: 2.5)), stream), '9I7DX', reason: 'its timing alone');
      final told = Modem.offline('cw');
      addTearDown(told.close);
      expect(told.hint(['K1ABC', '9a7dx']), isTrue);
      final toldStream = told.track(700);
      expect(heard(told.feed(cw('', keying: shortDash, tail: 2.5)), toldStream), '9A7DX');
    });

    // A word hinted before and not since is no more expected than any other.
    test('forgets the words it was told before when told others', () {
      final stream = modem.track(700);
      modem.hint(['9A7DX']);
      // Posted together, the second would replace the first before the
      // decoder took either: a block between them hands it the first.
      modem.feed(Float32List(4800));
      modem.hint(['K1ABC']);
      expect(heard(modem.feed(cw('', keying: shortDash, tail: 2.5)), stream), '9I7DX');
    });

    // Contest operators key the 5NN from a macro far faster than the rest:
    // learnt from, it would read the serial after it at the 5NN's speed.
    test('reads a 5NN keyed fast at its own speed, and the exchange after it at the station\'s', () {
      final stream = modem.track(700);
      final gap = 7 * 1.2 / 24;
      final events = modem.feed(concat([cw('K1ABC', wpm: 24, tail: gap), cw('5NN', wpm: 38, lead: 0, tail: gap), cw('14 K1ABC', wpm: 24, lead: 0, tail: 2.5)]));
      expect(heard(events, stream), 'K1ABC 5NN 14 K1ABC');
      final words = events.whereType<ModemTextEvent>().where((e) => e.streamId == stream && e.isFinal && e.text != ' ').toList();
      expect(words.firstWhere((e) => e.text == '5NN').wpm, closeTo(38, 5));
      expect(words.firstWhere((e) => e.text == '14').wpm, closeTo(24, 3));
    });

    // A run station and its caller on one pitch take turns at their own
    // speeds and levels: one speed for the stream reads each new turn at
    // the last one's until it relearns, and its first words wrong.
    test('tells two stations taking turns on its pitch apart, each read at its own speed', () {
      final stream = modem.track(700);
      final events = modem.feed(
        concat([
          cw('CQ TEST K1ABC', wpm: 32, tail: 0.3),
          cw('N0DEV', hz: 708, wpm: 18, amplitude: 0.12, lead: 0, tail: 0.3),
          cw('N0DEV 5NN 14', wpm: 32, lead: 0, tail: 0.3),
          cw('TU 5NN 7', hz: 708, wpm: 18, amplitude: 0.12, lead: 0, tail: 2.5),
        ]),
      );
      expect(heard(events, stream), 'CQ TEST K1ABC N0DEV N0DEV 5NN 14 TU 5NN 7');
      final words = events.whereType<ModemTextEvent>().where((e) => e.streamId == stream && e.isFinal && e.text != ' ').toList();
      final voices = [for (final e in words) e.voice];
      expect(voices.toSet(), hasLength(2), reason: '${[for (final e in words) '${e.text}:${e.voice}@${e.wpm?.round()}']}');
      expect(voices, [voices[0], voices[0], voices[0], voices[3], voices[0], voices[0], voices[0], voices[3], voices[3], voices[3]]);
    });

    // A hand fist keys its letters four dots apart, give or take: read
    // word by word, each long letter gap ends a word, and at the speed
    // expected, 28 wpm, a 20 wpm station's words part into letters and
    // TTTs. Read over the letters after it, with the fist learnt, each word
    // holds together at the station's own speed.
    for (final seed in [1, 2, 3, 4]) {
      test('reads a hand fist with long letter gaps whole, at its own speed (keying $seed)', () {
        const text = 'CQ TEST 9A2AA 9A2AA TEST K1ABC 5NN 15 TU 9A2AA TEST';
        const amplitude = 0.1;
        modem.set('wpm', 28);
        final stream = modem.track(700);
        final signal = cw(
          '',
          amplitude: amplitude,
          keying: handKeyed(text, seed: seed),
          tail: 2.5,
        );
        final sigma = math.sqrt(amplitude * amplitude * 240 / (2 * math.pow(10, 1.5)));
        final events = modem.feed(mix([signal, noise(signal.length, sigma, seed: seed)]));
        expect(heard(events, stream), text);
        final speeds = events.whereType<ModemTextEvent>().where((e) => e.streamId == stream && e.isFinal && e.text != ' ').map((e) => e.wpm!);
        expect(speeds.every((wpm) => (wpm - 20).abs() <= 4), isTrue, reason: '$speeds');
      });
    }

    // Looser still, letters 4.6 dots apart: read a word at a time, or with
    // nothing against parting a word for its pieces' bonuses, CQ reads as
    // C Q and OK1RR as OK 1 R R; with the station's letter gap taken from
    // its first words alone and not learnt as it keys on, 15 reads as 1 5.
    for (final (text, seed) in [
      ('CQ TEST 9A2AA 9A2AA TEST K1ABC 5NN 15 TU 9A2AA TEST', 4),
      ('CQ CQ DE OK1RR OK1RR K', 4),
      ('CQ TEST 9A2AA 9A2AA TEST K1ABC 5NN 15 TU 9A2AA TEST', 5),
    ]) {
      test('reads a looser fist whole: $text (keying $seed)', () {
        modem.set('wpm', 28);
        final stream = modem.track(700);
        final events = modem.feed(cw('', amplitude: 0.1, keying: handKeyed(text, seed: seed, letter: 4.6, jitter: 0.15, word: 9.2), tail: 2.5));
        expect(heard(events, stream), text);
      });
    }

    // Waiting for a pause, a station that never pauses would never be final.
    test('makes each word final once the gap after it ends it, though the station never pauses', () {
      final stream = modem.track(700);
      final events = modem.feed(cw('CQ TEST N0DEV N0DEV TEST K1ABC K1ABC', wpm: 25, tail: 0.5));
      final finals = events.whereType<ModemTextEvent>().where((e) => e.streamId == stream && e.isFinal).map((e) => e.text).join();
      expect(finals, startsWith('CQ TEST N0DEV '));
      expect(heard(events, stream), 'CQ TEST N0DEV N0DEV TEST K1ABC K1ABC');
    });

    // Marks all of one length are dots or dashes at a speed the marks
    // cannot tell: EEE is as likely a slow station's TTT, and read as
    // either it is doubted.
    test('doubts what it reads while every mark is one kind', () {
      final stream = modem.track(700);
      final events = modem.feed(concat([cw('EEE EE E EEE', wpm: 20, tail: 2.5), cw('TEST N0DEV TEST', wpm: 20, tail: 2.5)]));
      final finals = events.whereType<ModemTextEvent>().where((e) => e.streamId == stream && e.isFinal && e.text != ' ').toList();
      final es = finals.takeWhile((e) => RegExp(r'^[ET]+$').hasMatch(e.text)).toList();
      expect(es, isNotEmpty);
      expect(es.every((e) => e.confidence! < 0.5), isTrue, reason: '${es.map((e) => e.confidence)}');
      expect(finals.last.confidence, greaterThan(0.8));
    });

    // Learnt too fast, a slow station's dots read as dashes and its dashes
    // as carriers, which teach the speed nothing: it never recovers.
    test('learns a slower station again once its dashes are too long for the speed it read', () {
      final stream = modem.track(700);
      final events = modem.feed(concat([cw('TEST N0DEV TEST', wpm: 45, tail: 0.6), cw('CQ CQ DE K1ABC K1ABC K', wpm: 16, lead: 0)]));
      expect(heard(events, stream), endsWith('DE K1ABC K1ABC K'));
    });

    // 15 dB in the stream's 100 Hz is about 1 dB in a 2.5 kHz receiver
    // passband: a signal plainly heard, which must read as clean copy.
    test('reads through noise at 15 dB in its width', () {
      const amplitude = 0.1;
      final sigma = math.sqrt(amplitude * amplitude * 240 / (2 * math.pow(10, 1.5)));
      final signal = cw('CQ DE N0DEV N0DEV K', amplitude: amplitude);
      final stream = modem.track(700);
      final events = modem.feed(mix([signal, noise(signal.length, sigma)]));
      expect(heard(events, stream), 'CQ DE N0DEV N0DEV K');
    });

    // The operator's sensitivity: a station read at the kind's own least SNR
    // is under a raised one, and 0 is the kind's own again.
    test('reads nothing under a minimum SNR set above the station, and 0 restores its own', () {
      const amplitude = 0.1;
      final sigma = math.sqrt(amplitude * amplitude * 240 / (2 * math.pow(10, 1.5)));
      final signal = cw('CQ DE N0DEV N0DEV K', amplitude: amplitude);
      String heardAt(double minSnr) {
        final modem = Modem.offline('cw')..set('min_snr', minSnr);
        addTearDown(modem.close);
        final stream = modem.track(700);
        return heard(modem.feed(mix([signal, noise(signal.length, sigma)])), stream);
      }

      expect(heardAt(25), isEmpty);
      expect(heardAt(0), 'CQ DE N0DEV N0DEV K');
    });

    test('reads nothing from noise alone', () {
      final stream = modem.track(700);
      final events = modem.feed(noise(rate * 10, 0.05));
      expect(heard(events, stream), isEmpty);
      expect(events.whereType<ModemStreamEvent>().where((e) => e.state == ModemStreamState.locked), isEmpty);
    });

    // A stream's filter is what keeps a neighbour's keying out of its copy;
    // the noise is a receiver's, 30 dB under both in a stream's width, so
    // each station's key clicks fall where a receiver's would.
    test('two streams 300 Hz apart each read their own station', () {
      final low = modem.track(600);
      final high = modem.track(900);
      final sigma = math.sqrt(0.3 * 0.3 * 240 / (2 * 1000));
      final stations = mix([cw('CQ DE N0DEV K', hz: 600), cw('TEST K1ABC', hz: 900, wpm: 26)]);
      final events = modem.feed(mix([stations, noise(stations.length, sigma)]));
      expect(heard(events, low), 'CQ DE N0DEV K');
      expect(heard(events, high), 'TEST K1ABC');
    });

    test('says where each character began on the modem\'s timeline', () {
      final stream = modem.track(700);
      final events = modem.feed(cw('E', lead: 1.0));
      final first = events.whereType<ModemTextEvent>().firstWhere((e) => e.streamId == stream);
      // The decimator and the stream's filter delay the keying a few ms.
      expect(first.frame / rate, closeTo(1.0, 0.03));
      expect(first.monoMicros, isNull);
    });

    test('goes locked once it reads, and untracking says it is lost', () {
      final stream = modem.track(700);
      final events = modem.feed(cw('K'));
      modem.untrack(stream);
      final after = modem.feed(Float32List(480));
      final states = [...events, ...after].whereType<ModemStreamEvent>().where((e) => e.id == stream).map((e) => e.state).toList();
      expect(states, [ModemStreamState.acquiring, ModemStreamState.locked, ModemStreamState.lost]);
    });

    // Learnt as a mark, a tune-up's carrier would set the speed to the
    // slowest there is, and the call after it would read as nothing.
    test('takes a tune before the call for no mark', () {
      final stream = modem.track(700);
      final events = modem.feed(concat([Float32List(rate ~/ 2), carrier(2), cw('CQ CQ DE N0DEV')]));
      expect(heard(events, stream), 'CQ CQ DE N0DEV');
    });

    // A radio's codec carries its main receiver left and its sub receiver
    // right; the dial a stream's frequency comes from is the main one's.
    test("reads the left of two channels, the radio's main receiver", () {
      final main = cw('CQ DE N0DEV K');
      final sub = cw('TEST TEST TEST', wpm: 30);
      final stereo = Float32List(main.length * 2);
      for (var i = 0; i < main.length; i++) {
        stereo[i * 2] = main[i];
        stereo[i * 2 + 1] = i < sub.length ? sub[i] : 0;
      }
      final stream = modem.track(700);
      expect(heard(modem.feed(stereo, channels: 2), stream), 'CQ DE N0DEV K');
    });

    // GTK sets the locale from the desktop's, and C's %f then writes a
    // decimal comma, which JSON does not read: every event with a fraction
    // in it would be dropped, and the pane would read nothing.
    test('says what it heard in JSON whatever the locale writes numbers with', () {
      if (!useDecimalComma()) {
        markTestSkipped('no locale with a decimal comma on this machine');
        return;
      }
      final stream = modem.track(702.5);
      final events = modem.feed(cw('PARIS PARIS', wpm: 28, hz: 702.5));
      expect(heard(events, stream), 'PARIS PARIS');
      expect(events.whereType<ModemStreamEvent>().first.audioHz, 702.5);
    });

    test('refuses a parameter the kind does not have', () {
      expect(() => modem.set('baud', 45.45), throwsArgumentError);
      modem.set('wpm', 30);
    });
  });

  group('CW search', () {
    test('finds each station clear of the band and reads it on a stream of its own', () {
      final modem = Modem.offline('cw')..set('search', 4);
      addTearDown(modem.close);
      final stations = mix([cw('CQ CQ DE N0DEV N0DEV K', hz: 620), cw('CQ TEST K1ABC K1ABC', hz: 940, wpm: 24)]);
      final events = modem.feed(mix([stations, noise(stations.length, 0.01)]));
      final opened = {for (final e in events.whereType<ModemStreamEvent>()) e.id: e.audioHz};
      final near620 = opened.entries.where((e) => (e.value - 620).abs() < 30).map((e) => e.key).toList();
      final near940 = opened.entries.where((e) => (e.value - 940).abs() < 30).map((e) => e.key).toList();
      expect(near620, hasLength(1));
      expect(near940, hasLength(1));
      // The search needs half a second to find a station, so what it reads
      // starts a few characters in, and ends as sent.
      expect(heard(events, near620.single), endsWith('N0DEV N0DEV K'));
      expect(heard(events, near940.single), endsWith('K1ABC K1ABC'));
    });

    // A station keyed fast shows peaks beside its own, its keying's
    // sidebands, and a strong one shows them clear of the band: each read
    // on a stream of its own, one station shows as two or three, all
    // reading the same copy.
    for (final wpm in [20.0, 28.0, 35.0]) {
      test('shows one station keyed at ${wpm.round()} wpm as one stream', () {
        final modem = Modem.offline('cw')..set('search', 4);
        addTearDown(modem.close);
        final station = cw('CQ TEST PJ2ND PJ2ND TEST OK2GER 5NN 5NN TU PJ2ND TEST', hz: 600, wpm: wpm);
        final events = modem.feed(mix([station, noise(station.length, 0.01)]));
        final shown = events.whereType<ModemStreamEvent>().map((e) => e.id).toSet();
        expect(shown, hasLength(1));
        expect(heard(events, shown.single), endsWith('OK2GER 5NN 5NN TU PJ2ND TEST'));
      });
    }

    // A loud station's key clicks key a stream of their own beside it, a
    // mark at each of its edges: read, they are a line of fast Es and Is
    // in step with its copy.
    for (final off in [150.0, 400.0]) {
      test('reads nothing in a loud station\'s clicks ${off.round()} Hz from it', () {
        final modem = Modem.offline('cw')
          ..set('search', 4)
          ..set('wpm', 28);
        addTearDown(modem.close);
        const text = 'CQ TEST PJ2ND PJ2ND TEST OK2GER 5NN 5NN TU PJ2ND TEST CQ TEST PJ2ND';
        final air = mix([cw(text, hz: 700, wpm: 28, amplitude: 0.3), clicks(text, hz: 700 + off, wpm: 28)]);
        final events = modem.feed(mix([air, noise(air.length, 0.001)]));
        // Nothing shown, not even provisionally while the stream is judged.
        final said = events.whereType<ModemTextEvent>().where((e) => e.text.trim().isNotEmpty).map((e) => e.streamId).toSet();
        final where = {for (final e in events.whereType<ModemStreamEvent>()) e.id: e.audioHz};
        expect(said.map((id) => where[id]), [closeTo(700, 15)]);
        expect(heard(events, said.single), endsWith('TU PJ2ND TEST CQ TEST PJ2ND'));
        // Every stream it said it found, it says it lost once the band goes
        // quiet: one closed unsaid stays on the Signals pane for good.
        final after = [...events, ...modem.feed(noise(rate * 20, 0.001, seed: 2))];
        final lost = after.whereType<ModemStreamEvent>().where((e) => e.state == ModemStreamState.lost).map((e) => e.id).toSet();
        expect(after.whereType<ModemStreamEvent>().map((e) => e.id).toSet().difference(lost), isEmpty);
      });
    }

    // A caller answers the loud station beside it in turn, never keying on
    // its edges: judged as its clicks, it goes unread. Its stream stays open
    // when the loud station comes back, and must not read its clicks then,
    // nor keep the few it heard before the search found the loud station
    // again: that one's stream, idle while the caller sent, hears only the
    // caller's own faint clicks, and closed on them it must open again.
    // At 40 wpm the caller's dots are as short as clicks, and a 5 is five.
    for (final (text, wpm) in [('DL1ABC DL1ABC', 24.0), ('DL1ABC 5NN', 40.0)]) {
      test('reads a weak caller 150 Hz from a loud station it answers at ${wpm.round()} wpm, and none of its clicks', () {
        final modem = Modem.offline('cw')
          ..set('search', 4)
          ..set('wpm', 28);
        addTearDown(modem.close);
        final run = cw('CQ TEST PJ2ND PJ2ND TEST', hz: 700, wpm: 28, amplitude: 0.3);
        final call = cw(text, hz: 850, wpm: wpm, amplitude: 0.01, lead: run.length / rate + 0.3);
        final reply = cw('DL1ABC 5NN 15', hz: 700, wpm: 28, amplitude: 0.3, lead: call.length / rate + 0.3);
        final air = mix([run, call, reply]);
        final events = modem.feed(mix([air, noise(air.length, 0.001)]));
        final caller = events.whereType<ModemStreamEvent>().where((e) => (e.audioHz - 850).abs() < 15).map((e) => e.id).toSet();
        expect(caller, hasLength(1));
        // The search takes half a second to find the caller.
        expect(heard(events, caller.single), endsWith(text.substring(2)));
        final loud = events.whereType<ModemStreamEvent>().where((e) => (e.audioHz - 700).abs() < 15).map((e) => e.id).toSet();
        expect(loud.map((id) => heard(events, id)), allOf(contains(endsWith('5NN 15')), everyElement(isNot(contains(RegExp('[EIS5]{3}'))))));
      });
    }

    // A weak station sending under the loud one starts some marks on its
    // edges by chance, its dots too long to be clicks: judged by its edges
    // alone, its stream closes over and over and reads nothing.
    test('reads a weak station 250 Hz from a loud one sending at the same time', () {
      final modem = Modem.offline('cw')
        ..set('search', 4)
        ..set('wpm', 28);
      addTearDown(modem.close);
      const text = 'CQ TEST PJ2ND PJ2ND TEST OK2GER 5NN 5NN TU PJ2ND TEST CQ TEST PJ2ND';
      final air = mix([cw(text, hz: 700, wpm: 28), cw('CQ CQ DE DL1ABC DL1ABC K CQ CQ DE DL1ABC DL1ABC K', hz: 950, wpm: 22, amplitude: 0.01, lead: 0.8)]);
      final events = modem.feed(mix([air, noise(air.length, 0.001)]));
      final weak = events.whereType<ModemStreamEvent>().where((e) => (e.audioHz - 950).abs() < 15).map((e) => e.id).toSet();
      expect(weak, hasLength(1));
      expect(heard(events, weak.single), endsWith('K CQ CQ DE DL1ABC DL1ABC K'));
    });

    // A pile-up's callers sit 30 Hz from the station they call, and the two
    // take turns. Each stream must hear its own: one 100 Hz wide hears both
    // and reads them as one, and an idle station's stream keys its
    // neighbour.
    for (final apart in [30.0, 50.0]) {
      test('reads two stations ${apart.round()} Hz apart taking turns, each on a stream of its own', () {
        final modem = Modem.offline('cw')..set('search', 4);
        addTearDown(modem.close);
        final air = concat([
          cw('CQ TEST PJ2ND PJ2ND TEST', hz: 600, wpm: 26, amplitude: 0.2, tail: 0.3),
          cw('OK2GER OK2GER', hz: 600 + apart, wpm: 30, amplitude: 0.15, lead: 0.3, tail: 0.3),
          cw('OK2GER 5NN TEST', hz: 600, wpm: 26, amplitude: 0.2, lead: 0.2, tail: 0.3),
          cw('TU 5NN K1ABC', hz: 600 + apart, wpm: 30, amplitude: 0.15, lead: 0.3, tail: 2),
        ]);
        final events = modem.feed(mix([air, noise(air.length, 0.01)]));
        final where = {for (final e in events.whereType<ModemStreamEvent>().where((e) => e.state != ModemStreamState.lost)) e.id: e.audioHz};
        final low = where.entries.where((e) => (e.value - 600).abs() < 10).map((e) => e.key).toSet();
        final high = where.entries.where((e) => (e.value - 600 - apart).abs() < 10).map((e) => e.key).toSet();
        expect(low, hasLength(1));
        expect(high, hasLength(1));
        // The search takes half a second to find a station: until it has,
        // its first characters go unread, or read on its neighbour's stream.
        final lowText = heard(events, low.single), highText = heard(events, high.single);
        expect(lowText, allOf(contains('PJ2ND PJ2ND TEST'), endsWith('OK2GER 5NN TEST'), isNot(contains('OK2GER OK2GER')), isNot(contains('K1ABC'))));
        expect(highText, allOf(endsWith('OK2GER TU 5NN K1ABC'), isNot(contains('TEST'))));
      });
    }

    // The dial moved under the stations: each is heard at a new pitch, and
    // a stream left where it was hears nothing while the search opens
    // another on its station, its copy lost between the two.
    test('moves its streams with a shift, and loses one moved out of its range', () {
      final modem = Modem.offline('cw')..set('search', 4);
      addTearDown(modem.close);
      final before = modem.feed(cw('CQ TEST N0DEV', hz: 747, tail: 0.2));
      final id = before.whereType<ModemStreamEvent>().firstWhere((e) => (e.audioHz - 747).abs() < 15).id;
      modem.set('shift', -100);
      final moved = modem.feed(cw('CQ TEST N0DEV', hz: 647, lead: 0, tail: 0.2));
      expect(moved.whereType<ModemStreamEvent>().where((e) => e.id == id).first.audioHz, closeTo(647, 15));
      expect(moved.whereType<ModemStreamEvent>().where((e) => e.id != id && e.state != ModemStreamState.lost), isEmpty, reason: 'no second stream on it');
      expect(heard(moved, id), contains('TEST N0DEV'));
      modem.set('shift', -200);
      final again = modem.feed(Float32List(rate ~/ 10));
      expect(again.whereType<ModemStreamEvent>().where((e) => e.id == id).last.audioHz, closeTo(447, 15));
      modem.set('shift', -200);
      final gone = modem.feed(Float32List(rate ~/ 10));
      // Lost where the move took it, out of range: tuned away, not gone quiet.
      expect(
        gone.whereType<ModemStreamEvent>().where((e) => e.id == id).last,
        isA<ModemStreamEvent>().having((e) => e.state, 'state', ModemStreamState.lost).having((e) => e.audioHz, 'audioHz', closeTo(247, 15)),
      );
    });

    // Turned off, the search stops filling its window: turned on again, it
    // must not find what was heard when it last ran.
    test('turned on again, finds nothing from before it was turned off', () {
      final modem = Modem.offline('cw')..set('search', 4);
      addTearDown(modem.close);
      modem.feed(carrier(1, hz: 800));
      modem.set('search', 0);
      modem.feed(Float32List(rate * 2));
      modem.set('search', 4);
      final events = modem.feed(Float32List(rate));
      expect(events.whereType<ModemStreamEvent>().where((e) => e.state != ModemStreamState.lost), isEmpty);
    });

    test('opens nothing on noise', () {
      final modem = Modem.offline('cw')..set('search', 4);
      addTearDown(modem.close);
      final events = modem.feed(noise(rate * 5, 0.05));
      expect(events.whereType<ModemStreamEvent>(), isEmpty);
    });
  });

  group('RTTY on a tracked mark', () {
    late Modem modem;
    setUp(() => modem = Modem.offline('rtty'));
    tearDown(() => modem.close());

    test('reads clean RTTY at its mark', () {
      final stream = modem.track(2125);
      final events = modem.feed(rtty('CQ CQ DE N0DEV N0DEV K'));
      expect(heard(events, stream), 'CQ CQ DE N0DEV N0DEV K');
    });

    // A space shifts back to letters at the receiver; a sender that knows
    // it shifts again for the figures after one, and a receiver that did
    // not would read the serial as letters.
    test('reads figures, back to letters at each space, and new lines', () {
      final stream = modem.track(2125);
      final events = modem.feed(rtty('K1ABC 599 001 001\nTU N0DEV'));
      expect(heard(events, stream), 'K1ABC 599 001 001\nTU N0DEV');
    });

    // On an upper sideband the mark is the higher tone: read the lower
    // way, every bit inverts and nothing frames.
    test('reads its space under its mark once told the sideband reverses them', () {
      final signal = rtty('CQ TEST N0DEV', reverse: true);
      final plain = modem.track(2125);
      expect(heard(modem.feed(signal), plain), isNot('CQ TEST N0DEV'));
      modem.set('reverse', 1);
      final reversed = modem.track(2125);
      expect(heard(modem.feed(signal), reversed), 'CQ TEST N0DEV');
    });

    // 12 dB in the stream's 250 Hz is about 2 dB in a 2.5 kHz receiver
    // passband: a signal plainly heard, which must read as clean copy. Over
    // several noises, since the trap is chance: noise that frames as the
    // station keys up, its last bits the station's mark, reads as a
    // character before the first.
    test('reads through noise at 12 dB in its width, from its first character', () {
      const amplitude = 0.1;
      final sigma = math.sqrt(amplitude * amplitude / 2 * 24000 / 250 / math.pow(10, 1.2));
      final signal = rtty('CQ TEST DE N0DEV N0DEV TEST', amplitude: amplitude);
      for (var seed = 1; seed <= 8; seed++) {
        final modem = Modem.offline('rtty');
        addTearDown(modem.close);
        final stream = modem.track(2125);
        final events = modem.feed(mix([signal, noise(signal.length, sigma, seed: seed)]));
        expect(heard(events, stream), 'CQ TEST DE N0DEV N0DEV TEST', reason: 'noise $seed');
      }
    });

    // The operator's sensitivity, as in CW: a station read at the kind's own
    // least SNR is under a raised one, and 0 is the kind's own again.
    test('reads nothing under a minimum SNR set above the station, and 0 restores its own', () {
      const amplitude = 0.1;
      final sigma = math.sqrt(amplitude * amplitude / 2 * 24000 / 250 / math.pow(10, 1.2));
      final signal = rtty('CQ TEST DE N0DEV N0DEV TEST', amplitude: amplitude);
      String heardAt(double minSnr) {
        final modem = Modem.offline('rtty')..set('min_snr', minSnr);
        addTearDown(modem.close);
        final stream = modem.track(2125);
        return heard(modem.feed(mix([signal, noise(signal.length, sigma)])), stream);
      }

      expect(heardAt(30), isEmpty);
      expect(heardAt(0), 'CQ TEST DE N0DEV N0DEV TEST');
    });

    test('reads nothing from noise alone', () {
      final stream = modem.track(2125);
      final events = modem.feed(noise(rate * 10, 0.05));
      expect(heard(events, stream), isEmpty);
      expect(events.whereType<ModemStreamEvent>().where((e) => e.state == ModemStreamState.locked), isEmpty);
    });

    // A steady mark is a station idling, or a carrier: no start bit, so
    // no text, however long it lasts.
    test('reads nothing from a steady tone on its mark', () {
      final stream = modem.track(2125);
      final events = modem.feed(mix([carrier(5, hz: 2125), noise(rate * 5, 0.01)]));
      expect(heard(events, stream), isEmpty);
    });

    // A contest's stations sit a few hundred hertz apart: each stream's
    // filters keep its neighbour's tones out of its copy.
    test('two streams 325 Hz apart each read their own station', () {
      final low = modem.track(1800);
      final high = modem.track(2125);
      final stations = mix([rtty('CQ TEST N0DEV N0DEV', mark: 1800), rtty('K1ABC 599 001', mark: 2125, lead: 0.8), noise(rate * 7, 0.01)]);
      final events = modem.feed(stations);
      expect(heard(events, low), 'CQ TEST N0DEV N0DEV');
      expect(heard(events, high), 'K1ABC 599 001');
    });

    test("says where each character began on the modem's timeline", () {
      final stream = modem.track(2125);
      final events = modem.feed(rtty('TEST', lead: 1.0));
      final first = events.whereType<ModemTextEvent>().firstWhere((e) => e.streamId == stream);
      // The T's start bit follows a quarter second of mark and the LTRS
      // before it, 7.5 bits; the filters delay its edge a few ms.
      expect(first.frame / rate, closeTo(1.25 + 7.5 / 45.45, 0.015));
    });

    test('goes locked once it reads, with its figures, and untracking says it is lost', () {
      final stream = modem.track(2125);
      final events = modem.feed(rtty('CQ TEST N0DEV'));
      modem.untrack(stream);
      final after = modem.feed(Float32List(480));
      final states = [...events, ...after].whereType<ModemStreamEvent>().where((e) => e.id == stream).toList();
      expect(states.map((e) => e.state).toSet().toList(), [ModemStreamState.acquiring, ModemStreamState.locked, ModemStreamState.lost]);
      expect(states.firstWhere((e) => e.state == ModemStreamState.locked).snrDb, greaterThan(20));
      final text = events.whereType<ModemTextEvent>().first;
      expect(text.confidence, greaterThan(0.8));
      expect(text.wpm, isNull);
    });

    test('refuses a parameter the kind does not have', () {
      expect(() => modem.set('baud', 75), throwsArgumentError);
      expect(() => modem.set('wpm', 30), throwsArgumentError);
      modem.set('reverse', 1);
    });
  });

  group('RTTY search', () {
    test('finds each station and reads it on a stream of its own, at its mark', () {
      final modem = Modem.offline('rtty')..set('search', 4);
      addTearDown(modem.close);
      final events = modem.feed(
        mix([rtty('CQ TEST N0DEV N0DEV N0DEV TEST', mark: 1450), rtty('CQ TEST K1ABC K1ABC K1ABC TEST', mark: 2125, amplitude: 0.15), noise(rate * 9, 0.01)]),
      );
      final opened = {for (final e in events.whereType<ModemStreamEvent>()) e.id: e.audioHz};
      final near1450 = opened.entries.where((e) => (e.value - 1450).abs() < 15).map((e) => e.key).toList();
      final near2125 = opened.entries.where((e) => (e.value - 2125).abs() < 15).map((e) => e.key).toList();
      expect(near1450, hasLength(1));
      expect(near2125, hasLength(1));
      expect(opened, hasLength(2));
      // The search needs half a second to find a station, so what it reads
      // starts a few characters in, and ends as sent.
      expect(heard(events, near1450.single), endsWith('N0DEV N0DEV TEST'));
      expect(heard(events, near2125.single), endsWith('K1ABC K1ABC TEST'));
    });

    // Two marks nearer than a stream's filters are wide are read through
    // each other's: one stream reads what can be read there, and a second
    // beside it would read the same tones twice, or garble both.
    test('opens one stream on two stations 45 Hz apart, nearer than its filters can part', () {
      final modem = Modem.offline('rtty')..set('search', 4);
      addTearDown(modem.close);
      final events = modem.feed(
        mix([
          rtty('CQ TEST N0DEV N0DEV N0DEV TEST', mark: 1500),
          rtty('CQ TEST K1ABC K1ABC K1ABC', mark: 1545, amplitude: 0.2, lead: 0.7),
          noise(rate * 8, 0.005),
        ]),
      );
      expect(events.whereType<ModemStreamEvent>().map((e) => e.id).toSet(), hasLength(1));
    });

    test('names a reversed station by its mark, the higher tone', () {
      final modem = Modem.offline('rtty')
        ..set('reverse', 1)
        ..set('search', 4);
      addTearDown(modem.close);
      final events = modem.feed(mix([rtty('CQ TEST N0DEV N0DEV N0DEV', reverse: true), noise(rate * 6, 0.01)]));
      final opened = events.whereType<ModemStreamEvent>().toList();
      expect(opened.map((e) => e.id).toSet(), hasLength(1));
      expect(opened.first.audioHz, closeTo(2125, 15));
      expect(heard(events, opened.first.id), endsWith('N0DEV N0DEV'));
    });

    test('opens nothing on noise', () {
      final modem = Modem.offline('rtty')..set('search', 4);
      addTearDown(modem.close);
      expect(modem.feed(noise(rate * 5, 0.05)).whereType<ModemStreamEvent>(), isEmpty);
    });

    // In a radio's 500 Hz RTTY filter, the noise stands far over the median
    // of a search that spans the whole passband, everywhere a shift apart:
    // only the valley between a station's tones tells one from it.
    test("opens nothing on the noise in a radio's narrow filter", () {
      final modem = Modem.offline('rtty')..set('search', 4);
      addTearDown(modem.close);
      final events = modem.feed(mix([bandNoise(rate * 5, 1960, 2460, 0.05), noise(rate * 5, 0.0005)]));
      expect(events.whereType<ModemStreamEvent>(), isEmpty);
    });

    test('opens nothing on a single carrier', () {
      final modem = Modem.offline('rtty')..set('search', 4);
      addTearDown(modem.close);
      expect(modem.feed(mix([carrier(4, hz: 1500), noise(rate * 4, 0.01)])).whereType<ModemStreamEvent>(), isEmpty);
    });
  });

  group('a modem on an engine', () {
    late AudioEngine engine;
    setUp(() => engine = AudioEngine());
    tearDown(() => engine.close());

    Future<List<ModemEvent>> collect(Modem modem, bool Function(List<ModemEvent>) until) async {
      final events = <ModemEvent>[];
      final done = Completer<void>();
      final sub = modem.events.listen((e) {
        events.add(e);
        if (!done.isCompleted && until(events)) done.complete();
      });
      await done.future.timeout(const Duration(seconds: 10));
      await sub.cancel();
      return events;
    }

    test('reads a source through its tap, on its own thread, with times on the engine clock', () async {
      final source = engine.addPushed();
      final modem = engine.openModem(source, 'cw');
      final stream = modem.track(700);
      final before = AudioEngine.nowMicros();
      final signal = cw('CQ DE N0DEV K');
      final heardAll = collect(modem, (events) => heard(events, stream) == 'CQ DE N0DEV K');
      // 10 ms packets, as a receiver's thread pushes them, at five times
      // real time: the tap holds seconds, not the whole recording.
      for (var at = 0; at < signal.length; at += 480) {
        source.push(Float32List.sublistView(signal, at, math.min(at + 480, signal.length)));
        if (at % 4800 == 0) await Future<void>.delayed(const Duration(milliseconds: 20));
      }
      final events = await heardAll;
      final first = events.whereType<ModemTextEvent>().first;
      expect(first.monoMicros, isNotNull);
      expect(first.monoMicros!, greaterThanOrEqualTo(before - 1e6));
      expect(first.monoMicros!, lessThanOrEqualTo(AudioEngine.nowMicros()));
    });

    // A reader that falls behind loses what its tap could not hold. What it
    // reads after the loss is later by what was lost, and what it read
    // before it is not: a splice would put the station's text early, and
    // the loss counted ahead of the frames before it would put those late.
    test('counts what its tap lost on its timeline, where it was lost', () async {
      final source = engine.addPushed();
      final modem = engine.openModem(source, 'cw');
      final stream = modem.track(700);
      final heardAll = collect(modem, (events) => heard(events, stream).endsWith('N0DEV K'));
      // Fifteen seconds at once: more than any tap holds, since the engine
      // makes none over ten (halo_audio_engine_add_tap). One that fitted
      // would lose nothing, and the times below would hold however the loss
      // is counted.
      final before = Float32List(rate * 15)..setAll(0, cw('TEST', tail: 0));
      source.push(before);
      final after = cw('CQ DE N0DEV K');
      for (var at = 0; at < after.length; at += 480) {
        source.push(Float32List.sublistView(after, at, math.min(at + 480, after.length)));
        if (at % 4800 == 0) await Future<void>.delayed(const Duration(milliseconds: 20));
      }
      final texts = (await heardAll).whereType<ModemTextEvent>().where((e) => e.streamId == stream && e.text != ' ').toList();
      expect(texts.first.text, 'T');
      expect(texts.first.frame / rate, closeTo(0.5, 0.03));
      final c = texts.firstWhere((e) => e.text == 'C');
      expect(c.frame / rate, closeTo(15.5, 0.03));
    });

    test('says it stopped when its source closes', () async {
      final source = engine.addPushed();
      final modem = engine.openModem(source, 'cw');
      source.close();
      final events = await collect(modem, (events) => events.any((e) => e is ModemStoppedEvent));
      expect((events.last as ModemStoppedEvent).reason, 'source');
    });

    // The natural answer to a stop is to close the modem, from the listener
    // that heard it.
    test('may be closed by a listener to its own events', () async {
      final source = engine.addPushed();
      final modem = engine.openModem(source, 'cw');
      final closed = Completer<void>();
      modem.events.listen((event) {
        if (event is ModemStoppedEvent) modem.close();
      }, onDone: closed.complete);
      source.close();
      await closed.future.timeout(const Duration(seconds: 10));
      expect(modem.isClosed, isTrue);
    });

    // Its thread reads the engine's tap: freed first, the engine would be
    // read after it was gone.
    test('is closed with its engine', () {
      final source = engine.addPushed();
      final modem = engine.openModem(source, 'cw');
      engine.close();
      expect(modem.isClosed, isTrue);
    });

    test('refuses a kind there is none of', () {
      final source = engine.addPushed();
      expect(() => engine.openModem(source, 'olivia'), throwsA(isA<HaloAudioException>()));
    });
  });
}
