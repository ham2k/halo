// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A Viewer kiosk leaves the station alone (docs/design/kiosk.md § What a
// viewer cannot move). The logging fields are off there, so the trap is
// everything else that reaches a radio: a tapped spot, the VFO keys, the RIT
// and XIT keys, the function keys, PTT, a pane's own dial or power button, a
// rotator's map, an extension's command. And the
// opposite one: a hold so wide that the display stops following the radio,
// or that a program or device the owner left working the station loses it.
//
// Every case runs in a Logger kiosk too, so a hold on anything in a kiosk,
// or a key that did nothing to begin with, does not pass.

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart' show CatService;
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat_server/cat_server_rig.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/midi/midi_station.dart' show CatMidiStation;
import 'package:ham2k_logger/services/panel_service.dart' show PanelDefinition, PanelSource;
import 'package:ham2k_logger/services/radio_service.dart' show VfoOrigin;
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/dock_host.dart';
import 'package:ham2k_logger/views/operation/extension_panel.dart';
import 'package:ham2k_logger/views/operation/panel_scene/cat_spectrum_source.dart';
import 'package:ham2k_logger/views/operation/radio/radio_panel.dart';
import 'package:ham2k_logger/views/operation/spots_panel.dart' show suggestedQsoFromSpot;
import 'package:ham2k_logger/views/operation_view.dart';
import 'package:material_ui/material_ui.dart';

import '../support/halo_test_support.dart';

/// Stands in for the `template` hook without booting a JS engine.
class _TemplateExtensions extends ExtensionService {
  @override
  bool get ready => true;

  @override
  Future<void> start() async {}

  @override
  Future<String?> renderTemplate(
    String template, {
    Map<String, dynamic>? operation,
    Map<String, dynamic>? qso,
    Map<String, dynamic>? next,
    int? qsoCount,
    Map<String, dynamic>? log,
    Map<String, dynamic>? keyer,
  }) async => template;
}

/// A station with a Radio B, noting the power sent to it.
class _PowerCat extends Fake implements CatService {
  _PowerCat(this.radio2, this.sent);

  @override
  final String? radio2;
  final List<num> sent;

  @override
  void setNodePower(String uuid, num watts) => sent.add(watts);
}

const _commander = ExtensionInfo(
  key: 'commander',
  file: 'commander.js',
  source: ExtensionSource.dev,
  core: true,
  name: 'commander',
  requiresRadioWrite: true,
  requiresRadioRaw: true,
);

void main() {
  late HaLoServices services;
  late String radioId;
  late String operationUuid;

  Future<void> station({required bool canLog, required String mode, required double freqKHz}) async {
    final harness = await makeHaLoServices(extensions: _TemplateExtensions());
    services = harness.services;
    final settings = harness.settings;
    await settings.setProfileOperatorCall(SettingsService.defaultProfileId, 'KI2D');
    await settings.recordOnboardingShown(OnboardingFlows.operationSheet);
    await settings.setCwMessage(1, 'CQ TEST');
    await settings.setSettingValue(SettingsService.radioGroup, 'pttKey', true);
    final node = await services.cat.addNode(
      typeKey: 'placeholder-radio',
      name: 'Bench Rig',
      config: {...placeholderRadioModel.variants.single.defaultConfig, 'placeholderMode': mode},
    );
    radioId = node.uuid;
    await services.cat.connect(radioId);
    addTearDown(() => services.cat.disconnect(radioId));
    services.radio.setVfo('vfoA', freq: freqKHz, mode: mode, origin: VfoOrigin.radio);
    operationUuid = (await services.operations.create(stationCall: 'KI2D')).uuid;
    await services.kiosk.start(pin: '2468', operationUuid: operationUuid, canLog: canLog);
  }

  for (final canLog in const [false, true]) {
    final who = canLog ? 'a logger' : 'a viewer';

    group(who, () {
      Future<void> open(WidgetTester tester, {String mode = 'CW', double freqKHz = 14030, Map<String, dynamic>? spot}) async {
        tester.view.physicalSize = const Size(1200, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);
        await tester.runAsync(() => station(canLog: canLog, mode: mode, freqKHz: freqKHz));
        await tester.pumpWidget(
          TranslationProvider(
            child: MaterialApp(
              home: OperationView(services: services, operationUuid: operationUuid, initialSuggestedQso: spot),
            ),
          ),
        );
        await tester.pumpAndSettle();
      }

      Future<void> unmount(WidgetTester tester) async {
        services.cat.stopKeying();
        await tester.pump(const Duration(seconds: 62));
        await tester.runAsync(() => services.cat.disconnect(radioId));
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 5));
      }

      testWidgets('a station picked from the spots', (tester) async {
        await open(
          tester,
          spot: suggestedQsoFromSpot({
            'their': {'call': 'N0DX'},
            'freq': 14050.0,
            'band': '20m',
            'mode': 'CW',
            'refs': const [],
          }),
        );
        expect(services.radio.vfoA.freq, canLog ? 14050 : 14030);
        await unmount(tester);
      });

      testWidgets('the VFO keys', (tester) async {
        await open(tester);
        await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
        await tester.pump();
        expect(services.radio.vfoA.freq, canLog ? isNot(14030) : 14030);
        expect(services.statusBar.items.any((item) => item.text == t.kiosk.notAvailable), !canLog);
        await unmount(tester);
      });

      // The bench radio reads no clarifiers, which is what a logger is told. That the radio's own
      // stay put is asked in cat_rit_xit_keys_test.dart, of one that has them.
      testWidgets('the RIT and XIT keys say why nothing moved', (tester) async {
        await open(tester);
        await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
        await tester.sendKeyEvent(LogicalKeyboardKey.keyX);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
        await tester.pump();
        final said = [for (final item in services.statusBar.items) item.text];
        expect(said, contains(canLog ? t.operation.ritXitKeysNoRadio : t.kiosk.notAvailable));
        expect(said, isNot(contains(canLog ? t.kiosk.notAvailable : t.operation.ritXitKeysNoRadio)));
        await unmount(tester);
      });

      testWidgets('a message key, and keyboard mode', (tester) async {
        await open(tester);
        await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
        await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
        await tester.pump();
        expect(services.cat.cwTyping.value, canLog ? isNotNull : isNull);
        services.cat.cwTyping.value?.finish();
        await tester.sendKeyEvent(LogicalKeyboardKey.f1);
        await tester.pump(const Duration(milliseconds: 100));
        expect(services.cat.cwProgress.value?.text, canLog ? 'CQ TEST' : isNull);
        // A key that does nothing and says nothing reads as a broken app.
        expect(services.statusBar.activeNotices.any((notice) => notice.text == t.kiosk.notAvailable), !canLog);
        await unmount(tester);
      });

      testWidgets('the PTT key', (tester) async {
        await open(tester, mode: 'USB', freqKHz: 14250);
        // Off any field: what is asked is whether the key reaches the radio.
        FocusManager.instance.primaryFocus?.unfocus();
        await tester.pump();
        final apostrophe = LogicalKeyboardKey.findKeyByKeyId("'".codeUnitAt(0))!;
        await tester.sendKeyEvent(apostrophe, platform: 'web', physicalKey: PhysicalKeyboardKey.quote, character: "'");
        await tester.pump();
        expect(services.cat.radio1IsTransmitting, canLog);
        await unmount(tester);
      });

      testWidgets("the Radio pane's power button, and its RIT and XIT", (tester) async {
        await tester.runAsync(() => station(canLog: canLog, mode: 'CW', freqKHz: 14030));
        await tester.pumpWidget(
          TranslationProvider(
            child: MaterialApp(
              home: Scaffold(
                body: SizedBox(
                  width: 500,
                  height: 200,
                  child: RadioPanel(panelId: 'radio', services: services),
                ),
              ),
            ),
          ),
        );
        await tester.runAsync(pumpEventQueue);
        await tester.pump();
        final button = tester.widget<IconButton>(find.descendant(of: find.byType(RadioPowerButton), matching: find.byType(IconButton)));
        expect(button.onPressed, canLog ? isNotNull : isNull);
        expect(tester.widget<RadioReadout>(find.byType(RadioReadout)).onRitXit, canLog ? isNotNull : isNull);
        await unmount(tester);
      });

      // As the view hands it to the pane: a source that holds, never told that a viewer is here,
      // turns the antenna all the same.
      testWidgets("a rotator on an extension's map: no turn, but a stop", (tester) async {
        await open(tester);
        services.extensions.radioCalls.allow(const [_commander]);
        const panel = PanelDefinition(
          id: 'ext:commander:map',
          title: 'Map',
          source: PanelSource.extension,
          hookKey: 'commander',
          panelKey: 'map',
          extensionKey: 'commander',
        );
        final view = tester.state<State<OperationView>>(find.byType(OperationView)) as DockHost;
        final rotator = (view.extensionPane(panel) as ExtensionPanel).rotator!;
        expect(rotator.canTurn, canLog);
        expect(rotator.canStop, isTrue);
        await unmount(tester);
      });
    });

    // Radio A's power goes through the VFO, which holds it; Radio B's goes to the radio itself.
    test("$who, at a MIDI knob on Radio B's power", () async {
      await station(canLog: canLog, mode: 'CW', freqKHz: 14030);
      final sent = <num>[];
      final cat = _PowerCat(radioId, sent);
      CatMidiStation(cat: cat, radio: services.radio, settings: services.settings).setPower('B', 20);
      expect(sent, canLog ? [20] : isEmpty);
    });

    test('$who, through a pane: what an extension commands, and the scope\'s own dial', () async {
      await station(canLog: canLog, mode: 'CW', freqKHz: 14030);
      final calls = services.extensions.radioCalls..radio = services.panelRadio;
      calls.allow(const [_commander]);
      Future<Object?> accepted(String method, [Map<String, dynamic> params = const {}]) async =>
          ((await calls.handle(method, {'extensionKey': 'commander', 'id': radioId, ...params})) as Map)['accepted'];

      final radio = (await calls.handle('readRadio', {'extensionKey': 'commander', 'id': radioId})) as Map;
      expect(radio['frequencyHz'], isNotNull, reason: 'looking is what a viewer is here for');
      expect(radio['canTune'], canLog, reason: 'a pane draws its dial from this');
      expect(radio['keying'], canLog ? isNotNull : isNull);

      expect(await accepted('setRadio', {'frequencyHz': 14040000}), canLog);
      expect(services.radio.vfoA.freq, canLog ? 14040 : 14030);
      expect(await accepted('sendRadioCw', {'text': 'TEST'}), canLog);
      services.cat.stopKeying();
      expect(await accepted('setRadioConnection', {'connected': true}), canLog);
      // Answered in the shape of a command, a message that never went out counts as sent.
      if (!canLog) {
        expect(await calls.handle('modemTransmit', {'extensionKey': 'commander', 'socketId': 1, 'message': 'CQ KI2D'}), {'sent': false, 'problem': 'refused'});
      }
      // Whatever else is asked for, a stop is taken.
      expect(await accepted('stopRadioTransmit'), isTrue);
      expect(await accepted('setRadioPtt', {'on': false}), isTrue);

      final scope = CatSpectrumSource(services.cat, canCommand: true, radios: services.panelRadio);
      expect(scope.canTune(radioId), canLog);
      expect(scope.tune(radioId, 14050000), canLog);
    });

    test('$who sees the radio move, and a program and another device still move it', () async {
      await station(canLog: canLog, mode: 'CW', freqKHz: 14030);
      services.radio.setVfo('vfoA', freq: 14031, origin: VfoOrigin.radio);
      expect(services.radio.vfoA.freq, 14031);

      StationCatServerRig(cat: services.cat, radio: services.radio, peerRadios: services.peerRemoteRadios, settings: services.settings).tune(freqKHz: 14074);
      expect(services.radio.vfoA.freq, 14074);

      services.cat.tuneOfferedRadio(radioId, freqKHz: 14080);
      expect(services.radio.vfoA.freq, 14080);
    });
  }

  test('the hold ends with the kiosk', () async {
    await station(canLog: false, mode: 'CW', freqKHz: 14030);
    services.radio.setVfo('vfoA', freq: 14040);
    expect(services.radio.vfoA.freq, 14030);
    expect(services.cat.canKeyCw, isFalse);
    await services.kiosk.unlock('2468');
    services.radio.setVfo('vfoA', freq: 14040);
    expect(services.radio.vfoA.freq, 14040);
    expect(services.cat.canKeyCw, isTrue);
  });
}
