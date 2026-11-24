// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter/material.dart'; // ignore: deprecated_member_use -- HALO-952 material_ui migration

import 'section_header.dart';
import 'spacing.dart';
import 'theme.dart';

/// The FILLED heading band — the shelf a group of rows sits on, as opposed to
/// [SectionHeader]'s unfilled heading, which names a group of rows already on
/// one (docs/design/user-interface.md § Settings lists).
///
/// The Settings panel's categories are the other use, with a chevron and a
/// tap (`CollapsibleSection`). This is the same band without them, for a
/// surface whose groups do not collapse — the equipment editor's, which
/// divides one form into what the equipment IS doing and how it is WIRED.
///
/// The ground runs edge to edge and the TITLE takes the row inset, which is
/// what makes a band read as the shelf rather than as one highlighted row.
/// So a host that pads its content horizontally has to spend that padding on
/// its rows instead, or this floats in a gutter.
class CategoryBand extends StatelessWidget {
  final String title;

  /// Overrides the accent the title is drawn in — the dev-mode orange, where
  /// a caller marks a section as developer-only.
  final Color? color;

  /// Under the title, in the ordinary body face.
  final Widget? subtitle;

  /// A control belonging to the category as a whole — the Station panel's Add
  /// Equipment button. Right-aligned in the band, opposite the title, because
  /// a control that acts on a whole category has nowhere else to be: as the
  /// last ROW of a long list it is the one thing an operator has to scroll to
  /// find.
  final Widget? trailing;

  /// A disclosure indicator or icon before the title.
  final Widget? leading;

  /// A full-width row under the title, on the band's own ground and pinned
  /// with it — for a category whose first row IS what it is about (the
  /// Station panel's current transceiver). Not inset: a row takes the inset
  /// itself, the way the rows under the band do.
  final Widget? below;

  const CategoryBand(this.title, {super.key, this.color, this.subtitle, this.trailing, this.leading, this.below});

  @override
  Widget build(BuildContext context) {
    // The rows' own inset, and their own default for "none" — a band whose
    // idea of no-inset differs from theirs lands its title off the rows it
    // heads, which is the trap halo_dialog.dart's contentPadding note names.
    final inset = (ListTileTheme.of(context).contentPadding ?? EdgeInsets.zero).resolve(Directionality.of(context));
    final heading = Padding(
      padding: EdgeInsets.fromLTRB(inset.left, Space.md, inset.right, below == null ? Space.md : Space.xs),
      child: Row(
        children: [
          if (leading != null) ...[leading!, const SizedBox(width: Space.md)],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: SectionHeader.titleStyle(context, color: color)),
                if (subtitle != null) ...[const SizedBox(height: Space.xs), subtitle!],
              ],
            ),
          ),
          if (trailing != null) ...[const SizedBox(width: Space.md), trailing!],
        ],
      ),
    );
    return Material(
      color: haloCategoryBandColor(context),
      child: below == null ? heading : Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [heading, below!]),
    );
  }

  /// This band pinned over its own rows, the way [SectionHeader.pinned] is —
  /// and opaque for the same reason, which its own ground already answers.
  Widget get asPinnedSliver => PinnedHeaderSliver(child: this);
}
