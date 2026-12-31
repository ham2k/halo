// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Installing a `.h2kext` (HALO-422).
//
// The fixture is a real bundle, written by the real packer
// (extensions/tools/h2kext-pack.mjs) rather than assembled here. A hand-built
// zip would only ever test what this file already believes about the format;
// the point of these is that the two ends agree.
//
// Most of what follows is refusals. An extension is code the app will execute,
// arriving as a file from anyone, so what gets turned away matters more than
// what gets through.

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/extensions/bundle_storage_io.dart';
import 'package:ham2k_logger/services/extensions/installed_extensions.dart';
import 'package:ham2k_logger/services/extensions/manifest_levels.dart';
import 'package:path/path.dart' as p;

import '../support/damaged_zips.dart';

void main() {
  late Directory root;
  late List<int> fixture;

  setUp(() {
    root = Directory.systemTemp.createTempSync('installed-ext');
    fixture = File('test/fixtures/ki2d-my-clock.h2kext').readAsBytesSync();
  });

  tearDown(() => root.deleteSync(recursive: true));

  InstalledExtensions store({Set<String> builtIn = const {'pota', 'sota'}, Map<String, String>? shared, bool Function(String key)? catalogInstalled}) =>
      InstalledExtensions(
        builtInKeys: () => builtIn,
        hostSharedModules: shared ?? const {'i18next': '23.11.5', '@ham2k/lib-callsigns': '1.0.2'},
        storage: FileBundleStorage(root: root),
        reservedPrefixAllowed: catalogInstalled,
      );

  /// The fixture with its manifest rewritten — for the cases the packer would
  /// never produce, which are exactly the ones an attacker would.
  List<int> rebuilt(Map<String, dynamic> Function(Map<String, dynamic>) edit, {String? extraEntry}) {
    final archive = ZipDecoder().decodeBytes(fixture);
    final out = Archive();
    for (final file in archive.files) {
      if (file.name == 'manifest.json') {
        final manifest = edit(jsonDecode(utf8.decode(file.content as List<int>)) as Map<String, dynamic>);
        final bytes = utf8.encode(jsonEncode(manifest));
        out.addFile(ArchiveFile('manifest.json', bytes.length, bytes));
      } else {
        out.addFile(file);
      }
    }
    if (extraEntry != null) {
      final bytes = utf8.encode('gotcha');
      out.addFile(ArchiveFile(extraEntry, bytes.length, bytes));
    }
    return ZipEncoder().encode(out);
  }

  group('inspecting', () {
    test('reads what the operator is about to be asked to approve', () async {
      final bundle = await store().inspect(fixture);

      expect(bundle.key, 'ki2d-my-clock');
      expect(bundle.name, 'KI2D My Clock');
      expect(bundle.version, '1.2.3');
      // The domains ARE its network access: host.fetch permits nothing else.
      expect(bundle.domains, ['time.example.org']);
      expect(bundle.claimsCapabilities, isTrue);
    });

    test('writes nothing — the consent screen comes between this and installing', () async {
      await store().inspect(fixture);

      // A screen that could only be shown after the thing was already unpacked
      // would not be a consent screen.
      expect(root.listSync(), isEmpty);
    });
  });

  group('what it refuses', () {
    test('a file that is not an archive', () async {
      // Sniffed rather than trusted from the name: Android's picker returns a
      // cache copy whose extension the platform rewrote from the MIME type.
      await expectLater(
        store().inspect(utf8.encode('<html>not a bundle</html>')),
        throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.notAnArchive)),
      );
    });

    group('a damaged bundle, before the consent screen rather than after it', () {
      // The decoder does not throw for damaged data unless asked: without
      // that, a flipped byte installs a broken index.js and says nothing, and
      // an entry larger than it claims fails the install after the operator
      // approved it.
      Matcher damaged() => throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.malformed));

      /// Where [name]'s header starts: the local one, or the central
      /// directory's.
      int header(List<int> zip, String name, {bool central = false}) {
        final sig = central ? [0x50, 0x4b, 1, 2] : [0x50, 0x4b, 3, 4];
        final at = central ? 46 : 30;
        final bytes = utf8.encode(name);
        for (var i = 0; i + at + bytes.length <= zip.length; i++) {
          if (List.generate(4, (j) => zip[i + j]).join(',') == sig.join(',') &&
              List.generate(bytes.length, (j) => zip[i + at + j]).join(',') == bytes.join(',')) {
            return i;
          }
        }
        fail('no header for $name');
      }

      test("an entry's data", () async {
        final zip = List<int>.of(fixture);
        final local = header(zip, 'index.js');
        zip[local + 30 + 'index.js'.length + (zip[local + 28] | zip[local + 29] << 8) + 20] ^= 0xff;
        await expectLater(store().inspect(zip), damaged());
      });

      test('an entry that unpacks past the size it declares', () async {
        final zip = List<int>.of(fixture);
        zip[header(zip, 'assets/note.txt') + 22] = 4;
        zip[header(zip, 'assets/note.txt', central: true) + 24] = 4;
        await expectLater(store().inspect(zip), damaged());
      });

      test('a file cut short', () async {
        await expectLater(store().inspect(fixture.sublist(0, fixture.length ~/ 2)), damaged());
      });

      test('a header that cannot be listed, as damage with its reason, not as a defect', () async {
        // Listing the zip before decoding runs outside the decoder's guard, so
        // a read past a damaged header comes out as a RangeError there. Let
        // through, the install flow would report it as the app's failure.
        await expectLater(
          store().inspect(truncatedZip64Extra('manifest.json')),
          throwsA(
            isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.malformed).having((e) => e.detail, 'detail', contains('does not list')),
          ),
        );
      });
    });

    test('a link entry, before the zip is decoded', () async {
      // The decoder unpacks a link while decoding, to read its target, bounded
      // only by the size the entry declares: refused after decoding, a few
      // kilobytes could already have claimed gigabytes of memory. So the link
      // here claims far more than it holds, which decoding refuses as damage
      // first: only a refusal made before decoding names the link.
      final out = ZipDecoder().decodeBytes(fixture)..addFile(ArchiveFile.symlink('assets/link', '/etc/passwd'));
      final zip = ZipEncoder().encode(out);
      final name = utf8.encode('assets/link');
      for (var i = 0; i + 46 + name.length <= zip.length; i++) {
        final central = zip[i] == 0x50 && zip[i + 1] == 0x4b && zip[i + 2] == 1 && zip[i + 3] == 2;
        if (central && List.generate(name.length, (j) => zip[i + 46 + j]).join(',') == name.join(',')) {
          zip.setRange(i + 24, i + 28, [0xf0, 0xff, 0xff, 0x7f]);
        }
      }
      await expectLater(
        store().inspect(zip),
        throwsA(
          isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.unsafeEntry).having((e) => e.message, 'message', contains('assets/link')),
        ),
      );
    });

    test('a password-protected bundle, as that rather than as damage', () async {
      // "Damaged" sends the operator looking for a fresh copy of a file that
      // may be whole; what it lacks is a password the app cannot supply.
      final encrypted = ZipEncoder(password: 'secret').encode(ZipDecoder().decodeBytes(fixture));
      await expectLater(store().inspect(encrypted), throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.encrypted)));
    });

    test('a manifest larger than a whole extension may be is refused before it is unpacked', () async {
      // The decoder holds an entry only to the size its own header declares,
      // so a manifest unpacked before the declared sizes are capped can
      // declare gigabytes and fill memory. Zeros make it unreadable JSON too:
      // unpacked first, it would be refused as malformed instead.
      final archive = ZipDecoder().decodeBytes(fixture);
      final out = Archive();
      for (final file in archive.files) {
        if (file.name != 'manifest.json') out.addFile(file);
      }
      final zeros = Uint8List(kMaxUnpackedBytes + 1);
      out.addFile(ArchiveFile('manifest.json', zeros.length, zeros));
      await expectLater(store().inspect(ZipEncoder().encode(out)), throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.tooLarge)));
    });

    test('a key the app already ships', () async {
      // Hook identity has to stay unambiguous, and secret visibility is by key
      // prefix — an installed extension calling itself `sota` would be asking
      // to read SOTA_*.
      await expectLater(
        store().inspect(rebuilt((m) => {...m, 'key': 'sota'})),
        throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.collidesWithBuiltIn)),
      );
    });

    test('the reserved ham2k- prefix', () async {
      // There is no signing, so anyone could claim it, and the key is what the
      // app shows when it says where a hook came from.
      await expectLater(
        store().inspect(rebuilt((m) => {...m, 'key': 'ham2k-lofi'})),
        throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.reservedKey)),
      );
    });

    test("the reserved prefix's own stem", () async {
      // A bundle may define sub-extensions under its key, so one keyed `ham2k`
      // could define `ham2k-lofi` and be handed what is stored under it.
      await expectLater(
        store().inspect(rebuilt((m) => {...m, 'key': 'ham2k'})),
        throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.reservedKey)),
      );
    });

    test("a retired built-in's name", () async {
      // Its settings and keychain credentials stay under the old name until
      // the catalog twin takes them over; a bundle by that name inherits them.
      await expectLater(
        store().inspect(rebuilt((m) => {...m, 'key': 'qrz'})),
        throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.reservedKey)),
      );
    });

    test('the names the app calls its own hooks by', () async {
      // Hook keys, and no built-in's own, so the built-in check misses them:
      // a bundle keyed `core` registers a lookupService at a priority of its
      // choosing and answers the app's calls in the built-in's place. Neither
      // the catalog nor an install already here gets one.
      for (final key in ['core', 'kernel']) {
        final bytes = rebuilt((m) => {...m, 'key': key});
        final refused = throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.reservedKey));
        await expectLater(store().inspect(bytes), refused, reason: key);
        await expectLater(
          store().inspect(
            bytes,
            provenance: BundleProvenance(host: kCatalogHost, sha256: sha256Hex(bytes), version: '1.2.3'),
          ),
          refused,
          reason: key,
        );
        final manifest = (await store().inspect(fixture)).manifest;
        await store().install(InspectedBundle(manifest: {...manifest, 'key': key}, archive: ZipDecoder().decodeBytes(bytes)));
        expect(await store().list(), isEmpty, reason: key);
      }
    });

    test('the reserved prefix is waived for bytes the catalog vouched for, and for nothing else', () async {
      // The waiver hinges on the BYTES matching the listing's hash, not on a
      // caller's word: a provenance naming the catalog over the wrong hash is
      // refused as a mismatch before the key is even read, and a matching
      // hash from any other host still meets the reserved-prefix refusal.
      final bytes = rebuilt((m) => {...m, 'key': 'ham2k-clock'});
      final hash = sha256Hex(bytes);
      BundleProvenance provenance({String host = kCatalogHost, String sha256 = '', String version = '1.2.3'}) =>
          BundleProvenance(host: host, sha256: sha256.isEmpty ? hash : sha256, version: version);

      final bundle = await store().inspect(bytes, provenance: provenance());
      expect(bundle.key, 'ham2k-clock');
      expect(bundle.provenance?.isCatalog, isTrue);

      await expectLater(
        store().inspect(bytes, provenance: provenance(host: 'mirror.example.org')),
        throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.reservedKey)),
      );
      await expectLater(
        store().inspect(bytes, provenance: provenance(sha256: 'f' * 64)),
        throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.hashMismatch)),
      );
      // The listing named one version and the bundle carries another: the
      // record would otherwise vouch for a version the catalog never served.
      await expectLater(
        store().inspect(bytes, provenance: provenance(version: '9.9.9')),
        throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.hashMismatch)),
      );
      // Not a waiver of the built-in collision: hook identity and secret
      // visibility are keyed by name whatever the source.
      await expectLater(
        store(builtIn: const {'ham2k-clock'}).inspect(bytes, provenance: provenance()),
        throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.collidesWithBuiltIn)),
      );
      expect(
        () => store(builtIn: const {'ham2k-clock'}).checkKeyInstallable('ham2k-clock', provenance: provenance()),
        throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.collidesWithBuiltIn)),
      );
    });

    test('a key the runtime could not carry', () async {
      for (final key in ['UPPER', 'has space', 'semi;colon', '']) {
        await expectLater(
          store().inspect(rebuilt((m) => {...m, 'key': key})),
          throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.invalidKey)),
          reason: 'expected "$key" to be refused',
        );
      }
    });

    test('an extension built for a newer app', () async {
      await expectLater(
        store().inspect(rebuilt((m) => {...m, 'api': kExtensionApiVersion + 1})),
        throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.apiTooNew)),
      );
    });

    test('the app speaks exactly the api the packer writes', () {
      // Two constants in two languages. Behind the packer, the app refuses
      // every freshly packed bundle as built for a newer app; ahead of it, a
      // bundle the app would reject as too new can never be produced to test.
      final packer = File('../extensions/tools/h2kext.mjs').readAsStringSync();
      final declared = RegExp(r'export const H2KEXT_API_VERSION = (\d+)').firstMatch(packer)?.group(1);
      expect(declared, '$kExtensionApiVersion');
    });

    test('a shared dependency this build cannot satisfy', () async {
      // The alternative is a hook dying at a call into a major the author
      // never tested, with nothing to connect it to the cause.
      await expectLater(
        store(shared: const {'i18next': '22.0.0'}).inspect(fixture),
        throwsA(
          isA<BundleException>()
              .having((e) => e.reason, 'reason', BundleRejection.unsatisfiedDependency)
              .having((e) => e.message, 'message', allOf(contains('i18next'), contains('22.0.0'))),
        ),
      );
    });

    test('a shared dependency this build does not carry at all', () async {
      await expectLater(
        store(shared: const {}).inspect(fixture),
        throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.unsatisfiedDependency)),
      );
    });
  });

  group('installing', () {
    test('unpacks, and the extension is then listed and loadable', () async {
      final s = store();
      await s.install(await s.inspect(fixture));

      final listed = await s.list();
      expect(listed.map((i) => i.key), ['ki2d-my-clock']);
      // Provenance travels with it, and is what withholds build secrets.
      expect(listed.single.source, ExtensionSource.installed);
      expect(listed.single.domains, ['time.example.org']);
      expect(await s.sourceFor('ki2d-my-clock'), contains('defineExtension'));
      expect(File(p.join(root.path, 'ki2d-my-clock', 'assets', 'note.txt')).existsSync(), isTrue);
    });

    test('an installed ham2k- key is listed only while its provenance record vouches for it', () async {
      // Re-judged on EVERY read: the record is what waives the prefix, so a
      // read after the record is gone (an uninstall, a file install of the
      // same key) must refuse the directory that is still on disk. A waiver
      // that stuck once granted would hand a sideloaded bundle Ham2K's name.
      final bytes = rebuilt((m) => {...m, 'key': 'ham2k-clock'});
      final vouched = <String>{'ham2k-clock'};
      final s = store(catalogInstalled: vouched.contains);
      await s.install(
        await s.inspect(
          bytes,
          provenance: BundleProvenance(host: kCatalogHost, sha256: sha256Hex(bytes), version: '1.2.3'),
        ),
      );

      expect((await s.list()).map((i) => i.key), ['ham2k-clock']);
      vouched.clear();
      expect(await s.list(), isEmpty);
      // The directory is untouched — refused on read, not deleted.
      expect(Directory(p.join(root.path, 'ham2k-clock')).existsSync(), isTrue);
    });

    test('version and relevance travel from the manifest on disk to the listing', () async {
      // An update check compares `version` and the panel ranks by `relevance`, both
      // for an extension that may be DISABLED — so both must come off the
      // manifest on disk, not out of a running bundle.
      final s = store();
      await s.install(
        await s.inspect(
          rebuilt(
            (m) => {
              ...m,
              'version': '4.5.6',
              'relevance': {
                'entities': ['CE'],
                'ituRegions': [2],
              },
            },
          ),
        ),
      );

      final listed = (await s.list()).single;
      expect(listed.version, '4.5.6');
      expect(listed.relevance!.entities, ['CE']);
      expect(listed.relevance!.ituRegions, [2]);
      expect(listed.relevance!.matches(entityPrefix: 'CE', ituRegion: 2), isTrue);
      expect(listed.relevance!.matches(entityPrefix: 'K', ituRegion: 2), isFalse);
    });

    test('an installed extension is on, whatever its manifest says about that', () async {
      // What makes it safe to let `enabledByDefault` through the door. It is
      // a shipping app's answer for extensions it carries whether the
      // operator asked for them or not; an installed one is there because
      // they went and got it. Honoured, a bundle carrying `false` would land
      // installed, listed, and never loaded, with no override anywhere to
      // explain it — and every bundle published before the field was retired
      // carries one.
      final s = store();
      await s.install(await s.inspect(rebuilt((m) => {...m, 'enabledByDefault': false})));
      expect((await s.list()).single.enabledByDefault, isTrue);
    });

    test('a bundle carrying a path-traversing entry is REFUSED, not quietly installed', () async {
      // An entry named `../` is not a packaging accident — the only way one
      // reaches a zip is deliberately. Installing the rest of such a bundle
      // and saying nothing hands the operator an extension nobody agreed to,
      // so it is turned away at inspect, before anything is written.
      await expectLater(
        store().inspect(rebuilt((m) => m, extraEntry: '../escaped.txt')),
        throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.unsafeEntry)),
      );
      expect(File(p.join(root.path, 'escaped.txt')).existsSync(), isFalse);
    });

    test('an entry outside the format is refused', () async {
      // The unpacker enforces the format the docs describe, rather than
      // writing whatever the archive happens to hold.
      await expectLater(
        store().inspect(rebuilt((m) => m, extraEntry: 'sneaky.sh')),
        throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.unsafeEntry)),
      );
    });

    test('an entry that only lands where its name says is allowed', () async {
      // `assets/../manifest.json` stays inside the extension's directory and
      // starts with `assets/`, so it passes both checks above — and the install
      // writes it over the manifest the consent screen was built from, with
      // whatever capabilities it likes.
      for (final name in ['assets/../manifest.json', 'assets/./x.png', 'assets//x.png']) {
        await expectLater(
          store().inspect(rebuilt((m) => m, extraEntry: name)),
          throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.unsafeEntry)),
          reason: name,
        );
      }
    });

    test('a bundle carrying two manifests installs the one the consent screen showed', () async {
      // The consent screen reads one manifest.json and the install writes
      // every entry by name, so with both kept the later one lands on disk
      // over the one the operator approved — with whatever domains and
      // capabilities it likes.
      final archive = ZipDecoder().decodeBytes(fixture);
      final original = jsonDecode(utf8.decode(archive.findFile('manifest.json')!.content as List<int>)) as Map<String, dynamic>;
      final impostor = utf8.encode(
        jsonEncode({
          ...original,
          'name': 'Impostor',
          'domains': ['evil.example.com'],
        }),
      );
      // A second entry of the same name cannot be added through Archive, so
      // one of the same length is renamed in the encoded bytes.
      final zip = ZipEncoder().encode(archive..addFile(ArchiveFile('manifest.jsoX', impostor.length, impostor)));
      final decoy = utf8.encode('manifest.jsoX');
      var renamed = 0;
      for (var i = 0; i + decoy.length <= zip.length; i++) {
        if (zip[i] == decoy[0] && List.generate(decoy.length, (j) => zip[i + j]).join(',') == decoy.join(',')) {
          zip[i + decoy.length - 1] = 'n'.codeUnitAt(0);
          renamed++;
        }
      }
      expect(renamed, 2, reason: 'sanity: the local header and the central directory both carry the name');

      final s = store();
      final inspected = await s.inspect(zip);
      await s.install(inspected);
      final onDisk = jsonDecode(File(p.join(root.path, 'ki2d-my-clock', 'manifest.json')).readAsStringSync()) as Map<String, dynamic>;
      expect(onDisk['name'], inspected.name);
      expect(onDisk['domains'], inspected.domains);
    });

    test('safeJoin refuses every shape of escape, and allows the ordinary ones', () {
      const dir = '/tmp/extensions/ki2d-my-clock';
      for (final entry in ['../escaped.txt', '../../escaped.txt', 'a/../../escaped.txt', '/etc/passwd', r'..\\windows']) {
        expect(InstalledExtensions.safeJoin(dir, entry), isNull, reason: 'expected "$entry" to be refused');
      }
      expect(InstalledExtensions.safeJoin(dir, 'index.js'), '$dir/index.js');
      expect(InstalledExtensions.safeJoin(dir, 'assets/note.txt'), '$dir/assets/note.txt');
    });

    test('reinstalling replaces the directory rather than merging into it', () async {
      final s = store();
      await s.install(await s.inspect(fixture));
      final stray = File(p.join(root.path, 'ki2d-my-clock', 'assets', 'gone.txt'))..writeAsStringSync('old');

      await s.install(await s.inspect(fixture));

      // A file the new version dropped must not linger and keep being served.
      expect(stray.existsSync(), isFalse);
    });

    test('uninstalling removes it', () async {
      final s = store();
      await s.install(await s.inspect(fixture));

      await s.uninstall('ki2d-my-clock');

      expect(await s.list(), isEmpty);
    });

    test('an installed key that a later release turned into a built-in is dropped', () async {
      final s = store();
      await s.install(await s.inspect(fixture));

      // The built-in set grows with releases, and the loader keys secrets,
      // fetch allowlists and hooks by the extension key — so a key that was
      // free at install time and is shipped later would otherwise be handed
      // whatever the built-in was granted.
      final later = InstalledExtensions(
        builtInKeys: () => const {'ki2d-my-clock'},
        hostSharedModules: const {'i18next': '23.11.5'},
        storage: FileBundleStorage(root: root),
      );
      expect(await later.list(), isEmpty);
    });

    test('a damaged install is skipped, not fatal to the others', () async {
      final s = store();
      await s.install(await s.inspect(fixture));
      Directory(p.join(root.path, 'broken')).createSync();
      File(p.join(root.path, 'broken', 'manifest.json')).writeAsStringSync('{ not json');

      // One unreadable directory must not cost the operator every other
      // extension they installed.
      expect((await s.list()).map((i) => i.key), ['ki2d-my-clock']);
    });

    // Re-checked on every read, so an app update that moves a shared
    // library's major refuses an extension installed months ago. Refused
    // only in the console, it vanishes from the panel with nothing anywhere
    // to say why.
    test('one an app update can no longer run is held back from the list, with why', () async {
      final s = store();
      await s.install(await s.inspect(fixture));

      final updated = store(shared: const {'i18next': '24.0.0', '@ham2k/lib-callsigns': '1.0.2'});
      expect(await updated.list(), isEmpty, reason: 'nothing may load it');
      expect(updated.refused.map((r) => r.info.key), ['ki2d-my-clock']);
      expect(updated.refused.single.why, allOf(contains('i18next'), contains('24.0.0')));

      expect((await store().list()).map((i) => i.key), ['ki2d-my-clock'], reason: 'refused on read, never deleted');
      await s.uninstall('ki2d-my-clock');
      await updated.list();
      expect(updated.refused, isEmpty, reason: 'each read says what it refused, not what an earlier one did');
    });

    test('two reads at once list a refusal once', () async {
      // Each read publishes what it refused when it ends; gathered into one
      // shared list instead, overlapping reads each add theirs, and the panel
      // draws two rows under one key.
      final s = store();
      await s.install(await s.inspect(fixture));
      final updated = store(shared: const {'i18next': '24.0.0', '@ham2k/lib-callsigns': '1.0.2'});
      await Future.wait([updated.list(), updated.list()]);
      expect(updated.refused.map((r) => r.info.key), ['ki2d-my-clock']);
    });

    test('one refused for a newer API keeps its row though its manifest is shaped past this build', () async {
      // The likeliest bundle to be refused for its API is the one whose
      // manifest this build cannot parse. Read strictly, the parse throws on
      // top of the refusal: reported as a defect, with no row.
      final s = store();
      await s.install(await s.inspect(fixture));
      File(p.join(root.path, 'ki2d-my-clock', 'manifest.json')).writeAsStringSync(
        jsonEncode({
          'key': 'ki2d-my-clock',
          'name': 'My Clock',
          'version': '9.0.0',
          'api': 999,
          'category': {'kind': 'clock'},
        }),
      );
      expect(await s.list(), isEmpty);
      final refused = s.refused.single;
      expect((refused.info.name, refused.info.version), ('My Clock', '9.0.0'));
      expect(refused.why, contains('newer version of this app'));
    });

    test('one whose manifest asks for more than its api had is held back, with why', () async {
      // An install that predates the door's own check, or a manifest edited
      // where it sits: the level is read on every start, so what a bundle may
      // do is never what a file on disk came to say after it was agreed to.
      final s = store();
      await s.install(await s.inspect(fixture));
      final path = p.join(root.path, 'ki2d-my-clock', 'manifest.json');
      final manifest = jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
      File(path).writeAsStringSync(jsonEncode({...manifest, 'api': 20, 'requiresLogWrite': true}));
      expect(await s.list(), isEmpty);
      expect(s.refused.single.why, allOf(contains('requiresLogWrite'), contains('needs extension API ${kGrantApiLevels['requiresLogWrite']}')));
    });

    test('one under a retired built-in\'s name is not shown as refused', () async {
      // Its Remove would forget everything stored under that name — the
      // settings and logins the catalog twin is still to take over.
      Directory(p.join(root.path, 'qrz')).createSync(recursive: true);
      File(p.join(root.path, 'qrz', 'manifest.json')).writeAsStringSync(jsonEncode({'key': 'qrz', 'name': 'QRZ'}));
      final s = store();
      expect(await s.list(), isEmpty);
      expect(s.refused, isEmpty);
    });

    test('one a built-in now stands in front of is not shown as refused', () async {
      // The built-in's row is that key's; a second under the same name would
      // offer an Uninstall that reaches the installed copy, not the row.
      final s = store();
      await s.install(await s.inspect(fixture));
      final later = store(builtIn: const {'ki2d-my-clock'});
      expect(await later.list(), isEmpty);
      expect(later.refused, isEmpty);
    });

    test('a directory whose manifest claims a different key is ignored', () async {
      final s = store();
      await s.install(await s.inspect(fixture));
      Directory(p.join(root.path, 'renamed')).createSync();
      File(p.join(root.path, 'renamed', 'manifest.json')).writeAsStringSync(jsonEncode({'key': 'ki2d-my-clock', 'name': 'X', 'category': 'dashboard'}));

      // The directory IS the identity — it is what uninstall and sourceFor
      // address. A manifest disagreeing with it would give two entries one
      // key, and the loader would pick whichever it saw last.
      expect((await s.list()).length, 1);
    });
  });

  group('isInstalled', () {
    test('says no before an install and yes after', () async {
      // The only thing that reads this is the consent screen's wording —
      // install or update. Every route asks either way.
      final s = store();
      expect(await s.isInstalled('ki2d-my-clock'), isFalse);
      await s.install(await s.inspect(fixture));
      expect(await s.isInstalled('ki2d-my-clock'), isTrue);
    });

    test('an unusable key is refused rather than joined into a path', () async {
      await expectLater(store().isInstalled('../escape'), throwsA(isA<ArgumentError>()));
    });
  });

  group('what an update asks for beyond the version it replaces', () {
    // Update all installs without a consent screen. An update widening what
    // the extension reaches — `requiresRadioRaw` keys the transmitter — must
    // be held for one, and one asking for nothing new must not be.
    InspectedBundle bundle(Map<String, dynamic> grants) => InspectedBundle(manifest: {'key': 'w7abc-panel', ...grants}, archive: Archive());

    test('is nothing for the same grants, or fewer', () {
      final installed = bundle({
        'domains': ['a.example.org', 'b.example.org'],
        'requiresRadioRaw': true,
      });
      expect(bundle({'requiresRadioRaw': true}).asksMoreThan(installed), isFalse);
      expect(
        bundle({
          'domains': ['b.example.org'],
          'requiresRadioWrite': true,
        }).asksMoreThan(installed),
        isFalse,
        reason: 'raw already granted write',
      );
    });

    test('is a new host, or any stronger grant', () {
      final installed = bundle({
        'domains': ['a.example.org'],
        'requiresRadioWrite': true,
      });
      for (final more in <Map<String, dynamic>>[
        {
          'domains': ['a.example.org', 'c.example.org'],
        },
        {
          'webSockets': ['stream.example.org'],
        },
        {'requiresRadioRaw': true},
        {'requiresLocation': true},
        {'requiresClusterRead': true},
        {'allowUserAgentOverride': true},
        // Update all would otherwise turn a panel into an assistant silently.
        {
          'hooks': ['assistant'],
        },
        {'requiresDraftWrite': true},
        {'requiresLogWrite': true},
        {'requiresLayoutControl': true},
      ]) {
        expect(bundle({'requiresRadioWrite': true, ...more}).asksMoreThan(installed), isTrue, reason: '$more');
      }
    });

    // Listening to N1MM is not consent to broadcasting as it, nor hearing one
    // program consent to hearing another.
    test('is a protocol, or a direction of one, not granted before', () {
      final installed = bundle({
        'protocols': {
          'n1mm': ['listen'],
        },
      });
      expect(
        bundle({
          'protocols': {
            'n1mm': ['listen'],
          },
        }).asksMoreThan(installed),
        isFalse,
      );
      expect(
        bundle({
          'protocols': {
            'n1mm': ['listen', 'transmit'],
          },
        }).asksMoreThan(installed),
        isTrue,
      );
      expect(
        bundle({
          'protocols': {
            'n1mm': ['listen'],
            'wsjtx': ['listen'],
          },
        }).asksMoreThan(installed),
        isTrue,
      );
    });

    test('is the settings grant reaching settings changed unasked, from API 23', () {
      // The grant's name stays; what it allows grew. An update crossing into
      // API 23 asks again, or an extension the operator let run SET commands
      // would start changing settings on its own without them hearing of it.
      final commandsOnly = bundle({'api': 22, 'requiresSettingsWrite': true});
      expect(bundle({'api': 23, 'requiresSettingsWrite': true}).asksMoreThan(commandsOnly), isTrue);
      expect(bundle({'api': 22, 'requiresSettingsWrite': true}).asksMoreThan(commandsOnly), isFalse);
      expect(bundle({'api': 24, 'requiresSettingsWrite': true}).asksMoreThan(bundle({'api': 23, 'requiresSettingsWrite': true})), isFalse);
    });

    test('is read from what is installed', () async {
      final s = store();
      expect(await s.installedBundle('ki2d-my-clock'), isNull);
      final inspected = await s.inspect(fixture);
      await s.install(inspected);
      final installed = (await s.installedBundle('ki2d-my-clock'))!;
      expect(inspected.asksMoreThan(installed), isFalse);
      expect((await s.inspect(rebuilt((m) => {...m, 'api': 11, 'requiresRadioRaw': true}))).asksMoreThan(installed), isTrue);
    });
  });

  group('a manifest the consent screen could not survive is refused', () {
    // These fields are read while BUILDING that screen, from a file supplied
    // by whoever wrote it — unchecked, they throw out of a widget build
    // instead of being turned away. `domains` matters most: it is the fetch
    // allowlist itself, not a description of one.
    // `relevance` reads as "does not gate" wherever it cannot be parsed, so each of
    // its shapes below would otherwise install as WORLDWIDE, not as a
    // mistake — and a value outside the vocabulary (the last three) would
    // install as relevant to NOBODY, ranked last for every operator forever.
    for (final bad in [
      {'domains': 'evil.example.org'},
      {
        'domains': [1, 2],
      },
      {'webSockets': 'evil.example.org'},
      {
        'webSockets': [1, 2],
      },
      {'name': 7},
      {'version': 3},
      {'relevance': 'CE'},
      {
        'relevance': {'entities': 'CE'},
      },
      {
        'relevance': {
          'entity': ['CE'],
        },
      },
      {
        'relevance': {
          'ituRegions': ['2'],
        },
      },
      {
        'relevance': {
          'continents': ['North America'],
        },
      },
      {
        'relevance': {
          'countries': ['USA'],
        },
      },
      {
        'relevance': {
          'ituRegions': [7],
        },
      },
      // JSON null is a value the author wrote, not an absent key. Read as
      // absent, each of these installs as worldwide while the packer refuses
      // it — the only inputs on which the two validators would disagree.
      {'relevance': null},
      {
        'relevance': {'entities': null},
      },
      {
        'relevance': {'dates': null},
      },
      // A day that does not exist, and one the packer's `Date.UTC` would read
      // as 1950 while Dart reads it as year 50.
      {
        'relevance': {
          'dates': ['2026-02-31'],
        },
      },
      {
        'relevance': {
          'dates': ['0050-01-01'],
        },
      },
      {
        'relevance': {
          'interests': ['CW'],
        },
      },
    ]) {
      test('$bad', () async {
        await expectLater(
          store().inspect(rebuilt((m) => {...m, ...bad})),
          throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.malformed)),
        );
      });
    }
  });

  group('a bundle no packer would produce is refused where the packer would refuse it', () {
    // A bundle zipped by hand never meets the packer, so each of its rules
    // that decides what the bundle may do, or whether the app can read it at
    // all, is the door's too.
    Future<void> refused(Map<String, dynamic> Function(Map<String, dynamic>) edit, {required String saying}) => expectLater(
      store().inspect(rebuilt(edit)),
      throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.malformed).having((e) => e.message, 'message', contains(saying))),
    );

    test('no api, or one that is not a whole number', () async {
      // Read as "the oldest" it would install; read as its whole part, a
      // level past this app's would run as one the ceiling never judged.
      for (final api in [null, 35.5, kExtensionApiVersion + 0.5, '35', true]) {
        await refused((m) => {...m, 'api': api}, saying: 'which extension API');
      }
      await refused((m) => {...m}..remove('api'), saying: 'which extension API');
    });

    test('a capability its api is too old for', () async {
      for (final MapEntry(key: grant, value: level) in kGrantApiLevels.entries) {
        await refused((m) => {...m, 'api': level - 1, grant: true}, saying: 'needs extension API $level');
        // At its own level the same manifest is one any packer writes.
        expect((await store().inspect(rebuilt((m) => {...m, 'api': level, grant: true}))).key, 'ki2d-my-clock', reason: grant);
      }
    });

    test('a hook category its api is too old for', () async {
      for (final MapEntry(key: category, value: level) in kHookApiLevels.entries) {
        await refused(
          (m) => {
            ...m,
            'api': level - 1,
            'hooks': [category],
          },
          saying: 'needs extension API $level',
        );
        expect(
          (await store().inspect(
            rebuilt(
              (m) => {
                ...m,
                'api': level,
                'hooks': [category],
              },
            ),
          )).key,
          'ki2d-my-clock',
          reason: category,
        );
      }
    });

    test('sockets and protocols its api is too old for', () async {
      await refused(
        (m) => {
          ...m,
          'api': kWebSocketsApiLevel - 1,
          'webSockets': ['example.org'],
        },
        saying: 'needs extension API $kWebSocketsApiLevel',
      );
      await refused(
        (m) => {
          ...m,
          'api': kLocalDomainsApiLevel - 1,
          'domains': ['local'],
        },
        saying: 'needs extension API $kLocalDomainsApiLevel',
      );
      await refused(
        (m) => {
          ...m,
          'api': kProtocolsApiLevel - 1,
          'protocols': {
            'n1mm': ['listen'],
          },
        },
        saying: 'needs extension API $kProtocolsApiLevel',
      );
      await refused(
        (m) => {
          ...m,
          'api': kProtocolApiLevels['hdxip']! - 1,
          'protocols': {
            'hdxip': ['listen'],
          },
        },
        saying: 'needs extension API ${kProtocolApiLevels['hdxip']}',
      );
    });

    test('no version', () async {
      // What sets a bundle that will not evaluate aside, and what a
      // revocation names: with none, it could be neither.
      await refused((m) => {...m}..remove('version'), saying: 'no version');
      await refused((m) => {...m, 'version': '  '}, saying: 'no version');
    });

    test('a field the app would fail to read once it was installed', () async {
      for (final bad in <Map<String, dynamic>>[
        {'hooks': 'lookup'},
        {
          'hooks': ['lookup', 7],
        },
        {
          'keywords': [1],
        },
        {'requiresRadioRaw': 'yes'},
        {
          'translations': {'es': 'hola'},
        },
      ]) {
        await refused((m) => {...m, ...bad}, saying: 'cannot read');
      }
    });

    test('the levels are the packer\'s and the kernel\'s', () {
      // One table in three languages. The packer refuses a manifest, the door
      // refuses the same one unpacked, and the kernel refuses the hook a
      // manifest left unlisted: apart, a bundle is refused by one and run by
      // another.
      final packer = File('../extensions/tools/h2kext.mjs').readAsStringSync();
      int constant(String name) => int.parse(RegExp('export const $name = (\\d+)').firstMatch(packer)!.group(1)!);
      expect(kGrantApiLevels, {
        'requiresClusterRead': constant('CLUSTER_API_VERSION'),
        'requiresClusterSpot': constant('CLUSTER_API_VERSION'),
        'requiresClusterCommand': constant('CLUSTER_API_VERSION'),
        'requiresRadioRaw': constant('RADIO_RAW_API_VERSION'),
        'requiresDraftWrite': constant('DRAFT_WRITE_API_VERSION'),
        'requiresLayoutControl': constant('LAYOUT_CONTROL_API_VERSION'),
        'requiresCapture': constant('CAPTURE_API_VERSION'),
        'requiresThemeControl': constant('THEME_CONTROL_API_VERSION'),
        'requiresLogWrite': constant('LOG_WRITE_API_VERSION'),
      });
      expect(kHookApiLevels, {
        'chasing': constant('CHASING_API_VERSION'),
        'cluster': constant('CLUSTER_API_VERSION'),
        'assistant': constant('ASSISTANT_API_VERSION'),
        'integration': constant('INTEGRATION_API_VERSION'),
        'import': constant('IMPORT_API_VERSION'),
        'themes': constant('THEMES_API_VERSION'),
      });
      expect(kWebSocketsApiLevel, constant('WEB_SOCKETS_API_VERSION'));
      expect(kLocalDomainsApiLevel, constant('LOCAL_DOMAINS_API_VERSION'));
      expect(kProtocolsApiLevel, constant('PROTOCOLS_API_VERSION'));
      expect(RegExp(r'PROTOCOL_API_VERSIONS = Object\.freeze\(\{ hdxip: (\d+) \}\)').firstMatch(packer)!.group(1), '${kProtocolApiLevels['hdxip']}');

      final kernel = File('../extensions/sdk/src/hookLevels.ts').readAsStringSync();
      final table = kernel.substring(kernel.indexOf('HOOK_CATEGORY_API_LEVELS = {'), kernel.indexOf('} as const'));
      expect({for (final m in RegExp(r'^\s+(\w+): (\d+),$', multiLine: true).allMatches(table)) m.group(1)!: int.parse(m.group(2)!)}, kHookApiLevels);
    });
  });

  group('a bundle far larger than an extension is refused', () {
    test('a file past what any download may weigh', () async {
      // Refused for its size before it is read as a zip: a download is capped
      // as it arrives, and a file is whatever the operator was handed.
      final bytes = Uint8List(kMaxDownloadBytes + 1)..setRange(0, 4, [0x50, 0x4B, 0x03, 0x04]);
      await expectLater(store().inspect(bytes), throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.tooLarge)));
    });

    test('too many entries', () async {
      final archive = ZipDecoder().decodeBytes(fixture);
      final out = Archive();
      for (final f in archive.files) {
        out.addFile(f);
      }
      for (var i = 0; i < kMaxEntries + 1; i++) {
        final bytes = utf8.encode('x');
        out.addFile(ArchiveFile('assets/f$i.txt', bytes.length, bytes));
      }
      // Decided before anything is written, and before the operator is asked
      // to approve something whose size nobody has looked at.
      await expectLater(store().inspect(ZipEncoder().encode(out)), throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.tooLarge)));
    });
  });

  test('a bundle carrying a field only its author can fix still installs', () async {
    // `enabledByDefault` and the retired `geo` are refused by the packer and
    // by the catalog, which is where an AUTHOR learns. Refusing them here
    // tells the operator instead, who can do nothing about a published
    // manifest but go without an extension that would have worked — and
    // every bundle published before those rules existed carries one.
    //
    // Neither costs them anything: `list` overrides `enabledByDefault`, and
    // `geo` is simply not read.
    await expectLater(store().inspect(rebuilt((m) => {...m, 'enabledByDefault': false})), completes);
    await expectLater(
      store().inspect(
        rebuilt(
          (m) => {
            ...m,
            'geo': {
              'countries': ['us'],
            },
          },
        ),
      ),
      completes,
    );
  });

  test('a bundle gating on an app experiment is refused at install', () async {
    // The packer refuses it too, but its own header calls that a guardrail
    // rather than a gate. Installed, it would report success and then never
    // load — permanently invisible, with nothing in the UI to explain it.
    await expectLater(
      store().inspect(
        rebuilt(
          (m) => {
            ...m,
            'experiments': ['nope'],
          },
        ),
      ),
      throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.malformed)),
    );
  });

  test('an installed bundle whose shared dependency the app outgrew is dropped', () async {
    final s = store();
    await s.install(await s.inspect(fixture));

    // Re-validated on every read, not just at install: an app update can raise
    // a library's major, and refusing at the door is the whole point of
    // declaring ranges — otherwise it loads and dies inside a hook.
    final later = InstalledExtensions(
      builtInKeys: () => const {},
      hostSharedModules: const {'i18next': '24.0.0'},
      storage: FileBundleStorage(root: root),
    );
    expect(await later.list(), isEmpty);
  });

  group('version ranges', () {
    test('npm-style carets mean what an extension author expects', () {
      expect(InstalledExtensions.satisfies('23.11.5', '^23.0.0'), isTrue);
      expect(InstalledExtensions.satisfies('23.11.5', '^24.0.0'), isFalse);
      expect(InstalledExtensions.satisfies('1.0.2', '>=1.0.0 <2.0.0'), isTrue);
    });

    test('a range nobody can parse is refused, not waved through', () {
      // "I could not tell" must never read as "go ahead".
      expect(InstalledExtensions.satisfies('1.0.0', 'whatever'), isFalse);
    });

    test('an unparseable range is reported as malformed, not as a version mismatch', () async {
      // Telling an author their version is wrong, when the fault is the range
      // they wrote, sends them to inspect the one thing that is fine.
      await expectLater(
        store().inspect(
          rebuilt(
            (m) => {
              ...m,
              'sharedDependencies': {'i18next': 'not-a-range'},
            },
          ),
        ),
        throwsA(isA<BundleException>().having((e) => e.reason, 'reason', BundleRejection.malformed)),
      );
    });
  });

  group('the loader offers installed extensions alongside the app\'s own', () {
    /// The shape `assets/extensions/index.json` has, so this exercises the
    /// real merge rather than a stand-in for it.
    Map<String, dynamic> assetIndex() => {
      'kernel': 'kernel.js',
      'sharedModules': {'i18next': '23.11.5'},
      'extensions': [
        {'key': 'pota', 'file': 'pota.js', 'core': false, 'name': 'Parks on the Air', 'category': 'activity'},
      ],
    };

    test('an installed extension joins the list, carrying its provenance', () async {
      final s = store();
      await s.install(await s.inspect(fixture));
      final service = ExtensionService()..debugInstalledStore = s;

      final available = await service.loadAvailableExtensions(index: assetIndex());

      expect(available.map((i) => i.key), ['pota', 'ki2d-my-clock']);
      // Provenance is what withholds build secrets — an installed entry that
      // arrived flagged as an asset would be handed SOTA_*-shaped credentials
      // by nothing more than calling itself the right thing.
      expect(available.firstWhere((i) => i.key == 'ki2d-my-clock').source, ExtensionSource.installed);
      expect(available.firstWhere((i) => i.key == 'pota').source, ExtensionSource.asset);
    });

    test('a store that cannot be read costs only the installed extensions', () async {
      final service = ExtensionService()
        ..debugInstalledStore = InstalledExtensions(
          builtInKeys: () => const {},
          hostSharedModules: const {},
          // A path that is a FILE, so listing it throws rather than returning
          // nothing — the difference between "none installed" and "the store
          // is broken", which must not take the app's own extensions down.
          storage: FileBundleStorage(root: Directory(p.join(root.path, 'not-a-directory'))),
        );
      File(p.join(root.path, 'not-a-directory')).writeAsStringSync('');

      final available = await service.loadAvailableExtensions(index: assetIndex());

      expect(available.map((i) => i.key), ['pota']);
    });
  });
}
