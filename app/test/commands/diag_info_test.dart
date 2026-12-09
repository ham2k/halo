// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// DIAGINFO: the real diag-commands extension reaching the app's action, and
// the report's rows — what it names of the operator, and how it tells an
// unknown figure and a switched-off extension apart from real ones.

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ham2k_logger/services/diag_info.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/system_resources_io.dart' show parseMeminfo;

import '../support/halo_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SettingsService settings;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    settings = SettingsService(await SharedPreferences.getInstance());
  });

  test('DIAGINFO reaches the app as its action, for any operator', () async {
    // diagInfo is an app-only action: if the extension carrying it were not
    // one of the app's own, the gate would refuse it as an error, and the
    // operator support asked to type DIAGINFO would see nothing open.
    final extensions = ExtensionService()..settings = settings;
    await startWithShippedExtensions(extensions);
    expect(settings.developerMode, isFalse);
    final result = await extensions.interpretCommand('DIAGINFO');
    expect(result?['error'], isNull);
    expect(result?['commands'], [
      {'diagInfo': <String, dynamic>{}},
    ]);
  });

  group('lofiRows', () {
    final syncState = {
      'accountData': {
        'current_account': {'uuid': 'acct-1234', 'email': 'op@example.com'},
        'subscription': {'id': 'sub-1'},
      },
      'completedFullSync': true,
      'latestQSOSyncedAtMillis': 1765000000000,
    };

    test('names the account by id, never by its email', () {
      final text = lofiRows(true, syncState, pendingOperations: 1, pendingQsos: 2).map((row) => '${row.$1} ${row.$2}').join('\n');
      expect(text, contains('acct-1234'));
      expect(text, isNot(contains('op@example.com')));
      expect(text, contains('1 operations, 2 QSOs'));
    });

    test('a device with sync off says only that', () {
      // A stale account payload outlives turning sync off; reporting it would
      // send support after an account this device no longer syncs with.
      expect(lofiRows(false, syncState, pendingOperations: 0, pendingQsos: 0), [('Sync', 'off')]);
    });
  });

  group('extensionRows', () {
    ExtensionInfo info(String key, {bool core = false, ExtensionSource source = ExtensionSource.asset}) =>
        ExtensionInfo(key: key, file: '$key.js', name: key.toUpperCase(), core: core, source: source, version: '1.0.0');

    test('lists each switchable extension with its state, and counts the core ones', () async {
      await settings.setExtensionOverrides({'sota': false});
      final extensions = ExtensionService()..settings = settings;
      extensions.debugSetAvailableExtensions([
        info('pota'),
        info('sota'),
        info('wwff', source: ExtensionSource.installed),
        info('radio-commands', core: true),
        info('time-commands', core: true),
      ]);
      final rows = {for (final (label, value) in extensionRows(extensions)) label: value};
      expect(rows['Core'], '2 built in');
      expect(rows['POTA'], 'pota · 1.0.0 · built in · **enabled**');
      expect(rows['SOTA'], 'sota · 1.0.0 · built in · disabled');
      expect(rows['WWFF'], 'wwff · 1.0.0 · installed · **enabled**');
      expect(rows.containsKey('RADIO-COMMANDS'), isFalse);
    });
  });

  group('deviceWithoutName', () {
    test('keeps the maker and model, and drops the name the owner gave it', () {
      // The name is often the owner's own ("Sebastian's MacBook Pro"); the
      // report promises to name the operator only by callsign and account id.
      expect(deviceWithoutName((name: "Sebastian's MacBook Pro", description: "Apple | Mac15,6 | Sebastian's MacBook Pro")), 'Apple | Mac15,6');
      expect(deviceWithoutName((name: '', description: 'Apple | iPhone16,1')), 'Apple | iPhone16,1');
    });

    test('a device that says nothing but its name reads unknown', () {
      expect(deviceWithoutName((name: 'Home PC', description: 'Home PC')), kDiagUnknown);
    });
  });

  test('an unanswered figure reads unknown, never zero', () {
    // "0 B free" sends support after a full disk that isn't there.
    expect(formatBytes(null), kDiagUnknown);
    expect(formatBytes(0), '0 B');
    expect(formatBytes(1536), '1.5 KB');
    expect(formatBytes(16 * 1024 * 1024 * 1024), '16 GB');
  });

  test('parseMeminfo reads kB as bytes, and a missing field as unknown', () {
    final parsed = parseMeminfo('MemTotal:       16314632 kB\nMemFree:          812340 kB\n');
    expect(parsed.total, 16314632 * 1024);
    expect(parsed.available, isNull, reason: 'MemFree is not MemAvailable: it leaves out the cache the kernel hands back');
  });

  test('the report is a markdown heading and a bullet per row', () {
    expect(
      diagInfoMarkdown([
        (title: 'App', rows: [('Build', '199')]),
        (title: 'Log', rows: [('QSOs', '12')]),
      ]),
      '### App\n\n- Build: 199\n\n### Log\n\n- QSOs: 12',
    );
  });
}
