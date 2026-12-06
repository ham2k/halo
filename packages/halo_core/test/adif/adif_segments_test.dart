// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Every byte of a file belongs to one segment, in order: the parse reports
// its progress by segment end, and a record's offsets name its row.

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

Uint8List _bytes(String text) => Uint8List.fromList(utf8.encode(text));

void main() {
  group('segments', () {
    for (final sample in Directory('test/adif/samples').listSync().whereType<File>()) {
      test('${sample.uri.pathSegments.last} concatenates back to the file', () {
        final bytes = sample.readAsBytesSync();
        var at = 0;
        final rebuilt = BytesBuilder();
        for (final segment in parseAdifBytes(bytes)) {
          expect(segment.start, at, reason: 'a gap or an overlap between segments');
          rebuilt.add(bytes.sublist(segment.start, segment.end));
          at = segment.end;
        }
        rebuilt.add(bytes.sublist(at));
        expect(rebuilt.takeBytes(), bytes);
      });
    }

    test('a file cut off mid-record keeps the open record up to the end', () {
      final bytes = _bytes('<call:4>W1AW <band:3>20m');
      final segment = parseAdifBytes(bytes).single;
      expect((segment.start, segment.end), (0, bytes.length));
    });
  });
}
