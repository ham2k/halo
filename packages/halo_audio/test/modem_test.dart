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
};

/// Keying for [text] at [wpm]: on/off runs in dots, standard spacing.
List<(bool, int)> _keying(String text) {
  final runs = <(bool, int)>[];
  final words = text.split(' ');
  for (var w = 0; w < words.length; w++) {
    final chars = words[w].split('');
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
Float32List cw(String text, {double hz = 700, double wpm = 20, double amplitude = 0.3, double lead = 0.5, double tail = 1.5}) {
  final dot = (1.2 / wpm * rate).round();
  final runs = _keying(text);
  final keyed = runs.fold(0, (sum, r) => sum + r.$2) * dot;
  final total = ((lead + tail) * rate).round() + keyed;
  final out = Float32List(total);
  final edge = (0.005 * rate).round();
  var at = (lead * rate).round();
  for (final (on, dots) in runs) {
    final length = dots * dot;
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

/// The text heard on [stream], segments in order, without the word space
/// that ends it.
String heard(List<ModemEvent> events, int stream) =>
    events.whereType<ModemTextEvent>().where((e) => e.streamId == stream).map((e) => e.text).join().trimRight();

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

    test('learns a slow one too', () {
      final stream = modem.track(700);
      final events = modem.feed(cw('QRL? DE N0DEV', wpm: 12));
      expect(heard(events, stream), 'QRL? DE N0DEV');
    });

    test('reports the speed it reads', () {
      final stream = modem.track(700);
      final events = modem.feed(cw('PARIS PARIS PARIS', wpm: 28));
      final wpm = events.whereType<ModemTextEvent>().where((e) => e.streamId == stream && e.text != ' ').last.wpm!;
      expect(wpm, closeTo(28, 2.5));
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
      final events = modem.feed(mix([cw('CQ CQ DE N0DEV N0DEV K', hz: 620), cw('CQ TEST K1ABC K1ABC', hz: 940, wpm: 24), noise(rate * 9, 0.01)]));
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

    // Each stream follows the peak nearest it alone: drawn to every peak
    // near it, one stream settles between two close stations, and the
    // weaker never gets its own.
    test('opens a stream on each of two stations 50 Hz apart', () {
      final modem = Modem.offline('cw')..set('search', 4);
      addTearDown(modem.close);
      final events = modem.feed(mix([carrier(3, hz: 600), carrier(3, hz: 650, amplitude: 0.2), noise(rate * 3, 0.01)]));
      final where = {for (final e in events.whereType<ModemStreamEvent>().where((e) => e.state != ModemStreamState.lost)) e.id: e.audioHz};
      expect(where.values.where((hz) => (hz - 600).abs() < 10), hasLength(1));
      expect(where.values.where((hz) => (hz - 650).abs() < 10), hasLength(1));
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
      // Seven seconds at once: more than the tap holds.
      final before = Float32List(rate * 7)..setAll(0, cw('TEST', tail: 0));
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
      expect(c.frame / rate, closeTo(7.5, 0.03));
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
