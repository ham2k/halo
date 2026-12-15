// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Decoder pane (docs/design/modems.md § The app) reads what the logging
// radio's mode calls for until the operator picks a kind.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/modem/modem_service.dart';
import 'package:ham2k_logger/views/operation/decoder_panel.dart';
import 'package:material_ui/material_ui.dart';

class _Cat extends Fake with ChangeNotifier implements CatService {
  String? radio = 'a';
  VfoReading vfo = const VfoReading(freqKHz: 14070, mode: 'USB');

  @override
  String? get localRadio1 => radio;

  @override
  EquipmentState stateFor(String uuid) => EquipmentState(status: EquipmentStatus.connected, vfo: vfo);

  void tune(VfoReading reading) {
    vfo = reading;
    notifyListeners();
  }
}

void main() {
  final strings = t.operation.decoder;
  late _Cat cat;

  Future<void> pump(WidgetTester tester) async {
    cat = _Cat();
    final modems = ModemService(cat: cat, receiveAudio: (_) => null, manufacturer: (_) => null);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(body: DecoderPanel(modems: modems)),
        ),
      ),
    );
  }

  // "At Mark" is RTTY's, "At Pitch" CW's: what the pane reads, as the
  // operator sees it.
  bool readsRtty() => find.text(strings.atMark).evaluate().isNotEmpty;
  bool readsCw() => find.text(strings.atPitch).evaluate().isNotEmpty;

  testWidgets('By Mode reads what the radio\'s mode calls for, and follows the mode', (tester) async {
    await pump(tester);
    expect(readsCw(), isTrue);

    cat.tune(const VfoReading(freqKHz: 14080, mode: 'RTTY'));
    await tester.pump();
    expect(readsRtty(), isTrue);
  });

  // The station clears the mode on every reconnect and before the first
  // poll: a pane that read that as CW would drop the RTTY copy, and the
  // operator's mark, each time.
  testWidgets('keeps the kind it reads while the radio\'s mode is not known', (tester) async {
    await pump(tester);
    cat.tune(const VfoReading(freqKHz: 14080, mode: 'RTTY'));
    await tester.pump();

    cat.tune(const VfoReading(freqKHz: 14080));
    await tester.pump();
    expect(readsRtty(), isTrue);
  });

  testWidgets('holds the operator\'s pick whatever the mode, and By Mode hands it back', (tester) async {
    await pump(tester);
    cat.tune(const VfoReading(freqKHz: 14080, mode: 'RTTY'));
    await tester.pump();

    await tester.tap(find.text('CW'));
    await tester.pump();
    expect(readsCw(), isTrue);
    expect(tester.widget<SegmentedButton<DecoderKind?>>(find.byType(SegmentedButton<DecoderKind?>)).selected, {DecoderKind.cw});

    cat.tune(const VfoReading(freqKHz: 14080, mode: 'DATA-USB'));
    await tester.pump();
    expect(readsCw(), isTrue);

    await tester.tap(find.text(strings.byMode));
    await tester.pump();
    expect(readsRtty(), isTrue);
    expect(tester.widget<SegmentedButton<DecoderKind?>>(find.byType(SegmentedButton<DecoderKind?>)).selected, {null});
  });

  testWidgets('says so when no radio is logging, and reads again when one is', (tester) async {
    await pump(tester);
    cat
      ..radio = null
      ..tune(cat.vfo);
    await tester.pump();
    expect(find.text(strings.noRadio), findsOneWidget);

    cat
      ..radio = 'a'
      ..tune(const VfoReading(freqKHz: 14080, mode: 'RTTY'));
    await tester.pump();
    expect(readsRtty(), isTrue);
  });
}
