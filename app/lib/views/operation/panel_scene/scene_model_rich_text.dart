// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

part of 'scene_model.dart';

/// One stretch of a `richText` control's text, in one style, and what a
/// click on it sends.
class SceneTextRun {
  final String text;

  /// Sent as the event's `layer`, so an extension can tell two runs carrying
  /// the same event apart.
  final String? id;

  /// Sent as the action when the run is tapped. A run with a [menu] and no
  /// event opens the menu on a tap too.
  final String? event;
  final SceneMenu? menu;
  final Color? color, background;

  /// A CSS weight, 100 to 900.
  final double? weight;
  final bool italic, underline, strikethrough;

  /// The typography role the run is drawn in, in place of the control's.
  final String? style;

  /// Drawn as a box this wide, in logical pixels: its background a pill
  /// filling it, its text centred on one line and cut short past it.
  final double? width;

  SceneTextRun(Map<dynamic, dynamic> json)
    : text = string(json, 'text'),
      id = json['id'] == null ? null : string(json, 'id'),
      event = json['event'] == null ? null : string(json, 'event'),
      menu = sceneMenu(json),
      color = _color(json, 'color'),
      background = _color(json, 'background'),
      weight = json['weight'] == null ? null : number(json, 'weight', min: 100, max: 900),
      italic = json['italic'] == true,
      underline = json['underline'] == true,
      strikethrough = json['strikethrough'] == true,
      style = json['style'] == null ? null : _oneOf(json, 'style', panelTextRoles),
      width = json['width'] == null ? null : number(json, 'width', min: 1, max: 2000) {
    if (menu != null && menu!.isEmpty) throw const FormatException('Invalid scene text run: an empty menu');
  }

  bool get clickable => event != null || menu != null;
}

/// A `richText` control: runs of styled text, wrapped to the control's
/// width, scrolled when they outgrow its height, and clickable run by run.
class SceneRichTextSpec {
  static const keys = ['runs', 'followEnd'];

  /// Bounds what one render lays out: a decoder appending a run a word keeps
  /// the last few hundred lines, well inside both.
  static const maxRuns = 2000;
  static const maxCharacters = 20000;

  final List<SceneTextRun> runs;

  /// Keeps the end in view as text arrives, until the operator scrolls back
  /// from it; scrolling back to the end follows again.
  final bool followEnd;

  SceneRichTextSpec(Map<dynamic, dynamic> json)
    // No runs is no text yet, as before a decoder has copied anything.
    : runs = json['runs'] == null ? const [] : items(json['runs'], maxRuns, what: 'text runs').map(SceneTextRun.new).toList(),
      followEnd = json['followEnd'] == true {
    final characters = runs.fold(0, (sum, run) => sum + run.text.length);
    if (characters > maxCharacters) throw _overLength('rich text', characters, maxCharacters);
  }
}
