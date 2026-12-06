// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Keeping a log's contacts and segment rows in step with the operation's
// station calls — docs/design/contests.md §5.1.3.

import '../models/models.dart';
import '../models/operation_station_calls.dart';
import '../models/qson_values.dart';
import '../models/segments.dart';
import 'qsos_repository.dart';
import 'record_makers.dart';
import 'write_policy.dart';

extension QsosStationCalls on QsosRepository {
  /// Seals the station calls of every segment row of [operationUuid]
  /// ([withCallsSealed], [bare] as it takes it), deleted rows included: one
  /// brought back would otherwise read calls its stretch never had. A row
  /// that does not decode is left out and reported, not thrown on: this runs
  /// inside sync merges. Returns how many were written.
  ///
  /// Run in the transaction that writes the operation's calls
  /// (`OperationsRepository.sealSegmentRows`), so nothing reads the rows
  /// against the new shape before they are sealed, and a write that fails
  /// partway leaves the operation as it was rather than its rows unsealed
  /// for good. [merged] when that write is a revision from sync or a peer:
  /// the rows keep their stamps ([QsosRepository.rewriteKeepingStamps]), as
  /// the device that made the change seals and sends its own, and a newer
  /// revision of a row arriving behind the operation must still win.
  Future<int> sealSegmentStationCalls(String operationUuid, {required bool bare, required bool merged}) async {
    final member = await memberAccessFor(db, operationUuid);
    final sealed = <(Qso, Qso)>[];
    for (final row in await eventsForOperation(operationUuid, includeDeleted: true, skipUnreadable: true)) {
      // As [QsosRepository.restampSegments] leaves them: nobody asked.
      if (WritePolicy.forMemberContact(member, eventKind: row.eventKind, createdBy: createdByOf(row.data), isNew: false) != null) continue;
      final event = row.event ?? const <String, dynamic>{};
      if (event['operation'] case final Map<String, dynamic> override) {
        final calls = withCallsSealed(override, bare: bare);
        if (identical(calls, override)) continue;
        sealed.add((
          row,
          Qso(
            uuid: row.uuid,
            operationUuid: row.operationUuid,
            deleted: row.deleted,
            data: {
              ...row.data,
              'event': {...event, 'operation': calls},
            },
          ),
        ));
      }
    }
    if (merged) {
      await rewriteKeepingStamps([for (final (_, qso) in sealed) qso]);
    } else {
      for (final (row, qso) in sealed) {
        // Read a moment ago: a revision landing in between keeps whatever
        // this does not change.
        await update(qso, basedOn: row, operatorEdit: false);
      }
    }
    return sealed.length;
  }

  /// Rewrites `our.call` on every real contact of the LATEST segment that
  /// does not already carry [stationCall]. Returns how many were written.
  ///
  /// The station call is what a segment states (`segmentOverrideKeys`), so a
  /// contact inside one cannot disagree with it: the segment IS the claim
  /// about which station was on the air for that stretch. Unlike the operator
  /// — who hands the key over mid-segment, and whose restamp is therefore the
  /// operator's own judgment call — there is nothing here for anyone to
  /// decide, so this runs unasked from `onLocalSave`.
  ///
  /// Contacts before the latest segment are left alone: an earlier stretch
  /// genuinely ran under the call its own segment names, and rewriting it
  /// would be this method claiming the operation had always been one station.
  /// A log with no segment rows at all has one implicit segment covering
  /// everything, so every contact follows.
  ///
  /// Event rows are skipped ([Qso.isRealContact]): a break marker is not a
  /// contact and has no station to be wrong about. So is a contact that lists
  /// its own calls (`our.stationCalls`): it says which of several calls were
  /// on the air when it was made, and its `our.call` is the first of THOSE —
  /// the operation's first call may be one that was off the air then.
  Future<int> restampSegmentStationCall(String operationUuid, String stationCall) async {
    final call = stationCall.trim();
    if (call.isEmpty) return 0;
    var from = 0;
    for (final row in await eventsForOperation(operationUuid)) {
      if (eventKindOpensSegment(row.eventKind)) from = row.startAtMillis ?? from;
    }
    final contacts = [
      for (final qso in await forOperation(operationUuid))
        if (qso.isRealContact && (qso.startAtMillis ?? 0) >= from && qso.ourCall != call && stationCallsOfOur(asQsonMap(qso.data['our'])) == null) qso,
    ];
    if (contacts.isEmpty) return 0;
    return writeBatch(
      operationUuid: operationUuid,
      updates: [
        for (final qso in contacts)
          Qso(
            uuid: qso.uuid,
            operationUuid: qso.operationUuid,
            data: {
              ...qso.data,
              'our': {...?asQsonMap(qso.data['our']), 'call': call},
            },
          ),
      ],
      // Read a moment ago, and a sync pull landing in between must survive
      // everywhere this restamp does not reach.
      updateBases: {for (final qso in contacts) qso.uuid: qso},
    );
  }

  /// Stamps every contact of [operationUuid] that lists no station calls
  /// with the calls it was made under ([freezeStationCallsUpdates]), read off
  /// [operationData] as it stands BEFORE the list changes. Returns how many
  /// were written.
  Future<int> freezeStationCalls(String operationUuid, Map<String, dynamic> operationData) async {
    // The contacts' half of a change to the operation record, which goes
    // first: refused only at the record, an editor's device would have
    // rewritten every contact for a change that never lands (§6.2).
    final refusal = WritePolicy.forMemberOperation(await memberAccessFor(db, operationUuid));
    if (refusal != null) throw refusal;
    final log = await forOperation(operationUuid);
    final updates = freezeStationCallsUpdates(operationData, log);
    if (updates.isEmpty) return 0;
    final frozen = {for (final qso in updates) qso.uuid};
    return writeBatch(
      operationUuid: operationUuid,
      updates: updates,
      updateBases: {
        for (final qso in log)
          if (frozen.contains(qso.uuid)) qso.uuid: qso,
      },
    );
  }
}
