// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The RIT and XIT keys through CatService to the radio — docs/design/keyboard-shortcuts.md and
// docs/design/cat.md § RIT and XIT.

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show SizedBox;
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat/rit_xit_keys.dart';
import 'package:ham2k_logger/services/cat/transport.dart';
import 'package:ham2k_logger/services/midi/midi_station.dart';
import 'package:ham2k_logger/services/radio_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/status_bar_service.dart';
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

/// Takes every set as the radio's new state, as a radio that answers at once would.
class _Session implements TransceiverSession, RitXitSession {
  static _Session? last;
  final EquipmentSink sink;
  final sets = <RitXit>[];
  _Session(this.sink) {
    last = this;
  }

  void report(RitXit? ritXit) => (sink as RitXitSink).reportRitXit(ritXit);

  /// Set, the next set is refused instead of taken.
  bool refuseNext = false;

  @override
  void setRitXit(RitXit ritXit, {void Function()? refused}) {
    sets.add(ritXit);
    if (refuseNext) {
      refuseNext = false;
      refused?.call();
      return;
    }
    report(ritXit);
  }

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
  String get key => 'rit-driver';
  @override
  String get name => 'RIT Radio';
  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) => _Session(sink);
}

class _Transport extends EquipmentTransport {
  @override
  String get key => 'rit';

  @override
  Future<EquipmentConnection> connect(Map<String, dynamic> target, {required CatCancelToken cancel}) async => _Connection();
}

void main() {
  late CatService cat;
  late RadioService radio;
  late StatusBarService statusBar;
  late EquipmentNode node;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    statusBar = StatusBarService(prefs);
    radio = RadioService(prefs);
    final transport = _Transport();
    cat = CatService(
      SettingsService(prefs),
      radio: radio,
      registry: EquipmentRegistry(
        models: [
          EquipmentModel(
            key: 'rit-model',
            category: kCategoryTransceiver,
            name: () => 'RIT Radio',
            variants: [EquipmentVariant(key: 'rit-type', driver: const _Driver(), transport: transport)],
          ),
        ],
        transports: {'rit': transport},
      ),
      reconnectDelay: Duration.zero,
    );
    node = await cat.addNode(typeKey: 'rit-type', name: 'Bench Radio', config: {'host': 'radio.local'});
    await cat.connect(node.uuid);
    await pumpEventQueue();
  });

  tearDown(() => cat.dispose());

  /// Hears the keys as the Operation view does, for [radioUuid]; each key-down's answer goes in
  /// [taken].
  void listen(WidgetTester tester, String? Function() radioUuid, {List<bool>? taken}) {
    bool handler(KeyEvent event) {
      final took = onRitXitKey(event, cat: cat, statusBar: statusBar, radioUuid: radioUuid());
      if (event is KeyDownEvent && event.logicalKey != LogicalKeyboardKey.altLeft) taken?.add(took);
      return took;
    }

    HardwareKeyboard.instance.addHandler(handler);
    addTearDown(() => HardwareKeyboard.instance.removeHandler(handler));
  }

  Future<void> hold(WidgetTester tester, LogicalKeyboardKey key, {int repeats = 0}) async {
    await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
    await tester.sendKeyDownEvent(key);
    for (var i = 0; i < repeats; i++) {
      await tester.sendKeyRepeatEvent(key);
    }
    await tester.sendKeyUpEvent(key);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
  }

  // A switch thrown again on each repeat flickers on and off under a held key, landing wherever
  // the operator happened to let go; thrown again on release, one press would undo itself.
  testWidgets('a held switch is thrown once, and a held nudge steps once a repeat', (tester) async {
    await tester.pumpWidget(const SizedBox());
    listen(tester, () => node.uuid);
    _Session.last!.report(const RitXit(shared: true));
    await hold(tester, LogicalKeyboardKey.keyI, repeats: 3);
    expect(cat.stateFor(node.uuid).ritXit!.rit, isTrue);
    expect(_Session.last!.sets, hasLength(1));

    await hold(tester, LogicalKeyboardKey.bracketRight, repeats: 2);
    // No mode reported: the phone step.
    expect(cat.stateFor(node.uuid).ritXit!.ritHz, 150);
    await hold(tester, LogicalKeyboardKey.bracketLeft);
    expect(cat.stateFor(node.uuid).ritXit!.ritHz, 100);

    await hold(tester, LogicalKeyboardKey.keyC, repeats: 2);
    expect(cat.stateFor(node.uuid).ritXit, const RitXit(rit: true, shared: true));
  });

  testWidgets("a switch the radio's CAT cannot throw says so, and sends nothing", (tester) async {
    await tester.pumpWidget(const SizedBox());
    listen(tester, () => node.uuid);
    _Session.last!.report(const RitXit(shared: true, xitSwitches: false));
    await hold(tester, LogicalKeyboardKey.keyX);
    expect(_Session.last!.sets, isEmpty);
    expect(statusBar.items.map((m) => m.text), contains(t.operation.ritXitKeysFixedSwitch(clarifier: t.operation.layout.panels.radioXit)));
    await tester.pump(StatusBarService.completedDismissDelay);
  });

  // The keys, the panel and MIDI all set through changeNodeRitXit: the refusal is said there, so
  // none of them can leave the operator pressing a key the radio ignores.
  test('a set the radio refuses reaches the one handler', () {
    var refusals = 0;
    cat.onRitXitRefused = () => refusals++;
    _Session.last!.report(const RitXit(shared: true));
    _Session.last!.refuseNext = true;
    cat.changeNodeRitXit(node.uuid, (now) => now.copyWith(rit: true));
    expect(refusals, 1);
  });

  // A MIDI knob's set is built on the offset it holds while turning; sent whole, it would also send
  // the switches as they were when the turn began, throwing back a RIT the operator switched on at
  // the radio meanwhile.
  test('a MIDI knob sets the offsets and leaves the switches as the radio has them', () async {
    final prefs = await SharedPreferences.getInstance();
    final station = CatMidiStation(cat: cat, radio: RadioService(prefs), settings: SettingsService(prefs));
    expect(station.radioUuid('A'), node.uuid);
    _Session.last!.report(const RitXit(ritHz: 0, xitHz: 0, shared: true));
    final held = station.ritXit('A')!;
    _Session.last!.report(const RitXit(rit: true, shared: true));
    station.setRitXit('A', held.nudged(50));
    expect(cat.stateFor(node.uuid).ritXit, const RitXit(rit: true, ritHz: 50, xitHz: 50, shared: true));
  });

  // A Viewer's kiosk (docs/design/kiosk.md § What a viewer cannot move): the clarifiers move the
  // radio without going through the VFO, which is where a viewer's tuning is refused.
  for (final viewOnly in const [false, true]) {
    test(
      '${viewOnly ? 'a viewer moves' : 'a logger moves'} the clarifiers ${viewOnly ? 'from neither the panel nor' : 'from the panel and'} a MIDI knob',
      () async {
        final prefs = await SharedPreferences.getInstance();
        radio.viewOnly = () => viewOnly;
        _Session.last!.report(const RitXit(shared: true));
        cat.changeNodeRitXit(node.uuid, (now) => now.copyWith(rit: true));
        expect(_Session.last!.sets, hasLength(viewOnly ? 0 : 1));
        final station = CatMidiStation(cat: cat, radio: radio, settings: SettingsService(prefs));
        station.setRitXit('A', station.ritXit('A')!.nudged(50));
        expect(_Session.last!.sets, hasLength(viewOnly ? 0 : 2));
      },
    );
  }

  // Unclaimed, ⌥C would type into the logging field under it; claimed and silent, the operator
  // would never learn why their radio did not move.
  testWidgets('with no radio that reports its clarifiers, a press is taken and says why', (tester) async {
    await tester.pumpWidget(const SizedBox());
    final taken = <bool>[];
    listen(tester, () => node.uuid, taken: taken);
    await hold(tester, LogicalKeyboardKey.keyX);
    expect(taken, [true]);
    expect(_Session.last!.sets, isEmpty);
    expect(statusBar.items.map((m) => m.text), contains(t.operation.ritXitKeysNoRadio));
    await tester.pump(StatusBarService.completedDismissDelay);
  });
}
