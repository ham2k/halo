// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An extension naming a logging set (`host.updateDraft`, `host.logQso` and
// `host.getDraft` with `set`): under SO2R a decoder copies both radios, and
// a call copied from Radio B belongs in set B's entry wherever the keyboard
// is. The trap is the set the keyboard is in: without the set, everything
// an extension writes goes there, and a click on B's copy overwrites what
// the operator is typing in A, or moves the keyboard to B under them.
//
// Against a real CatService with two placeholder radios as Radio A and B.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart' show LocalRadio;
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/operation_view.dart';

import '../support/halo_test_support.dart';

Finder callField(String set) => find.descendant(of: find.byKey(ValueKey('set-$set')), matching: find.widgetWithText(TextField, 'Their call'));

void main() {
  late HaLoServices services;
  late String operationUuid;

  Future<void> setUpServices({required bool so2r}) async {
    final harness = await makeHaLoServices();
    services = harness.services;
    await harness.settings.setExperimentEnabled('so2r', so2r);
    await harness.settings.setProfileOperatorCall(SettingsService.defaultProfileId, 'KI2D');
    await harness.settings.recordOnboardingShown(OnboardingFlows.operationSheet);
  }

  /// An operation with Radio A on 14025 and, under SO2R, Radio B on 7025.
  Future<OperationCommandContext> pumpOperation(WidgetTester tester, {required bool so2r}) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    Future<String> rig(String name) async {
      final node = await services.cat.addNode(typeKey: 'placeholder-radio', name: name, config: placeholderRadioModel.variants.single.defaultConfig);
      await tester.runAsync(() => services.cat.connect(node.uuid));
      addTearDown(() => services.cat.disconnect(node.uuid));
      return node.uuid;
    }

    await services.cat.setRadio1(LocalRadio(await rig('Left Rig')));
    if (so2r) await services.cat.setRadio2(await rig('Right Rig'));
    final operation = await services.operations.create(stationCall: 'KI2D');
    operationUuid = operation.uuid;
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: OperationView(services: services, operationUuid: operation.uuid),
        ),
      ),
    );
    await tester.pumpAndSettle();
    services.radio.setVfo('vfoA', freq: 14025, mode: 'CW');
    if (so2r) services.radio.setVfo('vfoB', freq: 7025, mode: 'CW');
    await tester.pump();
    return services.frontOperationContext!;
  }

  /// The view's drift subscriptions and the send queue clean up on timers.
  Future<void> unmount(WidgetTester tester) async {
    services.cat.stopCw();
    await tester.pump(const Duration(seconds: 62));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  }

  String callIn(WidgetTester tester, String set) => tester.widget<TextField>(callField(set)).controller!.text;
  String? callOf(({String set, Map<String, dynamic>? qso})? draft) => (draft?.qso?['their'] as Map?)?['call'] as String?;

  group('under SO2R', () {
    setUp(() => setUpServices(so2r: true));

    testWidgets("a patch naming set B fills B's entry while the keyboard is in A, and A's typing stays", (tester) async {
      final front = await pumpOperation(tester, so2r: true);
      await tester.enterText(callField('B'), 'K1ABC');
      // The keyboard goes back to A, where the operator is mid-call.
      await tester.enterText(callField('A'), 'W1A');
      await tester.pump();

      expect(
        front.updateDraft!(
          {
            'their': {'call': '9A1A'},
          },
          replace: false,
          set: 'B',
        ),
        isTrue,
      );
      await tester.pump();
      await tester.pump();

      expect((callIn(tester, 'A'), callIn(tester, 'B')), ('W1A', '9A1A'));
      await unmount(tester);
    });

    // Focus entering a set makes it the operator's: their keystrokes and the
    // keyer would follow a decoder's write to the other radio. On desktop,
    // where a suggestion takes focus at all.
    testWidgets("a replacement naming set B fills B's entry and leaves the keyboard and the operator's radio in A", (tester) async {
      final front = await pumpOperation(tester, so2r: true);
      await tester.enterText(callField('A'), 'W1A');
      await tester.pump();

      expect(
        front.updateDraft!(
          {
            'their': {'call': '9A1A'},
          },
          replace: true,
          set: 'B',
        ),
        isTrue,
      );
      await tester.pumpAndSettle();

      expect((callIn(tester, 'A'), callIn(tester, 'B')), ('W1A', '9A1A'));
      expect(tester.widget<TextField>(callField('A')).focusNode!.hasFocus, isTrue);
      expect(services.cat.operatorRadio, 'A');
      await unmount(tester);
    }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

    // Logged through the dispatcher of the set the keyboard is in, radio B's
    // contact would be credited to radio A, its rig and its operating style.
    testWidgets("a contact logged on its own for set B is set B's radio's", (tester) async {
      final front = await pumpOperation(tester, so2r: true);
      await tester.enterText(callField('B'), 'K1ABC');
      await tester.enterText(callField('A'), 'W1A');
      await tester.pump();

      final logging = front.logQso!({
        'their': {'call': '9A1A'},
        'band': '40m',
        'mode': 'CW',
      }, set: 'B');
      // It waits out the frames that carry an extension's last write to the fields.
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(await tester.runAsync(() => logging), isTrue);
      final contacts = await tester.runAsync(() => services.qsos.forOperation(operationUuid));
      expect(contacts!.single.ourRadio, 'B');
      expect((callIn(tester, 'A'), callIn(tester, 'B')), ('W1A', 'K1ABC'), reason: 'neither set held it, so both entries stay');
      await unmount(tester);
    });

    testWidgets('a draft is read from the set named, or the one the keyboard is in', (tester) async {
      final front = await pumpOperation(tester, so2r: true);
      await tester.enterText(callField('B'), 'K1ABC');
      await tester.enterText(callField('A'), 'W1AW');
      await tester.pump();

      final named = front.readDraft!('B');
      expect((named?.set, callOf(named)), ('B', 'K1ABC'));
      final focused = front.readDraft!(null);
      expect((focused?.set, callOf(focused)), ('A', 'W1AW'));
      await unmount(tester);
    });
  });

  group('without SO2R', () {
    setUp(() => setUpServices(so2r: false));

    // Redirected to A, a call copied from a radio that is no set would land
    // in the entry the operator is typing.
    testWidgets('set B is no set: nothing is written, read or logged', (tester) async {
      final front = await pumpOperation(tester, so2r: false);
      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'W1AW');
      await tester.pump();

      expect(
        front.updateDraft!(
          {
            'their': {'call': '9A1A'},
          },
          replace: false,
          set: 'B',
        ),
        isFalse,
      );
      expect(front.readDraft!('B'), isNull);
      expect(
        await front.logQso!({
          'their': {'call': 'W1AW'},
        }, set: 'B'),
        isFalse,
      );
      await tester.pump();
      expect(tester.widget<TextField>(find.widgetWithText(TextField, 'Their call')).controller!.text, 'W1AW');
      expect(callOf(front.readDraft!('A')), 'W1AW');
      await unmount(tester);
    });
  });
}
