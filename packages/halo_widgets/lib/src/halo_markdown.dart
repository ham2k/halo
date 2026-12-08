// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:math' as math;

// ignore: deprecated_member_use -- flutter_markdown reads its selection theme from here
import 'package:flutter/material.dart' as legacy show TextSelectionTheme, TextSelectionThemeData;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart' show RenderTable;
import 'package:flutter_markdown/flutter_markdown.dart';

import 'spacing.dart';
import 'theme.dart';
import 'theme_tokens.dart';

/// Block markdown, the one way the app renders it: a [MarkdownBody] over the
/// house style sheet, with [style] applied on top and the emoji font added
/// last. Inline, single-line markdown is [InlineMarkdownText]'s job.
///
/// The house sheet is `MarkdownStyleSheet.fromTheme`'s values (see
/// [_houseStyleSheet] for where it departs from them) plus the house table
/// style — columns as wide as their content, the table no wider than they
/// make it until it reaches the width there is, and then narrowed column by
/// column with its text wrapping (see [_ContentColumnWidth]); no borders, thin cell padding, cells
/// aligned to the top of a row that wraps, and headers aligned left like
/// their cells (a column's own `:--:` alignment still wins). A bare
/// `MarkdownBody` gets flutter_markdown's bordered, full-width 16x8 grid
/// instead, and can lose the emoji font;
/// `no_bare_markdown_body_test.dart` keeps every render coming through here.
class HaloMarkdown extends StatelessWidget {
  const HaloMarkdown({super.key, required this.data, this.style, this.selectable = false, this.softLineBreak = false, this.onTapLink, this.sizedImageBuilder});

  final String data;

  /// Customises the house sheet it is handed, with `copyWith`. Its values win,
  /// tables included. A hand-built `TextStyle` in it, rather than one from the
  /// theme, is fine: the emoji font is added after this runs.
  final MarkdownStyleSheet Function(MarkdownStyleSheet base)? style;

  final bool selectable;
  final bool softLineBreak;
  final MarkdownTapLinkCallback? onTapLink;

  /// What an image is drawn as, ahead of any [MarkdownImages] above it. With
  /// neither, an image is its alt text and showing the markdown fetches
  /// nothing: most markdown here was written by an extension or a server,
  /// and an image tag in it would otherwise be a request to any host it
  /// names, made just by looking.
  final MarkdownSizedImageBuilder? sizedImageBuilder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final base = _houseStyleSheet(theme);
    final images = sizedImageBuilder ?? MarkdownImages.maybeOf(context) ?? markdownAltText;
    final selection = theme.textSelectionTheme;
    // flutter_markdown is built on the framework's own Material, whose
    // `Theme` is a different type from this one. A bridge here, rather than
    // only the app's at its root, hands it the theme in force where the
    // markdown is drawn: an overlay that pins the light theme in a dark app
    // gets light scrollbars and fallback styles under its tables and code.
    // The bridge carries colours and text styles only, so the house
    // selection colours go across by hand.
    // ignore: deprecated_member_use -- until flutter_markdown moves to material_ui
    return MaterialUiCompatibilityBridge(
      child: legacy.TextSelectionTheme(
        data: legacy.TextSelectionThemeData(
          cursorColor: selection.cursorColor,
          selectionColor: selection.selectionColor,
          selectionHandleColor: selection.selectionHandleColor,
        ),
        child: _body(base, images),
      ),
    );
  }

  Widget _body(MarkdownStyleSheet base, MarkdownSizedImageBuilder images) {
    // A loose width, whatever the parent hands down: MarkdownBody returns a
    // lone block bare, without the start-aligned Column that loosens it, and a
    // Table under a tight width stretches its columns across all of it.
    return Align(
      alignment: AlignmentDirectional.topStart,
      heightFactor: 1,
      child: MarkdownBody(
        // flutter_markdown builds its images once per parse, and parses again
        // only for new text or a new style — so a new way of drawing them
        // (an extension updated, its images with it) starts afresh.
        key: ValueKey(images),
        data: data,
        styleSheet: _withEmojiFallback(style?.call(base) ?? base),
        selectable: selectable,
        softLineBreak: softLineBreak,
        onTapLink: onTapLink,
        sizedImageBuilder: images,
      ),
    );
  }
}

/// Says how the [HaloMarkdown] below it draw their images — an extension's
/// panel, for one, drawing those from its own bundle. Without one an image
/// is its alt text ([markdownAltText]).
class MarkdownImages extends InheritedWidget {
  const MarkdownImages({super.key, required this.builder, required super.child});

  final MarkdownSizedImageBuilder builder;

  static MarkdownSizedImageBuilder? maybeOf(BuildContext context) => context.dependOnInheritedWidgetOfExactType<MarkdownImages>()?.builder;

  @override
  bool updateShouldNotify(MarkdownImages oldWidget) => builder != oldWidget.builder;
}

/// An image drawn as its alt text, or as nothing when it has none: what
/// [HaloMarkdown] shows for an image no [MarkdownImages] draws.
Widget markdownAltText(MarkdownImageConfig config) {
  final alt = config.alt;
  return alt == null || alt.isEmpty ? const SizedBox.shrink() : Text(alt);
}

/// Built field by field rather than with `MarkdownStyleSheet.fromTheme`,
/// which takes the framework's own `ThemeData` — a different type from the
/// app's `material_ui` one. The values are `fromTheme`'s, read from the app
/// theme, except the table fields and two that `fromTheme` gets wrong in
/// dark mode: its checkbox is `primaryColor`, the dark surface itself, and its
/// blockquote is a fixed light blue under the dark theme's light text.
MarkdownStyleSheet _houseStyleSheet(ThemeData theme) {
  final text = theme.textTheme;
  final body = text.bodyMedium!;
  final card = theme.cardTheme.color ?? theme.cardColor;
  return MarkdownStyleSheet(
    a: TextStyle(color: HaloTokens.fromTheme(theme)['link']),
    p: body,
    pPadding: EdgeInsets.zero,
    // The bundled mono face: the generic `monospace` names no font the app
    // ships, and web draws it in a fallback that is neither fixed-width nor
    // the size asked for.
    code: body.copyWith(backgroundColor: theme.cardTheme.color, fontFamily: 'RobotoMono', fontSize: body.fontSize! * 0.85),
    h1: text.headlineSmall,
    h1Padding: EdgeInsets.zero,
    h2: text.titleLarge,
    h2Padding: EdgeInsets.zero,
    h3: text.titleMedium,
    h3Padding: EdgeInsets.zero,
    h4: text.bodyLarge,
    h4Padding: EdgeInsets.zero,
    h5: text.bodyLarge,
    h5Padding: EdgeInsets.zero,
    h6: text.bodyLarge,
    h6Padding: EdgeInsets.zero,
    em: const TextStyle(fontStyle: FontStyle.italic),
    strong: const TextStyle(fontWeight: FontWeight.bold),
    del: const TextStyle(decoration: TextDecoration.lineThrough),
    blockquote: body,
    img: body,
    checkbox: body.copyWith(color: HaloTokens.fromTheme(theme)['accent']),
    blockSpacing: 8,
    listIndent: 24,
    listBullet: body,
    listBulletPadding: const EdgeInsets.only(right: Space.xs),
    tableHead: const TextStyle(fontWeight: FontWeight.w600),
    tableBody: body,
    tableHeadAlign: TextAlign.left,
    tablePadding: const EdgeInsets.only(bottom: Space.xs),
    tableBorder: const TableBorder(),
    tableColumnWidth: const _ContentColumnWidth(),
    tableCellsPadding: const EdgeInsets.symmetric(horizontal: Space.xs, vertical: Space.xxs),
    tableCellsDecoration: const BoxDecoration(),
    tableVerticalAlignment: TableCellVerticalAlignment.top,
    blockquotePadding: const EdgeInsets.all(Space.md),
    blockquoteDecoration: BoxDecoration(color: theme.colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(2)),
    codeblockPadding: const EdgeInsets.all(Space.md),
    codeblockDecoration: BoxDecoration(color: card, borderRadius: BorderRadius.circular(2)),
    horizontalRuleDecoration: BoxDecoration(
      border: Border(top: BorderSide(width: 5, color: theme.dividerColor)),
    ),
  );
}

/// A column as wide as its widest cell, which a [Table] narrows toward its
/// longest word when the columns overrun the width there is — and no further
/// than that unless this does: a [Table] never takes a column below its
/// minimum, and paints one that will not fit past its own edge. So no column
/// holds out for more than an even share of the width, and a table whose
/// longest words cannot all fit breaks the longest of them instead.
/// `postcard_summary.dart`'s `columnWidths` lays a postcard's table out by
/// the same rule.
///
/// Not an [IntrinsicColumnWidth] by type, deliberately: flutter_markdown puts
/// a table of those in a horizontal scroll view, where the width is unbounded
/// and nothing narrows it.
class _ContentColumnWidth extends TableColumnWidth {
  const _ContentColumnWidth();

  static const _content = IntrinsicColumnWidth();

  @override
  double minIntrinsicWidth(Iterable<RenderBox> cells, double containerWidth) {
    final least = _content.minIntrinsicWidth(cells, containerWidth);
    if (cells.isEmpty || !containerWidth.isFinite) return least;
    final columns = (cells.first.parent! as RenderTable).columns;
    return math.min(least, containerWidth / columns);
  }

  @override
  double maxIntrinsicWidth(Iterable<RenderBox> cells, double containerWidth) => _content.maxIntrinsicWidth(cells, containerWidth);
}

/// [base] with [emojiFontFamily] added as a fallback to every style that can
/// carry running text.
///
/// Any markdown a user or an extension wrote can name a country with its flag,
/// or open with a pictograph. Body text is Roboto, which resolves no emoji at
/// all on web — CanvasKit shapes text itself and never reaches for an OS font
/// — so without the fallback those glyphs are simply absent, with no error and
/// nothing in the log. On Windows the platform substitutes Segoe UI Emoji,
/// which has no flag glyphs and draws the letters "US".
///
/// The theme's text styles already carry the fallback, but a [HaloMarkdown.style]
/// that replaces one with a hand-built `TextStyle` drops it; applying this
/// LAST is what covers that.
///
/// Every style is listed individually on purpose: `copyWith(p:)` reaches `li`,
/// `pre` and `table`, which share the `p` style, and NOTHING else — so a flag
/// in a heading or a table cell goes missing while the paragraph beside it
/// renders.
MarkdownStyleSheet _withEmojiFallback(MarkdownStyleSheet base) {
  // Appends: a style that already names a fallback keeps it, and the emoji
  // font goes last.
  TextStyle? f(TextStyle? style) => style?.copyWith(fontFamilyFallback: [...?style.fontFamilyFallback, emojiFontFamily]);
  return base.copyWith(
    p: f(base.p),
    a: f(base.a),
    code: f(base.code),
    h1: f(base.h1),
    h2: f(base.h2),
    h3: f(base.h3),
    h4: f(base.h4),
    h5: f(base.h5),
    h6: f(base.h6),
    em: f(base.em),
    strong: f(base.strong),
    del: f(base.del),
    blockquote: f(base.blockquote),
    listBullet: f(base.listBullet),
    tableHead: f(base.tableHead),
    tableBody: f(base.tableBody),
  );
}
