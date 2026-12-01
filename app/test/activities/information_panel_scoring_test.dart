// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Info pane is where a contester checks their running score without
// exporting a Cabrillo file, so a contest's summary reaching it — in full,
// per-band table and all — is the point. This pane already silently lost its
// scoring block once when `local_data.scoring` became per-scorer, with no test
// to catch it; these cover both the core lines and a contest's own section.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';

import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/chase_service.dart' show ChaseSummary;
import 'package:ham2k_logger/views/operation/information_panel.dart';

/// What ScoringService caches once core and CQ WW have both scored.
Operation _operation() => Operation(
  uuid: 'op-1',
  data: {
    'stationCall': 'N0DEV',
    'refs': [
      {'type': 'cqww', 'mode': 'CW', 'shortLabel': 'CQ WW CW'},
    ],
  },
  localData: {
    'scoring': {
      'core': {
        'operationSummary': {
          'qsoCount': {'key': 'qsoCount', 'total': 12, 'duplicates': 2},
          'dxcc': {
            'key': 'dxcc',
            'total': 3,
            'label': '3 DXCC Entities',
            'entities': {'K': 5, 'DL': 4, 'JA': 3},
          },
          'bandsAndModes': {'key': 'bandsAndModes', 'total': 4, 'label': '2 Bands, 2 Modes', 'longSummary': '**80m**: 2 SSB\n**30m**: 10 — 6 CW, 4 SSB'},
        },
      },
      'cqww': {
        'operationSummary': {
          'cqww': {
            'key': 'cqww',
            'icon': 'earth',
            'total': 72,
            'label': '18 × 4',
            'summary': '72',
            'longSummary': '**20m**: 4 QSOs, 12 pts, 2 mults\n**40m**: 2 QSOs, 6 pts, 2 mults',
          },
        },
      },
    },
  },
);

/// Two-day operation: `core.qsoCount` per day, plus a day-scoped `pota`
/// activation tally — mirrors what `mergedDaySections` actually produces
/// (namespaced `<scorerKey>.<tallyKey>` keys, `for: 'day'` on the tally).
Operation _twoDayOperation() => Operation(
  uuid: 'op-days',
  data: {'stationCall': 'N0DEV', 'refs': []},
  localData: {
    'scoring': {
      'core': {
        'daySections': [
          {
            'day': 100,
            'scores': {
              'qsoCount': {'key': 'qsoCount', 'for': 'day', 'total': 3, 'count': 3},
            },
          },
          {
            'day': 200,
            'scores': {
              'qsoCount': {'key': 'qsoCount', 'for': 'day', 'total': 5, 'count': 5},
            },
          },
        ],
        'operationSummary': {
          'qsoCount': {'key': 'qsoCount', 'total': 8},
        },
      },
      'pota': {
        'daySections': [
          {
            'day': 100,
            'scores': {
              'activation': {'key': 'activation', 'for': 'day', 'icon': 'pine-tree', 'total': 3, 'label': 'POTA: 3 activation QSOs'},
            },
          },
          {'day': 200, 'scores': {}},
        ],
        'operationSummary': {},
      },
    },
  },
);

Future<void> _pump(
  WidgetTester tester,
  Operation operation, {
  List<Qso> qsos = const [],
  List<Map<String, dynamic>> activityControls = const [],
  List<ChaseSummary> chaseSummaries = const [],
}) async {
  await tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(
        home: Scaffold(
          body: InformationPanel(operation: operation, qsos: qsos, activityControls: activityControls, chaseSummaries: chaseSummaries),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a contest summary reaches the pane in full, under its own tally label', (tester) async {
    await _pump(tester, _operation());

    // No separate per-scorer heading — the tally's own label IS the
    // section's title, so "cqww" (the bare extension key) never appears.
    expect(find.text('cqww'), findsNothing);

    // The tally's label...
    expect(find.text('18 × 4'), findsOneWidget);
    // ...but not its bare `summary` score: a tally with a `longSummary` (the
    // per-band table below) already carries that number, so a redundant "72"
    // beside the label is left out.
    expect(find.text('72'), findsNothing);

    // The per-band breakdown renders as markdown rather than being dropped or
    // shown as literal asterisks.
    final markdown = tester.widgetList<MarkdownBody>(find.byType(MarkdownBody));
    expect(markdown.any((m) => m.data.contains('**20m**: 4 QSOs, 12 pts, 2 mults')), isTrue);
    // Single newlines must break lines — otherwise the table reads as one
    // run-on paragraph.
    expect(markdown.any((m) => m.softLineBreak == true), isTrue);
  });

  testWidgets('core\'s per-band breakdown reaches the pane, through the same generic render as any other scorer', (tester) async {
    await _pump(tester, _operation());

    final markdown = tester.widgetList<MarkdownBody>(find.byType(MarkdownBody));
    expect(markdown.any((m) => m.data.contains('**30m**: 10 — 6 CW, 4 SSB')), isTrue);
  });

  testWidgets('a tally with no longSummary keeps its score badge', (tester) async {
    // The opposite case from cqww's: nothing else on the line carries the
    // number, so it is not redundant here.
    final operation = Operation(
      uuid: 'op-3',
      data: {'stationCall': 'N0DEV'},
      localData: {
        'scoring': {
          'simple-contest': {
            'operationSummary': {
              'contest': {'key': 'contest', 'icon': 'flag-checkered', 'label': 'Contest', 'summary': '42'},
            },
          },
        },
      },
    );
    await _pump(tester, operation);
    expect(find.text('42'), findsOneWidget);
  });

  testWidgets('a tally that sets summaryWithDetail keeps its score badge above its detail', (tester) async {
    // A points total the detail below breaks down rather than restates.
    final operation = Operation(
      uuid: 'op-4',
      data: {'stationCall': 'N0DEV'},
      localData: {
        'scoring': {
          'ki2d-hrwbota': {
            'operationSummary': {
              'hrwbota': {'key': 'hrwbota', 'label': 'HRWBOTA', 'summary': '36 pts', 'summaryWithDetail': true, 'longSummary': 'You worked 9 hosts.'},
            },
          },
        },
      },
    );
    await _pump(tester, operation);
    expect(find.text('36 pts'), findsOneWidget);
    expect(tester.widgetList<MarkdownBody>(find.byType(MarkdownBody)).any((m) => m.data.contains('You worked 9 hosts.')), isTrue);
  });

  testWidgets('a tally icon is tinted with its own extension\'s accent color, not the QSO rows\' neutral foreground (APP-20)', (tester) async {
    await _pump(
      tester,
      _operation(),
      activityControls: [
        {
          'icon': 'earth',
          'color': '#FF00FF',
          'input': {'refType': 'cqww'},
        },
      ],
    );

    final finder = find.byIcon(MdiIcons.earth);
    final icon = tester.widget<Icon>(finder);
    final scheme = Theme.of(tester.element(finder)).colorScheme;
    expect(icon.color, const Color(0xFFFF00FF));
    expect(icon.color, isNot(scheme.onSurface));
  });

  testWidgets('a tally icon falls back to plain grey when its extension declares no accent color (APP-20)', (tester) async {
    await _pump(tester, _operation());

    final finder = find.byIcon(MdiIcons.earth);
    final icon = tester.widget<Icon>(finder);
    final scheme = Theme.of(tester.element(finder)).colorScheme;
    expect(icon.color, scheme.onSurfaceVariant);
  });

  testWidgets('the duplicate count still reaches the pane', (tester) async {
    await _pump(tester, _operation());
    // `duplicates` lives in `qsoCount`'s own tally field, not a label, so
    // it's rendered as its own line rather than through the generic
    // tally-row loop (which skips `qsoCount` entirely).
    expect(find.textContaining('2'), findsWidgets);
    expect(find.textContaining('Duplicates'), findsOneWidget);
    expect(find.textContaining('DXCC'), findsWidgets);
  });

  testWidgets('an operation with no scoring yet renders without a contest section', (tester) async {
    await _pump(tester, Operation(uuid: 'op-2', data: {'stationCall': 'N0DEV'}));
    expect(find.text('Operation Stats'), findsOneWidget);
    expect(find.byType(MarkdownBody), findsNothing);
  });

  testWidgets('a legacy pre-scorer-keyed blob shows no orphaned "Scoring" heading', (tester) async {
    // The flat `{daySections, operationSummary}` shape `scoring_summaries.dart`
    // predates the per-scorer nesting: `orderedScorerKeys` sees the two
    // top-level keys but neither resolves to an actual scorer, so nothing
    // renders under them — the heading above must not show either.
    final operation = Operation(
      uuid: 'op-legacy',
      data: {'stationCall': 'N0DEV'},
      localData: {
        'scoring': {
          'operationSummary': {
            'qsoCount': {'key': 'qsoCount', 'total': 4},
          },
          'daySections': [
            {'day': 1, 'scores': {}},
          ],
        },
      },
    );
    await _pump(tester, operation);
    expect(find.text('Scoring'), findsNothing);
  });

  testWidgets('the pane scrolls, so a long contest table cannot push content out of reach', (tester) async {
    await _pump(tester, _operation());
    expect(find.byType(ReorderableListView), findsOneWidget);
    expect(tester.widget<ReorderableListView>(find.byType(ReorderableListView)).physics, isNot(isA<NeverScrollableScrollPhysics>()));
  });

  testWidgets('never shows the station callsign — the pane is stats and scoring, not identity', (tester) async {
    await _pump(tester, _operation());
    expect(find.text('N0DEV'), findsNothing);
  });

  testWidgets('a multi-day operation gets a per-day section, one day-scoped tally each', (tester) async {
    await _pump(tester, _twoDayOperation());

    // Both days' QSO counts reach the pane...
    expect(find.textContaining('3 QSOs'), findsOneWidget);
    expect(find.textContaining('5 QSOs'), findsOneWidget);
    // ...and day one's activity tally, day-scoped, reaches it too.
    expect(find.text('POTA: 3 activation QSOs'), findsOneWidget);
  });

  testWidgets('a single-day operation gets no per-day section at all', (tester) async {
    final operation = Operation(
      uuid: 'op-oneday',
      data: {'stationCall': 'N0DEV'},
      localData: {
        'scoring': {
          'core': {
            'daySections': [
              {
                'day': 100,
                'scores': {
                  'qsoCount': {'key': 'qsoCount', 'for': 'day', 'total': 3, 'count': 3},
                },
              },
            ],
            'operationSummary': {
              'qsoCount': {'key': 'qsoCount', 'total': 3},
            },
          },
        },
      },
    );
    await _pump(tester, operation);
    // The per-day date line would otherwise restate what Operation Totals
    // already says for a one-day log.
    expect(find.textContaining('3 QSOs'), findsNothing);
  });

  testWidgets('grid: true renders monospace with worked entries struck and full-strength', (tester) async {
    final operation = Operation(
      uuid: 'op-grid',
      data: {'stationCall': 'N0DEV'},
      localData: {
        'scoring': {
          'core': {
            'operationSummary': {
              'statesAndProvinces': {'key': 'statesAndProvinces', 'total': 1, 'label': '1 State', 'longSummary': 'AL  **~~AK~~**  AZ', 'grid': true},
            },
          },
        },
      },
    );
    await _pump(tester, operation);

    final markdown = tester.widget<MarkdownBody>(find.byType(MarkdownBody));
    expect(markdown.styleSheet?.p?.fontFamily, 'RobotoMono');
    expect(markdown.styleSheet?.del, isNotNull);
    expect(markdown.styleSheet?.del?.fontFamily, 'RobotoMono');
  });

  testWidgets('without grid: true, longSummary renders in the plain proportional font', (tester) async {
    await _pump(tester, _operation());

    final markdown = tester.widgetList<MarkdownBody>(find.byType(MarkdownBody));
    final cqww = markdown.firstWhere((m) => m.data.contains('20m'));
    expect(cqww.styleSheet?.p?.fontFamily, isNot('RobotoMono'));
  });

  // A checklist's own breakdown (each reference and what it was worked on)
  // is only in its longSummary: dropped, the section reads as a bare count.
  testWidgets('a checklist tally draws its longSummary under its one-line sentence', (tester) async {
    const program = ChasingProgram(key: 'ki2d-12-days', label: '12 Days', version: 1, editions: ChasingEditions.annual);
    await _pump(
      tester,
      _operation(),
      chaseSummaries: [
        (
          program: program,
          holder: 'N0DEV',
          edition: '2026',
          tallies: {
            'stations': {
              'key': 'stations',
              'icon': 'gift',
              'total': 1,
              'label': '1 of 12 gifts',
              'summary': 'Certificate',
              'longSummary': '`W2P` ✅ 🍐 Partridge\n&emsp;&emsp;SSB 20m',
            },
          },
        ),
      ],
    );

    expect(find.text('1 of 12 gifts, Certificate'), findsOneWidget);
    final markdown = tester.widgetList<MarkdownBody>(find.byType(MarkdownBody));
    expect(markdown.any((m) => m.data.contains('`W2P` ✅ 🍐 Partridge')), isTrue);
  });

  testWidgets('leads with the basic stats block (count/duration, then rate)', (tester) async {
    final qsos = [
      for (var i = 0; i < 11; i++)
        Qso(
          uuid: 'q$i',
          operationUuid: 'op-1',
          data: {
            'their': {'call': 'W1AW$i'},
            'startAtMillis': i * 60000,
          },
        ),
    ];
    await _pump(
      tester,
      Operation(uuid: 'op-1', data: {'stationCall': 'N0DEV'}),
      qsos: qsos,
    );

    expect(find.text('Operation Stats'), findsOneWidget);
    expect(find.textContaining('11 QSOs in'), findsOneWidget);
    expect(find.textContaining('Q/h for last 10'), findsOneWidget);
  });
}
