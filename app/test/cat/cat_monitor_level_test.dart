// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Monitor slider's path through CatService: a radio's report lands on its
// state, and a drag reaches the radio coalesced — docs/design/cat.md § The
// transmit monitor.

import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat/transport.dart';
import 'package:ham2k_logger/services/settings_service.dart';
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
    if (_closed.isCompleted) return;
    _closed.complete();
    unawaited(_data.close());
  }
}

class _Session implements TransceiverSession, MonitorLevelSession {
  static _Session? last;
  final EquipmentSink sink;
  final sets = <double>[];
  _Session(this.sink) {
    last = this;
  }

  void report(double? level) => (sink as MonitorLevelSink).reportMonitorLevel(level);

  @override
  void setMonitorLevel(double level) => sets.add(level);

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

class _Driver extends EquipmentDriver {
  const _Driver();
  @override
  String get key => 'monitor-driver';
  @override
  String get name => 'Monitor Radio';
  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) => _Session(sink);
}

class _Transport extends EquipmentTransport {
  @override
  String get key => 'monitor';

  @override
  Future<EquipmentConnection> connect(Map<String, dynamic> target, {required CatCancelToken cancel}) async => _Connection();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late CatService cat;
  late EquipmentNode node;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final transport = _Transport();
    cat = CatService(
      SettingsService(await SharedPreferences.getInstance()),
      registry: EquipmentRegistry(
        models: [
          EquipmentModel(
            key: 'monitor-model',
            category: kCategoryTransceiver,
            name: () => 'Monitor Radio',
            variants: [EquipmentVariant(key: 'monitor-type', driver: const _Driver(), transport: transport)],
          ),
        ],
        transports: {'monitor': transport},
      ),
      reconnectDelay: Duration.zero,
    );
    node = await cat.addNode(typeKey: 'monitor-type', name: 'Bench Radio', config: {'host': 'radio.local'});
    await cat.connect(node.uuid);
    await pumpEventQueue();
  });

  tearDown(() => cat.dispose());

  test('a reported level is the radio\'s state, and null takes the slider away', () async {
    _Session.last!.report(0.4);
    expect(cat.stateFor(node.uuid).monitorLevel, 0.4);
    // Null is how a radio says the level means nothing in this mode (CW on
    // a radio whose sidetone CAT cannot reach); kept, it would leave a
    // slider that moves nothing anyone hears.
    _Session.last!.report(null);
    expect(cat.stateFor(node.uuid).monitorLevel, isNull);
  });

  test('a drag reaches the radio coalesced, its first step at once and its last always', () async {
    // Sent per frame, a drag queues dozens of sets on a radio that takes one
    // command at a time; dropped instead of held, the level the operator let
    // go at would never be sent.
    for (var i = 1; i <= 10; i++) {
      cat.setNodeMonitorLevel(node.uuid, i / 10);
    }
    expect(_Session.last!.sets, [0.1], reason: 'the first step is not held back');
    expect(cat.stateFor(node.uuid).monitorLevel, 1.0, reason: 'the thumb, drawn from the state, follows the drag between sets');

    // Real timers: a timer fires late, never early, so this only waits long
    // enough.
    await Future<void>.delayed(const Duration(milliseconds: 250));
    expect(_Session.last!.sets, [0.1, 1.0], reason: 'the steps between are dropped, the last is sent');
  });
}
