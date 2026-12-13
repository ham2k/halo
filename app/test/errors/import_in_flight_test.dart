// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A quit during an ADIF import keeps what was written and drops the rest of
// the file. Without the mark, the operator finds a log that is part of the
// file and nothing saying so; without the question, a desktop quit cuts the
// import short with no chance to wait for it.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ham2k_logger/config/navigation.dart';
import 'package:ham2k_logger/services/error_policy.dart';
import 'package:ham2k_logger/services/import_in_flight.dart';
import 'package:ham2k_logger/services/status_bar_service.dart';

Future<SharedPreferences> _prefs() async {
  SharedPreferences.setMockInitialValues({});
  return SharedPreferences.getInstance();
}

void main() {
  tearDown(() {
    ImportInFlight.current = null;
    ErrorPolicy.appIsExiting = false;
  });

  test('an import cut short is told at the next start, once', () async {
    final prefs = await _prefs();
    final import = await ImportInFlight.begin(prefs, filename: 'contest.adi', total: 5000);
    import.progress(1774);
    // The process ends here: nothing after the last chunk runs.

    final statusBar = StatusBarService(prefs);
    showUnfinishedImportNotice(prefs, statusBar);
    final notice = statusBar.activeNotices.single;
    expect(notice.text, t.notices.unfinishedImport(filename: 'contest.adi', total: '5,000'));
    expect(notice.persist, isFalse, reason: 'a later launch would say "while importing" about a session that ended cleanly');

    final later = StatusBarService(prefs);
    showUnfinishedImportNotice(prefs, later);
    expect(later.activeNotices, isEmpty, reason: 'one cut-short import is not news at every start');
  });

  test('an import that ended leaves nothing to tell', () async {
    final prefs = await _prefs();
    final import = await ImportInFlight.begin(prefs, filename: 'contest.adi', total: 10);
    import.progress(10);
    await import.end();

    expect(ImportInFlight.current, isNull, reason: 'the next quit has no import to ask about');
    final statusBar = StatusBarService(prefs);
    showUnfinishedImportNotice(prefs, statusBar);
    expect(statusBar.activeNotices, isEmpty);
  });

  // "Quit anyway" closes the database under the import, whose next chunk
  // then fails: that failure is the cut short, not a failure it told of.
  test('a write failing because the app is quitting keeps the mark', () async {
    final prefs = await _prefs();
    final import = await ImportInFlight.begin(prefs, filename: 'contest.adi', total: 5000);
    ErrorPolicy.appIsExiting = true;
    await import.end(failed: true);
    expect(prefs.getString(unfinishedImportKey), isNotNull);

    ErrorPolicy.appIsExiting = false;
    await import.end(failed: true);
    expect(prefs.getString(unfinishedImportKey), isNull, reason: 'any other failure is told on the spot');
  });

  group('the quit question', () {
    Future<void> mount(WidgetTester tester) => tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(navigatorKey: navigatorKey, home: const Scaffold()),
      ),
    );

    testWidgets('is not asked with no import running', (tester) async {
      await mount(tester);
      expect(await confirmQuitDuringImport(), isTrue);
      expect(find.byType(Dialog), findsNothing);
    });

    for (final (button, quits) in [(t.notices.quitDuringImportKeep, false), (t.notices.quitDuringImportQuit, true)]) {
      testWidgets('"$button" ${quits ? 'quits' : 'keeps the app open'}', (tester) async {
        await mount(tester);
        final import = await tester.runAsync(() async => ImportInFlight.begin(await _prefs(), filename: 'contest.adi', total: 5000));
        import!.progress(887);

        final answer = confirmQuitDuringImport();
        await tester.pumpAndSettle();
        expect(find.text(t.notices.quitDuringImport(filename: 'contest.adi', written: '887', total: '5,000')), findsOneWidget);
        await tester.tap(find.text(button));
        await tester.pumpAndSettle();
        expect(await answer, quits);
      });
    }

    testWidgets('a second quit while it is up gets the same answer, not a second dialog', (tester) async {
      await mount(tester);
      await tester.runAsync(() async => ImportInFlight.begin(await _prefs(), filename: 'contest.adi', total: 5000));
      final first = confirmQuitDuringImport();
      await tester.pumpAndSettle();
      final second = confirmQuitDuringImport();
      await tester.pumpAndSettle();
      expect(find.byType(Dialog), findsOneWidget);
      await tester.tap(find.text(t.notices.quitDuringImportKeep));
      await tester.pumpAndSettle();
      expect([await first, await second], [false, false]);
    });

    // Otherwise "Keep importing" cancels a quit with nothing left to keep.
    testWidgets('an import that ends while it is up lets the quit go on', (tester) async {
      await mount(tester);
      final import = await tester.runAsync(() async => ImportInFlight.begin(await _prefs(), filename: 'contest.adi', total: 5000));
      final answer = confirmQuitDuringImport();
      await tester.pumpAndSettle();
      import!.progress(2661);
      await tester.pump();
      expect(find.textContaining('2,661'), findsOneWidget, reason: 'the count keeps up while the question is open');

      await tester.runAsync(import.end);
      await tester.pumpAndSettle();
      expect(find.byType(Dialog), findsNothing);
      expect(await answer, isTrue);
    });
  });
}
