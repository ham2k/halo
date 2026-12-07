// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A color comes from a theme token (docs/design/themes.md): `HaloTokens`, or
// the `ColorScheme` and `HaLoColors` it fills. A `Color(0x…)`, a `Colors.*`
// or a branch on the brightness written into a widget is a color no theme and
// no override can reach, and it is the obvious thing to reach for — so this
// reads the UI SOURCE, the way spacing_vocabulary_test reads it for a bare
// `EdgeInsets`, and counts them.
//
// The files that hold such colors are listed below with how many each holds.
// That number is a CEILING and it only comes down: a file may not gain one,
// and a file that loses one has its entry lowered in the same change, off the
// list at zero. A file that is not listed holds none.
//
// A number here goes UP only when the maintainer says so. A surface that
// keeps colors of its own for good (themes.md §6: a map, a waterfall, a radio
// face, a pinned overlay) is an entry that stays, with a comment saying which
// of those it is.
//
// `Colors.transparent` is not counted: it is the absence of a color.
//
// What the count cannot see, and a review still has to: a branch on a `bool`
// that was computed from the brightness somewhere else, a switch on a record
// that holds a brightness anywhere but last, a map keyed by brightness, a
// color built from a number that is not written at the call
// (`Color(someConstant)`, `MaterialColor`, `Color.from(alpha: …)`), and
// anything inside a string's `${…}`.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'source_scan.dart';

/// Path, as this suite sees it from the app package, to the number of color
/// literals and brightness branches the file holds.
const _ceilings = <String, int>{
  // ---- Surfaces that keep colors of their own (themes.md §6). These entries
  // stay. What stays in each is the face it draws: any other color in the
  // file still moves to a token, and the count still only comes down.

  // Maps: the colors of a marker, a line or a pin belong to the map drawn.
  'lib/views/map/map_gl_script.dart': 4,
  'lib/views/map/map_grayline.dart': 1,
  'lib/views/map/map_marker_data.dart': 1,
  'lib/views/map/native_map_overlays.dart': 3,
  'lib/views/map/native_map_view.dart': 4,
  'lib/views/operation/activities_results_map.dart': 7,
  'lib/views/operation/map_panel.dart': 13,
  'lib/views/operation/operation_location_pin.dart': 5,
  'lib/views/operation/panel_scene/scene_map.dart': 2,
  'lib/views/operation/panel_scene/scene_map_globe.dart': 12,
  'lib/views/operation/panel_scene/scene_world.dart': 51,

  // The spectrum and its waterfall.
  'lib/views/operation/panel_scene/scene_spectrum_text.dart': 4,
  'lib/views/operation/panel_scene/scene_spectrum_trace.dart': 3,
  'lib/views/operation/panel_scene/scene_spectrum_waterfall.dart': 13,

  // The rotator.
  'lib/views/operation/panel_scene/scene_rotator.dart': 6,
  'lib/views/operation/panel_scene/scene_rotator_painter.dart': 2,

  // The clock's faces.
  'lib/views/operation/clock/clock_faces.dart': 6,

  // A radio's LCD face.
  'lib/views/operation/radio/radio_panel.dart': 1,

  // Pinned to the built-in light theme under any selection: the onboarding,
  // release and tester overlays, the splash and the logo.
  'lib/views/ham2k_logo.dart': 9,
  'lib/views/onboarding_overlay.dart': 7,
  'lib/views/release_overlay.dart': 11,
  'lib/views/splash_view.dart': 4,
  'lib/views/tester_overlay.dart': 8,

  // Chooses the built-in theme, by brightness, for a theme that carries no
  // tokens of its own.
  '../packages/halo_widgets/lib/src/theme_tokens.dart': 2,

  // ---- Everything else: colors on their way to a token.
  '../packages/halo_widgets/lib/src/activity_controls.dart': 2,
  '../packages/halo_widgets/lib/src/call_info_summary.dart': 9,
  '../packages/halo_widgets/lib/src/chrome_edge.dart': 2,
  '../packages/halo_widgets/lib/src/connection_toggle.dart': 3,
  '../packages/halo_widgets/lib/src/dock_chrome.dart': 2,
  '../packages/halo_widgets/lib/src/dock_tab.dart': 1,
  '../packages/halo_widgets/lib/src/form_renderer.dart': 1,
  '../packages/halo_widgets/lib/src/halo_markdown.dart': 1,
  '../packages/halo_widgets/lib/src/icon_resolver.dart': 2,
  '../packages/halo_widgets/lib/src/logging_controls_radio_fields.dart': 9,
  '../packages/halo_widgets/lib/src/logging_controls_so2r.dart': 16,
  '../packages/halo_widgets/lib/src/logging_controls_spotting.dart': 4,
  '../packages/halo_widgets/lib/src/logging_controls_time.dart': 1,
  '../packages/halo_widgets/lib/src/modal_pane.dart': 1,
  '../packages/halo_widgets/lib/src/platform_chrome.dart': 5,
  '../packages/halo_widgets/lib/src/qso_list.dart': 3,
  '../packages/halo_widgets/lib/src/qso_list_event_rows.dart': 4,
  '../packages/halo_widgets/lib/src/resizable_split_view.dart': 6,
  '../packages/halo_widgets/lib/src/scroll_edge_shadows.dart': 2,
  '../packages/halo_widgets/lib/src/secondary_control_row.dart': 2,
  '../packages/halo_widgets/lib/src/status_bar.dart': 2,
  '../packages/halo_widgets/lib/src/status_bar_notices.dart': 1,
  '../packages/halo_widgets/lib/src/theme.dart': 16,
  'lib/main.dart': 1,
  'lib/services/cat/style_watch.dart': 2,
  'lib/services/settings_service.dart': 1,
  'lib/views/app_shell/status_bar_overlay.dart': 2,
  'lib/views/chase_view.dart': 7,
  'lib/views/command_dialog.dart': 3,
  'lib/views/error_tile.dart': 5,
  'lib/views/extension_screenshots.dart': 2,
  'lib/views/fyi_area.dart': 6,
  'lib/views/home_branding_pane.dart': 2,
  'lib/views/home_navigation_rail.dart': 5,
  'lib/views/home_view.dart': 1,
  'lib/views/operation/activities_view.dart': 1,
  'lib/views/operation/activities_view_header.dart': 1,
  'lib/views/operation/activities_view_sections.dart': 2,
  'lib/views/operation/call_info_panel.dart': 2,
  'lib/views/operation/information_panel.dart': 1,
  'lib/views/operation/operation_integrations_panel.dart': 3,
  'lib/views/operation/operation_location_screen.dart': 2,
  'lib/views/operation/operation_postcard.dart': 4,
  'lib/views/operation/panel_scene/scene_grid.dart': 1,
  'lib/views/operation/panel_scene/scene_layer_view.dart': 2,
  'lib/views/operation/panel_scene/scene_model.dart': 1,
  'lib/views/operation/postcard_overlay.dart': 4,
  'lib/views/operation/postcard_summary.dart': 1,
  'lib/views/operation/solar/solar_charts.dart': 4,
  'lib/views/peers_panel.dart': 1,
  'lib/views/sets/set_picker_field.dart': 3,
  'lib/views/settings/about_panel.dart': 2,
  'lib/views/settings/supporter_row.dart': 2,
  'lib/views/switch_accounts_dialog.dart': 1,
};

/// Every non-generated `.dart` file under the app's and the widget package's
/// `lib/`.
List<File> _uiSources() {
  final roots = [Directory('lib'), Directory('../packages/halo_widgets/lib')];
  // Loudly, not vacuously: a suite run from an unexpected cwd would otherwise
  // scan nothing, find nothing, and pass while enforcing nothing at all.
  for (final root in roots) {
    if (!root.existsSync()) {
      fail('expected ${root.path} to exist — run this suite from the app package (cwd: ${Directory.current.path})');
    }
  }
  return [for (final root in roots) ...root.listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.dart') && !f.path.endsWith('.g.dart'))];
}

final _patterns = [
  // A hex color written at the call: `Color(0xFF…)`, `Color(dark ? 0x… : 0x…)`.
  // The lookbehind keeps another type whose name ends in Color from matching.
  RegExp(r'(?<![A-Za-z0-9_])Color\s*\([^()]*?0[xX]'),
  // The constructors that take channels as plain numbers. `HSLColor.fromColor`
  // and its like derive a color from another, which is what a token is for.
  RegExp(r'(?<![A-Za-z0-9_])Color\s*\.\s*from(ARGB|RGBO)\s*\('),
  RegExp(r'(?<![A-Za-z0-9_])HS[LV]Color\s*\.\s*fromAHS[LV]\s*\('),
  // Material's and Cupertino's named palettes.
  RegExp(r'(?<![A-Za-z0-9_])(Cupertino)?Colors\s*\.\s*(?!transparent\b)\w+'),
  // A comparison against one brightness or one theme mode, or a switch arm on
  // one: the branch that picks a color by hand.
  RegExp(r'[!=]=\s*(\w+\s*\.\s*)?(Brightness|ColorMode)\s*\.\s*(dark|light)\b'),
  RegExp(r'(?<![A-Za-z0-9_])(Brightness|ColorMode)\s*\.\s*(dark|light)\s*[!=]='),
  RegExp(r'(?<![A-Za-z0-9_])(Brightness|ColorMode)\s*\.\s*(dark|light)\s*\)?\s*(=>|when\b)'),
  RegExp(r'\bcase\s+(\w+\s*\.\s*)?(Brightness|ColorMode)\s*\.\s*(dark|light)\b'),
];

/// Where [code] decides a color by hand, as offsets. [code] is source that has
/// been through [blankNonCode].
List<int> _colorDecisions(String code) => [for (final pattern in _patterns) ...pattern.allMatches(code).map((match) => match.start)]..sort();

void main() {
  test('no file gains a color literal or a brightness branch', () {
    final grew = <String>[];
    final stale = <String>[];
    final seen = <String>{};
    for (final file in _uiSources()) {
      // The table is keyed with `/`, which is not what Windows hands back.
      final path = file.path.replaceAll(r'\', '/');
      final source = blankNonCode(file.readAsStringSync());
      final offsets = _colorDecisions(source);
      final ceiling = _ceilings[path] ?? 0;
      if (_ceilings.containsKey(path)) seen.add(path);
      if (offsets.length > ceiling) {
        final lines = {for (final offset in offsets) '\n'.allMatches(source.substring(0, offset)).length + 1};
        grew.add("'$path': ${offsets.length}, — ceiling $ceiling; on lines ${lines.join(', ')}");
      } else if (offsets.length < ceiling) {
        stale.add(offsets.isEmpty ? "'$path' — now holds none: remove it" : "'$path': ${offsets.length}, — ceiling still $ceiling: lower it");
      }
    }
    final gone = _ceilings.keys.where((path) => !seen.contains(path)).map((path) => "'$path' — no longer exists: remove it").toList();
    expect(
      [...grew, ...stale, ...gone],
      isEmpty,
      reason:
          'A color comes from a theme token, not from a literal or a branch on the brightness.\n'
          'Read it from HaloTokens.of(context) (or the ColorScheme it fills); if no token fits, add one to\n'
          'packages/halo_core/lib/src/theme/ham2k_theme.dart and to docs/design/themes.md.\n'
          'Do not raise a ceiling: if you think one has to move, stop and ask.\n'
          'Found:\n${[...grew, ...stale, ...gone].join('\n')}',
    );
  });

  // A pattern that stops matching fails nothing above: its files read as
  // having lost their literals, and the fix the report asks for is to lower
  // the ceilings. Two of these patterns match nothing in the tree today.
  test('each pattern still counts what it is for, and nothing else', () {
    const samples = {
      'const c = Color(0xFF112233);': 1,
      'final c = Color(dark ? 0x26FFFFFF : 0X40FFFFFF);': 1,
      'final c = Color.fromARGB(255, 1, 2, 3);': 1,
      'final c = Color.fromRGBO(1, 2, 3, 1);': 1,
      'final c = HSLColor.fromAHSL(1, 200, 0.5, 0.5);': 1,
      'final c = Colors.red;': 1,
      'final c = CupertinoColors.systemBlue;': 1,
      'final c = theme.brightness == Brightness.dark ? a : b;': 1,
      'final c = Brightness.light != theme.brightness ? a : b;': 1,
      'final c = brightness == ui.Brightness.dark ? a : b;': 1,
      'final c = switch (b) { Brightness.dark => a, Brightness.light => b };': 2,
      'final c = switch ((set, b)) { (_, Brightness.dark) => a, _ => b };': 1,
      'final c = switch (b) { Brightness.dark when busy => a, _ => b };': 1,
      'switch (b) { case Brightness.dark: return a; default: return b; }': 1,
      'final c = tokens.resolved.mode == ColorMode.dark ? a : b;': 1,
      // Not a color decided by hand.
      'final c = Colors.transparent;': 0,
      'final c = HSLColor.fromColor(base).withLightness(0.4).toColor();': 0,
      'final c = MyColor(0xFF112233);': 0,
      'final c = scheme.primaryColors.first;': 0,
      'final theme = buildHaLoTheme(Brightness.dark);': 0,
      'final c = Theme.of(context).colorScheme.primary;': 0,
    };
    for (final MapEntry(key: code, value: count) in samples.entries) {
      expect(_colorDecisions(code), hasLength(count), reason: code);
    }
  });
}
