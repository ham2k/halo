// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../services/halo_services.dart';
import '../../services/sets/theme_set_category.dart';

/// The themes, an import asking on [context] what to do with a file whose
/// theme the operator already has: a theme is changed by exporting it,
/// editing the file and importing it again, so the same key coming back is
/// the usual case and not a mistake.
ThemeSetCategory themeSets(BuildContext context, HaLoServices services) => ThemeSetCategory(
  services.themes,
  askReplace: (name) => showHaloDialog<ThemeImportChoice>(
    context: context,
    builder: (context) => HaloDialog(
      title: Text(context.t.themes.replaceTitle),
      content: Text(context.t.themes.replaceText(name: name)),
      cancel: TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.t.common.cancel)),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(ThemeImportChoice.keepBoth), child: Text(context.t.themes.keepBoth)),
        FilledButton(onPressed: () => Navigator.of(context).pop(ThemeImportChoice.replace), child: Text(context.t.themes.replace)),
      ],
    ),
  ),
);
