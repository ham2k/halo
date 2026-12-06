// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A find narrowing QsoList changes the rows shown on every keystroke and the
// whole log on none. The whole log's pass — numbering and measuring every
// contact — runs once per log, not once per keystroke, or typing a callsign
// into an operation of 100,000 contacts walks all of them each time.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';

final _day = DateTime.utc(2026, 10, 11, 12).millisecondsSinceEpoch;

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

/// [count] contacts a minute apart, oldest first: the first is number 1.
List<Qso> _log(int count) => [for (var i = 0; i < count; i++) _qso('K${i}AA', _day + i * 60000)];

Widget _host(List<Qso> qsos, {List<Qso>? log}) => MaterialApp(
  theme: buildHaLoTheme(Brightness.light),
  home: Scaffold(
    body: QsoList(qsos: qsos, log: log, onSelect: (_) {}),
  ),
);

/// The Number column's text on [call]'s row.
String _numberOn(WidgetTester tester, String call) {
  final row = find.ancestor(of: find.text(call), matching: find.byType(Row)).first;
  return tester.widgetList<Text>(find.descendant(of: row, matching: find.byType(Text))).first.data ?? '';
}

void main() {
  testWidgets("a find's keystrokes reuse the whole log's pass, and its matches keep their numbers in it", (tester) async {
    final log = _log(50);
    await tester.pumpWidget(_host(log));
    await tester.pumpAndSettle();
    final passes = qsoListWholeLogPasses;

    // K3…, K37…, then back to the whole log: a new list of matches each time.
    for (final matches in [
      [
        for (final qso in log)
          if (qso.theirCall.startsWith('K3')) qso,
      ],
      [log[37]],
    ]) {
      await tester.pumpWidget(_host(matches, log: log));
      await tester.pumpAndSettle();
    }
    expect(_numberOn(tester, 'K37AA'), '38', reason: "a match is numbered by its place in the whole log, not among the matches");
    await tester.pumpWidget(_host(log));
    await tester.pumpAndSettle();

    expect(qsoListWholeLogPasses, passes, reason: 'the whole log never changed');
  });

  // The trap: the operation view hands the list a new ThemeData on rebuilds
  // that change nothing about it, so a cache keyed on the theme object runs
  // the whole log's pass on every keystroke anywhere in the view.
  testWidgets('a rebuild under a new but equal theme reuses the pass', (tester) async {
    final log = _log(50);
    Widget host() => MaterialApp(
      theme: buildHaLoTheme(Brightness.light),
      home: Scaffold(
        body: Builder(
          builder: (context) => Theme(
            data: Theme.of(context).copyWith(),
            child: QsoList(qsos: log, onSelect: (_) {}),
          ),
        ),
      ),
    );
    await tester.pumpWidget(host());
    await tester.pumpAndSettle();
    final passes = qsoListWholeLogPasses;

    await tester.pumpWidget(host());
    await tester.pumpAndSettle();
    expect(qsoListWholeLogPasses, passes);
  });

  // A contact logged, and its lookup landing a moment later, each hand the
  // list a new log: walked and measured again each time, every Enter in an
  // operation of 32,000 contacts pays for all of them.
  testWidgets('a contact logged at the end, or edited where it stands, is measured without walking the log again', (tester) async {
    final log = _log(50);
    await tester.pumpWidget(_host(log));
    await tester.pumpAndSettle();
    final passes = qsoListWholeLogPasses;

    final longer = [...log, _qso('W1AW/1234567', _day + 50 * 60000)];
    await tester.pumpWidget(_host(longer));
    await tester.pumpAndSettle();
    expect(_numberOn(tester, 'W1AW/1234567'), '51');

    final edited = [...longer]..[50] = Qso(uuid: 'W1AW/1234567', operationUuid: '', data: {...longer[50].data, 'notes': 'guessed'});
    await tester.pumpWidget(_host(edited));
    await tester.pumpAndSettle();
    expect(qsoListWholeLogPasses, passes);
  });

  // Carried forward, the widths must be exactly the ones a fresh pass
  // measures, step after step: a column that never shrinks back, a Mode
  // column that stays after the only other mode is edited away, or a stop
  // row's count that misses a contact, would each stay wrong until the
  // operation is opened again.
  testWidgets('a carried log lays out exactly as one measured afresh, and a change it cannot carry is measured afresh', (tester) async {
    Qso contact(String uuid, int minute, Map<String, dynamic> data) =>
        Qso(uuid: uuid, operationUuid: '', data: {'uuid': uuid, 'band': '20m', 'mode': 'CW', 'freq': 14025.0, 'startAtMillis': _day + minute * 60000, ...data});
    Qso event(String uuid, int minute, String kind) => Qso(
      uuid: uuid,
      operationUuid: '',
      data: {
        'uuid': uuid,
        'band': 'event',
        'startAtMillis': _day + minute * 60000,
        'event': {'event': kind},
      },
    );
    var log = <Qso>[
      event('s', 0, 'start'),
      for (var i = 1; i <= 8; i++)
        contact('c$i', i, {
          'their': {'call': 'K${i}AA', 'sent': '599'},
          'our': {'sent': '599'},
        }),
    ];

    /// What the list draws, and where: every text, with its left edge and width.
    List<String> layout() => [
      for (final element in find.descendant(of: find.byType(QsoList), matching: find.byType(RichText)).evaluate())
        '${(element.widget as RichText).text.toPlainText()}@${tester.getRect(find.byWidget(element.widget)).left.round()}+${tester.getRect(find.byWidget(element.widget)).width.round()}',
    ];
    // A new key is a new list, measuring its log afresh.
    var fresh = 0;
    Widget hosted(List<Qso> qsos) => KeyedSubtree(key: ValueKey(fresh), child: _host(qsos));
    Future<void> step(String what, List<Qso> next, {required bool carried}) async {
      final passes = qsoListWholeLogPasses;
      await tester.pumpWidget(hosted(next));
      await tester.pumpAndSettle();
      expect(qsoListWholeLogPasses, carried ? passes : passes + 1, reason: '$what: ${carried ? 'carried' : 'measured afresh'}');
      final shown = layout();
      fresh++;
      await tester.pumpWidget(hosted(next));
      await tester.pumpAndSettle();
      expect(shown, layout(), reason: what);
      log = next;
    }

    await tester.pumpWidget(hosted(log));
    await tester.pumpAndSettle();

    await step('a longer call logged, with an exchange and notes', [
      ...log,
      contact('c9', 9, {
        'their': {'call': 'VE3/W1AW/QRP', 'exchange': '05 ON', 'sent': '579'},
        'notes': 'loud',
      }),
    ], carried: true);
    await step('the longest call edited shorter, its exchange and notes dropped', [
      ...log.sublist(0, 9),
      contact('c9', 9, {
        'their': {'call': 'VE3AA', 'sent': '579'},
      }),
    ], carried: true);
    await step('a contact edited to a second mode', [
      ...log.sublist(0, 3),
      contact('c3', 3, {
        'their': {'call': 'K3AA'},
        'mode': 'SSB',
        'freq': 14250.0,
      }),
      ...log.sublist(4),
    ], carried: true);
    await step('the second mode edited away again', [
      ...log.sublist(0, 3),
      contact('c3', 3, {
        'their': {'call': 'K3AA', 'sent': '599'},
        'our': {'sent': '599'},
      }),
      ...log.sublist(4),
    ], carried: true);
    await step('a stop row logged', [...log, event('e', 10, 'stop')], carried: true);
    await step('a frequency needing Hz digits', [
      ...log,
      contact('c11', 11, {
        'their': {'call': 'K0AA'},
        'freq': 14025.125,
      }),
    ], carried: true);
    await step('a contact deleted where it stands', [
      ...log.sublist(0, 2),
      Qso(uuid: 'c2', operationUuid: '', deleted: true, data: log[2].data),
      ...log.sublist(3),
    ], carried: false);
  });
}
