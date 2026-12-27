// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_extension_host/halo_extension_host.dart' show ExtensionHostException;
import 'package:ham2k_logger/services/cat/cat_ptt.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat/operating_style.dart';
import 'package:ham2k_logger/services/cat/spectrum.dart';
import 'package:ham2k_logger/services/extensions/extension_info.dart';
import 'package:ham2k_logger/services/extensions/radio_host_calls.dart';
import 'package:ham2k_logger/services/panel_radio_service.dart';
import 'package:ham2k_logger/services/radio_service.dart';

import '../support/fake_clock.dart';

class TestDriver extends Fake implements EquipmentDriver {
  @override
  List<String> settableModes(Map<String, dynamic> config) => const ['LSB', 'USB', 'CW', 'CW-R', 'AM', 'FM', 'DATA-USB'];
}

class TestRadioType extends Fake implements EquipmentType {
  TestRadioType([this.config = const {}]);
  final Map<String, dynamic> config;
  @override
  String get category => kCategoryTransceiver;
  @override
  EquipmentDriver get driver => TestDriver();
  @override
  Map<String, dynamic> driverConfig(Map<String, dynamic> stored) => config;
}

class TestSwitchType extends Fake implements EquipmentType {
  @override
  String get category => kCategoryAntennaSwitch;
}

/// A radio's keyer, as [TestCat] answers for it: the same for either radio,
/// with the radio each send went to recorded.
class _TestKeyer extends Fake implements RadioKeyer {
  _TestKeyer(this.cat, this.radio);

  final TestCat cat;
  @override
  final String radio;

  @override
  bool get canKeyCw => cat.keysCw;
  @override
  bool get cwSending => false;
  @override
  int? get keyerSpeed => 22;
  @override
  ({int min, int max})? get keyerSpeedRange => (min: 5, max: 50);
  @override
  bool setKeyerSpeed(int wpm) {
    cat.keyed.add('wpm:$wpm');
    return cat.keysCw && !cat.speedRefused;
  }

  @override
  bool get canPlayVoice => cat.playsVoice;
  @override
  int get voiceMemoryCount => 2;
  @override
  String voiceMessageShownLabel(int n) => 'Message $n';
  @override
  bool get canPtt => cat.hasPtt;

  @override
  bool sendCw(String text, {bool hasMessageOne = false, bool repeat = false}) {
    cat.keyedFor.add(radio);
    cat.keyed.add('cw:$text');
    return cat.keysCw;
  }

  @override
  void playVoiceMemory(int n, {bool repeat = true}) {
    cat.keyedFor.add(radio);
    cat.keyed.add('voice:$n:${repeat ? 'repeat' : 'once'}');
  }
}

class TestCat extends Fake implements CatService {
  MainVfo? selected = const LocalRadio('a');
  EquipmentState state = const EquipmentState(
    status: EquipmentStatus.connected,
    vfo: VfoReading(freqKHz: 14074, mode: 'USB'),
  );
  @override
  MainVfo? get radio1 => selected;
  @override
  EquipmentNode? nodeFor(String uuid) => ['a', 'b', 'switch'].contains(uuid) ? EquipmentNode(uuid: uuid, typeKey: 'test') : null;
  @override
  List<EquipmentNode> get nodes => [nodeFor('a')!, nodeFor('b')!, nodeFor('switch')!];
  Map<String, dynamic> modelConfig = const {};
  @override
  EquipmentType? typeFor(EquipmentNode node) => node.uuid == 'switch' ? TestSwitchType() : TestRadioType(modelConfig);
  @override
  bool isRadio1(String uuid) => selected == LocalRadio(uuid);

  /// SO2R's Radio B, when there is one.
  String? radioB;
  @override
  bool isRadio2(String uuid) => radioB == uuid;
  @override
  String? get radio2 => radioB;
  final styles = {'A': OperatingStyle.run, 'B': OperatingStyle.normal};
  @override
  OperatingStyle styleOf(String radio) => styles[radio]!;
  @override
  List<String> get styledRadios => radioB == null ? const ['A'] : const ['A', 'B'];
  @override
  bool tracksStyle = true;
  @override
  String operatorRadio = 'A';
  @override
  OperatingStyle? trackedStyleOf(String radio) => tracksStyle ? styles[radio] : null;
  final deviceIds = <String, String>{};
  final channels = <String, Map<String, String>>{};
  @override
  String? logicalDeviceIdFor(String uuid) => deviceIds[uuid];
  @override
  Map<String, String>? logicalChannelFor(String uuid) => channels[uuid];
  final connections = <String>[];
  @override
  Future<void> connect(String uuid) async {
    connections.add('connect:$uuid');
  }

  @override
  Future<void> disconnect(String uuid, {bool byUser = true}) async {
    connections.add('disconnect:$uuid');
  }

  final tuned = <String, VfoReading>{};
  @override
  void tuneNode(String uuid, VfoReading wanted) {
    tuned[uuid] = wanted;
  }

  @override
  EquipmentState stateFor(String uuid) => state;

  /// The VFOs [vfoFreqKHzFor] reads, as CatService reads RadioService's; none, the report.
  TestRadio? vfos;

  @override
  String vfoKeyFor(String uuid) => isRadio1(uuid) ? 'vfoA' : (isRadio2(uuid) ? 'vfoB' : uuid);

  @override
  double? vfoFreqKHzFor(String uuid) => (isLiveRadio(state) ? vfos?.vfo(vfoKeyFor(uuid)).freq : null) ?? state.vfo.freqKHz;

  final powered = <String, num>{};
  @override
  void setNodePower(String uuid, num watts) => powered[uuid] = watts;

  final tuners = <String, bool>{};
  @override
  void setNodeTuner(String uuid, {required bool inline}) => tuners[uuid] = inline;

  bool startsTune = false;
  final tunes = <String>[];
  @override
  bool canStartTuneFor(String uuid) => startsTune;
  @override
  void startNodeTune(String uuid) => tunes.add(uuid);

  final passbands = <String, Passband>{};
  @override
  void setNodePassband(String uuid, Passband passband) => passbands[uuid] = passband;

  /// Applied as the radio would take it, so a test reads the result back from `ritXit`.
  @override
  void changeNodeRitXit(String uuid, RitXit Function(RitXit now) change) {
    final now = state.ritXit;
    if (now != null) state = state.copyWith(ritXit: change(now));
  }

  final antennas = <String, (String?, String?)>{};
  @override
  void setNodeAntenna(String uuid, {String? rx, String? tx}) => antennas[uuid] = (rx, tx);

  ({double? swrAverage, int endedAtMillis})? lastTransmission;
  @override
  ({double? swrAverage, int endedAtMillis})? lastTransmissionFor(String uuid) => lastTransmission;

  // What the app keys with — the keyer area's own view of it.
  bool keysCw = true, playsVoice = true, hasPtt = true, speedRefused = false, pttRefused = false;
  final keyed = <String>[];
  final pttHeld = ValueNotifier(false);

  /// The radio the app's PTT key is on, as CatPtt holds it: one radio at a time.
  String? pttOn;

  /// Each radio's keyer, which radio was read recorded in [askedOf].
  @override
  RadioKeyer keyer(String radio) {
    askedOf.add(radio);
    return _TestKeyer(this, radio);
  }

  @override
  late final PttKeyboard pttKeys = PttKeyboard(
    held: pttHeld,
    release: () {
      keyed.add('release');
      final was = pttOn != null;
      pttOn = null;
      pttHeld.value = false;
      return was;
    },
    escape: () => false,
    toggle: (_) {},
    hold: () => false,
  );
  @override
  bool get pttHeldOnRadio1 => pttOn != null && isRadio1(pttOn!);
  @override
  bool pttHeldOn(String? uuid) => pttOn != null && pttOn == uuid;

  /// A press that waits for SO2R's other radio, which the panel answers as
  /// accepted: the key goes down once that radio is off the air.
  String? pttWaitsOn;
  bool pttWaits = false;

  @override
  bool pttWaitingOn(String? uuid) => uuid != null && pttWaitsOn == uuid;

  /// The radio each keyer read was asked of, and each send went to.
  final askedOf = <String>[], keyedFor = <String>[];

  @override
  void togglePtt(String radio) {
    // _So2r.togglePtt: a press waits while the other radio is on the air, and a second takes it back.
    if (pttWaits) {
      pttWaitsOn = pttWaitsOn == radio ? null : radio;
      keyed.add('ptt:$radio:waiting');
      return;
    }
    // CatPtt.toggle: the radio it holds drops; any other radio is keyed, dropping the one held.
    pttOn = pttOn == radio || pttRefused ? null : radio;
    pttHeld.value = pttOn != null;
    keyed.add('ptt:$radio:${pttOn == radio}');
  }

  @override
  bool stopKeying() {
    keyed.add('stop');
    return true;
  }

  final raw = <({String uuid, List<int> bytes, Duration reply, List<int>? until})>[];

  /// What the radio's CAT link refuses a raw command with, if anything.
  String? rawRefused;
  List<int> rawReply = const [];

  /// Completed by the test to hold a reply window open.
  Completer<void>? rawHeld;
  @override
  Future<({String? refused, List<int>? reply})> sendNodeRaw(String uuid, List<int> bytes, {Duration reply = Duration.zero, List<int>? until}) async {
    if (rawRefused != null) return (refused: rawRefused, reply: null);
    raw.add((uuid: uuid, bytes: bytes, reply: reply, until: until));
    await rawHeld?.future;
    return (refused: null, reply: reply > Duration.zero ? rawReply : null);
  }

  EquipmentSession? session;
  @override
  EquipmentSession? connectedSession(String uuid) => session;
  @override
  String displayNameFor(EquipmentNode node) => 'Test radio';
}

class TestScope extends Fake implements SpectrumSession {
  String? unavailable;
  final requests = <SpectrumRequest>[];
  bool running = true;
  SpectrumCapabilities capabilities = const SpectrumCapabilities(
    spansHz: [25000, 50000],
    refMinDb: -20,
    refMaxDb: 20,
    refStepDb: .5,
    speeds: {SpectrumSpeed.slow, SpectrumSpeed.fast},
  );
  @override
  String? get spectrumUnavailable => unavailable;
  @override
  SpectrumCapabilities get spectrumCapabilities => capabilities;
  @override
  bool setSpectrum(SpectrumRequest request) {
    if (running) requests.add(request);
    return running;
  }
}

class TestRadio extends Fake implements RadioService {
  final calls = <({String key, double? freq, String? mode, num? power, int time})>[];
  @override
  void setVfo(
    String key, {
    double? freq,
    String? band,
    String? mode,
    num? power,
    double? txFreq,
    bool clearFreq = false,
    bool clearPower = false,
    bool clearTxFreq = false,
    VfoOrigin origin = VfoOrigin.user,
    bool? listensOnB,
    bool simplexOnly = false,
    bool elsewhere = false,
  }) {
    calls.add((key: key, freq: freq, mode: mode, power: power, time: realNowMillis()));
  }

  @override
  bool Function() viewOnly = () => false;

  /// The last frequency asked of [key], as RadioService shows a tune ahead of the radio's report.
  @override
  Vfo vfo(String key) {
    for (final call in calls.reversed) {
      if (call.key == key && call.freq != null) return Vfo(freq: call.freq);
    }
    return const Vfo();
  }
}

void main() {
  test('logical radios expose stable device grouping and their own receiver metadata even while disconnected', () {
    final cat = TestCat()
      ..deviceIds.addAll({'a': 'physical-k4', 'b': 'physical-k4'})
      ..channels.addAll({
        'a': {'key': 'main', 'label': 'Main'},
        'b': {'key': 'sub', 'label': 'Sub'},
      });
    final bridge = PanelRadioService(cat, TestRadio());
    for (final status in [EquipmentStatus.connected, EquipmentStatus.disconnected]) {
      cat.state = cat.state.copyWith(status: status);
      final radios = bridge.list();
      expect(radios.map((radio) => radio['id']), ['a', 'b']);
      expect(radios.map((radio) => radio['deviceId']), ['physical-k4', 'physical-k4']);
      expect(radios.map((radio) => radio['channel']), [
        {'key': 'main', 'label': 'Main'},
        {'key': 'sub', 'label': 'Sub'},
      ]);
      expect(bridge.read()['channel'], {'key': 'main', 'label': 'Main'});
      expect(bridge.read('b')['channel'], {'key': 'sub', 'label': 'Sub'});
    }
    cat.selected = const LocalRadio('b');
    expect(bridge.read()['id'], 'b');
    expect(bridge.read()['channel'], {'key': 'sub', 'label': 'Sub'});
  });

  // `set` is what lets an extension tell the logging radio and Radio B from
  // a radio a panel merely shows, and `opStyle` is that set's — a radio no set
  // works has none, never a borrowed one.
  test("a set's radio carries its set and the set's style; any other radio neither", () {
    final cat = TestCat();
    final bridge = PanelRadioService(cat, TestRadio());
    expect([for (final radio in bridge.list()) (radio['id'], radio['set'], radio['opStyle'])], [('a', 'A', 'run'), ('b', null, null)]);
    cat.radioB = 'b';
    expect([for (final radio in bridge.list()) (radio['id'], radio['set'], radio['opStyle'])], [('a', 'A', 'run'), ('b', 'B', 'normal')]);
    cat.styles['A'] = OperatingStyle.normal;
    expect(bridge.read()['opStyle'], 'normal');
    // Untracked (logging-fields.md § Operating style), the set's radio keeps
    // its set but carries no style: nothing records one.
    cat.tracksStyle = false;
    expect((bridge.read()['set'], bridge.read()['opStyle']), ('A', null));
    expect(bridge.opStyles(), isNull);
  });

  test("the radio of the set the operator is in says so, and no other", () {
    // A station-wide map or switch takes a click to be for that radio; read
    // off the logging radio alone, Radio B's operator turns Radio A's tower.
    final cat = TestCat()..radioB = 'b';
    final bridge = PanelRadioService(cat, TestRadio());
    expect([for (final radio in bridge.list()) (radio['id'], radio['operating'])], [('a', true), ('b', false)]);
    cat.operatorRadio = 'B';
    expect([for (final radio in bridge.list()) (radio['id'], radio['operating'])], [('a', false), ('b', true)]);
  });

  // A letter picks a set's radio, for an extension that wants "Radio B"
  // without tracking its id. With no Radio B the answer is no radio — never
  // the logging radio, which is what an omitted id means.
  test('readRadio takes A or B for a set, and B with no Radio B is no radio', () {
    final cat = TestCat();
    final bridge = PanelRadioService(cat, TestRadio());
    expect(bridge.readFor('A')['id'], 'a');
    expect(bridge.readFor('B')['id'], isNull);
    expect(bridge.readFor('B')['frequencyHz'], isNull);
    cat.radioB = 'b';
    expect(bridge.readFor('B')['id'], 'b');
    expect(bridge.readFor('b')['id'], 'b', reason: 'an id still reads its radio');
    expect(bridge.readFor(null)['id'], 'a');
  });

  test('ordinary radios and non-radio selections do not acquire logical receiver metadata', () {
    final cat = TestCat()
      ..deviceIds['switch'] = 'not-a-radio'
      ..channels['switch'] = {'key': 'sub', 'label': 'Not a receiver'};
    final bridge = PanelRadioService(cat, TestRadio());
    for (final radio in [...bridge.list(), bridge.read(), bridge.read('switch'), bridge.read('missing')]) {
      expect(radio.containsKey('deviceId'), false);
      expect(radio.containsKey('channel'), false);
    }
  });

  test('connection requests honor placement selection and reject stale identities', () {
    final cat = TestCat(), bridge = PanelRadioService(TestCat(), TestRadio());
    final local = PanelRadioService(cat, TestRadio());
    expect(local.setConnection({'id': 'b', 'connected': false})['reason'], 'changed');
    expect(cat.connections, isEmpty);
    expect(local.setConnection({'id': 'b', 'selection': 'b', 'connected': false})['accepted'], true);
    expect(local.setConnection({'id': 'a', 'connected': true})['accepted'], true);
    expect(cat.connections, ['disconnect:b', 'connect:a']);
    expect(bridge.setConnection({'id': 'a', 'connected': 'yes'})['reason'], 'invalid');
  });

  // The trap: a panel showing its own tune only once the radio reports it, so its dial jumps back
  // to the old frequency for the round trip — or one that can no longer tell the radio's word apart.
  test('a tune shows in frequencyHz at once, the radio report stays in reportedFrequencyHz, and units cross correctly', () async {
    final radio = TestRadio(), cat = TestCat()..vfos = radio, bridge = PanelRadioService(cat, radio);
    expect(bridge.read()['frequencyHz'], 14074000);
    final result = await bridge.set({'id': 'a', 'frequencyHz': 14075000, 'mode': 'CW'});
    expect(result['accepted'], true);
    expect(radio.calls.single.freq, 14075);
    expect(radio.calls.single.mode, 'CW');
    expect((result['state'] as Map)['frequencyHz'], 14075000);
    expect((result['state'] as Map)['reportedFrequencyHz'], 14074000);
    cat.state = cat.state.copyWith(status: EquipmentStatus.disconnected);
    expect(bridge.read()['frequencyHz'], 14074000, reason: 'a radio away is where it last said');
  });
  test('changed selection, stale state, TX and invalid commands never reach CAT', () async {
    final cat = TestCat(), radio = TestRadio(), bridge = PanelRadioService(cat, radio);
    expect((await bridge.set({'id': 'b', 'frequencyHz': 14075000}))['reason'], 'changed');
    cat.state = cat.state.copyWith(stale: true);
    expect((await bridge.set({'id': 'a', 'frequencyHz': 14075000}))['reason'], 'disconnected');
    cat.state = cat.state.copyWith(stale: false, telemetry: const RadioTelemetry(transmitting: true));
    expect((await bridge.set({'id': 'a', 'mode': 'CW'}))['reason'], 'transmitting');
    cat.state = cat.state.copyWith(telemetry: const RadioTelemetry(transmitting: false));
    expect((await bridge.set({'id': 'a', 'frequencyHz': double.nan}))['reason'], 'invalid');
    expect(radio.calls, isEmpty);
  });
  test('command pacing preserves the final value and rechecks selection after waiting', () async {
    final cat = TestCat(), radio = TestRadio(), bridge = PanelRadioService(cat, radio);
    await bridge.set({'id': 'a', 'frequencyHz': 14075000});
    await bridge.set({'id': 'a', 'frequencyHz': 14076000});
    expect(radio.calls.last.time - radio.calls.first.time, greaterThanOrEqualTo(250));
    expect(radio.calls.last.freq, 14076);
    final waiting = bridge.set({'id': 'a', 'frequencyHz': 14077000});
    cat.selected = const LocalRadio('b');
    expect((await waiting)['reason'], 'changed');
    expect(radio.calls, hasLength(2));
  });

  // The queue is one for every caller, paced: an extension calling in a loop
  // would otherwise hold every later command back, and a control dragged
  // against a slow link would walk the radio through every position it passed.
  test("an extension has at most four calls in the queue, the one being sent included, and its backlog is not another's", () {
    runOnFakeClock((async) async {
      final cat = TestCat(), radio = TestRadio(), bridge = PanelRadioService(cat, radio);
      final waiting = [
        for (var i = 0; i < PanelRadioService.setMaxWaiting; i++) bridge.set({'id': 'a', 'frequencyHz': 14075000 + i * 1000, 'extensionKey': 'x'}),
      ];
      expect((await bridge.set({'id': 'a', 'frequencyHz': 14080000, 'extensionKey': 'x'}))['reason'], 'busy');
      final other = bridge.set({'id': 'a', 'frequencyHz': 14081000, 'extensionKey': 'y'});
      expect((await Future.wait([...waiting, other])).map((answer) => answer['accepted']), everyElement(true));
      expect(
        (await bridge.set({'id': 'a', 'frequencyHz': 14082000, 'extensionKey': 'x'}))['accepted'],
        true,
        reason: 'the backlog drained, the extension is served again',
      );
      expect(radio.calls.map((call) => call.freq), [14075, 14076, 14077, 14078, 14081, 14082]);
    });
  });

  test('a call that cannot go out within two seconds of being made is answered expired, and moves nothing', () {
    runOnFakeClock((async) async {
      final cat = TestCat(), radio = TestRadio(), bridge = PanelRadioService(cat, radio);
      await bridge.set({'id': 'a', 'frequencyHz': 14000000, 'extensionKey': 'warm'});
      await Future<void>.delayed(const Duration(milliseconds: 100));
      // Three extensions' full backlogs, a tenth of a second after the last command: paced 250 ms
      // apart, the eighth goes out 1.9 s after it was asked for, and the ninth would at 2.15 s.
      final answers = await Future.wait([
        for (var i = 0; i < 12; i++) bridge.set({'id': 'a', 'frequencyHz': 14001000 + i * 1000, 'extensionKey': 'e${i ~/ 4}'}),
      ]);
      expect(answers.map((answer) => answer['reason']), [...List.filled(8, null), 'expired', 'expired', 'expired', 'expired']);
      expect(radio.calls.map((call) => call.freq), [14000, for (var i = 0; i < 8; i++) 14001 + i]);
    });
  });

  test('pinned panels read and tune their radio without changing the logging designation', () async {
    final cat = TestCat(), radio = TestRadio(), bridge = PanelRadioService(cat, radio);
    expect(bridge.list().map((r) => r['id']), ['a', 'b']);
    expect(bridge.read('b')['id'], 'b');
    final result = await bridge.set({'selection': 'b', 'id': 'b', 'frequencyHz': 7100000});
    expect(result['accepted'], true);
    // Through its own VFO, which CatService forwards to it: shown ahead of its report, as radio1's is.
    expect((radio.calls.single.key, radio.calls.single.freq), ('b', 7100));
    expect(cat.tuned, isEmpty);
    expect(cat.radio1, const LocalRadio('a'));
    expect((await bridge.set({'selection': 'gone', 'id': 'gone', 'frequencyHz': 7100000}))['reason'], 'changed');
  });
  // The trap: tuning Radio B straight at the rig leaves set B's fields on
  // the old frequency until the rig reports back — and a band picked there
  // meanwhile is measured against where the radio was.
  test("under SO2R, a panel tunes Radio B through Radio B's VFO", () async {
    final cat = TestCat()..radioB = 'b', radio = TestRadio(), bridge = PanelRadioService(cat, radio);
    expect((await bridge.set({'selection': 'b', 'id': 'b', 'frequencyHz': 7100000, 'mode': 'CW'}))['accepted'], true);
    expect(radio.calls.single.key, 'vfoB');
    expect((radio.calls.single.freq, radio.calls.single.mode), (7100, 'CW'));
    expect(cat.tuned, isEmpty);
    // Power still goes to the rig: nothing sends `vfoB`'s own power to Radio B.
    expect((await bridge.set({'selection': 'b', 'id': 'b', 'powerWatts': 25}))['accepted'], true);
    expect(cat.powered, {'b': 25});
    expect(radio.calls, hasLength(1));
  });
  test('expired telemetry is omitted instead of looking like fresh RF output', () {
    final cat = TestCat();
    cat.state = cat.state.copyWith(
      telemetry: RadioTelemetry(meters: {RadioMeter.powerOut: MeterReading(5, nowMillis() - 60000), RadioMeter.supplyVolts: MeterReading(13.8, nowMillis())}),
    );
    final meters = PanelRadioService(cat, TestRadio()).read()['meters'] as Map;
    expect(meters.containsKey('powerOut'), false);
    expect(meters['supplyVolts'], 13.8);
  });

  // The capability reads RADIOS. Naming another device's uuid must not answer
  // with that device's status, problem text or frequency under a blank id.
  test('a selection naming equipment that is not a radio reads as no radio at all', () {
    final cat = TestCat();
    cat.state = cat.state.copyWith(problem: 'relay 3 stuck');
    final read = PanelRadioService(cat, TestRadio()).read('switch');
    expect(read['id'], isNull);
    expect(read['status'], const EquipmentState().status.name);
    expect(read['frequencyHz'], isNull);
    expect(read.values, isNot(contains('relay 3 stuck')));
  });

  test('power reaches the logging radio through the app VFO, and a pinned radio directly', () async {
    final cat = TestCat(), radio = TestRadio(), bridge = PanelRadioService(cat, radio);
    expect((await bridge.set({'id': 'a', 'powerWatts': 40}))['accepted'], true);
    // Through the VFO: the power a panel sets is the power the next QSO logs.
    expect(radio.calls.single.power, 40);
    expect(cat.powered, isEmpty);
    expect((await bridge.set({'selection': 'b', 'id': 'b', 'powerWatts': 25}))['accepted'], true);
    expect(cat.powered, {'b': 25});
    expect(radio.calls, hasLength(1));
  });

  test('a radio that states its ceiling refuses power above it, and modes come from its driver', () async {
    final cat = TestCat()..modelConfig = const {'maxWatts': 10}, radio = TestRadio(), bridge = PanelRadioService(cat, radio);
    expect(bridge.read()['maxWatts'], 10);
    // CW-R reads back as CW, so a request for it would look refused.
    expect(bridge.read()['modes'], ['LSB', 'USB', 'CW', 'AM', 'FM', 'DATA-USB']);
    expect((await bridge.set({'id': 'a', 'powerWatts': 11}))['reason'], 'invalid');
    expect((await bridge.set({'id': 'a', 'powerWatts': -1}))['reason'], 'invalid');
    expect((await bridge.set({'id': 'a', 'mode': 'CW-R'}))['reason'], 'invalid');
    expect(radio.calls, isEmpty);
    expect((await bridge.set({'id': 'a', 'mode': 'DATA-USB'}))['accepted'], true);
    expect(PanelRadioService(TestCat(), radio).read()['maxWatts'], isNull);
  });

  test('the tuner is offered only where the radio reports one', () async {
    final cat = TestCat(), bridge = PanelRadioService(cat, TestRadio());
    expect(bridge.read()['tuner'], isNull);
    // A radio that never said it has a tuner is not sent a tuner command.
    expect((await bridge.set({'id': 'a', 'tunerInline': false}))['reason'], 'unsupported');
    cat.state = cat.state.copyWith(tuner: TunerStatus.inline);
    expect(bridge.read()['tuner'], 'inline');
    expect((await bridge.set({'id': 'a', 'tunerInline': 'yes'}))['reason'], 'invalid');
    expect((await bridge.set({'id': 'a', 'tunerInline': false}))['accepted'], true);
    expect(cat.tuners, {'a': false});
  });

  test('a tune is offered only where the radio starts one apart from its tuner switch, and goes alone', () async {
    final cat = TestCat(), bridge = PanelRadioService(cat, TestRadio());
    cat.state = cat.state.copyWith(tuner: TunerStatus.bypassed);
    // A Flex: in line already is the tune.
    expect(bridge.read()['canStartTune'], false);
    expect((await bridge.set({'id': 'a', 'startTune': true}))['reason'], 'unsupported');
    cat.startsTune = true;
    expect(bridge.read()['canStartTune'], true);
    expect((await bridge.set({'id': 'a', 'startTune': false}))['reason'], 'invalid');
    // A carrier keyed in the same call that moves the radio would tune for wherever the driver
    // happened to be when it went out.
    expect((await bridge.set({'id': 'a', 'startTune': true, 'frequencyHz': 14200000}))['reason'], 'invalid');
    expect((await bridge.set({'id': 'a', 'startTune': true, 'tunerInline': true}))['reason'], 'invalid');
    expect(cat.tunes, isEmpty);
    cat.state = cat.state.copyWith(telemetry: const RadioTelemetry(transmitting: true));
    expect((await bridge.set({'id': 'a', 'startTune': true}))['reason'], 'transmitting');
    cat.state = cat.state.copyWith(telemetry: const RadioTelemetry(transmitting: false));
    expect((await bridge.set({'id': 'a', 'startTune': true}))['accepted'], true);
    expect(cat.tunes, ['a']);
  });

  // A band scope marks where RIT listens and XIT transmits from this; a radio whose driver reads none
  // has no clarifiers to mark, not clarifiers at zero.
  test('the clarifiers are reported where the radio reads them, and only while it is live', () {
    final cat = TestCat(), bridge = PanelRadioService(cat, TestRadio());
    expect(bridge.read()['ritXit'], isNull);
    cat.state = cat.state.copyWith(ritXit: const RitXit(rit: true, ritHz: -120, xitHz: -120, shared: true));
    expect(bridge.read()['ritXit'], {'rit': true, 'xit': false, 'ritHz': -120, 'xitHz': -120, 'shared': true, 'canSwitchRit': true, 'canSwitchXit': true});
    cat.state = cat.state.copyWith(status: EquipmentStatus.disconnected);
    expect(bridge.read()['ritXit'], isNull);
  });

  // A panel's RIT and XIT controls go through here: a malformed call must never reach a radio as a
  // change, and a switch the radio's CAT cannot throw must be refused rather than look taken.
  test('the clarifiers are set only where the radio reads them, as the radio can take them', () async {
    final cat = TestCat(), radio = TestRadio(), bridge = PanelRadioService(cat, radio);
    Future<Object?> set(Map<String, dynamic> ritXit) async {
      final answer = await bridge.set({'id': 'a', 'ritXit': ritXit});
      return answer['accepted'] == true ? true : answer['reason'];
    }

    expect(await set({'rit': true}), 'unsupported');
    cat.state = cat.state.copyWith(ritXit: const RitXit(ritHz: 0, xitHz: 0, shared: true));
    expect(await set({}), 'invalid');
    expect(await set({'ritOn': true}), 'invalid');
    expect(await set({'rit': 1}), 'invalid');
    expect(await set({'ritHz': 12.5}), 'invalid');
    expect(await set({'ritHz': 10000}), 'invalid');
    // One offset: two different ones cannot both be had.
    expect(await set({'ritHz': 100, 'xitHz': -100}), 'invalid');
    expect(cat.state.ritXit, const RitXit(ritHz: 0, xitHz: 0, shared: true));

    // Either offset moves the radio's one.
    expect(await set({'rit': true, 'xitHz': -250}), true);
    expect(bridge.read()['ritXit'], containsPair('ritHz', -250));
    expect(bridge.read()['ritXit'], containsPair('xitHz', -250));
    expect(bridge.read()['ritXit'], containsPair('rit', true));

    cat.state = cat.state.copyWith(ritXit: const RitXit(ritHz: 30, xitHz: 400, xitSwitches: false));
    expect(bridge.read()['ritXit'], containsPair('canSwitchXit', false));
    expect(await set({'xit': true}), 'unsupported');
    // Two offsets: each one moves alone.
    expect(await set({'xitHz': -9999}), true);
    expect(cat.state.ritXit, const RitXit(ritHz: 30, xitHz: -9999, xitSwitches: false));

    // A view-only app switches nothing, so a panel offering the switch would only be refused.
    radio.viewOnly = () => true;
    expect(bridge.read()['ritXit'], allOf(containsPair('canSwitchRit', false), containsPair('canSwitchXit', false)));
  });

  // The dialog sets what the app does with the radio it follows: opened for another radio it would
  // change the logging radio's settings under that radio's name. And it puts itself in front of the
  // operator, so a call from a timer or a render must never open it.
  test("the radio's settings open only for the logging radio, and only from a click", () async {
    final cat = TestCat(), bridge = PanelRadioService(cat, TestRadio());
    var opened = 0;
    final calls = RadioHostCalls()
      ..radio = bridge
      ..allow(const [ExtensionInfo(key: 'panel', file: 'panel.js', source: ExtensionSource.dev, core: false, name: 'panel', requiresRadioWrite: true)]);
    Future<Object?> show(String id, {bool click = true}) async {
      final answer = (await calls.handle('showRadioSettings', {'extensionKey': 'panel', 'id': id, 'duringPanelEvent': click})) as Map;
      return answer['accepted'] == true ? true : answer['reason'];
    }

    expect(await show('a'), 'unsupported', reason: 'an app with no screen to open it on');
    bridge.openSettings = () => opened++;
    expect(await show('a'), isTrue);
    expect(opened, 1);
    await expectLater(show('a', click: false), throwsA(isA<ExtensionHostException>()));
    expect(
      await calls.handle('showRadioSettings', {'extensionKey': 'panel', 'id': 'b', 'selection': 'b', 'duringPanelEvent': true}),
      containsPair('reason', 'unsupported'),
    );
    expect(await show('b'), 'changed');
    // Disconnected is when its CAT settings are wanted most.
    cat.state = cat.state.copyWith(status: EquipmentStatus.disconnected);
    expect(await show('a'), isTrue);
    expect(opened, 2);
  });

  test('the passband is reported and set only where the radio reads one', () async {
    final cat = TestCat(), bridge = PanelRadioService(cat, TestRadio());
    expect(bridge.read()['passband'], isNull);
    expect(
      (await bridge.set({
        'id': 'a',
        'passband': {'lowHz': 100, 'highHz': 2800},
      }))['reason'],
      'unsupported',
    );
    cat.state = cat.state.copyWith(passband: const Passband(100, 2800));
    expect(bridge.read()['passband'], {'lowHz': 100, 'highHz': 2800});
    // Edges out of order, or a filter wider than any radio's, never reach it.
    expect(
      (await bridge.set({
        'id': 'a',
        'passband': {'lowHz': 2800, 'highHz': 100},
      }))['reason'],
      'invalid',
    );
    expect(
      (await bridge.set({
        'id': 'a',
        'passband': {'lowHz': 0, 'highHz': 50000},
      }))['reason'],
      'invalid',
    );
    expect(
      (await bridge.set({
        'id': 'a',
        'passband': {'lowHz': 200, 'highHz': 2900},
      }))['accepted'],
      true,
    );
    expect(cat.passbands, {'a': const Passband(200, 2900)});
    // Drivers read edges against the mode the radio reports: one set in the same call would land
    // as the old mode's filter.
    expect(
      (await bridge.set({
        'id': 'a',
        'mode': 'LSB',
        'passband': {'lowHz': -2800, 'highHz': -100},
      }))['reason'],
      'invalid',
    );
    expect(
      (await bridge.set({
        'id': 'a',
        'mode': 'USB',
        'passband': {'lowHz': 100, 'highHz': 2700},
      }))['accepted'],
      true,
    );
  });

  test('an antenna is set only to a port the radio offers in that direction', () async {
    final cat = TestCat(), bridge = PanelRadioService(cat, TestRadio());
    expect(
      (await bridge.set({
        'id': 'a',
        'antenna': {'rx': 'ANT2'},
      }))['reason'],
      'unsupported',
    );
    cat.state = cat.state.copyWith(
      antennas: const RadioAntennas(rxPorts: ['ANT1', 'ANT2', 'RX_A'], txPorts: ['ANT1', 'ANT2'], rx: 'ANT1', tx: 'ANT1', separate: true),
    );
    expect((bridge.read()['antennas'] as Map)['rxPorts'], ['ANT1', 'ANT2', 'RX_A']);
    // A receive-only port cannot transmit.
    expect(
      (await bridge.set({
        'id': 'a',
        'antenna': {'tx': 'RX_A'},
      }))['reason'],
      'invalid',
    );
    expect(
      (await bridge.set({
        'id': 'a',
        'antenna': {'rx': 'RX_A'},
      }))['accepted'],
      true,
    );
    expect(cat.antennas, {'a': ('RX_A', null)});
    // A radio listing only the transmit port and its receive input for receive (Icom, TS-590)
    // takes both moved to a new port at once — its driver has the branch for it.
    cat.state = cat.state.copyWith(
      antennas: const RadioAntennas(rxPorts: ['ANT1', 'RX_A'], txPorts: ['ANT1', 'ANT2'], rx: 'RX_A', tx: 'ANT1', separate: true),
    );
    expect(
      (await bridge.set({
        'id': 'a',
        'antenna': {'rx': 'ANT2', 'tx': 'ANT2'},
      }))['accepted'],
      true,
    );
    // One port for both: two different ones cannot both be had, and a driver would drop one.
    cat.state = cat.state.copyWith(
      antennas: const RadioAntennas(rxPorts: ['ANT1', 'ANT2'], txPorts: ['ANT1', 'ANT2'], rx: 'ANT1', tx: 'ANT1', separate: false),
    );
    expect(
      (await bridge.set({
        'id': 'a',
        'antenna': {'rx': 'ANT1', 'tx': 'ANT2'},
      }))['reason'],
      'invalid',
    );
  });

  test('the last transmission is reported as the radio service measured it', () {
    final cat = TestCat(), bridge = PanelRadioService(cat, TestRadio());
    expect(bridge.read()['lastTransmission'], isNull);
    cat.lastTransmission = (swrAverage: 1.6, endedAtMillis: 1234);
    expect(bridge.read()['lastTransmission'], {'swrAverage': 1.6, 'endedAtMillis': 1234});
  });

  group('keying', () {
    late TestCat cat;
    var ptt = true;
    setUp(() {
      ptt = true;
      cat = TestCat();
    });
    PanelRadioService bridge() => PanelRadioService(cat, TestRadio(), pttEnabled: () => ptt);

    test('is reported for the logging radio only', () {
      final keying = bridge().read()['keying'] as Map;
      expect((keying['canKeyCw'], keying['keyerSpeedWpm']), (true, 22));
      expect(keying['keyerSpeedRange'], {'min': 5, 'max': 50});
      expect(keying['voiceMemories'], [
        {'number': 1, 'label': 'Message 1'},
        {'number': 2, 'label': 'Message 2'},
      ]);
      expect(bridge().read('b')['keying'], isNull);
    });

    test('keys the logging radio, and never one a panel is pinned to', () {
      expect(bridge().sendCw({'id': 'a', 'text': 'CQ TEST'})['accepted'], true);
      expect(bridge().playVoice({'id': 'a', 'memory': 2})['accepted'], true);
      expect(bridge().setPtt({'id': 'a', 'on': true})['accepted'], true);
      // Asking for the state it is already in toggles nothing.
      expect(bridge().setPtt({'id': 'a', 'on': true})['accepted'], true);
      // A panel cannot arm the repeat chain: nobody started it where it is stopped.
      expect(cat.keyed, ['cw:CQ TEST', 'voice:2:once', 'ptt:a:true']);
      for (final call in [
        () => bridge().sendCw({'selection': 'b', 'id': 'b', 'text': 'CQ'}),
        () => bridge().playVoice({'selection': 'b', 'id': 'b', 'memory': 1}),
        () => bridge().setPtt({'selection': 'b', 'id': 'b', 'on': true}),
      ]) {
        expect(call()['reason'], 'unsupported');
      }
      expect(cat.keyed, hasLength(3));
    });

    // The trap: a panel's keying read and sent for radio1 alone — or, under
    // SO2R, sent on whichever radio happens to be keying, so a panel pinned
    // to Radio B calls CQ on radio A.
    test("under SO2R, a panel pinned to Radio B reads and keys Radio B's", () {
      cat.radioB = 'b';
      expect(bridge().read('b')['keying'], isNotNull);
      expect(cat.askedOf.last, 'B', reason: "Radio B's speed and memories, not the logging radio's");
      expect(bridge().sendCw({'selection': 'b', 'id': 'b', 'text': 'CQ B'})['accepted'], true);
      expect(bridge().playVoice({'selection': 'b', 'id': 'b', 'memory': 1})['accepted'], true);
      expect(bridge().sendCw({'id': 'a', 'text': 'CQ A'})['accepted'], true);
      expect(cat.keyedFor, ['B', 'B', 'A'], reason: 'each send goes to the radio the panel names');
      expect(cat.keyed, ['cw:CQ B', 'voice:1:once', 'cw:CQ A']);
    });

    test('unkeying releases the key and can never key a radio, whatever the identity says', () {
      // Held on another radio, with the logging radio moved off it: a toggle would drop that
      // key and put the logging radio on the air instead.
      cat.pttOn = 'b';
      cat.pttHeld.value = true;
      expect((bridge().read()['keying'] as Map)['ptt'], false, reason: 'the key is not on the logging radio');
      expect(bridge().setPtt({'id': 'a', 'on': false})['accepted'], true);
      expect(cat.keyed, ['release']);
      expect(cat.pttOn, isNull);
      // A panel holding a stale identity, or one pinned elsewhere, still gets its key released.
      expect(bridge().setPtt({'selection': 'b', 'id': 'gone', 'on': false})['accepted'], true);
      expect(cat.keyed, ['release', 'release']);
    });

    test('PTT waits for the operator\'s own opt-in, as the app\'s PTT key does', () {
      // Off by default because it puts the transmitter on the air: a panel must not be the way
      // around that.
      ptt = false;
      expect((bridge().read()['keying'] as Map)['canPtt'], false);
      expect(bridge().setPtt({'id': 'a', 'on': true})['reason'], 'unsupported');
      expect(cat.keyed, isEmpty);
      // Releasing is never what the opt-in guards.
      expect(bridge().setPtt({'id': 'a', 'on': false})['accepted'], true);
    });

    // Answered as refused, the extension is told no and the key goes down
    // anyway once the other radio is quiet; asked again, a toggle would
    // take the waiting key back.
    test("a key waiting for SO2R's other radio is accepted, and asked for again stays waiting", () {
      cat.pttWaits = true;
      expect(bridge().setPtt({'id': 'a', 'on': true})['accepted'], true);
      expect(bridge().setPtt({'id': 'a', 'on': true})['accepted'], true);
      expect(cat.pttWaitsOn, 'a');
      expect(cat.keyed, ['ptt:a:waiting']);
    });

    test('a radio that does not take the key is reported, not answered as keyed', () {
      cat.pttRefused = true;
      expect(bridge().setPtt({'id': 'a', 'on': true})['reason'], 'disconnected');
    });

    test('a stop is never refused, not even for an identity that has gone stale', () {
      // A panel keys, the operator moves the logging radio, the panel's stop names the old one.
      expect(bridge().stopTransmit({'id': 'gone'})['accepted'], true);
      expect(bridge().stopTransmit({})['accepted'], true);
      expect(cat.keyed, ['stop', 'stop']);
    });

    test('a keyer that refuses the speed leaves the rest of the call unsent', () async {
      cat.speedRefused = true;
      final radio = TestRadio(), bridge = PanelRadioService(cat, radio, pttEnabled: () => ptt);
      expect((await bridge.set({'id': 'a', 'frequencyHz': 7030000, 'keyerSpeedWpm': 25}))['reason'], 'unsupported');
      expect(radio.calls, isEmpty, reason: 'a refused call must not have moved the radio');
    });

    test('malformed requests and missing hardware are refused before the radio hears them', () async {
      expect(bridge().sendCw({'id': 'a', 'text': '  '})['reason'], 'invalid');
      expect(bridge().playVoice({'id': 'a', 'memory': 3})['reason'], 'invalid');
      expect(bridge().setPtt({'id': 'a', 'on': 'yes'})['reason'], 'invalid');
      cat
        ..playsVoice = false
        ..hasPtt = false
        ..keysCw = false;
      expect(bridge().playVoice({'id': 'a', 'memory': 1})['reason'], 'unsupported');
      expect(bridge().setPtt({'id': 'a', 'on': true})['reason'], 'unsupported');
      expect((await bridge().set({'id': 'a', 'keyerSpeedWpm': 25}))['reason'], 'unsupported');
      expect(cat.keyed, isEmpty);
    });

    test('keyer speed is a setting of the logging radio\'s key', () async {
      expect((await bridge().set({'id': 'a', 'keyerSpeedWpm': 24.6}))['accepted'], true);
      expect(cat.keyed, ['wpm:25']);
      expect((await bridge().set({'selection': 'b', 'id': 'b', 'keyerSpeedWpm': 25}))['reason'], 'unsupported');
    });
  });

  group('a raw command', () {
    test('goes to the radio the panel names, as text or as bytes, with or without a reply', () async {
      final cat = TestCat(), bridge = PanelRadioService(cat, TestRadio());
      cat.rawReply = const [0x46, 0x41, 0x3B, 0xFD];
      final sent = await bridge.sendRaw({'id': 'b', 'selection': 'b', 'text': 'FA;', 'replyMs': 500, 'until': ';'});
      expect(sent['accepted'], true);
      expect(sent['reply'], {
        'text': 'FA;\uFFFD',
        'bytes': [0x46, 0x41, 0x3B, 0xFD],
      }, reason: 'bytes that are not UTF-8 stay whole in `bytes`');
      expect(cat.raw.single.uuid, 'b');
      expect(cat.raw.single.reply, const Duration(milliseconds: 500));
      expect(cat.raw.single.until, [0x3B]);
      final bytes = await bridge.sendRaw({
        'id': 'a',
        'bytes': [0xFE, 0xFE, 0x94, 0xE0, 0x1C, 0x00, 0x01, 0xFD],
      });
      expect(bytes.containsKey('reply'), false, reason: 'no window, no reply');
      expect(cat.raw.last.bytes, [0xFE, 0xFE, 0x94, 0xE0, 0x1C, 0x00, 0x01, 0xFD]);
      expect(cat.raw.last.reply, Duration.zero);
    });

    test('is not refused while transmitting, unlike setRadio — keying the radio is what some are for', () async {
      final cat = TestCat(), bridge = PanelRadioService(cat, TestRadio());
      cat.state = cat.state.copyWith(telemetry: const RadioTelemetry(transmitting: true));
      expect((await bridge.sendRaw({'id': 'a', 'text': 'RX;'}))['accepted'], true);
    });

    test('a stale identity, a radio not connected and a malformed command never reach it', () async {
      final cat = TestCat(), bridge = PanelRadioService(cat, TestRadio());
      Future<Object?> reason(Map<String, dynamic> args) async => (await bridge.sendRaw({'id': 'a', ...args}))['reason'];
      expect((await bridge.sendRaw({'id': 'b', 'text': 'TX1;'}))['reason'], 'changed');
      // A switch is not a radio: a selection naming one reads as no radio.
      expect((await bridge.sendRaw({'id': 'switch', 'selection': 'switch', 'text': 'X'}))['reason'], 'changed');
      expect(await reason({}), 'invalid', reason: 'neither text nor bytes');
      expect(
        await reason({
          'text': 'FA;',
          'bytes': [1],
        }),
        'invalid',
        reason: 'both',
      );
      expect(await reason({'text': ''}), 'invalid');
      expect(await reason({'bytes': <int>[]}), 'invalid');
      expect(
        await reason({
          'bytes': [256],
        }),
        'invalid',
      );
      expect(
        await reason({
          'bytes': [1.5],
        }),
        'invalid',
      );
      expect(await reason({'text': 'x' * (PanelRadioService.rawMaxBytes + 1)}), 'invalid');
      expect(await reason({'text': 'FA;', 'replyMs': PanelRadioService.rawReplyMaxMs + 1}), 'invalid');
      expect(await reason({'text': 'FA;', 'replyMs': -1}), 'invalid');
      expect(await reason({'text': 'FA;', 'until': ';'}), 'invalid', reason: 'a terminator with no window to wait in');
      expect(await reason({'text': 'FA;', 'replyMs': 100, 'until': ''}), 'invalid');
      expect(cat.raw, isEmpty);
    });

    test('what the CAT link refuses is answered as it says', () async {
      // `unsupported` is a driver that would mistake a raw answer for its own;
      // `invalid`, bytes its protocol cannot send — neither is `disconnected`.
      final cat = TestCat(), bridge = PanelRadioService(cat, TestRadio());
      for (final reason in ['disconnected', 'unsupported', 'invalid']) {
        cat.rawRefused = reason;
        final result = await bridge.sendRaw({'id': 'a', 'text': 'FA;'});
        expect(result['accepted'], false);
        expect(result['reason'], reason);
      }
    });

    test('one radio\'s backlog neither holds up another\'s nor grows without end', () async {
      // One chain for every radio would let an extension calling in a loop
      // hold back every other extension's command, to any radio, for good.
      final cat = TestCat(), bridge = PanelRadioService(cat, TestRadio());
      cat.rawHeld = Completer();
      final waiting = [
        for (var i = 0; i < PanelRadioService.rawMaxWaiting; i++) bridge.sendRaw({'id': 'a', 'text': 'FA;', 'replyMs': 500}),
      ];
      expect((await bridge.sendRaw({'id': 'a', 'text': 'FA;'}))['reason'], 'busy');
      final other = bridge.sendRaw({'id': 'b', 'selection': 'b', 'text': 'FA;'});
      await pumpEventQueue();
      expect(cat.raw.map((r) => r.uuid), ['a', 'b'], reason: 'b goes out beside a\'s first, not after all eight');
      cat.rawHeld!.complete();
      await Future.wait([...waiting, other]);
      expect((await bridge.sendRaw({'id': 'a', 'text': 'FA;'}))['accepted'], true, reason: 'the backlog drained, the radio takes calls again');
    });

    test('one at a time, so one call\'s window never holds the next one\'s answer', () async {
      final cat = TestCat(), bridge = PanelRadioService(cat, TestRadio());
      cat.rawHeld = Completer();
      final first = bridge.sendRaw({'id': 'a', 'text': 'FA;', 'replyMs': 500});
      final second = bridge.sendRaw({'id': 'a', 'text': 'MD;', 'replyMs': 500});
      await pumpEventQueue();
      expect(cat.raw.map((r) => utf8.decode(r.bytes)), ['FA;']);
      cat.rawHeld!.complete();
      await Future.wait([first, second]);
      expect(cat.raw.map((r) => utf8.decode(r.bytes)), ['FA;', 'MD;']);
    });
  });

  group('the scope', () {
    late TestCat cat;
    late TestScope scope;
    setUp(() {
      scope = TestScope();
      cat = TestCat()
        ..session = scope
        ..state = const EquipmentState(
          status: EquipmentStatus.connected,
          vfo: VfoReading(freqKHz: 14074, mode: 'USB'),
          spectrum: SpectrumSettings(spanHz: 25000, refLevelDb: -4.5, speed: SpectrumSpeed.slow),
        );
    });
    PanelRadioService bridge() => PanelRadioService(cat, TestRadio());

    test('is reported, with what it accepts, with no experiment on', () {
      final spectrum = bridge().read()['spectrum'] as Map;
      expect((spectrum['spanHz'], spectrum['refLevelDb'], spectrum['speed']), (25000, -4.5, 'slow'));
      expect(spectrum['spansHz'], [25000, 50000]);
      expect(spectrum['autoSpan'], isFalse, reason: "the radio's own span, for a panel to set");
    });

    // Answered with the radio's own scope, a pane that draws nothing for a scope it cannot draw
    // would show that scope's levels, and its controls would set a scope nobody sees.
    test('named through a scope the app cannot draw, is neither read nor set', () {
      expect(bridge().readFor('a', scope: 'sdr-1')['spectrum'], isNull);
      // A form's `none` choice: the radio's own, not a scope named nothing.
      expect(bridge().readFor('a', scope: '')['spectrum'], isNotNull);
      expect(bridge().setSpectrum({'id': 'a', 'scope': 'sdr-1', 'spanHz': 50000})['reason'], 'disconnected');
      expect(scope.requests, isEmpty);
    });

    test('a change reaches the radio as asked; a malformed one does not', () {
      expect(bridge().setSpectrum({'id': 'a', 'spanHz': 50000, 'speed': 'fast'})['accepted'], isTrue);
      expect((scope.requests.single.spanHz, scope.requests.single.speed), (50000, SpectrumSpeed.fast));
      expect(bridge().setSpectrum({'id': 'a', 'speed': 'warp'})['reason'], 'invalid');
      // A mode the radio has no such thing as would be dropped by its driver
      // and answered as accepted.
      expect(bridge().setSpectrum({'id': 'a', 'mode': 'fixed'})['reason'], 'invalid');
      expect(bridge().setSpectrum({'id': 'a', 'speed': 'mid'})['reason'], 'invalid');
      expect(bridge().setSpectrum({'id': 'a'})['reason'], 'invalid');
      expect(bridge().setSpectrum({'id': 'b', 'spanHz': 50000})['reason'], 'changed');
      expect(scope.requests, hasLength(1));
    });

    test("a scope whose settings are the operator's alone takes no span or REF", () {
      // A driver offering none has nothing to snap them to, and would take them as sent.
      scope.capabilities = const SpectrumCapabilities(spansHz: [], refMinDb: 0, refMaxDb: 0, refStepDb: .5, modes: {});
      expect(bridge().setSpectrum({'id': 'a', 'spanHz': 50000})['reason'], 'invalid');
      expect(bridge().setSpectrum({'id': 'a', 'refLevelDb': 5})['reason'], 'invalid');
      expect(scope.requests, isEmpty);
    });

    test('a scope no display is running says so, rather than accepting a change it never sent', () {
      scope.running = false;
      final answer = bridge().setSpectrum({'id': 'a', 'spanHz': 50000});
      expect((answer['accepted'], answer['reason']), (false, 'stopped'));
    });

    test('a scope that cannot run refuses a change rather than queueing it', () {
      scope.unavailable = 'Requires CAT at 115200 bps';
      expect(bridge().setSpectrum({'id': 'a', 'spanHz': 50000})['reason'], 'disconnected');
      expect(scope.requests, isEmpty);
    });
  });
}
