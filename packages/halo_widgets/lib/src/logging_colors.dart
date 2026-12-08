// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:material_ui/material_ui.dart';

import 'theme_tokens.dart';

/// What the logging area paints with: one set while a new QSO is composed,
/// another while an existing one is edited (docs/design/themes.md, *Logging
/// area*).
///
/// The area puts the set for its state in the theme it wraps its controls in,
/// so a widget inside reads [of] and never asks which state it is in. Outside
/// any logging area [of] answers with the new-QSO set.
@immutable
class LoggingColors extends ThemeExtension<LoggingColors> {
  /// The area's ground.
  final Color background;

  /// Labels, values and icons on [background].
  final Color text;

  /// The focused field's line, a selected chip, the log button.
  final Color accent;

  /// What is drawn on an [accent] fill.
  final Color onAccent;

  /// A secondary-control chip at rest.
  final Color chip;

  /// A field's ground, the same in both states.
  final Color fieldBackground;

  const LoggingColors({
    required this.background,
    required this.text,
    required this.accent,
    required this.onAccent,
    required this.chip,
    required this.fieldBackground,
  });

  /// The set for one state, from [tokens]. Each name is written out at its
  /// read: the guard that checks token names sees only a literal.
  factory LoggingColors.fromTokens(HaloTokens tokens, {required bool editing}) => editing
      ? LoggingColors(
          background: tokens['logging.edit.background'],
          text: tokens['logging.edit.text'],
          accent: tokens['logging.edit.accent'],
          onAccent: tokens['logging.edit.onAccent'],
          chip: tokens['logging.edit.chip'],
          fieldBackground: tokens['logging.field.background'],
        )
      : LoggingColors(
          background: tokens['logging.new.background'],
          text: tokens['logging.new.text'],
          accent: tokens['logging.new.accent'],
          onAccent: tokens['logging.new.onAccent'],
          chip: tokens['logging.new.chip'],
          fieldBackground: tokens['logging.field.background'],
        );

  static LoggingColors of(BuildContext context) => fromTheme(Theme.of(context));

  /// [of] for a theme already in hand.
  static LoggingColors fromTheme(ThemeData theme) => theme.extension<LoggingColors>() ?? LoggingColors.fromTokens(HaloTokens.fromTheme(theme), editing: false);

  /// [theme] carrying the set for [editing], for the subtree that is a
  /// logging area.
  static ThemeData themed(ThemeData theme, {required bool editing}) => theme.copyWith(
    extensions: [
      ...theme.extensions.values,
      LoggingColors.fromTokens(HaloTokens.fromTheme(theme), editing: editing),
    ],
  );

  @override
  LoggingColors copyWith({Color? background, Color? text, Color? accent, Color? onAccent, Color? chip, Color? fieldBackground}) => LoggingColors(
    background: background ?? this.background,
    text: text ?? this.text,
    accent: accent ?? this.accent,
    onAccent: onAccent ?? this.onAccent,
    chip: chip ?? this.chip,
    fieldBackground: fieldBackground ?? this.fieldBackground,
  );

  @override
  LoggingColors lerp(LoggingColors? other, double t) => t < 0.5 ? this : (other ?? this);

  /// By value, because [ThemeData]'s own equality compares its extensions
  /// with `==`: by identity, the area's theme reads as changed on every
  /// build, and `Theme` rebuilds everything under it that reads the theme,
  /// which the area does on every keystroke.
  @override
  bool operator ==(Object other) =>
      other is LoggingColors &&
      other.background == background &&
      other.text == text &&
      other.accent == accent &&
      other.onAccent == onAccent &&
      other.chip == chip &&
      other.fieldBackground == fieldBackground;

  @override
  int get hashCode => Object.hash(background, text, accent, onAccent, chip, fieldBackground);
}
