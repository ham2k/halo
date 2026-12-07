// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What the source-reading guards share: Dart source with everything that is
// not code blanked out.

/// [source] with comments and string literals blanked out, so a name inside
/// either can't read as code. Keeps every offset and every newline, so line
/// numbers in a report still point at the real line.
///
/// Code inside a string's `${…}` is blanked with the string. A guard reading
/// the result does not see it.
///
/// A raw string and a triple-quoted one are lexed as Dart lexes them. Read
/// with the single-quoted rules instead, an `r'\'` never closes and a `'''`
/// closes at once, and either leaves the scanner taking the code that follows
/// for string: a guard then passes over part of a file without saying so.
String blankNonCode(String source) {
  final out = source.split('');
  final length = out.length;

  void blank(int from, int to) {
    for (var j = from; j < to && j < length; j++) {
      if (out[j] != '\n') out[j] = ' ';
    }
  }

  bool startsString(int i) {
    if (i >= length) return false;
    final c = source[i];
    if (c == "'" || c == '"') return true;
    return c == 'r' && i + 1 < length && (source[i + 1] == "'" || source[i + 1] == '"');
  }

  /// The offset just past the comment that starts at [i].
  int skipComment(int i) {
    if (source.startsWith('//', i)) {
      final end = source.indexOf('\n', i);
      return end == -1 ? length : end;
    }
    // Block comments nest.
    var depth = 0;
    while (i < length) {
      if (source.startsWith('/*', i)) {
        depth++;
        i += 2;
      } else if (source.startsWith('*/', i)) {
        depth--;
        i += 2;
        if (depth == 0) break;
      } else {
        i++;
      }
    }
    return i;
  }

  /// The offset just past the string literal that starts at [i].
  int skipString(int i) {
    final raw = source[i] == 'r';
    if (raw) i++;
    final quote = source[i];
    final delimiter = source.startsWith(quote * 3, i) ? quote * 3 : quote;
    i += delimiter.length;
    while (i < length) {
      if (source.startsWith(delimiter, i)) return i + delimiter.length;
      if (!raw && source[i] == r'\') {
        i += 2;
      } else if (!raw && source.startsWith(r'${', i)) {
        // An interpolation holds code, and that code can hold strings whose
        // quotes are not this string's end.
        var depth = 0;
        i++;
        while (i < length) {
          if (startsString(i)) {
            i = skipString(i);
          } else if (source.startsWith('//', i) || source.startsWith('/*', i)) {
            i = skipComment(i);
          } else {
            if (source[i] == '{') depth++;
            if (source[i] == '}') depth--;
            i++;
            if (depth == 0) break;
          }
        }
      } else {
        i++;
      }
    }
    return i;
  }

  var i = 0;
  while (i < length) {
    if (source.startsWith('//', i) || source.startsWith('/*', i)) {
      final end = skipComment(i);
      blank(i, end);
      i = end;
    } else if (startsString(i)) {
      final end = skipString(i);
      blank(i, end);
      i = end;
    } else {
      i++;
    }
  }
  return out.join();
}
