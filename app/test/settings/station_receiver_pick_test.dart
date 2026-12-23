// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A radio with several receivers is one row in a set's radio picker. Which
// receiver the set takes is asked only when there is a choice, with the other
// set's shown and not offered, and changed in the radio's editor.

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/drivers/flexradio_driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat/transport.dart';
import 'package:ham2k_logger/services/halo_services.dart';
import 'package:ham2k_logger/services/radio_service.dart';
import 'package:ham2k_logger/views/station_panel.dart';
import 'package:ham2k_logger/views/station_rows.dart';
import 'package:material_ui/material_ui.dart';

import '../support/halo_test_support.dart';

Map<String, dynamic> _k4(String receiver) => {
  'typeKey': 'k4-remote',
  'name': 'K4',
  'config': {'host': '192.0.2.4', 'remotePort': 9204, 'receiver': receiver, 'k4ConnectionId': 'k4-main'},
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  /// The station panel over a K4 stored as its Main and its Sub, with set A on [setA] if given.
  Future<HaLoServices> pump(WidgetTester tester, {String? setA}) async {
    tester.view.physicalSize = const Size(1000, 2000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final HaLoHarness(:services) = await makeHaLoServices(
      prefs: {
        'stationEquipment': jsonEncode({
          'version': 4,
          'nodes': {'k4-main': _k4('main'), 'k4-sub': _k4('sub')},
          if (setA != null) ...{
            'positions': {
              'a': {
                'radio': {'local': setA},
                'slots': <String, dynamic>{},
              },
            },
            'sets': {'A': 'a'},
          },
        }),
      },
      // Without the app's voice-message folder, which a K4's connect reads and a test has none of.
      cat: (settings) {
        final radio = RadioService(settings.prefs, writeDelay: Duration.zero);
        addTearDown(radio.dispose);
        return CatService(settings, radio: radio);
      },
    );
    await services.settings.setExperimentEnabled('so2r', true);
    // Held disconnected: a pick connects the radio, and a K4 dialling a test address keeps timers.
    addTearDown(
      () => tester.runAsync(() async {
        for (final id in services.cat.entriesOf('k4-main')) {
          await services.cat.disconnect(id);
        }
      }),
    );
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(body: StationPanel(services: services)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return services;
  }

  Future<void> openPicker(WidgetTester tester, {required bool radioB}) async {
    final pickers = find.bySemanticsLabel(t.settings.station.chooseTransceiver);
    await tester.tap(radioB ? pickers.last : pickers.first);
    await tester.pumpAndSettle();
  }

  // The trap: a row per receiver makes the operator pick a receiver before a radio, and offers
  // the Sub of a K4 nothing is listening to yet as if it were a radio of its own.
  testWidgets('a K4 is one row, and with nothing on it a set takes its Main without asking', (tester) async {
    final services = await pump(tester);
    await openPicker(tester, radioB: false);
    expect(find.widgetWithText(TransceiverRow, 'K4'), findsOneWidget);

    await tester.tap(find.widgetWithText(TransceiverRow, 'K4'));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pumpAndSettle();
    expect(find.byType(HaloDialog), findsNothing);
    expect(services.cat.radio1, const LocalRadio('k4-main'));
  });

  // The trap: offered as a choice, the Main set A logs from would be taken from it by set B's pick.
  testWidgets("set B's pick asks, with set A's Main shown and not offered", (tester) async {
    final services = await pump(tester, setA: 'k4-main');
    await openPicker(tester, radioB: true);
    await tester.tap(find.widgetWithText(TransceiverRow, 'K4'));
    await tester.pumpAndSettle();

    expect(find.byType(HaloDialog), findsOneWidget);
    expect(find.text(t.settings.station.receiverInUseBy(radio: 'A')), findsOneWidget);
    await tester.tap(find.descendant(of: find.byType(HaloDialog), matching: find.text(t.settings.station.k4ReceiverMain)));
    await tester.pumpAndSettle();
    expect(find.byType(HaloDialog), findsOneWidget, reason: "set A's receiver does not pick");

    await tester.tap(find.descendant(of: find.byType(HaloDialog), matching: find.text(t.settings.station.k4ReceiverSub)));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pumpAndSettle();
    expect(services.cat.radio2, 'k4-main/rx:sub');
    expect(services.cat.radio1, const LocalRadio('k4-main'), reason: 'set A keeps its Main');
  });

  // The trap: a choice made once in the picker with nowhere to change it but picking the radio again.
  testWidgets("the radio's editor moves a set to its other receiver", (tester) async {
    final services = await pump(tester, setA: 'k4-main');
    await tester.tap(find.textContaining('K4').last);
    await tester.pumpAndSettle();

    // One set, so no set named: "Receiver".
    final field = find.descendant(of: find.byType(FormRenderer).last, matching: find.text(t.settings.station.receiverField));
    expect(field, findsOneWidget);
    await tester.tap(field);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.settings.station.k4ReceiverSub).last);
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pumpAndSettle();
    expect(services.cat.radio1, const LocalRadio('k4-main/rx:sub'));
  });

  /// The station panel over a Flex the test speaks for, switched off: its own entry on slice 0, and
  /// slice D's, with set A on [setA] if given. Pumped by hand once connecting: the Connect button's
  /// spinner turns until the radio is connected, and never settles.
  Future<(HaLoServices, _FakeFlexRadio)> pumpFlex(WidgetTester tester, {String? setA}) async {
    tester.view.physicalSize = const Size(1000, 2000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final flex = _FakeFlexRadio();
    Map<String, dynamic> slice(String key) => {
      'typeKey': 'fake-flex',
      'name': 'Shack Flex',
      'config': {'host': 'flex.local', 'port': 4992, 'slice': key},
    };
    final HaLoHarness(:services) = await makeHaLoServices(
      prefs: {
        'stationEquipment': jsonEncode({
          'version': 4,
          'nodes': {
            'flex-a': {
              ...slice('0'),
              'config': {
                ...slice('0')['config'] as Map<String, dynamic>,
                flexKnownSlicesConfigKey: [
                  {'key': '0', 'label': 'A'},
                  {'key': '3', 'label': 'D'},
                ],
              },
            },
            'flex-a/rx:3': slice('3'),
          },
          if (setA != null) ...{
            'positions': {
              'a': {
                'radio': {'local': setA},
                'slots': <String, dynamic>{},
              },
            },
            'sets': {'A': 'a'},
          },
        }),
      },
      cat: (settings) {
        final radio = RadioService(settings.prefs, writeDelay: Duration.zero);
        addTearDown(radio.dispose);
        // No tidy delay: its grace is read on the real clock, which a test's timers never reach.
        return CatService(settings, radio: radio, registry: flex.registry, flexTidyDelay: Duration.zero);
      },
    );
    addTearDown(
      () => tester.runAsync(() async {
        // The radio's link goes first: a slice's disconnect waits on a radio that answers nothing.
        await flex._connection?.close();
        for (final id in services.cat.entriesOf('flex-a')) {
          await services.cat.disconnect(id).timeout(const Duration(seconds: 1), onTimeout: () {});
        }
      }),
    );
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(body: StationPanel(services: services)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return (services, flex);
  }

  /// Lets the slice tidy the radio's report started run.
  Future<void> settleTidy(WidgetTester tester) async {
    await tester.pump(const Duration(seconds: 1));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> wait(WidgetTester tester) async {
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  /// What the radio says once heard: SmartSDR on MOCHIMA holds slice 1 ("A" on its station), and
  /// slice D, and the radio's slice 0 with it, are closed.
  const sliceDGone =
      'S1|radio slices=2\n'
      'S1|client 0x2 connected program=SmartSDR station=MOCHIMA\n'
      'S1|slice 0 in_use=0 index_letter=A\n'
      'S1|slice 1 in_use=1 index_letter=A client_handle=0x2\n'
      'S1|slice 3 in_use=0 index_letter=D\n';

  // The trap: Connect putting set A back on a slice the radio closed while the app was away, with
  // nothing saying so but a slice that hears nothing; or, offered from what the radio last said
  // was open, a list of slices that are no longer there. And a Connect button that, acting on the
  // set's slice, reads the radio's own entry, so it never says the slice is connected.
  testWidgets("Connect tries the set's slice, and asks from what the radio has open when it is gone", (tester) async {
    final (services, flex) = await pumpFlex(tester, setA: 'flex-a/rx:3');
    await tester.tap(find.textContaining('Shack Flex').last);
    await tester.pumpAndSettle();
    final editor = find.byType(FormRenderer).last;
    await tester.tap(find.descendant(of: editor, matching: find.text(t.settings.station.connect)));
    await wait(tester);
    expect(services.cat.radio1, const LocalRadio('flex-a/rx:3'), reason: 'the slice it was last on, tried first');
    expect(
      find.descendant(of: editor, matching: find.text(t.settings.station.disconnect)),
      findsOneWidget,
      reason: "the set's slice is connected",
    );
    flex.say(sliceDGone);
    await wait(tester);

    final dialog = find.byType(HaloDialog);
    expect(dialog, findsOneWidget, reason: 'the radio has said slice D is closed');
    expect(find.descendant(of: dialog, matching: find.text('Slice A on SmartSDR at MOCHIMA')), findsOneWidget);
    expect(find.descendant(of: dialog, matching: find.text(t.settings.station.flexNewSlice)), findsOneWidget);
    await tester.tap(find.descendant(of: dialog, matching: find.text('Slice A on SmartSDR at MOCHIMA')));
    await wait(tester);
    expect(services.cat.radio1, const LocalRadio('flex-a/rx:1'));
    // The field follows the set the question moved, rather than holding the slice it opened on.
    expect(find.descendant(of: editor, matching: find.text('Slice A on SmartSDR at MOCHIMA')), findsWidgets);
    await settleTidy(tester);
  });

  // The trap: a slice not yet an entry, picked in the editor's field, leaving the field on an entry
  // id its list does not have yet, which the dropdown asserts on.
  testWidgets("the editor's Slice field adds an open slice and puts the set on it", (tester) async {
    final (services, flex) = await pumpFlex(tester, setA: 'flex-a/rx:3');
    await tester.tap(find.textContaining('Shack Flex').last);
    await tester.pumpAndSettle();
    final editor = find.byType(FormRenderer).last;
    await tester.tap(find.descendant(of: editor, matching: find.text(t.settings.station.connect)));
    await wait(tester);
    flex.say(sliceDGone);
    await wait(tester);
    await tester.tap(find.descendant(of: find.byType(HaloDialog), matching: find.text(t.common.cancel)));
    await wait(tester);
    expect(services.cat.radio1, const LocalRadio('flex-a/rx:3'), reason: 'the question cancelled');

    await tester.tap(find.descendant(of: editor, matching: find.text(t.settings.station.sliceField)));
    await wait(tester);
    await tester.tap(find.text('Slice A on SmartSDR at MOCHIMA').last);
    await wait(tester);
    expect(tester.takeException(), isNull);
    expect(services.cat.radio1, const LocalRadio('flex-a/rx:1'));
    await settleTidy(tester);
  });

  // The trap: the question arriving after the operator has moved the set elsewhere, and its answer
  // taking the set back off the radio they chose instead.
  testWidgets('no question once the set has moved while the radio was being heard', (tester) async {
    final (services, flex) = await pumpFlex(tester, setA: 'flex-a/rx:3');
    await tester.tap(find.textContaining('Shack Flex').last);
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: find.byType(FormRenderer).last, matching: find.text(t.settings.station.connect)));
    await wait(tester);
    await tester.runAsync(() => services.cat.setRadio1(null));
    flex.say(sliceDGone);
    await wait(tester);
    expect(find.byType(HaloDialog), findsNothing);
    expect(services.cat.radio1, isNull);
    await settleTidy(tester);
  });

  // The trap: cancelling the question about the closed slice of a radio picked while it was off
  // leaving the set on that closed slice, the radio it was on before gone.
  testWidgets('picking a Flex that is off, and cancelling the question, puts the set back where it was', (tester) async {
    final (services, flex) = await pumpFlex(tester);
    await openPicker(tester, radioB: false);
    await tester.tap(find.widgetWithText(TransceiverRow, 'Shack Flex'));
    await wait(tester);
    expect(services.cat.radio1, const LocalRadio('flex-a'), reason: 'picked at once, as any radio that is off');
    flex.say(sliceDGone);
    await wait(tester);
    final dialog = find.byType(HaloDialog);
    expect(dialog, findsOneWidget, reason: "the radio's slice 0 is closed");
    await tester.tap(find.descendant(of: dialog, matching: find.text(t.common.cancel)));
    await wait(tester);
    expect(services.cat.radio1, isNull);
    await settleTidy(tester);
  });
}

/// A Flex the test speaks for. It never says its handshake, so the radio is described only by what
/// the test has it say.
class _FakeFlexRadio {
  _FakeConnection? _connection;

  late final _transport = _FakeLink(this);

  late final EquipmentRegistry registry = EquipmentRegistry(
    models: [
      EquipmentModel(
        key: 'fake-flex-model',
        category: kCategoryTransceiver,
        name: () => 'Fake Flex',
        variants: [EquipmentVariant(key: 'fake-flex', driver: const FlexRadioDriver(), transport: _transport)],
      ),
    ],
    transports: {_transport.key: _transport},
  );

  void say(String text) => _connection!._data.add(Uint8List.fromList(utf8.encode(text)));
}

class _FakeLink extends EquipmentTransport {
  final _FakeFlexRadio radio;

  _FakeLink(this.radio);

  @override
  String get key => 'fake-flex-link';

  @override
  List<Map<String, dynamic>> configElements({Map<String, dynamic> overrides = const {}, Map<String, dynamic> restrictions = const {}}) => const [
    {'type': 'field', 'fieldType': 'text', 'key': 'host', 'label': 'Host'},
    {'type': 'field', 'fieldType': 'number', 'key': 'port', 'label': 'Port'},
  ];

  @override
  Future<EquipmentConnection> connect(Map<String, dynamic> target, {required CatCancelToken cancel}) async => radio._connection ??= _FakeConnection();
}

class _FakeConnection implements EquipmentConnection {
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
