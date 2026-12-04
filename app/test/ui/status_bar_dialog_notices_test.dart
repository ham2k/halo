// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A dialog's barrier stops at the routes, so the bottom chrome is in plain
// sight beside it. The notice card stays live there, on a band dimmed with
// the window; the footer is scrimmed.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/halo_widgets.dart';

import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/status_bar_service.dart';

import '../support/halo_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<HaLoServices> pumpWithDialog(WidgetTester tester) async {
    final services = (await makeHaLoServices()).services;
    tester.view.physicalSize = const Size(390, 844) * tester.view.devicePixelRatio;
    addTearDown(tester.view.resetPhysicalSize);
    services.statusBar.setMessage(key: 'sync', text: 'Synced 3 QSOs');

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          navigatorKey: navigatorKey,
          // What publishes `modalBarrierIsVisible`, as at the app root: without
          // it the chrome never learns a dialog is up and every assertion below
          // passes against chrome that was never asked to scrim.
          navigatorObservers: [ModalBarrierRouteObserver()],
          builder: (context, child) => StatusBarOverlay(services: services, child: child!),
          home: const Scaffold(body: SizedBox.expand()),
        ),
      ),
    );
    // Fixed pumps: the chrome carries a once-a-second clock, so it never
    // settles.
    await tester.pump(const Duration(milliseconds: 400));

    // Barrier-dismissible, the stock default: a scrim over the notice would
    // take the tap meant for its button and close this instead.
    showDialog<void>(
      context: navigatorKey.currentContext!,
      builder: (_) => const AlertDialog(content: Text('Open dialog')),
    );
    await tester.pump(const Duration(milliseconds: 400));
    expect(modalBarrierIsVisible.value, isTrue, reason: 'the observer saw the dialog, so the chrome was asked to scrim');
    return services;
  }

  Future<void> tearDownDialog(WidgetTester tester) async {
    navigatorKey.currentState?.popUntil((route) => route.isFirst);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 6));
  }

  testWidgets('a notice is dismissed over an open dialog, which stays open', (tester) async {
    final services = await pumpWithDialog(tester);
    services.statusBar.showNotice(key: 'warn', text: 'Something about this dialog');
    await tester.pump(const Duration(milliseconds: 400));

    // The live card is painted last; the ones before it are the stack's
    // invisible measuring copies.
    final dismiss = find.descendant(of: find.byType(NoticeStack), matching: find.byIcon(MdiIcons.close)).last;
    await tester.tapAt(tester.getCenter(dismiss));
    await tester.pump(const Duration(milliseconds: 600));

    expect(services.statusBar.activeNotices, isEmpty, reason: 'the operator can put a notice away without first closing the dialog it is beside');
    expect(find.text('Open dialog'), findsOneWidget, reason: 'the tap went to the notice, not to a barrier painted over it');

    await tearDownDialog(tester);
  });

  testWidgets('a second tap on a card on its way out does not reach the band', (tester) async {
    final services = await pumpWithDialog(tester);
    services.statusBar.showNotice(key: 'warn', text: 'Something about this dialog');
    await tester.pump(const Duration(milliseconds: 400));

    // A double tap on the close button: the card stops taking taps while it
    // animates out, and the band behind it is the dialog's barrier.
    final spot = tester.getCenter(find.descendant(of: find.byType(NoticeStack), matching: find.byIcon(MdiIcons.close)).last);
    await tester.tapAt(spot);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tapAt(spot);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('Open dialog'), findsOneWidget, reason: 'the tap belonged to the card it landed on, gone or not');

    await tearDownDialog(tester);
  });

  testWidgets("a notice's action runs over an open dialog", (tester) async {
    final services = await pumpWithDialog(tester);
    var ran = 0;
    services.statusBar.showNotice(
      key: 'act',
      text: 'Data files are out of date',
      actions: [StatusBarAction(label: 'Update', onTap: () => ran++)],
    );
    await tester.pump(const Duration(milliseconds: 400));

    await tester.tapAt(tester.getCenter(find.descendant(of: find.byType(NoticeStack), matching: find.text('Update')).last));
    await tester.pump(const Duration(milliseconds: 400));

    expect(ran, 1);
    expect(find.text('Open dialog'), findsOneWidget);

    await tearDownDialog(tester);
  });

  testWidgets('the band around a notice is part of the dimmed window; the card is not', (tester) async {
    final services = await pumpWithDialog(tester);
    services.statusBar.showNotice(key: 'warn', text: 'Something about this dialog');
    await tester.pump(const Duration(milliseconds: 400));

    // A blank spot on the card itself, clear of its text and buttons: a card
    // that let taps through there would close the dialog from inside the
    // notice the operator was reading.
    final card = tester.getRect(find.descendant(of: find.byType(NoticeStack), matching: find.byType(NoticeCard)).last);
    await tester.tapAt(card.bottomLeft + const Offset(3, -3));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Open dialog'), findsOneWidget, reason: 'a tap on the card belongs to the card');

    // The band beside the card: a dismissible dialog closes, as from anywhere
    // else in the dimmed window, and the notice is left where it was.
    final band = tester.getRect(find.byType(NoticeStack));
    await tester.tapAt(Offset(band.left + 2, card.center.dy));
    // Two pumps: the first starts the exit transition, the second finishes it.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Open dialog'), findsNothing, reason: 'the band takes the tap the barrier would');
    expect(services.statusBar.activeNotices, hasLength(1));

    await tearDownDialog(tester);
  });

  testWidgets('the footer beside an open dialog takes no tap of its own', (tester) async {
    await pumpWithDialog(tester);

    // A dismissible dialog closes, exactly as a tap on the rest of the dimmed
    // window would; the footer's own row never sees it.
    await tester.tapAt(tester.getCenter(find.descendant(of: find.byType(StatusBarFooter), matching: find.text('Synced 3 QSOs')).first));
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Open dialog'), findsNothing, reason: 'the footer stays modal: its rows open dialogs of their own');

    await tearDownDialog(tester);
  });
}
