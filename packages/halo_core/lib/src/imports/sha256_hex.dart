// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Hashing an imported file, which finds an earlier import of the same
// bytes. In a browser, Dart's own SHA-256
// takes minutes over a whole-log export in a debug build and seconds in a
// release one; the browser's `crypto.subtle` does it in native code. Both
// give the same hex digest.

export 'sha256_hex_dart.dart' if (dart.library.js_interop) 'sha256_hex_web.dart';
