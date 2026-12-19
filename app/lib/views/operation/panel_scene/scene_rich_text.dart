// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A scene's `richText` control: an extension's runs of styled text, wrapped
// to the control's width and scrolled within its height, each run clickable
// on its own (docs/extensions/scenes.md).

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';
import 'package:halo_widgets/halo_widgets.dart' show Space;

import '../panel_environment.dart';
import 'scene_model.dart';

class SceneRichTextView extends StatefulWidget {
  final SceneControl control;
  final bool disabled;

  /// A run was tapped, or an item picked from its menu: the run and the action.
  final void Function(SceneTextRun run, String action)? onRun;

  const SceneRichTextView({super.key, required this.control, required this.disabled, this.onRun});

  @override
  State<SceneRichTextView> createState() => _SceneRichTextViewState();
}

class _SceneRichTextViewState extends State<SceneRichTextView> {
  final _scroll = ScrollController();
  final _paragraph = GlobalKey();

  /// Whether the end is kept in view: true until the operator scrolls back
  /// from it, and again once they scroll back to it.
  bool _following = true;

  /// Set while this view moves the scroll itself, so the move does not read
  /// as the operator leaving the end.
  bool _jumping = false;

  SceneRichTextSpec get _spec => widget.control.richText!;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _toEnd() {
    if (!mounted || !_following || !_scroll.hasClients) return;
    final end = _scroll.position.maxScrollExtent;
    if (_scroll.offset == end) return;
    _jumping = true;
    _scroll.jumpTo(end);
    _jumping = false;
  }

  bool _onScroll(ScrollNotification note) {
    if (!_jumping && note is ScrollUpdateNotification && note.depth == 0) {
      // A pixel of slack: a fractional extent never lands exactly on the end.
      _following = note.metrics.pixels >= note.metrics.maxScrollExtent - 1;
    }
    return false;
  }

  /// The run under [global], where its glyphs are drawn: a tap past the end
  /// of a line is on no run, though the nearest position is in one.
  SceneTextRun? _runAt(Offset global) {
    final paragraph = _paragraph.currentContext?.findRenderObject();
    if (paragraph is! RenderParagraph) return null;
    final local = paragraph.globalToLocal(global);
    var start = 0;
    for (final run in _spec.runs) {
      // A boxed run is one placeholder in the paragraph's text.
      final end = start + (run.width != null ? 1 : run.text.length);
      if (run.clickable && end > start) {
        final boxes = paragraph.getBoxesForSelection(TextSelection(baseOffset: start, extentOffset: end));
        if (boxes.any((box) => box.toRect().contains(local))) return run;
      }
      start = end;
    }
    return null;
  }

  void _tap(Offset global) {
    final run = _runAt(global);
    if (run == null) return;
    if (run.event case final event?) {
      widget.onRun?.call(run, event);
    } else {
      _openMenu(run, global);
    }
  }

  void _menuAt(Offset global) {
    final run = _runAt(global);
    if (run?.menu != null) _openMenu(run!, global);
  }

  void _openMenu(SceneTextRun run, Offset global) {
    final overlay = Overlay.of(context).context.findRenderObject()! as RenderBox;
    final point = overlay.globalToLocal(global);
    showMenu<String>(
      context: context,
      position: RelativeRect.fromRect(point & Size.zero, Offset.zero & overlay.size),
      items: [for (final item in run.menu!) PopupMenuItem(value: item.event, child: Text(item.label))],
    ).then((picked) {
      if (picked != null && mounted) widget.onRun?.call(run, picked);
    });
  }

  static TextDecoration? _decoration(SceneTextRun run) => switch ((run.underline, run.strikethrough)) {
    (false, false) => null,
    (true, false) => TextDecoration.underline,
    (false, true) => TextDecoration.lineThrough,
    (true, true) => TextDecoration.combine([TextDecoration.underline, TextDecoration.lineThrough]),
  };

  TextStyle _style(SceneTextRun run, {required bool boxed}) {
    final look = TextStyle(
      color: run.color,
      backgroundColor: boxed ? null : run.background,
      fontWeight: run.weight == null ? null : FontWeight.values[((run.weight! / 100).round() - 1).clamp(0, 8)],
      // The app's faces are variable fonts: the weight alone picks no
      // thinner or bolder glyphs, only a synthetic bold.
      fontVariations: run.weight == null ? null : [FontVariation('wght', run.weight!)],
      fontStyle: run.italic ? FontStyle.italic : null,
      decoration: _decoration(run),
    );
    final role = run.style == null ? null : panelTextRole(context, run.style!);
    return role == null ? look : role.merge(look);
  }

  InlineSpan _span(SceneTextRun run, bool clickable, TextStyle base) {
    final cursor = clickable && run.clickable ? SystemMouseCursors.click : MouseCursor.defer;
    final width = run.width;
    if (width == null) return TextSpan(text: run.text, mouseCursor: cursor, style: _style(run, boxed: false));
    // A widget inside the paragraph inherits none of its style: the control's
    // own goes under the run's.
    return WidgetSpan(
      alignment: PlaceholderAlignment.middle,
      child: MouseRegion(
        cursor: cursor,
        child: Container(
          width: width,
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: Space.xs),
          decoration: run.background == null ? null : ShapeDecoration(color: run.background, shape: const StadiumBorder()),
          child: Text(run.text, maxLines: 1, softWrap: false, overflow: TextOverflow.ellipsis, style: base.merge(_style(run, boxed: true))),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final spec = _spec;
    final clickable = !widget.disabled && widget.onRun != null;
    final base = panelTextRole(context, widget.control.style ?? 'body') ?? const TextStyle();
    final text = Text.rich(
      key: _paragraph,
      TextSpan(style: base, children: [for (final run in spec.runs) _span(run, clickable, base)]),
    );
    final tappable = clickable
        ? GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTapUp: (e) => _tap(e.globalPosition),
            onSecondaryTapUp: (e) => _menuAt(e.globalPosition),
            onLongPressStart: (e) => _menuAt(e.globalPosition),
            child: text,
          )
        : text;
    return LayoutBuilder(
      builder: (context, constraints) {
        // Placed with no height to fill, as an unflexed child of a column:
        // the text is as tall as it is, and nothing scrolls.
        if (!constraints.hasBoundedHeight) return tappable;
        if (spec.followEnd) WidgetsBinding.instance.addPostFrameCallback((_) => _toEnd());
        return NotificationListener<ScrollNotification>(
          onNotification: _onScroll,
          child: SingleChildScrollView(
            controller: _scroll,
            // An unflexed child of a row has no width to fill: as wide as its text.
            child: SizedBox(width: constraints.hasBoundedWidth ? constraints.maxWidth : null, child: tappable),
          ),
        );
      },
    );
  }
}
