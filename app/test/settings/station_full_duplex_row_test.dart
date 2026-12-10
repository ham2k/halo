// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Full Duplex switch of a radio that has one, among the details folded
// under its set in Current Configuration.

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/radio_service.dart';
import 'package:ham2k_logger/views/station_panel.dart';
import 'package:material_ui/material_ui.dart';

import '../support/fake_cat_radio.dart';
import '../support/halo_test_support.dart';

class _DuplexRig implements TransceiverSession, FullDuplexSession {
  @override
  final ValueNotifier<bool?> fullDuplex = ValueNotifier(false);
  @override
  void setFullDuplex(bool on, {void Function()? refused}) => fullDuplex.value = on;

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

  // A tile paints its ink and its hover on the nearest Material. Laid on a
  // plain coloured box over that Material they cannot show, and the tile
  // reports it as an error on every build of the panel.
  testWidgets('a radio with full duplex shows its switch in the folded details, on a ground its ink shows on', (tester) async {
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

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(body: StationPanel(services: services)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(t.settings.station.configurationSection).first);
    await tester.tap(find.text(t.settings.station.configurationSection).first);
    await tester.pumpAndSettle();

    final duplex = find.widgetWithText(SwitchListTile, t.settings.station.fullDuplex);
    expect(duplex, findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(duplex);
    await tester.pumpAndSettle();
    expect(rig.fullDuplex.value, isTrue);
    await tester.runAsync(() => services.cat.disconnect((services.cat.radio1! as LocalRadio).uuid));
  });
}
