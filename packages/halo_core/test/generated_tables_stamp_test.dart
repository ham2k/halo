// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The generated tables under lib/src/ham are Dart ports of data the
// extensions read straight from their @ham2k packages. Regenerating is a hand
// step, and a version bump that skips it leaves the app answering from the
// old data while the extensions answer from the new: the two disagree about
// what mode a frequency is, or whether the operator may transmit there, and
// every other test stays green, each side consistent with itself.

import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';

void main() {
  test('every generated table is built from the package version the extensions install', () {
    final lock = jsonDecode(File('../../extensions/package-lock.json').readAsStringSync()) as Map<String, dynamic>;
    final installed = lock['packages'] as Map<String, dynamic>;
    // A prerelease pin (`1.3.0-beta.1`) is stamped whole: cut at the patch,
    // it never equals the lockfile's, and regenerating cannot fix that.
    final stamp = RegExp(r'@ham2k/(lib-[a-z-]+) (\d+\.\d+\.\d+(?:-[0-9A-Za-z.-]+)?)');

    final checked = <String>[];
    for (final file in Directory('lib/src/ham').listSync().whereType<File>().where((f) => f.path.endsWith('.dart'))) {
      final header = file.readAsLinesSync().takeWhile((line) => line.startsWith('//')).join('\n');
      if (!header.contains('GENERATED FILE')) continue;
      // A header reworded past the pattern would otherwise pass by checking
      // nothing, and its package could move on unnoticed.
      expect(stamp.hasMatch(header), isTrue, reason: '${file.path} is generated but names no @ham2k package version this test can read');
      for (final match in stamp.allMatches(header)) {
        final name = match[1]!;
        final version = (installed['node_modules/@ham2k/$name'] as Map<String, dynamic>?)?['version'];
        expect(
          match[2],
          version,
          reason: '${file.path} was generated from $name ${match[2]}; the extensions install $version. Re-run its generator (named in its header).',
        );
        checked.add('${file.uri.pathSegments.last} $name');
      }
    }
    expect(checked, contains('band_plan_segments.dart lib-operation-data'));
  });
}
