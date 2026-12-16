// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The `getChecklist` host call's arguments, checked the same way by every
// host that answers it — the app, and halo-ext and the test harnesses, which
// keep no checklist. A host that answered null without checking would pass
// an extension's malformed call in its tests and refuse it in the app.

import 'package:halo_core/halo_core.dart';

import 'engine_runtime.dart' show ExtensionHostException;

/// The program, holder and edition a `getChecklist` call names, or an
/// [ExtensionHostException] saying which one is malformed.
({String program, String? holder, String? edition}) checklistParams(Map<String, dynamic> params) {
  final program = params['program'];
  final holder = params['holder'];
  final edition = params['edition'];
  if (program is! String || program.isEmpty) throw ExtensionHostException('getChecklist: `program` must be a program key');
  if (holder != null && holder is! String) throw ExtensionHostException('getChecklist: `holder` must be a string');
  if (edition != null && edition is! String) throw ExtensionHostException('getChecklist: `edition` must be a string');
  return (program: program, holder: holder as String?, edition: edition as String?);
}

/// The edition of [program] a `getChecklist` call reads: [edition] when it
/// is one the program can have, its current one when left out. Refused
/// rather than answered empty, which would read as "nothing worked".
String checklistEdition(String program, ChasingEditions editions, String? edition, {required String? current}) {
  final at = edition ?? current;
  if (at == null) throw ExtensionHostException('getChecklist: `$program` keeps a checklist per event; name its `edition`');
  final fits = switch (editions) {
    ChasingEditions.lifetime => at.isEmpty,
    ChasingEditions.annual => RegExp(r'^\d{4}$').hasMatch(at),
    ChasingEditions.event => at.isNotEmpty,
  };
  if (!fits) throw ExtensionHostException('getChecklist: `$program` has no edition "$at" (its editions are ${editions.name})');
  return at;
}
