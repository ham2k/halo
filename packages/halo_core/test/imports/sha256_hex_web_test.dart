// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The browser hashes files through `crypto.subtle` (sha256_hex_web.dart),
// and an import finds an earlier one of the same file by that hash on every
// device: a browser digest that differs from Dart's never finds one made
// elsewhere.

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

  test('a view into a larger buffer hashes its own bytes, not the whole buffer', () async {
    // Handed to JavaScript without its offset, a view hashes from the start
    // of the buffer.
    final view = Uint8List.sublistView(file, 6, 34);
    expect(await sha256Hex(view), sha256.convert(view).toString());
  });
}
