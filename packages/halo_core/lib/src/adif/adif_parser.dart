// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A tolerant ADIF tokenizer. ADIF is length-prefixed rather than delimited,
// which makes it trivial to parse when it is well-formed and unrecoverable
// when it is not — a single malformed tag would otherwise desynchronize every
// byte after it. Real logger output is not well-formed often enough that
// recovery is the point of this file, not a nicety: see the recovery rules on
// [parseAdifBytes].
//
// **A declared length counts BYTES, not characters.** That is the ADIF spec,
// and it is why this scans a byte list rather than a Dart string: a `String`
// index is a UTF-16 code unit, so `<NAME:5>José` would consume one unit too
// many, and the overrun would swallow the `<` of the following tag — merging
// two records into one and losing a contact outright, with nothing to show
// for it. Files arrive as bytes anyway; decoding up front was never the right
// shape.
//
// Byte-index scanning also avoids regular expressions. A regex applied
// repeatedly to the tail of a 400KB log re-scans that tail on every match, and
// an alternation over unbounded runs backtracks catastrophically on exactly
// the malformed input this parser exists to survive.

import 'dart:convert';
import 'dart:typed_data';

const int _lt = 0x3c; // <
const int _gt = 0x3e; // >
const int _colon = 0x3a;
const int _tab = 0x09;
const int _lf = 0x0a;
const int _cr = 0x0d;
const int _space = 0x20;

/// Which end marker closed a segment: `<EOH>` opens a file's header, `<EOR>`
/// closes one contact.
enum AdifSegmentType { header, record }

/// Why a field's declared length looks wrong. Carried rather than corrected:
/// the tokenizer stays literal about what the file said, and the layer above
/// turns this into something the operator can read.
enum AdifFieldAnomaly {
  /// The declared length ran past the end of the file — truncated mid-write.
  truncated,

  /// **Recovered.** Reading the length as bytes stopped short of the end of
  /// the value, and reading it as UTF-16 code units landed exactly where a
  /// value should end. The writer counted characters where ADIF specifies
  /// bytes — HamRS does this, and it is what any JavaScript logger gets by
  /// reaching for `String.length`. [AdifField.value] is the recovered value,
  /// so the data is right; this records that the file is non-conformant.
  characterCount,

  /// **Not recovered.** The value did not end at a separator or the next `<`,
  /// and re-reading the length as characters did not help either — so the
  /// reading has almost certainly run into the following tag and this field's
  /// value, plus possibly the rest of the record, is wrong.
  unterminated,
}

/// One `<NAME:LENGTH:TYPE>value` tag.
class AdifField {
  /// As written in the file — case is not normalized here, since a caller
  /// mapping onto its own model has to lowercase anyway and a caller
  /// round-tripping the file needs the original.
  final String name;

  /// The length the tag *declared*, in bytes, which is not necessarily
  /// [value]'s length: see [anomaly].
  final int length;

  /// The optional ADIF data-type indicator (`<NAME:6:D>`). Rarely present.
  final String? type;

  /// Decoded UTF-8. Malformed bytes become replacement characters rather than
  /// costing the whole file — a log with one bad byte is still a log.
  final String value;

  /// Whatever sat between this field's value and the next `<`. Almost always
  /// whitespace; a declared length that was too short leaves the value's real
  /// tail here instead.
  final String extraData;

  /// Null when the declared length landed cleanly.
  final AdifFieldAnomaly? anomaly;

  const AdifField({required this.name, required this.length, required this.value, this.type, this.extraData = '', this.anomaly});
}

/// Everything between one end marker and the next.
class AdifSegment {
  final AdifSegmentType type;

  /// Text before the segment's first tag. ADIF puts a free-text comment at the
  /// top of the file, ahead of the header's tags.
  final String preamble;
  final List<AdifField> fields;

  /// The marker text as written (`EOH`/`EOR`), or empty for a final segment
  /// that the file ended without closing.
  final String endMarker;

  /// Byte offsets of the segment in the input: from just past the previous
  /// end marker (or the start of the file) through its own end marker. The
  /// segments, plus whatever trails the last one, concatenate back to the
  /// input exactly — an import keeps a row as this slice
  /// (docs/design/imports.md §2).
  final int start;
  final int end;

  const AdifSegment({required this.type, required this.preamble, required this.fields, required this.endMarker, required this.start, required this.end});
}

/// Splits ADIF text into header and record segments.
///
/// Convenience wrapper over [parseAdifBytes] for tests and small inputs. A
/// caller holding a file should pass its bytes instead: this re-encodes, and
/// a string that was itself decoded leniently has already lost the byte
/// lengths the format is built on.
Iterable<AdifSegment> parseAdifSegments(String text) => parseAdifBytes(utf8.encode(text));

/// Splits ADIF bytes into header and record segments.
///
/// A `sync*` generator so a caller can process a large log a record at a time.
///
/// Recovery rules, each earned from a real file that crashed a stricter
/// parser:
///
/// - **A tag missing its closing `>`** (`<QSO_DATE_OFF:8` then a newline) is
///   still read as a tag, skipping one separator byte so the value does not
///   start with the newline that stood in for the bracket.
/// - **`<PROGRAMID>` and `<PROGRAMVERSION>` without a length** — some loggers
///   write these two as bare tags. The value runs to the end of the line or to
///   the next `<`, whichever comes first. Deliberately not generalized to
///   every name: a length-less tag is ambiguous, and guessing wrong on a QSO
///   field silently corrupts data rather than losing a header.
/// - **A `<` that begins neither** is a literal character, kept in the
///   surrounding text.
/// - **Fields left open at end of file** are yielded as a final record, so a
///   log truncated mid-write still imports everything before the cut.
///
/// A length that does not land cleanly is recorded on the field as an
/// [AdifFieldAnomaly] rather than silently accepted — recovery and corruption
/// are indistinguishable from the outside unless the parser says which it did.
///
/// Every piece of text is a byte range until its field is built, and built
/// once: a whole-log export holds over a million fields, and a copy or a
/// decode per piece is most of a debug web build's parse time.
Iterable<AdifSegment> parseAdifBytes(List<int> input) sync* {
  final bytes = input is Uint8List ? input : Uint8List.fromList(input);
  final texts = _Texts(bytes);
  final len = bytes.length;
  var index = 0;
  var segmentStart = 0;

  var fields = <AdifField>[];
  // The segment's preamble runs from its start to its first tag; -1 until
  // that tag is read.
  var preambleEnd = -1;
  // The last field read, built only once the next tag shows where its
  // trailing text ends.
  _Tag? pending;

  /// The tag opening at [open] ends the text before it: [pending]'s trailing
  /// text, or the preamble when the segment has no field yet.
  void endTextAt(int open) {
    final last = pending;
    if (last != null) {
      fields.add(last.toField(texts, trailingEnd: open));
      pending = null;
    } else if (preambleEnd < 0) {
      preambleEnd = open;
    }
  }

  while (index < len) {
    var open = index;
    while (open < len && bytes[open] != _lt) {
      open++;
    }
    if (open >= len) break;

    final tag = _scanTag(texts, open);
    if (tag == null) {
      // A literal `<`, kept in the surrounding text.
      index = open + 1;
      continue;
    }
    endTextAt(open);

    final marker = tag.marker;
    if (marker != null) {
      yield AdifSegment(
        type: marker.toUpperCase() == 'EOH' ? AdifSegmentType.header : AdifSegmentType.record,
        preamble: texts.text(segmentStart, preambleEnd),
        fields: fields,
        endMarker: marker,
        start: segmentStart,
        end: tag.end,
      );
      segmentStart = tag.end;
      preambleEnd = -1;
      fields = <AdifField>[];
      index = tag.end;
      continue;
    }

    pending = tag;
    index = tag.end;
  }

  endTextAt(len);
  if (fields.isNotEmpty) {
    yield AdifSegment(
      type: AdifSegmentType.record,
      preamble: texts.text(segmentStart, preambleEnd),
      fields: fields,
      endMarker: '',
      start: segmentStart,
      end: len,
    );
  }
}

/// The text of byte ranges in one file. Almost every piece of an ADIF file is
/// ASCII, and the short ones repeat on every record — field names, bands,
/// modes, flags — so a short ASCII piece comes from a small cache and nothing
/// goes through a UTF-8 decoder unless it has to. Malformed bytes become
/// replacement characters rather than costing the whole file — a log with one
/// bad byte is still a log.
class _Texts {
  _Texts(this.bytes);

  final Uint8List bytes;

  /// Direct-mapped by a hash of the bytes; a collision replaces the entry.
  final _cache = List<String?>.filled(_cacheSize, null);

  static const _cacheSize = 4096;
  static const _cachedLength = 16;

  /// The text in `[from, to)`.
  String text(int from, int to) {
    if (to <= from) return '';
    var hash = 0;
    for (var i = from; i < to; i++) {
      final b = bytes[i];
      if (b >= 0x80) return utf8.decode(Uint8List.sublistView(bytes, from, to), allowMalformed: true);
      hash = (hash * 31 + b) & 0x3fffffff;
    }
    if (to - from > _cachedLength) return String.fromCharCodes(bytes, from, to);
    final slot = hash & (_cacheSize - 1);
    final cached = _cache[slot];
    if (cached != null && _matches(cached, from, to)) return cached;
    return _cache[slot] = String.fromCharCodes(bytes, from, to);
  }

  bool _matches(String cached, int from, int to) {
    if (cached.length != to - from) return false;
    for (var i = 0; i < cached.length; i++) {
      if (cached.codeUnitAt(i) != bytes[from + i]) return false;
    }
    return true;
  }
}

/// What [_scanTag] found at a `<`: an end marker, a field, or neither.
class _Tag {
  final String? marker;

  /// A field's name, declared length, type and value. A lengthless tag's
  /// value is already decoded, since its length is the decoded value's.
  final String name;
  final int declared;
  final String? type;
  final int valueStart;
  final int valueEnd;
  final String? value;
  final AdifFieldAnomaly? anomaly;

  /// Index just past everything this tag consumed, value included.
  final int end;

  const _Tag.marker(String this.marker, {required this.end}) : name = '', declared = 0, type = null, valueStart = 0, valueEnd = 0, value = null, anomaly = null;

  const _Tag.field({
    required this.name,
    required this.declared,
    this.type,
    required this.valueStart,
    required this.valueEnd,
    this.value,
    this.anomaly,
    required this.end,
  }) : marker = null;

  AdifField toField(_Texts texts, {required int trailingEnd}) => AdifField(
    name: name,
    length: declared,
    type: type,
    value: value ?? texts.text(valueStart, valueEnd),
    anomaly: anomaly,
    extraData: texts.text(end, trailingEnd),
  );
}

const _lengthlessTags = {'PROGRAMID', 'PROGRAMVERSION'};

bool _isTagNameByte(int c) =>
    (c >= 0x41 && c <= 0x5a) || // A-Z
    (c >= 0x61 && c <= 0x7a) || // a-z
    (c >= 0x30 && c <= 0x39) || // 0-9
    c == 0x5f; // _

bool _isDigit(int c) => c >= 0x30 && c <= 0x39;

bool _isSeparator(int c) => c == _space || c == _tab || c == _cr || c == _lf;

/// The longest length read digit by digit. A longer run may not fit an int
/// (on the web, past 2^53), so it takes the parse that can say so.
const _maxInlineDigits = 15;

/// Reads one tag starting at [open], which must be a `<`. Returns null when
/// what follows is not a tag at all, leaving the caller to treat the `<` as a
/// literal.
_Tag? _scanTag(_Texts texts, int open) {
  final bytes = texts.bytes;
  final len = bytes.length;
  var i = open + 1;

  final nameStart = i;
  while (i < len && _isTagNameByte(bytes[i])) {
    i++;
  }
  if (i == nameStart) return null;
  final name = texts.text(nameStart, i);

  if (i < len && bytes[i] == _gt) {
    final upper = name.toUpperCase();
    if (upper == 'EOH' || upper == 'EOR') {
      return _Tag.marker(name, end: i + 1);
    }
    if (_lengthlessTags.contains(upper)) {
      return _scanLengthlessValue(texts, name, i + 1);
    }
    return null;
  }

  if (i >= len || bytes[i] != _colon) return null;
  i++;

  final lengthStart = i;
  var digits = 0;
  while (i < len && _isDigit(bytes[i])) {
    digits = digits * 10 + bytes[i] - 0x30;
    i++;
  }
  if (i == lengthStart) return null;
  // `tryParse`, not `parse`: a corrupt byte run in a length field is exactly
  // the malformed input this file exists to survive, and a digit string past
  // 2^63 throws. Anything that long is nonsense anyway — no ADIF value is
  // gigabytes — so it reads as "runs past the end", which the truncation path
  // already handles.
  final declared = i - lengthStart <= _maxInlineDigits ? digits : int.tryParse(String.fromCharCodes(bytes, lengthStart, i)) ?? len;

  String? type;
  if (i < len && bytes[i] == _colon) {
    final typeStart = i + 1;
    var j = typeStart;
    while (j < len && _isTagNameByte(bytes[j])) {
      j++;
    }
    if (j > typeStart) {
      type = texts.text(typeStart, j);
      i = j;
    }
  }

  var valueStart = i;
  if (i < len && bytes[i] == _gt) {
    valueStart = i + 1;
  } else {
    // No closing bracket. Whatever byte stood where the `>` should have been
    // is the file's separator, not the first byte of the value — consume one,
    // and the CRLF pair as one.
    if (valueStart < len && _isSeparator(bytes[valueStart])) {
      final c = bytes[valueStart];
      valueStart++;
      if (c == _cr && valueStart < len && bytes[valueStart] == _lf) valueStart++;
    }
  }

  // A declared length running past EOF truncates rather than throwing: the
  // file was cut mid-write, and the bytes that did arrive are still a QSO.
  final wanted = valueStart + declared;
  var valueEnd = wanted < len ? wanted : len;

  AdifFieldAnomaly? anomaly;
  if (wanted > len) {
    anomaly = AdifFieldAnomaly.truncated;
  } else if (!_endsAtBoundary(bytes, valueEnd)) {
    // A value ends on whitespace or on the next tag, so stopping mid-text
    // means the byte count under-read. The overwhelming cause is a writer that
    // counted characters — try that reading, and take it only if IT lands
    // where a value may end. A speculative re-cut that also fails would
    // replace one wrong value with another and hide the damage.
    final asChars = _advanceCodeUnits(bytes, valueStart, declared);
    if (asChars < 0) {
      // The file ran out before the declared count of units. It is truncated
      // under BOTH readings — calling that a recovery would hand back a short
      // value dressed up as a correct one.
      anomaly = AdifFieldAnomaly.truncated;
    } else if (asChars != valueEnd && _endsAtBoundary(bytes, asChars)) {
      valueEnd = asChars;
      anomaly = AdifFieldAnomaly.characterCount;
    } else {
      // Neither reading found the end of the value, so the length is simply
      // wrong. Give the value back whatever it swallowed up to the last `<`:
      // an over-declared length that eats a `<EOR>` merges two contacts into
      // one segment, where the second's fields overwrite the first's and a
      // contact disappears from the log entirely.
      //
      // This is the one place the declared length does NOT win. A value may
      // legitimately contain `<` — but only when the length was right, and by
      // here it demonstrably was not.
      final lastOpen = _lastTagOpenIn(bytes, valueStart, valueEnd);
      if (lastOpen >= valueStart) valueEnd = lastOpen;
      anomaly = AdifFieldAnomaly.unterminated;
    }
  }

  return _Tag.field(name: name, declared: declared, type: type, valueStart: valueStart, valueEnd: valueEnd, anomaly: anomaly, end: valueEnd);
}

/// Whether a value ending at [from] ends where an ADIF value may end: on
/// whitespace, on the next tag, or at end of file.
///
/// Deliberately looks at ONE byte rather than scanning ahead to the next `<`.
/// Whitespace after a value does not have to run all the way to the next tag —
/// LoTW writes a human-readable annotation there (`US,NY,ORANGE // New York`),
/// which is exactly what `extraData` exists to hold. Scanning ahead would read
/// every one of those as damage and flag a clean file end to end.
bool _endsAtBoundary(Uint8List bytes, int from) => from >= bytes.length || _isSeparator(bytes[from]) || bytes[from] == _lt;

/// The last `<` in `[from, to)`, or -1. Used to hand back a tag opener that an
/// over-declared length swallowed, rather than losing the tag it began.
int _lastTagOpenIn(Uint8List bytes, int from, int to) {
  for (var i = to - 1; i >= from; i--) {
    if (bytes[i] == _lt) return i;
  }
  return -1;
}

/// The byte offset [count] UTF-16 code units past [start], or **-1** if the
/// data ran out first.
///
/// The sentinel matters: clamping to the end instead would make the caller's
/// "does it land where a value may end?" test pass trivially at EOF, so a
/// file cut mid-write would be reported as a clean recovery.
///
/// Code *units*, not code points, because the writers that get this wrong are
/// reaching for a string length — JavaScript's `String.length`, or any
/// UTF-16-backed runtime — and that counts an astral character as two. For
/// everything in the BMP the two are identical, so this only differs on emoji.
int _advanceCodeUnits(Uint8List bytes, int start, int count) {
  var i = start;
  var units = 0;
  while (i < bytes.length && units < count) {
    final b = bytes[i];
    if (b >= 0xf0) {
      i += 4;
      units += 2; // a surrogate pair in UTF-16
    } else if (b >= 0xe0) {
      i += 3;
      units += 1;
    } else if (b >= 0xc0) {
      i += 2;
      units += 1;
    } else {
      // ASCII, or a stray continuation byte we count as its own character
      // rather than desynchronizing on it.
      i += 1;
      units += 1;
    }
  }
  if (units < count || i > bytes.length) return -1;
  return i;
}

/// The value of a bare `<PROGRAMID>`-style tag: to end of line, or to the next
/// tag if one opens first.
_Tag _scanLengthlessValue(_Texts texts, String name, int valueStart) {
  final bytes = texts.bytes;
  final len = bytes.length;
  var end = valueStart;
  while (end < len && bytes[end] != _lf && bytes[end] != _lt) {
    end++;
  }

  var stop = end;
  if (stop > valueStart && bytes[stop - 1] == _cr) stop--;

  final value = texts.text(valueStart, stop);
  return _Tag.field(name: name, declared: value.length, valueStart: valueStart, valueEnd: stop, value: value, end: end);
}
