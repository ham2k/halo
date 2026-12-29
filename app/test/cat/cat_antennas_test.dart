// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The station's wiring at work (docs/design/station-model.md § 7): an antenna picked is one the
// switches and the radio's jacks are set to, and one the operator chose by hand on the switch is
// the one a contact credits.

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/cat/antenna_route_watch.dart';
import 'package:ham2k_logger/services/cat/amplifier_output.dart';
import 'package:ham2k_logger/services/cat/cat_amplifier.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat/station_positions.dart' show kSlotReceiveAntenna;
import 'package:ham2k_logger/services/cat/transport.dart';
import 'package:ham2k_logger/services/peer/peer_station_radios.dart';
import 'package:ham2k_logger/services/radio_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/status_bar_service.dart';
import 'package:ham2k_logger/views/antenna_picker.dart';
import 'package:ham2k_logger/views/operation/panel_scene/cat_rotator_source.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_clock.dart';
import '../support/fake_secure_storage.dart';
import '../support/halo_harness.dart';

class _FakeConnection implements EquipmentConnection {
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

class _FakeTransport extends EquipmentTransport {
  @override
  String get key => 'fake';
  @override
  Future<EquipmentConnection> connect(Map<String, dynamic> target, {required CatCancelToken cancel}) async => _FakeConnection();
  @override
  Set<String> get secretFields => const {'password'};
}

mixin _Quiet implements EquipmentSession {
  @override
  void handleData(Uint8List chunk) {}
  @override
  void stopUpdates() {}
  @override
  Duration? get expectedUpdateInterval => null;
  @override
  void teardown() {}
}

/// A radio with two jacks for both directions, which says where it is and moves when asked; with
/// [separate], a Flex's kind, it picks its receive antenna on its own, among those and a
/// receive-only RX_A.
class _RadioSession with _Quiet implements TransceiverSession, PttSession, RadioAntennaSession {
  final EquipmentSink sink;
  final bool separate;
  _RadioSession(this.sink, {this.separate = false});

  String on = 'ANT2';
  String? rxOn;
  final asked = <String>[], askedRx = <String>[];

  void report() => (sink as RadioAntennaSink).reportAntennas(
    separate
        ? RadioAntennas(rxPorts: const ['ANT1', 'ANT2', 'RX_A'], txPorts: const ['ANT1', 'ANT2'], rx: rxOn ?? on, tx: on, separate: true)
        : RadioAntennas(rxPorts: const ['ANT1', 'ANT2'], txPorts: const ['ANT1', 'ANT2'], rx: on, tx: on),
  );

  @override
  void startUpdates() => report();
  @override
  void setAntenna({String? rx, String? tx}) {
    if (tx != null) asked.add(tx);
    if (rx != null) askedRx.add(rx);
    on = tx ?? on;
    if (separate) rxOn = rx ?? rxOn;
    report();
  }

  @override
  void setPtt(bool on) {}
  @override
  void setFrequency(double freqKHz) {}
  @override
  void setMode(String mode) {}
  @override
  void setPower(num watts) {}
}

class _RadioDriver extends EquipmentDriver {
  final sessions = <_RadioSession>[];
  bool separate = false;
  @override
  String get key => 'wired-radio';
  @override
  String get name => 'Wired Radio';
  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) => _RadioSession(sink, separate: separate)..let(sessions.add);
}

/// A four-antenna, one-radio switch, which says where its port is and moves when asked; [echo]
/// off, it moves without saying so, as a route still on its way; [stuck], it does not move at
/// all, as a busy or locked port.
class _SwitchSession with _Quiet implements AntennaSwitchSession {
  final EquipmentSink sink;
  _SwitchSession(this.sink);

  String on = '1';
  bool echo = true, stuck = false;
  final asked = <String>[];

  void report() => sink.reportSwitchState(
    [for (var i = 1; i <= 4; i++) SwitchAntenna(key: '$i', name: 'Antenna $i')],
    [SwitchPort(key: '1', label: 'A', selectedAntennaKey: on)],
  );

  @override
  void startUpdates() => report();
  @override
  void selectAntenna(String portKey, String antennaKey) {
    asked.add('$portKey->$antennaKey');
    if (stuck) return;
    on = antennaKey;
    if (echo) report();
  }
}

class _SwitchDriver extends EquipmentDriver {
  final sessions = <_SwitchSession>[];
  @override
  String get key => 'wired-switch';
  @override
  String get name => 'Wired Switch';
  @override
  int get antennaPortCount => 4;
  @override
  int get devicePortCount => 1;
  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) => _SwitchSession(sink)..let(sessions.add);
}

/// An amplifier with two antenna ports, which says where it is and is moved only from its own
/// panel: [keys] records any key the app presses, which must stay empty.
class _AmplifierSession with _Quiet implements AmplifierSession {
  final EquipmentSink sink;
  _AmplifierSession(this.sink);

  int antenna = 1;
  int input = 1;
  bool operate = true;
  AmplifierAlarm? alarm;
  int? receiveAntenna;
  final keys = <AmplifierKey>[];

  void report() => (sink as AmplifierSink).reportAmplifier(
    AmplifierStatus(
      model: '15K',
      operate: operate,
      transmitting: false,
      input: input,
      level: AmplifierLevel.low,
      antenna: antenna,
      receiveAntenna: receiveAntenna,
      alarm: alarm,
    ),
  );

  @override
  void startUpdates() => report();
  @override
  void pressKey(AmplifierKey key) => keys.add(key);
  @override
  bool get canPowerOn => false;
  @override
  Future<bool> powerOn({bool answering = false}) async => false;
  @override
  Future<bool> powerOff() async => false;
}

class _AmplifierDriver extends EquipmentDriver implements AmplifierOutput {
  final sessions = <_AmplifierSession>[];
  @override
  num outputFor(num drive, AmplifierStatus status) => drive * 10;
  @override
  bool covers(String band, AmplifierStatus status) => band == '20m';
  @override
  bool get powerHeldByLine => true;
  @override
  String get key => 'wired-amp';
  @override
  String get name => 'Wired Amplifier';
  @override
  int get antennaPortCount => 2;
  @override
  int get devicePortCount => 2;
  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) => _AmplifierSession(sink)..let(sessions.add);
}

class _RotatorSession with _Quiet {
  @override
  void startUpdates() {}
}

class _RotatorDriver extends EquipmentDriver {
  @override
  String get key => 'wired-rotator';
  @override
  String get name => 'Rotator';
  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) => _RotatorSession();
}

class _AntennaDriver extends EquipmentDriver {
  @override
  String get key => 'wired-antenna';
  @override
  String get name => 'Antenna';
  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) => throw UnsupportedError('an antenna has no session');
}

extension<T> on T {
  void let(void Function(T) use) => use(this);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late RadioService radio;
  late CatService cat;
  late _RadioDriver radioDriver;
  late _SwitchDriver switchDriver;
  late _AmplifierDriver ampDriver;

  Future<CatService> load([Map<String, dynamic>? blob, bool keychainRefuses = false]) async {
    SharedPreferences.setMockInitialValues({if (blob != null) 'stationEquipment': jsonEncode(blob)});
    final prefs = await SharedPreferences.getInstance();
    radio = RadioService(prefs, writeDelay: Duration.zero);
    radioDriver = _RadioDriver();
    switchDriver = _SwitchDriver();
    ampDriver = _AmplifierDriver();
    final transport = _FakeTransport();
    EquipmentModel model(String key, String category, EquipmentDriver driver) => EquipmentModel(
      key: key,
      category: category,
      name: () => key,
      variants: [EquipmentVariant(key: '$key-type', driver: driver, transport: transport)],
    );
    cat = CatService(
      SettingsService(prefs, secureStorage: FakeSecureStorage(failWrites: keychainRefuses)),
      radio: radio,
      registry: EquipmentRegistry(
        models: [
          model('wired-radio', kCategoryTransceiver, radioDriver),
          model('wired-switch', kCategoryAntennaSwitch, switchDriver),
          model('wired-antenna', kCategoryAntenna, _AntennaDriver()),
          model('wired-amp', kCategoryAmplifier, ampDriver),
          model('wired-rotator', kCategoryRotator, _RotatorDriver()),
        ],
        transports: {'fake': transport},
      ),
    );
    // Each load's own: a test that loads twice tears both down.
    final (loaded, radioLoaded) = (cat, radio);
    addTearDown(() {
      loaded.dispose();
      radioLoaded.dispose();
    });
    return cat;
  }

  /// A radio whose ANT1 takes the switch's port, with a yagi and a dipole on the switch, a
  /// vertical straight on ANT2, and a loop wired to nothing.
  Future<({String radio, String switcher, String yagi, String dipole, String vertical, String loop})> shack({bool separate = false}) async {
    await load();
    radioDriver.separate = separate;
    Future<String> antenna(String name) async => (await cat.addNode(typeKey: 'wired-antenna-type', name: name)).uuid;
    final yagi = await antenna('Yagi'), dipole = await antenna('Dipole'), vertical = await antenna('Vertical'), loop = await antenna('Loop');
    final radioNode = await cat.addNode(typeKey: 'wired-radio-type', config: {'host': 'radio.local'});
    final switchNode = await cat.addNode(typeKey: 'wired-switch-type', config: {'host': 'switch.local'});
    await cat.setRadio1(LocalRadio(radioNode.uuid));
    await cat.setDesignated(kCategoryAntenna, vertical);
    // As the editor saves them: what feeds each port, and where the switch's radio port goes.
    await cat.updateNode(
      switchNode.copyWith(
        config: {...switchNode.config, 'antennaNode_1': yagi, 'antennaNode_2': dipole, 'portFeeds_1': '${radioNode.uuid}/switch:ant/in:ANT1'},
      ),
    );
    await cat.updateNode(radioNode.copyWith(config: {...radioNode.config, 'antennaNode_ANT2': vertical}));
    await cat.connect(radioNode.uuid);
    await cat.connect(switchNode.uuid);
    await pumpEventQueue();
    return (radio: radioNode.uuid, switcher: switchNode.uuid, yagi: yagi, dipole: dipole, vertical: vertical, loop: loop);
  }

  test('picking an antenna sets the switch and the radio jack that reach it', () async {
    final at = await shack();
    expect(cat.antennaInUse(), at.vertical);
    await cat.setDesignated(kCategoryAntenna, at.dipole);
    expect(radioDriver.sessions.last.asked, ['ANT1']);
    expect(switchDriver.sessions.last.asked, ['1->2']);
    expect(cat.antennaInUse(), at.dipole);
    await cat.setDesignated(kCategoryAntenna, at.vertical);
    expect(radioDriver.sessions.last.asked, ['ANT1', 'ANT2'], reason: 'the switch stays where it is: only the jack moves');
    expect(switchDriver.sessions.last.asked, ['1->2']);
  });

  // A route held while transmitting is one the operator asked for, and gone with the over it
  // would be a pick the switches never took.
  test('a route asked for while transmitting waits for the transmission to end', () async {
    final at = await shack();
    radioDriver.sessions.last.sink.reportTransmitting(true);
    await cat.setDesignated(kCategoryAntenna, at.dipole);
    expect(switchDriver.sessions.last.asked, isEmpty, reason: 'nothing throws a relay under RF');
    expect(radioDriver.sessions.last.asked, isEmpty);
    radioDriver.sessions.last.sink.reportTransmitting(false);
    expect(radioDriver.sessions.last.asked, ['ANT1']);
    expect(switchDriver.sessions.last.asked, ['1->2']);
  });

  // Read as a mistake to undo, the operator's turn of the switch would be fought by the app; read
  // as nothing, contacts would credit an antenna nobody was on.
  test('a switch moved by hand is the antenna the set is on, its pick included', () async {
    final at = await shack();
    await cat.setDesignated(kCategoryAntenna, at.dipole);
    final switcher = switchDriver.sessions.last..on = '1';
    switcher.report();
    expect(cat.antennaInUse(), at.yagi);
    expect(cat.designatedFor(kCategoryAntenna), at.yagi);
    expect(switcher.asked, ['1->2'], reason: 'never moved back');
  });

  // The old position a switch reports right after a route is sent is the route on its way, not a
  // choice: read as one, the pick would snap back to where the switch was.
  test("a route on its way is not taken for the operator's choice", () async {
    final at = await shack();
    final switcher = switchDriver.sessions.last..echo = false;
    await cat.setDesignated(kCategoryAntenna, at.dipole);
    switcher
      ..on = '1'
      ..report();
    expect(cat.designatedFor(kCategoryAntenna), at.dipole);
  });

  test('only the antennas the wiring reaches are offered', () async {
    final at = await shack();
    expect(cat.antennasReachable(), {at.yagi, at.dipole, at.vertical});
  });

  // Connected after the pick, the switch is wherever it was left: that is no choice of the
  // operator's, and the set's pick is where it goes.
  test('a switch connecting is put where the pick is', () async {
    final at = await shack();
    await cat.disconnect(at.switcher);
    await cat.setDesignated(kCategoryAntenna, at.dipole);
    expect(switchDriver.sessions.last.asked, isEmpty);
    await cat.connect(at.switcher);
    await pumpEventQueue();
    expect(switchDriver.sessions.last.asked, ['1->2']);
    expect(cat.designatedFor(kCategoryAntenna), at.dipole);
  });

  // Left in a switch's config, the wiring an operator described is invisible to the router and
  // the picker, and dropped by the next save.
  test("a switch's antenna links stored as its settings are read as wiring, and stored as such", () async {
    await load({
      'version': 4,
      'nodes': {
        'yagi': {'typeKey': 'wired-antenna-type', 'name': 'Yagi', 'config': <String, dynamic>{}},
        'sw': {
          'typeKey': 'wired-switch-type',
          'name': 'Switch',
          'config': {'host': 'switch.local', 'antennaNode_3': 'yagi', 'portName_3': 'Tower'},
        },
      },
    });
    expect(cat.nodeFor('sw')!.config, {'host': 'switch.local', 'portName_3': 'Tower'});
    expect(cat.wiringFormValues(cat.nodeFor('sw')!), {'antennaNode_3': 'yagi'});
    await cat.setDesignated(kCategoryAntenna, 'yagi');
    final saved = jsonDecode((await SharedPreferences.getInstance()).getString('stationEquipment')!) as Map<String, dynamic>;
    expect(saved['wiring'], [
      {'port': 'sw/switch:main/in:3', 'fedBy': 'yagi'},
    ]);
  });

  // Waited on forever, a refusal would leave the set credited with an antenna it is not on; read
  // as a hand move without a word, the operator's pick would seem ignored.
  test('a route the switch does not take leaves the set on what is connected, and says so', () async {
    final at = await shack();
    final statusBar = StatusBarService(await SharedPreferences.getInstance());
    runOnFakeClock((async) async {
      final refused = <AntennaRouteRefused>[];
      cat.antennaRoutesRefused.listen(refused.add);
      final watch = AntennaRouteWatch(cat: cat, statusBar: statusBar)..start();
      addTearDown(watch.dispose);
      final switcher = switchDriver.sessions.last..stuck = true;
      await cat.setDesignated(kCategoryAntenna, at.dipole);
      await Future<void>.delayed(const Duration(seconds: 2));
      expect(cat.designatedFor(kCategoryAntenna), at.dipole, reason: 'within the wait, the old position is the route on its way');
      // The switch says nothing new: the wait running out is all that settles it.
      await Future<void>.delayed(const Duration(seconds: 4));
      expect(cat.designatedFor(kCategoryAntenna), at.yagi);
      expect(refused, [(wanted: at.dipole, connected: at.yagi)]);
      final message = statusBar.itemForKey(AntennaRouteWatch.messageKey);
      expect(message?.text, allOf(contains('Dipole'), contains('Yagi')), reason: 'what was asked for, and what is in use instead');
      expect(statusBar.activeNotices, isEmpty, reason: 'a moment at the switch, not a notice kept for later');
      expect(switcher.asked, ['1->2'], reason: 'asked once, never fought');
    });
  });

  // Left behind, a removed antenna is read back as the one in use and logged as a name nothing
  // has; a removed switch stands on routes nothing can set.
  test('equipment removed takes its wiring with it', () async {
    final at = await shack();
    await cat.removeNode(at.yagi);
    expect(cat.wiringFormValues(cat.nodeFor(at.switcher)!).containsKey('antennaNode_1'), isFalse);
    await cat.removeNode(at.switcher);
    expect(cat.antennasReachable(), {at.vertical}, reason: 'nothing behind a switch the station no longer has');
    await cat.setDesignated(kCategoryAntenna, at.dipole);
    expect(radioDriver.sessions.last.asked, isEmpty, reason: 'no half a route: the jack stays where it is');
  });

  // The radio-port picker offers radio jacks only: a switch-to-switch edge put in it is dropped
  // by the form, and saved as dropped it deletes wiring the other switch's editor shows.
  test("saving a switch keeps the edge to the switch it feeds, which is that switch's to edit", () async {
    final at = await shack();
    final upstream = await cat.addNode(typeKey: 'wired-switch-type', config: {'host': 'upstream.local'});
    final into = cat.nodeFor(at.switcher)!;
    final feed = cat.wiringFeeds(into).firstWhere((feed) => feed.value.startsWith('${upstream.uuid}/')).value;
    await cat.updateNode(into.copyWith(config: {...into.config, 'antennaNode_3': feed}));
    final saved = cat.nodeFor(upstream.uuid)!;
    expect(cat.wiringFormValues(saved), isEmpty, reason: 'its radio port feeds a switch, not a radio jack');
    await cat.updateNode(saved.copyWith(name: 'Renamed', config: {...saved.config, 'portFeeds_1': null}));
    expect(cat.wiringFormValues(cat.nodeFor(at.switcher)!)['antennaNode_3'], feed);
  });

  // What a switch says as it comes up is where it was left, whatever is on the air: read after
  // the over as a hand move, the pick would become wherever the switch was last.
  test('a switch that comes up during a transmission is put on the pick once it ends', () async {
    final at = await shack();
    await cat.setDesignated(kCategoryAntenna, at.dipole);
    await cat.disconnect(at.switcher);
    radioDriver.sessions.last.sink.reportTransmitting(true);
    await cat.connect(at.switcher);
    await pumpEventQueue();
    expect(switchDriver.sessions.last.asked, isEmpty, reason: 'nothing throws a relay under RF');
    radioDriver.sessions.last.sink.reportTransmitting(false);
    expect(switchDriver.sessions.last.asked, ['1->2']);
    expect(cat.designatedFor(kCategoryAntenna), at.dipole);
  });

  // Most radios say nothing of their TX state: the app's own PTT letting go is all that ends the
  // transmission, and no equipment report follows it.
  test("a route held for the app's own PTT goes when the PTT lets go", () async {
    final at = await shack();
    cat.togglePtt(at.radio);
    await cat.setDesignated(kCategoryAntenna, at.dipole);
    expect(switchDriver.sessions.last.asked, isEmpty);
    cat.togglePtt(at.radio);
    expect(switchDriver.sessions.last.asked, ['1->2']);
  });

  // A pick routes through the switches, so a switch left unconnected is a pick that goes nowhere,
  // with nothing on screen saying why. Only the switches the radio is wired through: connecting
  // every switch in the station would be traffic nobody asked for.
  test('picking a radio connects the switches it is wired through, and only those', () async {
    await load();
    final yagi = (await cat.addNode(typeKey: 'wired-antenna-type', name: 'Yagi')).uuid;
    final radioNode = await cat.addNode(typeKey: 'wired-radio-type', config: {'host': 'radio.local'});
    await cat.setRadio1(null);
    final wired = await cat.addNode(typeKey: 'wired-switch-type', config: {'host': 'switch.local'});
    final spare = await cat.addNode(typeKey: 'wired-switch-type', config: {'host': 'spare.local'});
    await cat.updateNode(wired.copyWith(config: {...wired.config, 'antennaNode_1': yagi, 'portFeeds_1': '${radioNode.uuid}/switch:ant/in:ANT'}));
    await pumpEventQueue();
    expect(cat.antennaSwitchesInUse, isEmpty, reason: 'no radio, no switch in use');
    expect(cat.stateFor(wired.uuid).status, isNot(EquipmentStatus.connected));

    await cat.setRadio1(LocalRadio(radioNode.uuid));
    await pumpEventQueue();
    expect(cat.antennaSwitchesInUse, {wired.uuid});
    expect(cat.stateFor(wired.uuid).status, EquipmentStatus.connected);
    expect(cat.stateFor(spare.uuid).status, isNot(EquipmentStatus.connected));
  });

  // A switch no set uses any more holds a connection for nothing, and an Antenna Genius has client
  // slots another station may need. A switch the operator connected by hand is theirs to keep.
  test('a switch the sets stop using is disconnected, and one connected by hand is left alone', () async {
    await load();
    final yagi = (await cat.addNode(typeKey: 'wired-antenna-type', name: 'Yagi')).uuid;
    final radioNode = await cat.addNode(typeKey: 'wired-radio-type', config: {'host': 'radio.local'});
    final wired = await cat.addNode(typeKey: 'wired-switch-type', config: {'host': 'switch.local'});
    final spare = await cat.addNode(typeKey: 'wired-switch-type', config: {'host': 'spare.local'});
    await cat.updateNode(wired.copyWith(config: {...wired.config, 'antennaNode_1': yagi, 'portFeeds_1': '${radioNode.uuid}/switch:ant/in:ANT'}));
    await cat.connect(spare.uuid);
    await pumpEventQueue();
    expect(cat.stateFor(wired.uuid).status, EquipmentStatus.connected);

    await cat.setRadio1(null);
    await pumpEventQueue();
    expect(cat.stateFor(wired.uuid).status, EquipmentStatus.disconnected);
    expect(cat.stateFor(spare.uuid).status, EquipmentStatus.connected, reason: 'never in use: not the app to let go of');

    await cat.setRadio1(LocalRadio(radioNode.uuid));
    await pumpEventQueue();
    expect(cat.stateFor(wired.uuid).status, EquipmentStatus.connected, reason: 'let go by the app, not switched off: back with the radio');
  });

  // Wiring a switch to the radio in use is bringing it into use, as picking the radio is.
  test('a switch wired to the radio in use is connected', () async {
    await load();
    await cat.addNode(typeKey: 'wired-antenna-type', name: 'Yagi');
    final radioNode = await cat.addNode(typeKey: 'wired-radio-type', config: {'host': 'radio.local'});
    await cat.setRadio1(LocalRadio(radioNode.uuid));
    final switchNode = await cat.addNode(typeKey: 'wired-switch-type', config: {'host': 'switch.local'});
    await pumpEventQueue();
    expect(cat.stateFor(switchNode.uuid).status, isNot(EquipmentStatus.connected), reason: 'not wired to anything yet');

    final radio = cat.nodeFor(radioNode.uuid)!;
    await cat.updateNode(radio.copyWith(config: {...radio.config, 'antennaNode_ANT': '${switchNode.uuid}/switch:main/out:1'}));
    await pumpEventQueue();
    expect(cat.stateFor(switchNode.uuid).status, EquipmentStatus.connected);
  });

  // A Flex on an owned slice is listed as a receiver of the radio, and it is the receiver that
  // connects and names the jacks. Asked of the radio's own entry alone, the wiring editor offers
  // only ANT, and an antenna wired there is one the radio's named jacks never reach.
  test("a radio's jacks are the ones its connected receiver names", () async {
    await load({
      'version': 1,
      'radio1': 'flex/rx:own',
      'nodes': {
        'flex': {
          'typeKey': 'wired-radio-type',
          'name': 'Flex',
          'config': {'host': 'radio.local'},
        },
        'flex/rx:own': {
          'typeKey': 'wired-radio-type',
          'name': 'Flex',
          'config': {'host': 'radio.local'},
        },
        'yagi': {'typeKey': 'wired-antenna-type', 'name': 'Yagi', 'config': <String, dynamic>{}},
      },
    });
    expect(cat.jackNames('flex'), ['ANT'], reason: 'nothing connected has named any yet');
    await cat.connect('flex/rx:own');
    await pumpEventQueue();
    expect(cat.jackNames('flex'), ['ANT1', 'ANT2']);
    final flex = cat.nodeFor('flex')!;
    await cat.updateNode(flex.copyWith(config: {...flex.config, 'antennaNode_ANT2': 'yagi'}));
    expect(cat.antennasReachable(), {'yagi'});
  });

  // The one jack a radio offers before it has named any: left there once it does, the wiring
  // describes a jack the radio does not have, and hides every antenna behind it.
  test('wiring made before the radio named its jacks moves to the first it names', () async {
    await load();
    final yagi = (await cat.addNode(typeKey: 'wired-antenna-type', name: 'Yagi')).uuid;
    final radioNode = await cat.addNode(typeKey: 'wired-radio-type', config: {'host': 'radio.local'});
    expect(cat.jackNames(radioNode.uuid), ['ANT']);
    await cat.updateNode(radioNode.copyWith(config: {...radioNode.config, 'antennaNode_ANT': yagi}));
    await cat.setRadio1(LocalRadio(radioNode.uuid));
    await cat.connect(radioNode.uuid);
    await pumpEventQueue();
    expect(cat.wiringFormValues(cat.nodeFor(radioNode.uuid)!), {'antennaNode_ANT1': yagi});
    expect(cat.antennasReachable(), {yagi});
  });

  // A Beverage on RX_A is the point of a radio that receives apart: picking the transmit antenna
  // must not pull receive off it, and picking it must not move transmit.
  test('a receive antenna is routed apart from the transmit one, on a radio that receives apart', () async {
    final at = await shack(separate: true);
    final beverage = (await cat.addNode(typeKey: 'wired-antenna-type', name: 'Beverage')).uuid;
    final node = cat.nodeFor(at.radio)!;
    await cat.updateNode(node.copyWith(config: {...node.config, 'antennaNode_RX_A': beverage}));
    await cat.setDesignated(kCategoryAntenna, at.vertical);
    expect(cat.receiveAntennasReachable(), containsAll([beverage, at.vertical, at.yagi]));
    expect(cat.receiveAntennaInUse(), isNull, reason: 'receiving on the transmit antenna');

    final radioSession = radioDriver.sessions.last;
    await cat.setDesignated(kSlotReceiveAntenna, beverage);
    expect(radioSession.askedRx, ['RX_A']);
    expect(radioSession.asked, isEmpty, reason: 'transmit stays where it is');
    expect(cat.receiveAntennaInUse(), beverage);

    await cat.setDesignated(kCategoryAntenna, at.dipole);
    expect(radioSession.asked, ['ANT1']);
    expect(radioSession.askedRx, ['RX_A'], reason: 'receive stays on the Beverage');
    expect(cat.antennaInUse(), at.dipole);
    expect(cat.receiveAntennaInUse(), beverage);
    // What an extension names by role is the antenna the set is on, for each side.
    expect(cat.resolveAddress('set:A/antenna'), at.dipole);
    expect(cat.resolveAddress('set:A/rx/antenna'), beverage);

    // Receive turned back onto the transmit antenna at the radio is the operator's choice too.
    radioSession
      ..rxOn = 'ANT1'
      ..report();
    expect(cat.designatedFor(kSlotReceiveAntenna), isNull);
    expect(cat.resolveAddress('set:A/rx/antenna'), at.dipole);
  });

  // The transmit antenna in the receive list reads back as "Same as transmit", so a step that
  // lands on it lands where it started, and RX:NEXT bound to a key never gets past it.
  test('RX:NEXT and RX:PREV cycle "Same as transmit" and the receive antennas, past the transmit one', () async {
    final at = await shack(separate: true);
    final beverage = (await cat.addNode(typeKey: 'wired-antenna-type', name: 'Beverage')).uuid;
    final node = cat.nodeFor(at.radio)!;
    await cat.updateNode(node.copyWith(config: {...node.config, 'antennaNode_RX_A': beverage}));
    await cat.setDesignated(kCategoryAntenna, at.yagi);
    expect(cat.antennaChoices(receive: true).map((node) => node.uuid), [at.yagi, at.vertical, beverage]);
    final services = (await makeHaLoServices(prefs: null, cat: (_) => cat)).services;

    Future<String?> step(String which) async {
      antennaCommandAction(services, {'side': 'rx', 'step': which});
      await pumpEventQueue();
      return cat.receiveAntennaInUse();
    }

    expect(await step('next'), at.vertical);
    expect(await step('next'), beverage);
    final back = antennaCommandAction(services, {'side': 'rx', 'step': 'next'});
    await pumpEventQueue();
    expect(back?.text, endsWith(t.settings.station.receiveAntennaSameAsTransmit));
    expect(cat.designatedFor(kSlotReceiveAntenna), isNull, reason: 'past the last is "Same as transmit"');
    expect(await step('prev'), beverage, reason: 'before "Same as transmit" is the last');
    expect(cat.antennaInUse(), at.yagi, reason: 'a receive step never moves transmit');
  });

  // The route is what the operator checks a pick against: the switch's port as they labelled it,
  // and the route a pick would actually take, not some other path to the same antenna.
  test("an antenna's route names the radio jack, then each switch port as labelled", () async {
    final at = await shack(separate: true);
    expect(cat.antennaRoute(at.dipole), [(port: 'ANT1', label: 'ANT1'), (port: '2', label: null)]);
    expect(cat.antennaRoute(at.vertical), [(port: 'ANT2', label: 'ANT2')]);
    final switcher = cat.nodeFor(at.switcher)!;
    await cat.updateNode(switcher.copyWith(config: {...switcher.config, 'portName_2': ' 40m '}));
    expect(cat.antennaRoute(at.dipole), [(port: 'ANT1', label: 'ANT1'), (port: '2', label: '40m')]);
    expect(cat.antennaRoute(at.loop), isNull, reason: 'wired to nothing');
    final beverage = (await cat.addNode(typeKey: 'wired-antenna-type', name: 'Beverage')).uuid;
    final radio = cat.nodeFor(at.radio)!;
    await cat.updateNode(radio.copyWith(config: {...radio.config, 'antennaNode_RX_A': beverage}));
    expect(cat.antennaRoute(beverage, receive: true), [(port: 'RX_A', label: 'RX_A')]);
    expect(cat.antennaRoute(beverage), isNull, reason: 'RX_A is receive-only: no transmit route');
  });

  test('a radio that receives on its transmit jack has no receive antenna of its own', () async {
    await shack();
    expect(cat.receiveAntennasReachable(), isNull);
    expect(cat.receiveAntennaInUse(), isNull);
  });

  // The transmit antenna is the one a contact credits: a receive pick that moved the switch it
  // runs through would log the next contact on an antenna nobody chose to transmit on.
  test('a receive pick never moves the transmit route, and is not offered where it would', () async {
    final at = await shack(separate: true);
    await cat.setDesignated(kCategoryAntenna, at.dipole);
    final switcher = switchDriver.sessions.last;
    expect(switcher.asked, ['1->2']);
    expect(cat.receiveAntennasReachable(), isNot(contains(at.yagi)), reason: 'the yagi is behind the switch transmit holds on the dipole');
    expect(cat.receiveAntennasReachable(), containsAll([at.dipole, at.vertical]));
    await cat.setDesignated(kSlotReceiveAntenna, at.yagi);
    expect(switcher.asked, ['1->2'], reason: 'transmit stays on the dipole');
    expect(cat.antennaInUse(), at.dipole);
  });

  // "Same as transmit" left unrouted keeps the receiver on the antenna it had: the operator
  // hears the Beverage while the picker says they hear the transmit antenna.
  test('a receive antenna set back to the transmit one moves the receiver there', () async {
    final at = await shack(separate: true);
    final beverage = (await cat.addNode(typeKey: 'wired-antenna-type', name: 'Beverage')).uuid;
    final node = cat.nodeFor(at.radio)!;
    await cat.updateNode(node.copyWith(config: {...node.config, 'antennaNode_RX_A': beverage}));
    await cat.setDesignated(kCategoryAntenna, at.vertical);
    await cat.setDesignated(kSlotReceiveAntenna, beverage);
    final radioSession = radioDriver.sessions.last;
    expect(radioSession.askedRx, ['RX_A']);
    await cat.setDesignated(kSlotReceiveAntenna, null);
    expect(radioSession.askedRx, ['RX_A', 'ANT2'], reason: 'back on the vertical, the transmit antenna');
    expect(radioSession.asked, isEmpty, reason: 'transmit was never asked to move');
    expect(cat.receiveAntennaInUse(), isNull);
  });

  // Named after the side that was in place all along, a refusal sends the operator looking at the
  // transmit antenna that is fine, while the receive one they asked for never came.
  test('a receive route the switch does not take is the one announced', () async {
    final at = await shack(separate: true);
    runOnFakeClock((async) async {
      final refused = <AntennaRouteRefused>[];
      cat.antennaRoutesRefused.listen(refused.add);
      switchDriver.sessions.last.stuck = true;
      await cat.setDesignated(kSlotReceiveAntenna, at.dipole);
      await Future<void>.delayed(const Duration(seconds: 6));
      expect(refused, [(wanted: at.dipole, connected: at.yagi)]);
    });
  });

  // An antenna removed while its route waited is no route the operator still wants: announcing it
  // names an antenna the station no longer has.
  test('a route to an antenna removed while it waits is not announced', () async {
    final at = await shack();
    runOnFakeClock((async) async {
      final refused = <AntennaRouteRefused>[];
      cat.antennaRoutesRefused.listen(refused.add);
      switchDriver.sessions.last.stuck = true;
      await cat.setDesignated(kCategoryAntenna, at.dipole);
      await cat.removeNode(at.dipole);
      await Future<void>.delayed(const Duration(seconds: 6));
      expect(refused, isEmpty);
    });
  });

  // Ignored as "no change", picking the antenna again is the operator's only way to send a route
  // the switch dropped, and wiring an antenna in leaves it unrouted until something else moves.
  test('picking the same antenna again routes it again, and so does wiring the pick in', () async {
    final at = await shack();
    runOnFakeClock((async) async {
      final switcher = switchDriver.sessions.last..stuck = true;
      await cat.setDesignated(kCategoryAntenna, at.dipole);
      switcher.stuck = false;
      await cat.setDesignated(kCategoryAntenna, at.dipole);
      expect(switcher.asked, ['1->2', '1->2']);
      await Future<void>.delayed(const Duration(seconds: 6));
    });
    await cat.setDesignated(kCategoryAntenna, at.loop);
    final switcher = switchDriver.sessions.last;
    expect(switcher.asked, ['1->2', '1->2'], reason: 'the loop is wired to nothing yet');
    final node = cat.nodeFor(at.switcher)!;
    await cat.updateNode(node.copyWith(config: {...node.config, 'antennaNode_3': at.loop}));
    expect(switcher.asked, ['1->2', '1->2', '1->3']);
  });

  // Forgotten on disconnect, a radio's jacks fall back to the one it offers before naming any,
  // and its wiring on the others has no field to show it in.
  test('the jacks a radio named are kept for when it is not connected', () async {
    await load({
      'version': 1,
      'radio1': 'flex/rx:own',
      'nodes': {
        'flex': {
          'typeKey': 'wired-radio-type',
          'name': 'Flex',
          'config': {'host': 'radio.local'},
        },
        'flex/rx:own': {
          'typeKey': 'wired-radio-type',
          'name': 'Flex',
          'config': {'host': 'radio.local'},
        },
      },
    });
    await cat.connect('flex/rx:own');
    await pumpEventQueue();
    final saved = jsonDecode((await SharedPreferences.getInstance()).getString('stationEquipment')!) as Map<String, dynamic>;
    await load(saved);
    expect(cat.jackNames('flex'), ['ANT1', 'ANT2']);
    await cat.removeNode('flex');
    final after = jsonDecode((await SharedPreferences.getInstance()).getString('stationEquipment')!) as Map<String, dynamic>;
    expect(after['radioJacks'], isNull, reason: 'a radio removed takes its jacks with it');
  });

  // A wiring value no option lists shows as a blank field, which reads as nothing wired.
  test('a wiring value nothing offers any more is still named', () async {
    final at = await shack();
    expect(cat.wiringFeedLabel(at.yagi), 'Yagi');
    expect(cat.wiringFeedLabel('${at.radio}/switch:ant/in:ANT9'), '${cat.displayNameFor(cat.nodeFor(at.radio)!)} · ANT9');
  });

  // ANT:NEXT stepping onto an antenna cut for another band, or one the wiring cannot reach, keys
  // the radio into the wrong antenna; one with no bands checked is one nobody said anything about.
  test("an antenna pick offers what the wiring reaches on the set's band", () async {
    final at = await shack();
    Future<void> bands(String uuid, List<String> list) async {
      final node = cat.nodeFor(uuid)!;
      await cat.updateNode(node.copyWith(config: {...node.config, 'bands': list}));
    }

    await bands(at.yagi, ['20m']);
    await bands(at.dipole, ['40m']);
    await bands(at.loop, const []);
    radio.setVfo('vfoA', band: '20m');
    expect(cat.antennaChoices().map((node) => node.uuid), [at.yagi, at.vertical], reason: 'the loop is wired to nothing');
    radio.setVfo('vfoA', band: '40m');
    expect(cat.antennaChoices().map((node) => node.uuid), [at.dipole, at.vertical]);
    expect(cat.antennaChoices(receive: true).map((node) => node.uuid), isEmpty, reason: 'this radio receives on its transmit antenna');
  });

  /// A radio whose ANT1 takes an amplifier's first input, with a yagi on the amplifier's port 1 and
  /// a dipole on its port 2, and a vertical straight on ANT2. The radio is on ANT2.
  Future<({String radio, String amp, String yagi, String dipole, String vertical})> ampShack({bool separate = false}) async {
    await load();
    radioDriver.separate = separate;
    Future<String> antenna(String name) async => (await cat.addNode(typeKey: 'wired-antenna-type', name: name)).uuid;
    final yagi = await antenna('Yagi'), dipole = await antenna('Dipole'), vertical = await antenna('Vertical');
    final radioNode = await cat.addNode(typeKey: 'wired-radio-type', config: {'host': 'radio.local'});
    final ampNode = await cat.addNode(typeKey: 'wired-amp-type', config: {'host': 'amp.local'});
    await cat.setRadio1(LocalRadio(radioNode.uuid));
    await cat.setDesignated(kCategoryAntenna, vertical);
    await cat.updateNode(
      ampNode.copyWith(config: {...ampNode.config, 'antennaNode_1': yagi, 'antennaNode_2': dipole, 'portFeeds_1': '${radioNode.uuid}/switch:ant/in:ANT1'}),
    );
    await cat.updateNode(radioNode.copyWith(config: {...radioNode.config, 'antennaNode_ANT2': vertical}));
    await cat.connect(radioNode.uuid);
    await cat.connect(ampNode.uuid);
    await pumpEventQueue();
    return (radio: radioNode.uuid, amp: ampNode.uuid, yagi: yagi, dipole: dipole, vertical: vertical);
  }

  // The amplifier changes antenna with the band by its own memory: read as nothing, a contact
  // would credit the antenna it left; fought, the app would press keys behind the operator's back.
  test("an amplifier's antenna port is the antenna the set is on, and the pick follows it", () async {
    final at = await ampShack();
    expect(cat.antennasReachable(), {at.yagi, at.dipole, at.vertical});
    await cat.setDesignated(kCategoryAntenna, at.yagi);
    expect(radioDriver.sessions.last.asked, ['ANT1'], reason: 'the amplifier is already on the yagi: only the jack moves');
    expect(cat.antennaInUse(), at.yagi);
    final amp = ampDriver.sessions.last
      ..antenna = 2
      ..report();
    expect(cat.antennaInUse(), at.dipole);
    expect(cat.designatedFor(kCategoryAntenna), at.dipole);
    expect(amp.keys, isEmpty, reason: 'nothing presses the amplifier toward the pick');
    expect(cat.antennaRoute(at.dipole), [(port: 'ANT1', label: 'ANT1'), (port: '2', label: null)]);
  });

  group("the amplifier a set transmits through", () {
    // The trap: any amplifier in the station taken as this radio's, so a contact on an antenna
    // that bypasses it is logged at a kilowatt.
    test('is the one on the route the radio is on now', () async {
      final at = await ampShack();
      expect(cat.amplifierInLine(), isNull, reason: 'the radio is on ANT2, straight to the vertical');
      await cat.setDesignated(kCategoryAntenna, at.yagi);
      final amplifier = cat.amplifierInLine();
      expect(amplifier?.uuid, at.amp);
      expect(cat.outputPower(20, amplifier, band: '20m'), 200);
    });

    test('adds nothing in standby, and nothing while it does not answer', () async {
      final at = await ampShack();
      await cat.setDesignated(kCategoryAntenna, at.yagi);
      ampDriver.sessions.last
        ..operate = false
        ..report();
      expect(cat.outputPower(20, cat.amplifierInLine(), band: '20m'), 20);
      ampDriver.sessions.last
        ..operate = true
        ..report();
      expect(cat.outputPower(20, cat.amplifierInLine(), band: '20m'), 200);
      await cat.disconnect(at.amp);
      final silent = cat.amplifierInLine();
      expect(silent?.uuid, at.amp, reason: 'still in line, so the Power control can say it is not answering');
      expect(silent?.status, isNull);
      expect(cat.outputPower(20, silent, band: '20m'), 20);
    });

    // The trap: a radio that names no jacks counts as going through the amplifier on every band,
    // and a tripped amplifier can still say it is in operate.
    test('adds nothing on a band it does not cover, or once it has tripped', () async {
      final at = await ampShack();
      await cat.setDesignated(kCategoryAntenna, at.yagi);
      expect(cat.outputPower(20, cat.amplifierInLine(), band: '2m'), 20);
      expect(cat.outputPower(20, cat.amplifierInLine(), band: null), 200, reason: 'no band said rules nothing out');
      ampDriver.sessions.last
        ..alarm = AmplifierAlarm.swr
        ..report();
      expect(cat.outputPower(20, cat.amplifierInLine(), band: '20m'), 20);
    });

    // The trap: an amplifier shared by two radios on its two inputs, amplifying the other one.
    test('is none while it is switched to its other input', () async {
      final at = await ampShack();
      await cat.setDesignated(kCategoryAntenna, at.yagi);
      ampDriver.sessions.last
        ..input = 2
        ..report();
      expect(cat.amplifierInLine(), isNull);
    });

    // The amplifier's own load is not what makes it one: with no antenna wired beyond it, its
    // output is as real.
    test('is there with nothing wired to its antenna ports', () async {
      final at = await ampShack();
      await cat.setDesignated(kCategoryAntenna, at.yagi);
      await cat.removeNode(at.yagi);
      expect(cat.amplifierInLine()?.uuid, at.amp);
    });
  });

  // Waited on, a route only the amplifier's own keys could take would hold the pick on an antenna
  // nothing is going to connect.
  test('a pick behind another amplifier port is refused at once, and nothing is pressed', () async {
    final at = await ampShack();
    runOnFakeClock((async) async {
      final refused = <AntennaRouteRefused>[];
      cat.antennaRoutesRefused.listen(refused.add);
      await cat.setDesignated(kCategoryAntenna, at.dipole);
      await Future<void>.delayed(const Duration(milliseconds: 200));
      expect(refused, [(wanted: at.dipole, connected: at.vertical)]);
      expect(cat.designatedFor(kCategoryAntenna), at.vertical);
      expect(radioDriver.sessions.last.asked, isEmpty, reason: 'no half a route: the jack stays where it is');
      expect(ampDriver.sessions.last.keys, isEmpty);
    });
  });

  // A radio on one jack still listens on the amplifier's receive antenna: read as the transmit
  // one, a Beverage behind the amplifier would never show.
  test("an amplifier's receive antenna is the set's receive antenna", () async {
    final at = await ampShack();
    await cat.setDesignated(kCategoryAntenna, at.yagi);
    expect(cat.receiveAntennaInUse(), isNull, reason: 'receiving where it transmits');
    ampDriver.sessions.last
      ..receiveAntenna = 2
      ..report();
    expect(cat.receiveAntennaInUse(), at.dipole);
    expect(cat.antennaInUse(), at.yagi);
    expect(cat.resolveAddress('set:A/rx/antenna'), at.dipole);
  });

  // The radio's power is logged as the amplifier's only while it is connected: left for the operator
  // to connect at each launch, contacts go out as the bare radio's.
  test('an amplifier on the wiring is connected for it, as a switch beyond it is', () async {
    final at = await ampShack();
    final switchNode = await cat.addNode(typeKey: 'wired-switch-type', config: {'host': 'switch.local'});
    final amp = await cat.addNode(typeKey: 'wired-amp-type', config: {'host': 'other-amp.local'});
    await cat.updateNode(cat.nodeFor(at.amp)!.copyWith(config: {...cat.nodeFor(at.amp)!.config, 'portFeeds_1': ''}));
    Future<void> wire(String radioPort) async {
      final node = cat.nodeFor(amp.uuid)!;
      await cat.updateNode(node.copyWith(config: {...node.config, 'portFeeds_1': radioPort, 'antennaNode_2': '${switchNode.uuid}/switch:main/out:1'}));
      await pumpEventQueue();
    }

    await wire('${at.radio}/switch:ant/in:ANT1');
    expect(cat.antennaSwitchesInUse, {switchNode.uuid});
    expect(cat.stateFor(switchNode.uuid).status, EquipmentStatus.connected);
    expect(cat.stateFor(amp.uuid).status, EquipmentStatus.connected);
    // Out of the wiring, what the app connected it lets go.
    await wire('');
    expect(cat.stateFor(amp.uuid).status, EquipmentStatus.disconnected);

    // One the operator connected is theirs: closing its port may switch it off.
    await cat.connect(amp.uuid);
    await wire('${at.radio}/switch:ant/in:ANT1');
    await wire('');
    expect(cat.stateFor(amp.uuid).status, EquipmentStatus.connected);

    // And one they disconnected stays so, whatever the wiring does.
    await cat.disconnect(amp.uuid);
    await wire('${at.radio}/switch:ant/in:ANT1');
    expect(cat.stateFor(amp.uuid).status, EquipmentStatus.disconnected);
  });

  // Connected for being in use, then disconnected and connected again by the operator: still
  // counted as the app's, its port would be closed, and it switched off, on a change of radio.
  test('a Connect the operator presses makes an amplifier the app connected theirs', () async {
    final at = await ampShack();
    Future<void> wire(String radioPort) async {
      final node = cat.nodeFor(at.amp)!;
      await cat.updateNode(node.copyWith(config: {...node.config, 'portFeeds_1': radioPort}));
      await pumpEventQueue();
    }

    await wire('');
    await cat.disconnect(at.amp, byUser: false);
    await wire('${at.radio}/switch:ant/in:ANT1');
    expect(cat.stateFor(at.amp).status, EquipmentStatus.connected, reason: 'precondition: the app connected it');
    await cat.disconnect(at.amp);
    await cat.connect(at.amp);
    await wire('');
    expect(cat.stateFor(at.amp).status, EquipmentStatus.connected);
  });

  // Connecting an amplifier held on by its DTR line switches a kilowatt on, with nobody there.
  test('an amplifier held on by its DTR line waits for the operator', () async {
    final at = await ampShack();
    await cat.disconnect(at.amp, byUser: false);
    final node = cat.nodeFor(at.amp)!;
    await cat.updateNode(node.copyWith(config: {...node.config, 'dtrHigh': true, 'portFeeds_1': ''}));
    await cat.updateNode(node.copyWith(config: {...node.config, 'dtrHigh': true, 'portFeeds_1': '${at.radio}/switch:ant/in:ANT1'}));
    await pumpEventQueue();
    expect(cat.amplifiersInUse, {at.amp}, reason: 'still in the station, and in its row');
    await cat.reconnectDesignatedRadio();
    expect(cat.stateFor(at.radio).status, EquipmentStatus.connected);
    expect(cat.stateFor(at.amp).status, EquipmentStatus.disconnected);
    await cat.connect(at.amp);
    expect(cat.stateFor(at.amp).status, EquipmentStatus.connected);
  });

  // An amplifier that is off says nothing, and is no reason the switch beyond it cannot move:
  // read as a setting the app cannot make, it would leave every antenna behind it unroutable.
  test('a switch behind an amplifier that says nothing is still routed', () async {
    final at = await ampShack();
    final switchNode = await cat.addNode(typeKey: 'wired-switch-type', config: {'host': 'switch.local'});
    final loop = (await cat.addNode(typeKey: 'wired-antenna-type', name: 'Loop')).uuid;
    await cat.updateNode(switchNode.copyWith(config: {...switchNode.config, 'antennaNode_3': loop}));
    final amp = cat.nodeFor(at.amp)!;
    await cat.updateNode(amp.copyWith(config: {...amp.config, 'antennaNode_2': '${switchNode.uuid}/switch:main/out:1'}));
    await cat.connect(switchNode.uuid);
    await cat.disconnect(at.amp);
    await pumpEventQueue();
    await cat.setDesignated(kCategoryAntenna, loop);
    expect(switchDriver.sessions.last.asked, ['1->3']);
    expect(radioDriver.sessions.last.asked, ['ANT1']);
  });

  // The amplifier transmits on one port and receives on another through the same input: held as
  // one setting, its receive antenna would conflict with its transmit one and never be offered.
  test("an amplifier's receive antenna is offered on a radio that receives apart", () async {
    final at = await ampShack(separate: true);
    await cat.setDesignated(kCategoryAntenna, at.yagi);
    ampDriver.sessions.last
      ..receiveAntenna = 2
      ..report();
    expect(cat.receiveAntennaInUse(), at.dipole);
    expect(cat.receiveAntennasReachable(), contains(at.dipole));
  });

  /// [shack] with a tower rotator turning the yagi and the dipole, as its editor saves them, and
  /// the vertical and the loop on no rotator.
  Future<({String radio, String yagi, String dipole, String vertical, String tower})> rotatedShack({bool separate = false}) async {
    final at = await shack(separate: separate);
    final tower = await cat.addNode(typeKey: 'wired-rotator-type', name: 'Tower', config: {'host': 'tower.local'});
    await cat.updateNode(
      tower.copyWith(
        config: {
          ...tower.config,
          rotatorAntennasConfigKey: [at.yagi, at.dipole],
        },
      ),
    );
    await pumpEventQueue();
    return (radio: at.radio, yagi: at.yagi, dipole: at.dipole, vertical: at.vertical, tower: tower.uuid);
  }

  // A set aims with the rotator under the antenna it is on: the first rotator listed, or the one
  // a set last used, turns a mast the set is not transmitting from.
  test("a set's rotator is the one turning its antenna, and none on an antenna nothing turns", () async {
    final at = await rotatedShack();
    final scene = CatRotatorSource(cat);
    expect(cat.rotatorInUse(), isNull, reason: 'the vertical is on no rotator');
    expect(scene.resolve(null), isNull, reason: 'not the only rotator there is: the set is on no rotator');
    expect(cat.resolveAddress('set:A/rotator'), isNull);

    await cat.setDesignated(kCategoryAntenna, at.dipole);
    expect(cat.rotatorInUse(), at.tower);
    expect(scene.resolve(null), at.tower);
    expect(cat.resolveAddress('set:A/rotator'), at.tower);

    switchDriver.sessions.last
      ..on = '1'
      ..report();
    await pumpEventQueue();
    expect(cat.rotatorInUse(), at.tower, reason: 'the yagi, moved to by hand on the switch, is on the same mast');
    await cat.setDesignated(kCategoryAntenna, at.vertical);
    expect(cat.rotatorInUse(), isNull);
  });

  // A station that says nothing of what turns its antennas would otherwise have a rotator panel
  // naming no rotator aim at nothing at all.
  test("with no antenna on a rotator, a scene's rotator is the station's first", () async {
    await shack();
    final tower = await cat.addNode(typeKey: 'wired-rotator-type', name: 'Tower', config: {'host': 'tower.local'});
    expect(cat.rotationsDescribed, isFalse);
    expect(CatRotatorSource(cat).resolve(null), tower.uuid);
  });

  // The rotator under the set's antenna is what a turn command needs at hand; one the set moved
  // away from holds a connection, and a controller's client slot, for nothing.
  test('the rotator in use is connected and listed with the switches, and let go when the antenna leaves it', () async {
    final at = await rotatedShack();
    expect(cat.antennaEquipmentInUse.contains(at.tower), isFalse);
    expect(cat.stateFor(at.tower).status, isNot(EquipmentStatus.connected));

    await cat.setDesignated(kCategoryAntenna, at.dipole);
    await pumpEventQueue();
    expect(cat.antennaEquipmentInUse, containsAll([at.tower]));
    expect(cat.antennaSwitchesInUse.contains(at.tower), isFalse, reason: 'a rotator is no switch to route through');
    expect(cat.stateFor(at.tower).status, EquipmentStatus.connected);

    await cat.setDesignated(kCategoryAntenna, at.vertical);
    await pumpEventQueue();
    expect(cat.stateFor(at.tower).status, EquipmentStatus.disconnected);
  });

  // One mast turns once: an antenna listed on a second rotator is that rotator's, or two rotators
  // would each claim to aim it. The list is the station's, never the rotator's own setting.
  group('an antenna or port connected elsewhere already', () {
    Map<String, String> wired(String uuid) => cat.wiringFormValues(cat.nodeFor(uuid)!);
    Future<void> set(String uuid, String key, String value) {
      final node = cat.nodeFor(uuid)!;
      return cat.updateNode(node.copyWith(config: {...node.config, ...wired(uuid), key: value}));
    }

    List<String> taken(String uuid, String key, String value, [Map<String, dynamic> form = const {}]) => [
      for (final edge in cat.edgesTakenBy(cat.nodeFor(uuid)!, key, value, {...wired(uuid), ...form})) '$edge',
    ];

    test('is named before it moves, and what the field itself held is not', () async {
      final s = await shack();
      final jacks = '${s.radio}/switch:ant', port = '${s.switcher}/switch:main';
      expect(taken(s.switcher, 'antennaNode_3', s.loop), isEmpty, reason: 'on nothing yet');
      expect(taken(s.switcher, 'antennaNode_1', s.yagi), isEmpty, reason: 'where it already is');
      expect(taken(s.switcher, 'antennaNode_1', s.loop), isEmpty, reason: 'the field shows what it replaces');
      expect(taken(s.switcher, 'antennaNode_3', s.vertical), ['$jacks/in:ANT2 ← ${s.vertical}'], reason: "on the radio's own jack");
      expect(taken(s.switcher, 'antennaNode_3', s.yagi), ['$port/in:1 ← ${s.yagi}'], reason: 'on another port of the same switch');
      expect(taken(s.radio, 'antennaNode_ANT2', '$port/out:1'), ['$jacks/in:ANT1 ← $port/out:1'], reason: "the switch's radio port is on the other jack");
      expect(taken(s.switcher, 'portFeeds_1', '$jacks/in:ANT2'), ['$jacks/in:ANT2 ← ${s.vertical}'], reason: 'the jack has an antenna on it');
    });

    // The trap: an edit not saved yet (another field fails its check) read from the stored wiring.
    test("is read from the editor's own fields before the stored ones", () async {
      final s = await shack();
      expect(taken(s.switcher, 'antennaNode_3', s.yagi, {'antennaNode_1': ''}), isEmpty);
      expect(taken(s.switcher, 'antennaNode_3', s.loop, {'antennaNode_4': s.loop}), hasLength(1));
    });

    test('leaves where it was when it is saved here', () async {
      final s = await shack();
      await set(s.switcher, 'antennaNode_3', s.vertical);
      expect(wired(s.radio), isNot(contains('antennaNode_ANT2')));
      expect(wired(s.switcher), containsPair('antennaNode_3', s.vertical));
      await set(s.radio, 'antennaNode_ANT2', '${s.switcher}/switch:main/out:1');
      expect(wired(s.radio), {'antennaNode_ANT2': '${s.switcher}/switch:main/out:1'}, reason: 'the switch feeds the one jack');
    });

    // The trap: every save writes all the editor's fields, so a rename would take a shared antenna
    // (a splitter, set up before anything asked) off its other port.
    test('stays on both ports it was stored on until one is edited', () async {
      final s = await shack();
      final blob = jsonDecode((await SharedPreferences.getInstance()).getString('stationEquipment')!) as Map<String, dynamic>;
      (blob['wiring'] as List).add({'port': '${s.switcher}/switch:main/in:3', 'fedBy': s.vertical});
      await load(blob);
      final node = cat.nodeFor(s.switcher)!;
      await cat.updateNode(node.copyWith(name: 'Tower', config: {...node.config, ...wired(s.switcher)}));
      expect(wired(s.switcher), containsPair('antennaNode_3', s.vertical));
      expect(wired(s.radio), containsPair('antennaNode_ANT2', s.vertical));
    });

    // The trap: what changed read from the stored wiring, where the pick reads as nothing changed.
    test('picked again where a field already has it, leaves the other port it was stored on', () async {
      final s = await shack();
      final port = '${s.switcher}/switch:main', jacks = '${s.radio}/switch:ant';
      final blob = jsonDecode((await SharedPreferences.getInstance()).getString('stationEquipment')!) as Map<String, dynamic>;
      (blob['wiring'] as List)
        ..clear()
        ..addAll([
          {'port': '$port/in:3', 'fedBy': s.yagi},
          {'port': '$port/in:4', 'fedBy': s.yagi},
          {'port': '$jacks/in:ANT1', 'fedBy': '$port/out:1'},
          {'port': '$jacks/in:ANT2', 'fedBy': '$port/out:1'},
        ]);
      // As the editor saves it: the fields of its own that the move empties, empty.
      Future<void> pick(String key, String value, [Map<String, String> emptied = const {}]) {
        final node = cat.nodeFor(s.switcher)!;
        return cat.updateNode(node.copyWith(config: {...node.config, ...wired(s.switcher), key: value, ...emptied}), picked: {key});
      }

      await load(blob);
      expect(taken(s.switcher, 'antennaNode_3', s.yagi), ['$port/in:4 ← ${s.yagi}']);
      await pick('antennaNode_3', s.yagi, {'antennaNode_4': ''});
      expect(wired(s.switcher), {'antennaNode_3': s.yagi, 'portFeeds_1': '$jacks/in:ANT2'});
      await pick('portFeeds_1', '$jacks/in:ANT1');
      expect(wired(s.radio), {'antennaNode_ANT1': '$port/out:1'}, reason: 'off the jack the field showed');
    });

    // The trap: settings older than the wiring list, read in at load, moved as an edit is.
    test("stays on both ports when a switch's older settings have it on two", () async {
      await load({
        'version': 4,
        'nodes': {
          'yagi': {'typeKey': 'wired-antenna-type', 'name': 'Yagi', 'config': <String, dynamic>{}},
          'sw': {
            'typeKey': 'wired-switch-type',
            'name': 'Switch',
            'config': {'host': 'switch.local', 'antennaNode_1': 'yagi', 'antennaNode_3': 'yagi'},
          },
        },
      });
      expect(wired('sw'), {'antennaNode_1': 'yagi', 'antennaNode_3': 'yagi'});
    });

    test('names the rotator that loses an antenna, from either end', () async {
      final s = await shack();
      final first = await cat.addNode(typeKey: 'wired-rotator-type'), second = await cat.addNode(typeKey: 'wired-rotator-type');
      await cat.updateNode(
        first.copyWith(
          config: {
            ...first.config,
            rotatorAntennasConfigKey: [s.yagi],
          },
        ),
      );
      expect(cat.rotationsTakenBy(cat.nodeFor(second.uuid)!, rotatorAntennasConfigKey, [s.yagi, s.dipole]), {s.yagi: first.uuid});
      expect(cat.rotationsTakenBy(cat.nodeFor(first.uuid)!, rotatorAntennasConfigKey, [s.yagi]), isEmpty);
      expect(cat.rotationsTakenBy(cat.nodeFor(s.yagi)!, antennaRotatorConfigKey, second.uuid), {s.yagi: first.uuid});
      expect(cat.rotationsTakenBy(cat.nodeFor(s.yagi)!, antennaRotatorConfigKey, ''), isEmpty, reason: 'taken off, not moved');
    });
  });

  test("an antenna listed on another rotator moves to it, kept as the station's, and goes with what is removed", () async {
    final at = await rotatedShack();
    final mast = await cat.addNode(typeKey: 'wired-rotator-type', name: 'Mast', config: {'host': 'mast.local'});
    await cat.updateNode(
      mast.copyWith(
        config: {
          ...mast.config,
          rotatorAntennasConfigKey: [at.yagi],
        },
      ),
    );
    expect(cat.rotatorTurning(at.yagi), mast.uuid);
    expect(cat.antennasTurnedBy(at.tower), [at.dipole]);
    expect(cat.nodeFor(mast.uuid)!.config.containsKey(rotatorAntennasConfigKey), isFalse);
    expect(cat.rotationFormValues(cat.nodeFor(mast.uuid)!), {
      rotatorAntennasConfigKey: [at.yagi],
    });

    final saved = jsonDecode((await SharedPreferences.getInstance()).getString('stationEquipment')!) as Map<String, dynamic>;
    await load(saved);
    expect(cat.rotatorTurning(at.yagi), mast.uuid);
    expect(cat.rotatorTurning(at.dipole), at.tower);

    await cat.removeNode(at.dipole);
    expect(cat.antennasTurnedBy(at.tower), isEmpty, reason: 'an antenna removed is on no rotator');
    Future<void> list(List<String> antennas) async {
      final node = cat.nodeFor(mast.uuid)!;
      await cat.updateNode(node.copyWith(config: {...node.config, rotatorAntennasConfigKey: antennas}));
    }

    await list([at.yagi, at.vertical]);
    expect(cat.rotatorTurning(at.vertical), mast.uuid);
    await list([at.yagi]);
    expect(cat.rotatorTurning(at.vertical), isNull, reason: 'an antenna taken off the list is on no rotator');
    await cat.removeNode(mast.uuid);
    expect(cat.rotationsDescribed, isFalse, reason: 'a rotator removed turns nothing');
  });

  // Turning a mast ahead of switching to its antenna is the operator's own connection: let go
  // when the set steps off it again, the rotator stops answering a panel aimed at it, and a
  // controller that resets when its port opens is reset at every step.
  test('a rotator the operator connected is left connected when the set moves off its antenna', () async {
    final at = await rotatedShack();
    await cat.connect(at.tower);
    await pumpEventQueue();
    await cat.setDesignated(kCategoryAntenna, at.dipole);
    await pumpEventQueue();
    await cat.setDesignated(kCategoryAntenna, at.vertical);
    await pumpEventQueue();
    expect(cat.stateFor(at.tower).status, EquipmentStatus.connected);
  });

  // A rotatable receive loop is what the operator aims while listening: read from the transmit
  // antenna alone, the set would have no rotator and the loop's would never be connected.
  test("a set's rotator is the one turning its receive antenna where none turns its transmit one", () async {
    final at = await rotatedShack(separate: true);
    await cat.setDesignated(kCategoryAntenna, at.vertical);
    await cat.setDesignated(kSlotReceiveAntenna, at.yagi);
    await pumpEventQueue();
    expect(cat.receiveAntennaInUse(), at.yagi);
    expect(cat.rotatorInUse(), at.tower);
    expect(cat.antennaEquipmentInUse, contains(at.tower));
  });

  // A set on a peer's radio has no switches in use; its rotator, read from the antenna picked for
  // that radio, would be connected and listed under a radio that is not this station's.
  test("a set on a peer's radio has no rotator in use", () async {
    final at = await rotatedShack();
    await cat.setRadio1(PeerRadio(PeerRadioSelection(deviceId: 'remote-device', radioId: 'remote-rig', radioName: 'Remote')));
    await cat.setDesignated(kCategoryAntenna, at.dipole);
    await pumpEventQueue();
    expect(cat.antennaInUse(), at.dipole, reason: 'the pick stands for the peer radio');
    expect(cat.antennaEquipmentInUse, isNot(contains(at.tower)));
  });

  // An entry naming equipment that did not load, or a rotator now something else, would keep a
  // panel naming no rotator aimed at a ghost instead of the station's first rotator.
  test('rotations naming equipment that is gone, or is no rotator, name nothing', () async {
    await load({
      'version': 4,
      'nodes': {
        'yagi': {'typeKey': 'wired-antenna-type', 'name': 'Yagi', 'config': <String, dynamic>{}},
        'loop': {'typeKey': 'wired-antenna-type', 'name': 'Loop', 'config': <String, dynamic>{}},
        'sw': {
          'typeKey': 'wired-switch-type',
          'name': 'Switch',
          'config': {'host': 'switch.local'},
        },
        'rot': {
          'typeKey': 'wired-rotator-type',
          'name': 'Rotator',
          'config': {'host': 'rot.local'},
        },
      },
      'rotations': {'yagi': 'sw', 'loop': 'gone'},
    });
    expect(cat.rotationsDescribed, isFalse);
    expect(cat.rotatorTurning('yagi'), isNull);
    expect(CatRotatorSource(cat).resolve(null), 'rot');
    await cat.setDesignated(kCategoryAntenna, 'yagi');
    final saved = jsonDecode((await SharedPreferences.getInstance()).getString('stationEquipment')!) as Map<String, dynamic>;
    expect(saved['rotations'], {'yagi': 'sw'}, reason: 'an entry naming what did not load is dropped');
  });

  // An edit the keychain refuses is not saved: rotations it changed, left changed, would aim the
  // set with a list the station does not have, and the next save would write it.
  test("a rotator edit that fails to save leaves the antennas it turns as they were", () async {
    await load({
      'version': 4,
      'nodes': {
        'yagi': {'typeKey': 'wired-antenna-type', 'name': 'Yagi', 'config': <String, dynamic>{}},
        'rot': {
          'typeKey': 'wired-rotator-type',
          'name': 'Rotator',
          'config': {'host': 'rot.local'},
        },
      },
      'rotations': {'yagi': 'rot'},
    }, true);
    final rot = cat.nodeFor('rot')!;
    await expectLater(cat.updateNode(rot.copyWith(config: {...rot.config, 'password': 'secret', rotatorAntennasConfigKey: <String>[]})), throwsA(anything));
    expect(cat.rotatorTurning('yagi'), 'rot');
  });
}
