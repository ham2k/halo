// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The smallest CatService that reports a CONNECTED radio, for tests about
// behaviour that keys off connection state rather than about CAT itself.
//
// A real CatService only ever reaches `connected` through hardware, so a
// widget test of anything gated on it needs a transport that says yes.
// Deliberately minimal: no command recording, no gated/refusing variants, and
// the radio speaks only as a test scripts it ([FakeRadio.reports], a VFO
// reading with nothing behind it, or straight into [FakeRadio.sinks]) —
// cat_vfo_wiring_test.dart owns the rest, and owns testing the CAT layer. This exists so a caller can write
// `services.cat.stateFor(...)` is connected and get on with its own subject.

import 'dart:async';
import 'dart:typed_data';

import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat/transport.dart';
import 'package:ham2k_logger/services/radio_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';

class _AlwaysOpenConnection implements EquipmentConnection {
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

class _AlwaysConnectingTransport extends EquipmentTransport {
  @override
  String get key => 'fake';
  @override
  Future<EquipmentConnection> connect(Map<String, dynamic> target, {required CatCancelToken cancel}) async => _AlwaysOpenConnection();
}

class _SilentSession implements TransceiverSession {
  @override
  void handleData(Uint8List chunk) {}
  @override
  void startUpdates() {}
  @override
  void stopUpdates() {}
  @override
  void setFrequency(double freqKHz) {}
  @override
  void setMode(String mode) {}
  @override
  void setPower(num watts) {}
  @override
  Duration? get expectedUpdateInterval => null;
  @override
  void teardown() {}
}

class _SilentDriver extends EquipmentDriver {
  final FakeRadio owner;

  _SilentDriver(this.owner);

  @override
  String get key => 'fake-driver';
  @override
  String get name => 'Fake Radio';
  @override
  int get receiveAudioChannels => owner.carriesAudio ? 2 : 0;
  @override
  int get talkAudioChannels => owner.carriesAudio ? 1 : 0;
  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) {
    owner._sinks.add(sink);
    return owner.session?.call() ?? _SilentSession();
  }
}

EquipmentRegistry _fakeRegistry(FakeRadio owner) {
  final transport = _AlwaysConnectingTransport();
  return EquipmentRegistry(
    models: [
      EquipmentModel(
        key: 'fake',
        category: kCategoryTransceiver,
        name: () => 'Fake Radio',
        variants: [EquipmentVariant(key: 'fake-type', driver: _SilentDriver(owner), transport: transport)],
      ),
    ],
    transports: {'fake': transport},
  );
}

/// The fake radio's own end: the CatService that reaches it, and a way to
/// speak as the radio.
class FakeRadio {
  FakeRadio({this.session, this.carriesAudio = false});

  /// The session a connected node gets, for a test about something only
  /// some radios do. The silent one without it.
  final TransceiverSession Function()? session;

  /// Whether its sessions carry the radio's audio themselves, both ways, as a network radio's do.
  final bool carriesAudio;

  /// One per session the driver was asked for — a connected node's.
  final _sinks = <EquipmentSink>[];

  /// Where each session reports, to speak as the radio beyond [reports].
  List<EquipmentSink> get sinks => List.unmodifiable(_sinks);

  late final EquipmentRegistry _registry = _fakeRegistry(this);

  /// A CatService over a transport that always connects. Nothing is connected
  /// yet — call [connectFakeRadio1] for that.
  /// [staleAfter] shortens the silence that marks a connected radio stale,
  /// for a test that waits it out.
  CatService catService(SettingsService settings, RadioService radio, {Duration staleAfter = catStaleAfter}) =>
      CatService(settings, radio: radio, registry: _registry, staleAfter: staleAfter);

  /// Every connected session reports [freqKHz] and [mode], the way a radio's
  /// status stream does — the one path a reading takes into CatService, which
  /// notifies for a reading that moves the VFO.
  void reports({double? freqKHz, String? mode}) {
    for (final sink in _sinks) {
      sink.report(VfoReading(freqKHz: freqKHz, mode: mode));
    }
  }
}

/// A CatService over a transport that always connects. Nothing is connected
/// yet — call [connectFakeRadio1] for that.
CatService fakeCatService(SettingsService settings, RadioService radio) => FakeRadio().catService(settings, radio);

/// Adds a fake transceiver to [cat], connects it, and makes it `radio1` — the
/// state a feature gated on "a radio is connected" is waiting for.
Future<void> connectFakeRadio1(CatService cat) async {
  final node = await cat.addNode(typeKey: 'fake-type', config: {'host': 'radio.local'});
  await cat.connect(node.uuid);
  await cat.setRadio1(LocalRadio(node.uuid));
}
