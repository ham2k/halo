// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// `getChecklist` hands an extension a chasing program's checklist as the
// claims table keeps it — and nothing short of one the app vouches for, since
// an extension trusting a partial table would show the operator less than
// they worked.

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:ham2k_logger/services/chase_service.dart';
import 'package:ham2k_logger/services/checklists_for_extensions.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/halo_test_support.dart';

/// A bundle whose `read` answers what `ctx.getChecklist` handed it, or that
/// the context has no such call.
const _probe = '''
(function () {
'use strict'
__halo.defineExtension({
  key: 'dev-checklist',
  name: 'Checklist probe',
  version: '0.0.1',
  onActivation: function (api) {
    api.registerHook('bench', { key: 'dev-checklist', hook: {
      read: async function (args, ctx) {
        if (typeof ctx.getChecklist !== 'function') return 'absent'
        return { slots: await ctx.getChecklist(args) }
      },
    }})
  },
})
})()
''';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('the reader', () {
    late HaLoDatabase db;
    late ClaimsRepository claims;
    late SettingsService settings;
    late ChaseService chase;
    late Map<String, int> built;
    late ExtensionChecklistReader reader;

    Map<String, dynamic> program(String key, {required int version, required String editions}) => {
      'key': key,
      'ok': true,
      'value': {'label': key, 'version': version, 'editions': editions},
    };

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      settings = SettingsService(await SharedPreferences.getInstance(), secureStorage: FakeSecureStorage());
      await settings.setExperimentEnabled('chase', true);
      db = HaLoDatabase(NativeDatabase.memory());
      claims = ClaimsRepository(db);
      final extensions = ExtensionServiceWithFakeHost(
        FakeExtensionHost({
          'chasing:*:program': [
            program('gifts', version: 2, editions: 'annual'),
            program('parties', version: 1, editions: 'event'),
            program('logbook', version: 1, editions: 'lifetime'),
          ],
        }),
      );
      chase = ChaseService(extensions: extensions, claims: claims, qsos: QsosRepository(db), settings: settings, changeDebounce: Duration.zero);
      await Future<void>.delayed(Duration.zero);
      built = {'gifts': 2, 'parties': 1, 'logbook': 1};
      reader = ExtensionChecklistReader(chase: chase, claims: claims, builtVersions: () => built);
    });

    tearDown(() async {
      chase.dispose();
      await db.close();
    });

    Future<void> claim(String holder, String ref, {String? band, String level = 'worked', String edition = '', String qso = 'q'}) => claims.applyUpgrades([
      StoredClaim.fromQso(
        program: edition == 'party' ? 'parties' : 'gifts',
        version: 2,
        claim: QsoClaim.tryParse({'holder': holder, 'ref': ref, 'band': band, 'mode': null, 'level': level, 'edition': edition})!,
        qso: '$qso-$holder-$ref-$band-$level',
        atMillis: 1,
      ),
    ]);

    test('answers the best claim on each slot, by holder, in the current edition unless told another', () async {
      final year = '${nowUtc().year}';
      await claim('W2R', 'W2R', band: '20m', edition: year);
      await claim('W2R', 'W2R', band: '20m', edition: year, level: 'confirmed', qso: 'later');
      await claim('KI2D', 'N2A', edition: year);
      await claim('KI2D', 'N2A', edition: '2025');

      final all = await reader.read({'program': 'gifts'});
      expect(
        all,
        unorderedEquals([
          {'holder': 'W2R', 'ref': 'W2R', 'band': '20m', 'mode': null, 'level': 'confirmed'},
          {'holder': 'KI2D', 'ref': 'N2A', 'band': null, 'mode': null, 'level': 'worked'},
        ]),
        reason: 'the slot W2R confirmed is one slot, at its best level; last year is another checklist',
      );
      expect(await reader.read({'program': 'gifts', 'holder': 'KI2D'}), [
        {'holder': 'KI2D', 'ref': 'N2A', 'band': null, 'mode': null, 'level': 'worked'},
      ]);
      expect(await reader.read({'program': 'gifts', 'holder': 'KI2D', 'edition': '2025'}), hasLength(1));
    });

    // Each null is a table the reader cannot trust to be the whole log: the
    // extension then counts the log itself and shows what was really worked.
    test('answers null where the app vouches for no checklist', () async {
      await claim('KI2D', 'N2A', edition: '${nowUtc().year}');
      expect(await reader.read({'program': 'gifts'}), hasLength(1));

      built = {'gifts': 1};
      expect(await reader.read({'program': 'gifts'}), isNull, reason: 'built by an older version of the program, which may claim differently');
      built = {};
      expect(await reader.read({'program': 'gifts'}), isNull, reason: 'not built from the whole log yet');
      built = {'gifts': 2};
      expect(await reader.read({'program': 'no-such-program'}), isNull);

      await settings.setExperimentEnabled('chase', false);
      expect(await reader.read({'program': 'gifts'}), isNull, reason: 'claims stop being kept current with chasing off');
    });

    test('refuses an event program with no edition, and a call without a program, naming what it wanted', () async {
      await expectLater(
        reader.read({'program': 'parties'}),
        throwsA(isA<ExtensionHostException>().having((error) => error.toString(), 'message', contains('edition'))),
      );
      expect(await reader.read({'program': 'parties', 'edition': 'party'}), isEmpty);
      await expectLater(
        reader.read({'program': 42}),
        throwsA(isA<ExtensionHostException>().having((error) => error.toString(), 'message', contains('program'))),
      );
    });

    // An empty answer reads as "nothing worked": an edition the program can
    // never have is the extension's mistake, said as one.
    test('refuses an edition the program cannot have', () async {
      expect(await reader.read({'program': 'logbook'}), isEmpty);
      await expectLater(reader.read({'program': 'logbook', 'edition': '2026'}), throwsA(isA<ExtensionHostException>()));
      await expectLater(reader.read({'program': 'gifts', 'edition': 'party'}), throwsA(isA<ExtensionHostException>()));
      expect(await reader.read({'program': 'gifts', 'edition': '2025'}), isEmpty);
    });
  });

  group('the host call', () {
    // A harness answering null to anything would pass an extension's
    // malformed call in its tests, for the app to refuse it.
    test('answers null on a host that keeps no checklists, to a call the app would answer', () async {
      expect(await ExtensionService().debugHandleHostCall('getChecklist', {'program': 'gifts'}), isNull);
      await expectLater(ExtensionService().debugHandleHostCall('getChecklist', {'edition': 2026}), throwsA(isA<ExtensionHostException>()));
    });

    test('reaches an extension through ctx.getChecklist, its options as given', () async {
      final runtime = ExtensionService();
      await makeHaLoServices(extensions: runtime);
      Map<String, dynamic>? asked;
      runtime.onGetChecklist = (params) async {
        asked = params;
        return [
          {'holder': 'KI2D', 'ref': 'W2R', 'band': null, 'mode': null, 'level': 'worked'},
        ];
      };
      await startWithShippedExtensions(runtime);
      await runtime.host!.reloadBundle(ExtensionBundle(key: 'dev-checklist', source: _probe, api: 35));

      final read = await runtime.host!.invokeHook('bench', key: 'dev-checklist', method: 'read', args: {'program': 'ki2d-12-days', 'edition': '2026'});
      expect(read, {
        'slots': [
          {'holder': 'KI2D', 'ref': 'W2R', 'band': null, 'mode': null, 'level': 'worked'},
        ],
      });
      expect(asked, containsPair('program', 'ki2d-12-days'));
      expect(asked, containsPair('edition', '2026'));
      expect(asked, isNot(contains('holder')), reason: 'left out, it means every holder');
    });
  });
}
