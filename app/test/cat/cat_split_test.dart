// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Split between the app's VFO and a radio (docs/design/station-model.md
// § 5.2). A split the radio is in has to reach what the app logs, and one the
// operator types has to reach the radio — and a radio that never says
// whether it is split must never have one turned off for it. A position's
// second receiver follows what it was set to follow (§ 5.3).

import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat/operating_style.dart';
import 'package:ham2k_logger/services/cat/station_positions.dart';
import 'package:ham2k_logger/services/cat/transport.dart';
import 'package:ham2k_logger/services/cat/vfo_keys.dart';
import 'package:ham2k_logger/services/radio_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_secure_storage.dart';

class _Connection implements EquipmentConnection {
  final _data = StreamController<Uint8List>();
  final _closed = Completer<void>();

  @override
  Stream<Uint8List> get data => _data.stream;
  @override
  Future<void> get closed => _closed.future;
  @override
  void send(List<int> bytes) {}
  @override
  Future<void> close() async {
    if (!_closed.isCompleted) _closed.complete();
    unawaited(_data.close());
  }
}

class _Transport extends EquipmentTransport {
  @override
  String get key => 'fake';
  @override
  Future<EquipmentConnection> connect(Map<String, dynamic> target, {required CatCancelToken cancel}) async => _Connection();
}

/// A radio, recording what it is told.
class _Session implements TransceiverSession {
  final EquipmentSink sink;
  final commands = <String>[];
  _Session(this.sink);

  void reports(VfoReading reading) => sink.report(reading);

  @override
  void setFrequency(double freqKHz) => commands.add('freq:$freqKHz');
  @override
  void setMode(String mode) => commands.add('mode:$mode');
  @override
  void setPower(num watts) {}
  @override
  void handleData(Uint8List chunk) {}
  @override
  void startUpdates() {}
  @override
  void stopUpdates() {}
  @override
  void teardown() {}
  @override
  Duration? get expectedUpdateInterval => null;
}

/// A radio whose backend may refuse split.
class _RefusingSession extends _SplitSession implements SplitRefusingSession {
  _RefusingSession(super.sink);

  @override
  bool splitRefused = false;
}

/// A radio with split.
class _SplitSession extends _Session implements SplitSession {
  _SplitSession(super.sink);

  @override
  void setSplit(double? txFreqKHz) => commands.add('split:$txFreqKHz');
  @override
  void setSplitMode(String mode) => commands.add('splitMode:$mode');
}

class _Driver extends EquipmentDriver {
  final sessions = <_Session>[];
  bool splits = true, refuses = false;
  @override
  String get key => 'fake-driver';
  @override
  String get name => 'Fake Radio';
  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) {
    final session = refuses
        ? _RefusingSession(sink)
        : splits
        ? _SplitSession(sink)
        : _Session(sink);
    sessions.add(session);
    return session;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late RadioService radio;
  late _Driver driver;
  late SettingsService settings;
  late CatService cat;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    radio = RadioService(prefs, writeDelay: Duration.zero);
    driver = _Driver();
    final transport = _Transport();
    settings = SettingsService(prefs, secureStorage: FakeSecureStorage());
    cat = CatService(
      settings,
      radio: radio,
      registry: EquipmentRegistry(
        models: [
          EquipmentModel(
            key: 'fake',
            category: kCategoryTransceiver,
            name: () => 'Fake Radio',
            variants: [EquipmentVariant(key: 'fake-type', driver: driver, transport: transport)],
          ),
        ],
        transports: {'fake': transport},
      ),
    );
  });

  tearDown(() {
    cat.dispose();
    radio.dispose();
  });

  Future<_Session> connected() async {
    final node = await cat.addNode(typeKey: 'fake-type', config: {'host': 'radio.local'});
    await cat.connect(node.uuid);
    return driver.sessions.single;
  }

  test("the radio's split is the VFO's, and what a contact logs as its own frequency", () async {
    final session = await connected();
    session.reports(const VfoReading(freqKHz: 14195, mode: 'USB', split: true, txFreqKHz: 14205));
    expect(radio.vfoA.freq, 14195, reason: 'the dial stays where the operator listens');
    expect(radio.vfoA.txFreq, 14205);
    expect(radio.vfoA.loggedFreq, 14205);
    session.reports(const VfoReading(split: false));
    expect(radio.vfoA.txFreq, isNull);
  });

  // A radio without split transmits where it listens: the VFO's split — a spot's UP 5, say — would
  // log a frequency the radio never went to.
  test("a radio without split ends the VFO's split at its next report", () async {
    driver.splits = false;
    final session = await connected();
    session.reports(const VfoReading(freqKHz: 14195, mode: 'USB'));
    radio.setVfo('vfoA', txFreq: 14200);
    session.reports(const VfoReading(freqKHz: 14196));
    expect((radio.vfoA.freq, radio.vfoA.txFreq), (14196, null));
  });

  // rigctld's backend, flrig's or a Yaesu's refusing split never says the radio is off it: taken
  // as split still, the app would log the transmit frequency the radio never went to.
  test('a radio that refused split is one without it', () async {
    driver.refuses = true;
    final session = await connected() as _RefusingSession;
    final uuid = cat.nodes.single.uuid;
    session.reports(const VfoReading(freqKHz: 14195, mode: 'USB'));
    expect(cat.canSplit(uuid), isTrue);
    session.splitRefused = true;
    expect(cat.canSplit(uuid), isFalse, reason: 'Radio Controls no longer offer it');
    radio.setVfo('vfoA', txFreq: 14200);
    session.reports(const VfoReading(freqKHz: 14196));
    expect((radio.vfoA.freq, radio.vfoA.txFreq), (14196, null));
  });

  // A poll asked before the split went out answers simplex: taken at its word, it would undo the
  // split the operator just made, collapsing A and B and flipping the operating style.
  test('a split just made outranks a report from before it, as a tune does', () async {
    final session = await connected();
    session.reports(const VfoReading(freqKHz: 14195, mode: 'USB', split: false));
    radio.setVfo('vfoA', txFreq: 14200);
    session.reports(const VfoReading(split: false));
    expect(radio.vfoA.txFreq, 14200);
    session.reports(const VfoReading(split: true, txFreqKHz: 14200));
    session.reports(const VfoReading(split: false));
    expect(radio.vfoA.txFreq, isNull, reason: 'confirmed, the split is the radio\'s to end');
  });

  // An Icom refusing 0x25 says split without saying where: a transmit frequency kept from a split
  // that ended long ago, maybe on another band, would be shown and logged as this one's.
  test('a split the radio reports without where is never given an old one', () async {
    final session = await connected();
    session.reports(const VfoReading(freqKHz: 14195, mode: 'USB', split: true, txFreqKHz: 14205));
    session.reports(const VfoReading(split: false));
    session.reports(const VfoReading(freqKHz: 7030, mode: 'CW'));
    session.reports(const VfoReading(split: true));
    expect(radio.vfoA.txFreq, isNull);
    expect(cat.stateFor(cat.nodes.single.uuid).vfo.txFreqKHz, isNull);
  });

  test('a reading that says nothing of split leaves it standing', () async {
    final session = await connected();
    session.reports(const VfoReading(freqKHz: 14195, mode: 'USB', split: true, txFreqKHz: 14205));
    session.reports(const VfoReading(freqKHz: 14196));
    expect(radio.vfoA.txFreq, 14205);
  });

  test('a split typed in the app goes to the radio, after the receive side, and is not sent again', () async {
    final session = await connected();
    session.reports(const VfoReading(freqKHz: 14195, mode: 'USB', split: false));
    session.commands.clear();
    radio.setVfo('vfoA', txFreq: 14200);
    expect(session.commands, ['split:14200.0', 'splitMode:USB']);
    session.reports(const VfoReading(split: true, txFreqKHz: 14200));
    session.commands.clear();
    radio.setVfo('vfoA', freq: 14196, txFreq: 14200);
    expect(session.commands, ['freq:14196.0'], reason: 'the dial moved, the split did not');
    radio.setVfo('vfoA', clearTxFreq: true);
    expect(session.commands.last, 'split:null');
  });

  // One mode for both sides: a radio whose split VFO keeps a mode of its own would otherwise
  // transmit SSB under a CW contact.
  test('the mode goes to where it transmits too, on going split and as it changes', () async {
    final session = await connected();
    session.reports(const VfoReading(freqKHz: 14195, mode: 'USB', split: false));
    session.commands.clear();
    radio.setVfo('vfoA', txFreq: 14200);
    expect(session.commands, ['split:14200.0', 'splitMode:USB']);
    session.reports(const VfoReading(split: true, txFreqKHz: 14200));
    session.commands.clear();
    radio.setVfo('vfoA', mode: 'CW');
    expect(session.commands, ['mode:CW', 'splitMode:CW']);
  });

  // A radio whose driver has not yet read its split may be split at the knob: the app's simplex
  // VFO is no reason to undo that at the first tune.
  test('a radio that has not said whether it is split is never told to stop', () async {
    final session = await connected();
    session.reports(const VfoReading(freqKHz: 14195, mode: 'USB'));
    session.commands.clear();
    radio.setVfo('vfoA', freq: 14196);
    expect(session.commands, ['freq:14196.0']);
  });

  group('a second receiver', () {
    Future<(_Session, _Session)> twoRadios() async {
      final main = await cat.addNode(typeKey: 'fake-type', config: {'host': 'main.local'});
      final second = await cat.addNode(typeKey: 'fake-type', config: {'host': 'second.local'});
      await cat.setRadio1(LocalRadio(main.uuid));
      await cat.connect(main.uuid);
      await cat.connect(second.uuid);
      await cat.setDesignated(kSlotSecondReceiver, second.uuid);
      await settings.setExperimentEnabled('rx2', true);
      final sessions = driver.sessions;
      return (sessions[0], sessions[1]);
    }

    test('following the receive frequency, it is retuned as the dial moves, the radio knob included', () async {
      final (main, second) = await twoRadios();
      await cat.setDesignated(kSlotSecondReceiverFollows, kFollowsRx);
      main.reports(const VfoReading(freqKHz: 14195, mode: 'USB'));
      expect(second.commands, containsAllInOrder(['freq:14195.0']));
      radio.setVfo('vfoA', freq: 14196);
      expect(second.commands.last, 'freq:14196.0');
    });

    // Hearing both sides of a split: the pileup where we transmit, the DX where we listen.
    test('following the transmit frequency, it sits where a split transmits', () async {
      final (main, second) = await twoRadios();
      await cat.setDesignated(kSlotSecondReceiverFollows, kFollowsTx);
      main.reports(const VfoReading(freqKHz: 14195, mode: 'USB', split: true, txFreqKHz: 14205));
      expect(second.commands.last, 'freq:14205.0');
    });

    // Behind EXP RX2: a pick stored while it was on retunes nothing once it is off.
    test('with the experiment off, a stored second receiver is left alone', () async {
      final (main, second) = await twoRadios();
      await cat.setDesignated(kSlotSecondReceiverFollows, kFollowsRx);
      await settings.setExperimentEnabled('rx2', false);
      second.commands.clear();
      main.reports(const VfoReading(freqKHz: 14195, mode: 'USB'));
      expect(second.commands, isEmpty);
    });

    test('following nothing, it is left where the operator put it', () async {
      final (main, second) = await twoRadios();
      await cat.setDesignated(kSlotSecondReceiverFollows, kFollowsNone);
      second.commands.clear();
      main.reports(const VfoReading(freqKHz: 14195, mode: 'USB'));
      expect(second.commands, isEmpty);
    });
  });

  // M is where we transmit: a spot, a command or a typed frequency moves it while split, and the
  // dial (S, where we listen) stays on the station being worked.
  test('a frequency asked for while split moves where it transmits; on another band, the split ends', () {
    radio.setVfo('vfoA', freq: 14195, txFreq: 14200);
    radio.setVfo('vfoA', freq: 14210);
    expect((radio.vfoA.freq, radio.vfoA.txFreq), (14195, 14210));
    radio.setVfo('vfoA', freq: 14196, txFreq: 14210);
    expect((radio.vfoA.freq, radio.vfoA.txFreq), (14196, 14210), reason: 'stated with the split, the dial moves');
    radio.setVfo('vfoA', freq: 7015);
    expect((radio.vfoA.freq, radio.vfoA.txFreq), (7015, null));
  });

  test("the radio's own dial, reported, is never taken for where to transmit", () async {
    final session = await connected();
    session.reports(const VfoReading(freqKHz: 14195, mode: 'USB', split: true, txFreqKHz: 14200));
    session.reports(const VfoReading(freqKHz: 14197));
    expect((radio.vfoA.freq, radio.vfoA.txFreq), (14197, 14200));
  });

  group('the Split operating style', () {
    // Working split is a fact about the contact, not a guess at the operator: a split contact
    // records it whether or not Run and S&P are tracked.
    test('is the style while the VFO is split, recorded untracked, and goes when the split does', () {
      var changes = 0;
      cat.styleChanges.addListener(() => changes++);
      expect(cat.trackedStyleOf('A'), isNull, reason: 'Run and S&P untracked until a keyer is used');
      radio.setVfo('vfoA', freq: 14195, txFreq: 14200);
      expect((cat.styleOf('A'), cat.trackedStyleOf('A')), (OperatingStyle.split, OperatingStyle.split));
      expect(changes, 1);
      radio.setVfo('vfoA', clearTxFreq: true);
      expect((cat.styleOf('A'), cat.trackedStyleOf('A')), (OperatingStyle.normal, null));
      expect(changes, 2);
    });

    test('is never picked', () {
      expect(OperatingStyle.values.map((s) => s.value), contains('split'));
      radio.setVfo('vfoA', freq: 14195);
      cat.setStyle('A', OperatingStyle.split);
      expect(cat.styleOf('A'), isNot(OperatingStyle.split));
    });
  });

  // A step key or a knob steps from where the step will land: stepped from the dial while split,
  // each press would put the transmitter one step from the station being called, on top of it.
  test('a step while split steps the transmit side, or the dial when running split', () {
    radio.setVfo('vfoA', freq: 14195, mode: 'USB', txFreq: 14200);
    stepVfoByKey(radio, 'vfoA', up: true, coarse: false);
    stepVfoByKey(radio, 'vfoA', up: true, coarse: false);
    expect((radio.vfoA.freq, radio.vfoA.txFreq), (14195, 14200.2));
    radio.splitRunning = () => true;
    stepVfoByKey(radio, 'vfoA', up: true, coarse: false);
    expect((radio.vfoA.freq, radio.vfoA.txFreq), (14195.1, 14200.2));
  });

  test('moving the dial to another band drops a split left on the band behind', () {
    radio.setVfo('vfoA', freq: 14195, txFreq: 14205);
    radio.setVfo('vfoA', freq: 7015);
    expect(radio.vfoA.txFreq, isNull);
    radio.setVfo('vfoA', freq: 7005, txFreq: 7010);
    radio.setVfo('vfoA', freq: 7006, origin: VfoOrigin.radio);
    expect(radio.vfoA.txFreq, 7010, reason: 'the dial turned within the band leaves the split, as a radio keeps its other VFO');
  });
}
