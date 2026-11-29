// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Guards the vendored `flutter_libserialport` copy: that the desktop builds
// resolve to it, and that it still registers no Android plugin. See the
// package's PATCH.md.
//
// The published package's Android module applies the Kotlin Gradle Plugin,
// which AGP's built-in Kotlin (app/android/gradle.properties) refuses. Nothing
// in ./scripts/test.sh runs a Gradle build, so a dropped override or a
// re-vendor that brings android/ back stays green here and fails only the next
// Android release build.

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The plugin list Flutter generates at `pub get` and feeds to every build:
/// what resolution produced, rather than what the pubspec asks for.
Map<String, dynamic> _resolvedPlugins() {
  final file = File('.flutter-plugins-dependencies');
  if (!file.existsSync()) {
    fail(
      'No .flutter-plugins-dependencies — run `flutter pub get` in app/ first. '
      'This file is what the build consumes, so its absence means this test '
      'cannot answer the question it exists to answer.',
    );
  }
  return (jsonDecode(file.readAsStringSync()) as Map<String, dynamic>)['plugins'] as Map<String, dynamic>;
}

Map<String, dynamic>? _pluginFor(String platform, String name) {
  for (final plugin in (_resolvedPlugins()[platform] as List).cast<Map<String, dynamic>>()) {
    if (plugin['name'] == name) return plugin;
  }
  return null;
}

/// Windows builders write backslashes into `.flutter-plugins-dependencies`.
String _posixPath(Object? path) => path.toString().replaceAll(r'\', '/');

void main() {
  for (final platform in ['linux', 'macos', 'windows']) {
    test('$platform resolves flutter_libserialport to the vendored copy', () {
      final plugin = _pluginFor(platform, 'flutter_libserialport');
      expect(plugin, isNotNull, reason: 'serial CAT on $platform goes through libserialport');
      expect(_posixPath(plugin!['path']), contains('packages/flutter_libserialport_patched'));
    });
  }

  test('Android registers no flutter_libserialport plugin', () {
    expect(
      _pluginFor('android', 'flutter_libserialport'),
      isNull,
      reason: "the published package's Android module applies the Kotlin Gradle Plugin, which fails the build under built-in Kotlin",
    );
  });

  test('the vendored copy has no Android module to build', () {
    expect(Directory('../packages/flutter_libserialport_patched/android').existsSync(), isFalse);
  });
}
