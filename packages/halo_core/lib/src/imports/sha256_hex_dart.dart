// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// SHA-256 in Dart, for every platform but the browser (see sha256_hex.dart).

import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

import '../frame_yield.dart';

/// The SHA-256 of [bytes], hex. Pauses for the UI's frames over a large file.
Future<String> sha256Hex(Uint8List bytes) async {
  late final Digest digest;
  final sink = sha256.startChunkedConversion(ChunkedConversionSink<Digest>.withCallback((digests) => digest = digests.single));
  final pace = FrameYield();
  const chunk = 1 << 20;
  for (var start = 0; start < bytes.length; start += chunk) {
    sink.add(Uint8List.sublistView(bytes, start, math.min(start + chunk, bytes.length)));
    if (pace.due) await pace.pause();
  }
  sink.close();
  return digest.toString();
}
