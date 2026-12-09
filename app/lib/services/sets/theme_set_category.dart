// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The themes as a SetCategory: the built-in theme, the samples that ship
// beside it, and the operator's own (docs/design/themes.md §8). A theme is
// changed by exporting it, editing the file and importing it again, so its
// file is the whole of it: YAML, written to be read by hand.

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:yaml/yaml.dart';

import '../../views/dock_layouts/yaml_reader.dart';
import '../../views/dock_layouts/yaml_writer.dart' as yaml_writer;
import '../key_bindings_file.dart' show keyBindingsFileMarker;
import '../settings_service.dart';
import '../theme_service.dart';
import 'set_category.dart';

/// What to do with an imported theme whose key one of the operator's has.
enum ThemeImportChoice { replace, keepBoth }

/// Asks which, of the theme called [name]; null calls the import off.
typedef ThemeImportAsk = Future<ThemeImportChoice?> Function(String name);

class ThemeSetCategory extends SetCategory with SetTreeInSettingsGroup {
  ThemeSetCategory(this.themes, {this.askReplace});

  final ThemeService themes;

  /// Without one, an import keeps both.
  final ThemeImportAsk? askReplace;

  static const fileExtension = 'h2kthm';

  /// A theme's fields in the order its file has them.
  static const _fieldOrder = [themeDocumentMarker, 'key', 'name', 'extends', 'modes', 'colors', 'light', 'dark'];

  @override
  SettingsService get settings => themes.settings;

  @override
  String get settingsGroup => SettingsService.generalGroup;

  @override
  String get treeKey => 'themeTree';

  @override
  String get title => t.themes.title;

  @override
  String get manageLabel => t.themes.manage;

  @override
  List<SetSummary> get sets => [for (final theme in themes.all) (id: theme.key, name: theme.name)];

  @override
  String get activeId => themes.selected;

  @override
  bool canRename(String id) => themes.isOwn(id);

  @override
  bool canDelete(String id) => themes.isOwn(id);

  @override
  List<String> problemsOf(String id) => themes.problemsOf(id);

  /// A copy is the operator's own whatever it is a copy of: the whole
  /// document of a sample or of one of theirs, and of the built-in theme,
  /// which has no document, a theme that changes nothing yet.
  @override
  Future<String?> duplicate(String id, String name) async {
    final stored = themes.storedDocuments;
    final index = stored.indexWhere((document) => document['key'] == id);
    final source = index >= 0 ? stored[index] : ThemeService.sampleDocument(id) ?? (id == ThemeService.builtInKey ? _blank : null);
    if (source == null) return null;
    final copyName = uniqueName(name);
    final copy = {...source, 'key': themes.uniqueKey(_keyFor(copyName)), 'name': copyName};
    await themes.setStored([...stored]..insert(index >= 0 ? index + 1 : stored.length, copy));
    final folder = tree.folderOf(id);
    if (folder != null && !isOffered(folder)) await setTree(tree.moveSet(copy['key'] as String, folder));
    return copy['key'] as String;
  }

  static const Map<String, dynamic> _blank = {themeDocumentMarker: themeDocumentVersion};

  /// A key made from [name], as a theme file would spell one.
  static String _keyFor(String name) {
    final key = name.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '-').replaceAll(RegExp(r'^-+|-+$'), '');
    // Short of what a key may be, with room for a number after it.
    return key.isEmpty ? 'theme' : key.substring(0, key.length.clamp(0, 48));
  }

  /// The name only: the key is what other themes extend this one by.
  @override
  Future<void> rename(String id, String name) async {
    if (!canRename(id)) return;
    await themes.setStored([
      for (final document in themes.storedDocuments) document['key'] == id ? {...document, 'name': uniqueName(name, except: id)} : document,
    ]);
  }

  /// The theme beside it takes over where it was in use, as with the other
  /// sets.
  @override
  Future<void> delete(String id) async {
    if (!canDelete(id)) return;
    final all = [for (final set in sets) set.id];
    final index = all.indexOf(id);
    if (index < 0) return;
    final left = [...all]..removeAt(index);
    await themes.setStored([
      for (final document in themes.storedDocuments)
        if (document['key'] != id) document,
    ], selected: themes.selected == id ? left[index.clamp(0, left.length - 1)] : null);
    await setTree(tree.forgetSet(id));
  }

  @override
  String deleteConfirmation(String name) => t.sets.deleteConfirm(name: name);

  @override
  SetFileType get fileType => (
    label: t.themes.fileLabel,
    // Plain `.yaml` and `.json` too: the format is meant to be written by hand.
    extensions: const [fileExtension, 'yaml', 'yml', 'json'],
    mimeTypes: const ['application/yaml', 'text/yaml', 'application/json'],
  );

  /// The built-in theme has no document to write, so its file is a theme
  /// that extends it and changes nothing: somewhere to start one from.
  @override
  Future<SetFileOut> export(String id) async {
    final name = nameOf(id);
    final stored = themes.storedDocuments.where((document) => document['key'] == id).firstOrNull ?? ThemeService.sampleDocument(id);
    final document =
        stored ??
        {
          themeDocumentMarker: themeDocumentVersion,
          'key': _keyFor(t.themes.starterName),
          'name': t.themes.starterName,
          'extends': ThemeService.builtInKey,
          'colors': <String, dynamic>{},
        };
    final ordered = {
      for (final field in _fieldOrder)
        if (document.containsKey(field)) field: document[field],
      for (final entry in document.entries)
        if (!_fieldOrder.contains(entry.key)) entry.key: entry.value,
    };
    return (
      filename: '${setFileStem(t.themes.fileStem, stored == null ? t.themes.starterName : name)}.$fileExtension',
      content: '# Ham2K Logger theme\n${yaml_writer.toYaml(ordered)}',
      mimeType: 'application/yaml',
    );
  }

  @override
  Future<String?> import(Uint8List bytes, String filename) async {
    final (:raw, :document) = parse(utf8.decode(bytes, allowMalformed: true));
    var choice = ThemeImportChoice.keepBoth;
    if (themes.isOwn(document.key) && askReplace != null) {
      final asked = await askReplace!(nameOf(document.key));
      if (asked == null) return null;
      choice = asked;
    }
    // Read after the question: the themes can change under an open dialog,
    // and a list read before it would be written back over them.
    final stored = themes.storedDocuments;
    final index = stored.indexWhere((own) => own['key'] == document.key);
    if (choice == ThemeImportChoice.replace && index >= 0) {
      await themes.setStored([...stored]..[index] = {...raw, 'name': uniqueName(document.name, except: document.key)});
      return document.key;
    }
    final key = themes.uniqueKey(document.key);
    await themes.setStored([
      ...stored,
      {...raw, 'key': key, 'name': uniqueName(document.name)},
    ]);
    return key;
  }

  /// The theme in a file's [text]: as it decodes, to keep, and as it reads.
  /// Throws [SetFileException] for what is not a theme this version reads; a
  /// theme with something wrong inside it is read, and says what.
  static ({Map<String, dynamic> raw, ThemeDocument document}) parse(String text) {
    final Object? decoded;
    try {
      decoded = loadPlainYaml(text);
    } on YamlTooLargeException catch (e) {
      throw SetFileException(SetFileProblem.malformed, e.detail);
    } on YamlException catch (e) {
      throw SetFileException(SetFileProblem.unreadable, e.message);
    } on StackOverflowError {
      throw const SetFileException(SetFileProblem.malformed, 'nested too deeply to read');
    }
    if (decoded is Map && decoded[themeDocumentMarker] == null && (decoded[setFileMarker] is int || decoded[keyBindingsFileMarker] is int)) {
      throw const SetFileException(SetFileProblem.wrongKind, 'a set of another kind');
    }
    final ThemeDocument document;
    try {
      document = ThemeDocument.read(decoded);
    } on ThemeDocumentException catch (e) {
      throw SetFileException(switch (e.problem) {
        ThemeDocumentProblem.notATheme => SetFileProblem.unreadable,
        ThemeDocumentProblem.newerVersion => SetFileProblem.newerVersion,
        ThemeDocumentProblem.malformed => SetFileProblem.malformed,
      }, e.detail);
    }
    return (raw: (_stored(decoded) as Map).cast<String, dynamic>(), document: document);
  }

  /// [value] as settings can hold it: a map's keys as text, since YAML takes
  /// a number or a list for one and JSON does not.
  static Object? _stored(Object? value) => switch (value) {
    Map() => {for (final entry in value.entries) '${entry.key}': _stored(entry.value)},
    List() => [for (final entry in value) _stored(entry)],
    String() || num() || bool() || null => value,
    _ => '$value',
  };
}
