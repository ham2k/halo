// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:math' as math;
import 'dart:typed_data';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/cat/drivers/flex_dax_iq.dart';
import 'package:ham2k_logger/services/cat/drivers/flex_spectrum.dart';
import 'package:ham2k_logger/services/cat/spectrum.dart';

class _Sink implements SpectrumSink {
  final frames = <SpectrumFrame>[];
  final settings = <SpectrumSettings>[];
  final problems = <String?>[];
  @override
  void reportSpectrum(SpectrumFrame frame) => frames.add(frame);
  @override
  void reportSpectrumSettings(SpectrumSettings s) => settings.add(s);
  @override
  void reportSpectrumProblem(String? message) => problems.add(message);
}

/// A DAX IQ datagram shaped like the FLEX-6600's: IF data with a stream id,
/// class 0x02E4, UTC and sample-count timestamps, a trailer, and
/// little-endian float32 I/Q pairs.
Uint8List _packet(int stream, List<double> iq) {
  final words = 7 + iq.length + 1;
  final bytes = ByteData(words * 4);
  bytes.setUint32(0, 0x1c510000 | words);
  bytes.setUint32(4, stream);
  bytes.setUint32(8, 0x00001c2d);
  bytes.setUint16(12, 0x534c);
  bytes.setUint16(14, 0x02e4);
  for (var i = 0; i < iq.length; i++) {
    bytes.setFloat32(28 + i * 4, iq[i], Endian.little);
  }
  return bytes.buffer.asUint8List();
}

/// [count] samples of a carrier [offsetHz] from the center, at 48 kHz.
List<double> _tone(int start, int count, double offsetHz) => [
  for (var n = start; n < start + count; n++) ...[1000 * math.cos(2 * math.pi * offsetHz * n / 48000), 1000 * math.sin(2 * math.pi * offsetHz * n / 48000)],
];

void main() {
  late List<String> sent;
  late List<void Function(int, String)> replies;
  late _Sink sink;
  late FlexDaxSpectrum spectrum;
  late FlexDaxIq iq;
  late Map<String, Map<String, String>> pans;

  /// The radio's answer to `sub pan all`, which follows its description of
  /// every pan: kept apart from [replies], which the tests answer in turn.
  void Function(int, String)? described;

  void send(String command, {void Function(int, String)? onReply}) {
    sent.add(command);
    if (command == 'sub pan all') {
      described = onReply;
    } else if (onReply != null) {
      replies.add(onReply);
    }
  }

  setUp(() {
    sent = [];
    replies = [];
    sink = _Sink();
    pans = {};
    described = null;
    iq = FlexDaxIq(send: send, pans: pans);
    spectrum = FlexDaxSpectrum(send: send, sink: sink, pans: pans, iq: iq);
    // The session's handshake: the radio refuses a `sub` before it.
    spectrum.subscribe();
  });

  /// A status as the connection hands it on: merged into the record first,
  /// which the scope only reads.
  void status(String id, Map<String, String> fields) {
    if (fields.containsKey('removed')) {
      pans.remove(id);
    } else {
      (pans[id] ??= {}).addAll(fields);
    }
    spectrum.panStatus(id, fields);
  }

  /// The slice's pan, as the radio describes it, with [others] holding the
  /// channels other pans already have.
  void ready({String channel = '0', Map<String, String> others = const {}}) {
    spectrum.start();
    spectrum.socketReady();
    spectrum.slicePan('0x40000000');
    for (final MapEntry(:key, :value) in others.entries) {
      status(key, {'daxiq_channel': value});
    }
    status('0x40000000', {'center': '14.200000', 'bandwidth': '0.064120', 'daxiq_channel': channel});
    described?.call(0, '');
  }

  // Keyed, every pan hears the transmitter: drawn, a band of solid colour,
  // and folded into the noise floor, a display too dark for seconds after.
  test('IQ that arrives while the radio transmits, and just after, is not drawn', () {
    fakeAsync((async) {
      ready(channel: '1');
      replies.single(0, '20000000');
      for (var p = 0; p < 10; p++) {
        iq.packet(_packet(0x20000000, _tone(p * 512, 512, 6000)));
      }
      final before = sink.frames.length;
      final noise = sink.frames.last.noiseDb!;
      iq.transmitting(true);
      expect(iq.silenced, isTrue, reason: "every slice's scope stops, not only the keyed one's");
      List<double> bleed(int p) => [for (final v in _tone(p * 512, 512, 0)) v * 1000];
      for (var p = 10; p < 30; p++) {
        expect(iq.packet(_packet(0x20000000, bleed(p))), isTrue, reason: 'still claimed, so the meter codec does not read it');
      }
      iq.transmitting(false);
      // Sampled while keyed, still on its way.
      iq.packet(_packet(0x20000000, bleed(30)));
      expect(sink.frames, hasLength(before));
      expect(iq.silenced, isTrue);
      async.elapse(const Duration(milliseconds: 300));
      expect(iq.silenced, isFalse);
      for (var p = 31; p < 41; p++) {
        iq.packet(_packet(0x20000000, _tone(p * 512, 512, 6000)));
      }
      expect(sink.frames.length, greaterThan(before));
      expect(sink.frames.last.noiseDb, closeTo(noise, 3));
    });
  });

  // The radio never echoes a move to the client that made it, and a status
  // it sent before applying one — captured after a band change on a
  // FLEX-6600, 4.3.16 — would leave every sweep drawn where the pan was.
  test('a centre the radio took is kept over a status it sent before taking it', () {
    ready(channel: '1');
    replies.single(0, '20000000');
    spectrum.set(const SpectrumRequest(centerHz: 14210000));
    status('0x40000000', {'center': '14.200000'});
    replies.last(0, '');
    expect(pans['0x40000000']!['center'], '14.210000');
  });

  test("an earlier move's reply does not undo a later move", () {
    ready(channel: '1');
    replies.single(0, '20000000');
    spectrum.set(const SpectrumRequest(centerHz: 14210000));
    final first = replies.last;
    spectrum.set(const SpectrumRequest(centerHz: 14220000));
    first(0, '');
    expect(pans['0x40000000']!['center'], '14.220000');
  });

  test('a pan without a channel gets the first free one, and gets it back as it was', () {
    ready(others: {'0x40000001': '1'});
    expect(sent, containsAllInOrder(['sub pan all', 'display pan set 0x40000000 daxiq_channel=2', 'stream create type=dax_iq daxiq_channel=2']));
    replies.last(0, '20000000');
    sent.clear();
    spectrum.stop();
    expect(sent, ['stream remove 0x20000000', 'display pan set 0x40000000 daxiq_channel=0']);
  });

  test("a pan that already has a channel is someone else's, and keeps it", () {
    ready(channel: '3');
    expect(sent, isNot(anyElement(startsWith('display pan set'))));
    expect(sent.last, 'stream create type=dax_iq daxiq_channel=3');
    replies.single(0, '20000000');
    sent.clear();
    spectrum.stop();
    expect(sent, ['stream remove 0x20000000']);
  });

  test('every channel taken says so, and opens nothing', () {
    ready(others: {'0x40000001': '1', '0x40000002': '2', '0x40000003': '3', '0x40000004': '4'});
    expect(sent, ['sub pan all']);
    expect(sink.problems.last, t.settings.station.spectrumNoDaxChannel);
  });

  test('nothing is created before the UDP socket the IQ will arrive on', () {
    spectrum.start();
    spectrum.slicePan('0x40000000');
    status('0x40000000', {'center': '14.200000', 'daxiq_channel': '1'});
    expect(sent, ['sub pan all']);
    spectrum.socketReady();
    expect(sent.last, 'stream create type=dax_iq daxiq_channel=1');
  });

  test('a stream the radio grants after the display has gone is handed straight back', () {
    ready(channel: '1');
    spectrum.stop();
    sent.clear();
    replies.single(0, '20000000');
    expect(sent, ['stream remove 0x20000000']);
  });

  test("another stream's IQ is left for its own slice", () {
    ready(channel: '1');
    replies.single(0, '20000000');
    // Claimed here, a second slice's scope on the same connection never draws.
    expect(iq.packet(_packet(0x20000001, _tone(0, 512, 6000))), isFalse);
    expect(sink.frames, isEmpty);
  });

  test('a carrier above the center lands above it, inside the trimmed edges', () {
    ready(channel: '1');
    replies.single(0, '20000000');
    iq.streamStatus('0x20000000', {'daxiq_rate': '48000', 'payload_endian': 'little'});
    for (var p = 0; p < 10; p++) {
      expect(iq.packet(_packet(0x20000000, _tone(p * 512, 512, 6000))), isTrue);
    }
    final frame = sink.frames.last;
    // The outer sixteenth of each side is the radio's filter, not the band.
    expect((frame.lowHz, frame.highHz), (14200000 - 21000, 14200000 + 21000));
    final levels = frame.levels;
    var peak = 0;
    for (var i = 1; i < levels.length; i++) {
      if (levels[i] > levels[peak]) peak = i;
    }
    final peakHz = frame.lowHz + peak / (levels.length - 1) * (frame.highHz - frame.lowHz);
    // Mirrored, a click on the carrier would tune 12 kHz away from it.
    expect(peakHz, closeTo(14206000, 100));
  });

  // Pooled to 1024 points, a 192 kHz stream's point is 164 Hz wide: two
  // signals 200 Hz apart land in neighbouring points and read as one, and
  // the waterfall blurs over a Retina pane.
  test('two carriers 200 Hz apart on a 192 kHz stream are drawn apart', () {
    ready(channel: '1');
    replies.single(0, '20000000');
    iq.streamStatus('0x20000000', {'daxiq_rate': '192000', 'payload_endian': 'little'});
    double phase(int n, double hz) => 2 * math.pi * hz * n / 192000;
    for (var p = 0; p < 48; p++) {
      iq.packet(
        _packet(0x20000000, [
          for (var n = p * 512; n < (p + 1) * 512; n++) ...[
            1000 * (math.cos(phase(n, 6000)) + math.cos(phase(n, 6200))),
            1000 * (math.sin(phase(n, 6000)) + math.sin(phase(n, 6200))),
          ],
        ]),
      );
    }
    final frame = sink.frames.last, levels = frame.levels;
    int at(double hz) => ((hz - frame.lowHz) / (frame.highHz - frame.lowHz) * (levels.length - 1)).round();
    final (a, b) = (at(14206000), at(14206200));
    final between = [for (var i = a + 1; i < b; i++) levels[i]];
    expect(between, isNotEmpty);
    expect(between.reduce(math.min), lessThan(math.min(levels[a], levels[b]) - 6));
  });

  test('a stream granted after a stop and a restart is handed back, and a fresh one asked for', () {
    ready(channel: '0');
    final stale = replies.last;
    spectrum.stop();
    sent.clear();
    spectrum.start();
    // Still recorded as taken, its own channel reads as another client's,
    // and is never handed back.
    expect(sent, contains('display pan set 0x40000000 daxiq_channel=1'));
    expect(sent.last, 'stream create type=dax_iq daxiq_channel=1', reason: 'the restart asks again at once');
    sent.clear();
    stale(0, '20000000');
    // Adopted, it would be a stream on a channel the stop already gave back.
    expect(sent, ['stream remove 0x20000000']);
    replies.last(0, '20000001');
    expect(iq.packet(_packet(0x20000001, _tone(0, 512, 0))), isTrue);
  });

  test("the stream's status, pushed ahead of the reply, still sets its rate", () {
    ready(channel: '2');
    // Captured order on a FLEX-6600: the status line, then the R reply.
    iq.streamStatus('0x20000000', {'type': 'dax_iq', 'daxiq_rate': '96000', 'payload_endian': 'little'});
    replies.single(0, '20000000');
    for (var p = 0; p < 20; p++) {
      iq.packet(_packet(0x20000000, _tone(p * 512, 512, 0)));
    }
    // At the 48 kHz default the sweep would be drawn half as wide as it is.
    expect(sink.frames.last.highHz - sink.frames.last.lowHz, 84000);
  });

  test('a refused stream gives the channel back, says why, and is not asked for again on every pan push', () {
    ready(channel: '0');
    sent.clear();
    replies.last(0x50000016, '');
    expect(sent, ['display pan set 0x40000000 daxiq_channel=0']);
    expect(sink.problems.last, contains('50000016'));
    status('0x40000000', {'center': '14.201000'});
    expect(sent, hasLength(1));
  });

  test('a NaN sample is drawn as silence, not carried in the noise average', () {
    ready(channel: '1');
    replies.single(0, '20000000');
    iq.streamStatus('0x20000000', {'daxiq_rate': '48000'});
    for (var p = 0; p < 10; p++) {
      iq.packet(_packet(0x20000000, p == 2 ? List.filled(1024, double.nan) : _tone(p * 512, 512, 6000)));
    }
    expect(sink.frames.last.floorDb.isFinite, isTrue);
    expect(sink.frames.last.noiseDb!.isFinite, isTrue);
  });

  test('a recentre places the sweeps at once, and back where they were if the radio refuses it', () {
    // The radio may never echo the move to the client that made it, so the centre is taken as
    // asked — but kept after a refusal, every sweep would be labelled where the IQ is not.
    ready(channel: '1');
    replies.single(0, '20000000');
    iq.streamStatus('0x20000000', {'daxiq_rate': '48000', 'payload_endian': 'little'});
    void sweep() {
      for (var p = 0; p < 10; p++) {
        iq.packet(_packet(0x20000000, _tone(p * 512, 512, 6000)));
      }
    }

    spectrum.set(const SpectrumRequest(centerHz: 14250000));
    expect(sent.last, 'display pan set 0x40000000 center=14.250000');
    sweep();
    expect(sink.frames.last.lowHz, 14250000 - 21000);
    replies.last(0x50000016, '');
    sink.frames.clear();
    sweep();
    expect(sink.frames.last.lowHz, 14200000 - 21000);

    spectrum.set(const SpectrumRequest(centerHz: 14300000));
    replies.last(0, '');
    sink.frames.clear();
    sweep();
    expect(sink.frames.last.lowHz, 14300000 - 21000);
  });

  // A slice retuned inside its pan does not move it: a panel that took the scope for centred on the
  // dial would draw the sweeps that far from its own frequencies.
  test("the settings carry the pan's own edges, wherever the dial is", () {
    ready(channel: '1');
    replies.single(0, '20000000');
    iq.streamStatus('0x20000000', {'daxiq_rate': '48000', 'payload_endian': 'little'});
    void sweep() {
      for (var p = 0; p < 10; p++) {
        iq.packet(_packet(0x20000000, _tone(p * 512, 512, 6000)));
      }
    }

    sweep();
    expect((sink.settings.last.lowHz, sink.settings.last.highHz), (14200000 - 21000, 14200000 + 21000));
    spectrum.set(const SpectrumRequest(centerHz: 14250000));
    sweep();
    expect((sink.settings.last.lowHz, sink.settings.last.highHz), (14250000 - 21000, 14250000 + 21000));
    expect(sink.settings.last.mode, SpectrumMode.center);
  });

  test('a span asks for the stream rate that shows it', () {
    ready(channel: '1');
    replies.single(0, '20000000');
    spectrum.set(const SpectrumRequest(spanHz: 42000));
    expect(sent.last, 'stream set 0x20000000 daxiq_rate=96000');
  });

  // The rate is the app's for its displays: a slice moved to another pan keeps the width they asked
  // for, and the next session starts from the radio's, not from what the last one asked.
  test('the rate asked goes to each stream made for the scope, and is forgotten when it stops', () {
    ready(channel: '1');
    spectrum.set(const SpectrumRequest(spanHz: 84000));
    replies.last(0, '20000000');
    expect(sent.last, 'stream set 0x20000000 daxiq_rate=192000');
    spectrum.slicePan('0x40000001');
    status('0x40000001', {'center': '7.100000', 'bandwidth': '0.064120', 'daxiq_channel': '1'});
    replies.last(0, '20000001');
    expect(sent.last, 'stream set 0x20000001 daxiq_rate=192000');
    spectrum.stop();
    sent.clear();
    ready(channel: '1');
    replies.last(0, '20000002');
    expect(sent.where((c) => c.contains('daxiq_rate')), isEmpty);
  });

  test('a rate the radio refuses is not asked of the next stream', () {
    ready(channel: '1');
    replies.last(0, '20000000');
    spectrum.set(const SpectrumRequest(spanHz: 84000));
    expect(sent.last, 'stream set 0x20000000 daxiq_rate=192000');
    replies.last(0x50000015, '');
    sent.clear();
    spectrum.slicePan('0x40000001');
    status('0x40000001', {'center': '7.100000', 'bandwidth': '0.064120', 'daxiq_channel': '1'});
    replies.last(0, '20000001');
    expect(sent.where((c) => c.contains('daxiq_rate')), isEmpty);
  });

  test('a refusal for a stream since gone leaves the rate for the next', () {
    ready(channel: '1');
    replies.last(0, '20000000');
    spectrum.set(const SpectrumRequest(spanHz: 84000));
    final refuse = replies.last;
    iq.streamStatus('0x20000000', {'removed': ''});
    final create = replies.last;
    refuse(0x50000015, '');
    create(0, '20000001');
    expect(sent.last, 'stream set 0x20000001 daxiq_rate=192000');
  });

  test("a new stream is asked the rate even when the last one ran at it: only its own status says its rate", () {
    ready(channel: '1');
    replies.last(0, '20000000');
    iq.streamStatus('0x20000000', {'daxiq_rate': '192000'});
    spectrum.set(const SpectrumRequest(spanHz: 84000));
    spectrum.slicePan('0x40000001');
    status('0x40000001', {'center': '7.100000', 'bandwidth': '0.064120', 'daxiq_channel': '1'});
    replies.last(0, '20000001');
    expect(sent.last, 'stream set 0x20000001 daxiq_rate=192000');
  });

  test('a display opened before the handshake subscribes to pans once the session does', () {
    final early = FlexDaxSpectrum(
      send: send,
      sink: sink,
      iq: FlexDaxIq(send: send, pans: {}),
    );
    early.start();
    expect(sent, isEmpty, reason: 'the radio refuses a sub before its handshake');
    early.subscribe();
    expect(sent, ['sub pan all']);
  });

  test('a socket that failed before any display opened is said when one does', () {
    spectrum.socketUnavailable();
    spectrum.start();
    expect(sink.problems.last, t.settings.station.spectrumNoUdp);
  });

  test('a display that reopens hears the settings again', () {
    ready(channel: '1');
    replies.single(0, '20000000');
    final before = sink.settings.length;
    spectrum.stop();
    spectrum.start();
    // The host forgets a stopped scope's settings; a restart that said
    // nothing would leave the extension's span and Ref controls empty.
    expect(sink.settings.length, greaterThan(before));
    expect(sink.settings.last.spanHz, 21000);
  });

  test('a refused channel assignment gives up the stream beside it, and says why', () {
    ready(channel: '0');
    final (assign, create) = (replies[0], replies[1]);
    sent.clear();
    assign(0x50000023, '');
    expect(sink.problems.last, contains('50000023'));
    // Not ours to give back: the radio never gave it.
    expect(sent, isNot(contains('display pan set 0x40000000 daxiq_channel=0')));
    // Left as taken, the next display streams on a channel no pan feeds.
    expect(pans['0x40000000']!['daxiq_channel'], '0');
    create(0, '20000000');
    expect(sent, contains('stream remove 0x20000000'), reason: 'a stream on a channel no pan feeds');
  });

  // Taken as the record's word, the channel HaLo holds reads as free, and
  // another slice's display takes it too.
  test('a channel the radio takes stays taken whatever a status already on its way says', () {
    ready(channel: '0');
    status('0x40000000', {'daxiq_channel': '0'});
    replies[0](0, '');
    expect(pans['0x40000000']!['daxiq_channel'], '1');
  });

  test('a granted stream whose IQ never arrives says so, and late IQ clears it', () {
    fakeAsync((async) {
      ready(channel: '1');
      replies.single(0, '20000000');
      async.elapse(const Duration(seconds: 6));
      expect(sink.problems.last, t.settings.station.spectrumNoUdp);
      iq.packet(_packet(0x20000000, _tone(0, 512, 0)));
      expect(sink.problems.last, isNull);
    });
  });

  test('a stream id with a leading zero still matches its packets', () {
    ready(channel: '1');
    replies.single(0, '0a000000');
    iq.streamStatus('0x0a000000', {'daxiq_rate': '48000'});
    for (var p = 0; p < 10; p++) {
      iq.packet(_packet(0x0a000000, _tone(p * 512, 512, 0)));
    }
    expect(sink.frames, isNotEmpty);
  });

  test('a slice not yet heard from is not called a slice without a panadapter', () {
    final quiet = FlexDaxSpectrum(
      send: send,
      sink: sink,
      iq: FlexDaxIq(send: send, pans: {}),
    )..subscribe();
    quiet.start();
    quiet.socketReady();
    expect(sink.problems, isNot(contains(t.settings.station.spectrumNoPanadapter)));
    quiet.slicePan(null);
    expect(sink.problems.last, t.settings.station.spectrumNoPanadapter);
  });
}
