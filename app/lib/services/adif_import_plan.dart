// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Turning a parsed ADIF file into "here is what would happen", so the operator
// can look before anything is written.
//
// Merging rewrites contacts that were already correct, which is materially
// harder to undo than an append — so planning and committing are two steps,
// and the plan holds enough to describe itself.

import 'package:collection/collection.dart';
import 'package:halo_core/halo_core.dart';

/// What importing a file would do to the log.
class AdifImportPlan {
  final String filename;

  /// QSON for contacts not already in the log, in the order the parser
  /// handed them over — which is by time, not by position in the file
  /// (`AdifLog.qsos` is sorted).
  final List<Map<String, dynamic>> additions;

  /// Existing contacts with the file's data merged in, ready for
  /// `QsosRepository.writeBatch`, each in its own operation. At most one entry
  /// per existing record — see [planAdifImport] on why that matters.
  final List<Qso> merges;

  /// The plan-time snapshot each merge was folded from, by uuid — handed to
  /// `writeBatch` as `updateBases` so a row that moves while the confirm
  /// dialog sits open (a sync pull, an edit) is re-merged against its
  /// current state instead of being overwritten with this stale fold.
  final Map<String, Qso> mergeBases;

  /// How many existing contacts the file matched at least one record
  /// against — including ones [merges] leaves out because folding in the
  /// file's data changed nothing. A re-import of an unchanged file matches
  /// every record and merges none of them, so this is the only count that
  /// tells the operator "this file is already in your log" rather than
  /// reading as though nothing in it was recognized at all.
  final int alreadyLoggedCount;

  /// Records matching only a contact the operator deleted, or one in an
  /// operation they deleted, by [AdifRecord.number], with that contact's
  /// uuid. Not imported: a re-import does not undo a deletion (imports.md §7).
  final Map<int, String> deletedForRecord;

  int get deletedCount => deletedForRecord.length;

  /// Records the parser could not accept as contacts: no callsign. Not
  /// imported.
  final List<AdifRecord> unusable;

  /// Records refused here for having no usable date. Not imported, and kept
  /// APART from [unusable] because the operator is told why — being told
  /// "no callsign" about a record whose callsign is fine sends them looking
  /// for the wrong defect.
  ///
  /// Refused rather than stamped with the time of import: a fabricated
  /// timestamp is wrong data that looks right — it sorts among the wrong
  /// contacts, and because it can never match on a later run it duplicates on
  /// every re-import.
  final List<AdifRecord> undated;

  /// Imported records carrying something the operator should know — a field
  /// length the parser could not make sense of. A record with no usable
  /// timestamp is not here: it is refused outright, in [undated].
  final List<AdifRecord> flagged;

  /// Extension keys whose reference pass failed, plus `'*'` for a whole
  /// crossing that never reached the runtime. Empty on a clean run.
  final Set<String> failedHooks;

  /// Records in a batch that never reached the runtime. No hook ran for them,
  /// so nothing could have been recovered — the one case that supports an
  /// unhedged claim.
  final int recordsUnreachable;

  /// Records in a batch where a NAMED hook failed.
  ///
  /// NOT "records missing references": batches are 500 records and this counts
  /// the WHOLE batch whenever any one hook in it fails, so a single broken
  /// award extension puts every contact of that batch here — including the
  /// ones whose references its other hooks supplied in full. An upper bound on
  /// the damage, and the summary has to word it as one.
  final int recordsWithFailedHooks;

  /// Whether this plan can lose a reference: the stacking ref types could not
  /// be read from the extensions, AND something actually folds.
  ///
  /// A fold stacks only the types named in `multiRefTypes` and keeps ONE of
  /// anything else, so an unknown set is not a neutral default — it drops the
  /// second park off a park-to-park contact. Both fold sites count: folding
  /// into a logged contact produces a merge, folding two file records
  /// together produces an ADDITION, and gating on `merges` alone would stay
  /// silent through the second — which is the shape a one-QSO-per-park export
  /// arrives in.
  final bool mayDropReferences;

  /// Whether any batch never reached the runtime. `'*'` is the service's
  /// sentinel for it.
  bool get refsUnavailable => failedHooks.contains('*');

  /// Station callsigns the file recorded that are NOT the operation's, in the
  /// order first seen. Every one of them will be imported as the operation's
  /// station — which is a thing to say loudly, not a detail.
  final List<String> foreignStations;

  /// The call every imported contact will carry. Null when the importer is
  /// leaving the file's own calls alone.
  final String? stationCall;

  /// References lifted off the contacts because in QSON they describe the
  /// OPERATION — an activation is written onto every ADIF record because ADIF
  /// has nowhere else to put it. The `adifImport` hook tags each reference as
  /// it reads it (`Ref.for`), so nothing here has to guess.
  ///
  /// **Reported, not applied.** Importing into an existing operation leaves
  /// that operation's own activity setup alone: the operator chose it, and a
  /// file dropped in later does not get to redefine what the operation was.
  /// An importer that CREATES an operation from a file is the one that should
  /// use these.
  final List<Map<String, dynamic>> hoistedOperationRefs;

  /// The contact each imported record becomes or matched, by
  /// [AdifRecord.number] — an addition's uuid is assigned here. Refused
  /// records, and those matching a deleted contact, are absent.
  final Map<int, String> qsoForRecord;

  const AdifImportPlan({
    required this.filename,
    this.additions = const [],
    this.merges = const [],
    this.mergeBases = const {},
    this.alreadyLoggedCount = 0,
    this.deletedForRecord = const {},
    this.unusable = const [],
    this.undated = const [],
    this.flagged = const [],
    this.failedHooks = const {},
    this.recordsUnreachable = 0,
    this.recordsWithFailedHooks = 0,
    this.mayDropReferences = false,
    this.foreignStations = const [],
    this.stationCall,
    this.hoistedOperationRefs = const [],
    this.qsoForRecord = const {},
  });

  int get importCount => additions.length + merges.length;

  /// Everything the file offered that will not be written.
  int get refusedCount => unusable.length + undated.length;

  /// Whether there is anything to write. A file of nothing but unusable
  /// records still produces a plan — the operator needs to be told why.
  bool get isEmpty => importCount == 0;
}

/// Works out what [records] would do to [existing], without writing anything.
///
/// [existing] must be LIVE contacts, from anywhere in the account, and must
/// hold every contact within [qsoMergeWindow] of a record:
/// `QsosRepository.contactsNear` of [contactLookups]. One contact is one QSO
/// whichever operation it is in (imports.md §6), and excluding soft-deleted
/// rows is what keeps a merge from landing inside a tombstone where the
/// operator would never see it. A merge keeps its contact's operation.
///
/// [deleted] holds the hidden contacts near the records — deleted, or in a
/// deleted operation, never purged (`QsosRepository.contactsNearWithHidden`).
/// A record matching none of [existing] but one of these is that contact,
/// and is skipped ([AdifImportPlan.deletedForRecord]).
///
/// [multiRefTypes] are the ref types the extensions declare as stacking; it is
/// passed straight to [mergeQsos].
///
/// [pinned] holds, by record number, the live contact a record already
/// belongs to — a pull's record whose service id a contact holds, or a
/// changed row whose logger key names the contact an earlier version became
/// ([loggerKeyPins], imports.md §3): it merges there without being matched,
/// as the source's newer copy of that contact, times included rather than
/// widened. A pinned contact in [unsent] holds edits the source lacks: what
/// it holds wins, and the record only fills gaps.
///
/// A matched record never replaces a transfer record its contact already
/// holds, nor a fold the first record's: one already naming an id there is
/// a different record at that destination.
///
/// **Every match is made against the ORIGINAL records, never a partly-merged
/// one.** Merging widens a contact's start time backwards while the match
/// window stays five minutes, so folding pairwise as it goes would make the
/// result depend on the order records happen to be visited: A@12:00 merged
/// with B@12:04 anchors at 12:00, and C@12:08 — which B would have matched —
/// no longer does.
///
/// The station call is compared, imposed or not: [existing] may span the
/// whole account, and a contact another station made is not this one
/// (imports.md §6). A contact with no station call still matches any. The
/// exception is a contact already in [operationUuid], the operation the file
/// is imported into, when [stationCall] is imposed: it belongs to that
/// operation's station whatever call it was logged under, as every record
/// does once restationed, so its call cannot tell them apart.
///
/// At most one merge is produced per existing contact. Two records of one
/// contact in the same file both match the same log entry, and
/// `writeBatch` refuses a batch that names a row twice — rightly, since the
/// second update would discard the first's merge.
///
/// A contact in [unchangeable] (`QsosRepository.unchangeableHere`) counts as
/// already logged and takes no merge: another device's, in a shared
/// operation, or for a file, any in one this device may not import into
/// ([unchangeableTargets]).
AdifImportPlan planAdifImport({
  required String filename,
  required List<AdifRecord> records,
  required List<Qso> existing,
  List<Qso> deleted = const [],
  Set<String> multiRefTypes = const {},
  Set<String> failedHooks = const {},
  int recordsUnreachable = 0,
  int recordsWithFailedHooks = 0,
  bool stackingTypesUnknown = false,
  List<AdifRecord> unusable = const [],
  String? stationCall,
  String? operationUuid,
  Map<int, Qso> pinned = const {},
  Set<String> unsent = const {},
  Set<String> unchangeable = const {},
}) {
  late AdifImportPlan plan;
  for (final _ in _planning(
    filename: filename,
    records: records,
    existing: existing,
    deleted: deleted,
    multiRefTypes: multiRefTypes,
    failedHooks: failedHooks,
    recordsUnreachable: recordsUnreachable,
    recordsWithFailedHooks: recordsWithFailedHooks,
    stackingTypesUnknown: stackingTypesUnknown,
    unusable: unusable,
    stationCall: stationCall,
    operationUuid: operationUuid,
    pinned: pinned,
    unsent: unsent,
    unchangeable: unchangeable,
    into: (made) => plan = made,
  )) {}
  return plan;
}

/// The contacts a plan over [existing] and [pinned] must leave unmerged on
/// this device, for [planAdifImport]'s `unchangeable`. A pin reaches
/// contacts [existing] does not hold, so both are asked. [fromFile] is false
/// only for a pull, which merges into what the device's level allows
/// (shared-operations.md §6.2).
Future<Set<String>> unchangeableTargets(QsosRepository qsos, List<Qso> existing, Map<int, Qso> pinned, {required bool fromFile}) =>
    qsos.unchangeableHere([...existing, ...pinned.values], fromFile: fromFile);

/// [planAdifImport], pausing for frames as it goes and reporting how far
/// along it is, from 0 to 1. A whole-log file matched against a log that
/// already holds it is a merge per row: seconds of a frozen window in a web
/// build, where there is no isolate to move it to.
Future<AdifImportPlan> planAdifImportPaced({
  required String filename,
  required List<AdifRecord> records,
  required List<Qso> existing,
  List<Qso> deleted = const [],
  Set<String> multiRefTypes = const {},
  Set<String> failedHooks = const {},
  int recordsUnreachable = 0,
  int recordsWithFailedHooks = 0,
  bool stackingTypesUnknown = false,
  List<AdifRecord> unusable = const [],
  String? stationCall,
  String? operationUuid,
  Map<int, Qso> pinned = const {},
  Set<String> unsent = const {},
  Set<String> unchangeable = const {},
  void Function(double share)? onProgress,
}) async {
  late AdifImportPlan plan;
  final pace = FrameYield();
  for (final share in _planning(
    filename: filename,
    records: records,
    existing: existing,
    deleted: deleted,
    multiRefTypes: multiRefTypes,
    failedHooks: failedHooks,
    recordsUnreachable: recordsUnreachable,
    recordsWithFailedHooks: recordsWithFailedHooks,
    stackingTypesUnknown: stackingTypesUnknown,
    unusable: unusable,
    stationCall: stationCall,
    operationUuid: operationUuid,
    pinned: pinned,
    unsent: unsent,
    unchangeable: unchangeable,
    into: (made) => plan = made,
  )) {
    if (pace.due) {
      onProgress?.call(share);
      await pace.pause();
    }
  }
  onProgress?.call(1);
  return plan;
}

/// The work of [planAdifImport], yielding how far along it is, from 0 to 1,
/// and handing the plan to [into] once done.
Iterable<double> _planning({
  required String filename,
  required List<AdifRecord> records,
  required List<Qso> existing,
  List<Qso> deleted = const [],
  Set<String> multiRefTypes = const {},
  Set<String> failedHooks = const {},
  int recordsUnreachable = 0,
  int recordsWithFailedHooks = 0,
  bool stackingTypesUnknown = false,
  List<AdifRecord> unusable = const [],
  String? stationCall,
  String? operationUuid,
  Map<int, Qso> pinned = const {},
  Set<String> unsent = const {},
  Set<String> unchangeable = const {},
  required void Function(AdifImportPlan plan) into,
}) sync* {
  // Split before anything else: a dateless record is not importable, and
  // `writeBatch` would otherwise stamp it with the time of import.
  final datable = <AdifRecord>[];
  final undated = <AdifRecord>[];
  for (final record in records) {
    // Read through the same coercion the merge and the write use. Testing for
    // `null` alone would pass a record carrying '' or 'unknown', which then
    // matches nothing and gets stamped with the time of import — the exact
    // outcome refusing it exists to prevent.
    if (qsoStartMillis(record.qso) == null) {
      undated.add(record);
    } else {
      datable.add(record);
    }
  }
  records = datable;

  final flagged = [
    for (final record in records)
      if (record.problems.isNotEmpty) record,
  ];

  // Rewritten up front rather than at each merge, so matching, folding and the
  // records finally written all see the same station.
  final restationed = stationCall == null ? records : [for (final record in records) record.withQso(qsoForStation(record.qso, stationCall))];

  // Before matching, so an operation-level reference is never carried onto an
  // existing contact by a merge.
  final hoisted = hoistOperationRefs([for (final r in restationed) r.qso]);
  final incoming = [for (var i = 0; i < restationed.length; i++) restationed[i].withQso(hoisted.qsos[i])];

  // Bucketed by callsign, which is the first and most selective thing a match
  // tests. A linear scan per record is O(records x existing) with six string
  // allocations per comparison — a 3,000-contact file into a 3,000-QSO
  // operation is millions of comparisons, synchronous, on the UI isolate, with
  // the window frozen and no way to cancel.
  Map<String, List<Qso>> byCall(List<Qso> qsos) {
    final grouped = <String, List<Qso>>{};
    for (final qso in qsos) {
      final call = _callKey(qso.data);
      if (call != null) grouped.putIfAbsent(call, () => []).add(qso);
    }
    return grouped;
  }

  final existingByCall = byCall(existing);
  final deletedByCall = byCall(deleted);
  final byUuid = {
    for (final qso in [...existing, ...pinned.values]) qso.uuid: qso,
  };
  bool stationedHere(Qso qso) => stationCall != null && qso.operationUuid == operationUuid;

  // Existing contact uuid -> the file's records that belong to it, each
  // with whether it was pinned there.
  final byExisting = <String, List<(Map<String, dynamic>, bool)>>{};
  final qsoForRecord = <int, String>{};
  // Records matching nothing in the log, each with the file records folded
  // into it. Keyed by the FIRST record of the group, which is what stops the
  // anchor from drifting as a group grows.
  final fresh = <_FreshGroup>[];
  final freshByCall = <String, List<_FreshGroup>>{};
  // Whether ANY fold ran — into an existing contact or between two file
  // records. `merges` covers only the first, and both drop a ref when the
  // stacking types are unknown, so `merges` is the wrong thing to warn on.
  var foldedAny = false;
  final deletedForRecord = <int, String>{};

  // Matching and folding each take half the share: a file the log already
  // holds spends its time folding, one the log has none of in matching.
  for (var i = 0; i < incoming.length; i++) {
    yield i / incoming.length / 2;
    final record = incoming[i];
    // A record the source names by an id one contact already holds is that
    // contact, whatever its call or time says now: either side may have
    // corrected them, and matching on them would add a second copy.
    if (pinned[record.number] case final target?) {
      byExisting.putIfAbsent(target.uuid, () => []).add((record.qso, true));
      qsoForRecord[record.number] = target.uuid;
      continue;
    }
    final call = _callKey(record.qso);
    // NEAREST in time, not first in log order. A log holding two real contacts
    // with one station four minutes apart would otherwise fold BOTH file
    // records into the first row — the second is still inside the window, and
    // list order reaches it first — welding two distinct contacts together and
    // leaving the other row untouched.
    //
    // Claimed rows deliberately stay in the running: two file records CAN
    // belong to one logged contact, and excluding a claimed row would send the
    // second off to become a spurious addition.
    final match = _nearest(existingByCall[call] ?? const <Qso>[], record.qso, (qso) => qso.data, imposedCall: (qso) => stationedHere(qso) ? stationCall : null);
    if (match != null) {
      byExisting.putIfAbsent(match.uuid, () => []).add((record.qso, false));
      qsoForRecord[record.number] = match.uuid;
      continue;
    }
    final candidates = call == null ? const <_FreshGroup>[] : (freshByCall[call] ?? const <_FreshGroup>[]);
    final group = _nearest(candidates, record.qso, (g) => g.anchor);
    // After the live contacts and the file's own new ones: a duplicate the
    // operator deleted beside the copy they kept is the kept one's to merge
    // into, and a row folding into a contact this file adds is that contact,
    // whatever deleted one also lies within its window.
    if (group == null) {
      if (_nearest(deletedByCall[call] ?? const <Qso>[], record.qso, (qso) => qso.data, imposedCall: (qso) => stationedHere(qso) ? stationCall : null)
          case final gone?) {
        deletedForRecord[record.number] = gone.uuid;
        continue;
      }
    }
    if (group != null) {
      // A fold between two FILE records, which becomes an addition rather
      // than a merge — and drops a ref just as readily, so it counts.
      foldedAny = true;
      group.folded = _keepingTransfers(mergeQsos(group.folded, record.qso, multiRefTypes: multiRefTypes, stationCall: stationCall), group.folded);
      qsoForRecord[record.number] = group.uuid;
    } else {
      final created = _FreshGroup(record.qso);
      fresh.add(created);
      qsoForRecord[record.number] = created.uuid;
      if (call != null) freshByCall.putIfAbsent(call, () => []).add(created);
    }
  }

  final merges = <Qso>[];
  final mergeBases = <String, Qso>{};
  var folded = 0;
  for (final entry in byExisting.entries) {
    yield 0.5 + folded / byExisting.length / 2;
    folded++;
    final target = byUuid[entry.key]!;
    // Already logged, so never added again; but this device's membership
    // forbids the change, and the file's copy is not worth refusing the
    // whole import over.
    if (unchangeable.contains(target.uuid)) continue;
    var data = target.data;
    // In the order the parser handed them over — by time — each later record
    // taking precedence over what came before, the same rule that governs the
    // file against the log.
    for (final (record, wasPinned) in entry.value) {
      foldedAny = true;
      if (!wasPinned) {
        data = _learnedIdsDue(_keepingTransfers(mergeQsos(data, record, multiRefTypes: multiRefTypes, stationCall: stationCall), data), data);
      } else if (unsent.contains(target.uuid)) {
        final kept = withImportInterpretation(data, record);
        data = stationCall == null ? kept : qsoForStation(kept, stationCall);
      } else {
        // The record is the source's newer copy, so its times are a
        // correction: widened, a moved contact would span the old time and
        // the new. An end it lacks went with the old time, if the start
        // moved; if not, it stands — a pull whose ADIF carries no TIME_OFF
        // would otherwise strip the end, and re-sync the contact, every time.
        final before = data;
        final start = qsoStartMillis(record);
        data = mergeQsos(data, record, multiRefTypes: multiRefTypes, stationCall: stationCall)..['startAtMillis'] = start;
        final end = record['endAtMillis'] ?? (start == qsoStartMillis(before) ? before['endAtMillis'] : null);
        if (end == null) {
          data.remove('endAtMillis');
        } else {
          data['endAtMillis'] = end;
        }
      }
    }
    // A merge that changes nothing is not a merge. `writeBatch` re-stamps
    // `updatedAtMillis` and clears `synced`, so emitting one would push a
    // whole re-imported operation back through sync and make every other
    // device see those contacts as newer revisions — for a write with no
    // content.
    if (const DeepCollectionEquality().equals(data, target.data)) continue;
    merges.add(Qso(uuid: target.uuid, operationUuid: target.operationUuid, data: data, deleted: target.deleted, scoreCache: target.scoreCache));
    mergeBases[target.uuid] = target;
  }

  // The calls of the file's rows that are written, and of the contacts they
  // merge into: a contact of [operationUuid] logged under another call still
  // matches, and its merge gives it the imposed one. A row skipped as
  // deleted rewrites nothing.
  final foreign = stationCall == null
      ? const <String>[]
      : foreignStationCalls([
          for (final r in records)
            if (qsoForRecord.containsKey(r.number)) r.qso,
          for (final base in mergeBases.values) base.data,
        ], stationCall);

  into(
    AdifImportPlan(
      filename: filename,
      additions: [
        for (final group in fresh) {...group.folded, 'uuid': group.uuid},
      ],
      merges: merges,
      mergeBases: mergeBases,
      alreadyLoggedCount: byExisting.length,
      deletedForRecord: deletedForRecord,
      unusable: unusable,
      undated: undated,
      flagged: flagged,
      failedHooks: failedHooks,
      recordsUnreachable: recordsUnreachable,
      recordsWithFailedHooks: recordsWithFailedHooks,
      mayDropReferences: stackingTypesUnknown && foldedAny,
      foreignStations: foreign,
      stationCall: stationCall,
      hoistedOperationRefs: hoisted.operationRefs,
      qsoForRecord: qsoForRecord,
    ),
  );
}

/// The candidate whose start time is closest to [record]'s, among those that
/// match it at all.
///
/// "First that matches" is not the same question: inside a five-minute window
/// several contacts can qualify, and taking whichever the list happens to
/// reach first welds the wrong pair together.
///
/// [imposedCall] gives the station call imposed on a candidate, which takes
/// the call out of its comparison ([qsosAreSameContact]).
T? _nearest<T>(Iterable<T> candidates, Map<String, dynamic> record, Map<String, dynamic> Function(T) dataOf, {String? Function(T)? imposedCall}) {
  final at = qsoStartMillis(record);
  T? best;
  int? bestGap;
  for (final candidate in candidates) {
    final data = dataOf(candidate);
    if (!qsosAreSameContact(data, record, stationCall: imposedCall?.call(candidate))) continue;
    final other = qsoStartMillis(data);
    if (at == null || other == null) return candidate;
    final gap = (at - other).abs();
    if (bestGap == null || gap < bestGap) {
      best = candidate;
      bestGap = gap;
    }
  }
  return best;
}

/// The contacts [triage] pins [records] to by logger key, for
/// [planAdifImport]'s `pinned`. A contact is taken only when it is the
/// record's station's — the same call, or none — or, under an imposed
/// [stationCall], already in [operationUuid]: a pin never moves a contact to
/// another station.
Map<int, Qso> loggerKeyPins(ImportTriage triage, List<AdifRecord> records, {String? stationCall, String? operationUuid}) {
  final byUuid = {for (final qso in triage.pinnedQsos) qso.uuid: qso};
  return {
    for (final record in records)
      if (byUuid[triage.pinned[record.number]] case final qso?)
        if ((stationCall != null && qso.operationUuid == operationUuid) ||
            _sameStation(qso.data, stationCall == null ? record.qso : qsoForStation(record.qso, stationCall)))
          record.number: qso,
  };
}

/// The contacts of [pins] ([loggerKeyPins]) holding edits the source lacks,
/// for [planAdifImport]'s `unsent`: the record holding the row's id is
/// behind. Pinned without it, the row's older copy would undo an edit not
/// pushed yet.
Set<String> loggerKeyUnsent(Map<int, Qso> pins, List<AdifRecord> records) {
  final keyOf = {for (final record in records) record.number: adifLoggerKey(record.fields)};
  return {
    for (final MapEntry(key: number, value: qso) in pins.entries)
      if (keyOf[number] case final key?)
        if (_holdersOf(qso.data, key).any((recordKey) => transferIsBehind(qso.data, recordKey))) qso.uuid,
  };
}

/// The keys of [qsoData]'s transfer records holding the id of [loggerKey],
/// `qrz:629033963`, under any destination of its service.
Iterable<String> _holdersOf(Map<String, dynamic> qsoData, String loggerKey) {
  final colon = loggerKey.indexOf(':');
  final (service, id) = (loggerKey.substring(0, colon), loggerKey.substring(colon + 1));
  return [
    for (final MapEntry(:key, :value) in (asQsonMap(qsoData[qsoTransferKey]) ?? const <String, dynamic>{}).entries)
      if (key.startsWith('$service:') && '${asQsonMap(value)?['id']}' == id) key,
  ];
}

/// Whether [a] and [b] were made by one station — the same call, or none on
/// either side, as [qsosAreSameContact] compares it.
bool _sameStation(Map<String, dynamic> a, Map<String, dynamic> b) {
  String? station(Map<String, dynamic> qso) {
    final call = asQsonString((qso['our'] as Map?)?['call'])?.trim().toUpperCase();
    return call == null || call.isEmpty ? null : call;
  }

  final (ourA, ourB) = (station(a), station(b));
  return ourA == null || ourB == null || ourA == ourB;
}

/// What `QsosRepository.contactsNear` is asked for [records]: each one's
/// other station and start. A record missing either matches nothing
/// ([qsosAreSameContact]), so it asks for nothing.
List<({String call, int atMillis})> contactLookups(List<AdifRecord> records) => [
  for (final record in records)
    if ((_callKey(record.qso), qsoStartMillis(record.qso)) case (final String call, final int atMillis)) (call: call, atMillis: atMillis),
];

/// The bucket key: the other station's callsign, normalized the way
/// [qsosAreSameContact] normalizes it. A record with no callsign matches
/// nothing anyway, so it needs no bucket.
String? _callKey(Map<String, dynamic> qso) {
  // Coerced loosely, like every other reader here: a record whose `their.call`
  // is not a string — synced from another client, or written by an extension —
  // should simply not match, not throw and fail the whole import.
  final their = qso['their'];
  final raw = their is Map ? their['call'] : null;
  if (raw is! String) return null;
  final call = raw.trim().toUpperCase();
  return call.isEmpty ? null : call;
}

/// A contact the log doesn't have yet, plus whatever else in the file turned
/// out to be the same contact.
/// [merged] with each transfer record it gained over [before] that holds
/// only an id ([tagLoggerId]) marked never sent: the contact matched by
/// call and time may hold what the service lacks (a reference, a note), so
/// it stays due for the next push, as one a pull matches does. Left as it
/// is, the write would stamp it sent.
Map<String, dynamic> _learnedIdsDue(Map<String, dynamic> merged, Map<String, dynamic> before) {
  final transfers = asQsonMap(merged[qsoTransferKey]);
  final held = asQsonMap(before[qsoTransferKey]) ?? const <String, dynamic>{};
  if (transfers == null) return merged;
  return {
    ...merged,
    qsoTransferKey: {
      for (final MapEntry(:key, :value) in transfers.entries)
        key: !held.containsKey(key) && value is Map && value.length == 1 && value.containsKey('id') ? {...value, 'sentRevision': 0} : value,
    },
  };
}

/// [merged] with the transfer records [before] held put back.
Map<String, dynamic> _keepingTransfers(Map<String, dynamic> merged, Map<String, dynamic> before) {
  final held = asQsonMap(before[qsoTransferKey]);
  if (held == null || held.isEmpty) return merged;
  return {
    ...merged,
    qsoTransferKey: {...?asQsonMap(merged[qsoTransferKey]), ...held},
  };
}

class _FreshGroup {
  /// The first record of the group, kept unchanged so later records are
  /// matched against where the contact actually started rather than against a
  /// merged time that keeps sliding earlier.
  final Map<String, dynamic> anchor;
  Map<String, dynamic> folded;
  final String uuid = uuidGenerator.v4();

  _FreshGroup(this.anchor) : folded = anchor;
}
