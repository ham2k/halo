// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Signals pane (docs/design/modems.md § The app) reads what the logging
// radio's mode and dial call for until the operator picks a kind.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart' show AudioEndpoint, AudioEngine, ModemDecodeEvent;
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/modem/modem_service.dart';
import 'package:ham2k_logger/services/spots_service.dart';
import 'package:ham2k_logger/views/operation/decoder_panel.dart';
import 'package:material_ui/material_ui.dart';

import '../support/ft4_on_air.dart';
import '../support/wait_for.dart';

class _Cat extends Fake with ChangeNotifier implements CatService {
  /// Never answered, as a station that predates the question: modems read what is heard.
  @override
  bool? dataAnswer(String uuid) => null;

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

  Future<void> pump(WidgetTester tester, {AudioEndpoint? heard, SpotsService? spots}) async {
    cat = _Cat();
    final modems = ModemService(cat: cat, receiveAudio: (_) => heard, manufacturer: (_) => null);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: DecoderPanel(modems: modems, spots: spots),
          ),
        ),
      ),
    );
  }

  // "At Mark" is RTTY's, "At Pitch" CW's: what the pane reads, as the
  // operator sees it.
  bool readsRtty() => find.text(strings.atMark).evaluate().isNotEmpty;
  bool readsCw() => find.text(strings.atPitch).evaluate().isNotEmpty;

  testWidgets('Auto reads what the radio\'s mode calls for, and follows the mode', (tester) async {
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

  testWidgets('holds the operator\'s pick whatever the mode, and Auto hands it back', (tester) async {
    await pump(tester);
    cat.tune(const VfoReading(freqKHz: 14080, mode: 'RTTY'));
    await tester.pump();

    await tester.tap(find.text('CW'));
    await tester.pump();
    expect(readsCw(), isTrue);
    expect(tester.widget<SegmentedButton<DecoderKind?>>(find.byType(SegmentedButton<DecoderKind?>)).selected, {DecoderKind.cw});

    cat.tune(const VfoReading(freqKHz: 14090, mode: 'DATA-USB'));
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

  // An FT8 or FT4 decoder has no pitch to read at: it reads every station in
  // the passband, each slot.
  testWidgets('Auto reads FT8 or FT4 on their frequencies in a data mode, without a pitch to set', (tester) async {
    await pump(tester);
    cat.tune(const VfoReading(freqKHz: 14074, mode: 'DATA-USB'));
    await tester.pump();
    expect(readsCw() || readsRtty(), isFalse);
    expect(find.text(strings.allStations), findsNothing);

    cat.tune(const VfoReading(freqKHz: 14090, mode: 'DATA-USB'));
    await tester.pump();
    expect(readsRtty(), isTrue);
  });

  // Drivers report the mode before the frequency after a reconnect: read as
  // RTTY for that moment, the FT8 watch would close, and its decodes and
  // spots with it.
  testWidgets('keeps reading FT8 while the radio reports its mode but not yet its frequency', (tester) async {
    await pump(tester);
    cat.tune(const VfoReading(freqKHz: 14074, mode: 'DATA-USB'));
    await tester.pump();
    cat.tune(const VfoReading(mode: 'DATA-USB'));
    await tester.pump();
    expect(readsRtty(), isFalse);
    expect(find.text(strings.listening(mode: 'FT8')), findsNothing, reason: 'no audio here: the pane says so, for the FT8 watch it kept');
  });

  testWidgets('lists each FT4 message decoded, under its slot\'s time, and takes its spots off when it closes', (tester) async {
    final engine = AudioEngine();
    addTearDown(engine.close);
    final heard = engine.addPushed();
    final spots = SpotsService(
      fetchSpots: () async => (items: const <Map<String, dynamic>>[], succeeded: const <String>[], unreachable: const <String>[], failed: const <String>[]),
    );
    addTearDown(spots.dispose);
    await pump(tester, heard: heard, spots: spots);
    cat.tune(const VfoReading(freqKHz: 14080, mode: 'DATA-USB'));
    await tester.pump();
    expect(find.text(strings.listening(mode: 'FT4')), findsOneWidget);

    final slot = (await tester.runAsync(() async {
      final slot = await playFt4Slot(heard, 'CQ N0DEV FN42');
      await waitFor('the CQ listed', () async {
        await tester.pump();
        return find.text('CQ N0DEV FN42').evaluate().isNotEmpty;
      });
      return slot;
    }))!;
    final at = DateTime.fromMillisecondsSinceEpoch(slot, isUtc: true);
    String two(int n) => n.toString().padLeft(2, '0');
    expect(find.text('${two(at.hour)}${two(at.minute)}${two(at.second)}'), findsOneWidget);
    expect(find.text(strings.message), findsOneWidget);
    expect(spots.spotsBySource[decoderSpotSource], hasLength(1));

    await tester.pumpWidget(const SizedBox());
    expect(spots.spotsBySource[decoderSpotSource] ?? const [], isEmpty, reason: 'nothing hears whether they still call');
  }, timeout: const Timeout(Duration(seconds: 40)));

  // A busy band adds forty lines a slot: a list that let them push the rest
  // up would carry the line being read out of view at every slot.
  testWidgets('holds the lines being read where they are as decodes come in, and follows the newest at the bottom', (tester) async {
    var serial = 0;
    ModemDecodeView view() {
      final n = serial++;
      return ModemDecodeView(
        ModemDecodeEvent(mode: 'FT8', slotMillis: (n ~/ 10) * 15000, deltaTime: 0.1, audioHz: 1000 + n.toDouble(), message: 'W1AW K${n}ABC -10', snrDb: -10),
      );
    }

    Future<void> show(List<ModemDecodeView> decodes) => tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: SizedBox(height: 300, child: ModemDecodeList(decodes: decodes)),
          ),
        ),
      ),
    );

    var decodes = [for (var i = 0; i < 60; i++) view()];
    await show(decodes);
    expect(find.text('W1AW K59ABC -10'), findsOneWidget);

    decodes = [...decodes, view()];
    await show(decodes);
    expect(tester.getRect(find.text('W1AW K60ABC -10')).bottom, closeTo(300, 1), reason: 'at the bottom, the newest shows there');

    await tester.drag(find.byType(ListView), const Offset(0, 200));
    await tester.pumpAndSettle();
    final read = find.text('W1AW K45ABC -10');
    final before = tester.getTopLeft(read).dy;

    // Kept to what the watch keeps: its oldest go as new ones come.
    decodes = [...decodes.skip(5), for (var i = 0; i < 5; i++) view()];
    await show(decodes);
    expect(tester.getTopLeft(read).dy, before);
  });
}
