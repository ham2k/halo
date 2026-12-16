// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An SDR receiver in the station: which radio's spectrum it draws, and when
// it is connected. An rtl_tcp server streams for as long as a client holds
// it and serves one client at a time, so an SDR connected while nothing
// draws it is megabytes a second of waste and another program locked out.

import 'dart:async';
import 'dart:convert';
import 'dart:io' show SocketException;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/cat/auto_connect_guard.dart';
import 'package:ham2k_logger/services/cat/capability.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/drivers/sdr_spectrum.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat/spectrum.dart';
import 'package:ham2k_logger/services/cat/transport.dart';
import 'package:ham2k_logger/services/cat/transports/sdr_usb_transport.dart' show SdrUsbTransport;
import 'package:ham2k_logger/services/extension_wiring.dart' show equipmentChoices;
import 'package:ham2k_logger/services/panel_radio_service.dart';
import 'package:ham2k_logger/services/radio_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/operation/panel_scene/cat_spectrum_source.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
    await _data.close();
  }
}

/// A receiver on this computer's USB, as far as the connect path can tell:
/// only the transport's key says so.
class _UsbTransport extends _Transport {
  @override
  String get key => SdrUsbTransport.transportKey;
}

class _Transport extends EquipmentTransport {
  int connects = 0;
  final opened = <_Connection>[];

  /// Held until completed, when set: a connect still under way.
  Completer<void>? gate;
  bool refuse = false;
  @override
  String get key => 'fake';
  @override
  Future<EquipmentConnection> connect(Map<String, dynamic> target, {required CatCancelToken cancel}) async {
    connects++;
    await gate?.future;
    if (refuse) throw const SocketException('Connection refused');
    final connection = _Connection();
    opened.add(connection);
    return connection;
  }
}

/// A radio that reports [khz] on connect.
class _Radio implements TransceiverSession {
  final EquipmentSink sink;
  final double khz;
  _Radio(this.sink, this.khz);
  @override
  void startUpdates() => sink.report(VfoReading(freqKHz: khz, mode: 'USB'));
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

class _RadioDriver extends EquipmentDriver {
  final double khz;
  _RadioDriver(this.khz);
  @override
  String get key => 'radio-$khz';
  @override
  String get name => 'Radio';
  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) => _Radio(sink, khz);
}

class _Sdr implements IqSession {
  final EquipmentSink sink;
  final Map<String, dynamic> config;
  _Sdr(this.sink, this.config);

  /// Who hears its IQ, while anyone does.
  IqListener? iq;
  @override
  void Function()? listenIq(IqListener listener) {
    iq = listener;
    return () => iq = null;
  }

  @override
  String? get spectrumUnavailable => null;
  @override
  SpectrumCapabilities get spectrumCapabilities => const SpectrumCapabilities(spansHz: [1], refMinDb: 0, refMaxDb: 1, refStepDb: 1);
  @override
  void startSpectrum() {}
  @override
  void stopSpectrum() {}
  @override
  bool setSpectrum(SpectrumRequest request) => true;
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

class _SdrDriver extends EquipmentDriver {
  final sessions = <_Sdr>[];
  @override
  String get key => 'sdr';
  @override
  String get name => 'SDR';
  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) {
    final session = _Sdr(sink, config);
    sessions.add(session);
    return session;
  }
}

const _release = Duration(milliseconds: 20);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late CatService cat;
  late RadioService radio;
  late SettingsService settings;
  late SharedPreferences prefs;
  late _Transport transport;
  late _UsbTransport usbTransport;
  late _SdrDriver sdrDriver;

  CatService build({Duration sdrRetryDelay = const Duration(minutes: 5)}) {
    transport = _Transport();
    usbTransport = _UsbTransport();
    sdrDriver = _SdrDriver();
    final cat = CatService(
      settings = SettingsService(prefs),
      radio: radio,
      registry: EquipmentRegistry(
        models: [
          EquipmentModel(
            key: 'left',
            category: kCategoryTransceiver,
            name: () => 'Left',
            variants: [EquipmentVariant(key: 'left-type', driver: _RadioDriver(14074), transport: transport)],
          ),
          EquipmentModel(
            key: 'right',
            category: kCategoryTransceiver,
            name: () => 'Right',
            variants: [EquipmentVariant(key: 'right-type', driver: _RadioDriver(7030), transport: transport)],
          ),
          EquipmentModel(
            key: 'sdr',
            category: kCategorySdr,
            name: () => 'SDR',
            variants: [EquipmentVariant(key: 'sdr-type', driver: sdrDriver, transport: transport)],
          ),
          EquipmentModel(
            key: 'usb-sdr',
            category: kCategorySdr,
            name: () => 'USB SDR',
            variants: [EquipmentVariant(key: 'usb-sdr-type', driver: sdrDriver, transport: usbTransport)],
          ),
        ],
        transports: {'fake': transport, SdrUsbTransport.transportKey: usbTransport},
      ),
      reconnectDelay: Duration.zero,
      idleRetryFirst: const Duration(minutes: 5),
      sdrIdleRelease: _release,
      sdrRetryDelay: sdrRetryDelay,
    );
    addTearDown(cat.dispose);
    return cat;
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    radio = RadioService(prefs, writeDelay: Duration.zero);
    addTearDown(radio.dispose);
    cat = build();
  });

  Future<void> settle() async {
    for (var i = 0; i < 5; i++) {
      await Future<void>.delayed(Duration.zero);
    }
  }

  test('an SDR added is the scope of the radio in use, and stays its scope when another radio is picked', () async {
    // The scope is a pick of the radio's position, as its antenna is: an SDR
    // on one rig's IF tap shows that rig's band whichever rig is Main.
    final left = (await cat.addNode(typeKey: 'left-type', name: 'Left', config: const {})).uuid;
    final right = (await cat.addNode(typeKey: 'right-type', name: 'Right', config: const {})).uuid;
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    // The newest radio is Main.
    expect(cat.spectrumNodeFor(right), sdr);
    expect(cat.spectrumNodeFor(left), left, reason: 'a radio with no SDR keeps its own scope');

    await cat.setRadio1(LocalRadio(left));
    expect(cat.spectrumNodeFor(right), sdr);
    expect(cat.spectrumNodeFor(left), left);
    expect(cat.linkedRadioFor(sdr), right);

    // Picked for Left too, it follows the radio set A logs from.
    await cat.setDesignated(kCapabilityScope, sdr);
    expect(cat.spectrumNodeFor(left), sdr);
    expect(cat.linkedRadioFor(sdr), left);
    await cat.setDesignated(kCapabilityScope, null);
    expect(cat.spectrumNodeFor(left), left, reason: "None is the radio's own scope");
  });

  test("with SDR receivers off, a linked SDR stands in for the radio's scope neither in the panel nor in readRadio", () async {
    final left = (await cat.addNode(typeKey: 'left-type', name: 'Left', config: const {})).uuid;
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    await cat.connect(left);
    await settle();
    final scene = CatSpectrumSource(cat, settings: settings);
    final panel = PanelRadioService(cat, radio, sdrEnabled: () => settings.experimentEnabled('fall'));
    var changed = 0;
    scene.changes.addListener(() => changed++);
    // Left has no scope of its own, so its spectrum reads null; the SDR's,
    // not yet connected, reads as a wait. Gating one path and not the other
    // would have a panel set one scope while its control draws another.
    expect(scene.resolve(left), left);
    expect(panel.read(left)['spectrum'], isNull);

    // The source the dock built before the toggle: a gate it captured then
    // would keep drawing Left while the panel reads and sets the SDR.
    await settings.setExperimentEnabled('fall', true);
    expect(changed, greaterThan(0), reason: 'the control re-resolves only when told to');
    expect(scene.resolve(left), sdr);
    expect(panel.read(left)['spectrum'], isNotNull);
  });

  test('an SDR added with no radio in use is no radio\'s scope', () async {
    // "No radio" has no spectrum for it to stand in for: a pick there would
    // be saved and never draw anything.
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    expect(cat.designatedFor(kCapabilityScope), isNull);
    final left = (await cat.addNode(typeKey: 'left-type', name: 'Left', config: const {})).uuid;
    expect(cat.spectrumNodeFor(left), left);
    expect(cat.linkedRadioFor(sdr), isNull);
  });

  test('under SO2R one SDR is never both radios\' scope, and survives a trip through an older build', () async {
    // It follows one dial: as both radios' scope, the other radio would draw
    // the wrong band under its own.
    await settings.setExperimentEnabled('so2r', true);
    final left = (await cat.addNode(typeKey: 'left-type', name: 'Left', config: const {})).uuid;
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    final right = (await cat.addNode(typeKey: 'right-type', name: 'Right', config: const {})).uuid;
    await cat.setRadio1(LocalRadio(left));
    await cat.setRadio2(right);
    expect(cat.spectrumNodeFor(left), sdr);

    await cat.setDesignated(kCapabilityScope, sdr, radio: right);
    expect(cat.spectrumNodeFor(right), right, reason: "refused: it is set A's");
    // Set A taking set B's leaves set B its own scope.
    await cat.setDesignated(kCapabilityScope, null);
    await cat.setDesignated(kCapabilityScope, sdr, radio: right);
    expect(cat.spectrumNodeFor(right), sdr);
    await cat.setDesignated(kCapabilityScope, sdr);
    expect(cat.spectrumNodeFor(left), sdr);
    expect(cat.spectrumNodeFor(right), right);
    expect(cat.linkedRadioFor(sdr), left);

    // An older build reads the SDR's own setting, and saves without the
    // positions: the link comes back from that.
    final saved = jsonDecode(prefs.getString('stationEquipment')!) as Map<String, dynamic>;
    expect(((saved['nodes'] as Map)[sdr] as Map)['config'], containsPair('sdrRadio', left));
    await prefs.setString(
      'stationEquipment',
      jsonEncode(
        {...saved, 'version': 3}
          ..remove('positions')
          ..remove('sets'),
      ),
    );
    cat = build();
    expect(cat.spectrumNodeFor(left), sdr);
    expect(cat.nodeFor(sdr)!.config.containsKey('sdrRadio'), isFalse);
  });

  test('an SDR moved in an older build is moved here too, and one left alone keeps every radio that picked it', () async {
    // That build saves the scope picks this one wrote, and the SDR's own
    // setting beside them: where they disagree, the setting is the operator's
    // newer choice.
    Future<void> throughAnOlderBuild(String? relinkTo, String sdr, {String? mainThere}) async {
      final saved = jsonDecode(prefs.getString('stationEquipment')!) as Map<String, dynamic>;
      if (mainThere != null) saved['mainVfo'] = {'radio': mainThere};
      final nodes = {...saved['nodes'] as Map};
      if (relinkTo != null) {
        final record = {...nodes[sdr] as Map};
        nodes[sdr] = {
          ...record,
          'config': {...record['config'] as Map, 'sdrRadio': relinkTo},
        };
      }
      await prefs.setString(
        'stationEquipment',
        jsonEncode(
          {...saved, 'version': 3, 'nodes': nodes}
            ..remove('positions')
            ..remove('sets'),
        ),
      );
      cat = build();
    }

    final left = (await cat.addNode(typeKey: 'left-type', name: 'Left', config: const {})).uuid;
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    final right = (await cat.addNode(typeKey: 'right-type', name: 'Right', config: const {})).uuid;
    await cat.setDesignated(kCapabilityScope, sdr);
    await cat.setRadio1(LocalRadio(left));

    await throughAnOlderBuild(null, sdr);
    expect(cat.spectrumNodeFor(left), sdr);
    expect(cat.spectrumNodeFor(right), sdr, reason: 'the older build names one radio, and the other pick is not lost by it');

    // Only Main changed there: the setting still names a radio that picks
    // the SDR, so nothing moved, though it is no longer set A's.
    await throughAnOlderBuild(null, sdr, mainThere: right);
    expect(cat.radio1, LocalRadio(right));
    expect(cat.spectrumNodeFor(left), sdr);
    expect(cat.spectrumNodeFor(right), sdr);

    await cat.setDesignated(kCapabilityScope, null, radio: right);
    await throughAnOlderBuild(right, sdr);
    expect(cat.spectrumNodeFor(left), left);
    expect(cat.spectrumNodeFor(right), sdr, reason: "pointed there over the radio's own scope, which this build had picked");
    expect(cat.linkedRadioFor(sdr), right);

    // Nobody's scope here, and pointed at a radio whose own scope was picked.
    await cat.setDesignated(kCapabilityScope, null, radio: right);
    expect(cat.linkedRadioFor(sdr), isNull, reason: 'sanity');
    await throughAnOlderBuild(right, sdr);
    expect(cat.spectrumNodeFor(right), sdr);
  });

  test('a station stored before positions keeps each SDR on the radio it showed', () async {
    // Version 3 kept the link on the SDR: a radio's id, or "main" (also what
    // no link meant), which was whichever radio drove vfoA when stored.
    await prefs.setString(
      'stationEquipment',
      jsonEncode({
        'version': 3,
        'mainVfo': {'radio': 'right'},
        'nodes': {
          'left': {'typeKey': 'left-type', 'name': 'Left'},
          'right': {'typeKey': 'right-type', 'name': 'Right'},
          'on-left': {
            'typeKey': 'sdr-type',
            'name': 'On Left',
            'config': {'sdrRadio': 'left'},
          },
          'on-main': {'typeKey': 'sdr-type', 'name': 'On Main', 'config': <String, dynamic>{}},
          'also-left': {
            'typeKey': 'sdr-type',
            'name': 'Also Left',
            'config': {'sdrRadio': 'left'},
          },
        },
      }),
    );
    cat = build();
    expect(cat.spectrumNodeFor('left'), 'on-left', reason: 'the first SDR in station order took a radio two named');
    expect(cat.spectrumNodeFor('right'), 'on-main');
    expect(cat.linkedRadioFor('also-left'), isNull);
    expect(cat.nodeFor('on-left')!.config.containsKey('sdrRadio'), isFalse, reason: 'the position holds it now');
  });

  test('an SDR follows the radio whose position picked it, else the display that began asking last', () async {
    // One tuner. A display asking for another radio would otherwise retune the scope the operator
    // picked for theirs; and without an order among displays, the SDR would follow whichever came
    // first in a map, and a display leaving would not hand it back.
    final left = (await cat.addNode(typeKey: 'left-type', name: 'Left', config: const {})).uuid;
    final right = (await cat.addNode(typeKey: 'right-type', name: 'Right', config: const {})).uuid;
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    expect(cat.linkedRadioFor(sdr), right, reason: "the station's link: the radio whose position picked it");
    final (first, second) = (Object(), Object());
    cat.followSdr(sdr, first, left);
    expect(cat.linkedRadioFor(sdr), right, reason: "a display's ask does not take it from the station");
    await cat.setDesignated(kCapabilityScope, null, radio: right);
    expect(cat.linkedRadioFor(sdr), left, reason: 'picked by no position, it follows the display that asked');
    cat.followSdr(sdr, second, right);
    cat.followSdr(sdr, first, left);
    expect(cat.linkedRadioFor(sdr), right, reason: 'asking again for the same radio is no new ask');
    final other = (await cat.addNode(typeKey: 'left-type', name: 'Other', config: const {})).uuid;
    cat.followSdr(sdr, first, other);
    // Re-queued, a pane following the designated radio would take the SDR from the one shown last
    // whenever the operator changed radios.
    expect(cat.linkedRadioFor(sdr), right, reason: 'a display changing its radio keeps its place');
    cat.followSdr(sdr, first, left);
    cat.followSdr(sdr, second, null);
    expect(cat.linkedRadioFor(sdr), left, reason: 'the display before it takes over');
    cat.followSdr(sdr, first, null);
    expect(cat.linkedRadioFor(sdr), isNull, reason: 'and with none left, nothing');
    cat.followSdr(sdr, first, left);
    cat.followSdr(sdr, second, other);
    await cat.removeNode(other);
    expect(cat.linkedRadioFor(sdr), left, reason: 'a radio removed hands the SDR to the display before it');
  });

  // A display's ask lasts while it is seen. Stored as the SDR's link, an older build would move the
  // SDR to that radio, and this one's migration would make it the position's pick for good.
  test("a display's ask is not saved as the SDR's link", () async {
    final left = (await cat.addNode(typeKey: 'left-type', name: 'Left', config: const {})).uuid;
    await cat.setDesignated(kCapabilityScope, null);
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    await cat.setDesignated(kCapabilityScope, null);
    cat.followSdr(sdr, Object(), left);
    expect(cat.linkedRadioFor(sdr), left);
    await cat.updateNode(cat.nodeFor(sdr)!);
    final saved = jsonDecode(prefs.getString('stationEquipment')!) as Map<String, dynamic>;
    expect(((saved['nodes'] as Map)[sdr] as Map)['config'], containsPair('sdrRadio', 'none'));
  });

  test('an SDR no position picked follows the radio a display names, dial and all', () async {
    final left = (await cat.addNode(typeKey: 'left-type', name: 'Left', config: const {})).uuid;
    await cat.setDesignated(kCapabilityScope, null);
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    await cat.setDesignated(kCapabilityScope, null);
    expect(cat.linkedRadioFor(sdr), isNull);
    await cat.connect(sdr);
    await cat.connect(left);
    final sink = sdrDriver.sessions.single.sink as SdrSink;
    expect(sink.linkedVfoHz, isNull);
    cat.followSdr(sdr, Object(), left);
    expect(sink.linkedVfoHz, 14074000);
  });

  test('a band scope may draw a radio through an SDR, where SDRs are, and the scopes list offers it', () async {
    final left = (await cat.addNode(typeKey: 'left-type', name: 'Left', config: const {})).uuid;
    await cat.setDesignated(kCapabilityScope, null);
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    await cat.setDesignated(kCapabilityScope, null);
    final scene = CatSpectrumSource(cat, settings: settings);
    expect(scene.resolveScope(sdr, null), isNull, reason: 'with SDR receivers off there is no SDR to draw');
    await settings.setExperimentEnabled('fall', true);
    expect(scene.resolveScope(sdr, null), sdr);
    expect(scene.resolveScope(left, null), isNull, reason: 'a radio is no scope to draw another radio through');
    expect([for (final choice in equipmentChoices(cat, 'scope', sdrs: true)) choice['value']], [sdr]);
    expect(equipmentChoices(cat, 'scope', sdrs: false), isEmpty, reason: 'offered where SDRs are not, it would draw nothing');
    expect([for (final choice in equipmentChoices(cat, 'radio', sdrs: true)) choice['value']], [left]);
    // Named with no radio, the display shows radio1, and the SDR follows it.
    final display = Object();
    scene.followScope(sdr, display, null);
    expect(cat.linkedRadioFor(sdr), left);
    scene.leaveScope(sdr, display);
    expect(cat.linkedRadioFor(sdr), isNull);
    // A radio is not an SDR: asked to follow, it keeps following nothing.
    cat.followSdr(left, Object(), left);
    expect(cat.linkedRadioFor(left), isNull);
    // Drawn while the SDR follows another radio, a control's picture, dial marker and clicks would
    // be that radio's; named as no SDR, it would draw nothing with no word why.
    final right = (await cat.addNode(typeKey: 'right-type', name: 'Right', config: const {})).uuid;
    await cat.setDesignated(kCapabilityScope, sdr, radio: right);
    expect(scene.scopeWhyNot(sdr, right), isNull);
    expect(scene.scopeWhyNot(sdr, left), contains('Right'), reason: "the station's link holds it for Right");
    final radio1 = (cat.radio1 as LocalRadio).uuid;
    expect(scene.scopeWhyNot(sdr, null), scene.scopeWhyNot(sdr, radio1), reason: 'named with no radio, radio1');
    expect(scene.scopeWhyNot(left, left), isNotNull, reason: 'no SDR');
    // The operator's Disconnect hands Right its own scope back but leaves the station's link, which
    // alone would tell Left's pane the SDR is busy following Right.
    await cat.disconnect(sdr);
    expect(scene.scopeWhyNot(sdr, left), t.settings.station.spectrumSdrNotConnected);
    expect(scene.scopeWhyNot(sdr, right), t.settings.station.spectrumSdrNotConnected);
  });

  test("a radio read through an SDR answers the SDR's scope, and sets it", () async {
    // A pane drawing a radio through an SDR reads and sets the scope it draws: read through the
    // radio's own, its levels and span would be another scope's.
    final left = (await cat.addNode(typeKey: 'left-type', name: 'Left', config: const {})).uuid;
    await cat.setDesignated(kCapabilityScope, null);
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    await cat.setDesignated(kCapabilityScope, null);
    await settings.setExperimentEnabled('fall', true);
    await cat.connect(left);
    await cat.connect(sdr);
    await settle();
    final panel = PanelRadioService(cat, radio, sdrEnabled: () => settings.experimentEnabled('fall'));
    expect(panel.readFor(left)['spectrum'], isNull, reason: 'Left has no scope of its own');
    final through = panel.readFor(left, scope: sdr);
    expect(through['id'], left, reason: 'still the radio: what a pane tunes');
    expect(through['spectrum'], isNotNull);
    expect(panel.readFor(left, scope: left)['spectrum'], isNull, reason: 'a scope that is no SDR is none');
    expect(panel.setSpectrum({'id': left, 'scope': left, 'spanHz': 96000})['reason'], 'disconnected', reason: 'nor set as the radio\'s own');
    expect(panel.setSpectrum({'id': left, 'scope': 42, 'spanHz': 96000})['reason'], 'invalid');
    // Set with no display drawing it, the change would greet whichever display took the SDR next.
    expect(panel.setSpectrum({'id': left, 'scope': sdr, 'spanHz': 96000})['reason'], 'stopped', reason: 'drawn for nobody yet');
    cat.followSdr(sdr, Object(), left);
    final set = panel.setSpectrum({'id': left, 'scope': sdr, 'spanHz': 96000});
    expect(set['accepted'], isTrue, reason: '$set');
    // Answered with the radio's own read, a pane redrawing its controls from the answer would show
    // no scope, or another scope's span, straight after a set that took.
    expect((set['state'] as Map)['spectrum'], isNotNull, reason: "the state is the scope's it set");
    expect(panel.setSpectrum({'id': left, 'spanHz': 96000})['accepted'], isFalse, reason: 'without it, the radio\'s own scope, which it has not');
    // Read as no spectrum, a pane shown only for a radio with one would hide, and its reason with it.
    await cat.disconnect(sdr);
    expect((panel.readFor(left, scope: sdr)['spectrum'] as Map?)?['problem'], t.settings.station.spectrumSdrNotConnected);
    await cat.connect(sdr);
    await settle();
    // Read or set while the SDR follows another radio, a pane would move the picture drawn for it.
    final right = (await cat.addNode(typeKey: 'right-type', name: 'Right', config: const {})).uuid;
    await cat.setDesignated(kCapabilityScope, sdr, radio: right);
    expect(panel.readFor(left, scope: sdr)['spectrum'], isNull);
    expect(panel.setSpectrum({'id': left, 'selection': left, 'scope': sdr, 'spanHz': 48000})['reason'], 'disconnected');
  });

  test("the SDR reads its linked radio's dial through its sink", () async {
    final left = (await cat.addNode(typeKey: 'left-type', name: 'Left', config: const {})).uuid;
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    await cat.connect(sdr);
    final sink = sdrDriver.sessions.single.sink as SdrSink;
    expect(sink.linkedVfoHz, isNull, reason: 'the radio is not connected, so it has no dial to follow');
    await cat.connect(left);
    expect(sink.linkedVfoHz, 14074000);
  });

  test('a display connects the SDR, and it is let go a moment after the last one leaves', () async {
    await cat.addNode(typeKey: 'left-type', name: 'Left', config: const {});
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    expect(cat.stateFor(sdr).status, EquipmentStatus.disconnected, reason: 'nothing draws it yet');

    final display = cat.spectrumFrames(sdr).listen((_) {});
    await settle();
    expect(cat.stateFor(sdr).status, EquipmentStatus.connected);

    // A tab switched away and back costs nothing.
    await display.cancel();
    final again = cat.spectrumFrames(sdr).listen((_) {});
    await Future<void>.delayed(_release * 3);
    expect(cat.stateFor(sdr).status, EquipmentStatus.connected);
    expect(transport.connects, 1, reason: 'the second display found it still connected');

    await again.cancel();
    await Future<void>.delayed(_release * 3);
    expect(cat.stateFor(sdr).status, EquipmentStatus.disconnected);

    // Letting go is not the operator's Disconnect: the next display connects it again.
    final later = cat.spectrumFrames(sdr).listen((_) {});
    await settle();
    expect(cat.stateFor(sdr).status, EquipmentStatus.connected);
    await later.cancel();
  });

  // A skimmer reads the band through the SDR as a display draws it: one that
  // did not hold the SDR connected would read until the idle release, and
  // one left on the session a reconnect replaced would read nothing after.
  test('an IQ listener connects the SDR and hears its IQ, through a reconnect, and lets it go when it leaves', () async {
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    final heard = <int>[];
    final stop = cat.listenIq(sdr, (iq, rate, centerHz) => heard.add(centerHz));
    await settle();
    expect(cat.stateFor(sdr).status, EquipmentStatus.connected);
    expect(cat.hearsIq(sdr), isTrue);
    sdrDriver.sessions.last.iq!(Float32List(4), 48000, 7030000);
    expect(heard, [7030000]);

    await cat.disconnect(sdr, byUser: false);
    await settle();
    expect(sdrDriver.sessions, hasLength(2));
    expect(cat.hearsIq(sdr), isTrue);
    expect(sdrDriver.sessions.first.iq, isNull, reason: 'let go of the session that went');
    sdrDriver.sessions.last.iq!(Float32List(4), 48000, 14070000);
    expect(heard, [7030000, 14070000]);

    stop();
    await Future<void>.delayed(_release * 3);
    expect(cat.stateFor(sdr).status, EquipmentStatus.disconnected);
    expect(cat.hearsIq(sdr), isFalse);
  });

  test('a display that leaves while the SDR is still connecting does not leave it connected', () async {
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    final display = cat.spectrumFrames(sdr).listen((_) {});
    await Future<void>.microtask(() {});
    await display.cancel();
    await Future<void>.delayed(_release * 3);
    expect(cat.stateFor(sdr).status, EquipmentStatus.disconnected, reason: 'held open, the server streams to nobody and refuses every other client');
  });

  test('a display waiting through a release gets the SDR back', () async {
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    final display = cat.spectrumFrames(sdr).listen((_) {});
    await settle();
    await cat.disconnect(sdr, byUser: false);
    await settle();
    expect(cat.stateFor(sdr).status, EquipmentStatus.connected);
    await display.cancel();
  });

  test('an edit to a live SDR reaches it at once, without counting as a Disconnect', () async {
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    final display = cat.spectrumFrames(sdr).listen((_) {});
    await settle();
    await cat.updateNode(cat.nodeFor(sdr)!.copyWith(config: {sdrOffsetHzConfigKey: 125000000}));
    await settle();
    expect(cat.stateFor(sdr).status, EquipmentStatus.connected);
    expect(sdrDriver.sessions.last.config[sdrOffsetHzConfigKey], 125000000, reason: 'the setup is read when a session starts');
    await display.cancel();
  });

  test("the operator's Disconnect holds, and hands the radio back its own scope", () async {
    final left = (await cat.addNode(typeKey: 'left-type', name: 'Left', config: const {})).uuid;
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    await cat.connect(sdr);
    await cat.disconnect(sdr);
    expect(cat.spectrumNodeFor(left), left, reason: 'an SDR switched off would leave the radio with no picture at all');
    // A display already open on it is not a way back on.
    final display = cat.spectrumFrames(sdr).listen((_) {});
    await settle();
    expect(cat.stateFor(sdr).status, EquipmentStatus.disconnected);
    await display.cancel();

    await cat.connect(sdr);
    expect(cat.spectrumNodeFor(left), sdr);
  });

  test("the operator's Connect keeps it connected with nothing drawing it", () async {
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    await cat.connect(sdr);
    final display = cat.spectrumFrames(sdr).listen((_) {});
    await settle();
    await display.cancel();
    await Future<void>.delayed(_release * 3);
    expect(cat.stateFor(sdr).status, EquipmentStatus.connected, reason: 'let go, it reads as a dropped connection the operator just made');
  });

  test('a display that comes and goes as it connects starts one connect, not two', () async {
    transport.gate = Completer<void>();
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    // Within one frame, so each settles before the first connect has said
    // `connecting`: the status alone cannot tell them it is under way.
    final first = cat.spectrumFrames(sdr).listen((_) {});
    unawaited(first.cancel());
    final second = cat.spectrumFrames(sdr).listen((_) {});
    await settle();
    transport.gate!.complete();
    await settle();
    expect(transport.connects, 1, reason: 'the second supersedes the first, and the server takes one client');
    expect(cat.stateFor(sdr).status, EquipmentStatus.connected);
    await second.cancel();
  });

  test('an SDR connect leaves no crash mark to hold it at the next launch', () async {
    transport.gate = Completer<void>();
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    final display = cat.spectrumFrames(sdr).listen((_) {});
    await settle();
    expect(autoConnectMarks(prefs), isNot(contains(sdr)), reason: 'held, the SDR would say "auto-connect held" and no notice would name it');
    transport.gate!.complete();
    await display.cancel();
  });

  test('a USB SDR connect is marked while it runs, as a radio\'s is', () async {
    // Its open is a native call into libusb or SDRplay's service that can
    // wedge the process; unmarked, a display open at launch would open it
    // again, and wedge again, on every launch.
    usbTransport.gate = Completer<void>();
    final sdr = (await cat.addNode(typeKey: 'usb-sdr-type', name: 'USB SDR', config: const {})).uuid;
    final display = cat.spectrumFrames(sdr).listen((_) {});
    await settle();
    expect(autoConnectMarks(prefs), contains(sdr));
    usbTransport.gate!.complete();
    await settle();
    expect(autoConnectMarks(prefs), isNot(contains(sdr)), reason: 'a connect that returns leaves nothing behind');
    expect(cat.stateFor(sdr).status, EquipmentStatus.connected);
    await display.cancel();
  });

  test('a server that refuses is said to, not waited on forever', () async {
    transport.refuse = true;
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    final display = cat.spectrumFrames(sdr).listen((_) {});
    await settle();
    expect(cat.stateFor(sdr).status, EquipmentStatus.error);
    expect(cat.sdrConnectionProblem(sdr), isNot(t.settings.station.spectrumWaiting), reason: 'a wait would never end');
    await display.cancel();
  });

  test('a radio re-typed into an SDR is connected by the display that wants it', () async {
    final node = await cat.addNode(typeKey: 'left-type', name: 'Was a radio', config: const {});
    await cat.connect(node.uuid);
    await cat.updateNode(node.copyWith(typeKey: 'sdr-type'));
    final display = cat.spectrumFrames(node.uuid).listen((_) {});
    await settle();
    expect(cat.stateFor(node.uuid).status, EquipmentStatus.connected, reason: "a re-type into an SDR is not the operator's Disconnect");
    expect(sdrDriver.sessions, hasLength(1));
    await display.cancel();
  });

  test('an SDR whose stream can no longer be read loses its connection, and is not counted as switched off', () async {
    final left = (await cat.addNode(typeKey: 'left-type', name: 'Left', config: const {})).uuid;
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    final display = cat.spectrumFrames(sdr).listen((_) {});
    await settle();
    (sdrDriver.sessions.single.sink as SdrSink).dropConnection('out of step');
    await settle();
    expect(cat.stateFor(sdr).status, isNot(EquipmentStatus.connected), reason: 'held open, the server streams on into a session that reads none of it');
    expect(cat.spectrumNodeFor(left), sdr, reason: "not the operator's Disconnect: the display waits for it to come back");
    await display.cancel();
  });

  /// Until [done], on the real clock: a retry is a timer, which may run
  /// late but not early, so the deadline only stops a hang
  /// (docs/design/time.md §7).
  Future<void> until(bool Function() done) async {
    for (var i = 0; i < 5000 && !done(); i++) {
      await Future<void>.delayed(const Duration(milliseconds: 1));
    }
    expect(done(), isTrue);
  }

  test('why the last connection ended is shown while it is tried again, until a sweep is drawn', () async {
    cat = build(sdrRetryDelay: const Duration(milliseconds: 10));
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    final display = cat.spectrumFrames(sdr).listen((_) {});
    await settle();
    (sdrDriver.sessions.last.sink as SdrSink).dropConnection('No receiver attached');
    await settle();
    expect(cat.sdrConnectionProblem(sdr), 'No receiver attached', reason: 'a wait would never end, on a server that fails the same way each time');

    await until(() => cat.stateFor(sdr).status == EquipmentStatus.connected);
    expect(sdrDriver.sessions, hasLength(2));
    expect(cat.sdrConnectionProblem(sdr), 'No receiver attached', reason: 'connected is not drawing: forgotten here, it would flash a wait between tries');

    (sdrDriver.sessions.last.sink as SpectrumSink).reportSpectrum(
      SpectrumFrame(lowHz: 0, highHz: 1, levels: Float32List(4), floorDb: -100, ceilingDb: 0, atMillis: 0),
    );
    expect(cat.sdrConnectionProblem(sdr), isNull);

    // A connection that ends with nothing said.
    await transport.opened.last.close();
    await settle();
    expect(cat.sdrConnectionProblem(sdr), t.settings.station.spectrumSdrServerClosed);
    await display.cancel();
  });

  test('a failed connect is the reason shown through the next try, and a display that leaves forgets it', () async {
    cat = build(sdrRetryDelay: const Duration(milliseconds: 10));
    final sdr = (await cat.addNode(typeKey: 'sdr-type', name: 'SDR', config: const {})).uuid;
    final display = cat.spectrumFrames(sdr).listen((_) {});
    await settle();
    transport.refuse = true;
    (sdrDriver.sessions.last.sink as SdrSink).dropConnection('No receiver attached');
    await until(() => cat.stateFor(sdr).status == EquipmentStatus.error);
    final refused = cat.sdrConnectionProblem(sdr);
    expect(refused, isNot('No receiver attached'));

    // The next try, held mid-connect.
    transport
      ..refuse = false
      ..gate = Completer<void>();
    await until(() => cat.stateFor(sdr).status == EquipmentStatus.connecting);
    expect(cat.sdrConnectionProblem(sdr), refused, reason: 'the older drop is not the newest reason');

    await display.cancel();
    transport.gate!.complete();
    await settle();
    expect(cat.sdrConnectionProblem(sdr), isNot(refused), reason: 'a display opened later meets a fresh wait, not an old failure');
  });

  test('a radio is never connected or released by a display', () async {
    final left = (await cat.addNode(typeKey: 'left-type', name: 'Left', config: const {})).uuid;
    final display = cat.spectrumFrames(left).listen((_) {});
    await settle();
    expect(cat.stateFor(left).status, EquipmentStatus.disconnected);
    await cat.connect(left);
    await display.cancel();
    await Future<void>.delayed(_release * 3);
    expect(cat.stateFor(left).status, EquipmentStatus.connected);
  });
}
