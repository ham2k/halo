// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Full Duplex of a radio that has one, in its editor: the radio's own setting, sent as it is
// touched and never stored on the entry.

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/halo_services.dart';
import 'package:ham2k_logger/services/radio_service.dart';
import 'package:ham2k_logger/views/station_panel.dart';
import 'package:material_ui/material_ui.dart';

import '../support/fake_cat_radio.dart';
import '../support/halo_test_support.dart';

class _DuplexRig implements TransceiverSession, FullDuplexSession {
  @override
  final ValueNotifier<bool?> fullDuplex = ValueNotifier(false);
  bool refuses = false;
  @override
  void setFullDuplex(bool on, {void Function()? refused}) => refuses ? refused?.call() : fullDuplex.value = on;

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

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<(_DuplexRig, HaLoServices, String)> openEditor(WidgetTester tester) async {
    final rig = _DuplexRig();
    final harness = await makeHaLoServices(
      cat: (settings) {
        final radio = RadioService(settings.prefs, writeDelay: Duration.zero);
        addTearDown(radio.dispose);
        return FakeRadio(session: () => rig).catService(settings, radio);
      },
    );
    final services = harness.services;
    // Outside the fake clock: a connected radio keeps a watch on its link,
    // a timer the test would otherwise end with still pending.
    await tester.runAsync(() => connectFakeRadio1(services.cat));
    // Tall enough that the whole editor is laid out, Full Duplex under More included.
    tester.view.physicalSize = const Size(1000, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(body: StationPanel(services: services)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final uuid = (services.cat.radio1! as LocalRadio).uuid;
    // The current radio's row opens its editor.
    await tester.tap(find.text(services.cat.displayNameFor(services.cat.nodeFor(uuid)!)).first);
    await tester.pumpAndSettle();
    return (rig, services, uuid);
  }

  bool ticked(WidgetTester tester) => tester.widget<CheckboxListTile>(find.widgetWithText(CheckboxListTile, t.settings.station.fullDuplex)).value!;

  Future<void> tapDuplex(WidgetTester tester) async {
    final duplex = find.text(t.settings.station.fullDuplex);
    await tester.ensureVisible(duplex);
    await tester.tap(duplex);
    await tester.pumpAndSettle();
  }

  // Full Duplex is the radio's state, not a setting of its entry: the editor's saves must not
  // write it into the record, where it would claim a state the radio has since left.
  testWidgets('a radio with full duplex offers it in its editor, sent to the radio as it is touched', (tester) async {
    final (rig, services, uuid) = await openEditor(tester);
    await tapDuplex(tester);
    expect(rig.fullDuplex.value, isTrue);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(ticked(tester), isTrue, reason: 'the radio said yes, and the box follows it');

    await tester.tap(find.text(t.common.done).last);
    await tester.pumpAndSettle();
    expect(services.cat.nodeFor(uuid)!.config.containsKey('fullDuplex'), isFalse);
    await tester.runAsync(() => services.cat.disconnect(uuid));
  });

  // The form keeps a value the operator picked until the field's definition changes, and a
  // refusal changes nothing: a box ticked optimistically would stay ticked over a radio that is
  // still half duplex.
  testWidgets('a full duplex the radio refuses stays as the radio has it', (tester) async {
    final (rig, services, uuid) = await openEditor(tester);
    rig.refuses = true;
    await tapDuplex(tester);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(rig.fullDuplex.value, isFalse);
    expect(ticked(tester), isFalse);
    await tester.runAsync(() => services.cat.disconnect(uuid));
  });
}
