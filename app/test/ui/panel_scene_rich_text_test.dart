// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A scene's `richText` control: what a CW decoder shows its copy in. A run
// is a word the operator can click to use, so a click must reach the run
// under it and no other, and none may be lost; and the newest copy must stay
// in view while the operator is not reading back.
import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/services/panel_content_budgets.dart';
import 'package:ham2k_logger/views/operation/panel_scene/scene_model.dart';
import 'package:ham2k_logger/views/operation/panel_scene/scene_view.dart';

Map<String, dynamic> copy(List<Map<String, dynamic>> runs, {Map<String, dynamic> extra = const {}}) => {
  'version': 1,
  'width': 300,
  'height': 120,
  'values': const <String, double>{},
  'strings': const <String, String>{},
  'layers': const <Map<String, dynamic>>[],
  'controls': [
    {'id': 'copy', 'kind': 'richText', 'label': 'Copy', 'x': 0, 'y': 0, 'width': 300, 'height': 120, 'runs': runs, ...extra},
  ],
};

const cq = {'text': 'CQ TEST '};
const call = {
  'text': '9A1A',
  'id': '9A1A',
  'event': 'call',
  'weight': 700,
  'menu': [
    {'label': 'Use as call', 'event': 'call'},
    {'label': 'Spot it', 'event': 'spot'},
  ],
};
const report = {'text': ' 5NN '};
const county = {'text': 'ZG', 'id': 'ZG', 'event': 'exchange'};

Future<void> show(WidgetTester tester, Map<String, dynamic> doc, {SceneEventHandler? onEvent}) async {
  await tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 300,
              height: 120,
              child: DockPaneVisibility(
                visible: true,
                child: PanelSceneView(scene: PanelScene(doc), onEvent: onEvent),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

/// The middle of the glyphs of [text] in the control's paragraph.
Offset centerOf(WidgetTester tester, String text) {
  final paragraph = tester.renderObject<RenderParagraph>(find.byType(RichText).first);
  final plain = paragraph.text.toPlainText();
  final start = plain.indexOf(text);
  final box = paragraph.getBoxesForSelection(TextSelection(baseOffset: start, extentOffset: start + text.length)).first.toRect();
  return paragraph.localToGlobal(box.center);
}

void main() {
  group('the document is refused', () {
    void refused(Map<String, dynamic> doc, String why, [Matcher matcher = throwsFormatException]) => expect(() => PanelScene(doc), matcher, reason: why);

    test('but not a well-formed one, so each refusal below is for its own reason', () {
      expect(PanelScene(copy([cq, call, report, county], extra: {'followEnd': true, 'style': 'mono'})).controls.single.richText!.runs, hasLength(4));
    });

    // A decoder's first render comes before it has copied anything.
    test('but not one with no runs yet', () {
      final doc = copy([]);
      ((doc['controls'] as List).single as Map).remove('runs');
      expect(PanelScene(doc).controls.single.richText!.runs, isEmpty);
    });

    test('where the control could not say what was clicked', () {
      refused(copy([cq], extra: {'event': 'copy'}), "an event for the whole control says nothing of the run under the click");
      refused(
        copy([
          {'text': 'X', 'menu': []},
        ]),
        'an empty menu opens on nothing',
      );
      refused(
        copy([
          {'text': 'X', 'weight': 950},
        ]),
        'a weight no font has',
      );
      refused(
        copy([
          {'text': 'X', 'style': 'tiny'},
        ]),
        'a typography role the app does not have',
      );
      refused(
        copy([
          {'text': 'X', 'width': 0},
        ]),
        'a box with no width shows nothing',
      );
    });

    test('past its budget, as a budget', () {
      refused(copy([for (var i = 0; i < 2001; i++) cq]), 'too many runs to lay out each render', throwsA(isA<PanelContentRefusal>()));
      refused(
        copy([
          {'text': 'E' * 20001},
        ]),
        'too much text to lay out each render',
        throwsA(isA<PanelContentRefusal>()),
      );
    });

    test('runs belong to rich text alone', () {
      refused({
        ...copy([]),
        'controls': [
          {
            'id': 'label',
            'kind': 'nativeText',
            'label': 'Label',
            'x': 0,
            'y': 0,
            'width': 10,
            'height': 10,
            'runs': [cq],
          },
        ],
      }, 'runs on another kind would be silently ignored');
    });
  });

  testWidgets('a tap on a run sends its event, naming the run; a tap beside it sends nothing', (tester) async {
    final events = <Map<String, dynamic>>[];
    await show(
      tester,
      copy([cq, call, report, county]),
      onEvent: (event) async {
        events.add(event);
        return {};
      },
    );

    await tester.tapAt(centerOf(tester, 'ZG'));
    await tester.pumpAndSettle();
    expect(events.single, allOf(containsPair('action', 'exchange'), containsPair('layer', 'ZG'), containsPair('phase', 'activate')));

    // The nearest character to a click past the line's end is in the last
    // run; the click is still on nothing.
    final paragraph = tester.renderObject<RenderParagraph>(find.byType(RichText).first);
    await tester.tapAt(paragraph.localToGlobal(Offset(paragraph.size.width - 2, 4)));
    await tester.tapAt(centerOf(tester, 'CQ'));
    await tester.pumpAndSettle();
    expect(events, hasLength(1), reason: 'blank space and a run with no event send nothing');
  });

  // A decoder leads each over with a pill naming its station: pills of
  // their text's own widths leave every over's copy starting somewhere else.
  testWidgets('a boxed run is as wide as it says whatever its text, in its own role, and a click on it or past it finds its run', (tester) async {
    final events = <Map<String, dynamic>>[];
    const pill = {'text': '600 Hz · 28 WPM', 'id': 'pill-1', 'event': 'follow', 'width': 110, 'style': 'label', 'background': '#1686F0'};
    const short = {'text': 'N0DEV', 'id': 'pill-2', 'event': 'follow', 'width': 110, 'style': 'label', 'background': '#E69119'};
    await show(
      tester,
      copy([pill, cq, call, report, short, county], extra: {'style': 'mono'}),
      onEvent: (event) async {
        events.add(event);
        return {};
      },
    );

    Finder box(String text) => find.ancestor(of: find.text(text), matching: find.byType(Container)).first;
    expect(tester.getSize(box('600 Hz · 28 WPM')).width, 110);
    expect(tester.getSize(box('N0DEV')).width, 110);
    final label = Theme.of(tester.element(find.text('N0DEV'))).textTheme.labelSmall!;
    expect(tester.widget<Text>(find.text('N0DEV')).style!.fontSize, label.fontSize, reason: "the run's role, not the control's mono");

    await tester.tapAt(tester.getCenter(box('N0DEV')));
    await tester.pumpAndSettle();
    // Each box is one character of the paragraph: counted as its text, every run after it is found off by that much.
    await tester.tapAt(centerOf(tester, 'ZG'));
    await tester.pumpAndSettle();
    expect(events.map((e) => e['layer']), ['pill-2', 'ZG']);
  });

  testWidgets('two runs clicked while the first is still being answered both arrive', (tester) async {
    final events = <Map<String, dynamic>>[];
    final answer = Completer<Map<String, Object>>();
    await show(
      tester,
      copy([cq, call, report, county]),
      onEvent: (event) {
        events.add(event);
        return events.length == 1 ? answer.future : Future.value(const <String, Object>{});
      },
    );

    await tester.tapAt(centerOf(tester, '9A1A'));
    await tester.pump();
    await tester.tapAt(centerOf(tester, 'ZG'));
    await tester.tapAt(centerOf(tester, '9A1A'));
    await tester.pump();
    answer.complete({});
    await tester.pumpAndSettle();
    expect(events.map((e) => e['layer']), ['9A1A', 'ZG', '9A1A']);
  });

  // The purge after a refused value keeps an action from acting on what the
  // extension refused; a run's click names its own run, and must still go.
  testWidgets('a refused value does not take a run clicked behind it with it', (tester) async {
    final doc = copy([cq, call])..['values'] = {'qrp': 0.0};
    ((doc['controls'] as List).single as Map)['height'] = 80;
    (doc['controls'] as List).add({
      'id': 'qrp',
      'kind': 'nativeSwitch',
      'label': 'QRP',
      'value': 'qrp',
      'event': 'set',
      'x': 0,
      'y': 85,
      'width': 300,
      'height': 30,
    });
    final actions = <String?>[];
    final gate = Completer<void>();
    await show(
      tester,
      doc,
      onEvent: (event) async {
        actions.add(event['action'] as String?);
        if (event['action'] == 'set') {
          await gate.future;
          throw StateError('refused');
        }
        return {};
      },
    );

    await tester.tap(find.text('QRP'));
    await tester.pump();
    await tester.tapAt(centerOf(tester, '9A1A'));
    await tester.pump();
    gate.complete();
    await tester.pumpAndSettle();
    expect(actions, ['set', 'call']);
  });

  // A decoder tells how sure it is by weight, thinner than the text around a
  // word as well as bolder, and strikes out a call already worked.
  testWidgets("a run's weight reaches the variable face, and its decorations combine", (tester) async {
    await show(
      tester,
      copy([
        cq,
        {'text': 'K1ABC', 'weight': 300, 'strikethrough': true},
        {'text': ' '},
        {'text': 'ZG', 'weight': 700, 'underline': true, 'strikethrough': true},
      ]),
    );
    final styles = <String, TextStyle?>{};
    tester.renderObject<RenderParagraph>(find.byType(RichText).first).text.visitChildren((span) {
      if (span is TextSpan && span.text != null) styles[span.text!] = span.style;
      return true;
    });

    final thin = styles['K1ABC']!;
    expect(thin.fontWeight, FontWeight.w300);
    expect(thin.fontVariations, [const FontVariation('wght', 300)], reason: 'the weight alone picks no thinner glyphs from a variable face');
    expect(thin.decoration, TextDecoration.lineThrough);
    expect(styles['ZG']!.decoration, TextDecoration.combine([TextDecoration.underline, TextDecoration.lineThrough]));
    expect(styles['CQ TEST ']!.fontVariations, isNull, reason: 'a run without a weight keeps the style its role gives it');
  });

  // A row hands its unflexed children no width to fill.
  testWidgets('placed in a row, it is as wide as its text', (tester) async {
    final doc = copy([cq, call]);
    ((doc['controls'] as List).single as Map).removeWhere((key, _) => const {'x', 'y', 'width', 'height'}.contains(key));
    doc['layout'] = {
      'row': [
        {'control': 'copy'},
      ],
    };
    await show(tester, doc);
    expect(tester.takeException(), isNull);
    expect(find.text('CQ TEST 9A1A', findRichText: true), findsOneWidget);
  });

  testWidgets("a right-click opens the run's menu, and the item picked is sent", (tester) async {
    final events = <Map<String, dynamic>>[];
    await show(
      tester,
      copy([cq, call]),
      onEvent: (event) async {
        events.add(event);
        return {};
      },
    );

    await tester.tapAt(centerOf(tester, '9A1A'), buttons: kSecondaryButton);
    await tester.pumpAndSettle();
    expect(events, isEmpty, reason: 'opening the menu is not a click on the run');
    await tester.tap(find.text('Spot it'));
    await tester.pumpAndSettle();
    expect(events.single, allOf(containsPair('action', 'spot'), containsPair('layer', '9A1A')));
  });

  testWidgets('a tap opens the menu of a run that has no event', (tester) async {
    await show(
      tester,
      copy([
        cq,
        {
          'text': 'K1ABC',
          'menu': [
            {'label': 'Use as call', 'event': 'call'},
          ],
        },
      ]),
      onEvent: (_) async => {},
    );

    await tester.tapAt(centerOf(tester, 'K1ABC'));
    await tester.pumpAndSettle();
    expect(find.text('Use as call'), findsOneWidget);
  });

  testWidgets('a disabled one shows its text and sends nothing', (tester) async {
    final events = <Map<String, dynamic>>[];
    await show(
      tester,
      copy([cq, county], extra: {'disabled': true}),
      onEvent: (event) async {
        events.add(event);
        return {};
      },
    );
    await tester.tapAt(centerOf(tester, 'ZG'));
    await tester.pumpAndSettle();
    expect(events, isEmpty);
  });

  group('followEnd', () {
    List<Map<String, dynamic>> lines(int count) => [
      for (var i = 0; i < count; i++) {'text': 'LINE $i\n'},
    ];
    ScrollPosition position(WidgetTester tester) => tester.state<ScrollableState>(find.byType(Scrollable)).position;

    testWidgets('keeps the newest copy in view until the operator scrolls back, and again once they return', (tester) async {
      await show(tester, copy(lines(30), extra: {'followEnd': true}));
      await tester.pump();
      expect(position(tester).pixels, position(tester).maxScrollExtent, reason: 'the newest line is in view from the start');
      expect(position(tester).maxScrollExtent, greaterThan(0), reason: 'the text outgrows the control, or this tests nothing');

      await show(tester, copy(lines(40), extra: {'followEnd': true}));
      await tester.pump();
      expect(position(tester).pixels, position(tester).maxScrollExtent, reason: 'text arriving follows the end');

      // Reading back: the copy arriving must not yank the operator away.
      await tester.drag(find.byType(Scrollable), const Offset(0, 200));
      await tester.pumpAndSettle();
      final reading = position(tester).pixels;
      await show(tester, copy(lines(50), extra: {'followEnd': true}));
      await tester.pump();
      expect(position(tester).pixels, reading);

      await tester.drag(find.byType(Scrollable), const Offset(0, -5000));
      await tester.pumpAndSettle();
      await show(tester, copy(lines(60), extra: {'followEnd': true}));
      await tester.pump();
      expect(position(tester).pixels, position(tester).maxScrollExtent, reason: 'back at the end, it follows again');
    });

    testWidgets('without it, new text leaves the scroll where it was', (tester) async {
      await show(tester, copy(lines(30)));
      await tester.pump();
      expect(position(tester).pixels, 0);
      await show(tester, copy(lines(40)));
      await tester.pump();
      expect(position(tester).pixels, 0);
    });
  });
}
