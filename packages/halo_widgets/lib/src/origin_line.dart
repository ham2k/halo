// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:material_ui/material_ui.dart';

import 'mdi_icons.g.dart';
import 'spacing.dart';

/// Who a dialog or a notice is from, where that is not the app: one line the
/// app writes above whatever the sender wrote. The title, the text and the
/// fields below it are the sender's to word however it likes, so this is the
/// only part of the surface that says whose words they are — a form asking
/// for a password under the app's own name would otherwise read as the app
/// asking.
class OriginLine extends StatelessWidget {
  /// The whole line, already in the operator's language.
  final String text;

  /// Over a surface with its own ink, that ink; the theme's quiet one otherwise.
  final Color? color;

  const OriginLine(this.text, {super.key, this.color});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ink = color ?? theme.colorScheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.xs),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(MdiIcons.puzzleOutline, size: 14, color: ink),
          const SizedBox(width: Space.xs),
          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelMedium?.copyWith(color: ink),
            ),
          ),
        ],
      ),
    );
  }
}
