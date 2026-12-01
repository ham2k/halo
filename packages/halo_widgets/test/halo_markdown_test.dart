// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:math' as math;

// ignore: deprecated_member_use -- what flutter_markdown reads is what is tested
import 'package:flutter/material.dart' as legacy show Theme, TextSelectionTheme;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/halo_widgets.dart';

const _table = '''
| Band | QSOs |
|------|-----:|
| 20m  | 42   |
''';

Future<void> _pump(WidgetTester tester, {String data = _table, MarkdownStyleSheet Function(MarkdownStyleSheet base)? style}) => tester.pumpWidget(
  MaterialApp(
    home: Scaffold(
      body: HaloMarkdown(data: data, style: style),
    ),
  ),
);

MarkdownStyleSheet _sheet(WidgetTester tester) => tester.widget<MarkdownBody>(find.byType(MarkdownBody)).styleSheet!;

/// The alignment flutter_markdown gave the cell holding [text].
TextAlign? _cellAlign(WidgetTester tester, String text) {
  final cell = find.ancestor(of: find.text(text, findRichText: true), matching: find.byType(TableCell));
  return tester.widget<DefaultTextStyle>(find.descendant(of: cell, matching: find.byType(DefaultTextStyle)).first).textAlign;
}

void main() {
  group('tables', () {
    testWidgets('draw no border', (tester) async {
      await _pump(tester);
      final border = tester.widget<Table>(find.byType(Table)).border;
      // Null would not mean "no border": MarkdownBody merges the sheet onto
      // fromTheme's, so a null tableBorder brings the default grid back.
      expect(border, isNotNull);
      for (final side in [border!.top, border.right, border.bottom, border.left, border.horizontalInside, border.verticalInside]) {
        expect(side.style, BorderStyle.none);
      }
    });

    // A full-width table strands a short one's figures at the far edge of a
    // wide pane, away from the labels they belong to.
    testWidgets('take only the width their content needs', (tester) async {
      await _pump(tester);
      expect(tester.getSize(find.byType(Table)).width, lessThan(tester.getSize(find.byType(Scaffold)).width / 2));
    });

    // A table alone is the one block MarkdownBody hands its parent's width
    // unloosened, and a list — the Info and Summaries panes — hands down a
    // tight one, which a Table fills by stretching every column.
    testWidgets('take only the width their content needs under a parent that hands down its whole width', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ListView(children: const [HaloMarkdown(data: _table)]),
          ),
        ),
      );
      expect(tester.getSize(find.byType(Table)).width, lessThan(tester.getSize(find.byType(Scaffold)).width / 2));
    });

    // flutter_markdown puts a table of IntrinsicColumnWidths in a sideways
    // scroll view, where nothing narrows it: the columns past a narrow pane's
    // edge would be out of sight instead of wrapped.
    testWidgets('wrap inside a pane they would overrun, rather than scroll past its edge', (tester) async {
      final long = List.filled(20, 'word').join(' ');
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Align(
              alignment: Alignment.topLeft,
              child: SizedBox(width: 200, child: HaloMarkdown(data: '| Band | Note |\n| --- | --- |\n| 20m | $long |')),
            ),
          ),
        ),
      );
      expect(find.byType(SingleChildScrollView), findsNothing);
      expect(tester.getSize(find.byType(Table)).width, lessThanOrEqualTo(200));
      expect(tester.getSize(find.text(long, findRichText: true)).height, greaterThan(tester.getSize(find.text('20m', findRichText: true)).height));
    });

    // A Table never takes a column below its minimum, and paints the columns
    // that do not fit past its own edge: on a phone-width pane, a band table's
    // last columns would be cut off.
    testWidgets('break their longest words rather than run past a pane too narrow for them', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Align(
              alignment: Alignment.topLeft,
              child: SizedBox(
                width: 200,
                child: HaloMarkdown(data: '| Alphabet | Bravissimo | Charleston | Delectable |\n| --- | --- | --- | --- |\n| 1 | 2 | 3 | 4 |'),
              ),
            ),
          ),
        ),
      );
      expect(tester.getRect(find.text('Delectable', findRichText: true)).right, lessThanOrEqualTo(200));
    });

    testWidgets('pad cells thinly and align them to the top of a row that wraps', (tester) async {
      await _pump(tester);
      expect(tester.widget<Table>(find.byType(Table)).defaultVerticalAlignment, TableCellVerticalAlignment.top);
      final paddings = find.descendant(of: find.byType(TableCell), matching: find.byType(Padding));
      expect(tester.widget<Padding>(paddings.first).padding, const EdgeInsets.symmetric(horizontal: Space.xs, vertical: Space.xxs));
    });

    testWidgets('align a header left like its cells, unless its column says otherwise', (tester) async {
      await _pump(tester);
      // flutter_markdown centers an unaligned header over left-aligned cells.
      expect(_cellAlign(tester, 'Band'), TextAlign.left);
      expect(_cellAlign(tester, 'QSOs'), TextAlign.right);
    });

    // The reason the house style is the base `style` customises rather than a
    // pass applied after it: a call site that wants a bordered table can have one.
    testWidgets("take a call site's own style over the house one", (tester) async {
      await _pump(tester, style: (base) => base.copyWith(tableBorder: TableBorder.all()));
      expect(tester.widget<Table>(find.byType(Table)).border, TableBorder.all());
    });
  });

  group('the emoji font', () {
    // The test theme names no emoji fallback, unlike the app's, so whatever
    // carries one here got it from HaloMarkdown itself.
    testWidgets('reaches every block style, not just the paragraph', (tester) async {
      await _pump(tester);
      final sheet = _sheet(tester);
      for (final style in [sheet.p, sheet.h1, sheet.strong, sheet.code, sheet.listBullet, sheet.tableHead, sheet.tableBody]) {
        expect(style?.fontFamilyFallback, contains(emojiFontFamily));
      }
    });

    // A hand-built style replaces the theme's outright, fallback and all; the
    // font is added after `style` runs so that a call site cannot drop it.
    testWidgets('survives a style built from scratch', (tester) async {
      await _pump(
        tester,
        data: 'hi',
        style: (base) => base.copyWith(p: const TextStyle(fontSize: 14)),
      );
      expect(_sheet(tester).p?.fontFamilyFallback, contains(emojiFontFamily));
    });
  });

  // A family the app does not bundle (the generic `monospace`) leaves web to
  // a fallback that is neither fixed-width nor the size asked for, so a code
  // span stops lining up and reads as letter-spaced text.
  testWidgets('a code span is drawn in the bundled mono face', (tester) async {
    await _pump(tester, data: '`W2P`');
    expect(_sheet(tester).code?.fontFamily, 'RobotoMono');
  });

  group('images', () {
    testWidgets('draw as their alt text, and fetch nothing, with no MarkdownImages above', (tester) async {
      await _pump(tester, data: 'Look: ![a pixel](https://tracker.example/p.png)');
      expect(find.text('a pixel', findRichText: true), findsOneWidget);
      expect(find.byType(Image), findsNothing);
    });

    testWidgets('draw as nothing when they have no alt text', (tester) async {
      await _pump(tester, data: '![](https://tracker.example/p.png)');
      expect(find.byType(Image), findsNothing);
    });

    testWidgets('draw through the MarkdownImages above', (tester) async {
      final seen = <Uri>[];
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MarkdownImages(
              builder: (config) {
                seen.add(config.uri);
                return const SizedBox(key: Key('drawn'), width: 4, height: 4);
              },
              child: const HaloMarkdown(data: '![logo](assets/logo.png#16x8)'),
            ),
          ),
        ),
      );
      expect(find.byKey(const Key('drawn')), findsOneWidget);
      expect(seen.single.path, 'assets/logo.png');
    });

    testWidgets('draw afresh when the MarkdownImages above changes, the text the same', (tester) async {
      Widget pane(String drawn) => MaterialApp(
        home: Scaffold(
          body: MarkdownImages(
            builder: (config) => SizedBox(key: Key(drawn)),
            child: const HaloMarkdown(data: '![logo](assets/logo.png)'),
          ),
        ),
      );
      await tester.pumpWidget(pane('before'));
      expect(find.byKey(const Key('before')), findsOneWidget);
      await tester.pumpWidget(pane('after'));
      expect(find.byKey(const Key('after')), findsOneWidget);
    });

    testWidgets("a caller's own builder wins over the MarkdownImages above", (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MarkdownImages(
              builder: (config) => const SizedBox(key: Key('scope')),
              child: HaloMarkdown(
                data: '![logo](assets/logo.png)',
                sizedImageBuilder: (config) => const SizedBox(key: Key('own')),
              ),
            ),
          ),
        ),
      );
      expect(find.byKey(const Key('own')), findsOneWidget);
      expect(find.byKey(const Key('scope')), findsNothing);
    });
  });

  group('in the theme where it is drawn', () {
    Future<void> pumpIn(WidgetTester tester, {required Brightness app, Brightness? pinned, String data = 'hi'}) {
      final markdown = Scaffold(body: HaloMarkdown(data: data, selectable: true));
      return tester.pumpWidget(
        MaterialApp(
          theme: buildHaLoTheme(app),
          // At the root, as the app has it.
          // ignore: deprecated_member_use -- the app's own wiring
          builder: (context, child) => MaterialUiCompatibilityBridge(child: child!),
          home: pinned == null ? markdown : Theme(data: buildHaLoTheme(pinned), child: markdown),
        ),
      );
    }

    // flutter_markdown reads the framework's own Theme, a different type
    // from the app's. Bridged only at the app's root, it sees the root theme
    // everywhere: a light overlay in a dark app draws dark scrollbars and
    // fallback styles under its markdown.
    testWidgets('hands flutter_markdown a theme pinned below the app', (tester) async {
      await pumpIn(tester, app: Brightness.dark, pinned: Brightness.light);
      expect(legacy.Theme.of(tester.element(find.byType(MarkdownBody))).brightness, Brightness.light);
    });

    // The bridge carries colours and text styles, not the selection theme:
    // without it, selectable markdown draws its handles in `primary`, the
    // dark teal the house accent exists to keep off a dark surface.
    testWidgets('draws selection handles in the house accent', (tester) async {
      await pumpIn(tester, app: Brightness.dark);
      final selection = legacy.TextSelectionTheme.of(tester.element(find.byType(MarkdownBody)));
      expect(selection.selectionHandleColor, HaLoColors.dark.onSurfaceAccent);
    });

    for (final brightness in Brightness.values) {
      // `fromTheme`'s checkbox is `primaryColor`, which in dark mode is the
      // surface the check mark is drawn on.
      testWidgets('draws a task-list check that stands out from the surface (${brightness.name})', (tester) async {
        await pumpIn(tester, app: brightness, data: '- [x] done');
        final theme = buildHaLoTheme(brightness);
        expect(_contrast(_sheet(tester).checkbox!.color!, theme.colorScheme.surface), greaterThanOrEqualTo(3));
      });

      // `fromTheme`'s blockquote is a fixed light blue, under the dark
      // theme's light text.
      testWidgets('draws a blockquote its text reads on (${brightness.name})', (tester) async {
        await pumpIn(tester, app: brightness, data: '> note');
        final sheet = _sheet(tester);
        final fill = (sheet.blockquoteDecoration! as BoxDecoration).color!;
        expect(_contrast(sheet.blockquote!.color!, fill), greaterThanOrEqualTo(4.5));
      });
    }
  });
}

/// WCAG contrast ratio between two opaque colours.
double _contrast(Color a, Color b) {
  final la = a.computeLuminance(), lb = b.computeLuminance();
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}
