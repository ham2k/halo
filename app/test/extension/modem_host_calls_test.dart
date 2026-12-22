// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// `host.modems` (docs/extensions/radio.md#modems): an extension that may
// read the radio leases the app's own modem on it, hears what it reads as
// the Signals pane does, and steers it for everyone reading it. Driven
// through the REAL kernel with probe bundles, as the protocol gate is: the
// kernel stamps the caller and reserves the id the modem's events cross
// back under.

import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/computer_voice_keyer.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/extensions/modem_host_calls.dart';
import 'package:ham2k_logger/services/cat/spectrum.dart' show IqListener;
import 'package:ham2k_logger/services/modem/modem_service.dart';

import '../support/ft4_on_air.dart';
import '../support/shipped_extensions.dart';

String probe(String key) =>
    '''
  globalThis.__halo.defineExtension({
    key: '$key',
    name: '$key probe',
    version: '0.0.1',
    onActivation({ registerHook, hostCall }) {
      const heard = [];
      registerHook('bench', {
        key: '$key',
        hook: {
          call: async (args) => await hostCall(args.method, args.params ?? {}),
          open: async (args) => {
            const socketId = globalThis.__halo.registerSocket((event) => { heard.push(event) });
            try {
              await hostCall('modemOpen', { socketId, ...args });
              return { socketId };
            } catch (e) {
              return { socketId, error: String(e) };
            }
          },
          heard: async () => heard,
        },
      });
    },
  });
''';

({String source, ExtensionInfo info}) bundle(String key, {bool read = false, bool write = false}) => (
  source: probe(key),
  info: ExtensionInfo(
    key: key,
    file: '$key.js',
    source: ExtensionSource.dev,
    core: true,
    name: key,
    hooks: const ['bench'],
    requiresRadioRead: read,
    requiresRadioWrite: write,
  ),
);

class _Cat extends Fake with ChangeNotifier implements CatService {
  /// Never answered, as a station that predates the question: modems read what is heard.
  @override
  bool? dataAnswer(String uuid) => null;

  VfoReading vfo = const VfoReading(freqKHz: 14070, mode: 'USB');

  @override
  EquipmentState stateFor(String uuid) => EquipmentState(status: EquipmentStatus.connected, vfo: vfo);

  @override
  EquipmentNode? nodeFor(String uuid) => null;

  @override
  final scheduledKeying = <bool Function()>{};

  /// Whether the radio, set A's, reports itself on the air.
  bool transmitting = false;

  @override
  bool isRadio1(String uuid) => true;

  @override
  ({bool rig, bool keyer, ({bool on, Duration ago})? keyerChange}) onAirParts(String radio) => (rig: transmitting, keyer: false, keyerChange: null);

  void changed() => notifyListeners();
}

/// `CQ` in Morse at [hz], 20 WPM, half a second of silence each side.
Float32List _cq({double hz = 700}) {
  const rate = AudioEngine.rate;
  final dot = (1.2 / 20 * rate).round();
  final keying = <(bool, int)>[(false, 8)];
  for (final char in ['-.-.', '--.-']) {
    for (final element in char.split('')) {
      keying
        ..add((true, element == '.' ? 1 : 3))
        ..add((false, 1));
    }
    keying.add((false, 2));
  }
  keying.add((false, 8));
  final out = Float32List(keying.fold(0, (sum, k) => sum + k.$2) * dot);
  var at = 0;
  for (final (on, dots) in keying) {
    for (var i = 0; on && i < dots * dot; i++) {
      final edge = math.min(1.0, math.min(i, dots * dot - i) / (0.005 * rate));
      out[at + i] = 0.3 * edge * math.sin(2 * math.pi * hz * (at + i) / rate);
    }
    at += dots * dot;
  }
  return out;
}

Future<void> _play(AudioEndpoint source, Float32List signal) async {
  for (var at = 0; at < signal.length && !source.isClosed; at += 480) {
    source.push(Float32List.sublistView(signal, at, math.min(at + 480, signal.length)));
    if (at % 4800 == 0) await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

/// [signal] pushed no faster than it would arrive from a radio: the time
/// the modem stamps on a word is when its frames reached the engine.
Future<void> _playLive(AudioEndpoint source, Float32List signal) async {
  final clock = Stopwatch()..start();
  var at = 0;
  while (at < signal.length && !source.isClosed) {
    final due = math.min(signal.length, clock.elapsedMicroseconds * AudioEngine.rate ~/ 1000000);
    if (due > at) source.push(Float32List.sublistView(signal, at, due));
    at = math.max(at, due);
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
}

/// The radio's IQ, heard or not; no samples: the skimmer's reading is the
/// modem service's to test.
class _Iq extends RadioIq {
  _Iq(super.cat);

  bool hearing = false;

  @override
  String nodeFor(String radio) => radio;

  @override
  void Function() listen(String node, IqListener listener) => () {};

  @override
  bool hears(String node) => hearing;
}

class _Player implements MadeMessagePlayer {
  final played = <String>[];
  var stopped = false;

  @override
  Duration get lead => const Duration(milliseconds: 250);

  @override
  ComputerVoiceProblem? get problem => null;

  @override
  void playMade(String path, {required void Function(bool sent) done}) => played.add(path);

  @override
  void stopVoice() => stopped = true;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ExtensionService extensions;
  late AudioEngine engine;
  late _Cat cat;
  late ModemService modems;
  late _Iq iq;
  AudioEndpoint? audio;
  _Player? player;
  var available = true;

  setUp(() async {
    engine = AudioEngine();
    cat = _Cat();
    audio = null;
    player = _Player();
    available = true;
    iq = _Iq(cat);
    modems = ModemService(
      cat: cat,
      receiveAudio: (radio) => radio == 'rig' && !(audio?.isClosed ?? true) ? audio : null,
      player: (radio) => player,
      engine: () => engine,
      iq: iq,
    );
    extensions = ExtensionService();
    extensions.radioCalls.modems
      ..service = modems
      ..available = (() => available)
      ..radioNode = ((radio) => radio == 'A' || radio == 'rig' ? 'rig' : null);
    prepareExtensionServiceForTest(extensions);
    await extensions.setDevBundles({
      'reader': bundle('reader', read: true),
      'other': bundle('other', read: true),
      'plain': bundle('plain'),
      'sender': bundle('sender', write: true),
    });
  });
  tearDown(() => engine.close());

  Future<dynamic> bench(String who, String method, Map<String, dynamic> args) =>
      extensions.host!.invokeHook('bench', key: who, method: method, args: args, timeout: const Duration(seconds: 10));

  Future<dynamic> call(String who, String method, Map<String, dynamic> params) => bench(who, 'call', {'method': method, 'params': params});

  Future<Map<String, dynamic>> open(String who, Map<String, dynamic> args) async => ((await bench(who, 'open', args)) as Map).cast<String, dynamic>();

  /// What [who]'s handles have heard, once [done] says it is enough.
  Future<List<Map<String, dynamic>>> heardWhen(String who, String what, bool Function(List<Map<String, dynamic>>) done) async {
    for (var i = 0; i < 600; i++) {
      final events = ((await bench(who, 'heard', const {})) as List).cast<Map<String, dynamic>>();
      if (done(events)) return events;
      await Future<void>.delayed(const Duration(milliseconds: 25));
    }
    fail('$who never heard $what');
  }

  Future<List<Map<String, dynamic>>> heardUntil(String who, String what, bool Function(Map<String, dynamic>) where) =>
      heardWhen(who, what, (events) => events.any(where));

  bool refusedWith(Map<String, dynamic> event, String what) => event['type'] == 'error' && '${event['message']}'.contains(what);

  // A modem reads whatever the radio hears: without the radio-read grant an
  // extension would hear the band through it.
  test('an extension that may not read the radio cannot open its modems, and hears why', () async {
    audio = engine.addPushed();
    final opened = await open('plain', {'kind': 'cw'});
    expect(opened['error'], contains('does not declare requiresRadioRead'));
    final events = await heardUntil('plain', 'its close', (e) => e['type'] == 'close');
    expect(events.map((e) => e['type']), ['error', 'close']);
    final pane = modems.watch('rig', DecoderKind.cw);
    final modem = pane.modem!;
    pane.release();
    expect(modem.isClosed, isTrue, reason: 'the refused open took no lease that would keep the radio read');
  }, timeout: const Timeout(Duration(seconds: 60)));

  // An address is worked out at the open: one naming nothing must refuse,
  // never fall through to Radio A the way an omitted radio does.
  test('a modem opened by an address reads the radio it names, and one naming nothing is refused', () async {
    final asked = <String?>[];
    extensions.radioCalls.resolve = (address, {category}) {
      asked.add(category);
      return address == 'tag:hf' ? 'rig' : null;
    };
    await open('reader', {'kind': 'cw', 'radio': 'tag:hf'});
    await open('other', {'kind': 'cw', 'radio': 'tag:vhf'});
    expect((await heardUntil('reader', 'its state', (e) => e['type'] == 'state')).first, containsPair('problem', 'noAudio'));
    final refused = await heardUntil('other', 'its close', (e) => e['type'] == 'close');
    expect(refused.first, containsPair('message', contains('no radio tag:vhf')));
    expect(asked, everyElement(kCategoryTransceiver), reason: 'a tag on a radio and its rotator names the radio to a modem');
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('a CW modem says what it reads, then the stations it finds and their text, on the dial', () async {
    await open('reader', {'kind': 'cw'});
    var events = await heardUntil('reader', 'its state', (e) => e['type'] == 'state');
    expect(events.first, {'type': 'state', 'kind': 'cw', 'problem': 'noAudio', 'searching': true, 'audioHz': 600.0});

    audio = engine.addPushed();
    cat.changed();
    // Twice: the search finds a station only after its first character.
    await _play(audio!, _cq());
    await _play(audio!, _cq());
    events = await heardWhen('reader', 'a whole CQ', (events) => events.where((e) => e['type'] == 'text').map((e) => e['text']).join().contains('CQ'));
    expect(events.where((e) => e['type'] == 'state').last['problem'], isNull, reason: 'the radio is heard now');
    final stream = events.lastWhere((e) => e['type'] == 'stream' && e['state'] == 'locked');
    expect(stream['audioHz'] as num, closeTo(700, 15));
    expect(stream['rfHz'] as num, closeTo(14070700, 15), reason: 'USB puts the tone above the dial');
    expect(stream['tracked'], isFalse, reason: 'the search found it');
    final piece = events.firstWhere((e) => e['type'] == 'text');
    expect(piece['streamId'], stream['id']);
    expect(piece.keys, containsAll(['final', 'timeMillis', 'audioHz']));
    expect(events.where((e) => e['type'] == 'text' && e.containsKey('own')), isEmpty, reason: 'the radio never went on the air');
  }, timeout: const Timeout(Duration(seconds: 60)));

  // The operator's sidetone lands on the stream of the station at their
  // pitch: an extension that cannot tell it apart shows it as that
  // station's copy.
  test("a CW modem's text read while the radio is on the air says it is the operator's own", () async {
    await open('reader', {'kind': 'cw'});
    cat.transmitting = true;
    audio = engine.addPushed();
    cat.changed();
    await Future<void>.delayed(kOnAirPoll * 3);
    await _playLive(audio!, _cq());
    await _playLive(audio!, _cq());
    final events = await heardWhen('reader', 'a whole CQ', (events) => events.where((e) => e['type'] == 'text').map((e) => e['text']).join().contains('CQ'));
    final texts = events.where((e) => e['type'] == 'text');
    expect(texts, isNotEmpty);
    expect(texts.map((e) => e['own']), everyElement(isTrue));
  }, timeout: const Timeout(Duration(seconds: 60)));

  // One modem per radio and kind: an extension and the pane steer the same
  // one, and each hears where the other left it.
  test('an extension steers the modem the pane reads, and hears the pane steer it back', () async {
    final pane = modems.watch('rig', DecoderKind.cw);
    addTearDown(pane.release);
    audio = engine.addPushed();
    cat.changed();
    final opened = await open('reader', {'kind': 'cw', 'radio': 'A'});

    final id = await call('reader', 'modemTrack', {'socketId': opened['socketId'], 'audioHz': 900});
    expect(pane.searching, isFalse);
    expect(pane.pitchHz, 900);
    expect(id, pane.trackedStream, reason: 'track answers with the stream read at the tone');
    await heardUntil('reader', 'its own change', (e) => e['type'] == 'state' && e['audioHz'] == 900 && e['searching'] == false);

    pane.search();
    // After the extension's own change: the state it heard on opening said
    // the modem was searching too.
    await heardWhen('reader', "the pane's change", (events) {
      final states = events.where((e) => e['type'] == 'state').toList();
      final own = states.indexWhere((e) => e['audioHz'] == 900 && e['searching'] == false);
      return states.skip(own + 1).any((e) => e['searching'] == true);
    });

    await expectLater(
      call('reader', 'modemTrack', {'socketId': opened['socketId'], 'audioHz': 50}),
      throwsA(isA<ExtensionHostException>().having((e) => '$e', 'message', contains('200-3000'))),
    );
    await expectLater(
      call('other', 'modemSearch', {'socketId': opened['socketId']}),
      throwsA(isA<ExtensionHostException>().having((e) => '$e', 'message', contains('is not open'))),
      reason: "another extension cannot steer through this one's handle",
    );
  }, timeout: const Timeout(Duration(seconds: 60)));

  // Code written for WSJT-X's `decode` reads these unchanged: a field named
  // otherwise, or a tone in kHz, would silently read as missing.
  test("an FT4 decode arrives under WSJT-X's field names, on the dial it was heard on", () async {
    cat.vfo = const VfoReading(freqKHz: 14080, mode: 'DATA-USB');
    final opened = await open('reader', {'kind': 'ft4'});
    audio = engine.addPushed();
    cat.changed();
    final slot = await playFt4Slot(audio!, 'CQ K1ABC FN42');
    final events = await heardUntil('reader', 'the decode', (e) => e['type'] == 'decode');
    final decode = events.firstWhere((e) => e['type'] == 'decode');
    expect(decode['mode'], 'FT4');
    expect(decode['message'], 'CQ K1ABC FN42');
    expect(decode['time'], slot % Duration.millisecondsPerDay, reason: 'WSJT-X counts from midnight UTC');
    expect(decode['deltaFrequency'], closeTo(1200, 3));
    expect(decode['dialFrequency'], 14080000);
    expect(decode['deltaTime'] as num, closeTo(0, 0.3));
    expect(decode['snr'], isA<int>());

    // A sequencer answers on the slot event, not on a decode: a slot that
    // heard nobody must say so, or it waits for decodes that never come.
    bool itsSlot(Map<String, dynamic> e) => e['type'] == 'slot' && e['time'] == decode['time'];
    final after = await heardUntil('reader', 'its slot read', itsSlot);
    final read = after.firstWhere(itsSlot);
    expect(read, containsPair('decodes', 1));
    expect(read['slot'], (slot ~/ 7500).isEven ? 'first' : 'second');
    expect(after.indexWhere((e) => e['type'] == 'decode'), lessThan(after.indexOf(read)), reason: 'its decodes come first');

    await expectLater(
      call('reader', 'modemTrack', {'socketId': opened['socketId'], 'audioHz': 1200}),
      throwsA(isA<ExtensionHostException>().having((e) => '$e', 'message', contains('reads its whole passband'))),
    );
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('an open the app cannot serve ends in an error and a close', () async {
    await open('reader', {'kind': 'psk31'});
    await open('reader', {'kind': 'cw', 'radio': 'B'});
    available = false;
    await open('reader', {'kind': 'cw'});
    final all = await heardWhen('reader', 'three closes', (events) => events.where((e) => e['type'] == 'close').length >= 3);
    expect(all.where((e) => e['type'] == 'close'), hasLength(3));
    expect(all.any((e) => refusedWith(e, 'unknown kind psk31')), isTrue);
    expect(all.any((e) => refusedWith(e, 'no radio B')), isTrue);
    expect(all.any((e) => refusedWith(e, 'not available')), isTrue);
  }, timeout: const Timeout(Duration(seconds: 60)));

  // The lease is the pane's too: an extension closing its handle must not
  // close the modem under the pane.
  test('closing a handle ends its lease alone; the modem closes with the last', () async {
    audio = engine.addPushed();
    final opened = await open('reader', {'kind': 'cw'});
    final pane = modems.watch('rig', DecoderKind.cw);
    expect(pane.modem, isNotNull);

    await call('reader', 'modemClose', {'socketId': opened['socketId']});
    await heardUntil('reader', 'its close', (e) => e['type'] == 'close');
    expect(pane.modem, isNotNull, reason: 'the pane still reads it');
    final modem = pane.modem!;
    pane.release();
    expect(modem.isClosed, isTrue);
  }, timeout: const Timeout(Duration(seconds: 60)));

  // A modem reopened on new audio numbers its streams from 1 again: a reader
  // keeping text by stream id, told nothing, would append the next station's
  // copy to this one's.
  test('a modem that closes says each of its streams is lost', () async {
    audio = engine.addPushed();
    await open('reader', {'kind': 'cw'});
    await _play(audio!, _cq());
    await _play(audio!, _cq());
    var events = await heardUntil('reader', 'a locked stream', (e) => e['type'] == 'stream' && e['state'] == 'locked');
    final id = events.firstWhere((e) => e['type'] == 'stream' && e['state'] == 'locked')['id'];

    audio = engine.addPushed();
    cat.changed();
    events = await heardUntil('reader', 'the stream lost', (e) => e['type'] == 'stream' && e['id'] == id && e['state'] == 'lost');
    final lost = events.indexWhere((e) => e['type'] == 'stream' && e['id'] == id && e['state'] == 'lost');
    final locked = events.lastIndexWhere((e) => e['type'] == 'stream' && e['id'] == id && e['state'] == 'locked');
    expect(lost, greaterThan(locked));
  }, timeout: const Timeout(Duration(seconds: 60)));

  // A runtime that goes away takes its handles with it: a lease it left
  // behind would keep the modem reading, and spotting, for nobody.
  test("replacing the extensions' runtime ends their leases", () async {
    audio = engine.addPushed();
    await open('reader', {'kind': 'cw'});
    await extensions.setDevBundles({'reader': bundle('reader', read: true)});
    final pane = modems.watch('rig', DecoderKind.cw);
    final modem = pane.modem!;
    pane.release();
    expect(modem.isClosed, isTrue, reason: 'only the pane held it once the old runtime was gone');
  }, timeout: const Timeout(Duration(seconds: 60)));

  // Text names its stream by id: a reader that joined after the stream was
  // found would otherwise get text for a stream it was never told of.
  test('a handle opened on a modem already reading hears its streams first', () async {
    final pane = modems.watch('rig', DecoderKind.cw);
    addTearDown(pane.release);
    audio = engine.addPushed();
    cat.changed();
    await _play(audio!, _cq());
    await _play(audio!, _cq());
    expect(pane.streams.where((s) => s.locked), isNotEmpty);

    await open('reader', {'kind': 'cw'});
    final events = await heardUntil('reader', 'the stream', (e) => e['type'] == 'stream');
    expect(events.first['type'], 'state');
    expect(events[1], containsPair('state', 'locked'));
  }, timeout: const Timeout(Duration(seconds: 60)));

  // The in-process runtime runs a handler inside the host call that hands it
  // its event: one that steered its modem from there would add to the
  // watch's event stream while that stream is still firing, and throw.
  test('a handler that steers its modem from inside its own event steers it', () async {
    final calls = ModemHostCalls(bundleOf: (key) => key)
      ..service = modems
      ..available = (() => true)
      ..radioNode = ((radio) => 'rig');
    addTearDown(calls.closeAll);
    final pane = modems.watch('rig', DecoderKind.cw);
    addTearDown(pane.release);
    audio = engine.addPushed();
    cat.changed();

    var opened = false;
    calls.attach((socketId, event) {
      if (opened && event['type'] == 'state' && event['searching'] == true) {
        calls.handle('modemTrack', {'extensionKey': 'reader', 'socketId': socketId, 'audioHz': 900});
      }
    });
    await calls.handle('modemOpen', {'extensionKey': 'reader', 'socketId': 1, 'kind': 'cw'});
    opened = true;

    pane.search();
    await Future<void>.delayed(Duration.zero);
    expect(pane.searching, isFalse, reason: "the handler's track came after the pane's search");
    expect(pane.pitchHz, 900);
  });

  // Transmitting keys the radio: the read grant that opens a modem must not
  // be enough to put a station on the air.
  test('only an extension that may command the radio transmits, and only on FT8 and FT4', () async {
    final reading = await open('reader', {'kind': 'ft4'});
    final sending = await open('sender', {'kind': 'ft4'});
    final morse = await open('sender', {'kind': 'cw'});
    await expectLater(
      call('reader', 'modemTransmit', {'socketId': reading['socketId'], 'message': 'CQ K1ABC FN42'}),
      throwsA(isA<ExtensionHostException>().having((e) => '$e', 'message', contains('does not declare requiresRadioWrite'))),
    );
    await expectLater(
      call('sender', 'modemTransmit', {'socketId': morse['socketId'], 'message': 'CQ'}),
      throwsA(isA<ExtensionHostException>().having((e) => '$e', 'message', contains('cw does not transmit'))),
    );
    await expectLater(
      call('sender', 'modemTransmit', {'socketId': sending['socketId'], 'message': 'CQ K1ABC FN42', 'slot': 'third'}),
      throwsA(isA<ExtensionHostException>().having((e) => '$e', 'message', contains('slot must be first or second'))),
    );
    expect(player!.played, isEmpty);
  }, timeout: const Timeout(Duration(seconds: 60)));

  // A second message queued behind the first would go out in a slot the
  // first one's sender never chose; Escape must stop an extension's message
  // as it stops the operator's.
  test("a message waits for its slot alone, Escape stops it, and one the radio cannot play says why", () async {
    final sending = await open('sender', {'kind': 'ft4'});
    final first = call('sender', 'modemTransmit', {'socketId': sending['socketId'], 'message': 'cq k1abc fn42'});
    final watch = modems.watch('rig', DecoderKind.ft4);
    addTearDown(watch.release);
    for (var i = 0; i < 200 && !watch.transmitter!.busy; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    expect(await call('sender', 'modemTransmit', {'socketId': sending['socketId'], 'message': 'CQ K1ABC FN42'}), {'sent': false, 'problem': 'busy'});

    expect(cat.scheduledKeying.any((stop) => stop()), isTrue, reason: 'Escape reaches the message waiting for its slot');
    expect(await first, {'sent': false, 'problem': 'stopped'});
    // Its slot may come round before the stop on a loaded machine: a
    // message already on the air must have had its voice stopped.
    expect(player!.played.isEmpty || player!.stopped, isTrue, reason: 'Escape took it off the air');

    player = null;
    expect(await call('sender', 'modemTransmit', {'socketId': sending['socketId'], 'message': 'CQ K1ABC FN42'}), {'sent': false, 'problem': 'noComputerAudio'});
  }, timeout: const Timeout(Duration(seconds: 60)));

  // The modem outlives the handle while the pane reads it: a message the
  // extension left queued would key the radio after it closed, or after the
  // operator turned the extension off.
  test("closing a handle stops the message it asked for, though the pane still reads the modem", () async {
    final pane = modems.watch('rig', DecoderKind.ft4);
    addTearDown(pane.release);
    final sending = await open('sender', {'kind': 'ft4'});
    final sent = call('sender', 'modemTransmit', {'socketId': sending['socketId'], 'message': 'CQ K1ABC FN42'});
    for (var i = 0; i < 200 && !pane.transmitter!.busy; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    await call('sender', 'modemClose', {'socketId': sending['socketId']});
    expect(await sent, {'sent': false, 'problem': 'stopped'});
    expect(pane.transmitter!.busy, isFalse);
    expect(player!.played.isEmpty || player!.stopped, isTrue, reason: 'nothing left to key, or taken off the air');
  }, timeout: const Timeout(Duration(seconds: 60)));

  // An extension that follows the radio asks the app which kind it would read
  // it with: one working it out from the mode alone reads FT8 as RTTY on the
  // radios that put both in DATA-USB.
  test('kindFor names the kind the radio is read with, and nothing while the radio does not say', () async {
    cat.vfo = const VfoReading(freqKHz: 14074, mode: 'DATA-USB');
    expect(await call('reader', 'modemKindFor', {}), 'ft8');
    cat.vfo = const VfoReading(freqKHz: 14030, mode: 'CW');
    expect(await call('reader', 'modemKindFor', {'radio': 'A'}), 'cw');
    cat.vfo = const VfoReading(freqKHz: 14074);
    expect(await call('reader', 'modemKindFor', {}), isNull, reason: 'no mode, no kind: a guess would reopen the modem on it');
    expect(await call('reader', 'modemKindFor', {'radio': 'B'}), isNull);
    await expectLater(
      call('plain', 'modemKindFor', {}),
      throwsA(isA<ExtensionHostException>().having((e) => '$e', 'message', contains('does not declare requiresRadioRead'))),
    );
  }, timeout: const Timeout(Duration(seconds: 60)));

  // Stop is the extension's own Escape: a QSO it gives up on must not leave
  // its next message keying the radio, and an extension that may only read
  // cannot take another's off the air.
  test('stop ends the message the handle asked for, and takes the grant that sends one', () async {
    final sending = await open('sender', {'kind': 'ft4'});
    final sent = call('sender', 'modemTransmit', {'socketId': sending['socketId'], 'message': 'CQ K1ABC FN42'});
    final watch = modems.watch('rig', DecoderKind.ft4);
    addTearDown(watch.release);
    for (var i = 0; i < 200 && !watch.transmitter!.busy; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    await expectLater(
      call('reader', 'modemStop', {'socketId': sending['socketId']}),
      throwsA(isA<ExtensionHostException>().having((e) => '$e', 'message', contains('does not declare requiresRadioWrite'))),
    );
    expect(watch.transmitter!.busy, isTrue);

    await call('sender', 'modemStop', {'socketId': sending['socketId']});
    expect(await sent, {'sent': false, 'problem': 'stopped'});
    expect(watch.transmitter!.busy, isFalse);
    expect(player!.played.isEmpty || player!.stopped, isTrue, reason: 'nothing left to key, or taken off the air');
  }, timeout: const Timeout(Duration(seconds: 60)));

  // A QSO an extension sequences has a message waiting only for part of
  // each cycle: between its messages, Escape finds nothing to stop, and the
  // extension must still hear it or key the radio again at its next slot.
  test('Escape tells every FT8 and FT4 handle on the radio, whether or not a message was waiting', () async {
    final sending = await open('sender', {'kind': 'ft4'});
    final reading = await open('reader', {'kind': 'ft8'});
    await open('other', {'kind': 'cw'});
    final watch = modems.watch('rig', DecoderKind.ft4);
    addTearDown(watch.release);
    // Escape reaches the modems once one of them has sent.
    final sent = call('sender', 'modemTransmit', {'socketId': sending['socketId'], 'message': 'CQ K1ABC FN42'});
    for (var i = 0; i < 200 && !watch.transmitter!.busy; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    expect(cat.scheduledKeying.any((stop) => stop()), isTrue);
    expect(await sent, {'sent': false, 'problem': 'stopped'});
    await heardUntil('sender', 'the stop', (e) => e['type'] == 'stop');

    expect(cat.scheduledKeying.fold(false, (stopped, stop) => stop() | stopped), isFalse, reason: 'nothing was waiting, and nothing went out');
    final heard = await heardWhen('sender', 'the second stop', (events) => events.where((e) => e['type'] == 'stop').length >= 2);
    expect(heard.where((e) => e['type'] == 'stop'), hasLength(2));
    expect(reading['error'], isNull);
    await heardUntil('reader', 'the stop on its FT8 watch', (e) => e['type'] == 'stop');
    final cw = await heardUntil('other', 'its state', (e) => e['type'] == 'state');
    expect(cw.any((e) => e['type'] == 'stop'), isFalse, reason: 'CW sends nothing to stop');
  }, timeout: const Timeout(Duration(seconds: 60)));

  // A skimmer is the handle's own: the range it asks for is the one it
  // reads, and says it reads, and steering it as a shared modem is steered
  // would be a call that silently does nothing.
  test('a skimmer reads the range it opened on, says when the radio has no IQ, and moves with setRange', () async {
    final opened = await open('reader', {'kind': 'cwSkimmer', 'fromKHz': 7000, 'toKHz': 7040, 'maxStreams': 16});
    expect(opened['error'], isNull);
    var events = await heardUntil('reader', 'its state', (e) => e['type'] == 'state');
    expect(events.firstWhere((e) => e['type'] == 'state'), {'type': 'state', 'kind': 'cwSkimmer', 'problem': 'noIq', 'fromKHz': 7000, 'toKHz': 7040});

    iq.hearing = true;
    cat.changed();
    await heardUntil('reader', 'the IQ', (e) => e['type'] == 'state' && e['problem'] == null);

    await call('reader', 'modemSetRange', {'socketId': opened['socketId'], 'fromKHz': 14000});
    events = await heardUntil('reader', 'the new range', (e) => e['type'] == 'state' && e['fromKHz'] == 14000);
    expect(events.lastWhere((e) => e['type'] == 'state').containsKey('toKHz'), isFalse, reason: 'left out, the edge of the IQ');

    for (final method in ['modemTrack', 'modemSearch']) {
      await expectLater(
        call('reader', method, {'socketId': opened['socketId'], 'audioHz': 700}),
        throwsA(isA<ExtensionHostException>().having((e) => '$e', 'message', contains('reads every station in its range'))),
        reason: method,
      );
    }
  }, timeout: const Timeout(Duration(seconds: 60)));

  // The state names what the handle reads: an extension holding a CW and an
  // RTTY skimmer tells them apart by it.
  test('an RTTY skimmer says it is one', () async {
    await open('reader', {'kind': 'rttySkimmer', 'fromKHz': 14080, 'toKHz': 14100});
    final events = await heardUntil('reader', 'its state', (e) => e['type'] == 'state');
    expect(events.firstWhere((e) => e['type'] == 'state'), containsPair('kind', 'rttySkimmer'));
  }, timeout: const Timeout(Duration(seconds: 60)));

  // The operator's sensitivity: set through any reader of a kind, every
  // reader of it reads at it, the pane among them; a skimmer, reading a
  // whole band of weak signals, keeps its own apart.
  test("a least SNR set through a handle holds for the pane's modem, and a skimmer's is its own", () async {
    final pane = modems.watch('rig', DecoderKind.cw);
    addTearDown(pane.release);
    audio = engine.addPushed();
    cat.changed();
    final cw = await open('reader', {'kind': 'cw', 'radio': 'A'});
    final skim = await open('reader', {'kind': 'cwSkimmer'});

    await call('reader', 'modemSetMinSnr', {'socketId': cw['socketId'], 'minSnr': 18});
    expect(pane.minSnr, 18);
    await heardUntil('reader', 'the least on the decoder', (e) => e['type'] == 'state' && e['kind'] == 'cw' && e['minSnr'] == 18);
    expect(modems.minSnr('cwSkimmer'), isNull);

    await call('reader', 'modemSetMinSnr', {'socketId': skim['socketId'], 'minSnr': 25});
    await heardUntil('reader', 'the least on the skimmer', (e) => e['type'] == 'state' && e['kind'] == 'cwSkimmer' && e['minSnr'] == 25);
    expect(pane.minSnr, 18);

    await call('reader', 'modemSetMinSnr', {'socketId': cw['socketId'], 'minSnr': null});
    expect(pane.minSnr, isNull, reason: "null is the decoder's own");
    await expectLater(
      call('reader', 'modemSetMinSnr', {'socketId': cw['socketId'], 'minSnr': 2}),
      throwsA(isA<ExtensionHostException>().having((e) => '$e', 'message', contains('3-40 dB'))),
    );
  }, timeout: const Timeout(Duration(seconds: 60)));

  // The expected speed is steering, shared like a search: a pane set to a
  // contest's speeds and an extension reading the same radio read one
  // modem, and the last to set it wins. A speed is a weight, so nonsense
  // that would make it a wall is refused rather than taken.
  test("a CW handle steers the speed the radio's CW modem expects, and nonsense or another kind is refused", () async {
    final pane = modems.watch('rig', DecoderKind.cw);
    addTearDown(pane.release);
    audio = engine.addPushed();
    cat.changed();
    final cw = await open('reader', {'kind': 'cw', 'radio': 'A'});

    await call('reader', 'modemSetSpeed', {
      'socketId': cw['socketId'],
      'speed': {'wpm': 28, 'lowWpm': 25, 'highWpm': 35},
    });
    expect(pane.speed, (wpm: 28.0, lowWpm: 25.0, highWpm: 35.0));
    await heardUntil('reader', 'the speed on the decoder', (e) => e['type'] == 'state' && (e['speed'] as Map?)?['wpm'] == 28);

    await call('reader', 'modemSetSpeed', {
      'socketId': cw['socketId'],
      'speed': {'wpm': 22},
    });
    expect(pane.speed, (wpm: 22.0, lowWpm: null, highWpm: null), reason: 'a range left out is the decoder\'s own');
    await call('reader', 'modemSetSpeed', {'socketId': cw['socketId'], 'speed': null});
    expect(pane.speed, isNull);

    for (final bad in [
      {'wpm': 80},
      {'wpm': 28, 'lowWpm': 30},
      {'wpm': 28, 'highWpm': 20},
      {'lowWpm': 25},
    ]) {
      await expectLater(call('reader', 'modemSetSpeed', {'socketId': cw['socketId'], 'speed': bad}), throwsA(isA<ExtensionHostException>()), reason: '$bad');
    }
    final rtty = await open('reader', {'kind': 'rtty', 'radio': 'A'});
    await expectLater(
      call('reader', 'modemSetSpeed', {
        'socketId': rtty['socketId'],
        'speed': {'wpm': 28},
      }),
      throwsA(isA<ExtensionHostException>().having((e) => '$e', 'message', contains('keys at no speed'))),
    );
  }, timeout: const Timeout(Duration(seconds: 60)));

  // Hints are steering like the speed: the pane and the extension read one
  // modem. A word the decoder could never hear (a space inside it, a
  // character CW has no sign for) is refused rather than silently dropped,
  // so the extension learns its list is wrong.
  test("a CW handle tells the radio's CW modem the words to expect, and nonsense or another kind is refused", () async {
    final pane = modems.watch('rig', DecoderKind.cw);
    addTearDown(pane.release);
    audio = engine.addPushed();
    cat.changed();
    final cw = await open('reader', {'kind': 'cw', 'radio': 'A'});

    await call('reader', 'modemSetHints', {
      'socketId': cw['socketId'],
      'words': ['9a1aa', 'K1ABC/P', '15'],
    });
    expect(pane.hints, ['9A1AA', 'K1ABC/P', '15'], reason: 'upper case, as the decoder reads');
    await call('reader', 'modemSetHints', {'socketId': cw['socketId'], 'words': <String>[]});
    expect(pane.hints, isEmpty);

    for (final bad in [
      ['K1 ABC'],
      ['K1ABC', 'ÄÖ'],
      [''],
      [42],
      'K1ABC',
      List.filled(2001, 'K1ABC'),
    ]) {
      await expectLater(call('reader', 'modemSetHints', {'socketId': cw['socketId'], 'words': bad}), throwsA(isA<ExtensionHostException>()), reason: '$bad');
    }
    final rtty = await open('reader', {'kind': 'rtty', 'radio': 'A'});
    await expectLater(
      call('reader', 'modemSetHints', {
        'socketId': rtty['socketId'],
        'words': ['K1ABC'],
      }),
      throwsA(isA<ExtensionHostException>().having((e) => '$e', 'message', contains('reads no words'))),
    );
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('a range or a cap a skimmer cannot read is refused, and only a skimmer takes a range', () async {
    await open('reader', {'kind': 'cwSkimmer', 'fromKHz': 7040, 'toKHz': 7000});
    await open('reader', {'kind': 'cwSkimmer', 'maxStreams': 100});
    await open('reader', {'kind': 'cwSkimmer', 'fromKHz': '7000'});
    final all = await heardWhen('reader', 'three closes', (events) => events.where((e) => e['type'] == 'close').length >= 3);
    expect(all.any((e) => refusedWith(e, 'fromKHz must be below toKHz')), isTrue);
    expect(all.any((e) => refusedWith(e, 'maxStreams must be')), isTrue);
    expect(all.any((e) => refusedWith(e, 'fromKHz must be a frequency')), isTrue);

    final cw = await open('reader', {'kind': 'cw'});
    await expectLater(
      call('reader', 'modemSetRange', {'socketId': cw['socketId'], 'fromKHz': 7000}),
      throwsA(isA<ExtensionHostException>().having((e) => '$e', 'message', contains('only a skimmer reads a range'))),
    );
  }, timeout: const Timeout(Duration(seconds: 60)));

  // A skimmer's stream is placed by the modem on the air: a tone beside it
  // would read as an audio offset from a dial the skimmer never used.
  test("a skimmer's streams are on the air, with no tone", () {
    final skimmer = modems.skim('rig');
    addTearDown(skimmer.release);
    final view = ModemStreamView(3)
      ..rfHz = 7033000
      ..widthHz = 40
      ..wpm = 22;
    expect(ModemHostCalls.skimmerEventOf(skimmer, HeardStream(view, state: ModemStreamState.locked, tracked: false)), {
      'type': 'stream',
      'id': 3,
      'state': 'locked',
      'tracked': false,
      'widthHz': 40.0,
      'rfHz': 7033000.0,
      'wpm': 22.0,
    });
  });
}
