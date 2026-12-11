// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart' show ColorMode;
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/services/panel_service.dart';
import 'package:ham2k_logger/views/operation/extension_panel.dart';
import 'package:ham2k_logger/views/operation/panel_environment.dart';
import 'package:ham2k_logger/views/operation/panel_scene/scene_view.dart';
import '../support/fake_panel_extensions.dart';
import '../support/themed.dart';

class Source extends FakePanelExtensions {
  Source({this.scene = true});

  /// What the panel answers with: a scene, or markdown.
  final bool scene;
  final calls = <Map<String, dynamic>>[];
  @override
  Future<Map<String, dynamic>?> renderPanel({required String hookKey, required String panelKey, required Map<String, dynamic> args}) async {
    calls.add(args);
    if (!scene) {
      return {
        'kind': 'markdown',
        'content': 'ok',
        'triggers': ['spots'],
      };
    }
    return {
      'kind': 'scene',
      'scene': {
        'version': 1,
        'width': 400,
        'height': 200,
        'values': <String, dynamic>{},
        'layers': [
          {
            'id': 'label',
            'x': 0,
            'y': 0,
            'width': 200,
            'height': 50,
            'text': {'literal': 'ok'},
          },
        ],
      },
    };
  }
}

/// A scene whose map takes its sea from a theme token, the same document at
/// every render.
class _MapSource extends FakePanelExtensions {
  int renders = 0;

  /// The colors the last render was told.
  Map? told;

  @override
  Future<Map<String, dynamic>?> renderPanel({required String hookKey, required String panelKey, required Map<String, dynamic> args}) async {
    renders++;
    told = (args['environment'] as Map)['colors'] as Map;
    return _mapScene;
  }
}

const _mapScene = {
  'kind': 'scene',
  'scene': {
    'version': 1,
    'width': 400,
    'height': 300,
    'values': {'zoom': 2},
    'layers': <Object>[],
    'controls': [
      {
        'id': 'map',
        'kind': 'map',
        'label': 'Map',
        'x': 0,
        'y': 0,
        'width': 400,
        'height': 300,
        'map': {'world': false, 'sea': 'band.20m'},
      },
    ],
  },
};

const _panel = PanelDefinition(id: 'ext:test:scene', title: 'Scene', source: PanelSource.extension, hookKey: 'test', panelKey: 'scene');

Future<void> _show(WidgetTester tester, PanelService service, {double width = 400, int spotsRevision = 0}) async {
  await tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: width,
              height: 300,
              child: DockPaneVisibility(
                visible: true,
                child: ExtensionPanel(
                  panel: _panel,
                  panels: service,
                  renderContext: PanelRenderContext(spotsRevision: spotsRevision),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  testWidgets('resolved environment reaches the first render and changes respect visibility and budget', (tester) async {
    final source = Source();
    // Use one service/runtime for every rebuild, just like a dock placement.
    final service = PanelService(source);
    addTearDown(service.dispose);
    Future<void> show({Brightness brightness = Brightness.light, double width = 400, bool visible = true, double scale = 1, bool reduced = false}) async {
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            themeAnimationDuration: Duration.zero,
            theme: ThemeData(brightness: brightness, fontFamily: 'Roboto'),
            home: MediaQuery(
              data: MediaQueryData(textScaler: TextScaler.linear(scale), disableAnimations: reduced),
              child: Scaffold(
                body: Center(
                  child: SizedBox(
                    width: width,
                    height: 300,
                    child: DockPaneVisibility(
                      visible: visible,
                      child: ExtensionPanel(panel: _panel, panels: service, renderContext: const PanelRenderContext()),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
    }

    await show();
    expect(source.calls, hasLength(1));
    final first = source.calls.single['environment'] as Map;
    expect(first['width'], 400);
    expect(first['brightness'], 'light');
    expect(first['typography']['body']['fontFamily'], 'Roboto');
    expect(source.calls.single['clock']['realNowMillis'], isA<int>());
    await show(brightness: Brightness.dark, width: 450, scale: 2, reduced: true);
    await show(brightness: Brightness.dark, width: 460, scale: 2, reduced: true);
    expect(source.calls, hasLength(1), reason: 'resize bursts must not bypass the throttle');
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
    expect(source.calls, hasLength(2));
    final latest = source.calls.last['environment'] as Map;
    expect(latest['width'], 460);
    expect(latest['brightness'], 'dark');
    expect(latest['colors']['surface'], isNot(first['colors']['surface']));
    expect(latest['reducedMotion'], true);
    expect(latest['typography']['body']['scaledFontSize'], latest['typography']['body']['fontSize'] * 2);
    await show(visible: false);
    await tester.pump(const Duration(seconds: 2));
    expect(source.calls, hasLength(2));
    await show();
    await tester.pump(const Duration(seconds: 2));
    expect(source.calls, hasLength(3));
    expect(source.calls.last['environment']['brightness'], 'light');
  });

  // A scene that names its colors answers every render with the same
  // document. The pane has to read it again in the new theme and repaint,
  // though nothing in what the extension said changed.
  testWidgets('a scene that names a theme color is redrawn in the new theme when the theme changes', (tester) async {
    final service = PanelService(_MapSource());
    addTearDown(service.dispose);
    Future<Color?> seaUnder(ThemeData theme) async {
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            themeAnimationDuration: Duration.zero,
            theme: theme,
            home: Scaffold(
              body: SizedBox(
                width: 400,
                height: 300,
                child: DockPaneVisibility(
                  visible: true,
                  child: ExtensionPanel(panel: _panel, panels: service, renderContext: const PanelRenderContext()),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));
      await tester.pump();
      return tester.widget<PanelSceneView>(find.byType(PanelSceneView)).scene.controlsById['map']!.map!.map.sea;
    }

    expect(await seaUnder(haloThemeWith({'band.20m': 0xFF123456})), const Color(0xFF123456));
    expect(await seaUnder(haloThemeWith({'band.20m': 0xFF654321}, mode: ColorMode.dark)), const Color(0xFF654321));
  });

  // Until the extension renders again a scene's text and grids, which are
  // read as they are drawn, would be in the new theme and everything read
  // with the document (a map's sea, an icon) in the old one.
  testWidgets('a scene is drawn in the new theme whole from the first frame, before the extension renders again', (tester) async {
    final source = _MapSource();
    final service = PanelService(source);
    addTearDown(service.dispose);
    Future<void> show(ThemeData theme) => tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          themeAnimationDuration: Duration.zero,
          theme: theme,
          home: Scaffold(
            body: SizedBox(
              width: 400,
              height: 300,
              child: DockPaneVisibility(
                visible: true,
                child: ExtensionPanel(panel: _panel, panels: service, renderContext: const PanelRenderContext()),
              ),
            ),
          ),
        ),
      ),
    );
    Color? sea() => tester.widget<PanelSceneView>(find.byType(PanelSceneView)).scene.controlsById['map']!.map!.map.sea;

    await show(haloThemeWith({'band.20m': 0xFF123456}));
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    expect(sea(), const Color(0xFF123456));
    final renders = source.renders;

    // The same mode: only the colors differ, and they alone must still reach
    // the extension.
    await show(haloThemeWith({'band.20m': 0xFF654321}));
    expect(source.renders, renders, reason: 'read again from the document the pane holds, with no render');
    expect(sea(), const Color(0xFF654321));
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
    expect(source.renders, renders + 1, reason: 'a change of colors alone is a change of the environment');
    expect(source.told!['band.20m'], '#654321');
  });

  // Markdown and HTML are themed and laid out by the host. Re-rendering them
  // on a resize is a bridge call per pane per throttle window of a splitter
  // drag — and a web view reload for HTML — for an answer that cannot differ.
  testWidgets('a resize does not re-render a panel that is not a scene, and its next render sees the new size', (tester) async {
    final source = Source(scene: false);
    final service = PanelService(source);
    addTearDown(service.dispose);
    await _show(tester, service);
    expect(source.calls, hasLength(1));
    await _show(tester, service, width: 460);
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
    expect(source.calls, hasLength(1));
    await _show(tester, service, width: 460, spotsRevision: 1);
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
    expect(source.calls, hasLength(2));
    expect(source.calls.last['environment']['width'], 460);
  });

  // A panel's `surfaceContainer` is the app's band. The ColorScheme role of
  // that name is the shade stock menus paint with, a step off `surface`:
  // handing a panel the role gives it a face it can barely tell from the
  // pane behind it.
  testWidgets('a panel is told the band for surfaceContainer, not the role stock menus paint with', (tester) async {
    Future<Map> colorsUnder(ThemeData theme) async {
      late Map colors;
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Builder(
            builder: (context) {
              colors = panelEnvironment(context, const Size(400, 300))['colors'] as Map;
              return const SizedBox();
            },
          ),
        ),
      );
      // MaterialApp animates from the theme it had.
      await tester.pumpAndSettle();
      return colors;
    }

    for (final (brightness, band) in [(Brightness.light, '#dce4e9'), (Brightness.dark, '#40484c')]) {
      final colors = await colorsUnder(buildHaLoTheme(brightness));
      expect(colors['surfaceContainer'], band, reason: '$brightness');
      expect(colors['surfaceContainer'], isNot(colors['surface']), reason: '$brightness');
    }
  });

  // The environment reads MediaQuery by aspect. Depending on the whole query
  // rebuilds every mounted panel on each frame of a keyboard inset animation.
  testWidgets('a keyboard inset change does not rebuild what reads the environment', (tester) async {
    var builds = 0;
    // One instance across both pumps, so only an inherited dependency can
    // rebuild it.
    final probe = Builder(
      builder: (context) {
        builds++;
        panelEnvironment(context, const Size(400, 300));
        return const SizedBox();
      },
    );
    Future<void> show(double inset) => tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(
            size: const Size(800, 600),
            viewInsets: EdgeInsets.only(bottom: inset),
          ),
          child: probe,
        ),
      ),
    );

    await show(0);
    expect(builds, 1);
    await show(300);
    expect(builds, 1);
  });
}
