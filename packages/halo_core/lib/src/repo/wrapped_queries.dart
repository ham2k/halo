// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The reads behind Wrapped, the look back at an operator's year: the
// contacts it counts, the rows that say where a rover was for each, and what
// was worked before the year.

import 'dart:convert';
import 'dart:math' as math;

import 'package:drift/drift.dart';

import '../db/database.dart';
import '../ham/dxcc_entities.dart';
import '../models/models.dart';
import '../wrapped/wrapped_stats.dart';
import 'repo_support.dart';

/// What [WrappedQueries.wrappedYearLog] reads for a year.
typedef WrappedYearLog = ({List<Qso> qsos, Map<String, Map<String, dynamic>> operations, Set<String> priorEntities});

/// Kept beside `QsosRepository`'s writers as a mixin, so the repository
/// stays one class with one `db`.
mixin WrappedQueries {
  HaLoDatabase get db;

  /// See `QsoHistoryQueries.isContact`, which the repository also mixes in.
  Expression<bool> get isContact;

  /// The operator's own operations: not deleted, and not one shared with
  /// them from another account (docs/design/shared-operations.md), whose
  /// contacts are mostly other operators'. An operation they share out stays
  /// theirs. A loose contact, in no operation, was imported rather than made
  /// with the app, and is in none of these.
  JoinedSelectStatement<HasResultSet, dynamic> get _ownOperationUuids {
    final ops = db.operations;
    final sharedIn = db.selectOnly(db.sharedOperations)
      ..addColumns([db.sharedOperations.uuid])
      ..where(db.sharedOperations.role.equals('member'));
    return db.selectOnly(ops)
      ..addColumns([ops.uuid])
      ..where(ops.deleted.equals(false) & ops.purged.equals(false) & ops.uuid.isNotInQuery(sharedIn));
  }

  /// A contact of [year] in one of [_ownOperationUuids].
  Expression<bool> _countedIn(int year) {
    final range = wrappedYearRange(year);
    final q = db.qsos;
    return q.deleted.equals(false) &
        q.purged.equals(false) &
        isContact &
        q.startAtMillis.isBiggerOrEqualValue(range.startMillis) &
        q.startAtMillis.isSmallerThanValue(range.endMillis) &
        q.operation.isInQuery(_ownOperationUuids);
  }

  /// The data of each of [_ownOperationUuids] by uuid, test operations
  /// apart: the deck leaves those out.
  Future<({Map<String, Map<String, dynamic>> counted, Set<String> test})> _ownOperations() async {
    final counted = <String, Map<String, dynamic>>{};
    final test = <String>{};
    final rows = await (db.select(db.operations)..where((op) => op.uuid.isInQuery(_ownOperationUuids))).get();
    for (final row in rows) {
      final data = _jsonMap(row.data);
      if (data == null) continue;
      if (Operation(uuid: row.uuid, data: data).isTestOperation) {
        test.add(row.uuid);
      } else {
        counted[row.uuid] = data;
      }
    }
    return (counted: counted, test: test);
  }

  /// How many contacts [year] has for Wrapped, without reading them: whether
  /// it has enough for a deck, by the deck's own rules.
  Future<int> wrappedContactCount(int year) async {
    final q = db.qsos;
    final count = q.uuid.count();
    final query = db.selectOnly(q)
      ..addColumns([q.operation, count])
      ..where(_countedIn(year))
      ..groupBy([q.operation]);
    final test = (await _ownOperations()).test;
    var total = 0;
    for (final row in await query.get()) {
      if (!test.contains(row.read(q.operation))) total += row.read(count) ?? 0;
    }
    return total;
  }

  /// Everything Wrapped counts for [year]: the year's contacts in the
  /// operator's own operations, test operations left out, with the start and
  /// break rows of those operations from any date — one from before the year
  /// still says where its first contacts were made — and the data of each
  /// operation by uuid; and the entity prefixes worked before the year,
  /// imported history included, which say which of this year's are new.
  Future<WrappedYearLog> wrappedYearLog(int year) async {
    final range = wrappedYearRange(year);
    final own = await _ownOperations();
    final operations = own.counted;

    final q = db.qsos;
    final contacts = await (db.select(q)..where((_) => _countedIn(year))).get();
    final inYear = {for (final row in contacts) row.operation}..retainAll(operations.keys);
    final events = <QsoRow>[];
    final inYearList = inYear.toList();
    for (var start = 0; start < inYearList.length; start += inClauseChunkSize) {
      final chunk = inYearList.sublist(start, math.min(start + inClauseChunkSize, inYearList.length));
      events.addAll(await (db.select(q)..where((row) => row.deleted.equals(false) & row.band.equals('event') & row.operation.isIn(chunk))).get());
    }
    final qsos = await qsosFromRows([
      for (final row in contacts)
        if (inYear.contains(row.operation)) row,
      ...events,
    ]);

    // The same contacts as the year's, from before it, plus loose imported
    // history: each row's entity read as `Qso.theirEntityPrefix` reads it.
    final columns = {
      for (final path in ['their.entityPrefix', 'their.dxccCode', 'their.guess.entityPrefix', 'their.guess.dxccCode'])
        // As text whatever was stored: a code read back as "291" names the
        // same entity, as `Qso` reads it.
        path: CustomExpression<String>("CAST(json_extract(data, '\$.$path') AS TEXT)"),
    };
    final prior = db.selectOnly(q, distinct: true)
      ..addColumns([q.operation, ...columns.values])
      ..where(
        q.deleted.equals(false) &
            q.purged.equals(false) &
            isContact &
            q.startAtMillis.isSmallerThanValue(range.startMillis) &
            const CustomExpression<bool>('json_valid(data)') &
            (q.operation.equals('') | q.operation.isInQuery(_ownOperationUuids)),
      );
    final priorEntities = <String>{};
    for (final row in await prior.get()) {
      if (own.test.contains(row.read(q.operation))) continue;
      String? read(String path) => row.read(columns[path]!);
      final their = {
        'entityPrefix': read('their.entityPrefix'),
        'dxccCode': read('their.dxccCode'),
        'guess': {'entityPrefix': read('their.guess.entityPrefix'), 'dxccCode': read('their.guess.dxccCode')},
      };
      if (Qso(uuid: '', operationUuid: '', data: {'their': their}).theirEntityPrefix case final prefix? when dxccCodeByEntityPrefix.containsKey(prefix)) {
        priorEntities.add(prefix);
      }
    }
    return (qsos: qsos, operations: operations, priorEntities: priorEntities);
  }
}

Map<String, dynamic>? _jsonMap(String text) {
  try {
    final value = jsonDecode(text);
    return value is Map<String, dynamic> ? value : null;
  } on FormatException {
    return null;
  }
}
