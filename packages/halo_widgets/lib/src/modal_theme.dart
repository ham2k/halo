// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The theme of what opens over a view: its dialogs and Modal Panes
// (docs/design/themes.md §8). A dialog is the view's and not the pane's it
// was opened from, and a Modal Pane is a route of its own that inherits
// nothing from either, so both are told which theme is theirs.

import 'package:material_ui/material_ui.dart';

/// Names the theme of the dialogs and Modal Panes opened over [child], a
/// view of the app.
///
/// [themeOf] is asked on every build of what is open, and again when
/// [changes] says so or the view is built in another theme: a theme changed
/// from a pane that is itself open over the view shows in that pane.
class ModalTheme extends StatefulWidget {
  const ModalTheme({super.key, required this.changes, required this.themeOf, required this.child});

  final Listenable changes;
  final ThemeData Function(BuildContext context) themeOf;
  final Widget child;

  /// The theme of what opens from [context]: the view's it is in, or over.
  /// From a context in neither (a command, a file dropped on the window) it
  /// is the view on screen's. Null where there is none, and what opens
  /// draws in the theme it would have had.
  static ModalThemeSource? sourceOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<_ModalThemeScope>()?.source ?? _ModalThemeState._onScreen()?._source;

  @override
  State<ModalTheme> createState() => _ModalThemeState();
}

class _ModalThemeState extends State<ModalTheme> {
  /// In the order mounted, so the view of the route on top is last.
  static final _mounted = <_ModalThemeState>[];

  /// A view under a page, or put away behind another, is mounted with its
  /// tickers off: the one on screen is the last whose tickers run.
  static _ModalThemeState? _onScreen() {
    for (final state in _mounted.reversed) {
      if (state._tickersRun) return state;
    }
    return null;
  }

  late final _source = ModalThemeSource._(this);
  bool _tickersRun = true;

  /// Says when a build of the view found it in another theme. What is open
  /// over the view is no child of it, so that build does not reach it. Never
  /// disposed: what the view opened may outlive it, still listening.
  final _themeChanged = ValueNotifier(0);
  ThemeData? _theme;

  @override
  void initState() {
    super.initState();
    _mounted.add(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _tickersRun = TickerMode.valuesOf(context).enabled;
  }

  @override
  void dispose() {
    _mounted.remove(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.themeOf(context);
    if (!identical(theme, _theme)) {
      final first = _theme == null;
      _theme = theme;
      // After this frame: telling a listener now would mark it for a build
      // from inside one.
      if (!first) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _themeChanged.value++;
        });
      }
    }
    return _ModalThemeScope(source: _source, child: widget.child);
  }
}

/// The theme of one view, for what opens over it.
final class ModalThemeSource {
  ModalThemeSource._(this._state);

  // The view may be gone from under what it opened: its last word stands.
  final _ModalThemeState _state;

  /// [child] in the view's theme, and what opens from it in the same.
  Widget wrap(Widget child) => _ModalThemeScope(
    source: this,
    child: ListenableBuilder(
      listenable: Listenable.merge([_state.widget.changes, _state._themeChanged]),
      builder: (context, child) => Theme(data: _state.widget.themeOf(context), child: child!),
      child: child,
    ),
  );
}

class _ModalThemeScope extends InheritedWidget {
  const _ModalThemeScope({required this.source, required super.child});

  final ModalThemeSource source;

  @override
  bool updateShouldNotify(_ModalThemeScope old) => old.source != source;
}
