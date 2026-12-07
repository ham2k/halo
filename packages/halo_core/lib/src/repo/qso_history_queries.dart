// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:convert';
import 'dart:math' as math;

import 'package:drift/drift.dart';

import '../db/database.dart';
import '../models/models.dart';
import 'call_match.dart';
import 'history_filter.dart';
import 'repo_support.dart';
import 'unreadable_qsos.dart';

/// A contact's place in the log, without its contents
/// ([QsoHistoryQueries.standingsOf]).
typedef QsoStanding = ({String uuid, String operationUuid, bool deleted, bool purged});

/// The cross-operation reads of the qsos table — a callsign's history and
/// the station calls on record — kept beside `QsosRepository`'s writers as a
/// mixin so the repository stays one class with one `db`.
mixin QsoHistoryQueries {
  HaLoDatabase get db;

  /// A row of the qsos table that is a contact rather than a start/break/end
  /// marker. The ONE definition — every count the operator reads as "QSOs"
  /// uses it, and LoFi's `QSO.contacts` scope mirrors it so the Sync panel can
  /// put the two numbers side by side.
  ///
  /// `band` is nullable, and `NOT (band = 'event')` is NULL — not true — for a
  /// QSO logged without one, so the null case has to be spelled out or those
  /// QSOs silently leave the count.
  Expression<bool> get isContact => db.qsos.band.equals('event').not() | db.qsos.band.isNull();

  /// Every one of [uuids], deleted rows included. Uuids with no row are
  /// absent.
  Future<List<Qso>> byUuids(Iterable<String> uuids) async {
    final list = uuids.toSet().toList();
    final rows = <QsoRow>[];
    for (var start = 0; start < list.length; start += inClauseChunkSize) {
      final chunk = list.sublist(start, math.min(start + inClauseChunkSize, list.length));
      rows.addAll(await (db.select(db.qsos)..where((q) => q.uuid.isIn(chunk))).get());
    }
    return qsosFromRows(rows);
  }

  /// Where each of [uuids] stands — its operation, and whether it is deleted
  /// or purged — deleted rows included, without decoding any contact: an
  /// import asks only that of the contact each row it holds became
  /// (docs/design/imports.md §7). Uuids with no row are absent. [onChunk]
  /// counts uuids looked up.
  Future<List<QsoStanding>> standingsOf(Iterable<String> uuids, {void Function(int done, int total)? onChunk}) async {
    final list = uuids.toSet().toList();
    final found = <QsoStanding>[];
    final q = db.qsos;
    for (var start = 0; start < list.length; start += inClauseChunkSize) {
      final chunk = list.sublist(start, math.min(start + inClauseChunkSize, list.length));
      final query = db.selectOnly(q)
        ..addColumns([q.uuid, q.operation, q.deleted, q.purged])
        ..where(q.uuid.isIn(chunk));
      for (final row in await query.get()) {
        found.add((uuid: row.read(q.uuid)!, operationUuid: row.read(q.operation)!, deleted: row.read(q.deleted)!, purged: row.read(q.purged)!));
      }
      onChunk?.call(start + chunk.length, list.length);
    }
    return found;
  }

  /// Every non-deleted, non-event QSO with [call] across every operation, most
  /// recent first — for the call-info detail's QSO history. Matches the
  /// denormalized `theirCall` column (stored uppercase), so no JSON parsing.
  ///
  /// Deleting an operation deliberately does NOT tombstone its QSOs — that
  /// would be unrecoverable, since undeleting could no longer tell which of
  /// them the user had deleted individually beforehand. So a cross-operation
  /// query has to join: a QSO counts as gone when its own flag says so OR
  /// when the operation it belongs to is deleted. The join is a LEFT OUTER
  /// one because a QSO can outlive its operation row (an inbound sync batch
  /// can carry QSOs before the operation they belong to arrives) — those
  /// count as present, same as before.
  ///
  /// [limit], when given, bounds the SQL query itself (not a post-fetch
  /// truncation) — for a caller like `call-history`'s lookup source that
  /// only ever reads the most recent match or two: without it, a station
  /// worked hundreds of times ships its entire history across the extension
  /// bridge for an answer that only ever uses the first row. Applied after
  /// every exclusion, event markers included, so it is an exact result count.
  ///
  /// [filter] narrows the history in the same query, before the ordering and
  /// the limit — see [HistoryFilter]. Filtering the limited rows afterwards
  /// would lose an older match behind newer non-matching contacts. Its own
  /// `limit` is the host call's; this method applies only [limit].
  Future<List<Qso>> historyForCall(String call, {int? limit, HistoryFilter filter = HistoryFilter.none}) async {
    final normalized = call.trim().toUpperCase();
    if (normalized.isEmpty) return const [];
    final query = db.select(db.qsos).join([leftOuterJoin(db.operations, db.operations.uuid.equalsExp(db.qsos.operation), useColumns: false)])
      ..where(
        db.qsos.theirCall.equals(normalized) &
            db.qsos.deleted.equals(false) &
            isContact &
            (db.operations.deleted.equals(false) | db.operations.uuid.isNull()) &
            filter.toSql(db.qsos, db.operations),
      )
      ..orderBy([OrderingTerm(expression: db.qsos.startAtMillis, mode: OrderingMode.desc)]);
    if (limit != null) query.limit(limit);
    final rows = await query.get();
    return [for (final row in rows) qsoFromRow(row.readTable(db.qsos))];
  }

  /// The callsigns in the log that [match] finds, with how many contacts
  /// each has and when the latest started, in [compareFoundCalls]' order
  /// and at most [CallMatch.limit] of them — `ctx.findCalls`. The same rules
  /// as [historyForCall]: soft-deleted contacts, those of deleted
  /// operations, and event markers do not count, and [filter] narrows the
  /// contacts counted before the calls are grouped (its own `limit` is
  /// [historyForCall]'s, not this one's).
  ///
  /// A partial match reads the whole `theirCall` index, about 12 ms on a log
  /// of 300,000 contacts; exact and one-edit matches look each call up.
  Future<List<FoundCall>> findCalls(CallMatch match, {HistoryFilter filter = HistoryFilter.none}) async {
    if (match.isEmpty) return const [];
    final column = '"${db.qsos.aliasedName}"."${db.qsos.theirCall.name}"';
    final count = db.qsos.uuid.count();
    final last = db.qsos.startAtMillis.max();
    final rank = match.rankSql(column);
    final query = db.selectOnly(db.qsos).join([leftOuterJoin(db.operations, db.operations.uuid.equalsExp(db.qsos.operation))])
      ..addColumns([db.qsos.theirCall, count, last])
      ..where(
        CustomExpression<bool>(match.whereSql(column, table: '"${db.qsos.actualTableName}"', key: '"${db.qsos.theirCall.name}"')) &
            db.qsos.deleted.equals(false) &
            isContact &
            (db.operations.deleted.equals(false) | db.operations.uuid.isNull()) &
            filter.toSql(db.qsos, db.operations),
      )
      ..groupBy([db.qsos.theirCall])
      ..orderBy([
        if (rank != null) OrderingTerm.asc(CustomExpression<int>(rank)),
        OrderingTerm.desc(count),
        OrderingTerm.desc(last),
        OrderingTerm.asc(db.qsos.theirCall),
      ])
      ..limit(match.limit);
    return [
      for (final row in await query.get())
        if ((row.read(db.qsos.theirCall), row.read(count)) case (final String call, final int n))
          if (match.kindOf(call) case final kind?) (call: call, match: kind, count: n, lastAtMillis: row.read(last)),
    ];
  }

  /// [historyForCall] for each of [calls] at once: each one's history under
  /// [filter], most recent first and at most [limit] long, keyed by the call
  /// uppercased. A call with no history has no key.
  ///
  /// For many lookups asking at the same moment — the spot board's, a batch
  /// of callsigns at a time. A query per call is a queue of queries, and
  /// every other reader of the database waits behind it. Two reads per
  /// chunk rather than one: the newest [limit] of each call are picked from
  /// two narrow columns, and only those rows are read whole, so a station
  /// worked hundreds of times decodes [limit] rows, not all of them — the
  /// per-call bound [historyForCall] puts in its SQL, which one query over
  /// many calls cannot.
  Future<Map<String, List<Qso>>> historyForCallsEach(Iterable<String> calls, {required int limit, HistoryFilter filter = HistoryFilter.none}) async {
    final normalized = calls.map((c) => c.trim().toUpperCase()).where((c) => c.isNotEmpty).toSet().toList();
    final picked = <String, List<String>>{};
    for (var i = 0; i < normalized.length; i += inClauseChunkSize) {
      final chunk = normalized.sublist(i, math.min(i + inClauseChunkSize, normalized.length));
      final query = db.selectOnly(db.qsos).join([leftOuterJoin(db.operations, db.operations.uuid.equalsExp(db.qsos.operation))])
        ..addColumns([db.qsos.uuid, db.qsos.theirCall])
        ..where(
          db.qsos.theirCall.isIn(chunk) &
              db.qsos.deleted.equals(false) &
              isContact &
              (db.operations.deleted.equals(false) | db.operations.uuid.isNull()) &
              filter.toSql(db.qsos, db.operations),
        )
        ..orderBy([OrderingTerm(expression: db.qsos.startAtMillis, mode: OrderingMode.desc)]);
      for (final row in await query.get()) {
        final uuids = picked.putIfAbsent(row.read(db.qsos.theirCall)!, () => []);
        if (uuids.length < limit) uuids.add(row.read(db.qsos.uuid)!);
      }
    }
    final wanted = [for (final uuids in picked.values) ...uuids];
    final byUuid = <String, Qso>{};
    for (var i = 0; i < wanted.length; i += inClauseChunkSize) {
      final chunk = wanted.sublist(i, math.min(i + inClauseChunkSize, wanted.length));
      for (final row in await (db.select(db.qsos)..where((q) => q.uuid.isIn(chunk))).get()) {
        byUuid[row.uuid] = qsoFromRow(row);
      }
    }
    return {
      for (final MapEntry(key: call, value: uuids) in picked.entries) call: [for (final uuid in uuids) ?byUuid[uuid]],
    };
  }

  /// When each contact [historyForCall] would list started, most recent
  /// first — the call-info's "worked before" pill, which buckets them by
  /// day. One column rather than the rows, so a callsign worked hundreds of
  /// times does not ship every QSO's data to answer a handful of counts.
  ///
  /// [excludingUuid] leaves one QSO out: the QSO being EDITED is already in
  /// the log, and counting it would call a station worked once "worked once
  /// before" while its own QSO is open.
  ///
  /// The same rules as [historyForCall], in SQL: soft-deleted QSOs and QSOs
  /// of deleted operations drop out, and so do event markers — via
  /// [isContact], since a bare `band != 'event'` is NULL for a band-less
  /// QSO and would drop it too. A QSO with no start time still counts, as
  /// a zero.
  Future<List<int>> historyStartTimesForCall(String call, {String? excludingUuid}) async {
    final normalized = call.trim().toUpperCase();
    if (normalized.isEmpty) return const [];
    final query = db.selectOnly(db.qsos).join([leftOuterJoin(db.operations, db.operations.uuid.equalsExp(db.qsos.operation))])
      ..addColumns([db.qsos.startAtMillis])
      ..where(
        db.qsos.theirCall.equals(normalized) &
            db.qsos.deleted.equals(false) &
            isContact &
            (excludingUuid == null ? const Constant(true) : db.qsos.uuid.equals(excludingUuid).not()) &
            (db.operations.deleted.equals(false) | db.operations.uuid.isNull()),
      )
      ..orderBy([OrderingTerm(expression: db.qsos.startAtMillis, mode: OrderingMode.desc)]);
    final rows = await query.get();
    return [for (final row in rows) row.read(db.qsos.startAtMillis) ?? 0];
  }

  /// The live contacts, from every operation, that could be one of
  /// [contacts]: the same other station, starting within [window] of the
  /// contact's start. Candidates only — `qsosAreSameContact` decides — so
  /// [window] must be at least the one the caller matches with, or a match
  /// is never loaded. Calls are normalized as `qsosAreSameContact`
  /// normalizes them; a blank one asks for nothing.
  ///
  /// Each contact is a range scan of `qsos_their_call_matched_start`, so a callsign's
  /// contacts outside the window are neither read nor decoded: on a first
  /// import of a whole log, that is nearly all of them. [onChunk] reports
  /// ranges looked up, of the total.
  Future<List<Qso>> contactsNear(
    Iterable<({String call, int atMillis})> contacts, {
    required Duration window,
    void Function(int done, int total)? onChunk,
  }) async {
    final results = <String, Qso>{};
    await _scanNear(
      contacts,
      window: window,
      standing: _live,
      onChunk: onChunk,
      take: (rows) async {
        for (final qso in await qsosFromRows([for (final row in rows) row.readTable(db.qsos)])) {
          results[qso.uuid] = qso;
        }
      },
    );
    return results.values.toList();
  }

  /// [contactsNear]'s live contacts, and beside them the ones the operator
  /// removed: deleted, or in a deleted operation, but never purged — a
  /// purged contact is gone, not hidden, and its tombstone only waits for
  /// sync. One pass over the ranges for both, since the lookup is the
  /// slowest step of a large import.
  Future<({List<Qso> live, List<Qso> hidden})> contactsNearWithHidden(
    Iterable<({String call, int atMillis})> contacts, {
    required Duration window,
    void Function(int done, int total)? onChunk,
  }) async {
    final live = <String, Qso>{};
    final hidden = <String, Qso>{};
    await _scanNear(
      contacts,
      window: window,
      standing: _live | _hidden,
      onChunk: onChunk,
      take: (rows) async {
        final liveRows = <QsoRow>[];
        final hiddenRows = <QsoRow>[];
        for (final row in rows) {
          final qso = row.readTable(db.qsos);
          // [_live], read off the row.
          (!qso.deleted && row.read(db.operations.deleted) != true ? liveRows : hiddenRows).add(qso);
        }
        for (final qso in await qsosFromRows(liveRows)) {
          live[qso.uuid] = qso;
        }
        // A tombstone that does not decode holds no row back: failing the
        // import over a contact the operator removed, and can no longer see to
        // repair, would refuse every file near it.
        for (final qso in (await readQsoLog(hiddenRows)).qsos) {
          hidden[qso.uuid] = qso;
        }
      },
    );
    return (live: live.values.toList(), hidden: hidden.values.toList());
  }

  /// The rows, with their operation's `deleted` flag, of [standing] within
  /// [window] of each of [contacts], handed to [take] a chunk of ranges at a
  /// time. The flag alone: an operation's other columns hold blobs the size
  /// of its log, copied into every row of it. A contact inside two lookups'
  /// windows comes back from each chunk that holds one of them, so [take]
  /// keys what it keeps by uuid.
  Future<void> _scanNear(
    Iterable<({String call, int atMillis})> contacts, {
    required Duration window,
    required Expression<bool> standing,
    required Future<void> Function(List<TypedResult> rows) take,
    void Function(int done, int total)? onChunk,
  }) async {
    final ranges = {
      for (final contact in contacts)
        if (contact.call.trim().toUpperCase() case final call when call.isNotEmpty)
          (call: call, from: contact.atMillis - window.inMilliseconds, to: contact.atMillis + window.inMilliseconds),
    }.toList();
    // As `qsos_their_call_matched_start` indexes it, which is what lets each
    // range be a scan of that index.
    const matchedCall = CustomExpression<String>(kTheirCallMatchedSql);
    for (var i = 0; i < ranges.length; i += _rangeChunkSize) {
      final chunk = ranges.sublist(i, math.min(i + _rangeChunkSize, ranges.length));
      final query = db.select(db.qsos).join([leftOuterJoin(db.operations, db.operations.uuid.equalsExp(db.qsos.operation), useColumns: false)])
        ..addColumns([db.operations.deleted])
        ..where(_anyOf([for (final r in chunk) matchedCall.equals(r.call) & db.qsos.startAtMillis.isBetweenValues(r.from, r.to)]) & standing & isContact);
      await take(await query.get());
      onChunk?.call(i + chunk.length, ranges.length);
    }
  }

  /// A contact the operator sees, in a query joining its operation.
  Expression<bool> get _live => db.qsos.deleted.equals(false) & (db.operations.deleted.equals(false) | db.operations.uuid.isNull());

  /// A contact the operator removed and nothing has purged, in a query
  /// joining its operation.
  Expression<bool> get _hidden => _live.not() & db.qsos.purged.equals(false) & (db.operations.purged.equals(false) | db.operations.uuid.isNull());

  /// Every station callsign QSOs have been logged under, across every
  /// operation, with how many QSOs each has — the Logs experiment's
  /// callsign picker (docs card HALO-273), which shows the count as a pill
  /// next to each entry. Matches the denormalized `ourCall` column (stored
  /// uppercase), same join shape as [historyForCall]: a deleted operation's
  /// QSOs drop out even though deleting an operation does not tombstone
  /// them.
  Stream<Map<String, int>> watchDistinctOurCalls() {
    final count = db.qsos.uuid.count();
    final query = db.selectOnly(db.qsos).join([leftOuterJoin(db.operations, db.operations.uuid.equalsExp(db.qsos.operation))])
      ..addColumns([db.qsos.ourCall, count])
      ..where(
        // The unary `+`, here and in the GROUP BY, keeps SQLite off
        // `qsos_our_call_start`: a walk of that index over nearly every
        // contact, with a lookup for each, is slower than the scan, and this
        // runs again on every write while the view is open. It reads NULL,
        // not true, for a NULL call, which leaves that out.
        const CustomExpression<bool>("+qsos.our_call <> ''") &
            db.qsos.deleted.equals(false) &
            // Event markers (start/break/end) carry no real callsign —
            // excluded the same way `historyForCall` excludes them from a
            // QSO list, or a callsign whose only rows are markers shows up
            // in this picker with nothing behind it. `isContact`, not a
            // bare `band != 'event'`: that reads NULL — not true — for a
            // QSO logged without a band, silently dropping it too.
            isContact &
            (db.operations.deleted.equals(false) | db.operations.uuid.isNull()),
      )
      ..groupBy([const CustomExpression<String>('+qsos.our_call')]);
    return query.watch().map((rows) {
      final calls = <String, int>{};
      for (final row in rows) {
        final call = row.read(db.qsos.ourCall);
        if (call != null && call.isNotEmpty) calls[call] = row.read(count) ?? 0;
      }
      return calls;
    });
  }

  /// Every non-deleted QSO logged under any of [calls] (own station
  /// callsign), across every operation, oldest first — the Logs experiment's
  /// QSO table, scoped by its "log filter". Same join shape as
  /// [historyForCall], but on `ourCall` instead of `theirCall`, and live
  /// (the log filter's callsign selection can change under the caller).
  /// [calls] is not chunked ([inClauseChunkSize]), since the one caller
  /// passes a single callsign — stay well under SQLite's bound-variable limit
  /// (~999) if that changes. Every callsign at once is [watchForAnyOurCall].
  Stream<QsoLogRead> watchForOurCalls(Iterable<String> calls) {
    final normalized = calls.map((c) => c.trim().toUpperCase()).where((c) => c.isNotEmpty).toSet().toList();
    if (normalized.isEmpty) return Stream.value(const QsoLogRead([], []));
    return _watchOurContacts(db.qsos.ourCall.isIn(normalized));
  }

  /// [watchForOurCalls] for every station callsign in the log — the Logs
  /// view's All filter — without a list of them: one would have to be kept
  /// current as callsigns come and go, and would run into the bound-variable
  /// limit on a large enough log. A callsign logged for the first time is
  /// simply in the next emission.
  Stream<QsoLogRead> watchForAnyOurCall() => _watchOurContacts(db.qsos.ourCall.isNotNull() & db.qsos.ourCall.equals('').not());

  /// [watchForOurCalls] for the contacts [uuids] name, whatever their
  /// station callsign: a Review Set's contacts. The list goes into the query
  /// as one JSON literal, so a set of any size stays under SQLite's
  /// bound-variable limit.
  Stream<QsoLogRead> watchForUuids(Iterable<String> uuids) {
    final list = uuids.toSet().toList();
    if (list.isEmpty) return Stream.value(const QsoLogRead([], []));
    final literal = jsonEncode(list).replaceAll("'", "''");
    return _watchOurContacts(CustomExpression<bool>("qsos.uuid IN (SELECT value FROM json_each('$literal'))"));
  }

  /// The contacts holding [ids] in their record under [recordKey]
  /// (`qrz:ki2d`), by id, among those the Logs view shows: no tombstone, no
  /// event row, none in a deleted operation. With [gone], the tombstones and
  /// the contacts in deleted operations instead. What a pull finds by the
  /// service's own id before any matching ([_externalIdsHeld]). Two contacts
  /// holding one id give the one written last.
  Future<Map<String, Qso>> withExternalIds(String recordKey, Iterable<String> ids, {bool gone = false}) async {
    final wanted = {...ids.where((id) => id.isNotEmpty)}.toList();
    final colon = recordKey.indexOf(':');
    if (wanted.isEmpty || colon <= 0) return const {};
    final x = db.externalIds;
    final found = <String>[];
    final seen = <String>{};
    final rows = <QsoRow>[];
    for (var i = 0; i < wanted.length; i += inClauseChunkSize) {
      final chunk = wanted.sublist(i, math.min(i + inClauseChunkSize, wanted.length));
      final query =
          db.select(db.qsos).join([
              innerJoin(x, x.qso.equalsExp(db.qsos.uuid)),
              leftOuterJoin(db.operations, db.operations.uuid.equalsExp(db.qsos.operation), useColumns: false),
            ])
            ..where(
              x.service.equals(recordKey.substring(0, colon)) &
                  x.externalId.isIn(chunk) &
                  x.recordKey.equals(recordKey) &
                  _externalIdsHeld &
                  isContact &
                  (gone
                      ? db.qsos.deleted.equals(true) | db.operations.deleted.equals(true)
                      : db.qsos.deleted.equals(false) & (db.operations.deleted.equals(false) | db.operations.uuid.isNull())),
            )
            ..orderBy([OrderingTerm.desc(db.qsos.updatedAtMillis)]);
      for (final row in await query.get()) {
        final id = row.readTable(x).externalId;
        if (!seen.add(id)) continue;
        found.add(id);
        rows.add(row.readTable(db.qsos));
      }
    }
    final qsos = await qsosFromRows(rows);
    return {for (final (i, qso) in qsos.indexed) found[i]: qso};
  }

  /// The contact holding each of [keys], `<service>:<id>` (an import's
  /// logger key, `qrz:629033963`), under any of the service's destinations,
  /// deleted or not: the import sorts them itself. A logger's ids name a
  /// contact across all of its logbooks. Of two contacts holding one id, a
  /// live one, then the one written last ([_externalIdsHeld]). [onChunk]
  /// counts keys looked up.
  Future<Map<String, String>> contactsByExternalKey(Iterable<String> keys, {void Function(int done, int total)? onChunk}) async {
    final byService = <String, Set<String>>{};
    for (final key in keys) {
      final colon = key.indexOf(':');
      if (colon > 0 && colon < key.length - 1) (byService[key.substring(0, colon)] ??= {}).add(key.substring(colon + 1));
    }
    final total = byService.values.fold(0, (sum, ids) => sum + ids.length);
    var done = 0;
    final x = db.externalIds;
    final hidden = db.qsos.deleted.equals(true) | db.operations.deleted.equals(true);
    final found = <String, String>{};
    for (final MapEntry(key: service, value: ids) in byService.entries) {
      final list = ids.toList();
      for (var i = 0; i < list.length; i += inClauseChunkSize) {
        final chunk = list.sublist(i, math.min(i + inClauseChunkSize, list.length));
        final query =
            db.selectOnly(x).join([
                innerJoin(db.qsos, db.qsos.uuid.equalsExp(x.qso)),
                leftOuterJoin(db.operations, db.operations.uuid.equalsExp(db.qsos.operation)),
              ])
              ..addColumns([x.externalId, x.qso])
              ..where(x.service.equals(service) & x.externalId.isIn(chunk) & _externalIdsHeld)
              ..orderBy([OrderingTerm.asc(hidden), OrderingTerm.desc(db.qsos.updatedAtMillis)]);
        for (final row in await query.get()) {
          found.putIfAbsent('$service:${row.read(x.externalId)!}', () => row.read(x.qso)!);
        }
        done += chunk.length;
        onChunk?.call(done, total);
      }
    }
    return found;
  }

  /// An `external_ids` row whose contact still holds the id: the table only
  /// ever adds ([ExternalIds]), so a contact whose record was removed or
  /// renumbered since still has its old row.
  Expression<bool> get _externalIdsHeld => const CustomExpression<bool>(
    "json_valid(qsos.data) AND CAST(json_extract(qsos.data, '\$.transfer.\"' || external_ids.record_key || '\".id') AS TEXT) = external_ids.external_id",
  );

  /// Every QSO logged under [call] (own station callsign), or under any
  /// call when it is null, across every operation still on the account,
  /// oldest first: a push from the Logs view (docs/design/transfer.md §4).
  /// [includeDeleted] keeps the tombstones, purged ones too, as
  /// `forOperation` does: a service still holds their records, and the push
  /// owes them a delete.
  Future<List<Qso>> forOurCall(String? call, {bool includeDeleted = false}) async {
    final normalized = call?.trim().toUpperCase();
    final ourCall = normalized == null || normalized.isEmpty
        ? db.qsos.ourCall.isNotNull() & db.qsos.ourCall.equals('').not()
        : db.qsos.ourCall.equals(normalized);
    final query = db.select(db.qsos).join([leftOuterJoin(db.operations, db.operations.uuid.equalsExp(db.qsos.operation), useColumns: false)])
      ..where(
        ourCall & (includeDeleted ? const Constant(true) : db.qsos.deleted.equals(false)) & (db.operations.deleted.equals(false) | db.operations.uuid.isNull()),
      )
      ..orderBy([OrderingTerm(expression: db.qsos.startAtMillis)]);
    final decoded = await qsosFromRows([for (final row in await query.get()) row.readTable(db.qsos)]);
    return decoded.where((qso) => !qso.isEvent).toList();
  }

  /// A row whose `data` does not decode is left out and handed back in
  /// [QsoLogRead.unreadable] (see [readQsoLog]): the Logs view shows the
  /// rest of the log and says what it could not show, where failing the
  /// read would leave it with nothing to show at all.
  ///
  /// The operation is joined only to leave out a deleted one's contacts,
  /// and none of its columns are selected: they hold blobs as large as the
  /// log (`localData['scoring']`), which would be copied into every row and
  /// run a long log out of memory.
  Stream<QsoLogRead> _watchOurContacts(Expression<bool> ourCall) {
    final query = db.select(db.qsos).join([leftOuterJoin(db.operations, db.operations.uuid.equalsExp(db.qsos.operation), useColumns: false)])
      ..where(ourCall & db.qsos.deleted.equals(false) & (db.operations.deleted.equals(false) | db.operations.uuid.isNull()))
      ..orderBy([OrderingTerm(expression: db.qsos.startAtMillis)]);
    return query.watch().asyncMap((rows) async {
      final read = await readQsoLog([for (final row in rows) row.readTable(db.qsos)]);
      // Same exclusion `historyForCall` applies — an event marker is not a
      // QSO, and this view has no concept of one to render or edit. A
      // damaged one is still one by its band column, and counting it would
      // tell the operator a QSO is missing when none is.
      return QsoLogRead(read.qsos.where((qso) => !qso.isEvent).toList(), read.unreadable.where((row) => row.band != 'event').toList());
    });
  }
}

/// Ranges per query in `contactsNear`: three bound variables each, which
/// keeps a query under SQLite's default limit of 999 beside its other
/// parameters. A prime, like [inClauseChunkSize].
const _rangeChunkSize = 307;

/// [terms] OR-ed as a balanced tree. `Expression.or` nests each term one level
/// deeper than the last, and SQLite's parser overflows its stack at about a
/// hundred levels; balanced, [_rangeChunkSize] terms nest nine deep. SQLite
/// flattens the tree again when it plans, and searches the index once per term.
Expression<bool> _anyOf(List<Expression<bool>> terms) {
  if (terms.length == 1) return terms.single;
  final half = terms.length ~/ 2;
  return _anyOf(terms.sublist(0, half)) | _anyOf(terms.sublist(half));
}
