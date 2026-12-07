// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The indexes the write path, the sync round, an import and the Logs view
// lean on, proven by the plans SQLite picks for the REAL queries, and the
// rule that a contact's query joins its operation without selecting the
// operation's columns. Without the indexes the unsynced batch is a scan of
// the whole log and a sort, three times a sync round; the live counters read
// every row of an operation to test `deleted` and `band` after the
// `(operation, start_at_millis)` index found them; and a callsign's log is
// sorted in memory. The SQL is captured from the repositories through
// drift's interceptor, so a query that drifts away from its index, or picks
// up the operation's columns again, fails here, not on an operator's log.

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

class _Capture extends QueryInterceptor {
  final statements = <(String, List<Object?>)>[];

  @override
  Future<List<Map<String, Object?>>> runSelect(QueryExecutor executor, String statement, List<Object?> args) {
    statements.add((statement, args));
    return super.runSelect(executor, statement, args);
  }
}

void main() {
  late HaLoDatabase db;
  late _Capture capture;
  late QsosRepository qsos;
  late String operationUuid;

  setUp(() async {
    capture = _Capture();
    db = HaLoDatabase(NativeDatabase.memory().interceptWith(capture));
    qsos = QsosRepository(db);
    final created = await OperationsRepository(db).create(stationCall: 'N0CALL');
    operationUuid = created.uuid;
    for (var i = 0; i < 3; i++) {
      await qsos.add(operationUuid, {
        'our': {'call': 'N0CALL'},
        'their': {'call': 'W1AW'},
        'band': '20m',
        'mode': 'SSB',
        'startAtMillis': 1000 + i,
      });
    }
    capture.statements.clear();
  });

  tearDown(() => db.close());

  /// The plan SQLite picks for the latest SELECT the repositories ran with
  /// [fragment] in it, as one string of its steps.
  Future<String> planOf(String fragment) async {
    final (sql, args) = capture.statements.lastWhere((s) => s.$1.contains(fragment));
    final rows = await db.customSelect('EXPLAIN QUERY PLAN $sql', variables: [for (final arg in args) Variable(arg)]).get();
    return rows.map((row) => row.data['detail']).join('\n');
  }

  test('the unsynced batch walks its own index in send order: no scan, no sort', () async {
    await qsos.unsyncedBatch(50);

    final plan = await planOf('synced');
    expect(plan, contains('USING INDEX qsos_synced_start'));
    expect(plan, isNot(contains('SCAN')));
    expect(plan, isNot(contains('TEMP B-TREE')));
  });

  test("the Logs view's log for a callsign walks its own index in time order: no scan, no sort", () async {
    // The sort runs in memory (`SQLITE_TEMP_STORE=2`) and holds every row
    // of the callsign's log at once.
    await qsos.watchForOurCalls(['N0CALL']).first;

    final plan = await planOf('our_call');
    expect(plan, contains('USING INDEX qsos_our_call_start'));
    expect(plan, isNot(contains('SCAN qsos')));
    expect(plan, isNot(contains('TEMP B-TREE')));
  });

  test("the callsign picker scans the log rather than ranging over the callsign index", () async {
    // A range over nearly every contact, with a lookup for each, is slower
    // than the scan, and the picker runs again on every write while the
    // Logs view is open.
    await qsos.watchDistinctOurCalls().first;

    expect(await planOf('GROUP BY'), isNot(contains('qsos_our_call_start')));
  });

  test("a contact's reads that join its operation carry none of the operation's columns", () async {
    // An operation's `local_data` holds its scoring sheet, as large as its
    // log. Selected beside each contact, it is copied into every row, and a
    // long log runs SQLite out of memory: "This log could not be read".
    final anyQso = (await qsos.watchForAnyOurCall().first).qsos.first;
    await qsos.watchForOurCalls(['N0CALL']).first;
    await qsos.watchForUuids([anyQso.uuid]).first;
    await qsos.forOurCall('N0CALL');
    await qsos.historyForCall('W1AW');
    await qsos.contactsNearWithHidden([(call: 'W1AW', atMillis: 1000)], window: const Duration(minutes: 5));
    await qsos.withExternalIds('qrz:n0call', ['1']);
    await qsos.liveAmong([anyQso.uuid]);
    await qsos.livePage();

    final joined = [
      for (final (sql, _) in capture.statements)
        if (sql.contains('JOIN "operations"')) sql,
    ];
    expect(joined, hasLength(9));
    for (final sql in joined) {
      expect(sql, isNot(contains('"operations"."data"')));
      expect(sql, isNot(contains('"operations"."local_data"')));
    }
  });

  test("an import's candidates are a range of the matched-call index for each contact, not a scan of the log", () async {
    // The index is on an expression: a query that states the normalized call
    // in any other words is a full scan, once per chunk of a whole-log file.
    const lookups = [(call: 'W1AW', atMillis: 1000), (call: 'K1ABC', atMillis: 5000)];
    const window = Duration(minutes: 5);
    for (final lookUp in <Future<void> Function()>[
      () => qsos.contactsNear(lookups, window: window),
      // Live or hidden is one more condition on the same ranges.
      () => qsos.contactsNearWithHidden(lookups, window: window),
    ]) {
      capture.statements.clear();
      await lookUp();

      final plan = await planOf('start_at_millis');
      expect(plan, contains('qsos_their_call_matched_start'));
      expect(plan, isNot(contains('SCAN qsos')));
    }
  });

  test("an operation's counters come from the covering index, without reading a row", () async {
    await qsos.refreshOperationCounters(operationUuid);

    expect(await planOf('MIN('), contains('USING COVERING INDEX qsos_operation_counters'));
  });

  test('the live count behind a resumed read comes from the covering index too', () async {
    // The count is taken only on a read that resumes from a cursor; the
    // first read has none and reads the whole log instead.
    final first = await qsos.changesSince(operationUuid, null);
    await qsos.add(operationUuid, {
      'their': {'call': 'K1ABC'},
      'band': '40m',
      'mode': 'CW',
      'startAtMillis': 2000,
    });
    capture.statements.clear();
    await qsos.changesSince(operationUuid, first.cursor);

    expect(await planOf('COUNT(*)'), contains('USING COVERING INDEX qsos_operation_counters'));
  });
}
