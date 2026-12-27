// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The `onUpgrade` path in database.dart, which until this file had never been
// executed by anything. Every other test builds a fresh in-memory database, so
// they all take `onCreate` — on the one path that carries an operator's
// existing log, which is their data of record, and where a mistake is silent.
//
// HOW THE OLD SCHEMAS ARE BUILT. drift's schema tooling wants a
// `drift_schemas/*.json` dump per historical version and this project has
// none. Each old schema is instead derived by UNDOING the migration steps from
// a fresh current database: drop `sequences` for v4, drop the two
// `updatedAtMillis` columns for v3, and so on.
//
// KNOW WHAT THAT CANNOT CATCH. The fixture is built by `onCreate`, so it is
// derived from the same declarations the migration is checked against. A
// column or index added to a table WITHOUT a matching `schemaVersion` bump
// therefore appears in the fixture too, survives untouched, and matches — the
// most common drift mistake is invisible to the upgrade tests by construction.
// `the current schema matches its golden snapshot` at the bottom is what
// covers that instead: the snapshot is a committed artifact rather than a
// re-derivation, so changing a table without updating it fails loudly and the
// author has to decide whether a version bump is owed.
//
// The v1 endpoint is verified against the real thing — the tables at 9f0885cf
// (`packages/polo_core/lib/src/db/database.dart`, before the HaLo rename) are
// current-minus-`updatedAtMillis`, column for column, including the
// `qsos_operation_start` index.

import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show Variable;
import 'package:drift/native.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:test/test.dart';

/// What each version added, newest first — the inverse of `onUpgrade`.
/// Undoing an entry takes a database from that version down to the one below.
///
/// Every version from 2 up must appear, which the first test asserts: a
/// missing entry would leave the newest addition in the fixture, and drift's
/// `createTable` is `CREATE TABLE IF NOT EXISTS`, so that step would silently
/// no-op instead of being exercised.
const _undoToGetPreviousVersion = <int, List<String>>{
  33: [
    'DROP TABLE peer_guests',
    'CREATE TABLE "peer_trust" ("peer_device_id" TEXT NOT NULL, "name" TEXT NOT NULL, "paired_at_millis" INTEGER NOT NULL, '
        '"last_seen_at_millis" INTEGER NULL, PRIMARY KEY ("peer_device_id"))',
  ],
  32: [
    'DROP TRIGGER operations_local_seq_insert',
    'DROP TRIGGER operations_local_seq_update',
    'DROP TRIGGER qsos_local_seq_insert',
    'DROP TRIGGER qsos_local_seq_update',
    'DROP INDEX qsos_operation_local_seq',
    'DROP TABLE local_stamps',
    'ALTER TABLE operations DROP COLUMN local_seq',
    'ALTER TABLE qsos DROP COLUMN local_seq',
  ],
  // Undoing a REWRITTEN trigger means putting v30's `OR REPLACE` shape back,
  // not dropping it: v30 had both triggers.
  31: [
    'DROP TRIGGER qsos_external_ids_insert',
    'DROP TRIGGER qsos_external_ids_update',
    'CREATE TRIGGER qsos_external_ids_insert AFTER INSERT ON qsos BEGIN INSERT OR REPLACE INTO external_ids (service, external_id, qso, record_key) SELECT CASE WHEN instr(t.key, \':\') > 0 THEN substr(t.key, 1, instr(t.key, \':\') - 1) ELSE t.key END, CAST(json_extract(t.value, \'\$.id\') AS TEXT), NEW.uuid, t.key FROM json_each(CASE WHEN json_valid(NEW.data) THEN NEW.data ELSE \'{}\' END, \'\$.transfer\') AS t WHERE t.type = \'object\' AND json_type(t.value, \'\$.id\') IN (\'text\', \'integer\') AND CAST(json_extract(t.value, \'\$.id\') AS TEXT) <> \'\'; END',
    'CREATE TRIGGER qsos_external_ids_update AFTER UPDATE OF data ON qsos BEGIN INSERT OR REPLACE INTO external_ids (service, external_id, qso, record_key) SELECT CASE WHEN instr(t.key, \':\') > 0 THEN substr(t.key, 1, instr(t.key, \':\') - 1) ELSE t.key END, CAST(json_extract(t.value, \'\$.id\') AS TEXT), NEW.uuid, t.key FROM json_each(CASE WHEN json_valid(NEW.data) THEN NEW.data ELSE \'{}\' END, \'\$.transfer\') AS t WHERE t.type = \'object\' AND json_type(t.value, \'\$.id\') IN (\'text\', \'integer\') AND CAST(json_extract(t.value, \'\$.id\') AS TEXT) <> \'\'; END',
  ],
  30: ['DROP TABLE drafts'],
  29: ['DROP TABLE shared_recoveries'],
  28: ['DROP TABLE pending_import_copies'],
  27: ['DROP INDEX qsos_our_call_start'],
  26: ['ALTER TABLE shared_operations DROP COLUMN pending_sharing'],
  25: ['ALTER TABLE import_files DROP COLUMN operation'],
  24: [
    'DROP INDEX import_files_sha256',
    'ALTER TABLE import_files ADD COLUMN header_raw BLOB NULL',
    'ALTER TABLE import_files ADD COLUMN trailer_raw BLOB NULL',
    'CREATE TABLE "import_records" ("uuid" TEXT NOT NULL, "sha256" TEXT NOT NULL, "raw" BLOB NULL, "file" TEXT NOT NULL, '
        '"position" INTEGER NOT NULL, "logger_key" TEXT NULL, "qso" TEXT NULL, "refused" TEXT NULL, '
        '"deleted" INTEGER NOT NULL DEFAULT 0 CHECK ("deleted" IN (0, 1)), "synced" INTEGER NOT NULL DEFAULT 0 CHECK ("synced" IN (0, 1)), '
        '"updated_at_millis" INTEGER NULL, PRIMARY KEY ("uuid"))',
    'CREATE INDEX import_records_logger_key ON import_records (logger_key)',
    'CREATE INDEX import_records_qso ON import_records (qso)',
  ],
  23: ['DROP TABLE shared_members', 'DROP TABLE shared_operations'],
  22: ['DROP TRIGGER qsos_external_ids_update', 'DROP TRIGGER qsos_external_ids_insert', 'DROP TABLE external_ids'],
  21: [
    'DROP INDEX qsos_their_call_matched_start',
    'DROP INDEX import_records_qso',
    'DROP INDEX import_records_logger_key',
    'DROP TABLE import_records',
    'DROP TABLE import_files',
  ],
  20: ['DROP TABLE review_sets'],
  19: ['ALTER TABLE inbound_captures DROP COLUMN sender'],
  18: ['ALTER TABLE operations DROP COLUMN status'],
  17: ['DROP INDEX qsos_operation_counters', 'DROP INDEX qsos_synced_start'],
  16: ['DROP INDEX qsos_their_call_start'],
  15: ['DROP INDEX claims_qso', 'DROP INDEX claims_checklist', 'DROP TABLE claims'],
  // v14 changed no schema entities either — it reconciles the two halves of
  // the locations already stored (`_repairStatedLocations`).
  14: [],
  // Undoing a WIDENED index means putting the narrow one back, not dropping
  // it: v12 had an index of this name, just with two fewer columns. A bare
  // drop here would leave the fixture without it and the upgrade would then
  // be checked against a shape no released build ever had.
  13: [
    'DROP INDEX peer_events_operation_record',
    'DROP INDEX peer_events_operation_seq',
    'CREATE INDEX peer_events_operation_seq ON peer_events (operation_uuid, seq)',
  ],
  12: ['DROP TABLE peer_trust'],
  11: ['DROP INDEX peer_events_operation_seq', 'DROP TABLE peer_events', 'DROP TABLE peer_cursors'],
  10: ['DROP INDEX inbound_captures_dedupe_key'],
  9: ['DROP TABLE inbound_captures'],
  8: ['ALTER TABLE operations DROP COLUMN purged_locally'],
  7: ['ALTER TABLE operations DROP COLUMN purged', 'ALTER TABLE qsos DROP COLUMN purged'],
  // v6 changed no schema entities — it backfills revision stamps — so there is
  // nothing to undo. The entry exists so the coverage check passes, and to
  // record that the version was considered.
  6: [],
  5: ['DROP TABLE sequences'],
  4: ['ALTER TABLE operations DROP COLUMN updated_at_millis', 'ALTER TABLE qsos DROP COLUMN updated_at_millis'],
  3: ['DROP TABLE lookups'],
  2: ['DROP TABLE operations_backup', 'DROP TABLE qsos_backup'],
};

/// The newest version `every supported upgrade path` starts a fixture from.
/// A literal, unlike every other version reference here, because that group
/// builds its tests while the file is being declared — before `setUpAll` has
/// read `schemaVersion` into `currentVersion`. `the upgrade-path loop reaches
/// the newest version` is what keeps the two in step.
const _highestUpgradeFrom = 32;

/// The schema every fresh install must produce. Regenerate with
/// `dart run tool/dump_schema.dart` after a deliberate schema change — and ask
/// whether `schemaVersion` and a migration step are owed along with it.
final _goldenSchemaFile = File('test/golden/schema.sql');

void main() {
  late Directory tempDir;
  late int currentVersion;

  setUpAll(() async {
    // Read from the database rather than hardcoding: a literal here would
    // leave the newest migration step untested the moment someone bumps the
    // version, which is exactly what this file exists to prevent.
    final probe = HaLoDatabase(NativeDatabase.memory());
    currentVersion = probe.schemaVersion;
    await probe.close();
  });

  setUp(() => tempDir = Directory.systemTemp.createTempSync('halo_migration_test'));
  tearDown(() {
    // Guarded so a setUp failure surfaces as itself rather than as a deletion
    // error against a path that was never created.
    if (tempDir.existsSync()) tempDir.deleteSync(recursive: true);
  });

  File dbFile([String name = 'db']) => File('${tempDir.path}/$name.sqlite');

  /// A database file at [version], with [whileAtOldVersion] applied before it
  /// is closed — i.e. while the schema really is the old one.
  Future<void> createAtVersion(File file, int version, {Future<void> Function(HaLoDatabase db)? whileAtOldVersion}) async {
    final db = HaLoDatabase(NativeDatabase(file));
    try {
      // Any statement forces drift to open the file and run `onCreate`, which
      // builds the CURRENT schema — the starting point we then walk backwards.
      // Awaiting it also lets drift's own `user_version` write land before the
      // one below overwrites it.
      await db.customStatement('SELECT 1');

      for (var v = currentVersion; v > version; v--) {
        for (final statement in _undoToGetPreviousVersion[v]!) {
          await db.customStatement(statement);
        }
      }
      await db.customStatement('PRAGMA user_version = $version');
      if (whileAtOldVersion != null) await whileAtOldVersion(db);
    } finally {
      // Not optional: the undo statements above are the ones this file is
      // designed to see fail, and a leaked handle turns that clear failure
      // into a teardown error about deleting an open file.
      await db.close();
    }
  }

  /// `sqlite_master` for the entities drift manages, normalized so two
  /// databases differing only in whitespace compare equal.
  Future<List<String>> schemaOf(HaLoDatabase db) async {
    final rows = await db
        .customSelect(
          "SELECT sql FROM sqlite_master "
          "WHERE sql IS NOT NULL AND name NOT LIKE 'sqlite_%' ORDER BY name",
        )
        .get();
    final schema = rows.map((r) => r.read<String>('sql').replaceAll(RegExp(r'\s+'), ' ').trim()).toList();
    // Without this the comparison silently vacates if the query ever returns
    // nothing: `expect([], [])` passes.
    expect(schema, isNotEmpty, reason: 'sqlite_master query returned no entities at all');
    return schema;
  }

  Future<int> userVersionOf(HaLoDatabase db) async => (await db.customSelect('PRAGMA user_version').getSingle()).read<int>('user_version');

  /// An operator's log as it would actually be on disk. Values are BOUND, not
  /// interpolated — `jsonEncode` escapes `"` and `\` but not `'`, so an
  /// apostrophe in a fixture value (`Field Day '26`, seeded below on purpose)
  /// would otherwise break every test using this seed with a SQL syntax error
  /// naming a token rather than the value.
  ///
  /// Raw SQL rather than the repositories because the Dart API only knows the
  /// CURRENT schema, and these rows have to be written in the shape of the
  /// version under test.
  Future<void> seedOperatorLog(HaLoDatabase db, {required bool hasStampColumn}) async {
    final stampColumn = hasStampColumn ? ', updated_at_millis' : '';
    final stampValue = hasStampColumn ? ', ?' : '';

    await db.customStatement(
      'INSERT INTO operations (uuid, data, local_data, start_at_millis_min, '
      'start_at_millis_max, qso_count, deleted, synced$stampColumn) '
      'VALUES (?, ?, ?, ?, ?, ?, ?, ?$stampValue)',
      [
        'op-1',
        jsonEncode({'stationCall': 'KI2D', 'userTitle': "Field Day '26"}),
        jsonEncode({'lastPane': 'log'}),
        1780000000000,
        1780003600000,
        2,
        0,
        1,
        if (hasStampColumn) 1780003600000,
      ],
    );
    // Deliberately NULL in local_data and both bounds: a rebuild that landed
    // NOT NULL DEFAULT '' on local_data would make every operation read throw
    // FormatException from jsonDecode(''), i.e. the app would not open at all.
    await db.customStatement(
      'INSERT INTO operations (uuid, data, local_data, start_at_millis_min, '
      'start_at_millis_max, qso_count, deleted, synced$stampColumn) '
      'VALUES (?, ?, NULL, NULL, NULL, ?, ?, ?$stampValue)',
      [
        'op-deleted',
        jsonEncode({'stationCall': 'KI2D', 'userTitle': 'Scratch'}),
        1,
        1,
        0,
        if (hasStampColumn) null,
      ],
    );

    Future<void> qso(String uuid, String call, String band, String mode, int at, {int deleted = 0, int synced = 0, String operation = 'op-1', int? stamp}) {
      return db.customStatement(
        'INSERT INTO qsos (uuid, operation, our_call, their_call, band, mode, '
        'start_at_millis, data, deleted, synced, score_cache$stampColumn) '
        'VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NULL$stampValue)',
        [
          uuid,
          operation,
          'KI2D',
          call,
          band,
          mode,
          at,
          jsonEncode({
            'their': {'call': call},
            'updatedAtMillis': ?stamp,
          }),
          deleted,
          synced,
          if (hasStampColumn) stamp,
        ],
      );
    }

    await qso('qso-1', 'W1AW', '20m', 'SSB', 1780000000000, synced: 1, stamp: 1780000000000);
    await qso('qso-2', 'K1ABC', '40m', 'CW', 1780003600000);
    await qso('qso-deleted', 'N0PE', '20m', 'FT8', 1780001000000, deleted: 1);
    // Under the soft-deleted operation, so the operations-to-QSOs relationship
    // is represented on a migrated database.
    await qso('qso-orphan', 'VK3ABC', '15m', 'SSB', 1780002000000, operation: 'op-deleted');
  }

  group('the fixtures themselves', () {
    test('the undo map covers every version, so no step goes unexercised', () {
      // The failure this guards is silent: a missing entry leaves the newest
      // addition in the fixture, and `createTable` is CREATE TABLE IF NOT
      // EXISTS, so the step no-ops rather than erroring and the whole file
      // goes green having tested nothing about it.
      expect(
        _undoToGetPreviousVersion.keys.toSet(),
        {for (var v = 2; v <= currentVersion; v++) v},
        reason:
            'schemaVersion is $currentVersion — add the matching undo entry '
            '(an empty list if that version changed no schema entities)',
      );
    });

    test('the upgrade-path loop reaches the newest version', () {
      // Same silent failure as the undo map above, from the other side: a
      // version bump that leaves this literal behind stops building the test
      // that upgrades FROM the version just superseded — so the newest step
      // is exercised from nothing, and the file goes green anyway.
      expect(
        _highestUpgradeFrom,
        currentVersion - 1,
        reason:
            'schemaVersion is $currentVersion — _highestUpgradeFrom must be '
            '${currentVersion - 1} or the newest upgrade path builds no test',
      );
    });

    test('walking back really does reach each version', () async {
      for (var version = 1; version < currentVersion; version++) {
        // Asserted before the file is closed: reopening is what triggers the
        // upgrade, so every table would be back by then.
        await createAtVersion(
          dbFile('undo_v$version'),
          version,
          whileAtOldVersion: (db) async {
            expect(await userVersionOf(db), version, reason: 'v$version stamp');

            final tables =
                (await db
                        .customSelect(
                          "SELECT name FROM sqlite_master WHERE type = 'table' "
                          "AND name NOT LIKE 'sqlite_%' ORDER BY name",
                        )
                        .get())
                    .map((r) => r.read<String>('name'))
                    .toSet();

            expect(tables.contains('operations'), isTrue, reason: 'v$version');
            expect(tables.contains('qsos'), isTrue, reason: 'v$version');
            expect(tables.contains('operations_backup'), version >= 2, reason: 'v$version backups');
            expect(tables.contains('qsos_backup'), version >= 2, reason: 'v$version backups');
            expect(tables.contains('lookups'), version >= 3, reason: 'v$version lookups');
            expect(tables.contains('sequences'), version >= 5, reason: 'v$version sequences');
            expect(tables.contains('inbound_captures'), version >= 9, reason: 'v$version inbound_captures');
            expect(tables.contains('peer_events'), version >= 11, reason: 'v$version peer_events');
            expect(tables.contains('peer_cursors'), version >= 11, reason: 'v$version peer_cursors');
            expect(tables.contains('peer_trust'), version >= 12 && version < 33, reason: 'v$version peer_trust');

            for (final table in ['operations', 'qsos']) {
              final columns = (await db.customSelect('PRAGMA table_info($table)').get()).map((r) => r.read<String>('name')).toSet();
              expect(columns.contains('updated_at_millis'), version >= 4, reason: 'v$version $table stamps');
            }

            // Indexes too, and by definition — because one of them CHANGED
            // shape rather than appearing. An undo that drops the current
            // `peer_events_operation_seq` without putting the narrow one back
            // leaves a fixture no released build ever wrote, and the upgrade
            // under test then has nothing to convert.
            final indexes = {
              for (final r
                  in await db
                      .customSelect(
                        "SELECT name, sql FROM sqlite_master WHERE type = 'index' "
                        "AND sql IS NOT NULL AND name NOT LIKE 'sqlite_%'",
                      )
                      .get())
                r.read<String>('name'): r.read<String>('sql').replaceAll(RegExp(r'\s+'), ' ').trim(),
            };
            expect(indexes.containsKey('inbound_captures_dedupe_key'), version >= 10, reason: 'v$version dedupe index');
            expect(indexes.containsKey('peer_events_operation_record'), version >= 13, reason: 'v$version prune index');
            expect(indexes.containsKey('qsos_their_call_start'), version >= 16, reason: 'v$version call history index');
            if (version >= 11) {
              expect(
                indexes['peer_events_operation_seq'],
                version >= 13
                    ? 'CREATE INDEX peer_events_operation_seq ON peer_events '
                          '(operation_uuid, seq, record_uuid, updated_at_millis)'
                    : 'CREATE INDEX peer_events_operation_seq ON peer_events (operation_uuid, seq)',
                reason: 'v$version outbox index shape',
              );
            }
          },
        );
      }
    });
  });

  group('every supported upgrade path', () {
    for (var from = 1; from <= _highestUpgradeFrom; from++) {
      test('v$from keeps the operator\'s log intact', () async {
        final file = dbFile();
        await createAtVersion(file, from, whileAtOldVersion: (db) => seedOperatorLog(db, hasStampColumn: from >= 4));

        final db = HaLoDatabase(NativeDatabase(file));
        addTearDown(db.close);

        expect(await userVersionOf(db), currentVersion, reason: 'the upgrade must land on the current version');

        final ops = await db.customSelect('SELECT * FROM operations ORDER BY uuid').get();
        expect(ops.map((r) => r.read<String>('uuid')), ['op-1', 'op-deleted']);
        expect(jsonDecode(ops.first.read<String>('data')), {'stationCall': 'KI2D', 'userTitle': "Field Day '26"});
        expect(jsonDecode(ops.first.read<String>('local_data')), {'lastPane': 'log'});
        expect(ops.first.read<int>('qso_count'), 2);
        // Soft deletes and dirty flags drive sync; losing either silently
        // resurrects deleted rows or re-uploads settled ones.
        expect(ops.last.read<bool>('deleted'), isTrue);
        expect(ops.first.read<bool>('synced'), isTrue);
        expect(ops.last.read<bool>('synced'), isFalse);
        // NULLs must stay NULL — see the seed's comment.
        expect(ops.last.read<String?>('local_data'), isNull);
        expect(ops.last.read<int?>('start_at_millis_min'), isNull);
        expect(ops.last.read<int?>('start_at_millis_max'), isNull);
        expect(ops.first.read<int>('start_at_millis_min'), 1780000000000);
        expect(ops.first.read<int>('start_at_millis_max'), 1780003600000);

        final qsos = await db.customSelect('SELECT * FROM qsos ORDER BY uuid').get();
        expect(qsos.map((r) => r.read<String>('uuid')), ['qso-1', 'qso-2', 'qso-deleted', 'qso-orphan']);
        final first = qsos.first;
        expect(jsonDecode(first.read<String>('data'))['their'], {'call': 'W1AW'});
        // The only column linking a QSO to its operation, and there is no
        // foreign key anywhere to catch a migration that blanked it.
        expect(qsos.map((r) => r.read<String>('operation')), ['op-1', 'op-1', 'op-1', 'op-deleted']);
        expect(first.read<String>('our_call'), 'KI2D');
        expect(first.read<String>('their_call'), 'W1AW');
        expect(first.read<String>('band'), '20m');
        expect(first.read<String>('mode'), 'SSB');
        expect(first.read<int>('start_at_millis'), 1780000000000);
        expect(first.read<String?>('score_cache'), isNull);
        expect(first.read<bool>('synced'), isTrue);
        expect(qsos[1].read<bool>('synced'), isFalse);
        expect(qsos[2].read<bool>('deleted'), isTrue);
      });

      test('v$from produces the schema a fresh install gets', () async {
        // drift's own comparator: it builds the reference by running
        // `createAll` on a scratch database, so it needs no committed dump,
        // and it reports a column-level diff instead of two walls of CREATE
        // TABLE text.
        //
        // Know its reach. Both sides come from the same declarations, so a
        // migration written through the drift API cannot diverge from
        // `onCreate` — only a hand-written `customStatement` DDL step can,
        // which is exactly the kind this schema has now acquired. A
        // declaration changing without a version bump is covered by the
        // golden-snapshot test instead.
        final file = dbFile();
        await createAtVersion(file, from);
        final db = HaLoDatabase(NativeDatabase(file));
        addTearDown(db.close);
        await db.validateDatabaseSchema();
      });
    }

    test('the external-id index holds the ids of the contacts already stored', () async {
      // Filled only by the triggers, an upgraded log would find none of the
      // ids its contacts held before: a pull would import them all as new.
      final file = dbFile();
      await createAtVersion(
        file,
        21,
        whileAtOldVersion: (db) => db.customStatement("INSERT INTO qsos (uuid, operation, data) VALUES ('q1', '', ?)", [
          jsonEncode({
            'transfer': {
              'qrz:ki2d': {'id': '629033963'},
            },
          }),
        ]),
      );
      final db = HaLoDatabase(NativeDatabase(file));
      addTearDown(db.close);

      final rows = await db.select(db.externalIds).get();
      expect([for (final r in rows) (r.service, r.externalId, r.qso, r.recordKey)], [('qrz', '629033963', 'q1', 'qrz:ki2d')]);
    });

    test('a pre-existing row can be written to after the upgrade', () async {
      // Reading migrated rows is one thing; writing to one is what the app
      // does next, and it exercises the added column on a row that predates
      // it — which a brand-new row never does.
      final file = dbFile();
      await createAtVersion(file, 1, whileAtOldVersion: (db) => seedOperatorLog(db, hasStampColumn: false));

      final db = HaLoDatabase(NativeDatabase(file));
      addTearDown(db.close);
      final operations = OperationsRepository(db);
      final qsos = QsosRepository(db);

      final existing = await operations.get('op-1');
      expect(existing, isNotNull);
      expect(existing!.stationCall, 'KI2D');
      expect(await qsos.get('qso-1'), isNotNull);

      await operations.saveData(Operation(uuid: existing.uuid, data: {...existing.data, 'userTitle': 'Renamed after upgrade'}));
      final rewritten = await operations.get('op-1');
      expect(rewritten!.userTitle, 'Renamed after upgrade');
      // saveData stamps both the blob and the column; they must agree, or
      // markSynced never matches this row again.
      expect(rewritten.updatedAtMillis, isNotNull);
      expect(
        (await db.customSelect("SELECT updated_at_millis FROM operations WHERE uuid = 'op-1'").getSingle()).read<int?>('updated_at_millis'),
        rewritten.updatedAtMillis,
      );

      final created = await operations.create(stationCall: 'W1AW', userTitle: 'New');
      expect((await operations.get(created.uuid))!.stationCall, 'W1AW');
    });
  });

  group('the revision stamps sync depends on', () {
    test('a stamp already in the blob reaches the mirrored column', () async {
      // v3-era `mergeFromSync` stored inbound records verbatim, so anything
      // imported from app-polo carries updatedAtMillis INSIDE its blob.
      // `Operation.updatedAtMillis` reads the blob while `markSynced` matches
      // on the column, so leaving the column null left the pair divergent —
      // markSynced then matched zero rows and the whole imported log
      // re-uploaded on every sync round, forever.
      final file = dbFile();
      await createAtVersion(
        file,
        3,
        whileAtOldVersion: (db) async {
          await db.customStatement('INSERT INTO operations (uuid, data, qso_count, deleted, synced) VALUES (?, ?, 0, 0, 1)', [
            'op-synced',
            jsonEncode({'stationCall': 'KI2D', 'updatedAtMillis': 1779000000000}),
          ]);
          await db.customStatement(
            'INSERT INTO operations (uuid, data, qso_count, deleted, synced) VALUES (?, ?, 0, 0, 1)',
            // The older app-polo spelling, which Operation still accepts.
            [
              'op-legacy',
              jsonEncode({'stationCall': 'KI2D', 'updatedOnMillis': 1778000000000}),
            ],
          );
          await db.customStatement('INSERT INTO qsos (uuid, operation, data, deleted, synced) VALUES (?, ?, ?, 0, 1)', [
            'qso-synced',
            'op-synced',
            jsonEncode({
              'their': {'call': 'W1AW'},
              'updatedAtMillis': 1779000000000,
            }),
          ]);
        },
      );

      final db = HaLoDatabase(NativeDatabase(file));
      addTearDown(db.close);

      Future<int?> stampOf(String table, String uuid) async =>
          (await db.customSelect('SELECT updated_at_millis FROM $table WHERE uuid = ?', variables: [Variable<String>(uuid)]).getSingle()).read<int?>(
            'updated_at_millis',
          );

      expect(await stampOf('operations', 'op-synced'), 1779000000000);
      expect(await stampOf('operations', 'op-legacy'), 1778000000000);
      expect(await stampOf('qsos', 'qso-synced'), 1779000000000);

      // The behaviour that actually matters: blob and column must agree, which
      // is what lets markSynced find the row.
      final op = await OperationsRepository(db).get('op-synced');
      expect(op!.updatedAtMillis, await stampOf('operations', 'op-synced'), reason: 'blob and column must agree or markSynced re-pushes forever');
    });

    test('a row with no stamp anywhere stays NULL', () async {
      // The other half of the rule: null on both sides is how sync says "no
      // revision information". Backfilling `now()` instead would make every
      // old row look newer than the server's copy and win every merge.
      final file = dbFile();
      await createAtVersion(file, 3, whileAtOldVersion: (db) => seedOperatorLog(db, hasStampColumn: false));

      final db = HaLoDatabase(NativeDatabase(file));
      addTearDown(db.close);
      expect((await db.customSelect("SELECT updated_at_millis FROM operations WHERE uuid = 'op-1'").getSingle()).read<int?>('updated_at_millis'), isNull);
      expect((await db.customSelect("SELECT updated_at_millis FROM qsos WHERE uuid = 'qso-2'").getSingle()).read<int?>('updated_at_millis'), isNull);
    });

    test('a malformed blob does not take the whole upgrade down', () async {
      // json_extract throws on invalid JSON and the backfill runs inside the
      // migration transaction, so one corrupt row must not make the log
      // unopenable.
      final file = dbFile();
      await createAtVersion(
        file,
        3,
        whileAtOldVersion: (db) async {
          await db.customStatement('INSERT INTO operations (uuid, data, qso_count, deleted, synced) VALUES (?, ?, 0, 0, 0)', ['op-corrupt', 'not json at all']);
        },
      );

      final db = HaLoDatabase(NativeDatabase(file));
      addTearDown(db.close);
      expect(await userVersionOf(db), currentVersion);
      expect(await db.customSelect('SELECT * FROM operations').get(), hasLength(1));
    });
  });

  group('the locations already stored', () {
    // The repair that runs where a record ENTERS cannot reach a row that
    // entered before it, and nothing re-delivers a synced record just because
    // this build knows more about it. Every operation relocated from a
    // grid-only peer would keep measuring from the coordinate it left behind,
    // and every one carrying `''` for a location never set would keep drawing
    // no QTH while claiming to have a grid.
    Future<Map<String, dynamic>> dataOf(HaLoDatabase db, String table, String uuid) async =>
        jsonDecode((await db.customSelect('SELECT data FROM $table WHERE uuid = ?', variables: [Variable<String>(uuid)]).getSingle()).read<String>('data'))
            as Map<String, dynamic>;

    test('a coordinate left behind by a grid-only edit is dropped', () async {
      final file = dbFile();
      await createAtVersion(
        file,
        13,
        whileAtOldVersion: (db) async {
          await db.customStatement('INSERT INTO operations (uuid, data, qso_count, deleted, synced) VALUES (?, ?, 0, 0, 1)', [
            'op-moved',
            // FN31pr's coordinate under DM33xk's locator: the pair outranks
            // the grid, so the map and every distance answer from Connecticut
            // for an operation the operator says is in Arizona.
            jsonEncode({'stationCall': 'KI2D', 'grid': 'DM33xk', 'lat': 41.7292, 'lon': -72.7292, 'updatedAtMillis': 1779000000000}),
          ]);
          await db.customStatement('INSERT INTO qsos (uuid, operation, data, deleted, synced) VALUES (?, ?, ?, 0, 1)', [
            'qso-stated',
            'op-moved',
            // The same disagreement on a CONTACT, which the step must leave
            // alone: the QSO edit pane's Latitude and Longitude are the
            // operator stating where a station is, and they outlive an edit
            // to the grid beside them. Repairing one here would delete what
            // they typed, on their own device, at first launch.
            jsonEncode({
              'their': {'call': 'W1AW', 'grid': 'DM33xk', 'lat': 41.7292, 'lon': -72.7292},
              'updatedAtMillis': 1779000000000,
            }),
          ]);
        },
      );

      final db = HaLoDatabase(NativeDatabase(file));
      addTearDown(db.close);

      final operation = (await OperationsRepository(db).get('op-moved'))!;
      expect(operation.exactLocation, isNull);
      expect(operation.location, gridToLocation('DM33xk'));
      expect(
        (await QsosRepository(db).get('qso-stated'))!.theirExactLocation,
        const GridLocation(41.7292, -72.7292),
        reason: 'a contact states its own position; the step must not touch it',
      );
      // The revision is the record's own, untouched: a repair that bumped it
      // would push the whole repaired log back to a peer that cannot store
      // the half being dropped anyway.
      expect(operation.updatedAtMillis, 1779000000000);
      expect((await db.customSelect("SELECT synced FROM operations WHERE uuid = 'op-moved'").getSingle()).read<bool>('synced'), isTrue);
    });

    test('a locator that names no place stops claiming to be one', () async {
      final file = dbFile();
      await createAtVersion(
        file,
        13,
        whileAtOldVersion: (db) async {
          await db.customStatement('INSERT INTO operations (uuid, data, qso_count, deleted, synced) VALUES (?, ?, 0, 0, 1)', [
            'op-blank',
            jsonEncode({'stationCall': 'KI2D', 'grid': '', 'gridSource': 'gps'}),
          ]);
        },
      );

      final db = HaLoDatabase(NativeDatabase(file));
      addTearDown(db.close);

      final stored = await dataOf(db, 'operations', 'op-blank');
      expect(stored.containsKey('grid'), isFalse);
      expect(stored.containsKey('gridSource'), isFalse);
      expect(stored['stationCall'], 'KI2D', reason: 'the rest of the record is untouched');
    });

    test('an agreeing location is left exactly as it was', () async {
      // The filter this leans on is a pre-filter, not a decision: a row whose
      // coordinate sits inside its own square must come out byte for byte,
      // or every log in the field is rewritten for nothing.
      final file = dbFile();
      final intact = jsonEncode({'stationCall': 'KI2D', 'grid': 'FN31pr', 'lat': 41.7292, 'lon': -72.7292});
      await createAtVersion(
        file,
        13,
        whileAtOldVersion: (db) async {
          await db.customStatement('INSERT INTO operations (uuid, data, qso_count, deleted, synced) VALUES (?, ?, 0, 0, 1)', ['op-agreeing', intact]);
        },
      );

      final db = HaLoDatabase(NativeDatabase(file));
      addTearDown(db.close);
      expect((await db.customSelect("SELECT data FROM operations WHERE uuid = 'op-agreeing'").getSingle()).read<String>('data'), intact);
    });
  });

  group('the tables and rows each step adds', () {
    test('rows already in the added tables survive later upgrades', () async {
      // Data survival was only ever proven for operations and qsos. A step
      // that rebuilt `lookups` would wipe the operator's offline reference
      // cache; one that rebuilt the backup tables would destroy the
      // last-resort copy taken right before a replace-sync wipes the log.
      final file = dbFile();
      await createAtVersion(
        file,
        3,
        whileAtOldVersion: (db) async {
          await db.customStatement('INSERT INTO lookups (category, key, name, lat, lon) VALUES (?, ?, ?, ?, ?)', ['pota', 'US-0001', 'A park', 41.5, -73.5]);
          await db.customStatement(
            'INSERT INTO operations_backup (backup_id, backup_at_millis, uuid, data, qso_count, '
            'deleted) VALUES (?, ?, ?, ?, ?, ?)',
            ['b1', 1780000000000, 'op-1', '{}', 0, 0],
          );
          await db.customStatement(
            'INSERT INTO qsos_backup (backup_id, backup_at_millis, uuid, operation, data, deleted) '
            'VALUES (?, ?, ?, ?, ?, ?)',
            ['b1', 1780000000000, 'qso-1', 'op-1', '{}', 0],
          );
        },
      );

      final db = HaLoDatabase(NativeDatabase(file));
      addTearDown(db.close);

      final lookup = await db.customSelect('SELECT * FROM lookups').getSingle();
      expect(lookup.read<String>('name'), 'A park');
      expect(lookup.read<double>('lat'), 41.5);
      final opBackup = await db.customSelect('SELECT * FROM operations_backup').getSingle();
      expect(opBackup.read<String>('uuid'), 'op-1');
      expect(opBackup.read<String>('backup_id'), 'b1');
      expect((await db.customSelect('SELECT * FROM qsos_backup').getSingle()).read<String>('operation'), 'op-1');
    });

    test('the tables each step adds are writable and read back what was written', () async {
      final file = dbFile();
      await createAtVersion(file, 1, whileAtOldVersion: (db) => seedOperatorLog(db, hasStampColumn: false));

      final db = HaLoDatabase(NativeDatabase(file));
      addTearDown(db.close);

      await db.customStatement('INSERT INTO sequences (operation, label, next_value, start_value) VALUES (?, ?, ?, ?)', ['op-1', 'cqwpx/serial', 7, 1]);
      // The values, not a row count: an INSERT that returned already proves
      // the table exists, so counting rows would assert nothing.
      final seq = await db.customSelect('SELECT * FROM sequences').getSingle();
      expect(seq.read<String>('label'), 'cqwpx/serial');
      expect(seq.read<int>('next_value'), 7);
      expect(seq.read<int>('start_value'), 1);

      await db.customStatement(
        'INSERT INTO peer_events (operation_uuid, kind, record_uuid, updated_at_millis, data) '
        'VALUES (?, ?, ?, ?, ?)',
        ['op-1', 'qso', 'qso-1', 1780000000000, '{}'],
      );
      final event = await db.customSelect('SELECT * FROM peer_events').getSingle();
      expect(event.read<String>('kind'), 'qso');
      expect(event.read<int>('seq'), greaterThan(0));

      await db.customStatement('INSERT INTO peer_cursors (peer_device_id, operation_uuid, last_applied_seq) VALUES (?, ?, ?)', ['peer-1', 'op-1', 5]);
      final cursor = await db.customSelect('SELECT * FROM peer_cursors').getSingle();
      expect(cursor.read<int>('last_applied_seq'), 5);

      await db.customStatement(
        'INSERT INTO peer_guests (group_id, device_id, name, name_stamp, status, approved_by, approved_by_name, approved_at_millis, status_stamp) '
        'VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)',
        ['account-1', 'peer-1', 'Phone', 1780000000000, 'active', 'device-a', 'Laptop', 1780000000000, 1780000000000],
      );
      final guest = await db.customSelect('SELECT * FROM peer_guests').getSingle();
      expect(guest.read<String>('approved_by_name'), 'Laptop');
      final tables = await db.customSelect("SELECT name FROM sqlite_master WHERE type = 'table' AND name = 'peer_trust'").get();
      expect(tables, isEmpty, reason: 'pairings are not carried into groups (peer-network.md §5.2)');
    });

    test('the indexes a fresh install has are present after an upgrade too', () async {
      // `onUpgrade` never issues a createIndex, and `Migrator.createTable`
      // does not create a table's indexes — so an index added to a future
      // table without an explicit step would leave upgraded installs
      // table-scanning while fresh ones stay fast.
      //
      // Names are the whole job here. Comparing DEFINITIONS instead would add
      // nothing: this fixture starts at v1, so it takes every step in order
      // and any index it holds is already the current shape by the end. An
      // index whose columns change under a name that stays the same is caught
      // by `v$from produces the schema a fresh install gets`, which runs
      // drift's comparator from each version in turn — including the ones
      // that already had the old shape.
      Future<List<String>> indexesOf(HaLoDatabase db) async =>
          (await db
                  .customSelect(
                    "SELECT name FROM sqlite_master WHERE type = 'index' "
                    "AND name NOT LIKE 'sqlite_%' ORDER BY name",
                  )
                  .get())
              .map((r) => r.read<String>('name'))
              .toList();

      final file = dbFile();
      await createAtVersion(file, 1);
      final upgraded = HaLoDatabase(NativeDatabase(file));
      addTearDown(upgraded.close);
      final upgradedIndexes = await indexesOf(upgraded);

      final fresh = HaLoDatabase(NativeDatabase.memory());
      await fresh.customStatement('SELECT 1');
      final freshIndexes = await indexesOf(fresh);
      await fresh.close();

      expect(upgradedIndexes, contains('qsos_operation_start'));
      expect(upgradedIndexes, contains('inbound_captures_dedupe_key'));
      expect(upgradedIndexes, contains('peer_events_operation_seq'));
      expect(upgradedIndexes, contains('peer_events_operation_record'));
      expect(upgradedIndexes, contains('qsos_their_call_start'));
      expect(upgradedIndexes, contains('qsos_operation_counters'));
      expect(upgradedIndexes, contains('qsos_synced_start'));
      expect(upgradedIndexes, contains('import_files_sha256'));
      expect(upgradedIndexes, contains('qsos_our_call_start'));
      expect(upgradedIndexes, freshIndexes);
    });
  });

  group('paths that must not silently succeed', () {
    test('a log written by a NEWER build is refused, not restamped', () async {
      // drift routes a downgrade through onUpgrade too: every `from < N` guard
      // no-ops and drift then stamps the file back down, keeping whatever the
      // newer version added. Reinstalling the newer build afterwards re-runs
      // its steps against a schema that already has them, and addColumn is a
      // one-way door.
      final file = dbFile();
      await createAtVersion(
        file,
        currentVersion,
        whileAtOldVersion: (db) async {
          await db.customStatement('PRAGMA user_version = ${currentVersion + 1}');
        },
      );

      final db = HaLoDatabase(NativeDatabase(file));
      // The TYPE and the two versions, not merely "something threw": the
      // boot-time notice that tells the operator which build wrote their log
      // is dispatched on this type and prints these two numbers, and
      // ErrorPolicy classifies it by type as well. A refusal that arrived as
      // a bare StateError would still fail the open — and would silently
      // reduce that notice to a generic "Something went wrong".
      await expectLater(
        db.customSelect('SELECT * FROM operations').get(),
        throwsA(isA<LogFromNewerBuild>().having((e) => e.storage, 'storage', currentVersion + 1).having((e) => e.understood, 'understood', currentVersion)),
        reason: 'opening a newer log must fail loudly rather than restamp it',
      );
      await db.close();

      // And the file must be left exactly as the newer build wrote it.
      final raw = sqlite3.open(file.path);
      addTearDown(raw.close);
      expect(raw.userVersion, currentVersion + 1, reason: 'the newer version stamp must survive the refused open');
    });

    test('the refusal survives the background isolate the app actually opens over', () async {
      // The shipped app never opens a NativeDatabase in-process: it goes
      // through driftDatabase(native:) → createBackgroundConnection, and
      // drift reports anything raised on the far side as a
      // DriftRemoteException wrapping the original. So every test above,
      // which opens in-process, is blind to the one thing the boot notice
      // and the ErrorPolicy rule depend on — that the refusal can still be
      // RECOGNIZED after crossing an isolate. Recognized here the way both
      // of them do it, through `within`.
      final file = dbFile();
      await createAtVersion(
        file,
        currentVersion,
        whileAtOldVersion: (db) async {
          await db.customStatement('PRAGMA user_version = ${currentVersion + 1}');
        },
      );

      final db = HaLoDatabase(NativeDatabase.createBackgroundConnection(file));
      Object? thrown;
      try {
        await db.customSelect('SELECT * FROM operations').get();
      } catch (e) {
        thrown = e;
      }
      await db.close();

      expect(thrown, isNotNull, reason: 'a newer log must be refused over any connection');
      expect(
        LogFromNewerBuild.within(thrown),
        isA<LogFromNewerBuild>().having((e) => e.storage, 'storage', currentVersion + 1).having((e) => e.understood, 'understood', currentVersion),
        reason: 'the refusal has to be recoverable from whatever the isolate wrapped it in',
      );
    });

    test('an upgrade that fails partway applies nothing at all', () async {
      // The whole upgrade runs in one transaction, so a step that throws must
      // leave the file exactly as it was. Without that, drift writes
      // user_version only after onUpgrade returns, so the earlier steps stay
      // applied while the version still says otherwise — and the next open
      // re-runs them. `addColumn` is not idempotent, so that state is a
      // one-way door: `duplicate column name`, for reads too, forever.
      //
      // Poisoning the v4 step is how the failure is induced: a v1 file whose
      // `operations` already has the column that step adds. The v2 and v3
      // steps run first and succeed, so if the transaction is not doing its
      // job their tables survive the throw.
      final file = dbFile();
      await createAtVersion(
        file,
        1,
        whileAtOldVersion: (db) async {
          await seedOperatorLog(db, hasStampColumn: false);
          await db.customStatement('ALTER TABLE operations ADD COLUMN updated_at_millis INTEGER');
        },
      );

      final db = HaLoDatabase(NativeDatabase(file));
      await expectLater(db.customSelect('SELECT * FROM operations').get(), throwsA(anything), reason: 'the poisoned step must surface as a real error');
      await db.close();

      // Inspected raw, because the drift instance above is now in a failed
      // state and reopening one would just re-run the migration.
      final raw = sqlite3.open(file.path);
      addTearDown(raw.close);
      final tables = raw.select("SELECT name FROM sqlite_master WHERE type = 'table'").map((r) => r['name'] as String).toSet();

      expect(raw.userVersion, 1, reason: 'a failed upgrade must not advance the version');
      expect(tables.contains('operations_backup'), isFalse, reason: 'the v2 step ran before the failing one — it must have rolled back');
      expect(tables.contains('lookups'), isFalse, reason: 'the v3 step ran before the failing one — it must have rolled back');
      // And the operator's rows are untouched, so a fixed build can still open
      // the file.
      expect(raw.select('SELECT * FROM qsos'), hasLength(4));
    });

    test('opening an already-current database runs no migration steps', () async {
      // The earlier version of this test could not fail: it compared a schema
      // captured after the operation under test, and deleting the whole
      // onUpgrade body left it green. Re-running any step here would throw
      // (the v4 addColumn would hit a duplicate column), so surviving the open
      // with the rows intact is the real assertion.
      final file = dbFile();
      await createAtVersion(file, currentVersion, whileAtOldVersion: (db) => seedOperatorLog(db, hasStampColumn: true));

      final db = HaLoDatabase(NativeDatabase(file));
      addTearDown(db.close);
      expect(await userVersionOf(db), currentVersion);
      await db.validateDatabaseSchema();
      expect(await db.customSelect('SELECT * FROM qsos').get(), hasLength(4));
      expect(await db.customSelect('SELECT * FROM operations').get(), hasLength(2));
    });
  });

  test('the current schema matches its golden snapshot', () async {
    // The one check not derived from the declarations under test. Adding a
    // column or index without bumping `schemaVersion` is invisible to every
    // upgrade test above — the fixture is built by onCreate, so it gets the
    // addition for free — but it cannot be invisible here.
    //
    // When this fails: if the schema change was intended, regenerate the
    // snapshot AND decide whether `schemaVersion` and a migration step are
    // owed. A change with neither is the bug this exists to catch.
    final fresh = HaLoDatabase(NativeDatabase.memory());
    addTearDown(fresh.close);
    final actual = await schemaOf(fresh);

    expect(_goldenSchemaFile.existsSync(), isTrue, reason: 'missing ${_goldenSchemaFile.path} — regenerate with tool/dump_schema.dart');
    final golden = _goldenSchemaFile.readAsLinesSync().where((line) => line.trim().isNotEmpty && !line.startsWith('--')).toList();

    expect(
      actual,
      golden,
      reason:
          'the schema changed — regenerate the snapshot, and check whether '
          'schemaVersion and a migration step are owed',
    );
  });
}
