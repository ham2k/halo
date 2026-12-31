// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Merging an extension's `processQsoBeforeSave` patch into a QSO.
//
// A pure function, deliberately separate from `ExtensionService`: this is the
// contract extensions are held to, and it needs to be exercised against the
// awkward shapes a hook can return without standing up the JS runtime.

import 'package:halo_core/halo_core.dart' show qsoHistoryKey;

/// What a patch may set in `their` and `our` with no grant: the exchange, and
/// where the other station is — what a contest projects from its own ref. The
/// consent screen words these, so a field added here is one no operator was
/// told about.
const _projectedFields = {
  'their': {'exchange', 'grid', 'lat', 'lon', 'state', 'county', 'arrlSection'},
  'our': {'exchange'},
};

/// [qso] with [patch] merged in, on behalf of an extension that owns the ref
/// types [owners], as the kernel reports them beside its answer: the types it
/// alone answers for with a declared, bare `ref:<type>` hook.
///
/// Unless [anyField], which is the operator's consent to `requiresDraftWrite`
/// or `requiresLogWrite`, only [_projectedFields] and `refs` are read from the
/// patch: the call, the band, the time or an `event` would otherwise falsify
/// every contact saved, from an extension the operator was told only reads the
/// log. With [blanksOnly] those fields, and the ones on the extension's own
/// ref, are filled where the contact holds nothing ([_holds]) and never
/// replaced.
///
/// Shallow at the top level, EXCEPT for `our`, `their`, `refs` and the two
/// unpatchable keys below. A blank top-level value (null, an empty or
/// all-space string, an empty list or map) is skipped: at the top level a
/// patch can fill or replace a field, never empty one. A blank INSIDE `our`
/// or `their` still clears that one field — contests clear `their.exchange`
/// that way.
///
/// `our` and `their` merge one level deep. That exception is the whole point:
/// a contest returns `{'their': {'exchange': 'ZN14'}}` meaning "set this one
/// field", and a plain shallow merge would replace the whole `their` map —
/// taking the callsign, the RST and the lookup's `guess` with it.
///
/// `refs` merges FIELD-WISE into the ref of each type in [owners], and can
/// touch nothing else. A contest needs this to record what it actually sent when the
/// operator typed nothing — the country file's zone, written as data of record
/// so the log, the scorer and the export cannot disagree
/// (docs/design/contests.md §8). The narrowness is what makes it safe:
///   * no other activity's ref can be dropped or altered — a patch entry whose
///     type isn't in [owners] is ignored;
///   * no ref is ever removed, only merged into or appended;
///   * no field is ever removed, so the serial the core allocates moments later
///     inside `QsosRepository.add`'s transaction cannot be clobbered.
///
/// `uuid` is never patchable, nor is `history`: where a contact came from
/// and what changed it is the app's record, never an extension's claim.
///
/// Neither input is mutated: the caller's QSO may be the one a call-list batch
/// is still iterating over, so writing through would leak one call's exchange
/// onto the next.
Map<String, dynamic> mergeQsoPatch(
  Map<String, dynamic> qso,
  Map<String, dynamic> patch, {
  required Set<String> owners,
  bool anyField = false,
  bool blanksOnly = false,
}) {
  if (patch.isEmpty) return qso;

  final merged = Map<String, dynamic>.from(qso);
  for (final entry in patch.entries) {
    final key = entry.key;
    var value = entry.value;

    if (key == 'uuid' || key == qsoHistoryKey) continue;

    if (key == 'refs') {
      final refs = _mergeOwnRefs(merged['refs'], value, owners, blanksOnly: blanksOnly);
      if (refs != null) merged['refs'] = refs;
      continue;
    }

    if (!anyField) {
      final fields = _projectedFields[key];
      if (fields == null || value is! Map) continue;
      final held = merged[key];
      value = {
        for (final field in value.entries)
          if (fields.contains(field.key) && !(blanksOnly && _holds(held, field.key))) field.key: field.value,
      };
      if (value.isEmpty) continue;
    }

    if ((key == 'our' || key == 'their') && value is Map) {
      final existing = merged[key];
      merged[key] = {if (existing is Map) ...existing.cast<String, dynamic>(), ...value.cast<String, dynamic>()};
    } else if (!_isBlank(value)) {
      merged[key] = value;
    }
  }
  return merged;
}

/// A blank top-level value is no instruction: one extension returning
/// `notes: ''` would otherwise empty the field on every contact saved while it
/// is enabled.
bool _isBlank(Object? value) =>
    value == null || (value is String && value.trim().isEmpty) || (value is Iterable && value.isEmpty) || (value is Map && value.isEmpty);

/// One location in three fields: `lat`/`lon` outrank a `grid`
/// (docs/design/locations.md), so a pair filled in beside a grid replaces it.
const _location = {'grid', 'lat', 'lon'};

/// Whether [held] — a contact's `their` or `our`, or a ref — has a value for
/// [field] that a patch filling blanks would replace.
bool _holds(Object? held, Object? field) => held is Map && (_location.contains(field) ? _location : {field}).any((name) => !_isBlank(held[name]));

/// [existing] refs with the extension's own refs merged from [patchRefs] — or
/// null when the patch carried nothing this extension is allowed to write, so
/// the caller leaves `refs` exactly as it found it.
List<Map<String, dynamic>>? _mergeOwnRefs(Object? existing, Object? patchRefs, Set<String> owners, {required bool blanksOnly}) {
  if (patchRefs is! List || owners.isEmpty) return null;

  final result = <Map<String, dynamic>>[
    for (final ref in (existing is List ? existing : const []))
      if (ref is Map) ref.cast<String, dynamic>(),
  ];

  var changed = false;
  for (final entry in patchRefs) {
    if (entry is! Map) continue;
    // The only refs an extension may write are the ones it owns. A contest
    // trying to stamp POTA's ref — or its own under some other type — is
    // ignored rather than trusted.
    final type = entry['type'];
    if (type is! String || !owners.contains(type)) continue;

    final index = result.indexWhere((r) => r['type'] == type);
    if (index >= 0) {
      final held = result[index];
      result[index] = {
        ...held,
        for (final field in entry.cast<String, dynamic>().entries)
          if (!(blanksOnly && _holds(held, field.key))) field.key: field.value,
      };
    } else {
      result.add({...entry.cast<String, dynamic>()});
    }
    changed = true;
  }
  return changed ? result : null;
}
