// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../services/theme_service.dart';

/// [child] in the theme of [place]: the theme in use, under the overrides
/// that reach the place (docs/design/themes.md §8).
///
/// Follows the settings itself: a theme imported while a view is open, over
/// the one an override names, changes no theme above it, so nothing above
/// would rebuild this.
class ThemeScope extends StatelessWidget {
  const ThemeScope({super.key, required this.themes, required this.place, required this.child}) : _ofView = false, _ofPane = false;

  /// A docked view as a whole. What opens over it, its dialogs and Modal
  /// Panes, draws in the same theme, whichever of its panes opened it.
  const ThemeScope.view({super.key, required this.themes, required this.place, required this.child}) : _ofView = true, _ofPane = false;

  /// One pane of a dock, on the theme's ground. A pane paints no ground of
  /// its own: it shows the view's through, which is in the view's theme.
  const ThemeScope.pane({super.key, required this.themes, required this.place, required this.child}) : _ofView = false, _ofPane = true;

  final ThemeService themes;
  final ThemePlace place;
  final Widget child;
  final bool _ofView;
  final bool _ofPane;

  ThemeData _themeOf(BuildContext context) => themes.themeAt(place, themes.brightnessOf(context));

  @override
  Widget build(BuildContext context) {
    final themed = ListenableBuilder(
      listenable: themes.settings,
      builder: (context, child) {
        final theme = _themeOf(context);
        // A Material and not a colored box, which would hide the ink of
        // the tiles over it.
        return Theme(
          data: theme,
          child: _ofPane ? Material(color: theme.scaffoldBackgroundColor, child: child) : child!,
        );
      },
      child: child,
    );
    return _ofView ? ModalTheme(changes: themes.settings, themeOf: _themeOf, child: themed) : themed;
  }
}
