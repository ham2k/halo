// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The themes extensions offer (docs/extensions/themes.md,
// docs/design/themes.md §10): theme documents the operator picks as they
// pick their own, and never changes — an export of one is theirs to edit.
//
// Kept in a device pref rather than a setting, as the keyer sets extensions
// offer are (offered_keyer_sets.dart): they are what this device's
// extensions said. Kept at all, rather than only in memory, so a theme in
// use is found at launch, before the extensions have activated and said it
// again.

import 'dart:convert';

import 'package:halo_core/halo_core.dart';

import '../settings_service.dart';
import 'set_tree.dart';

/// One theme an extension offers. [document] is the extension's own, as it
/// decodes and under its own key, with an `extends` that names another of
/// the hook's themes spelled as that theme's id; [id] is what it is found
/// by, `ext:<hook key>:<theme key>`. [ownerName] is what a list says of
/// whose it is — null for a core extension's, which is the app's own and
/// listed as the built-in theme is.
typedef OfferedTheme = ({String id, String owner, String? ownerName, Map<String, dynamic> document});

/// Every theme the extensions offer.
class OfferedThemes {
  OfferedThemes([List<OfferedTheme> themes = const []]) : themes = List.unmodifiable(themes);

  final List<OfferedTheme> themes;

  /// Each as it reads, by id.
  late final Map<String, ThemeDocument> documents = {for (final theme in themes) theme.id: ThemeDocument.read(theme.document, id: theme.id)};

  /// Reads what [toJson] wrote; an entry it cannot read is left out.
  factory OfferedThemes.fromJson(Map<String, dynamic> json) {
    final themes = <OfferedTheme>[];
    final ids = <String>{};
    if (json['themes'] case final List<dynamic> entries) {
      for (final entry in entries) {
        if (entry is! Map) continue;
        final (id, owner, ownerName, document) = (entry['id'], entry['owner'], entry['ownerName'], entry['document']);
        // An id nothing can be split into a hook's key and a theme's is none.
        if (id is! String || !isOfferedSetId(id) || id.lastIndexOf(':') <= offeredSetIdPrefix.length) continue;
        if (owner is! String || ownerName is! String? || document is! Map || !ids.add(id)) continue;
        final theme = (id: id, owner: owner, ownerName: ownerName, document: document.cast<String, dynamic>());
        try {
          ThemeDocument.read(theme.document, id: id);
        } on ThemeDocumentException {
          continue;
        }
        themes.add(theme);
      }
    }
    return OfferedThemes(themes);
  }

  Map<String, dynamic> toJson() => {
    'themes': [
      for (final (:id, :owner, :ownerName, :document) in themes) {'id': id, 'owner': owner, 'ownerName': ?ownerName, 'document': document},
    ],
  };

  /// [hookKey]'s answer [item] as an offered theme, under extension [owner]
  /// listed as [ownerName]. Its id is put under [hookKey], so two extensions'
  /// `amber` themes are two themes. Throws [FormatException] for what is
  /// not a theme document (ThemeDocument, extensions/sdk/src/types.ts).
  static OfferedTheme parse(Map<String, dynamic> item, {required String hookKey, required String owner, required String? ownerName}) {
    // The kernel's, never a theme's.
    final document = _plain({...item}..remove('hookKey')) as Map<String, dynamic>;
    final key = document['key'];
    // An id holds them: the last one is where the theme's own key starts.
    if (key is String && key.contains(':')) throw FormatException('theme "$key": a "key" with a ":" in it');
    final id = '$offeredSetIdPrefix$hookKey:$key';
    // An override names a theme by its id, and reads none longer.
    if (id.length > themeIdMaxLength) throw FormatException('theme "$key": an id longer than $themeIdMaxLength characters, "$id"');
    // A bare key is another theme of this hook's: an extension names its own
    // themes, and cannot know what else this device has.
    if (document['extends'] case final String parent when parent != ham2kThemeKey && !isOfferedSetId(parent)) {
      document['extends'] = '$offeredSetIdPrefix$hookKey:$parent';
    }
    try {
      ThemeDocument.read(document, id: id);
    } on ThemeDocumentException catch (e) {
      throw FormatException(key is String && key.isNotEmpty ? 'theme "$key": ${e.detail}' : 'a theme with ${e.detail}');
    }
    return (id: id, owner: owner, ownerName: ownerName, document: document);
  }

  /// [value] as a pref can hold it and a theme file can be written from it.
  static Object? _plain(Object? value) => switch (value) {
    Map() => {for (final entry in value.entries) '${entry.key}': _plain(entry.value)},
    List() => [for (final entry in value) _plain(entry)],
    String() || num() || bool() || null => value,
    _ => '$value',
  };
}

/// [OfferedThemes] as last read, with the stored text it came from: the
/// themes are read on the path of the app's root rebuild, and decoding the
/// pref for each read is what this keeps from happening.
final _decoded = Expando<({String? stored, OfferedThemes themes})>();

extension OfferedThemesSettings on SettingsService {
  static const prefsKey = 'offeredThemes';

  /// The identical instance for as long as the pref holds the same text.
  OfferedThemes get offeredThemes {
    final stored = _stored;
    final memo = _decoded[this];
    if (memo != null && memo.stored == stored) return memo.themes;
    final themes = OfferedThemes.fromJson(jsonMapPref(prefsKey));
    _decoded[this] = (stored: stored, themes: themes);
    return themes;
  }

  /// Writes [themes] — only where they differ, so the extensions activating
  /// with what they offered last time rebuilds nothing.
  Future<void> setOfferedThemes(OfferedThemes themes) async {
    final json = themes.toJson();
    if (_stored == jsonEncode(json)) return;
    await setJsonMapPref(prefsKey, json);
  }

  /// The pref's text; something else under the key reads as nothing
  /// offered, as jsonMapPref reads it.
  String? get _stored {
    try {
      return prefs.getString(prefsKey);
    } catch (_) {
      return null;
    }
  }
}
