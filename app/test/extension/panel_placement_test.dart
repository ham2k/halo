// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// `onPlacement`: where a placed pane stands, told to its extension whether
// or not the pane ever renders.

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/services/panel_service.dart';
import 'package:ham2k_logger/views/operation/extension_panel.dart';
import 'package:material_ui/material_ui.dart';

import '../support/fake_panel_extensions.dart';

class _Source extends FakePanelExtensions implements PanelPlacementSink {
  _Source()
    : super(
        configs: {
          'ext:test:skim#1': {'band': '40m'},
        },
      );

  int renders = 0;
  final told = <Map<String, dynamic>>[];

  /// Whether the runtime offers the Skimmer panel: false once its extension
  /// has left it.
  bool offersSkim = true;

  /// Whether the panels are answered as the runtime does, a timer turn
  /// later, rather than at once as setUp needs.
  bool answersLater = false;

  /// Holds the panels' answer until it completes, as a slow bridge would.
  Future<void>? answerWhen;

  /// False as a runtime whose panels could not be read.
  bool answers = true;

  @override
  Future<List<Map<String, dynamic>>?> getExtensionPanels() async {
    // An answer from across the bridge comes after the turn that asked.
    if (answersLater) await Future<void>(() {});
    if (answerWhen case final gate?) await gate;
    if (!answers) return null;
    return [
      if (offersSkim) _skim,
      {'hookKey': 'test', 'key': 'note', 'title': 'Note'},
    ];
  }

  static const _skim = {
    'hookKey': 'test',
    'key': 'skim',
    'title': 'Skimmer',
    'multiple': true,
    'hearsPlacement': true,
    'form': [
      {'key': 'band', 'type': 'field'},
    ],
  };

  @override
  Future<Map<String, dynamic>?> renderPanel({required String hookKey, required String panelKey, required Map<String, dynamic> args}) async {
    renders++;
    return {'kind': 'markdown', 'content': 'ok'};
  }

  @override
  Future<bool> panelPlacement({required String hookKey, required String panelKey, required Map<String, dynamic> args}) async {
    told.add({...args, 'hookKey': hookKey, 'panelKey': panelKey});
    return heard;
  }

  /// What the next tellings answer: false as a hook that threw or timed out.
  bool heard = true;

  /// What each telling said, without the config.
  List<(bool, bool, bool)> get standings => [for (final t in told) (t['placed'] as bool, t['visible'] as bool, t['fullSize'] as bool)];
}

/// One pane of placement `ext:test:skim#1`, as a dock would hold it.
Widget _pane(PanelService panels, {Key? key, bool visible = true, bool fullSize = false, String id = 'ext:test:skim#1'}) => SizedBox(
  height: 100,
  child: DockPaneFullSize(
    fullSize: fullSize,
    child: DockPaneVisibility(
      visible: visible,
      child: ExtensionPanel(key: key, panel: panels[id]!, panels: panels, renderContext: const PanelRenderContext()),
    ),
  ),
);

Future<void> _show(WidgetTester tester, List<Widget> panes) => tester.pumpWidget(
  TranslationProvider(
    child: MaterialApp(
      home: Scaffold(body: Column(children: panes)),
    ),
  ),
);

/// Past the frame's end, where placements are told, and the config read,
/// which finishes only on the real event loop: its bound is a timer.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 1));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
  }
}

void main() {
  late _Source source;
  late PanelService panels;
  setUp(() async {
    source = _Source();
    panels = PanelService(source);
    await panels.refreshExtensionPanels();
  });
  tearDown(() => panels.dispose());

  // A pane on a tab nobody selected is never rendered: work meant to run
  // while it is there (a skimmer spotting from it) would never start if it
  // waited for a render.
  testWidgets('a pane behind a tab is placed without a render, and hears when it is seen, shown full size, and taken away', (tester) async {
    await _show(tester, [_pane(panels, visible: false)]);
    await _settle(tester);
    expect(source.renders, 0);
    expect(source.standings, [(true, false, false)]);
    expect(source.told.single, containsPair('instanceId', 'ext:test:skim#1'));
    expect(source.told.single, containsPair('panelKey', 'skim'));
    expect(source.told.single['config'], {'band': '40m'}, reason: 'the placement\'s own config, with no render to carry it');

    await _show(tester, [_pane(panels)]);
    await _settle(tester);
    await _show(tester, [_pane(panels, fullSize: true)]);
    await _settle(tester);
    await _show(tester, []);
    await _settle(tester);
    expect(source.standings, [(true, false, false), (true, true, false), (true, true, true), (false, false, false)]);
  });

  // The same placement shows in a view and in the one opened over it, and a
  // pane crossing to another dock is disposed and mounted again in a frame:
  // either way the pane is still there, and an extension that closed its
  // work on a removal would drop it under the operator.
  testWidgets('a placement shown twice stays placed until neither shows it, and a pane mounted again is never removed', (tester) async {
    await _show(tester, [_pane(panels, visible: false), _pane(panels, key: const ValueKey('top'))]);
    await _settle(tester);
    expect(source.standings, [(true, true, false)]);

    await _show(tester, [_pane(panels, visible: false)]);
    await _settle(tester);
    expect(source.standings.last, (true, false, false));

    await _show(tester, [_pane(panels, visible: false, key: const ValueKey('another dock'))]);
    await _settle(tester);
    expect(source.standings, hasLength(2), reason: 'disposed and mounted again in one frame');

    await _show(tester, []);
    await _settle(tester);
    expect(source.standings.last, (false, false, false));
  });

  // Every pane mounted, moved or covered would otherwise be a call into the
  // engine, for each of the many panels that never asked.
  testWidgets('a panel whose hook does not hear placements is never told', (tester) async {
    await _show(tester, [_pane(panels, id: 'ext:test:note')]);
    await _settle(tester);
    await _show(tester, []);
    await _settle(tester);
    expect(source.renders, 1);
    expect(source.told, isEmpty);
  });

  // Recorded as heard, a placement whose telling failed would never be told
  // again: a pane behind a tab would never start what it runs, and one
  // removed would never stop it.
  testWidgets('a placement whose telling failed is told again at the next pass', (tester) async {
    source.heard = false;
    await _show(tester, [_pane(panels, visible: false)]);
    await _settle(tester);
    expect(source.standings, [(true, false, false)]);
    source.heard = true;
    await panels.refreshExtensionPanels();
    await _settle(tester);
    expect(source.standings, [(true, false, false), (true, false, false)]);
    await panels.refreshExtensionPanels();
    await _settle(tester);
    expect(source.standings, hasLength(2), reason: 'heard once, it is not told again');
  });

  // A runtime that starts again (an extension turned on or off restarts it)
  // knows of no placement: without being told again, a skimmer's extension
  // would never open one for the pane already there.
  testWidgets('every placed pane is told again when the extensions restart', (tester) async {
    await _show(tester, [_pane(panels)]);
    await _settle(tester);
    source.runtimeGeneration.value++;
    await _settle(tester);
    expect(source.standings, [(true, true, false), (true, true, false)]);
  });

  // Turning an extension off (or its experiment) restarts the runtime
  // without it. Told from the panels the old runtime offered, its pane
  // would be told to a hook that is gone, and the failure reported as the
  // operator's problem.
  testWidgets("a restart that leaves a panel's extension out tells its pane nothing", (tester) async {
    await _show(tester, [_pane(panels)]);
    await _settle(tester);
    source.offersSkim = false;
    source.answersLater = true;
    source.runtimeGeneration.value++;
    await _settle(tester);
    expect(source.standings, [(true, true, false)]);
  });

  // The operation view coming back to the top, a resize, or the pane's
  // removal places it again while the new runtime's panels are still on the
  // bridge:
  // told then, from the old set's, a pane whose extension the restart
  // left out is told to a hook that is gone.
  testWidgets("a pane placed again before a restarted runtime's panels are read waits for them", (tester) async {
    await _show(tester, [_pane(panels)]);
    await _settle(tester);
    source.offersSkim = false;
    final answer = Completer<void>();
    source.answerWhen = answer.future;
    source.runtimeGeneration.value++;
    await _show(tester, [_pane(panels, visible: false)]);
    await _settle(tester);
    await _show(tester, []);
    await _settle(tester);
    expect(source.standings, [(true, true, false)], reason: 'nothing told while the new panels are on the bridge');
    answer.complete();
    await _settle(tester);
    expect(source.standings, [(true, true, false)]);
  });

  // Told from the old set's panels when the new runtime's could not be
  // read, every later pass would tell a gone hook and report again; never
  // told, a placed pane would never start what it runs.
  testWidgets("a restarted runtime whose panels could not be read is asked again, and its panes told then", (tester) async {
    await _show(tester, [_pane(panels)]);
    await _settle(tester);
    source.answers = false;
    source.runtimeGeneration.value++;
    await _settle(tester);
    expect(source.standings, hasLength(1), reason: 'nothing told from the old panels');
    source.answers = true;
    await tester.pump(const Duration(seconds: 2));
    await _settle(tester);
    expect(source.standings, [(true, true, false), (true, true, false)]);
  });

  // Held while the new panels are read, a pane whose extension is still
  // there must be told where it stands once they are, not dropped as told.
  testWidgets("a pane moved while a restarted runtime's panels are read is told where it stands once they are", (tester) async {
    await _show(tester, [_pane(panels)]);
    await _settle(tester);
    final answer = Completer<void>();
    source.answerWhen = answer.future;
    source.runtimeGeneration.value++;
    await _show(tester, [_pane(panels, visible: false)]);
    await _settle(tester);
    expect(source.standings, hasLength(1));
    answer.complete();
    await _settle(tester);
    expect(source.standings, [(true, true, false), (true, false, false)]);
  });
}
