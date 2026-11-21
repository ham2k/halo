// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A Flex as a scope for another radio, through the station: listed with the SDRs, asked for by a
// band scope or picked by a position, and drawn with a slice of HaLo's own station that follows
// that radio. The scene, the panel calls and the station must agree on which slice draws and for
// which radio, or a pane shows one radio's band under another's dial.

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/cat/capability.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/drivers/flexradio_driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat/spectrum.dart';
import 'package:ham2k_logger/services/cat/transport.dart';
import 'package:ham2k_logger/services/extension_wiring.dart' show equipmentChoices;
import 'package:ham2k_logger/services/panel_radio_service.dart';
import 'package:ham2k_logger/services/radio_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/operation/panel_scene/cat_spectrum_source.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Connection implements EquipmentConnection {
  /// [room]: how many more slices the radio says it can open as it connects; null for nothing said.
  _Connection({int? room}) {
    if (room != null) _data.add(Uint8List.fromList(utf8.encode('S0|radio slices=$room\n')));
  }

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
    await _data.close();
  }
}

class _Link extends EquipmentTransport {
  @override
  String get key => 'fake-link';

  /// A network link's own fields: what a slice takes from its radio rather than holding as its own.
  @override
  List<Map<String, dynamic>> configElements({Map<String, dynamic> overrides = const {}, Map<String, dynamic> restrictions = const {}}) => const [
    {'type': 'field', 'key': 'host'},
    {'type': 'field', 'key': 'port'},
  ];

  /// Held until completed, when set: a connect still under way.
  Completer<void>? gate;

  /// How many more slices the Flex says it can open: none, so the slices the station has are what
  /// a follower takes, unless a test gives it room.
  int? room = 0;

  @override
  Future<EquipmentConnection> connect(Map<String, dynamic> target, {required CatCancelToken cancel}) async {
    await gate?.future;
    return _Connection(room: room);
  }
}

/// A radio on 20 m that says so as it connects.
class _Radio implements TransceiverSession {
  final EquipmentSink sink;
  _Radio(this.sink);
  @override
  void startUpdates() => sink.report(const VfoReading(freqKHz: 14074, mode: 'USB'));
  @override
  void handleData(Uint8List chunk) {}
  @override
  void stopUpdates() {}
  @override
  void teardown() {}
  @override
  Duration? get expectedUpdateInterval => null;
  @override
  void setFrequency(double freqKHz) {}
  @override
  void setMode(String mode) {}
  @override
  void setPower(num watts) {}
}

/// A radio with a scope of its own, counting the settings sent to it.
class _ScopedRadio extends _Radio implements SpectrumSession {
  final requests = <SpectrumRequest>[];
  _ScopedRadio(super.sink);
  @override
  String? get spectrumUnavailable => null;
  @override
  SpectrumCapabilities get spectrumCapabilities => const SpectrumCapabilities(spansHz: [50000], refMinDb: 0, refMaxDb: 1, refStepDb: 1);
  @override
  void startSpectrum() {}
  @override
  void stopSpectrum() {}
  @override
  bool setSpectrum(SpectrumRequest request) {
    requests.add(request);
    return true;
  }
}

class _RadioDriver extends EquipmentDriver {
  final bool scoped;
  final sessions = <_Radio>[];
  _RadioDriver({this.scoped = false});
  @override
  String get key => scoped ? 'scoped-radio' : 'left-radio';
  @override
  String get name => 'Left';
  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) {
    final session = scoped ? _ScopedRadio(sink) : _Radio(sink);
    sessions.add(session);
    return session;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late CatService cat;
  late SettingsService settings;
  late _Link link;
  late _RadioDriver scopedDriver;
  const scope = 'flex-a/scope:follow';

  Map<String, dynamic> own(String letter) => {
    'typeKey': 'fake-flex',
    'name': 'Shack Flex',
    'config': {'host': '192.0.2.1', 'port': 4992, flexOwnSliceConfigKey: letter},
  };

  /// The station: a Flex with slice A followed for another program and HaLo's own A and B, and
  /// Left and Right, with set A logging on [logsOn] and set B on [setB], and [kept] the positions of
  /// radios no set works: radio → slots.
  Future<void> station({String logsOn = 'left', String? setB, Map<String, Map<String, dynamic>> kept = const {}}) async {
    SharedPreferences.setMockInitialValues({
      'stationEquipment': jsonEncode({
        'version': 4,
        'nodes': {
          'flex-a': {
            'typeKey': 'fake-flex',
            'name': 'Shack Flex',
            'config': {'host': '192.0.2.1', 'port': 4992, 'slice': '0'},
          },
          'flex-a/rx:own-A': own('A'),
          'flex-a/rx:own-B': own('B'),
          'left': {'typeKey': 'left-type', 'name': 'Left'},
          'right': {'typeKey': 'left-type', 'name': 'Right'},
          'scoped': {'typeKey': 'scoped-type', 'name': 'Scoped'},
        },
        'positions': {
          'a': {
            'radio': {'local': logsOn},
            'slots': <String, dynamic>{},
          },
          if (setB != null)
            'b': {
              'radio': {'local': setB},
              'slots': <String, dynamic>{},
            },
          for (final MapEntry(key: radio, value: slots) in kept.entries)
            'kept-$radio': {
              'radio': {'local': radio},
              'slots': slots,
            },
        },
        'sets': {'A': 'a', if (setB != null) 'B': 'b'},
      }),
    });
    final prefs = await SharedPreferences.getInstance();
    settings = SettingsService(prefs);
    link = _Link();
    scopedDriver = _RadioDriver(scoped: true);
    cat = CatService(
      settings,
      radio: RadioService(prefs, writeDelay: Duration.zero),
      reconnectDelay: Duration.zero,
      registry: EquipmentRegistry(
        models: [
          EquipmentModel(
            key: 'fake-flex',
            category: kCategoryTransceiver,
            name: () => 'Fake Flex',
            variants: [EquipmentVariant(key: 'fake-flex', driver: const FlexRadioDriver(), transport: link)],
          ),
          EquipmentModel(
            key: 'left',
            category: kCategoryTransceiver,
            name: () => 'Left',
            variants: [EquipmentVariant(key: 'left-type', driver: _RadioDriver(), transport: link)],
          ),
          EquipmentModel(
            key: 'scoped',
            category: kCategoryTransceiver,
            name: () => 'Scoped',
            variants: [EquipmentVariant(key: 'scoped-type', driver: scopedDriver, transport: link)],
          ),
        ],
        transports: {link.key: link},
      ),
    );
    addTearDown(cat.dispose);
  }

  Future<void> settle() async {
    for (var i = 0; i < 5; i++) {
      await pumpEventQueue();
    }
  }

  test('a Flex is a scope by its own name, where SDR receivers are', () async {
    await station();
    expect(cat.flexFollowScopeOf('flex-a'), scope);
    expect(cat.isFlexFollowScope(scope), isTrue);
    expect(cat.isFlexFollowScope('flex-a'), isFalse, reason: 'the device is its slice A, a radio, and no scope for another');
    expect(cat.isFlexFollowScope('left/scope:follow'), isFalse);
    expect(equipmentChoices(cat, 'scope', sdrs: true), [
      {'label': 'Shack Flex', 'value': scope},
    ]);
    expect(equipmentChoices(cat, 'scope', sdrs: false), isEmpty);
  });

  test("a band scope's ask has the highest free slice follow its radio, and the scene and panel draw that slice for it", () async {
    await station();
    await settings.setExperimentEnabled('fall', true);
    final scene = CatSpectrumSource(cat, settings: settings);
    expect(scene.scopeWhyNot(scope, 'left'), t.settings.station.spectrumWaiting, reason: 'no slice follows before a display asks');
    expect(scene.resolveScope(scope, 'left'), isNull);
    await cat.connect('left');
    final display = Object();
    scene.followScope(scope, display, 'left');
    await settle();
    // B before A: A is the slice a station opens first, the one an operator is likeliest to log on.
    expect(cat.scopeNodeFor(scope, 'left'), 'flex-a/rx:own-B');
    expect(scene.resolveScope(scope, 'left'), 'flex-a/rx:own-B');
    expect(scene.scopeWhyNot(scope, 'left'), isNull);
    expect(cat.radioDrawnBy('flex-a/rx:own-B'), 'left', reason: "the dial marker, readings and clicks are Left's");
    expect(scene.vfoHz('flex-a/rx:own-B'), 14074000);
    expect(cat.stateFor('flex-a/rx:own-B').status, EquipmentStatus.connected, reason: 'taken, it is connected to follow');
    final panel = PanelRadioService(cat, RadioService(await SharedPreferences.getInstance(), writeDelay: Duration.zero), sdrEnabled: () => true);
    expect(panel.readFor('left', scope: scope)['spectrum'], isNotNull);
    expect(
      scene.scopeWhyNot(scope, 'right'),
      t.settings.station.spectrumWaiting,
      reason: "Left's slice is never shown under another dial: Right waits for one of its own",
    );
    // Drawn through its own Flex, a slice could be the one taken to follow it, and fall silent.
    expect(scene.scopeWhyNot(scope, 'flex-a/rx:own-A'), t.settings.station.spectrumFlexOwnSlice);
  });

  // Band panes on set A's radio and on set B's, through the same Flex: with one slice for the Flex,
  // it follows whichever pane asked last and the other pane draws nothing; and a slice one follower
  // holds, taken by the other, would be pulled back and forth between the two dials.
  test("panes of two radios through one Flex each have a slice following their own radio", () async {
    await station(setB: 'right');
    await settings.setExperimentEnabled('fall', true);
    await cat.connect('left');
    await cat.connect('right');
    final scene = CatSpectrumSource(cat, settings: settings);
    scene.followScope(scope, Object(), 'left');
    scene.followScope(scope, Object(), 'right');
    await settle();
    final forLeft = cat.scopeNodeFor(scope, 'left'), forRight = cat.scopeNodeFor(scope, 'right');
    expect({forLeft, forRight}, {'flex-a/rx:own-A', 'flex-a/rx:own-B'}, reason: 'a slice each, never the same one');
    expect((scene.scopeWhyNot(scope, 'left'), scene.scopeWhyNot(scope, 'right')), (null, null));
    expect(
      (cat.radioDrawnBy(forLeft!), cat.radioDrawnBy(forRight!)),
      ('left', 'right'),
      reason: "each pane's dial marker, readings and clicks are its own radio's",
    );
    final panel = PanelRadioService(cat, RadioService(await SharedPreferences.getInstance(), writeDelay: Duration.zero), sdrEnabled: () => true);
    expect(panel.readFor('right', scope: scope)['spectrum'], isNotNull);
    expect(panel.readFor('left', scope: scope)['spectrum'], isNotNull);
  });

  test("a panel reads a Flex still taking its slice as waiting, so the band scope that takes it is shown", () async {
    await station();
    await settings.setExperimentEnabled('fall', true);
    final panel = PanelRadioService(cat, RadioService(await SharedPreferences.getInstance(), writeDelay: Duration.zero), sdrEnabled: () => true);
    await cat.connect('left');
    await settle();
    expect((panel.readFor('left', scope: scope)['spectrum'] as Map?)?['problem'], t.settings.station.spectrumWaiting);
  });

  test("a position's pick has a slice follow its radio while it is connected, and only where SDR receivers are", () async {
    await station();
    await cat.setDesignated(kCapabilityScope, scope);
    await cat.connect('left');
    await settle();
    expect(cat.scopeNodeFor(scope, 'left'), isNull, reason: 'with SDR receivers off, no slice is taken');
    expect(cat.spectrumNodeFor('left'), 'left');
    await settings.setExperimentEnabled('fall', true);
    // Settled at the station's next change, as a radio's next report would.
    await cat.disconnect('left');
    await cat.connect('left');
    await settle();
    expect(cat.spectrumNodeFor('left'), 'flex-a/rx:own-B');
    expect(cat.linkedRadioFor(scope), 'left');
  });

  // A scope follows one dial: set A's offered to set B would draw one radio's band under the other's.
  // A Flex offered for one of its own slices would draw it through another slice of the same radio.
  test("a position is offered each Flex's scope, but not set A's for set B, nor a Flex for its own slice", () async {
    await station(setB: 'right');
    expect(cat.scopePicksFor('right', radio: 'right').flexes, [(value: scope, label: 'Shack Flex')]);
    expect(cat.scopePicksFor('flex-a/rx:own-A', radio: 'flex-a/rx:own-A').flexes, isEmpty, reason: 'its own slice');
    await cat.setDesignated(kCapabilityScope, scope);
    expect(cat.scopePicksFor('left').flexes, hasLength(1), reason: "set A's own pick stays on its list");
    expect(cat.scopePicksFor('right', radio: 'right').flexes, isEmpty, reason: "set A's");
  });

  // Retuned to follow another radio, a slice a set logs on would move the operator's own radio.
  test('a slice a position logs on is never the one that follows', () async {
    await station(setB: 'flex-a/rx:own-B');
    await settings.setExperimentEnabled('fall', true);
    await cat.connect('left');
    CatSpectrumSource(cat, settings: settings).followScope(scope, Object(), 'left');
    await settle();
    expect(cat.scopeNodeFor(scope, 'left'), 'flex-a/rx:own-A');
  });

  // Kept for when a set works it again, a retired radio's pick would hold a muted slice for nothing,
  // and a slice once logged on would never be free again.
  test("only the radios the sets work count: a kept position's pick holds no slice, and its slice is free", () async {
    await station(
      kept: {
        'right': {kCapabilityScope: scope},
      },
    );
    await settings.setExperimentEnabled('fall', true);
    await cat.connect('right');
    await cat.connect('left');
    await settle();
    expect(cat.scopeNodeFor(scope, 'right'), isNull);
    expect(cat.flexPickProblem('right'), isNull, reason: 'it keeps its own scope, and says nothing of a Flex it does not use');
    // Set A's pick of the same Flex: the slice follows Left, and is never Right's picture.
    await cat.setDesignated(kCapabilityScope, scope);
    await settle();
    expect(cat.spectrumNodeFor('left'), 'flex-a/rx:own-B');
    expect(cat.spectrumNodeFor('right'), 'right');

    await station(kept: {'flex-a/rx:own-B': <String, dynamic>{}});
    await settings.setExperimentEnabled('fall', true);
    await cat.connect('left');
    CatSpectrumSource(cat, settings: settings).followScope(scope, Object(), 'left');
    await settle();
    expect(cat.scopeNodeFor(scope, 'left'), 'flex-a/rx:own-B');
  });

  // Connected to follow, a slice the operator Disconnected would have their Disconnect undone; and
  // opening another connects HaLo's station, undoing it too.
  test('a slice the operator Disconnected is never taken, nor another opened past it', () async {
    await station();
    await settings.setExperimentEnabled('fall', true);
    await cat.connect('flex-a/rx:own-B');
    await cat.disconnect('flex-a/rx:own-B');
    await cat.connect('left');
    CatSpectrumSource(cat, settings: settings).followScope(scope, Object(), 'left');
    await settle();
    expect(cat.scopeNodeFor(scope, 'left'), 'flex-a/rx:own-A');
    expect(cat.stateFor('flex-a/rx:own-B').status, isNot(EquipmentStatus.connected));
    final entries = cat.entriesOf('flex-a');
    await cat.disconnect('flex-a/rx:own-A');
    await settle();
    expect(cat.scopeNodeFor(scope, 'left'), isNull);
    expect(cat.stateFor('flex-a/rx:own-A').status, isNot(EquipmentStatus.connected));
    expect(cat.entriesOf('flex-a'), entries, reason: 'no slice opened');
    expect(cat.scopeWhyNot(scope, 'left'), t.settings.station.spectrumFlexSliceDisconnected, reason: 'their Disconnect, not a radio out of slices');
  });

  // Read as no spectrum, a pane shown only for a radio with one would hide as its slice connects,
  // give back its ask, and have the slice let go.
  test('a panel reads a slice taken but still connecting as waiting', () async {
    await station();
    await settings.setExperimentEnabled('fall', true);
    await cat.connect('left');
    link.gate = Completer();
    CatSpectrumSource(cat, settings: settings).followScope(scope, Object(), 'left');
    await settle();
    final panel = PanelRadioService(cat, RadioService(await SharedPreferences.getInstance(), writeDelay: Duration.zero), sdrEnabled: () => true);
    expect((panel.readFor('left', scope: scope)['spectrum'] as Map?)?['problem'], t.settings.station.spectrumWaiting);
    link.gate!.complete();
    await settle();
    expect(cat.scopeNodeFor(scope, 'left'), 'flex-a/rx:own-B');
  });

  // Followed, the Flex would take another of its slices, mute it and tune it, for a pane that draws nothing.
  test("a Flex's own slice drawn through that Flex asks it for nothing", () async {
    await station();
    await settings.setExperimentEnabled('fall', true);
    await cat.connect('left');
    CatSpectrumSource(cat, settings: settings).followScope(scope, Object(), 'flex-a/rx:own-A');
    await settle();
    expect(cat.scopeNodeFor(scope, 'left'), isNull);
    expect(cat.linkedRadioFor(scope), isNull);
  });

  // Taken again as the radios go down one by one, a slice would be muted after it was handed back.
  test('as the app quits, the slice is handed back and none taken again', () async {
    await station();
    await cat.setDesignated(kCapabilityScope, scope);
    await settings.setExperimentEnabled('fall', true);
    await cat.connect('left');
    CatSpectrumSource(cat, settings: settings).followScope(scope, Object(), 'left');
    await settle();
    expect(cat.scopeNodeFor(scope, 'left'), 'flex-a/rx:own-B');
    await cat.shutdown();
    await settle();
    expect(cat.scopeNodeFor(scope, 'left'), isNull);
    await cat.connect('left');
    await settle();
    expect(cat.scopeNodeFor(scope, 'left'), isNull);
  });

  // Falling back to the radio's own scope, or to none, the pane would say nothing of the Flex the
  // operator picked, nor why it draws nothing; and the radio's own scope would stream for nothing.
  test("a set's radio that picked a Flex with no slice for it says why, and draws and sets nothing of its own", () async {
    await station(logsOn: 'scoped');
    await settings.setExperimentEnabled('fall', true);
    await cat.setDesignated(kCapabilityScope, scope);
    for (final own in ['flex-a/rx:own-A', 'flex-a/rx:own-B']) {
      await cat.connect(own);
      await cat.disconnect(own);
    }
    await cat.connect('scoped');
    await settle();
    final scene = CatSpectrumSource(cat, settings: settings);
    // Drawn as the Flex's scope, not the radio: a pane subscribed to nothing while it said why would
    // otherwise keep that subscription once the radio's own scope, or a slice, could draw.
    expect(scene.resolve('scoped'), scope);
    expect(scene.problem(scope), t.settings.station.spectrumFlexSliceDisconnected);
    expect(await scene.frames(scope, Object()).isEmpty, isTrue);
    expect(scene.vfoHz(scope), 14074000, reason: "the dial marker is the radio's");
    final panel = PanelRadioService(cat, RadioService(await SharedPreferences.getInstance(), writeDelay: Duration.zero), sdrEnabled: () => true);
    expect((panel.readFor('scoped')['spectrum'] as Map?)?['problem'], t.settings.station.spectrumFlexSliceDisconnected);
    expect(panel.setSpectrum({'id': 'scoped', 'spanHz': 50000})['reason'], 'disconnected');
    expect((scopedDriver.sessions.single as _ScopedRadio).requests, isEmpty, reason: "its own scope is not the picture its panes show");
    await cat.setDesignated(kCapabilityScope, null);
    expect(scene.resolve('scoped'), 'scoped', reason: 'the Flex unpicked, the radio draws its own again');
    await cat.setDesignated(kCapabilityScope, scope);
    await settings.setExperimentEnabled('fall', false);
    expect(scene.resolve('scoped'), 'scoped', reason: 'with SDR receivers off, the radio is as it always was');
  });

  // Read back as a node id, the pick names no node of the station's and is dropped: the operator's
  // Flex would be gone from their Spectrum From line at the next launch.
  test("a position's Flex pick is kept through a reload", () async {
    await station();
    await cat.setDesignated(kCapabilityScope, scope);
    await settle();
    final again = CatService(
      settings,
      radio: RadioService(await SharedPreferences.getInstance(), writeDelay: Duration.zero),
      registry: cat.registry,
    );
    addTearDown(again.dispose);
    expect(again.designatedFor(kCapabilityScope), scope);
  });

  // Taken apart entry by entry, the Flex would have its follower take each free slice as the one
  // before goes, and open one at the end: an entry the removal never sees, left on the station.
  test('a Flex being removed takes and opens no slice on the way', () async {
    await station();
    await settings.setExperimentEnabled('fall', true);
    await cat.setDesignated(kCapabilityScope, scope);
    await cat.connect('left');
    await settle();
    expect(cat.scopeNodeFor(scope, 'left'), 'flex-a/rx:own-B');
    final seen = <String?>{};
    void look() => seen.add(cat.scopeNodeFor(scope, 'left'));
    cat.addListener(look);
    await cat.removeNode('flex-a');
    await settle();
    cat.removeListener(look);
    expect(seen.whereType<String>(), isEmpty, reason: 'let go before anything was removed');
    expect(cat.nodes.map((node) => node.uuid).where((id) => id.startsWith('flex-a')), isEmpty);
  });

  // Linked by a pick that holds no slice, the Flex would follow a radio no set works for a pane that
  // asked for another, and that radio's panes would show the slice.
  test("a kept position's pick links the Flex to no radio: a pane's ask is what it follows", () async {
    await station(
      kept: {
        'right': {kCapabilityScope: scope},
      },
    );
    await settings.setExperimentEnabled('fall', true);
    await cat.connect('right');
    await cat.connect('left');
    CatSpectrumSource(cat, settings: settings).followScope(scope, Object(), 'left');
    await settle();
    expect(cat.linkedRadioFor(scope), 'left');
    expect(cat.scopeWhyNot(scope, 'left'), isNull);
    expect(cat.spectrumNodeFor('right'), 'right');
  });
}
