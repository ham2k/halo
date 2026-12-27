// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Reads a YAML file someone handed the app — a layout, a set of keyboard
// shortcuts — without letting a hostile one stall it: the reading half of
// yaml_writer.dart.

// The package keeps its parser to itself, and its loader cannot be asked what
// a document's keys are before it hashes them.
// ignore: implementation_imports
import 'package:yaml/src/event.dart';
// ignore: implementation_imports
import 'package:yaml/src/parser.dart';
import 'package:yaml/yaml.dart';

/// A document refused for its size or its nesting, before or while it was
/// read.
class YamlTooLargeException implements Exception {
  /// What was too large, in English: for the console, never the screen.
  final String detail;

  const YamlTooLargeException(this.detail);

  @override
  String toString() => 'too large: $detail';
}

/// How many values a document may hold once its aliases are expanded — far
/// past any file the app writes, far short of what stalls the app.
const maxLayoutValues = 100000;

/// How deep a document's brackets may nest — far past any file the app
/// writes.
const maxLayoutDepth = 200;

/// [text] as plain maps, lists and scalars. Throws [YamlException] for text
/// that is not YAML or has anything but a scalar as a key, and
/// [YamlTooLargeException] for a document over the caps above.
///
/// Block nesting is not counted: one line of `- - - …` a hundred thousand deep
/// runs the parser out of stack, and the [StackOverflowError] is the caller's
/// to catch around everything it does with the document, which recurses as
/// deep.
Object? loadPlainYaml(String text) {
  if (_nestsTooDeep(text)) throw const YamlTooLargeException('nested more than $maxLayoutDepth deep');
  _refuseNestedKeys(text);
  return _plainJson(loadYaml(text), _NodeBudget());
}

/// Throws [YamlException] for a key that is a list, a mapping or an alias. The
/// loader hashes each key as it reads it, an alias as deep as it expands, all
/// before there is a document for [_NodeBudget] to count: a key of ten levels
/// of ten aliases each holds the app for hours.
void _refuseNestedKeys(String text) {
  final parser = Parser(text);
  // For each collection still open, whether its next node is a key: null in a
  // list, which has none.
  final open = <bool?>[];
  while (!parser.isDone) {
    final event = parser.parse();
    switch (event.type) {
      case EventType.sequenceEnd || EventType.mappingEnd:
        open.removeLast();
      case EventType.scalar || EventType.alias || EventType.sequenceStart || EventType.mappingStart:
        if (open.lastOrNull case final isKey?) {
          if (isKey && event.type != EventType.scalar) throw YamlException('A key cannot be a list, a mapping or an alias.', event.span);
          open.last = !isKey;
        }
        if (event.type == EventType.sequenceStart) open.add(null);
        if (event.type == EventType.mappingStart) open.add(true);
      case _:
        break;
    }
  }
}

class _NodeBudget {
  var _left = maxLayoutValues;

  void spend() {
    if (--_left < 0) throw const YamlTooLargeException('more than $maxLayoutValues values');
  }
}

/// Whether [text]'s `[` and `{` nest deeper than [maxLayoutDepth], checked before
/// the parser sees it: its time grows with the square of the depth, and a
/// line of a hundred thousand brackets holds the app for seconds. Counted
/// with no regard for quoting, so an upper bound — the writer nests by
/// indentation, and a name's brackets are never two hundred left open.
bool _nestsTooDeep(String text) {
  var depth = 0;
  for (final unit in text.codeUnits) {
    if (unit == 0x5B || unit == 0x7B) {
      if (++depth > maxLayoutDepth) return true;
    } else if ((unit == 0x5D || unit == 0x7D) && depth > 0) {
      depth--;
    }
  }
  return false;
}

/// `package:yaml`'s nodes as plain maps and lists, so nothing downstream
/// meets a `YamlMap` that refuses to be written to.
///
/// Counted against [budget]: an alias is one node the parser hands back
/// wherever it is named, and copying it out copies it every time. Ten
/// levels of ten aliases each is a line of text per level and ten billion
/// values to copy.
Object? _plainJson(Object? node, _NodeBudget budget) {
  budget.spend();
  return switch (node) {
    final Map<dynamic, dynamic> map => {for (final e in map.entries) '${e.key}': _plainJson(e.value, budget)},
    final List<dynamic> list => [for (final item in list) _plainJson(item, budget)],
    _ => node,
  };
}
