// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What a pane, a layout or a view says about its theme, picked in the layout
// options (docs/design/themes.md §8): the app's, a mode, a theme, or an
// override written out.

import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaml/yaml.dart';

import '../../services/theme_service.dart';
import 'yaml_reader.dart';
import 'yaml_writer.dart' as yaml_writer;

/// What a scope says about its theme: a Theme Mode, `light` or `dark`, and
/// an override as a file writes one, with no `mode` of its own. Null for
/// either says nothing.
typedef ThemeChoice = ({String? mode, Map<String, dynamic>? override});

const _inherit = 'inherit', _custom = 'custom', _modePrefix = 'mode:', _themePrefix = 'theme:';

/// [raw] as a layout keeps an override: its keys text, and nothing in it
/// that JSON cannot hold. YAML has numbers JSON has not (`.nan`, `.inf`),
/// and one stored fails that write of the layouts and every one after it;
/// as text, the resolver says what is wrong with it.
Map<String, dynamic> storableOverride(Map<dynamic, dynamic> raw) => {for (final entry in raw.entries) '${entry.key}': _storable(entry.value)};

Object? _storable(Object? value) => switch (value) {
  Map() => storableOverride(value),
  List() => [for (final entry in value) _storable(entry)],
  double() when !value.isFinite => '$value',
  null || String() || num() || bool() => value,
  _ => '$value',
};

/// A theme as a select lists it: an extension's has the extension's name in
/// small text under its own (themes.md §10).
Widget _themeRow(BuildContext context, ThemeSummary theme) {
  final owner = theme.ownerName;
  if (owner == null) return Text(theme.name);
  final style = Theme.of(context);
  return Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(theme.name, maxLines: 1, overflow: TextOverflow.ellipsis),
      Text(
        owner,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: style.textTheme.bodySmall?.copyWith(color: style.colorScheme.onSurfaceVariant),
      ),
    ],
  );
}

/// The theme select of a scope's layout options: Same as the app, Light,
/// Dark, each theme there is, and Override…, which opens [choice] as text.
class ThemeChoiceField extends StatefulWidget {
  const ThemeChoiceField({super.key, required this.themes, required this.label, required this.scopeName, required this.choice, required this.onChanged});

  final ThemeService themes;
  final String label;

  /// What the override is of, for its dialog's title: the pane's title, the
  /// view's name.
  final String scopeName;
  final ThemeChoice choice;
  final ValueChanged<ThemeChoice> onChanged;

  @override
  State<ThemeChoiceField> createState() => _ThemeChoiceFieldState();
}

class _ThemeChoiceFieldState extends State<ThemeChoiceField> {
  /// Bumped to build the select again: it keeps what was last picked, which
  /// is Override… after an override that was cancelled.
  var _built = 0;

  /// The row of the select that [choice] is: a mode alone, a theme alone
  /// that the list has, or something only its text says.
  String get _value {
    final (:mode, :override) = widget.choice;
    if (override == null || override.isEmpty) return mode == null ? _inherit : '$_modePrefix$mode';
    final theme = override['theme'];
    if (mode == null && override.length == 1 && theme is String) {
      final key = widget.themes.keyOf(theme);
      if (widget.themes.all.any((each) => each.key == key)) return '$_themePrefix$key';
    }
    return _custom;
  }

  Future<void> _edit() async {
    final edited = await showThemeOverride(context, themes: widget.themes, scopeName: widget.scopeName, choice: widget.choice);
    if (!mounted) return;
    if (edited != null) widget.onChanged(edited);
    setState(() => _built++);
  }

  void _pick(String? picked) {
    if (picked == null) return;
    if (picked == _custom) {
      _edit();
    } else if (picked.startsWith(_modePrefix)) {
      widget.onChanged((mode: picked.substring(_modePrefix.length), override: null));
    } else if (picked.startsWith(_themePrefix)) {
      widget.onChanged((mode: null, override: {'theme': picked.substring(_themePrefix.length)}));
    } else {
      widget.onChanged((mode: null, override: null));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final value = _value;
    final themes = widget.themes.all;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonFormField<String>(
          key: ValueKey((value, _built)),
          initialValue: value,
          isExpanded: true,
          icon: dropdownTrailingIcon,
          decoration: poloFieldDecoration(context, widget.label),
          items: [
            DropdownMenuItem(value: _inherit, child: Text(t.operation.layout.paneInherit)),
            DropdownMenuItem(value: '${_modePrefix}light', child: Text(t.settings.theme.light)),
            DropdownMenuItem(value: '${_modePrefix}dark', child: Text(t.settings.theme.dark)),
            for (final theme in themes) DropdownMenuItem(value: '$_themePrefix${theme.key}', child: _themeRow(context, theme)),
            DropdownMenuItem(value: _custom, child: Text(t.themes.overrideOption)),
          ],
          // The closed field has one line: the theme's name alone.
          selectedItemBuilder: (context) => [
            Text(t.operation.layout.paneInherit),
            Text(t.settings.theme.light),
            Text(t.settings.theme.dark),
            for (final theme in themes) Text(theme.name),
            Text(t.themes.overrideOption),
          ],
          onChanged: _pick,
        ),
        // Picking the row already picked changes nothing, so the override in
        // use needs a way back into its text.
        if (value == _custom) TextButton(onPressed: _edit, child: Text(t.themes.overrideEdit)),
      ],
    );
  }
}

/// The override of one scope, as text: its theme and its mode picked, and
/// its `colors` and `adjust` written as a theme file writes them, with what
/// is wrong in it listed as it is typed. Returns what it was left as, or null
/// when cancelled.
Future<ThemeChoice?> showThemeOverride(BuildContext context, {required ThemeService themes, required String scopeName, required ThemeChoice choice}) =>
    showHaloDialog<ThemeChoice>(
      context: context,
      builder: (context) => _ThemeOverrideDialog(themes: themes, scopeName: scopeName, choice: choice),
    );

class _ThemeOverrideDialog extends StatefulWidget {
  const _ThemeOverrideDialog({required this.themes, required this.scopeName, required this.choice});

  final ThemeService themes;
  final String scopeName;
  final ThemeChoice choice;

  @override
  State<_ThemeOverrideDialog> createState() => _ThemeOverrideDialogState();
}

class _ThemeOverrideDialogState extends State<_ThemeOverrideDialog> {
  /// The fields the selects above the text hold, and its text does not.
  static const _picked = ['theme', 'mode'];

  static const _example = 'colors:\n  surface: "#102030"\nadjust:\n  "band.*": { darken: 0.1 }';

  /// No theme has an empty key, where one may be keyed `inherit`.
  static const _noTheme = '';

  // A layout file may write the mode inside the override, where the option
  // beside it says nothing: it is this select's all the same.
  late String? _mode =
      widget.choice.mode ??
      switch (widget.choice.override?['mode']) {
        'light' => 'light',
        'dark' => 'dark',
        _ => null,
      };
  late String? _theme = switch (widget.choice.override?['theme']) {
    final String theme => widget.themes.keyOf(theme),
    _ => null,
  };
  late final _text = TextEditingController(text: _written(widget.choice.override));

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  static String _written(Map<String, dynamic>? override) {
    final rest = {
      for (final entry in (override ?? const <String, dynamic>{}).entries)
        if (!_picked.contains(entry.key)) entry.key: entry.value,
    };
    return rest.isEmpty ? '' : yaml_writer.toYaml(rest);
  }

  /// What the text says, with what is wrong in it. With no [fields] it
  /// cannot be read as an override at all, and the problems are the parser's
  /// own, where it has any to give.
  ({Map<String, dynamic>? fields, List<String> problems}) _read() {
    const unreadable = (fields: null, problems: <String>[]);
    final Object? decoded;
    try {
      decoded = _text.text.trim().isEmpty ? const <String, dynamic>{} : loadPlainYaml(_text.text);
    } on YamlException catch (error) {
      final line = error.span?.start.line;
      return (fields: null, problems: [line == null ? error.message : 'line ${line + 1}: ${error.message}']);
    } on YamlTooLargeException {
      return unreadable;
    } on StackOverflowError {
      return unreadable;
    }
    if (decoded is! Map<String, dynamic>) return unreadable;
    final fields = storableOverride({
      for (final entry in decoded.entries)
        if (!_picked.contains(entry.key)) entry.key: entry.value,
    });
    return (
      fields: fields,
      problems: [
        // In English and as the resolver says its own: they name the keys.
        for (final field in _picked)
          if (decoded.containsKey(field)) '"$field" is chosen above, not here',
        ...widget.themes.overrideProblems({...fields, 'theme': ?_theme, 'mode': ?_mode}),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final theme = Theme.of(context);
    final (:fields, :problems) = _read();
    final themes = widget.themes.all;
    // A theme that is not here is still the one named: the scope draws in
    // the theme around it until the theme arrives.
    final missing = _theme != null && !themes.any((each) => each.key == _theme);
    return HaloDialog(
      title: Text(t.themes.overrideTitle(name: widget.scopeName)),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _theme ?? _noTheme,
                    isExpanded: true,
                    icon: dropdownTrailingIcon,
                    decoration: poloFieldDecoration(context, t.themes.label),
                    items: [
                      DropdownMenuItem(value: _noTheme, child: Text(t.operation.layout.paneInherit)),
                      for (final each in themes) DropdownMenuItem(value: each.key, child: _themeRow(context, each)),
                      if (missing) DropdownMenuItem(value: _theme, child: Text(widget.themes.missingName(_theme!))),
                    ],
                    selectedItemBuilder: (context) => [
                      Text(t.operation.layout.paneInherit),
                      for (final each in themes) Text(each.name),
                      if (missing) Text(widget.themes.missingName(_theme!)),
                    ],
                    onChanged: (picked) => setState(() => _theme = picked == _noTheme ? null : picked),
                  ),
                ),
                const SizedBox(width: Space.md),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _mode ?? _inherit,
                    isExpanded: true,
                    icon: dropdownTrailingIcon,
                    decoration: poloFieldDecoration(context, t.settings.theme.title),
                    items: [
                      DropdownMenuItem(value: _inherit, child: Text(t.operation.layout.paneInherit)),
                      DropdownMenuItem(value: 'light', child: Text(t.settings.theme.light)),
                      DropdownMenuItem(value: 'dark', child: Text(t.settings.theme.dark)),
                    ],
                    onChanged: (picked) => setState(() => _mode = picked == _inherit ? null : picked),
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.lg),
            TextField(
              controller: _text,
              minLines: 6,
              maxLines: 12,
              autocorrect: false,
              enableSuggestions: false,
              style: haloMonoStyle(context),
              decoration: poloFieldDecoration(
                context,
                t.themes.overrideColors,
                hintText: _example,
              ).copyWith(hintStyle: haloMonoStyle(context, color: theme.colorScheme.onSurface.withValues(alpha: 0.38)), alignLabelWithHint: true),
              onChanged: (_) => setState(() {}),
            ),
            Padding(
              padding: const EdgeInsets.only(top: Space.xs),
              child: Text(t.themes.overrideColorsHelp, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            ),
            if (fields == null)
              Padding(
                padding: const EdgeInsets.only(top: Space.lg),
                child: Text(t.themes.overrideUnreadable, style: TextStyle(color: theme.colorScheme.error)),
              )
            else if (problems.isNotEmpty) ...[
              const SizedBox(height: Space.lg),
              Text(
                t.sets.problemCount(count: problems.length, n: formatNumber(problems.length)),
                style: theme.textTheme.titleSmall,
              ),
            ],
            for (final problem in problems)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: Space.xs),
                child: Text(problem),
              ),
          ],
        ),
      ),
      cancel: TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(t.common.cancel)),
      actions: [
        FilledButton(
          // What is wrong inside is kept and said, as in a theme: only text
          // that is no override at all has nothing to keep.
          onPressed: fields == null
              ? null
              : () {
                  final override = {'theme': ?_theme, ...fields};
                  Navigator.of(context).pop((mode: _mode, override: override.isEmpty ? null : override));
                },
          child: Text(t.common.save),
        ),
      ],
    );
  }
}
