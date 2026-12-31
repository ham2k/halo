// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:math' show max;

import 'package:flutter/foundation.dart';

/// Text that an extension's row of the ⌘K dialog typed into the field, as the
/// edits made since leave it. A command runs under the grants of whoever
/// answers it, so while there is one of these only [by]'s hooks are asked what
/// the field means (`CommandEngine.offeredBy`). Asked of the app's, the next
/// Enter would have the app carry out in its own name a command an extension
/// wrote.
@immutable
class OfferedText {
  factory OfferedText(String text, {required String by}) {
    final row = _shape(text);
    return OfferedText._(row, by, row, 0, row.length);
  }

  const OfferedText._(this._row, this.by, this._field, this._start, this._end);

  /// The extension whose row it is, as `ExtensionService` signs it.
  final String by;

  /// What the row typed.
  final String _row;

  /// What the field holds, and the stretch of it that came from [_row].
  final String _field;
  final int _start, _end;

  /// This text after an edit that left [field] in the field, or null when what
  /// is there is the operator's own.
  ///
  /// The whole of the row's text stays the extension's whatever is typed
  /// around it. Cut short, it does until something is typed: a row that typed
  /// "DEVMODEX" is not the operator's for losing a letter, but the "AM" they
  /// type over "SATMODE" is.
  ///
  /// [replaced] is what was selected before the edit. It tells the "D" typed
  /// over all of "DX" from a "DX" that lost its X.
  OfferedText? after(String field, {String replaced = ''}) {
    final now = _shape(field);
    if (now == _field) return this;
    if (now.isEmpty || _shape(replaced) == _field) return null;

    final whole = now.indexOf(_row);
    if (whole >= 0) return OfferedText._(_row, by, now, whole, whole + _row.length);

    // An edit replaces one stretch. When it only deletes, what is left is the
    // text before that stretch and the text after it.
    final deleted = _field.length - now.length;
    if (deleted < 0) return null;
    var at = 0;
    while (at < now.length && now[at] == _field[at]) {
      at++;
    }
    if (!_field.endsWith(now.substring(at))) return null;
    int moved(int index) => index <= at ? index : max(at, index - deleted);
    final start = moved(_start), end = moved(_end);
    return start == end ? null : OfferedText._(_row, by, now, start, end);
  }

  /// [text] as `commandFieldFormatters` may leave it. A row's text bypasses
  /// them, and the next keystroke has them rework the whole of it: compared as
  /// it was put there, all of that would pass for typing. Whitespace goes
  /// altogether, since a space typed at the end is no part of the command.
  static String _shape(String text) => text.toUpperCase().replaceAll(_whitespace, '').replaceAll('.', '/');

  static final _whitespace = RegExp(r'\s');
}
