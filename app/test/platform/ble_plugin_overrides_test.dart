// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Guards the vendored `universal_ble` copy: that Windows resolves to it rather
// than to the published package, and that the hunks inside it survive — the
// lock around the peripheral service map's insert, the coroutines' by-value
// strings, the Release PDB flags, and the notify aimed at one central. See the
// package's PATCH.md.
//
// All of it is invisible to every other signal, for the same reason the
// webview override tests exist (see webview_plugin_overrides_test.dart):
// nothing in ./scripts/test.sh or in any GitHub CI job compiles C++ or
// configures CMake, so a dropped hunk stays green everywhere until a
// tag-triggered Codemagic release — and for these hunks the failure would not
// be a build error either, just a crash that comes back.

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The plugin list Flutter generates at `pub get` and feeds to every build.
/// Reading it rather than the pubspec is deliberate: the pubspec states an
/// intent, this file records what resolution actually produced.
Map<String, dynamic> _resolvedPlugins() {
  final file = File('.flutter-plugins-dependencies');
  if (!file.existsSync()) {
    fail(
      'No .flutter-plugins-dependencies — run `flutter pub get` in app/ first. '
      'This file is what the build consumes, so its absence means this test '
      'cannot answer the question it exists to answer.',
    );
  }
  return jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
}

Map<String, dynamic>? _pluginFor(String platform, String name) {
  final plugins = _resolvedPlugins()['plugins'] as Map<String, dynamic>;
  for (final plugin in (plugins[platform] as List).cast<Map<String, dynamic>>()) {
    if (plugin['name'] == name) return plugin;
  }
  return null;
}

/// A resolved plugin path as posix. The Windows builders write backslashes
/// into `.flutter-plugins-dependencies`, and an un-normalised `contains`
/// would fail there claiming the package we displace had been pulled back in.
String _posixPath(Object? path) => path.toString().replaceAll(r'\', '/');

/// One file from the vendored copy, failed loudly rather than read as empty:
/// a missing file means the override points somewhere unexpected, which is a
/// different failure from the patch having been dropped.
String _vendored(String relativePath) {
  const root = '../packages/universal_ble_patched/';
  final file = File('$root$relativePath');
  if (!file.existsSync()) {
    fail(
      'No $root$relativePath — the universal_ble override points at a package '
      'without it, so this test cannot answer the question it exists to answer.',
    );
  }
  return file.readAsStringSync();
}

/// The body of [function] in [source]: from its signature to the first line
/// that closes a top-level block.
String _body(String source, String function) {
  final start = source.indexOf(function);
  if (start < 0) fail('No $function in the vendored plugin');
  final rest = source.substring(start);
  return rest.substring(0, rest.indexOf('\n}'));
}

void main() {
  test('Windows resolves to the vendored copy, not the published one', () {
    final plugin = _pluginFor('windows', 'universal_ble');
    expect(plugin, isNotNull);
    expect(_posixPath(plugin!['path']), contains('packages/universal_ble_patched'));
  });

  test('a new peripheral service is added to the map under its lock', () {
    // Resolving to the vendored directory is not the same as the patch being
    // in it: PATCH.md's re-vendor procedure is "copy the new package over this
    // directory, then re-apply", and a copy that stops after the first half
    // leaves the assertion above true.
    //
    // The insert runs on a thread-pool thread after the coroutine's awaits,
    // while the provider's status and subscription handlers walk the same map
    // on WinRT's threads under `peripheral_mutex_`. Peer sync adds its service
    // every time it starts advertising.
    final body = _body(_vendored('windows/src/universal_ble_plugin.cpp'), 'UniversalBlePlugin::PeripheralAddServiceAsync(');
    final insert = body.indexOf('peripheral_service_provider_map_.insert_or_assign(');
    expect(insert, greaterThanOrEqualTo(0), reason: 'the insert moved; check it still holds the lock');
    final scope = body.substring(0, insert);
    expect(
      scope.substring(scope.lastIndexOf('{')),
      contains('std::lock_guard<std::mutex> lock(peripheral_mutex_);'),
      reason: 'the insert must hold peripheral_mutex_ in its own block',
    );
  });

  test('the vendored copy still emits a Release PDB for its own code', () {
    final source = _vendored('windows/CMakeLists.txt');
    expect(
      source,
      contains(r'target_compile_options(${PLUGIN_NAME} PRIVATE $<$<CONFIG:Release>:/Zi>)'),
      reason:
          'without a PDB a crash inside this plugin resolves in Sentry to '
          'the nearest exported symbol only, with no line and no '
          'non-exported frames',
    );
    expect(
      source,
      contains(r'target_link_options(${PLUGIN_NAME} PRIVATE $<$<CONFIG:Release>:/DEBUG>)'),
      reason:
          'MSVC emits the linked PDB only with the linker\'s /DEBUG — /Zi '
          'alone leaves compiler-side PDBs the release pipeline never uploads, '
          'so dropping just this line defeats the hunk while the /Zi check '
          'above stays green',
    );
  });

  test('a notify for one central reaches that central alone', () {
    // Peer sync notifies each central by its id. Upstream refuses an id on
    // Windows, so a link where Windows is the peripheral dies at its first
    // frame; and an id that fell through to the broadcast below would hand
    // one central's frames to every other, corrupting both streams.
    final source = _vendored('windows/src/universal_ble_plugin.cpp');
    final update = _body(source, 'void UniversalBlePlugin::UpdateCharacteristic(');
    final targeted = update.indexOf('if (device_id != nullptr) {\n    NotifySubscribedClient(');
    final broadcast = update.indexOf('NotifyValueAsync(buffer)');
    expect(targeted, greaterThanOrEqualTo(0), reason: 'a device id must go to NotifySubscribedClient');
    expect(update.substring(targeted, update.indexOf('}', targeted)), contains('return;'));
    expect(broadcast, greaterThan(targeted), reason: 'the device id must be handled before the broadcast');
    // A re-vendor that adds this branch but keeps upstream's refusal, which
    // sits earlier under the lock, refuses every id before reaching it.
    expect(update, isNot(contains('targeting a specific')), reason: "upstream's refusal of a device id must be gone");
    final notify = _body(source, 'void UniversalBlePlugin::NotifySubscribedClient(');
    expect(notify, contains('NotifyValueAsync(buffer, target)'), reason: 'only the overload taking a GattSubscribedClient targets one central');
    expect(notify, isNot(contains('NotifyValueAsync(buffer)')), reason: 'a central that is not subscribed is refused, never broadcast to');
  });

  test('no coroutine takes a string by reference', () {
    // A platform-channel handler that starts a coroutine returns at the
    // coroutine's first suspension, and the message its strings live in is
    // freed then: a reference parameter read after that reads freed memory,
    // as upstream's pairing calls do in their error messages and reports.
    final header = _vendored('windows/src/universal_ble_plugin.h');
    final source = _vendored('windows/src/universal_ble_plugin.cpp');
    final declarations = RegExp(r'fire_and_forget\s+(?:UniversalBlePlugin::)?\w+\(([^)]*)\)');
    final all = [...declarations.allMatches(header), ...declarations.allMatches(source)];
    expect(all, isNotEmpty, reason: 'no coroutines found; the pattern no longer matches the plugin');
    for (final match in all) {
      expect(match.group(1), isNot(contains(RegExp(r'std::string\s*&'))), reason: match.group(0));
    }
  });
}
