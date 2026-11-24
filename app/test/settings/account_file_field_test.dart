// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The account dialog's `file` field: what a pick holds, what Save stores, and
// what the extension is handed. The picker is the seam; everything past it —
// the capped read, the dialog, the credentials map — is the real code.

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart'; // ignore: deprecated_member_use -- HALO-952 material_ui migration
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart' show SecretTextField;
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/extensions/account_keys.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/file_pick.dart' show PickedFileTooLarge;
import 'package:ham2k_logger/views/settings/accounts_panel.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/halo_test_support.dart';

/// Keeps credentials in memory, so Save and the reopened dialog's read are the
/// real round trip rather than a "storage unavailable" answer.
class _AccountExtensionService extends ExtensionServiceWithFakeHost {
  _AccountExtensionService(super.mockHost);
  final Map<String, Map<String, String>> store = {};

  /// Secure storage that will not answer a read, or refuses a write.
  bool unreadable = false;
  bool unwritable = false;

  @override
  Future<Map<String, String>?> getAccountCredentials(String kvKey) async => unreadable ? null : store[kvKey] ?? const {};
  @override
  Future<void> setAccountCredentials(String kvKey, Map<String, String> credentials) async {
    if (unwritable) throw StateError('keychain refused the write');
    store[kvKey] = credentials;
  }
}

Map<String, dynamic> _definition({int? maxBytes, String type = 'file'}) => {
  'key': 'n0dev-lotw',
  'ok': true,
  'value': {
    'key': 'n0dev-lotw',
    'extensionKey': 'n0dev-lotw',
    'kvKey': 'n0dev-lotw',
    'label': 'LoTW',
    'fields': [
      {
        'key': 'certificate',
        'label': 'Certificate',
        'type': type,
        'accept': {
          'extensions': ['p12'],
        },
        'maxBytes': ?maxBytes,
      },
      {'key': 'password', 'label': 'Password', 'type': 'secret'},
    ],
  },
};

typedef _Harness = ({_AccountExtensionService extensions, List<Map<String, dynamic>> tested, _FakeKeys keys});

/// The key store, recorded: what a Save keeps, adds and drops, and what a
/// Test signs with.
class _FakeKeys extends AccountKeyStore {
  final Map<String, Map<String, Uint8List>> held = {};
  int updates = 0;
  bool undoFails = false;

  /// Keys [withKeys] lent, by field, as each Test saw them.
  final List<Set<String>> tried = [];

  @override
  Future<UndoKeys> update(String kvKey, Map<String, Uint8List> added, {required Set<String> keep}) async {
    updates++;
    final before = held[kvKey];
    final kept = {
      for (final MapEntry(:key, :value) in (before ?? const {}).entries)
        if (keep.contains(key)) key: value,
    };
    held[kvKey] = {...kept, ...added};
    return () async {
      if (undoFails) throw StateError('keychain refused the undo');
      before == null ? held.remove(kvKey) : held[kvKey] = before;
    };
  }

  @override
  Future<void> remove(String kvKey) async => held.remove(kvKey);

  @override
  Future<bool> holds(String kvKey, String field) async => held[kvKey]?.containsKey(field) ?? false;

  @override
  Future<void> forgetExtension(String key) async => held.removeWhere((kvKey, _) => kvKey == key || kvKey.startsWith('${key}_'));

  @override
  Future<void> copyExtension({required String from, required String to}) async {}

  @override
  Future<bool> extensionCopied({required String from, required String to}) async => true;

  @override
  Future<T> withKeys<T>(String kvKey, Map<String, Uint8List> keys, Future<T> Function() body) {
    tried.add(keys.keys.toSet());
    return super.withKeys(kvKey, keys, body);
  }

  @override
  Future<Uint8List> signStored(String kvKey, String field, Uint8List data, String hash) => throw UnimplementedError();
}

Future<_Harness> _openPane(
  WidgetTester tester, {
  int? maxBytes,
  Map<String, String>? stored,
  String type = 'file',
  Map<String, Map<String, Uint8List>>? heldKeys,
  bool unreadable = false,
}) async {
  SharedPreferences.setMockInitialValues({});
  final settings = SettingsService(await SharedPreferences.getInstance());
  final tested = <Map<String, dynamic>>[];
  final extensions = _AccountExtensionService(
    FakeExtensionHost({
      'account:*:getDefinition': [_definition(maxBytes: maxBytes, type: type)],
      'account:n0dev-lotw:testCredentials': (Object? args) {
        tested.add((args as Map).cast<String, dynamic>());
        return 'Signed in';
      },
    }),
  );
  extensions.settings = settings;
  final keys = _FakeKeys()..held.addAll({...?heldKeys});
  extensions.accountKeys = keys;
  extensions.unreadable = unreadable;
  extensions.debugSetAvailableExtensions([ExtensionInfo(key: 'n0dev-lotw', file: 'n0dev-lotw.js', core: false, name: 'LoTW')]);
  if (stored != null) extensions.store['n0dev-lotw'] = stored;
  final services = HaLoServices(HaLoDatabase(NativeDatabase.memory()), settings, extensions: extensions);
  addTearDown(services.db.close);
  await tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(
        navigatorKey: navigatorKey,
        home: const Scaffold(body: SizedBox()),
      ),
    ),
  );
  unawaited(showAccountDialogByKey(services, 'n0dev-lotw'));
  await tester.pumpAndSettle();
  return (extensions: extensions, tested: tested, keys: keys);
}

/// Answers the next pick with [answer]: a file, null for a cancel, or a throw
/// for a picker that failed. Records the type groups it was asked for, and
/// in [caps] the cap it was handed.
List<List<XTypeGroup>> _answerPicks(FutureOr<XFile?> Function() answer, {List<int?>? caps}) {
  final asked = <List<XTypeGroup>>[];
  accountFilePicker = ({List<XTypeGroup> acceptedTypeGroups = const [], int? maxBytes}) async {
    asked.add(acceptedTypeGroups);
    caps?.add(maxBytes);
    return answer();
  };
  return asked;
}

/// A file whose name cannot be read: what makes a read fail where nothing
/// in it was meant to.
class _NamelessFile extends XFile {
  _NamelessFile(int size) : super.fromData(Uint8List(size), path: 'nameless.p12');

  @override
  String get name => throw StateError('no name');
}

/// An in-memory file. The path only names it — `XFile.fromData` reports an
/// empty `name` without one — and is relative, as no real pick's is.
XFile _file(String name, int size) => XFile.fromData(Uint8List.fromList(List.generate(size, (i) => i % 256)), name: name, path: name);

Finder get _choose => find.widgetWithText(TextButton, t.settings.accounts.chooseFile);
Finder get _remove => find.widgetWithText(TextButton, t.settings.accounts.removeFile);
Finder get _save => find.widgetWithText(FilledButton, t.common.save);

/// Taps [button] and lets what it started run. While a file is being read
/// the field's spinner never settles, so that frame is pumped once instead.
Future<void> _press(WidgetTester tester, Finder button) async {
  await tester.tap(button);
  await tester.runAsync(() => pumpEventQueue());
  await tester.pump();
  if (find.byType(CircularProgressIndicator).evaluate().isEmpty) await tester.pumpAndSettle();
}

/// Lets a read that finished outside the event queue land in the dialog.
/// A certificate opens by real key derivation, which on a loaded machine
/// outlasts any fixed [wait]: its spinner is waited out, or pumpAndSettle
/// times out on it.
Future<void> _settleRead(WidgetTester tester, {Duration wait = Duration.zero}) async {
  await tester.runAsync(() => Future<void>.delayed(wait));
  await tester.runAsync(() => pumpEventQueue());
  await tester.pump();
  for (var i = 0; i < 200 && find.byType(CircularProgressIndicator).evaluate().isNotEmpty; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pump();
  }
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  tearDown(() => accountFilePicker = ({List<XTypeGroup> acceptedTypeGroups = const [], int? maxBytes}) async => null);

  testWidgets('a picked file is saved as its Base64 bytes, with its name beside them', (tester) async {
    final h = await _openPane(tester);
    final asked = _answerPicks(() => _file('N0DEV.p12', 3000));

    expect(find.text(t.settings.accounts.noFileChosen), findsOneWidget);
    await _press(tester, _choose);
    expect(find.text('N0DEV.p12'), findsOneWidget);
    // Held until Save, as a typed field is: picking alone stores nothing.
    expect(h.extensions.store, isEmpty);

    await _press(tester, _save);
    final saved = h.extensions.store['n0dev-lotw']!;
    expect(base64Decode(saved['certificate']!), List.generate(3000, (i) => i % 256));
    expect(saved['certificate:name'], 'N0DEV.p12');
    expect(saved['password'], '');
    // The extension's accept list reached the picker, with the UTI iOS needs.
    expect(asked.single.single.extensions, ['p12']);
    expect(asked.single.single.uniformTypeIdentifiers, ['public.data']);
  });

  testWidgets('the extension tests the picked file before it is saved', (tester) async {
    final h = await _openPane(tester);
    _answerPicks(() => _file('N0DEV.p12', 10));
    await _press(tester, _choose);
    await _press(tester, find.widgetWithText(TextButton, t.settings.accounts.test));

    expect(h.tested.last['certificate'], base64Encode(List.generate(10, (i) => i)));
    expect(h.tested.last['certificate:name'], 'N0DEV.p12');
  });

  testWidgets('a reopened dialog shows the stored file by name, and Remove drops it on Save', (tester) async {
    final h = await _openPane(
      tester,
      stored: {
        'certificate': base64Encode([1, 2, 3]),
        'certificate:name': 'N0DEV.p12',
        'password': 'pw',
      },
    );
    expect(find.text('N0DEV.p12'), findsOneWidget);
    // The stored file went to the extension's test as it was stored.
    expect(h.tested.single['certificate'], base64Encode([1, 2, 3]));

    await _press(tester, _remove);
    expect(find.text(t.settings.accounts.noFileChosen), findsOneWidget);
    await _press(tester, _save);
    // Neither half may linger: a name with no bytes reads as a file to an
    // extension that checks the name, and bytes with no name as one the
    // dialog cannot show.
    expect(h.extensions.store['n0dev-lotw'], {'password': 'pw'});
  });

  testWidgets('a cancelled pick changes nothing', (tester) async {
    final h = await _openPane(
      tester,
      stored: {
        'certificate': base64Encode([1, 2, 3]),
        'certificate:name': 'N0DEV.p12',
      },
    );
    _answerPicks(() => null);
    await _press(tester, _choose);
    expect(find.text('N0DEV.p12'), findsOneWidget);
    await _press(tester, _save);
    expect(h.extensions.store['n0dev-lotw']!['certificate'], base64Encode([1, 2, 3]));
  });

  testWidgets('a file past the cap is refused, saying so, and the chosen one stays', (tester) async {
    final h = await _openPane(
      tester,
      maxBytes: 1024,
      stored: {
        'certificate': base64Encode([1, 2, 3]),
        'certificate:name': 'N0DEV.p12',
      },
    );
    _answerPicks(() => _file('huge.p12', 1025));
    await _press(tester, _choose);

    expect(find.text(t.settings.accounts.fileTooLarge(name: 'huge.p12', size: 1)), findsOneWidget);
    expect(find.text('N0DEV.p12'), findsOneWidget);
    await _press(tester, _save);
    expect(h.extensions.store['n0dev-lotw']!['certificate'], base64Encode([1, 2, 3]));
  });

  testWidgets('a cap under 1 KB is stated in bytes', (tester) async {
    // In KB rounded down to a tenth, it would read "up to 0 KB".
    await _openPane(tester, maxBytes: 100);
    _answerPicks(() => _file('huge.p12', 101));
    await _press(tester, _choose);

    expect(find.text(t.settings.accounts.fileTooLargeBytes(name: 'huge.p12', size: '100')), findsOneWidget);
  });

  testWidgets("the picker is handed the cap, and its refusal reads as the file's size", (tester) async {
    // Android's channel stops copying at the cap and refuses there, before
    // there is a file; read as a failed pick, that would say "couldn't read".
    await _openPane(tester, maxBytes: 1024);
    final caps = <int?>[];
    _answerPicks(() => throw const PickedFileTooLarge(1024, name: 'huge.p12'), caps: caps);
    await _press(tester, _choose);

    expect(caps, [1024]);
    expect(find.text(t.settings.accounts.fileTooLarge(name: 'huge.p12', size: '1')), findsOneWidget);
    expect(tester.widget<FilledButton>(_save).onPressed, isNotNull);
  });

  testWidgets('a read that fails where nothing was meant to says so, and Save and Test come back', (tester) async {
    // Left to the zone, the failure would leave the field reading, and Save
    // and Test off, until the dialog was closed.
    await _openPane(tester, maxBytes: 1024);
    _answerPicks(() => _NamelessFile(2048));
    await _press(tester, _choose);
    await _settleRead(tester);

    expect(find.textContaining(t.settings.accounts.fileUnreadable(error: '')), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(tester.widget<FilledButton>(_save).onPressed, isNotNull);
    expect(tester.widget<TextButton>(find.widgetWithText(TextButton, t.settings.accounts.test)).onPressed, isNotNull);
  });

  testWidgets('an empty file is refused, saying so, and the chosen one stays', (tester) async {
    // Stored, an empty file is '' — which reads back as no file at all, and
    // leaves its name behind in the keychain.
    final h = await _openPane(
      tester,
      stored: {
        'certificate': base64Encode([1, 2, 3]),
        'certificate:name': 'N0DEV.p12',
      },
    );
    _answerPicks(() => _file('placeholder.p12', 0));
    await _press(tester, _choose);

    expect(find.text(t.settings.accounts.fileEmpty(name: 'placeholder.p12')), findsOneWidget);
    expect(find.text('N0DEV.p12'), findsOneWidget);
    await _press(tester, _save);
    expect(h.extensions.store['n0dev-lotw']!['certificate'], base64Encode([1, 2, 3]));
  });

  testWidgets('a file that cannot be read says why, and the field stays as it was', (tester) async {
    await _openPane(tester);
    // A path inside a temp dir of its own: under flutter test the platform is
    // Android, so the read's cleanup runs on it.
    final dir = await tester.runAsync(() => Directory.systemTemp.createTemp('account_file_field_test'));
    addTearDown(() => dir!.delete(recursive: true));
    _answerPicks(() => XFile('${dir!.path}/gone/N0DEV.p12'));
    await _press(tester, _choose);
    // The failed open is real file I/O, answered outside the event queue.
    await _settleRead(tester, wait: const Duration(milliseconds: 200));

    expect(find.textContaining(t.settings.accounts.fileUnreadable(error: '')), findsOneWidget);
    expect(find.text(t.settings.accounts.noFileChosen), findsOneWidget);
  });

  testWidgets('Save and Test wait for a file still being read', (tester) async {
    // On Android a slow provider's file is still being copied with the dialog
    // back on screen; a Save then would store the field without it.
    final h = await _openPane(tester);
    final read = Completer<XFile?>();
    _answerPicks(() => read.future);
    await _press(tester, _choose);

    expect(tester.widget<FilledButton>(_save).onPressed, isNull);
    expect(tester.widget<TextButton>(find.widgetWithText(TextButton, t.settings.accounts.test)).onPressed, isNull);
    expect(h.extensions.store, isEmpty);

    read.complete(_file('N0DEV.p12', 10));
    await _settleRead(tester);
    expect(tester.widget<FilledButton>(_save).onPressed, isNotNull);
    await _press(tester, _save);
    expect(h.extensions.store['n0dev-lotw']!['certificate:name'], 'N0DEV.p12');
  });

  testWidgets('a pick that lands after Disconnect is dropped', (tester) async {
    // Without the drop, the disconnected certificate comes back into the
    // field, and the next Save stores it again.
    await _openPane(
      tester,
      stored: {
        'certificate': base64Encode([1, 2, 3]),
        'certificate:name': 'OLD.p12',
      },
    );
    final read = Completer<XFile?>();
    _answerPicks(() => read.future);
    await _press(tester, _choose);
    await _press(tester, find.widgetWithText(OutlinedButton, t.settings.accounts.disconnect));

    read.complete(_file('N0DEV.p12', 10));
    await _settleRead(tester);
    expect(find.text('N0DEV.p12'), findsNothing);
    expect(find.text(t.settings.accounts.noFileChosen), findsOneWidget);
  });

  testWidgets('a chosen file fits a narrow phone', (tester) async {
    // The name and both buttons side by side overflow a 320 px phone at a
    // raised Font Scale (about 246 logical px); the buttons drop under the
    // name instead. Test glyphs are wider than real ones, so this errs wide.
    tester.view.physicalSize = const Size(246, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _openPane(
      tester,
      stored: {
        'certificate': base64Encode([1, 2, 3]),
        'certificate:name': 'N0DEV-with-a-long-name.p12',
      },
    );
    expect(tester.takeException(), isNull);
    expect(_remove, findsOneWidget);
    expect(_choose, findsOneWidget);
  });

  testWidgets('a picker that fails says why, and the field stays as it was', (tester) async {
    await _openPane(tester);
    _answerPicks(() => throw const FormatException('provider went away'));
    await _press(tester, _choose);

    expect(find.textContaining('provider went away'), findsOneWidget);
    expect(find.text(t.settings.accounts.noFileChosen), findsOneWidget);
  });

  group('a certificate field', () {
    const storedCertificate = {'certificate': '{"stored":true}', 'certificate:name': 'W1AW.p12'};
    final heldKey = {
      'n0dev-lotw': {
        'certificate': Uint8List.fromList([1]),
      },
    };
    final p12 = File('test/fixtures/pkcs12/synthetic-current.p12').readAsBytesSync();
    XFile pickedP12() => XFile.fromData(p12, name: 'W1AW.p12', path: 'W1AW.p12');
    Finder password() => find.widgetWithText(SecretTextField, t.settings.accounts.certificatePassword);

    /// Saves, letting the file open off the event queue first.
    Future<void> saveAndSettle(WidgetTester tester) async {
      await tester.tap(_save);
      await _settleRead(tester, wait: const Duration(milliseconds: 500));
    }

    testWidgets('a picked file is opened on Save: the certificate is stored, the key kept apart, the file and password nowhere', (tester) async {
      final h = await _openPane(tester, type: 'certificate');
      _answerPicks(pickedP12);
      await _press(tester, _choose);
      await tester.enterText(password(), 'ferry-fixture');
      await saveAndSettle(tester);

      final stored = h.extensions.store['n0dev-lotw']!;
      final view = jsonDecode(stored['certificate']!) as Map<String, dynamic>;
      expect((view['subject'] as List).map((a) => (a as Map)['value']), contains('W1AW'));
      expect(stored['certificate:name'], 'W1AW.p12');
      // Only the public half: neither the file nor its password is kept.
      expect(stored.values, isNot(contains(base64Encode(p12))));
      expect(stored.values.any((v) => v.contains('ferry-fixture')), isFalse);
      expect(h.keys.held['n0dev-lotw']!.keys, ['certificate']);
    });

    testWidgets('a wrong password says so under the field, and nothing is saved', (tester) async {
      final h = await _openPane(tester, type: 'certificate');
      _answerPicks(pickedP12);
      await _press(tester, _choose);
      await tester.enterText(password(), 'wrong');
      await saveAndSettle(tester);

      expect(find.text(t.settings.accounts.certificateWrongPassword(name: 'W1AW.p12')), findsOneWidget);
      expect(h.extensions.store, isEmpty);
      expect(h.keys.held, isEmpty);
    });

    testWidgets('a stored certificate stays through a Save, asks no password, and Remove drops its key', (tester) async {
      // Saved again without touching it, a certificate whose key the store
      // dropped would be named in the credentials and sign with nothing.
      final h = await _openPane(tester, type: 'certificate', stored: storedCertificate, heldKeys: heldKey);
      expect(find.text('W1AW.p12'), findsOneWidget);
      expect(find.text(t.settings.accounts.certificateNotOnDevice(name: 'W1AW.p12')), findsNothing);
      expect(password(), findsNothing);
      await saveAndSettle(tester);
      expect(h.extensions.store['n0dev-lotw']!['certificate'], '{"stored":true}');
      expect(h.keys.held['n0dev-lotw']!.keys, ['certificate']);

      final again = await _openPane(tester, type: 'certificate', stored: h.extensions.store['n0dev-lotw'], heldKeys: heldKey);
      await _press(tester, _remove);
      await saveAndSettle(tester);
      expect(again.keys.held['n0dev-lotw'], anyOf(isNull, isEmpty));
      expect(again.extensions.store['n0dev-lotw']!.containsKey('certificate'), isFalse);
    });

    testWidgets('a stored certificate this device has no key for says so, and stays chosen', (tester) async {
      // Synchronized credentials reach a device the key never does. Shown as
      // chosen and nothing more, every upload there fails at its signature;
      // and dropped from the credentials, a Save would sync the loss back to
      // the device that has the key.
      final h = await _openPane(tester, type: 'certificate', stored: storedCertificate);
      await _settleRead(tester);
      expect(find.text(t.settings.accounts.certificateNotOnDevice(name: 'W1AW.p12')), findsOneWidget);
      await saveAndSettle(tester);
      expect(h.extensions.store['n0dev-lotw']!['certificate'], '{"stored":true}');
    });

    testWidgets('Test signs with the key of a file just picked, and keeps nothing', (tester) async {
      // The stored key is the old certificate's, or none: a Test signing
      // with it checks a certificate the operator is replacing.
      final h = await _openPane(tester, type: 'certificate');
      _answerPicks(pickedP12);
      await _press(tester, _choose);
      await tester.enterText(password(), 'ferry-fixture');
      await tester.tap(find.widgetWithText(TextButton, t.settings.accounts.test));
      await _settleRead(tester, wait: const Duration(milliseconds: 500));
      expect(h.tested, isNotEmpty);
      expect(h.keys.tried.last, {'certificate'});
      expect(h.keys.held, isEmpty);
    });

    testWidgets('a second Save while the first opens the file saves once, and closes only the dialog', (tester) async {
      // Each Save ends in a pop: two would close the screen under the dialog.
      final h = await _openPane(tester, type: 'certificate');
      _answerPicks(pickedP12);
      await _press(tester, _choose);
      await tester.enterText(password(), 'ferry-fixture');
      await tester.tap(_save);
      await tester.tap(_save, warnIfMissed: false);
      await _settleRead(tester, wait: const Duration(milliseconds: 500));
      expect(h.keys.updates, 1);
      expect(find.byType(Scaffold), findsOneWidget);
    });

    testWidgets('credentials that fail to save put the keys back', (tester) async {
      // Left as written, the store signs with the new key while the
      // credentials still send the old certificate: every upload rejected.
      final h = await _openPane(tester, type: 'certificate', stored: storedCertificate, heldKeys: heldKey);
      h.extensions.unwritable = true;
      _answerPicks(pickedP12);
      await _press(tester, _choose);
      await tester.enterText(password(), 'ferry-fixture');
      await saveAndSettle(tester);
      expect(h.keys.updates, 1);
      expect(h.keys.held['n0dev-lotw']!['certificate'], [1]);
    });

    testWidgets('keys that cannot be put back are dropped, and the fields say to choose the files again', (tester) async {
      // Left as the failed undo left them, the keys may sign the stored
      // certificate's uploads with another certificate's key: every one
      // rejected, with nothing on screen saying why.
      final h = await _openPane(tester, type: 'certificate', stored: storedCertificate, heldKeys: heldKey);
      h.extensions.unwritable = true;
      h.keys.undoFails = true;
      await saveAndSettle(tester);
      expect(h.keys.held['n0dev-lotw'], isNull);
      expect(find.text(t.settings.accounts.certificateNotOnDevice(name: 'W1AW.p12')), findsOneWidget);
    });

    testWidgets('a Save after the stored credentials could not be read leaves the keys alone', (tester) async {
      // The fields then show no certificate, and keeping none would delete a
      // key only the original file can bring back.
      final h = await _openPane(tester, type: 'certificate', heldKeys: heldKey, unreadable: true);
      await saveAndSettle(tester);
      expect(h.keys.held['n0dev-lotw']!['certificate'], [1]);
    });

    testWidgets('a file picked after the stored credentials could not be read keeps its key', (tester) async {
      // Its credentials are saved naming it; without its key, every
      // signature fails and the dialog says to choose the file just chosen.
      final h = await _openPane(tester, type: 'certificate', unreadable: true);
      _answerPicks(pickedP12);
      await _press(tester, _choose);
      await tester.enterText(password(), 'ferry-fixture');
      await saveAndSettle(tester);
      expect(h.extensions.store['n0dev-lotw']!['certificate'], isNotNull);
      expect(h.keys.held['n0dev-lotw']!.keys, ['certificate']);
    });
  });

  group('accountFileTypeGroups', () {
    test('a hint that cannot filter by extension offers every file', () {
      // Windows throws for a group without extensions, so a mimeTypes-only
      // hint there would make every pick fail; a malformed one would fail
      // the pick on every platform.
      expect(
        accountFileTypeGroups({
          'accept': {
            'mimeTypes': ['application/x-pkcs12'],
          },
        }),
        isEmpty,
      );
      expect(
        accountFileTypeGroups({
          'accept': {'extensions': 'p12'},
        }),
        isEmpty,
      );
      expect(accountFileTypeGroups({'accept': 'p12'}), isEmpty);
      final groups = accountFileTypeGroups({
        'label': 'Certificate',
        'accept': {
          'extensions': ['p12', 7],
          'mimeTypes': ['application/x-pkcs12'],
        },
      });
      expect(groups.single.extensions, ['p12']);
      expect(groups.single.mimeTypes, ['application/x-pkcs12']);
    });
  });

  group('accountFileSizeLabel', () {
    test('rounds down, so a file under the stated limit is never refused', () {
      // Rounded up, a 1,500-byte cap reads "up to 2 KB" to someone holding a
      // 1.8 KB file.
      expect(accountFileSizeLabel(1500), '1.4');
      expect(accountFileSizeLabel(16384), '16');
      expect(accountFileSizeLabel(kMaxAccountFileBytes), '64');
    });
  });

  group('accountFileCap', () {
    test('a field may ask for less than the host cap, never more', () {
      expect(accountFileCap({'maxBytes': 8192}), 8192);
      // Without the clamp an extension could park megabytes in the keychain
      // and in every hook's ctx.
      expect(accountFileCap({'maxBytes': 10 * 1024 * 1024}), kMaxAccountFileBytes);
      expect(accountFileCap({}), kMaxAccountFileBytes);
      expect(accountFileCap({'maxBytes': 0}), kMaxAccountFileBytes);
      expect(accountFileCap({'maxBytes': 'big'}), kMaxAccountFileBytes);
    });
  });
}
