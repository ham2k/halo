// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The CW and RTTY skimmers (docs/design/modems.md § 10): an SDR's IQ made
// here, stations keyed at known offsets from its centre, so each test names
// the text it must read and the radio frequency it must read it at.

import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart';

const _morse = {
  'A': '.-', 'B': '-...', 'C': '-.-.', 'D': '-..', 'E': '.', 'F': '..-.', 'G': '--.', 'H': '....', 'I': '..', 'J': '.---', //
  'K': '-.-', 'L': '.-..', 'M': '--', 'N': '-.', 'O': '---', 'P': '.--.', 'Q': '--.-', 'R': '.-.', 'S': '...', 'T': '-', //
  'U': '..-', 'V': '...-', 'W': '.--', 'X': '-..-', 'Y': '-.--', 'Z': '--..', '0': '-----', '1': '.----', '2': '..---', //
  '3': '...--', '4': '....-', '5': '.....', '6': '-....', '7': '--...', '8': '---..', '9': '----.', '/': '-..-.', '?': '..--..',
};

const iqRate = 96000;
const center = 7030000.0;

/// A station sending [text] at [offsetHz] from the IQ's centre, [wpm], with
/// [lead] seconds before it; raised-cosine edges [edge] seconds long.
class Station {
  const Station(this.text, this.offsetHz, {this.wpm = 22, this.amplitude = 0.1, this.lead = 0.5, this.edge = 0.005});

  final String text;
  final double offsetHz;
  final double wpm;
  final double amplitude;
  final double lead;
  final double edge;
}

/// The keying of [text]: on and off runs, in dots.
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

/// [seconds] of IQ at [rate] holding [stations] and complex noise of [sigma] in each of I and Q.
Float32List band(List<Station> stations, double seconds, {double sigma = 0.002, int seed = 1, int rate = iqRate}) {
  final frames = (seconds * rate).round();
  final out = Float32List(frames * 2);
  final random = math.Random(seed);
  for (var i = 0; i < frames; i++) {
    final u = 1 - random.nextDouble(), v = random.nextDouble();
    final r = sigma * math.sqrt(-2 * math.log(u));
    out[2 * i] = r * math.cos(2 * math.pi * v);
    out[2 * i + 1] = r * math.sin(2 * math.pi * v);
  }
  for (final s in stations) {
    final edge = math.max(1, (s.edge * rate).round());
    final dot = (1.2 / s.wpm * rate).round();
    var at = (s.lead * rate).round();
    for (final (on, dots) in _keying(s.text)) {
      final length = dots * dot;
      if (on) {
        for (var i = 0; i < length && at + i < frames; i++) {
          final shape = i < edge
              ? 0.5 - 0.5 * math.cos(math.pi * i / edge)
              : i >= length - edge
              ? 0.5 - 0.5 * math.cos(math.pi * (length - i) / edge)
              : 1.0;
          final phase = 2 * math.pi * s.offsetHz * (at + i) / rate;
          out[2 * (at + i)] += s.amplitude * shape * math.cos(phase);
          out[2 * (at + i) + 1] += s.amplitude * shape * math.sin(phase);
        }
      }
      at += length;
    }
  }
  return out;
}

/// Lightning crashes added to [iq], [perSecond] on average: each a sferic,
/// a train of 10 to 70 impulses of white noise 20 to 50 us long over 5 to
/// 30 ms, dying away from [peak] in each of I and Q.
void addCrashes(Float32List iq, double perSecond, double peak, {int seed = 7, int rate = iqRate}) {
  final random = math.Random(seed);
  double gauss() => math.sqrt(-2 * math.log(1 - random.nextDouble())) * math.cos(2 * math.pi * random.nextDouble());
  final frames = iq.length ~/ 2;
  for (var t = 0.0; ;) {
    t += -math.log(1 - random.nextDouble()) / perSecond;
    final at = (t * rate).round();
    if (at >= frames) return;
    final span = (0.005 + 0.025 * random.nextDouble()) * rate;
    final impulses = 10 + random.nextInt(60);
    for (var p = 0; p < impulses; p++) {
      final start = at + (random.nextDouble() * span).round();
      final length = (0.00002 + 0.00003 * random.nextDouble()) * rate;
      final top = peak * (0.2 + random.nextDouble()) * math.exp(-3 * (start - at) / span);
      for (var i = 0; i < length && start + i < frames; i++) {
        iq[2 * (start + i)] += top * gauss();
        iq[2 * (start + i) + 1] += top * gauss();
      }
    }
  }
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

/// [text] in ITA2, shifting as a sender does that unshifts on a space.
List<int> _ita2(String text) {
  final codes = [31];
  var figures = false;
  for (final c in text.split('')) {
    if (c == ' ') {
      codes.add(4);
      figures = false;
      continue;
    }
    final letter = _letters.indexOf(c);
    if (letter > 0) {
      if (figures) codes.add(31);
      figures = false;
      codes.add(letter);
    } else {
      if (!figures) codes.add(27);
      figures = true;
      codes.add(_figures.indexOf(c));
    }
  }
  return codes;
}

/// [text] as RTTY, 45.45 baud and 170 Hz shift, its mark (the higher tone
/// on the air) at [markHz] from the IQ's centre, added to [iq]: [lead]
/// seconds in, a quarter second of mark first and a tenth after.
void addRtty(Float32List iq, String text, double markHz, {double amplitude = 0.1, double lead = 0.5}) {
  const bit = iqRate / 45.45;
  final keying = <(bool, double)>[(true, 0.25 * iqRate)];
  for (final code in _ita2(text)) {
    keying.add((false, bit));
    for (var b = 0; b < 5; b++) {
      keying.add(((code >> b) & 1 == 1, bit));
    }
    keying.add((true, 1.5 * bit));
  }
  keying.add((true, 0.1 * iqRate));
  final from = (lead * iqRate).round();
  var phase = 0.0, at = 0.0;
  for (final (isMark, length) in keying) {
    final end = at + length;
    final step = 2 * math.pi * (isMark ? markHz : markHz - 170) / iqRate;
    for (var i = at.round(); i < end.round() && from + i < iq.length ~/ 2; i++) {
      iq[2 * (from + i)] += amplitude * math.cos(phase);
      iq[2 * (from + i) + 1] += amplitude * math.sin(phase);
      phase += step;
    }
    at = end;
  }
}

/// The streams still open, by id: where each was last said to be.
Map<int, double> where(List<ModemEvent> events) {
  final at = <int, double>{};
  for (final e in events.whereType<ModemStreamEvent>()) {
    if (e.state == ModemStreamState.lost) {
      at.remove(e.id);
    } else {
      at[e.id] = e.audioHz;
    }
  }
  return at;
}

/// Every stream ever opened near [hz], by id.
List<int> opened(List<ModemEvent> events, double hz, {double within = 20}) => {
  for (final e in events.whereType<ModemStreamEvent>())
    if ((e.audioHz - hz).abs() < within) e.id,
}.toList();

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

  test('reads each station across the band on a stream of its own, at its radio frequency', () {
    final modem = Modem.offlineIq('cwskim');
    addTearDown(modem.close);
    final events = modem.feedIq(
      band([
        const Station('CQ CQ DE N0DEV N0DEV K', 5000),
        const Station('CQ TEST K1ABC K1ABC', -12000, wpm: 28),
        const Station('TEST W2XYZ W2XYZ', 21500, wpm: 18, amplitude: 0.05),
      ], 17),
      rate: iqRate,
      centerHz: center,
    );
    for (final (offset, ends) in [(5000.0, 'N0DEV N0DEV K'), (-12000.0, 'K1ABC K1ABC'), (21500.0, 'W2XYZ W2XYZ')]) {
      final ids = opened(events, center + offset);
      expect(ids, hasLength(1), reason: 'one stream at ${center + offset}');
      // The search needs half a second to find a station, so what it reads
      // starts a few characters in, and ends as sent.
      expect(heard(events, ids.single), endsWith(ends));
    }
  });

  // A skimmer of a contest's band can be asked for a part of it: what lies
  // outside the range is another reader's.
  test('reads only the range it is set to', () {
    final modem = Modem.offlineIq('cwskim')
      ..set('from', center)
      ..set('to', center + 15000);
    addTearDown(modem.close);
    final events = modem.feedIq(band([const Station('CQ DE N0DEV K', 5000), const Station('CQ DE K1ABC K', -12000)], 6), rate: iqRate, centerHz: center);
    expect(opened(events, center + 5000), hasLength(1));
    expect(opened(events, center - 12000), isEmpty);
  });

  // A narrow range is read at a lower rate than the IQ's: a station just
  // past it must not fold back in through the decimating filter's skirt,
  // and be read inside it on a frequency where nobody is.
  test('a station just past the range is not read inside it', () {
    final modem = Modem.offlineIq('cwskim')
      ..set('from', center)
      ..set('to', center + 15000);
    addTearDown(modem.close);
    final events = modem.feedIq(band([const Station('CQ DE N0DEV K', 24500)], 5), rate: iqRate, centerHz: center);
    expect(events.whereType<ModemStreamEvent>(), isEmpty);
  });

  // Halved to 48 kHz around the range's middle, the IQ's far edge lands
  // 2.5 kHz under it, at +5 kHz on the air: only the half-band filter keeps
  // a station there out. The station inside the range shows the halving
  // still reads.
  test('a station at the IQ\'s far edge does not fold into a narrow range', () {
    final modem = Modem.offlineIq('cwskim')
      ..set('from', center)
      ..set('to', center + 15000);
    addTearDown(modem.close);
    final events = modem.feedIq(band([const Station('CQ DE N0DEV K', -43000), const Station('CQ DE K1ABC K', 12000)], 5), rate: iqRate, centerHz: center);
    expect(opened(events, center + 12000), hasLength(1));
    expect(opened(events, center + 5000, within: 100), isEmpty);
  });

  // At 150 kHz a channel runs at 9375 Hz, and is brought to 8 kHz from
  // there: a station 1375 Hz off a channel lands on its middle unless the
  // channel is narrowed before it is brought down, and a weak station
  // beside a strong one is buried under its neighbour.
  test('reads a weak station beside a strong one, where bringing its channel to 8 kHz would fold the strong one onto it', () {
    const rate = 150000;
    final modem = Modem.offlineIq('cwskim');
    addTearDown(modem.close);
    final events = modem.feedIq(
      band([const Station('TEST K1ABC K1ABC', 10000, amplitude: 0.5), const Station('CQ DE N0DEV N0DEV K', 11375, amplitude: 0.008)], 12, rate: rate),
      rate: rate,
      centerHz: center,
    );
    final ids = opened(events, center + 11375);
    expect(ids, hasLength(1));
    expect(heard(events, ids.single), endsWith('N0DEV K'));
  });

  // Two signals closer than a channel's reach are one to the search: a
  // second channel there would read the same keying twice.
  test('opens one stream for two signals closer than 60 Hz', () {
    final modem = Modem.offlineIq('cwskim');
    addTearDown(modem.close);
    final events = modem.feedIq(band([const Station('CQ DE N0DEV K', 5000), const Station('CQ DE N0DEV K', 5055)], 5), rate: iqRate, centerHz: center);
    expect(opened(events, center + 5027, within: 100), hasLength(1));
  });

  // A loud station's keying puts sidebands either side of it, peaks clear
  // of the band's floor: hundreds of Hz off for a shaped key, kilohertz
  // off for a hard one. A channel on one reads a line of Es and Is in step
  // with the station's copy, and a hard key fills every channel there is.
  for (final (wpm, amplitude, edge) in [(22.0, 0.5, 0.005), (35.0, 1.0, 0.005), (25.0, 0.2, 0.0001), (25.0, 1.0, 0.0001)]) {
    test('opens no stream on a loud station\'s keying sidebands, at $wpm wpm, $amplitude, ${edge * 1000} ms edges', () {
      final modem = Modem.offlineIq('cwskim');
      addTearDown(modem.close);
      const text = 'CQ CQ DE N0DEV N0DEV K TEST N0DEV CQ CQ DE N0DEV N0DEV K';
      final events = modem.feedIq(
        band([Station(text, 5000, wpm: wpm, amplitude: amplitude, edge: edge)], 14),
        rate: iqRate,
        centerHz: center,
      );
      final ids = events.whereType<ModemStreamEvent>().map((e) => e.id).toSet();
      expect(ids.map((id) => where(events)[id] ?? 0).map((hz) => hz - center), [closeTo(5000, 20)]);
      expect(heard(events, ids.single), contains('DE N0DEV N0DEV K TEST'));
    });
  }

  // A hard key's clicks, each a peak held while its marks are judged,
  // would take every stream the skimmer is given: a station elsewhere,
  // weaker than the clicks, would wait for one of them to close.
  test('a station far from a loud one keyed hard opens at the first search that sees it, its streams few', () {
    final modem = Modem.offlineIq('cwskim')..set('streams', 10);
    addTearDown(modem.close);
    const text = 'CQ CQ DE N0DEV N0DEV K';
    final iq = band(
      [const Station(text, 5000, wpm: 25, amplitude: 1.0, edge: 0.0001), const Station('CQ DE K1ABC K1ABC K', -40000, amplitude: 0.001, lead: 0.8)],
      1.25,
      sigma: 0.0001,
    );
    final events = modem.feedIq(iq, rate: iqRate, centerHz: center);
    expect(opened(events, center - 40000), hasLength(1));
  });

  // A station of its own beside a loud one keys apart from it: held while
  // its marks are judged against the loud one's edges, it must come out
  // read. Once it stops, the loud one's clicks close its stream, and must
  // not take its last words with them.
  test('reads a weak station 400 Hz from a loud one, its marks not taken for clicks', () {
    final modem = Modem.offlineIq('cwskim');
    addTearDown(modem.close);
    final events = modem.feedIq(
      band([
        const Station('CQ CQ DE N0DEV N0DEV K TEST N0DEV CQ CQ DE N0DEV N0DEV K', 5000, wpm: 28, amplitude: 0.5),
        const Station('CQ CQ DE K1ABC K1ABC K', 5400, amplitude: 0.01, lead: 0.8),
      ], 16),
      rate: iqRate,
      centerHz: center,
    );
    final ids = opened(events, center + 5400);
    expect(ids, hasLength(1));
    expect(heard(events, ids.single), endsWith('K1ABC K1ABC K'));
  });

  // A shaped key's sidebands are gone a few kilohertz out, where a hard
  // key's skirt still lies: a station as far under the loud one there is a
  // station of its own, judged by its marks, not dropped unread.
  test('reads a station far under a loud one, kilohertz from it', () {
    final modem = Modem.offlineIq('cwskim');
    addTearDown(modem.close);
    final events = modem.feedIq(
      band(
        [
          const Station('CQ CQ DE N0DEV N0DEV K TEST N0DEV CQ CQ DE N0DEV N0DEV K', 5000, amplitude: 1.0),
          const Station('CQ DE K1ABC K1ABC K', 8000, wpm: 28, amplitude: 0.0005, lead: 0.8),
        ],
        14,
        sigma: 0.0001,
      ),
      rate: iqRate,
      centerHz: center,
    );
    final ids = opened(events, center + 8000);
    expect(ids, hasLength(1));
    expect(heard(events, ids.single), endsWith('DE K1ABC K1ABC K'));
  });

  // A station that signs and pauses has its words made final; the loud
  // one's clicks after that are what is left pending when they close its
  // stream, and they must not stay as its last text.
  test('a weak station beside a loud one, closed on its clicks after a pause, ends on its own words', () {
    final modem = Modem.offlineIq('cwskim');
    addTearDown(modem.close);
    final events = modem.feedIq(
      band([
        const Station('CQ CQ DE N0DEV', 5000, wpm: 28, amplitude: 0.5),
        const Station('DE K1ABC K', 5400, amplitude: 0.01, lead: 0.8),
        const Station('TEST TEST TEST', 5000, wpm: 28, amplitude: 0.5, lead: 8.5),
      ], 13),
      rate: iqRate,
      centerHz: center,
    );
    final ids = opened(events, center + 5400);
    expect(ids, hasLength(1));
    expect(heard(events, ids.single), endsWith('K1ABC K'));
  });

  // A station read before a loud one starts beside it has been shown: held
  // again, the words it has not yet made final would go unsaid.
  test('a station already shown when a loud one starts beside it says its words', () {
    final modem = Modem.offlineIq('cwskim');
    addTearDown(modem.close);
    final events = modem.feedIq(
      band([const Station('CQ CQ', 5400, amplitude: 0.01), const Station('CQ CQ DE N0DEV N0DEV K TEST N0DEV', 5000, wpm: 28, amplitude: 0.5, lead: 3.0)], 12),
      rate: iqRate,
      centerHz: center,
    );
    final ids = opened(events, center + 5400);
    expect(ids, hasLength(1));
    final said = events.whereType<ModemTextEvent>().where((e) => e.streamId == ids.single && e.isFinal).map((e) => e.text).join();
    expect(said, contains('CQ'));
  });

  // A channel opens on a station already keying, and a call is more mark
  // than space: a floor settled on the median of what it hears settles on
  // the marks, and the stream reads nothing until a long pause. Where in
  // the call the channel opens turns with the search's quarter second.
  for (final lead in [0.0, 0.05, 0.1, 0.15, 0.2]) {
    test('reads a station whose channel opens in the middle of its call, $lead s into a search', () {
      final modem = Modem.offlineIq('cwskim');
      addTearDown(modem.close);
      final events = modem.feedIq(
        band([Station('CQ CQ CQ DE K1ABC K1ABC K', 5000, lead: lead)], 18),
        rate: iqRate,
        centerHz: center,
      );
      final ids = opened(events, center + 5000);
      expect(ids, hasLength(1));
      expect(heard(events, ids.single), endsWith('CQ CQ DE K1ABC K1ABC K'));
    });
  }

  // An RTTY station's shifts have sidebands too, kilohertz wide when its
  // keying is not shaped: each would be a channel reading noise.
  test('the RTTY skimmer opens no stream on a loud station\'s sidebands', () {
    final iq = band(const [], 10);
    addRtty(iq, 'CQ CQ DE N0DEV N0DEV K TEST N0DEV CQ CQ', 5000, amplitude: 1);
    final modem = Modem.offlineIq('rttyskim');
    addTearDown(modem.close);
    final events = modem.feedIq(iq, rate: iqRate, centerHz: center);
    final ids = events.whereType<ModemStreamEvent>().map((e) => e.id).toSet();
    expect(ids.map((id) => where(events)[id] ?? 0).map((hz) => hz - center), [closeTo(5000, 20)]);
  });

  // A range on another band than the IQ's reads nothing: without saying so,
  // a skimmer there is silent in a way no reader can tell from a dead band.
  test('says the range it reads within the IQ, and that there is none when the range lies outside it', () {
    final modem = Modem.offlineIq('cwskim')
      ..set('from', center - 60000)
      ..set('to', center + 15000);
    addTearDown(modem.close);
    final inside = modem.feedIq(band(const [], 1), rate: iqRate, centerHz: center).whereType<ModemRangeEvent>().single;
    expect(inside.fromHz, center - 0.45 * iqRate, reason: 'clipped to the IQ\'s edge');
    expect(inside.toHz, center + 15000);

    modem
      ..set('from', 14000000)
      ..set('to', 14070000);
    final events = modem.feedIq(band([const Station('CQ DE N0DEV K', 5000)], 2), rate: iqRate, centerHz: center);
    final outside = events.whereType<ModemRangeEvent>().single;
    expect(outside.fromHz, isNull);
    expect(outside.toHz, isNull);
    expect(events.whereType<ModemStreamEvent>(), isEmpty);
  });

  // A channel's filters need its rate: an IQ too slow for them reads no
  // range, rather than decoders fed a filter that ran away.
  test('says there is no range in an IQ too slow to hold a channel', () {
    final modem = Modem.offlineIq('cwskim');
    addTearDown(modem.close);
    final events = modem.feedIq(band(const [], 1, rate: 800), rate: 800, centerHz: center);
    expect(events.whereType<ModemRangeEvent>().single.fromHz, isNull);
    expect(events.whereType<ModemStreamEvent>(), isEmpty);
  });

  test('opens no more streams than it is set to', () {
    final modem = Modem.offlineIq('cwskim')..set('streams', 1);
    addTearDown(modem.close);
    final events = modem.feedIq(
      band([const Station('CQ DE N0DEV K', 5000), const Station('CQ DE K1ABC K', -12000, amplitude: 0.05)], 5),
      rate: iqRate,
      centerHz: center,
    );
    expect(events.whereType<ModemStreamEvent>().map((e) => e.id).toSet(), hasLength(1));
  });

  // Moved, the IQ is another stretch of the band: a stream left open would
  // read whoever is now at its offset under the old station's frequency.
  test('a new centre ends every stream, and the band is searched afresh', () {
    final modem = Modem.offlineIq('cwskim');
    addTearDown(modem.close);
    final before = modem.feedIq(band([const Station('CQ DE N0DEV K', 5000)], 4), rate: iqRate, centerHz: center);
    expect(where(before), hasLength(1));
    final after = modem.feedIq(band([const Station('CQ DE N0DEV K', 5000)], 4, seed: 2), rate: iqRate, centerHz: center + 10000);
    final lost = after.whereType<ModemStreamEvent>().where((e) => e.state == ModemStreamState.lost).map((e) => e.id).toSet();
    expect(lost, where(before).keys.toSet());
    expect(opened(after, center + 15000), hasLength(1));
  });

  // The operator's sensitivity reaches every channel's decoder, those
  // open already as well as those the search opens later.
  test('reads nothing under the minimum SNR it is set to, in channels open and new', () {
    final modem = Modem.offlineIq('cwskim');
    addTearDown(modem.close);
    final stations = [const Station('CQ CQ DE N0DEV N0DEV K', 5000), const Station('TEST W2XYZ W2XYZ', 21500, wpm: 18, amplitude: 0.002)];
    final first = modem.feedIq(band(stations, 17), rate: iqRate, centerHz: center);
    expect(heard(first, opened(first, center + 21500).single), isNotEmpty);
    modem.set('min_snr', 35);
    final later = modem.feedIq(
      band([...stations, const Station('CQ TEST K1ABC K1ABC', -12000, wpm: 28, amplitude: 0.002)], 17, seed: 2),
      rate: iqRate,
      centerHz: center,
    );
    expect(heard(later, opened(first, center + 21500).single), isEmpty);
    expect(later.whereType<ModemTextEvent>().where((e) => opened(later, center - 12000).contains(e.streamId)), isEmpty);
    expect(heard(later, opened(first, center + 5000).single), endsWith('N0DEV N0DEV K'));
  });

  test('opens nothing on noise', () {
    final modem = Modem.offlineIq('cwskim');
    addTearDown(modem.close);
    final events = modem.feedIq(band(const [], 5, sigma: 0.02), rate: iqRate, centerHz: center);
    expect(events.whereType<ModemStreamEvent>(), isEmpty);
  });

  // RTTY's mark is its higher tone on the air: a skimmer that took the
  // lower would place every station 170 Hz off, and read its text inverted.
  test('the RTTY skimmer reads each RTTY station at its mark, and passes CW by', () {
    final iq = band([const Station('CQ CQ DE W2XYZ W2XYZ K', 12000)], 9);
    addRtty(iq, 'CQ CQ DE N0DEV N0DEV K', 4000);
    addRtty(iq, 'CQ TEST K1ABC K1ABC', -9000, amplitude: 0.05, lead: 1);
    final modem = Modem.offlineIq('rttyskim');
    addTearDown(modem.close);
    final events = modem.feedIq(iq, rate: iqRate, centerHz: center);
    for (final (mark, ends) in [(4000.0, 'N0DEV N0DEV K'), (-9000.0, 'K1ABC K1ABC')]) {
      final ids = opened(events, center + mark);
      expect(ids, hasLength(1), reason: 'one stream at ${center + mark}');
      expect(heard(events, ids.single), endsWith(ends));
    }
    expect(opened(events, center + 12000, within: 400), isEmpty, reason: 'a CW carrier is no RTTY station');
    expect(() => modem.set('wpm', 20), throwsArgumentError, reason: 'RTTY keeps its own speed');
  });

  // A lightning crash's impulses are power across the whole IQ, far over
  // its stations'. Through a channel's filters each crash is a mark tens of
  // ms long at the channel's every station: a CW skimmer reads Es and Ts
  // among its stations' words, an RTTY one bits flipped. Blanked where the
  // IQ is still wide, each impulse is a hole a fraction of a ms long; and
  // the search, hearing a carrier broken by them spread across the IQ as a
  // hard key's is, must open no stream on that.
  for (final (perSecond, peak) in [(2.0, 1.0), (2.0, 10.0), (8.0, 10.0), (8.0, 100.0)]) {
    test('reads a station through lightning crashes, $perSecond a second at $peak', () {
      final iq = band([const Station('CQ CQ DE N0DEV N0DEV K TEST N0DEV 5NN', 5000, wpm: 24)], 18);
      addCrashes(iq, perSecond, peak);
      final modem = Modem.offlineIq('cwskim');
      addTearDown(modem.close);
      final events = modem.feedIq(iq, rate: iqRate, centerHz: center);
      expect(events.whereType<ModemStreamEvent>().map((e) => e.id).toSet(), hasLength(1));
      expect(heard(events, opened(events, center + 5000).single), endsWith('DE N0DEV N0DEV K TEST N0DEV 5NN'));
    });
  }

  // A close strike is a burst over for ms on end, long enough to be taken
  // for a station keyed hard: the band's power set to it, the crashes after
  // it would go through unblanked, and keep it there.
  test('reads a station through lightning crashes after a long burst', () {
    final iq = band([const Station('CQ CQ DE N0DEV N0DEV K TEST N0DEV 5NN', 5000, wpm: 24)], 18);
    final random = math.Random(3);
    for (var i = (0.5 * iqRate).round(); i < (0.503 * iqRate).round(); i++) {
      iq[2 * i] += 10 * (random.nextDouble() * 2 - 1);
      iq[2 * i + 1] += 10 * (random.nextDouble() * 2 - 1);
    }
    addCrashes(iq, 8, 10);
    final modem = Modem.offlineIq('cwskim');
    addTearDown(modem.close);
    final events = modem.feedIq(iq, rate: iqRate, centerHz: center);
    expect(heard(events, opened(events, center + 5000).single), endsWith('DE N0DEV N0DEV K TEST N0DEV 5NN'));
  });

  // A power line arcing, or an engine's ignition, puts an impulse in every
  // frame the search looks at: a search that went without every frame with
  // one blanked would find nothing.
  test('finds and reads a station through impulses 120 times a second', () {
    final iq = band([const Station('CQ CQ DE N0DEV N0DEV K TEST N0DEV 5NN', 5000, wpm: 24)], 18);
    final random = math.Random(5);
    for (var at = 0.1 * iqRate; at < iq.length ~/ 2 - 5; at += iqRate / 120) {
      for (var i = at.round(); i < at.round() + 5; i++) {
        iq[2 * i] += random.nextDouble() * 2 - 1;
        iq[2 * i + 1] += random.nextDouble() * 2 - 1;
      }
    }
    final modem = Modem.offlineIq('cwskim');
    addTearDown(modem.close);
    final events = modem.feedIq(iq, rate: iqRate, centerHz: center);
    expect(heard(events, opened(events, center + 5000).single), endsWith('DE N0DEV N0DEV K TEST N0DEV 5NN'));
  });

  // Read through impulses, some stations are missed: the operator is told
  // while they last, and told they passed, not left wondering.
  test('says impulses fill every frame it searches while they come, and that they passed once they stop', () {
    final iq = band([const Station('CQ CQ DE N0DEV N0DEV K', 5000, wpm: 24)], 8);
    final random = math.Random(5);
    for (var at = 0.1 * iqRate; at < 3 * iqRate; at += iqRate / 120) {
      for (var i = at.round(); i < at.round() + 5; i++) {
        iq[2 * i] += random.nextDouble() * 2 - 1;
        iq[2 * i + 1] += random.nextDouble() * 2 - 1;
      }
    }
    final modem = Modem.offlineIq('cwskim');
    addTearDown(modem.close);
    const chunk = iqRate ~/ 4;
    final said = <(double, bool)>[];
    for (var at = 0; at < iq.length ~/ 2; at += chunk) {
      final events = modem.feedIq(Float32List.sublistView(iq, 2 * at, 2 * (at + chunk)), rate: iqRate, centerHz: center);
      said.addAll(events.whereType<ModemImpulsesEvent>().map((e) => ((at + chunk) / iqRate, e.on)));
    }
    expect(said.map((s) => s.$2), [true, false]);
    expect(said.first.$1, lessThanOrEqualTo(1.0));
    expect(said.last.$1, inInclusiveRange(4.5, 6.0), reason: 'off a couple of seconds after they stop');
  });

  // Lightning's crashes hole a frame or two between clean ones: said to be
  // a power line's, a storm would have the notice come and go all evening.
  test('says nothing of impulses through lightning crashes', () {
    final iq = band([const Station('CQ CQ DE N0DEV N0DEV K', 5000, wpm: 24)], 10);
    addCrashes(iq, 8, 10);
    final modem = Modem.offlineIq('cwskim');
    addTearDown(modem.close);
    final events = modem.feedIq(iq, rate: iqRate, centerHz: center);
    expect(events.whereType<ModemImpulsesEvent>(), isEmpty);
  });

  // A radio's 16-bit IQ on a quiet band is mostly a step or two either side
  // of zero, many samples exactly zero, and its first may be: the band's
  // power taken from that one is none, and every sample after it far over.
  // A station read in IQ this wide is hardly over each sample's noise, and
  // samples of nothing keep ending each run over that power before it is
  // long enough to set it right.
  test('reads a station in a quiet band\'s 16-bit IQ that starts at zero', () {
    const lsb = 1 / 32768;
    const rate = 384000;
    final iq = band(
      [const Station('CQ CQ DE N0DEV N0DEV K TEST N0DEV 5NN', 5000, wpm: 24, amplitude: 2 * lsb)],
      18,
      sigma: lsb,
      rate: rate,
    );
    for (var i = 0; i < iq.length; i++) {
      iq[i] = (iq[i] / lsb).roundToDouble() * lsb;
    }
    iq[0] = iq[1] = 0;
    final modem = Modem.offlineIq('cwskim');
    addTearDown(modem.close);
    final events = modem.feedIq(iq, rate: rate, centerHz: center);
    expect(heard(events, opened(events, center + 5000).single), endsWith('N0DEV N0DEV K TEST N0DEV 5NN'));
  });

  // A sample that is no number, from a driver gone wrong, would be the
  // band's power ever after, and every filter's after it.
  test('reads a station through a sample that is no number', () {
    final iq = band([const Station('CQ CQ DE N0DEV N0DEV K TEST N0DEV 5NN', 5000, wpm: 24)], 18);
    iq[2 * iqRate] = double.nan;
    final modem = Modem.offlineIq('cwskim');
    addTearDown(modem.close);
    final events = modem.feedIq(iq, rate: iqRate, centerHz: center);
    expect(heard(events, opened(events, center + 5000).single), endsWith('DE N0DEV N0DEV K TEST N0DEV 5NN'));
  });

  test('the RTTY skimmer reads a station through lightning crashes', () {
    final iq = band(const [], 10);
    addRtty(iq, 'CQ CQ DE N0DEV N0DEV K TEST N0DEV', 4000);
    addCrashes(iq, 8, 10);
    final modem = Modem.offlineIq('rttyskim');
    addTearDown(modem.close);
    final events = modem.feedIq(iq, rate: iqRate, centerHz: center);
    expect(events.whereType<ModemStreamEvent>().map((e) => e.id).toSet(), hasLength(1));
    expect(heard(events, opened(events, center + 4000).single), endsWith('DE N0DEV N0DEV K TEST N0DEV'));
  });

  test('an IQ kind is refused where audio is read, and audio where IQ is', () {
    expect(() => Modem.offline('cwskim'), throwsA(isA<HaloAudioException>()));
    expect(() => Modem.offlineIq('cw'), throwsA(isA<HaloAudioException>()));
    final modem = Modem.offlineIq('cwskim');
    addTearDown(modem.close);
    expect(() => modem.set('pitch', 1), throwsArgumentError);
    expect(() => modem.feed(Float32List(10)), throwsStateError);
    expect(() => modem.track(700), throwsStateError);
  });

  test('on an engine, reads what it is given on its own thread, with times on the engine clock', () async {
    final engine = AudioEngine();
    addTearDown(engine.close);
    final modem = engine.openIqModem('cwskim');
    final events = <ModemEvent>[];
    final done = Completer<void>();
    final sub = modem.events.listen((e) {
      events.add(e);
      final ids = opened(events, center + 5000);
      if (!done.isCompleted && ids.isNotEmpty && heard(events, ids.first).endsWith('N0DEV K')) done.complete();
    });
    addTearDown(sub.cancel);
    final before = AudioEngine.nowMicros();
    final signal = band([const Station('CQ DE N0DEV K', 5000)], 9);
    // 20 ms packets, as an SDR's driver hands them on, at several times real time.
    const packet = iqRate ~/ 50 * 2;
    for (var at = 0; at < signal.length; at += packet) {
      modem.writeIq(Float32List.sublistView(signal, at, math.min(at + packet, signal.length)), rate: iqRate, centerHz: center);
      if (at % (packet * 10) == 0) await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    await done.future.timeout(const Duration(seconds: 20));
    final text = events.whereType<ModemTextEvent>().first;
    expect(text.monoMicros, isNotNull);
    expect(text.monoMicros!, greaterThanOrEqualTo(before - 1e6));
    expect(text.monoMicros!, lessThanOrEqualTo(AudioEngine.nowMicros()));
  });
}
