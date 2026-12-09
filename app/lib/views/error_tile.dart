// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Replacement for Flutter's built-in ErrorWidget (the release-mode grey box /
// debug red screen): a compact tile shown in place of the one widget whose
// build threw, so a bad cell in a panel doesn't take the session down with it.
// Installed globally by ErrorReportingService._installLocalHooks().
//
// Built from primitives only (no Material/Theme lookups): this renders at
// arbitrary — possibly broken — points in the tree, where Theme.of or
// Directionality may be unavailable, so nothing it needs comes from a context.
// Its colors are the built-in theme's `errorTile.*`: fixed mid-tones that read
// on both light and dark surfaces. A name the table does not have throws here,
// in the one build that replaces a failed build.

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:halo_widgets/halo_widgets.dart';

class HaLoErrorTile extends StatelessWidget {
  final FlutterErrorDetails details;

  const HaLoErrorTile({super.key, required this.details});

  @override
  Widget build(BuildContext context) {
    final tokens = HaloTokens.light;
    final ink = tokens['errorTile.text'];
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: Space.md, vertical: Space.md),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: tokens['errorTile.background'],
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: tokens['errorTile.border']),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // An MDI glyph, not a warning-sign character: the app bundles no
            // font with a monochrome one, so the character resolves through
            // the colour-emoji fallback and paints a colour triangle at emoji
            // metrics beside 11pt text.
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(MdiIcons.alert, size: 12, color: ink),
                const SizedBox(width: Space.xs),
                Flexible(
                  child: Text(
                    'Something went wrong here',
                    style: TextStyle(color: ink, fontSize: 11, fontWeight: FontWeight.w600),
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            // The exception itself is only useful (and only safe to show)
            // during development; release users get the neutral label plus
            // the StatusBar notice's "Copy details" for support.
            if (kDebugMode)
              Padding(
                padding: const EdgeInsets.only(top: Space.xs),
                child: Text(
                  details.exceptionAsString(),
                  style: TextStyle(color: ink, fontSize: 9.5),
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
