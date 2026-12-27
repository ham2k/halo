// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A panel follows the theme of its pane only while three things are one
// table: the colors it is told, the names it may write back, and what the app
// then paints. Each test below is a way they come apart: a role told from
// Material's scheme while the token says otherwise, a scene kept from before
// the theme changed, a pane that does not repaint because the document is the
// same, a document that carries a color in the app's notation into CSS.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/views/operation/panel_content_view.dart';
import 'package:ham2k_logger/views/operation/panel_environment.dart';
import 'package:ham2k_logger/views/operation/panel_scene/scene_model.dart';
import 'package:ham2k_logger/views/operation/panel_scene/scene_view.dart';
import 'package:material_ui/material_ui.dart';

import '../support/themed.dart';

/// Two themes that disagree on every color the tests name, and with the
/// built-in one.
final _night = haloThemeWith({'band.20m': 0xFF123456, 'tone.good': 0xFF0B6B0B, 'scrim': 0x80112233}, mode: ColorMode.dark);
final _day = haloThemeWith({'band.20m': 0xFF654321, 'tone.good': 0xFF6B0B0B, 'scrim': 0x40332211});
final _nightTokens = HaloTokens.fromTheme(_night), _dayTokens = HaloTokens.fromTheme(_day);

/// A scene with a map whose sea is [sea]: a color the scene model keeps as a
/// `Color`, read once when the document is.
Map<String, dynamic> _scene({String sea = 'band.20m', Map<String, dynamic>? text, Map<String, dynamic>? icon, String label = 'Map'}) => {
  'version': 1,
  'width': 300,
  'height': 200,
  'values': {'zoom': 2},
  'layers': [
    {'id': 'bg', 'x': 0, 'y': 0, 'width': 300, 'height': 200, 'svg': '<svg xmlns="http://www.w3.org/2000/svg"/>'},
    if (text != null) {'id': 'words', 'x': 0, 'y': 0, 'width': 200, 'height': 40, 'text': text},
    if (icon != null) {'id': 'glyph', 'x': 0, 'y': 40, 'width': 40, 'height': 40, 'icon': icon},
  ],
  'controls': [
    {
      'id': 'map',
      'kind': 'map',
      'label': label,
      'x': 0,
      'y': 0,
      'width': 300,
      'height': 200,
      'map': {'world': false, 'sea': sea},
    },
  ],
};

Color? _sea(PanelScene? scene) => scene!.controlsById['map']!.map!.map.sea;

void main() {
  group('the environment', () {
    Future<Map<String, dynamic>> environmentUnder(WidgetTester tester, ThemeData theme) async {
      late Map<String, dynamic> environment;
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          themeAnimationDuration: Duration.zero,
          home: Builder(
            builder: (context) {
              environment = panelEnvironment(context, const Size(400, 300));
              return const SizedBox();
            },
          ),
        ),
      );
      return environment;
    }

    testWidgets("tells every token of the pane's theme by its name, and the theme's key", (tester) async {
      final environment = await environmentUnder(tester, _night);
      final colors = environment['colors'] as Map<String, String>;
      expect(environment['theme'], 'test');
      expect(colors.keys.toSet(), {..._nightTokens.resolved.colors.keys, 'error', 'onError'});
      expect(colors['band.20m'], '#123456');
      expect(colors['scrim'], '#80112233', reason: 'a translucent token keeps its transparency, first as a scene reads it');
      expect((await environmentUnder(tester, _day))['colors']['band.20m'], '#654321');
    });

    // The Material scheme's `secondary` is a lighter blue in dark mode; the
    // theme's `secondary` is one color in both. A role read from the scheme
    // tells a panel a color no theme file sets under that name.
    testWidgets('tells a role from its token, not from the Material scheme of the same name', (tester) async {
      final theme = haloThemeWith({
        'secondary': 0xFF0A0B0C,
        'material.secondary': 0xFF0D0E0F,
        'primary': 0xFF010203,
        'material.primary': 0xFF040506,
      }, mode: ColorMode.dark);
      final colors = (await environmentUnder(tester, theme))['colors'] as Map<String, String>;
      expect(theme.colorScheme.secondary, const Color(0xFF0D0E0F));
      expect(colors['secondary'], '#0a0b0c');
      expect(colors['primary'], '#010203');
      expect(colors['material.secondary'], '#0d0e0f');
    });

    // The two names that are not tokens are Material's error pair, not the
    // app's other red.
    testWidgets('tells error and onError as the Material error pair', (tester) async {
      final theme = haloThemeWith({'material.error': 0xFFAA0011, 'material.onError': 0xFF11AA00, 'danger': 0xFF0000AA});
      final colors = (await environmentUnder(tester, theme))['colors'] as Map<String, String>;
      expect((colors['error'], colors['onError']), ('#aa0011', '#11aa00'));
    });
  });

  group('a scene', () {
    test("reads a token's name as the color of the theme it is read in", () {
      expect(_sea(PanelScene(_scene(), tokens: _nightTokens)), const Color(0xFF123456));
      expect(_sea(PanelScene(_scene(), tokens: _dayTokens)), const Color(0xFF654321));
      expect(_sea(PanelScene(_scene(sea: 'scrim'), tokens: _nightTokens)), const Color(0x80112233));
      expect(_sea(PanelScene(_scene(sea: '#80FF8800'), tokens: _nightTokens)), const Color(0x80FF8800));
    });

    test('refuses a name no theme has, wherever it takes a color', () {
      expect(() => PanelScene(_scene(sea: 'band.21m'), tokens: _nightTokens), throwsFormatException);
      expect(() => PanelScene(_scene(text: {'literal': 'hi', 'color': 'sea'}), tokens: _nightTokens), throwsFormatException);
      expect(() => PanelScene(_scene(icon: {'name': 'radio', 'color': 'Surface'}), tokens: _nightTokens), throwsFormatException);
    });

    // A layer's text and icon take `#RRGGBB` and no other hex: a name does
    // not open them to the eight-digit form.
    test("takes a name for a layer's text and icon, and still no eight-digit hex", () {
      final scene = PanelScene(
        _scene(text: {'literal': 'hi', 'color': 'tone.good', 'glow': 'surface'}, icon: {'name': 'radio', 'color': 'band.20m'}),
        tokens: _nightTokens,
      );
      expect(scene.layers.last.icon!.color, const Color(0xFF123456));
      expect(() => PanelScene(_scene(text: {'literal': 'hi', 'color': '#80FF8800'}), tokens: _nightTokens), throwsFormatException);
      expect(() => PanelScene(_scene(icon: {'name': 'radio', 'color': '#80FF8800'}), tokens: _nightTokens), throwsFormatException);
    });

    // One scene after another is being read while the first one's theme is
    // still in a variable: a theme left behind by a read that threw would
    // color the next scene.
    test('read after one that was refused is read in its own theme', () {
      expect(() => PanelScene(_scene(sea: 'nope'), tokens: _nightTokens), throwsFormatException);
      expect(_sea(PanelScene(_scene(), tokens: _dayTokens)), const Color(0xFF654321));
      expect(_sea(PanelScene(_scene())), Color(HaloTokens.light.resolved['band.20m']), reason: 'with no theme given, the built-in one');
      expect(sceneColor('band.20m'), isNull, reason: 'between reads a name is no color: there is no theme to read it in');
      expect(sceneColor('#123456'), const Color(0xFF123456));
    });

    testWidgets("draws a layer's text in the theme around it", (tester) async {
      Future<Color?> drawnUnder(ThemeData theme) async {
        await tester.pumpWidget(
          TranslationProvider(
            child: MaterialApp(
              theme: theme,
              themeAnimationDuration: Duration.zero,
              home: Scaffold(
                body: SizedBox(
                  width: 300,
                  height: 200,
                  child: PanelSceneView(
                    scene: PanelScene(_scene(text: {'literal': 'hi', 'color': 'tone.good'}), tokens: HaloTokens.fromTheme(theme)),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pump();
        return tester.widget<Text>(find.text('hi')).style?.color;
      }

      expect(await drawnUnder(_night), const Color(0xFF0B6B0B));
      expect(await drawnUnder(_day), const Color(0xFF6B0B0B));
    });
  });

  group('a render', () {
    Map<String, dynamic> whole(Map<String, dynamic> scene, {int? revision}) => {'kind': 'scene', 'scene': scene, 'revision': ?revision};

    // The pane repaints only when the content it is handed differs from the
    // one it shows. A scene that names its colors is the same document under
    // every theme.
    test('of the same document in another theme is read again, and is not the content the pane shows', () {
      final shown = PanelContent.fromJson(whole(_scene()), tokens: _nightTokens)!;
      final again = PanelContent.fromJson(whole(_scene()), previous: shown, tokens: _nightTokens)!;
      expect(again.scene, same(shown.scene), reason: 'the same document in the same theme keeps the scene it has');
      expect(again, shown);

      final themed = PanelContent.fromJson(whole(_scene()), previous: shown, tokens: _dayTokens)!;
      expect(_sea(themed.scene), const Color(0xFF654321));
      expect(themed, isNot(shown));
    });

    // The runtime answers a render that gives the same scene with no steps.
    // That is every render after a change of theme, for a scene that names
    // its colors.
    test('that changes nothing, after a change of theme, reads the scene it has again', () {
      final shown = PanelContent.fromJson(whole(_scene(), revision: 1), tokens: _nightTokens)!;
      final same_ = PanelContent.fromJson({'kind': 'scene', 'patch': <Object>[], 'base': 1, 'revision': 2}, previous: shown, tokens: _nightTokens)!;
      expect(same_.scene, same(shown.scene));
      final themed = PanelContent.fromJson({'kind': 'scene', 'patch': <Object>[], 'base': 2, 'revision': 3}, previous: same_, tokens: _dayTokens)!;
      expect(_sea(themed.scene), const Color(0xFF654321));
    });

    // A patch is read in proportion to its size: what it did not touch is
    // lent by the scene before. Lent across themes, the map keeps the old
    // theme's sea under a patch that only moved a layer.
    test('patched after a change of theme lends nothing read in the old one', () {
      final shown = PanelContent.fromJson(whole(_scene(), revision: 1), tokens: _nightTokens)!;
      final steps = [
        {
          'set': ['layers', 'bg', 'width'],
          'value': 280,
        },
      ];
      final patched = shown.updated({'patch': steps, 'base': 1, 'revision': 2}, tokens: _nightTokens);
      expect(patched.scene!.controlsById['map'], same(shown.scene!.controlsById['map']), reason: 'in the same theme the untouched control is lent');
      final themed = shown.updated({'patch': steps, 'base': 1, 'revision': 2}, tokens: _dayTokens);
      expect(_sea(themed.scene), const Color(0xFF654321));
    });
  });

  group('an HTML document', () {
    test("carries every color the environment tells as a CSS variable, a token's dots as dashes", () {
      final html = themedPanelHtml('<p>hi</p>', _nightTokens);
      expect(html, endsWith('<p>hi</p>'));
      expect(html, startsWith('<style>:root{'));
      expect(html, contains('--h2k-band-20m:#123456;'));
      expect(html, contains('--h2k-surfaceContainer:'));
      expect(html, contains('--h2k-error:'));
      expect(RegExp(r'--h2k-[^:;]+:').allMatches(html), hasLength(extensionColors(_nightTokens.resolved).length), reason: 'no two names share a variable');
      expect(themedPanelHtml('<p>hi</p>', _dayTokens), contains('--h2k-band-20m:#654321;'));
    });

    // The app writes a color's transparency first and CSS reads it last:
    // carried over as written, `#80112233` is a different color at 20%.
    test("writes a translucent color in CSS's order, its transparency last", () {
      expect(themedPanelHtml('', _nightTokens), contains('--h2k-scrim:#11223380;'));
    });

    // Anything ahead of a doctype puts the document in quirks mode.
    test('keeps a doctype first', () {
      expect(themedPanelHtml('<!DOCTYPE html><html><body>hi</body></html>', _nightTokens), startsWith('<!DOCTYPE html><style>:root{'));
      expect(themedPanelHtml('\n<!doctype html>\n<p>hi</p>', _nightTokens), startsWith('\n<!doctype html><style>:root{'));
      expect(themedPanelHtml('<p><!doctype html></p>', _nightTokens), startsWith('<style>'), reason: 'only one the document opens with');
      expect(
        themedPanelHtml('<!-- a --><p><!-- b --><!doctype html></p>', _nightTokens),
        startsWith('<style>'),
        reason: 'an element between two comments is no comment',
      );
      for (final prolog in ['\uFEFF', '<?xml version="1.0"?>\n', '<!-- licence -->\n', '<!-- a -->\n<!-- b -->']) {
        final html = '$prolog<!DOCTYPE html><p>hi</p>';
        expect(themedPanelHtml(html, _nightTokens), startsWith('$prolog<!DOCTYPE html><style>'), reason: 'after ${prolog.trim()}');
      }
    });

    // A whitespace run matched by a repeated `\s+`, or a run of comments that
    // may each go on into the next, splits every way there is before the match
    // fails, and the engine's backtracking limit then answers no doctype: the
    // right answer, after tens of seconds of a stalled build. Only the time
    // tells the two apart.
    for (final (what, prolog) in [('an indented document', '${' ' * 40}\n${' ' * 40}'), ('a document that opens with many comments', '<!-- a -->' * 40)]) {
      test('reads $what and no doctype at once', () {
        final watch = Stopwatch()..start();
        expect(themedPanelHtml('$prolog<div>hi</div>', _nightTokens), startsWith('<style>'));
        expect(watch.elapsed, lessThan(const Duration(seconds: 2)));
      });
    }
  });
}
