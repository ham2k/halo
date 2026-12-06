// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// QsoList builds day groups only near the view. An operation can span years
// — a whole log imported into one — and every day group built is a header
// that a find narrowing the list unmounts on every keystroke. The spacers
// standing in for the rest must never be what the operator sees.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';

final _firstDay = DateTime.utc(2020, 1, 1, 12).millisecondsSinceEpoch;
const _dayMillis = 24 * 60 * 60 * 1000;
final _callPattern = RegExp(r'^W\d+X$');

Qso _qso(String call, int startAtMillis) => Qso(
  uuid: call,
  operationUuid: '',
  data: {
    'uuid': call,
    'their': {'call': call},
    'band': '20m',
    'mode': 'CW',
    'startAtMillis': startAtMillis,
  },
);

/// One contact a day for [days] days, oldest first.
List<Qso> _years(int days) => [for (var d = 0; d < days; d++) _qso('W${d}X', _firstDay + d * _dayMillis)];

Widget _host(List<Qso> qsos, {bool newestFirst = false}) => MaterialApp(
  theme: buildHaLoTheme(Brightness.light),
  home: Scaffold(
    body: QsoList(qsos: qsos, onSelect: (_) {}, newestFirst: newestFirst),
  ),
);

int _headersBuilt() => find.byType(DayHeaderRow, skipOffstage: false).evaluate().length;

ScrollPosition _position(WidgetTester tester) => tester.state<ScrollableState>(find.byType(Scrollable).first).position;

/// The rows on screen leave no stretch of the viewport taller than two rows
/// uncovered: a spacer showing where a day group should be fails this.
void _expectViewFilled(WidgetTester tester, {required String at}) {
  final viewport = tester.getRect(find.byType(CustomScrollView));
  final row = QsoList.rowHeightOf(tester.element(find.byType(QsoList)));
  final rows = [
    for (final element in find.byWidgetPredicate((w) => w is Text && _callPattern.hasMatch(w.data ?? '')).evaluate())
      tester.getRect(find.byWidget(element.widget)),
  ]..sort((a, b) => a.top.compareTo(b.top));
  expect(rows, isNotEmpty, reason: 'no row on screen $at');
  var reached = viewport.top;
  for (final rect in rows.where((r) => r.bottom > viewport.top && r.top < viewport.bottom)) {
    expect(rect.top - reached, lessThan(row * 2), reason: 'a gap above the row at ${rect.top} $at');
    if (rect.bottom > reached) reached = rect.bottom;
  }
  expect(viewport.bottom - reached, lessThan(row * 2), reason: 'a gap at the bottom of the view $at');
}

void main() {
  // The trap: the viewport lays out every sliver to measure the list, and a
  // pinned header builds its child when laid out, so a group per day means a
  // header per day of the log, on screen or not.
  testWidgets('a log spanning years builds the headers of the days near the view, and opens on the newest', (tester) async {
    await tester.pumpWidget(_host(_years(2000)));
    await tester.pumpAndSettle();

    expect(_headersBuilt(), lessThan(60), reason: 'one per day would be 2000');
    expect(find.text('W1999X'), findsOneWidget, reason: 'the list opens at its live edge');
    _expectViewFilled(tester, at: 'at the live edge');
  });

  // What the operator does on every keystroke of a callsign: the find narrows
  // the list to the matches and widens it again.
  testWidgets('narrowing to a find and widening back keeps the window, and the live edge', (tester) async {
    final log = _years(2000);
    await tester.pumpWidget(_host(log));
    await tester.pumpAndSettle();

    // Checked on the frame the find lands in: the shorter list pulls the
    // position back without telling its listeners, and a window built for the
    // old offset would show that frame blank.
    await tester.pumpWidget(_host([log[3], log[1500]]));
    expect(find.text('W1500X'), findsOneWidget);
    await tester.pumpAndSettle();

    await tester.pumpWidget(_host(log));
    await tester.pumpAndSettle();
    expect(_headersBuilt(), lessThan(60));
    expect(find.text('W1999X'), findsOneWidget);
    _expectViewFilled(tester, at: 'after the find closes');
  });

  // The window moves on the position's own notification, before the frame
  // builds — so a jump lands on built rows in that same frame, never on a
  // spacer for one frame first.
  for (final newestFirst in [false, true]) {
    testWidgets('a jump anywhere in the list lands on rows in the same frame${newestFirst ? ', newest first' : ''}', (tester) async {
      await tester.pumpWidget(_host(_years(2000), newestFirst: newestFirst));
      await tester.pumpAndSettle();
      final position = _position(tester);
      for (final fraction in [0.0, 0.13, 0.5, 0.77, 0.999, 0.31, 1.0]) {
        position.jumpTo(position.maxScrollExtent * fraction);
        await tester.pump();
        _expectViewFilled(tester, at: 'after a jump to $fraction of the list');
      }
      expect(_headersBuilt(), lessThan(60));
    });
  }

  testWidgets('dragging through several screens keeps the view filled at every step', (tester) async {
    await tester.pumpWidget(_host(_years(2000)));
    await tester.pumpAndSettle();
    final viewport = tester.getRect(find.byType(CustomScrollView));
    for (var step = 0; step < 12; step++) {
      await tester.drag(find.byType(CustomScrollView), Offset(0, viewport.height * 0.7));
      await tester.pump();
      _expectViewFilled(tester, at: 'after drag $step');
    }
  });
}
