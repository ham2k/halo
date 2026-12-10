// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Pulls through the REAL runtime (docs/design/transfer.md §8): what a hook
// answers becomes a file the Logs import reads, its ids find the contacts a
// push already sent there, and once imported the pull leaves those contacts
// up to date at the destination and the next pull starting where it ended.

import 'package:drift/native.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/config/experiments.dart';
import 'package:ham2k_logger/services/adif_import_plan.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/halo_services.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/transfer_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/shipped_extensions.dart';

const _echo = '''
  const cursors = []
  globalThis.__halo.defineExtension({
    key: 'echo',
    name: 'Echo',
    version: '0.0.1',
    onActivation({ registerHook }) {
      registerHook('transfer', { key: 'echo', hook: {
        label: 'Echo Log',
        services: [{ key: 'echo' }],
        async suggestDestinations(args) {
          return args.stationCalls.map((c) => ({ id: c, label: 'Echo ' + c, stationCall: c }))
        },
        async pull({ destination, cursor }) {
          cursors.push(cursor ?? null)
          const record = (call, id, extra = '') => '<CALL:' + call.length + '>' + call + '<QSO_DATE:8>20261101<TIME_ON:4>1200<BAND:3>20m<MODE:2>CW' +
            '<STATION_CALLSIGN:' + destination.stationCall.length + '>' + destination.stationCall + '<APP_ECHO_ID:' + id.length + '>' + id + extra + '<EOR>'
          const content = record('W1AW', 'e1', '<NAME:5>HIRAM') + record('K2AA', 'e2') + record('K3BB', 'e3') + record('N4CC', 'e4') + record('AA5DD', 'e5')
          return { format: 'adif', content: '<EOH>' + content, cursor: 'c' + cursors.length, idField: 'APP_ECHO_ID' }
        },
      } })
      registerHook('transfer', { key: 'push-only', hook: {
        label: 'Push Only',
        services: [{ key: 'pushed' }],
        async suggestDestinations() { return [{ id: 'main' }] },
        async push(args) { return [] },
      } })
      registerHook('bench', { key: 'echo', hook: { call: async () => ({ cursors }) } })
    },
  })
''';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HaLoServices services;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final settings = await SettingsService.load();
    await settings.setExperimentEnabled(kPushExperiment, true);
    // Signed in, as a device pulling is: every write stamps its maker, which
    // must not read as the contact having moved since the plan.
    final db = HaLoDatabase(NativeDatabase.memory())..recordMaker = () => (deviceTag: 'a' * 32, accountTag: 'b' * 32);
    addTearDown(db.close);
    final extensions = ExtensionService();
    services = HaLoServices(db, settings, extensions: extensions);
    prepareExtensionServiceForTest(extensions);
    await extensions.setDevBundles({
      'echo': (source: _echo, info: const ExtensionInfo(key: 'echo', file: 'echo.js', source: ExtensionSource.dev, core: true, name: 'Echo')),
    });
    final operation = await services.operations.create(stationCall: 'N0DEV');
    await services.qsos.add(operation.uuid, {
      'our': {'call': 'N0DEV'},
      'their': {'call': 'K9ZZ'},
      'band': '40m',
      'mode': 'SSB',
      'startAtMillis': DateTime.utc(2026, 10, 1).millisecondsSinceEpoch,
    });
  });

  Future<List<Object?>> cursorsAsked() async =>
      ((await services.extensions.host!.invokeHook('bench', key: 'echo', method: 'call', timeout: const Duration(seconds: 10))) as Map)['cursors'] as List;

  List<AdifRecord> recordsOf(PulledFile file) => parseAdifLogBytes(file.bytes).qsos;

  test('a row per destination a pulling hook offers for the log, and none from a hook that only pushes', () async {
    final rows = await services.transfers.pullRows();
    expect([for (final row in rows) (row.service, row.destination?.id, row.lastPulledAtMillis)], [('echo', 'N0DEV', null)]);

    await services.settings.setExperimentEnabled(kPushExperiment, false);
    expect(await services.transfers.pullRows(), isEmpty, reason: 'with EXP PUSH off no transfer hook is asked anything');
  }, timeout: const Timeout(Duration(seconds: 60)));

  final noon = DateTime.utc(2026, 11, 1, 12).millisecondsSinceEpoch;
  int minutes(int n) => noon + n * 60000;
  // With [sent], stamped as a push leaves it: up to date there until the
  // contact moves.
  Future<Qso> contact(String call, {int? startAtMillis, String mode = 'CW', Map<String, dynamic>? record, bool sent = false, String operation = ''}) async {
    final row = (await services.transfers.pullRows()).single;
    final qso = await services.qsos.add(operation, {
      'our': {'call': 'N0DEV'},
      'their': {'call': call},
      'band': '20m',
      'mode': mode,
      'startAtMillis': startAtMillis ?? noon,
      if (record != null) qsoTransferKey: {row.recordKey: record},
    });
    if (!sent) return qso;
    await services.qsos.writeTransfers(row.recordKey, {qso.uuid: record}, sentFrom: {qso.uuid: qso.updatedAtMillis});
    final stamped = (await services.qsos.getMany([qso.uuid])).single;
    expect(transferIsBehind(stamped.data, row.recordKey), isFalse);
    return stamped;
  }

  Future<(PulledFile, List<AdifRecord>, PullMatch, AdifImportPlan)> planPull() async {
    final row = (await services.transfers.pullRows()).single;
    final file = await services.transfers.pull(row);
    final match = await services.transfers.matchPull(file, recordsOf(file));
    final records = [
      for (final record in recordsOf(file))
        if (!match.gone.containsKey(record.number)) record,
    ];
    file.tag(records);
    final existing = await services.qsos.contactsNear(contactLookups(records), window: qsoMergeWindow);
    final unchangeable = await unchangeableTargets(services.qsos, existing, match.pinned, fromFile: false);
    return (
      file,
      records,
      match,
      planAdifImport(filename: file.filename, records: records, existing: existing, pinned: match.pinned, unsent: match.unsent, unchangeable: unchangeable),
    );
  }

  Map<String, dynamic> mergeOf(AdifImportPlan plan, Qso qso) => plan.merges.singleWhere((merge) => merge.uuid == qso.uuid).data;

  test('a pulled record lands on the contact holding its id, as the newer copy unless that contact holds edits the service lacks', () async {
    final row = (await services.transfers.pullRows()).single;
    // Edited here since it was sent, time included: only the id says it is
    // the same contact, and the edits are not the service's to undo.
    final edited = await contact('W1AW', startAtMillis: minutes(180), mode: 'SSB', record: {'key': 'echo', 'id': 'e1'});
    // In a deleted operation: the operator removed it, and a pull does not
    // bring it back.
    final gone = await services.operations.create(stationCall: 'N0DEV');
    await contact('K2AA', operation: gone.uuid, record: {'key': 'echo', 'id': 'e2'});
    await services.operations.softDelete(gone.uuid);
    // Unchanged here since it was sent, two minutes off what the service now
    // says: the service's time replaces it rather than widening it.
    final sent = await contact('K3BB', startAtMillis: minutes(-2), record: {'key': 'echo', 'id': 'e3'}, sent: true);
    // A different record at the service than the one matched into it.
    final other = await contact('AA5DD', startAtMillis: minutes(1), record: {'key': 'echo', 'id': 'e9'}, sent: true);

    final (file, _, match, plan) = await planPull();
    expect({for (final MapEntry(:key, :value) in match.pinned.entries) file.idOf(recordsOf(file)[key - 1]): value.uuid}, {'e1': edited.uuid, 'e3': sent.uuid});
    expect(match.unsent, {edited.uuid});
    expect([for (final number in match.gone.keys) file.idOf(recordsOf(file)[number - 1])], ['e2']);

    final kept = mergeOf(plan, edited);
    expect((kept['startAtMillis'], kept['mode']), (minutes(180), 'SSB'), reason: 'merged as the newer copy, the edits would be lost to the next push');
    expect((kept['their'] as Map)['name'], 'HIRAM', reason: 'what the service adds still fills the gaps');
    expect(mergeOf(plan, sent)['startAtMillis'], noon, reason: 'widened, the service’s correction would be undone');
    expect(transferRecordOf(mergeOf(plan, other), row.recordKey)?['id'], 'e9', reason: 'replaced, e9 would never hear from this contact again');
    expect([for (final qso in plan.additions) transferRecordOf(qso, row.recordKey)?['id']], ['e4'], reason: 'e2 stays deleted, and N4CC is new');
  }, timeout: const Timeout(Duration(seconds: 60)));

  test("a pulled contact in an operation is up to date with the operation's content", () async {
    // Without it, the push reads the record as written from other content,
    // and offers every pulled contact of an operation again.
    final row = (await services.transfers.pullRows()).single;
    final operation = await services.operations.create(stationCall: 'N0DEV');
    final held = await contact('W1AW', operation: operation.uuid, record: {'key': 'echo', 'id': 'e1'}, sent: true);

    final (file, _, match, plan) = await planPull();
    final settled = match.settled(plan, row.recordKey);
    await services.qsos.writeBatch(
      operationUuid: operation.uuid,
      updates: plan.merges.where((qso) => qso.uuid == held.uuid).toList(),
      updateBases: plan.mergeBases,
    );
    await services.transfers.recordPull(file, added: settled.added, merged: settled.merged, advance: false);

    final record = transferRecordOf((await services.qsos.getMany([held.uuid])).single.data, row.recordKey);
    final hash = await services.transfers.operationHashOf(operation.uuid);
    expect(hash, isNotNull, reason: 'an operation that cannot be read stamps nothing, and proves nothing here');
    expect(record?['operationHash'], hash);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('a pulled contact keeps the operation content it was pushed with', () async {
    // An operation edit after the push (a corrected park) is owed to the
    // service. Stamped with the operation's current content, the pull would
    // mark it sent, and the service would keep the old park for good.
    final row = (await services.transfers.pullRows()).single;
    final operation = await services.operations.create(stationCall: 'N0DEV');
    final held = await contact('W1AW', operation: operation.uuid, record: {'key': 'echo', 'id': 'e1', 'operationHash': 'before the edit'}, sent: true);

    final (file, _, match, plan) = await planPull();
    final settled = match.settled(plan, row.recordKey);
    await services.qsos.writeBatch(
      operationUuid: operation.uuid,
      updates: plan.merges.where((qso) => qso.uuid == held.uuid).toList(),
      updateBases: plan.mergeBases,
    );
    await services.transfers.recordPull(file, added: settled.added, merged: settled.merged, advance: false);

    final record = transferRecordOf((await services.qsos.getMany([held.uuid])).single.data, row.recordKey);
    expect(record?['operationHash'], 'before the edit');
  }, timeout: const Timeout(Duration(seconds: 60)));

  // Pinned by its id, the contact may lie far outside the window the file
  // is matched in. Asked of the matches alone, the plan merges into another
  // device's contact, the write is refused whole, and every later pull fails
  // the same way.
  test('a contact pinned by its id that this device may not change takes no merge', () async {
    final row = (await services.transfers.pullRows()).single;
    final shared = await services.operations.create(stationCall: 'N0DEV');
    await services.db
        .into(services.db.sharedOperations)
        .insert(
          SharedOperationsCompanion.insert(
            uuid: shared.uuid,
            role: 'member',
            state: 'shared',
            learnedFrom: 'lofi',
            level: const Value('log'),
            status: const Value('active'),
          ),
        );
    await services.qsos.mergeFromSync([
      {
        'uuid': 'theirs',
        'operation': shared.uuid,
        'our': {'call': 'N0DEV'},
        'their': {'call': 'W1AW'},
        'band': '20m',
        'mode': 'CW',
        'startAtMillis': minutes(180),
        qsoTransferKey: {
          row.recordKey: {'key': 'echo', 'id': 'e1'},
        },
        'createdBy': 'c' * 32,
        'updatedAtMillis': 1000,
      },
    ]);

    final (_, _, match, plan) = await planPull();
    expect(match.pinned.values.map((qso) => qso.uuid), contains('theirs'));
    expect(plan.merges.map((merge) => merge.uuid), isNot(contains('theirs')));
    expect(plan.additions.map((qso) => (qso['their'] as Map)['call']), isNot(contains('W1AW')), reason: 'already logged, never added again');
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('once imported, what the service holds is up to date there, the rest still owes a push, and the next pull starts where this one ended', () async {
    final row = (await services.transfers.pullRows()).single;
    final edited = await contact('W1AW', record: {'key': 'echo', 'id': 'e1', 'sentRevision': 1});
    final sent = await contact('K2AA', startAtMillis: minutes(-2), record: {'key': 'echo', 'id': 'e2'}, sent: true);
    final racing = await contact('K3BB', startAtMillis: minutes(-2), record: {'key': 'echo', 'id': 'e3'}, sent: true);
    // Never sent: what it holds the service may lack.
    final matched = await contact('AA5DD', startAtMillis: minutes(1));

    final (file, _, match, plan) = await planPull();
    final settled = match.settled(plan, row.recordKey);
    // An edit synced in while the summary is open.
    await services.qsos.update(Qso(uuid: racing.uuid, operationUuid: '', data: {...racing.data, 'notes': 'from another device'}));
    // As the app writes a pull: named in each merged contact's history,
    // which the plan's copy never holds.
    await services.qsos.writeBatch(
      operationUuid: '',
      updates: plan.merges,
      updateBases: plan.mergeBases,
      inserts: plan.additions,
      source: QsoChangeSource.pull(row.recordKey),
    );
    await services.transfers.recordPull(file, added: settled.added, merged: settled.merged, advance: true);

    Future<bool> behind(String uuid) async => transferIsBehind((await services.qsos.getMany([uuid])).single.data, row.recordKey);
    // Stamped, these would never send the service what it lacks.
    expect(await behind(edited.uuid), isTrue);
    expect(await behind(racing.uuid), isTrue);
    expect(await behind(matched.uuid), isTrue);
    expect(transferRecordOf((await services.qsos.getMany([matched.uuid])).single.data, row.recordKey)?['id'], 'e5');
    // Not stamped, the next push would send the service back what it just
    // sent.
    expect(await behind(sent.uuid), isFalse);
    final added = (await services.qsos.getMany(settled.added.toList())).single;
    expect((transferRecordOf(added.data, row.recordKey)?['id'], transferIsBehind(added.data, row.recordKey)), ('e4', false));
    expect((await services.transfers.pullRows()).single.lastPulledAtMillis, isNotNull);

    await services.transfers.pull(row);
    await services.transfers.pull(row, everything: true);
    // Kept only from an import that took everything: one that failed partway
    // would otherwise never fetch the rest again.
    final partial = await services.transfers.pull(row);
    await services.transfers.recordPull(partial, advance: false);
    await services.transfers.pull(row);
    expect(await cursorsAsked(), [null, 'c1', null, 'c1', 'c1']);
  }, timeout: const Timeout(Duration(seconds: 60)));
}
