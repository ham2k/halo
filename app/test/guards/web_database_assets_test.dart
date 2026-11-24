// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The web build's database runs in two files the app serves as they are,
// `web/drift_worker.js` and `web/sqlite3.wasm`. Nothing builds them, so
// nothing moves them when pubspec.lock moves drift or sqlite3. The page then
// talks to a worker of another version over a protocol both sides assume is
// their own, and loads a wasm whose imports the Dart side no longer matches.
// Neither fails to compile and neither fails a native test: the log simply
// stops opening in the browser.
//
// So each file is pinned here to the package version it came from, by
// sha256. A drift or sqlite3 bump fails this until the file is replaced
// from that package's GitHub release for the locked version and the table
// below says so: the worker from drift's
// (https://github.com/simolus3/drift/releases), the wasm from sqlite3's
// (https://github.com/simolus3/sqlite3.dart/releases).

import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yaml/yaml.dart';

/// What `web/` holds: the locked package each file must come from, the
/// version it came from, where that package publishes it (the tag's prefix),
/// and the file's sha256.
const _assets = <({String file, String package, String version, String release, String sha256})>[
  (
    file: 'web/drift_worker.js',
    package: 'drift',
    version: '2.35.4',
    release: 'https://github.com/simolus3/drift/releases/tag/drift-',
    sha256: '48c950cd8e3bc3cddb34816c860e228be8832bef07a297c27e9907c057ff8162',
  ),
  (
    file: 'web/sqlite3.wasm',
    package: 'sqlite3',
    version: '3.9.2',
    release: 'https://github.com/simolus3/sqlite3.dart/releases/tag/sqlite3-',
    sha256: 'e7451780e78c56ff864fe9317a0fbcd6aeb2e8de3beba7f5efd963202f7ec3d9',
  ),
];

void main() {
  final packages = (loadYaml(File('pubspec.lock').readAsStringSync()) as YamlMap)['packages'] as YamlMap;

  for (final asset in _assets) {
    test('${asset.file} comes from the locked ${asset.package}', () {
      final locked = (packages[asset.package] as YamlMap)['version'] as String;
      expect(
        locked,
        asset.version,
        reason:
            'pubspec.lock has ${asset.package} $locked, but ${asset.file} is from ${asset.version}. '
            'Replace it from ${asset.release}$locked and update the table in this test.',
      );
      expect(sha256.convert(File(asset.file).readAsBytesSync()).toString(), asset.sha256, reason: '${asset.file} is not the file this test pins');
    });
  }
}
