// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The browser hashes rows through `crypto.subtle` (sha256_hex_web.dart), and
// a record is named by that hash on every device: a browser digest that
// differs from Dart's, by one byte of a row, names the same row twice.

@TestOn('browser')
library;

import 'dart:convert';
import 'dart:js_interop';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:halo_core/src/imports/sha256_hex.dart';
import 'package:test/test.dart';

@JS('crypto.subtle')
external JSObject? get _subtle;

void main() {
  final file = Uint8List.fromList([...utf8.encode('<eoh>\n<call:4>W1AW <name:4>Jos'), 0xe9, ...utf8.encode(' <eor>\n<call:4>K1AB <eor>\n')]);

  test('runs on crypto.subtle here, not the Dart fallback', () {
    expect(_subtle, isNotNull, reason: 'the test page is not a secure context, so the fallback is all this file would test');
  });

  test('a file hashes as Dart hashes it', () async {
    expect(await sha256Hex(file), sha256.convert(file).toString());
    expect(await sha256Hex(Uint8List(0)), sha256.convert(const []).toString());
  });

  test('a row sliced out of the file hashes its own bytes, not the whole buffer', () async {
    // Rows are views into the file. Handed to JavaScript without its offset,
    // a view hashes from the start of the buffer.
    final rows = [Uint8List.sublistView(file, 6, 34), Uint8List.sublistView(file, 34)];
    final reported = <(int, int)>[];
    final hashes = await sha256HexEach(rows, onProgress: (done, total) => reported.add((done, total)));
    expect(hashes, [for (final row in rows) sha256.convert(row).toString()]);
    expect(reported.last, (2, 2));
  });
}
