// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

part of 'form_renderer.dart';

/// A settings list's field write that failed: its `onChange` threw. The field
/// says so itself, under what was typed, so a generic "something went wrong"
/// on top would only repeat it. Matched by type rather than by the report's
/// context, which only describes itself in a debug build.
class FormFieldCommitFailed implements Exception {
  final String key;
  final Object cause;
  const FormFieldCommitFailed(this.key, this.cause);
  @override
  String toString() => 'Setting "$key" not saved: $cause';
}
