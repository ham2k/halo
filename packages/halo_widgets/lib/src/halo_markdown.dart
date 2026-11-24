// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:math' as math;

import 'package:flutter/material.dart'; // ignore: deprecated_member_use -- HALO-952 material_ui migration
import 'package:flutter/rendering.dart' show RenderTable;
import 'package:flutter_markdown/flutter_markdown.dart';

import 'spacing.dart';
import 'theme.dart';

/// Block markdown, the one way the app renders it: a [MarkdownBody] over the
/// house style sheet, with [style] applied on top and the emoji font added
/// last. Inline, single-line markdown is [InlineMarkdownText]'s job.
///
/// The house sheet is [MarkdownStyleSheet.fromTheme] plus the house table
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
    final base = _houseStyleSheet(Theme.of(context));
    final images = sizedImageBuilder ?? MarkdownImages.maybeOf(context) ?? markdownAltText;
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

MarkdownStyleSheet _houseStyleSheet(ThemeData theme) => MarkdownStyleSheet.fromTheme(theme).copyWith(
  tableColumnWidth: const _ContentColumnWidth(),
  tableHeadAlign: TextAlign.left,
  tableVerticalAlignment: TableCellVerticalAlignment.top,
  tableBorder: const TableBorder(),
  tableCellsPadding: const EdgeInsets.symmetric(horizontal: Space.xs, vertical: Space.xxs),
);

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
  // Appends, like _withTabularFigures does with fontFeatures: a style that
  // already names a fallback keeps it, and the emoji font goes last.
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
