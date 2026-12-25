// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An `index.js` written by hand rather than built: it names what it uses in
// `import` declarations, and no build has put the SDK into it
// (docs/extensions/plain-scripts.md). The engine evaluates a script and has no
// module loader, so this is the build: it reads the declarations at the top
// of the file, and writes the script the engine runs — the author's code in a
// scope of its own, with a copy of the app's SDK beside it. The app does this
// for a folder linked in Developer settings, and what it writes is what that
// folder's export carries as its `index.js`.
//
// The copy is per bundle, as it is in any built one, so the SDK's module
// state — who its `host` calls as — belongs to that bundle alone, and nothing
// new is shared between extensions. Nothing here is a boundary: the result
// runs in the bundle's own evaluation window, with what any bundle has.

import 'dart:convert';

/// The name a plain script imports the SDK by, as a built one does.
const kSdkPackage = '@ham2k/extension-sdk';

/// Why a plain script cannot be run, in words for its author.
class PlainScriptException implements Exception {
  PlainScriptException(this.message);

  final String message;

  @override
  String toString() => 'PlainScriptException: $message';
}

/// Whether [source] is a plain script: its first statement is an `import`
/// declaration. A bundle's `index.js` never is — the engine would stop at it.
bool isPlainScript(String source) {
  final head = _Head(source)..skipTrivia();
  if (!head.word('import')) return false;
  head.skipTrivia();
  // `import(…)` and `import.meta` are expressions, not declarations.
  return !head.atEnd && !head.at('(') && !head.at('.');
}

/// The script the engine evaluates for the plain script [source], with
/// [sdkSource] — the app's own build of the SDK (`sdk.js`) — as its copy.
///
/// Every line of [source] stays on its own line number, so an error's stack
/// names the line the author wrote: the copy of the SDK goes after the
/// script, in a function the engine hoists.
///
/// Throws a [PlainScriptException] for an import of something the script is
/// not offered under [manifest], or a declaration in a form the loader does
/// not read.
String assemblePlainScript(String source, {required String sdkSource, required Map<String, dynamic> manifest}) {
  final body = _rewriteImports(source, manifest);
  final manifestLiteral = jsonEncode(jsonEncode(manifest));
  // The author's code sits in a block, so a name it declares that the loader
  // also hands it — `setTimeout`, say — shadows the loader's and is not a
  // redeclaration.
  return '(function(){"use strict";const __h2k=__h2kPlain();const{setTimeout,setInterval,clearTimeout,clearInterval}=__h2k.sdk;{'
      '$body\n'
      '}function __h2kPlain(){$sdkSource\n'
      'const sdk=__h2kSdk,shared=globalThis.__halo.sharedModules;'
      'function has(spec,m,names){for(const n of names)if(!(n in m))throw new SyntaxError(JSON.stringify(spec)+" has no export named "+JSON.stringify(n)+" in this app");return m}'
      'function lib(spec){const m=shared[spec];if(m==null)throw new Error("this app has no shared library "+JSON.stringify(spec));return m}'
      'return{sdk,manifest:JSON.parse($manifestLiteral),'
      'from(spec,names){return has(spec,spec===${jsonEncode(kSdkPackage)}?sdk:lib(spec),names)},'
      'def(spec){const m=lib(spec);return m.__esModule&&"default" in m?m.default:m}}}})();';
}

/// A bundle's lookup of a library the host carries, as a build writes it and
/// as the packer reads it (`findSharedModuleReferences`, extensions/tools).
final _sharedLookup = RegExp(r"""__(?:halo|polo)\s*\)?\s*\.\s*sharedModules\s*\[\s*["']([^"']+)["']\s*\]""");

/// [manifest] as the bundle assembled from a plain script ships it: declaring
/// each library the copy of the SDK in [sdkSource] takes from the host, at
/// the major the host holds ([hostSharedModules], a name to its version).
/// What the author declared stands. [manifest] itself when nothing is added.
///
/// The packer and the catalog refuse a bundle that uses a library it does not
/// declare, and the author of a plain script chose none of these: the SDK did,
/// and the app chose the SDK. The extension tools declare the same for the
/// SDK they bring (`withCarriedSdk`), so a folder ships alike from either.
///
/// Throws a [PlainScriptException] when the SDK takes a library the host does
/// not list.
Map<String, dynamic> plainScriptManifest(Map<String, dynamic> manifest, {required String sdkSource, required Map<String, String> hostSharedModules}) {
  final written = manifest['sharedDependencies'];
  // Anything but a list of ranges is the install check's to refuse.
  if (written != null && written is! Map) return manifest;
  final declared = written as Map?;
  final taken = {for (final match in _sharedLookup.allMatches(sdkSource)) match[1]!}.toList()..sort();
  final added = <String, String>{};
  for (final name in taken) {
    if (declared != null && declared.containsKey(name)) continue;
    final held = hostSharedModules[name] ?? (throw PlainScriptException('This app\'s SDK uses $name, which the app does not list among its shared libraries.'));
    added[name] = '^${held.split('.').first}.0.0';
  }
  if (added.isEmpty) return manifest;
  return {
    ...manifest,
    'sharedDependencies': {...?declared, ...added},
  };
}

const _offered =
    'A hand-written index.js may import "$kSdkPackage", its own "./manifest.json", '
    'and the shared libraries its manifest lists under sharedDependencies.';

/// [source] with each `import` declaration at its top replaced by the
/// statement that binds the same names, on the same lines.
String _rewriteImports(String source, Map<String, dynamic> manifest) {
  final declared = manifest['sharedDependencies'];
  final shared = declared is Map ? declared.keys.whereType<String>().toSet() : const <String>{};

  final head = _Head(source);
  final out = StringBuffer();
  var copied = 0;
  while (true) {
    head.skipTrivia();
    final start = head.i;
    if (!head.word('import')) break;
    head.skipTrivia();
    if (head.atEnd || head.at('(') || head.at('.')) {
      head.i = start;
      break;
    }
    final statement = _importStatement(head, shared);
    out
      ..write(source.substring(copied, start))
      ..write(statement)
      // The declaration's own line breaks, so what follows keeps its line.
      ..write('\n' * '\n'.allMatches(source.substring(start, head.i)).length);
    copied = head.i;
  }
  out.write(source.substring(copied));
  return out.toString();
}

/// Reads one declaration, from just after its `import`, and answers the
/// statement that replaces it.
String _importStatement(_Head head, Set<String> shared) {
  if (head.at('"') || head.at("'")) {
    throw PlainScriptException('An import that names nothing (import ${head.string() ?? '…'}) is not something the app runs. $_offered');
  }

  String? defaultName;
  String? namespace;
  // The name in the module, and the name it is bound to here.
  final named = <(String, String)>[];

  void clause() {
    if (head.take('*')) {
      head.skipTrivia();
      if (!head.word('as')) throw PlainScriptException('An import reads "* as name"; one here has no "as".');
      head.skipTrivia();
      namespace = head.identifier() ?? (throw PlainScriptException('An import\'s "* as" is not followed by a name.'));
    } else if (head.take('{')) {
      while (true) {
        head.skipTrivia();
        if (head.take('}')) break;
        final name = head.identifier() ?? (throw PlainScriptException('An import lists something between its braces that is not a name.'));
        head.skipTrivia();
        var alias = name;
        if (head.word('as')) {
          head.skipTrivia();
          alias = head.identifier() ?? (throw PlainScriptException('An import\'s "$name as" is not followed by a name.'));
          head.skipTrivia();
        }
        named.add((name, alias));
        if (head.take('}')) break;
        if (!head.take(',')) throw PlainScriptException('An import\'s braces are not closed after "$alias".');
      }
    } else {
      throw PlainScriptException('An import is not in a form the app reads: it expects names in braces, "* as name", or one name.');
    }
  }

  if (head.at('{') || head.at('*')) {
    clause();
  } else {
    defaultName =
        head.identifier() ?? (throw PlainScriptException('An import is not in a form the app reads: it expects names in braces, "* as name", or one name.'));
    head.skipTrivia();
    if (head.take(',')) {
      head.skipTrivia();
      clause();
    }
  }
  head.skipTrivia();
  if (!head.word('from')) throw PlainScriptException('An import has no "from".');
  head.skipTrivia();
  final spec = head.string() ?? (throw PlainScriptException('An import\'s "from" is not followed by a name in quotes.'));

  // `with { type: "json" }`, which a manifest import may carry. Either word
  // is an attribute clause only with a brace after it, and the older
  // `assert` only on the import's own line: an import that ends without a
  // semicolon may be followed by a statement that starts with a call to
  // something named `assert`.
  var end = head.i;
  head.skipTrivia();
  final sameLine = !head.s.substring(end, head.i).contains('\n');
  if (head.word('with') || (sameLine && head.word('assert'))) {
    head.skipTrivia();
    if (head.at('{')) {
      final close = head.s.indexOf('}', head.i);
      if (close < 0) throw PlainScriptException('The import of "$spec" has attributes the app cannot read.');
      head.i = close + 1;
      end = head.i;
      head.skipTrivia();
    }
  }
  if (head.take(';')) end = head.i;
  head.i = end;

  final literal = jsonEncode(spec);
  String bind(List<(String, String)> names) => '{${[for (final (name, alias) in names) name == alias ? name : '$name:$alias'].join(',')}}';
  String listed(List<(String, String)> names) => jsonEncode([for (final (name, _) in names) name]);

  if (spec == kSdkPackage) {
    if (defaultName != null || named.any((n) => n.$1 == 'default')) {
      throw PlainScriptException('"$kSdkPackage" has no default export: import what you use by name, in braces.');
    }
    return [
      if (namespace != null) 'const $namespace=__h2k.from($literal,[]);',
      if (named.isNotEmpty) 'const${bind(named)}=__h2k.from($literal,${listed(named)});',
    ].join();
  }
  if (RegExp(r'^(\.\.?/)*manifest\.json$').hasMatch(spec)) {
    if (defaultName == null || namespace != null || named.isNotEmpty) {
      throw PlainScriptException('The manifest is imported as one name: import manifest from "$spec".');
    }
    return 'const $defaultName=__h2k.manifest;';
  }
  if (shared.contains(spec)) {
    final defaults = [
      ?defaultName,
      for (final (name, alias) in named)
        if (name == 'default') alias,
    ];
    final others = [
      for (final n in named)
        if (n.$1 != 'default') n,
    ];
    return [
      for (final name in defaults) 'const $name=__h2k.def($literal);',
      if (namespace != null) 'const $namespace=__h2k.from($literal,[]);',
      if (others.isNotEmpty) 'const${bind(others)}=__h2k.from($literal,${listed(others)});',
    ].join();
  }
  if (spec.startsWith('.') || spec.startsWith('/')) {
    throw PlainScriptException(
      'index.js imports "$spec", another file of its own. A hand-written extension is one file; '
      'one in several is built with the extension tools. $_offered',
    );
  }
  throw PlainScriptException('index.js imports "$spec", which the app does not offer it. $_offered');
}

/// The top of a script, read a token at a time.
class _Head {
  _Head(this.s);

  final String s;
  int i = 0;

  bool get atEnd => i >= s.length;

  bool at(String text) => s.startsWith(text, i);

  bool take(String text) {
    if (!at(text)) return false;
    i += text.length;
    return true;
  }

  /// Past white space and comments.
  void skipTrivia() {
    while (!atEnd) {
      final c = s.codeUnitAt(i);
      if (c == 0x20 || c == 0x09 || c == 0x0A || c == 0x0D || c == 0x0B || c == 0x0C || c == 0xA0 || c == 0xFEFF) {
        i++;
      } else if (at('//')) {
        final end = s.indexOf('\n', i);
        i = end < 0 ? s.length : end;
      } else if (at('/*')) {
        final end = s.indexOf('*/', i + 2);
        i = end < 0 ? s.length : end + 2;
      } else {
        break;
      }
    }
  }

  /// [word] as a whole word, not as the start of a longer name.
  bool word(String word) {
    if (!at(word)) return false;
    final after = i + word.length;
    if (after < s.length && _isNamePart(s.codeUnitAt(after))) return false;
    i = after;
    return true;
  }

  /// A name in ASCII letters, digits, `_` and `\$`, or null.
  String? identifier() {
    if (atEnd || !_isNameStart(s.codeUnitAt(i))) return null;
    final start = i;
    while (!atEnd && _isNamePart(s.codeUnitAt(i))) {
      i++;
    }
    return s.substring(start, i);
  }

  /// A quoted string with no escapes in it, or null.
  String? string() {
    if (atEnd) return null;
    final quote = s[i];
    if (quote != '"' && quote != "'") return null;
    final close = s.indexOf(quote, i + 1);
    if (close < 0) return null;
    final text = s.substring(i + 1, close);
    if (text.contains('\\') || text.contains('\n')) return null;
    i = close + 1;
    return text;
  }

  static bool _isNameStart(int c) => (c >= 0x41 && c <= 0x5A) || (c >= 0x61 && c <= 0x7A) || c == 0x5F || c == 0x24;
  static bool _isNamePart(int c) => _isNameStart(c) || (c >= 0x30 && c <= 0x39);
}
