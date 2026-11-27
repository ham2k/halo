// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// SHA-256 through the browser's `crypto.subtle` (see sha256_hex.dart).
// `crypto.subtle` exists only in a secure context — https, or localhost —
// so a page served any other way falls back to Dart's.

import 'dart:js_interop';
import 'dart:typed_data';

import 'sha256_hex_dart.dart' as dart;

/// How many digests run at once: each is its own promise, and a whole-log
/// file's tens of thousands of them in one `Future.wait` reports no progress
/// until the last. A prime, so the counts reported batch by batch do not
/// read as round numbers.
const _batch = 887;

@JS('crypto')
external _Crypto? get _crypto;

extension type _Crypto(JSObject _) implements JSObject {
  external _Subtle? get subtle;
}

extension type _Subtle(JSObject _) implements JSObject {
  external JSPromise<JSArrayBuffer> digest(JSString algorithm, JSUint8Array data);
}

_Subtle? get _subtle => _crypto?.subtle;

final _hexByte = [for (var i = 0; i < 256; i++) i.toRadixString(16).padLeft(2, '0')];

Future<String> _digest(_Subtle subtle, Uint8List bytes) async {
  final buffer = await subtle.digest('SHA-256'.toJS, bytes.toJS).toDart;
  return [for (final byte in buffer.toDart.asUint8List()) _hexByte[byte]].join();
}

/// The SHA-256 of [bytes], hex.
Future<String> sha256Hex(Uint8List bytes) async {
  final subtle = _subtle;
  if (subtle == null) return dart.sha256Hex(bytes);
  return _digest(subtle, bytes);
}

/// The SHA-256 of each of [parts], hex, in order, reporting [onProgress] in
/// parts hashed.
Future<List<String>> sha256HexEach(List<Uint8List> parts, {void Function(int done, int total)? onProgress}) async {
  final subtle = _subtle;
  if (subtle == null) return dart.sha256HexEach(parts, onProgress: onProgress);
  final hashes = <String>[];
  for (var start = 0; start < parts.length; start += _batch) {
    final end = start + _batch < parts.length ? start + _batch : parts.length;
    hashes.addAll(await Future.wait([for (var i = start; i < end; i++) _digest(subtle, parts[i])]));
    onProgress?.call(hashes.length, parts.length);
  }
  if (parts.isEmpty) onProgress?.call(0, 0);
  return hashes;
}
