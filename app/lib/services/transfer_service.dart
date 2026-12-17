// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Pushing contacts to other services through `transfer` hooks
// (docs/design/transfer.md): which pushes are on offer for a scope, and
// running one — building each record, sending what changed, and writing back
// what the service said.

import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:halo_i18n/halo_i18n.dart';

import '../config/experiments.dart';
import 'adif_import_plan.dart';
import 'error_reporting_service.dart';
import 'export_service.dart';
import 'extensions/extension_service.dart';
import 'hook_payloads.dart';
import 'settings_service.dart';
import 'status_bar_service.dart';

/// One operation as a push reads it, once: the operation, its live
/// contacts, their segments, whether it was on the air under several station
/// calls ([allStationCallsOf]), and the [TransferService.operationHash] of
/// what it writes into each record (null outside any operation).
typedef _PushLog = ({Operation operation, List<Qso> qsos, SegmentedOperation segmented, bool perCall, String? hash});

/// What a push is asked about (transfer.md §4).
sealed class PushScope {
  const PushScope();
  Map<String, dynamic> toJson();
}

final class OperationPushScope extends PushScope {
  final Operation operation;
  const OperationPushScope(this.operation);
  @override
  Map<String, dynamic> toJson() => {'kind': 'operation', 'operation': operationQsonFor(operation)};
}

/// The Chasing view's: every contact logged outside any operation under
/// [stationCall], the chasing station.
final class ChasingPushScope extends PushScope {
  final String stationCall;
  const ChasingPushScope(this.stationCall);
  @override
  Map<String, dynamic> toJson() => {'kind': 'chasing', 'stationCall': stationCall};
}

/// The Logs view's: every contact logged under [stationCall] in any
/// operation or none, or under any call when it is null (the All filter).
/// The whole log, whatever period or search the view shows: a push keeps
/// the service in step with the log, not with what is on screen.
final class LogPushScope extends PushScope {
  final String? stationCall;
  const LogPushScope(this.stationCall);
  @override
  Map<String, dynamic> toJson() => {'kind': 'log', 'stationCall': ?stationCall};
}

/// One place a hook offers to send a scope's contacts on a service: a
/// logbook, a folder, a station location (transfer.md §6).
class TransferDestination {
  final String id;
  final String label;

  /// The station callsign whose contacts go there, each written as that
  /// call's log writes it; null for every contact in the scope.
  final String? stationCall;

  const TransferDestination({required this.id, required this.label, this.stationCall});

  factory TransferDestination.fromJson(Map<String, dynamic> json) {
    final id = asQsonString(json['id']) ?? '';
    final call = asQsonString(json['stationCall'])?.trim().toUpperCase();
    return TransferDestination(id: id, label: asQsonString(json['label']) ?? id, stationCall: call == null || call.isEmpty ? null : call);
  }

  Map<String, dynamic> toJson() => {'id': id, 'label': label, 'stationCall': ?stationCall};
}

/// A destination a `transfer` hook can pull from, as the Logs view's Imports
/// pane lists it; or, with [problem], a service whose hook could not say
/// where.
class PullRow {
  final String hookKey;
  final String service;
  final String label;
  final TransferDestination? destination;
  final String? problem;

  /// When the last pull here was imported, by the real clock; null before
  /// the first.
  final int? lastPulledAtMillis;

  const PullRow({required this.hookKey, required this.service, required this.label, this.destination, this.problem, this.lastPulledAtMillis});

  /// The record each contact keeps for this destination.
  String get recordKey => transferKey(service, destination?.id ?? '');
}

/// What one pull brought back: a file to import as a dropped one is.
class PulledFile {
  final PullRow row;
  final Uint8List bytes;
  final String filename;

  /// The lowercased ADIF field holding the service's own id per contact.
  final String? idField;

  /// What the hook answered to hand back next time, kept only once this
  /// pull is imported.
  final String? cursor;

  const PulledFile({required this.row, required this.bytes, required this.filename, this.idField, this.cursor});

  /// The service's id for [record], when it gives one.
  String? idOf(AdifRecord record) => switch (idField) {
    final field? when (record.fields[field] ?? '').isNotEmpty => record.fields[field],
    _ => null,
  };

  /// Gives each record the service identifies the destination's transfer
  /// record, holding its id: a merge carries it onto the contact matched,
  /// and an addition is written with it.
  void tag(Iterable<AdifRecord> records) {
    for (final record in records) {
      final id = idOf(record);
      if (id == null) continue;
      record.qso[qsoTransferKey] = {
        row.recordKey: {'key': row.hookKey, 'id': id},
      };
    }
  }
}

/// The contacts an import left as the service holds them
/// ([PullMatch.settled]).
typedef PullSettled = ({Set<String> added, Map<String, Map<String, dynamic>> merged});

/// What a pull's records already are here, by the service's id
/// ([TransferService.matchPull]).
class PullMatch {
  /// By record number, the live contact holding the record's id.
  final Map<int, Qso> pinned;

  /// The pinned contacts holding edits the service lacks.
  final Set<String> unsent;

  /// The records whose contact the operator deleted, which a pull leaves
  /// deleted: the next push deletes them at the service. By record number,
  /// that contact's uuid.
  final Map<int, String> gone;

  const PullMatch({this.pinned = const {}, this.unsent = const {}, this.gone = const {}});

  /// The contacts [plan] leaves as the service holds them, once written:
  /// each addition carrying an id under [key], given its uuid here (so
  /// before the write), and each
  /// pinned contact merged without unsent edits, with the data it is
  /// written with. Not a contact matched by call and time, which may hold
  /// what the service lacks.
  PullSettled settled(AdifImportPlan plan, String key) {
    final added = <String>{};
    for (final qso in plan.additions) {
      if (transferRecordOf(qso, key) == null) continue;
      final uuid = asQsonString(qso['uuid']) ?? (qso['uuid'] = uuidGenerator.v4());
      added.add(uuid);
    }
    final pinnedUuids = {for (final qso in pinned.values) qso.uuid};
    return (
      added: added,
      merged: {
        for (final qso in plan.merges)
          if (pinnedUuids.contains(qso.uuid) && !unsent.contains(qso.uuid)) qso.uuid: qso.data,
      },
    );
  }
}

/// One push on offer, with the contacts it would send and the deletes it owes.
class PushSuggestion {
  final String hookKey;
  final String key;
  final String service;
  final String label;
  final String? description;
  final String? emphasis;
  final bool selectedByDefault;
  final Map<String, dynamic> payload;
  final List<Qso> contacts;
  final List<Qso> deletes;

  const PushSuggestion({
    required this.hookKey,
    required this.key,
    required this.service,
    required this.label,
    required this.payload,
    required this.contacts,
    required this.deletes,
    this.description,
    this.emphasis,
    this.selectedByDefault = false,
  });

  /// At most this many go: a record unchanged since it was sent is skipped
  /// at push time (transfer.md §5).
  int get count => contacts.length + deletes.length;
}

/// One suggestion as a hook made it, before it is counted for a destination.
typedef _Offer = ({String hookKey, Map<String, dynamic> item, String service, QsoSelector selector});

/// One destination's standing for a scope: what is due to it, and what it
/// holds. Or, with no [destination], the [problem] that kept a hook from
/// naming any.
class PushServiceStatus {
  final String hookKey;
  final String service;

  /// The first suggestion's label: the push the hook names first.
  final String label;

  final TransferDestination? destination;
  final String? problem;

  /// The suggestions that select something for [destination], in the
  /// hook's order. Pushing the row pushes them all, a contact two select
  /// going with the first.
  final List<PushSuggestion> due;

  /// Live contacts in the scope [destination] holds.
  final int sent;

  const PushServiceStatus({
    required this.hookKey,
    required this.service,
    required this.label,
    required this.due,
    required this.sent,
    this.destination,
    this.problem,
  });

  /// One row per service and destination.
  String get key => '$service\u0000${destination?.id}';

  /// Nothing due, and a destination to have sent it to: a hook that could
  /// not name one still owes the operator an answer.
  bool get completed => problem == null && due.isEmpty;

  /// Contacts to send, each once however many suggestions select it.
  int get toSend => {for (final s in due) ...s.contacts.map((q) => q.uuid)}.length;
  int get toDelete => {for (final s in due) ...s.deletes.map((q) => q.uuid)}.length;
}

/// A push the service took too long to answer. The push stops there: the
/// chunk it was sending may have landed or not, and the hook may still be
/// sending it.
class PushTimedOut implements Exception {
  const PushTimedOut();
  @override
  String toString() => 'The service took too long to answer';
}

/// What one push did.
class PushOutcome {
  int sent = 0;
  int deleted = 0;
  int unchanged = 0;
  final failures = <String, String>{};

  /// The contacts the destination now holds as they are, or no longer
  /// holds once deleted: sent, deleted, or found unchanged.
  final settled = <String>{};

  /// The push's Review Set could not be written: it does not hold what this
  /// push refused, so nothing offers to open it.
  bool reviewNotWritten = false;
}

class TransferService {
  TransferService({
    required this.extensions,
    required this.qsos,
    required this.operations,
    required this.exports,
    required this.settings,
    this.reviewSets,
    this.statusBar,
  });

  final ExtensionService extensions;
  final QsosRepository qsos;
  final OperationsRepository operations;
  final ExportService exports;
  final SettingsService settings;

  /// Where a push's refused contacts are kept for the operator to review.
  final ReviewSetsRepository? reviewSets;

  /// Where a Review Set that could not be written is told.
  final StatusBarService? statusBar;

  /// The Review Set a push to [recordKey] reports into.
  static String reviewSource(String recordKey) => 'transfer:$recordKey';

  /// The least time one `push` call has before [PushTimedOut].
  @visibleForTesting
  static Duration pushTimeout = const Duration(seconds: 60);

  /// The time one `push` call carrying [records] has: [pushTimeout], or
  /// 120 ms a record once that is longer, five minutes for the 2,500 of the
  /// largest chunk. A service such as LoTW signs each contact with a host
  /// call before it uploads the file. The hook is told this in
  /// `timeLimitMillis`, so no hook copies the rule.
  static Duration pushTimeoutFor(int records) {
    final scaled = Duration(milliseconds: records * 120);
    return scaled > pushTimeout ? scaled : pushTimeout;
  }

  /// Whether pushing is on at all: behind `EXP PUSH` ([kPushExperiment]),
  /// and with it off no `transfer` hook is asked anything.
  bool get enabled => settings.experimentEnabled(kPushExperiment);

  /// A row per destination a hook offers for [scope] on each service it
  /// suggests a push to, whether anything is due there or not, in the order
  /// the hooks offered them; then a row with its problem for each hook that
  /// could not say what it offers. None while [enabled] is false.
  Future<List<PushServiceStatus>> servicesFor(PushScope scope) async {
    if (!enabled) return [];
    final contacts = await _contactsOf(scope);
    final byService = <String, List<_Offer>>{};
    final (:offers, :problems) = await _offered(scope);
    for (final offer in offers) {
      byService.putIfAbsent(offer.service, () => []).add(offer);
    }
    final logOf = _logReader(seed: scope is OperationPushScope ? (operation: scope.operation, qsos: [...contacts.where((qso) => !qso.deleted)]) : null);
    // Deleted contacts too: a delete still owed goes to a station call's
    // destination after its last live contact is gone.
    final callsOf = <String, List<String>>{};
    // Worked under its own call alone, a contact is owed nowhere — not even
    // to a destination that names no call.
    final owedNowhere = <String>{};
    final hashOf = <String, String?>{};
    final refsByOperation = <String, List<Map<String, dynamic>>>{};
    for (final qso in contacts) {
      if (qso.isEvent) continue;
      final log = await logOf(qso.operationUuid);
      final owed = callsOf[qso.uuid] = _owedCallsOf(qso, log);
      if (owed.isEmpty && !qso.deleted && _stationCallsOf(qso, log).isNotEmpty) owedNowhere.add(qso.uuid);
      hashOf[qso.operationUuid] = log.hash;
      refsByOperation[qso.operationUuid] ??= log.segmented.allRefs;
    }
    // The references each contact's own operation carries, for an
    // `activated` selector; an operation scope reads them from every row it
    // holds, deleted ones included.
    final List<Map<String, dynamic>> Function(Qso) refsOf = scope is OperationPushScope
        ? () {
            final refs = SegmentedOperation.from(operation: scope.operation.data, qsos: contacts).allRefs;
            return (Qso _) => refs;
          }()
        : (qso) => refsByOperation[qso.operationUuid] ?? const [];
    final services = byService.entries.toList();
    final asked = await Future.wait([
      for (final MapEntry(key: service, value: offers) in services)
        _destinationsFor(offers.first.hookKey, service, scope, {for (final calls in callsOf.values) ...calls}),
    ]);
    final rows = <PushServiceStatus>[];
    for (final (index, MapEntry(key: service, value: offers)) in services.indexed) {
      final (destinations, problem) = asked[index];
      final hookKey = offers.first.hookKey;
      final label = asQsonString(offers.first.item['label']) ?? service;
      if (problem != null) {
        rows.add(PushServiceStatus(hookKey: hookKey, service: service, label: label, due: const [], sent: 0, problem: problem));
        continue;
      }
      for (final destination in destinations) {
        final recordKey = transferKey(service, destination.id);
        final goes = [
          for (final qso in contacts)
            if (!owedNowhere.contains(qso.uuid) && (destination.stationCall == null || (callsOf[qso.uuid]?.contains(destination.stationCall) ?? false))) qso,
        ];
        final due = <PushSuggestion>[];
        for (final offer in offers) {
          final suggestion = _counted(offer, goes, refsOf, (qso) => hashOf[qso.operationUuid], destination);
          if (suggestion.count > 0) due.add(suggestion);
        }
        rows.add(
          PushServiceStatus(
            hookKey: hookKey,
            service: service,
            label: label,
            destination: destination,
            due: due,
            sent: goes.where((qso) => !qso.deleted && !qso.isEvent && transferRecordOf(qso.data, recordKey) != null).length,
          ),
        );
      }
    }
    return [...rows, ...problems];
  }

  /// [offer] counted against the contacts going to [destination].
  PushSuggestion _counted(
    _Offer offer,
    List<Qso> contacts,
    List<Map<String, dynamic>> Function(Qso) refsOf,
    String? Function(Qso) hashOf,
    TransferDestination destination,
  ) {
    final (:hookKey, :item, :service, :selector) = offer;
    return PushSuggestion(
      hookKey: hookKey,
      key: asQsonString(item['key']) ?? service,
      service: service,
      label: asQsonString(item['label']) ?? service,
      description: asQsonString(item['description']),
      emphasis: asQsonString(item['emphasis']),
      selectedByDefault: item['selectedByDefault'] == true,
      payload: asQsonMap(item['payload']) ?? const {'full': true},
      contacts: [
        for (final qso in contacts)
          if (selector.matches(qso, destination: destination.id, operationHash: hashOf(qso), operationRefs: refsOf(qso))) qso,
      ],
      deletes: [
        for (final qso in contacts)
          if (selector.matchesDelete(qso, service, destination: destination.id, operationRefs: refsOf(qso))) qso,
      ],
    );
  }

  /// How long one pull may take: the service's whole logbook can come back
  /// in one answer.
  @visibleForTesting
  static Duration pullTimeout = const Duration(minutes: 5);

  /// Where each pull last left off, by record key: `{cursor, atMillis}`.
  /// Device-local, as the cursor is: another device's pull imported there,
  /// not here.
  static const _pullsPref = 'transferPulls';

  Map<String, dynamic> _pulled(String recordKey) => asQsonMap(settings.jsonMapPref(_pullsPref)[recordKey]) ?? const {};

  /// A row per destination each hook that pulls offers, for every station
  /// call the log holds, or one with its problem for a hook that could not
  /// say where. None while [enabled] is false. A hook that cannot list its
  /// services is not here: nothing says it pulls, and Settings and the push
  /// rows already show its error.
  Future<List<PullRow>> pullRows() async {
    if (!enabled) return [];
    final (byKey: services, failed: _) = await extensions.transferServices();
    final calls = {...(await qsos.watchDistinctOurCalls().first).keys, settings.activeProfile.operatorCall}..removeWhere((call) => call.isEmpty);
    final pulling = [...services.values.where((service) => service.pulls)];
    final asked = await Future.wait([for (final service in pulling) _destinationsFor(service.hookKey, service.key, const LogPushScope(null), calls)]);
    return [
      for (final (index, service) in pulling.indexed)
        if (asked[index].$2 case final problem?)
          PullRow(hookKey: service.hookKey, service: service.key, label: service.label, problem: problem)
        else
          for (final destination in asked[index].$1)
            PullRow(
              hookKey: service.hookKey,
              service: service.key,
              label: service.label,
              destination: destination,
              lastPulledAtMillis: asQsonNum(_pulled(transferKey(service.key, destination.id))['atMillis'])?.toInt(),
            ),
    ];
  }

  /// What [row]'s destination holds since the last pull imported there, or
  /// all of it with [everything]. Throws what the hook throws, and
  /// [ExtensionHostException] for an answer the app cannot import.
  Future<PulledFile> pull(PullRow row, {bool everything = false}) async {
    final destination = row.destination!;
    final cursor = everything ? null : asQsonString(_pulled(row.recordKey)['cursor']);
    final result = await extensions.pullRecords(row.hookKey, {
      'service': row.service,
      'destination': destination.toJson(),
      'cursor': ?cursor,
    }, timeout: pullTimeout);
    final format = asQsonString(result['format']);
    final content = asQsonString(result['content']);
    if (format != 'adif' || content == null) {
      throw ExtensionHostException('${row.label} answered a pull as "$format", which the app cannot import');
    }
    final idField = asQsonString(result['idField'])?.toLowerCase();
    return PulledFile(
      row: row,
      bytes: utf8.encode(content),
      filename: '${row.label} ${destination.label}.adi',
      idField: idField == null || idField.isEmpty ? null : idField,
      cursor: asQsonString(result['cursor']),
    );
  }

  /// What [file]'s [records] already are here, found by the ids they carry
  /// before any matching on call and time.
  Future<PullMatch> matchPull(PulledFile file, List<AdifRecord> records) async {
    final key = file.row.recordKey;
    final ids = [for (final record in records) ?file.idOf(record)];
    final live = await qsos.withExternalIds(key, ids);
    final gone = {
      for (final MapEntry(key: id, value: qso) in (await qsos.withExternalIds(key, ids, gone: true)).entries)
        if (!live.containsKey(id)) id: qso.uuid,
    };
    final pinned = <int, Qso>{};
    final goneRecords = <int, String>{};
    for (final record in records) {
      final id = file.idOf(record);
      if (id == null) continue;
      if (live[id] case final qso?) pinned[record.number] = qso;
      if (gone[id] case final uuid?) goneRecords[record.number] = uuid;
    }
    return PullMatch(
      pinned: pinned,
      unsent: {
        for (final qso in live.values)
          if (transferIsBehind(qso.data, key)) qso.uuid,
      },
      gone: goneRecords,
    );
  }

  /// Once [file] is imported, the contacts it left as the service holds them
  /// ([PullMatch.settled]) are up to date at the destination, so a push does
  /// not send them back: each of [added], and each of [merged] still holding
  /// what was written. One an edit or a sync reached since holds what the
  /// service lacks, and still owes it a push. With [advance], the next pull
  /// starts where this one ended; without, it fetches this one's records
  /// again.
  Future<void> recordPull(PulledFile file, {Set<String> added = const {}, Map<String, Map<String, dynamic>> merged = const {}, required bool advance}) async {
    final key = file.row.recordKey;
    final hashes = <String, Future<String?>>{};
    bool unmoved(Qso qso) {
      final written = merged[qso.uuid];
      if (written == null) return added.contains(qso.uuid);
      // `history` too: the write adds the pull's own entry to what it merged,
      // and `changedBy`, which names the write's maker at its own stamp.
      Map<String, dynamic> content(Map<String, dynamic> data) => {...data}
        ..remove('uuid')
        ..remove('updatedAtMillis')
        ..remove('changedBy')
        ..remove(qsoHistoryKey);
      return const DeepCollectionEquality().equals(content(qso.data), content(written));
    }

    final contacts = [
      for (final qso in await qsos.getMany([...added, ...merged.keys]))
        if (unmoved(qso)) qso,
    ];
    await qsos.writeTransfers(
      key,
      {
        // With its operation's content, as a push writes it: without, the
        // push reads a contact in an operation as changed since. A record
        // that has one keeps it: the service holds the contact as that
        // content, and an operation edit since is still owed a push.
        for (final qso in contacts)
          qso.uuid: {
            'operationHash': ?await (hashes[qso.operationUuid] ??= operationHashOf(qso.operationUuid)),
            ...?transferRecordOf(qso.data, key),
            'key': file.row.hookKey,
          },
      },
      sentFrom: {for (final qso in contacts) qso.uuid: asQsonNum(qso.data['updatedAtMillis'])?.toInt()},
    );
    if (!advance) return;
    final pulls = {...settings.jsonMapPref(_pullsPref)};
    // The real clock: it persists, and a pull is not undone by travelling
    // back past it.
    pulls[key] = {'cursor': ?file.cursor, 'atMillis': realNowMillis()};
    await settings.setJsonMapPref(_pullsPref, pulls);
  }

  /// What [hookKey] offers on [service] for [scope], or the problem it
  /// names instead.
  Future<(List<TransferDestination>, String?)> _destinationsFor(String hookKey, String service, PushScope scope, Set<String> calls) async {
    try {
      final offered = await extensions.suggestTransferDestinations(hookKey, {
        'service': service,
        'scope': scope.toJson(),
        'stationCalls': [...calls],
      });
      return ([for (final json in offered) TransferDestination.fromJson(json)], null);
    } on ExtensionHostException catch (e) {
      return (const <TransferDestination>[], e.message);
    }
  }

  /// Every suggestion the hooks make for [scope], each to a service its hook
  /// declared and can push to, the service's label and description standing
  /// in for ones it leaves out.
  ///
  /// A hook that fails to list its services, or to suggest, is a row with
  /// its error, per service it would have pushed to: dropped, it would read
  /// as nothing to push.
  Future<({List<_Offer> offers, List<PushServiceStatus> problems})> _offered(PushScope scope) async {
    final (byKey: services, failed: unlisted) = await extensions.transferServices();
    final (:items, failed: unsuggested) = await extensions.suggestPushes({
      'scope': scope.toJson(),
      if (scope is OperationPushScope) 'sent': ?asQsonMap(scope.operation.data[qsoTransferKey]),
    });
    final problems = <String, PushServiceStatus>{};
    void problem(String hookKey, String service, String label, String error) => problems.putIfAbsent(
      '$hookKey\u0000$service',
      () => PushServiceStatus(hookKey: hookKey, service: service, label: label, due: const [], sent: 0, problem: error),
    );
    for (final MapEntry(key: hookKey, value: error) in unsuggested.entries) {
      final declared = [
        for (final info in services.values)
          if (info.hookKey == hookKey && info.pushes) info,
      ];
      if (declared.isEmpty && unlisted.containsKey(hookKey)) problem(hookKey, hookKey, hookKey, error);
      for (final info in declared) {
        problem(hookKey, info.key, info.label, error);
      }
    }
    final result = <_Offer>[];
    for (final item in items) {
      final hookKey = item['hookKey'] as String;
      final service = asQsonString(item['service']) ?? '';
      if (unlisted[hookKey] case final error?) {
        problem(hookKey, service, asQsonString(item['label']) ?? service, error);
        continue;
      }
      // A hook pushes only to a service it declared: the write-back lands
      // under that key, and another hook's records live there.
      final info = services[service];
      if (info?.hookKey != hookKey) {
        debugPrint('[transfer] "$hookKey" suggested a push to "$service", a service it does not declare');
        continue;
      }
      // A hook that only pulls has no push to run.
      if (!info!.pushes) continue;
      final selector = QsoSelector.fromJson(asQsonMap(item['select']) ?? const {});
      // A suggestion stops selecting a contact once the push writes its
      // record, which lands under its own service: one naming no record, or
      // another service's, selects it again after every push, and its row is
      // never done.
      bool own(String? name) => name == null || name.toLowerCase() == service || name.toLowerCase().startsWith('$service:');
      if ((selector.notSentTo == null && selector.changedSince == null) || !own(selector.notSentTo) || !own(selector.changedSince)) {
        debugPrint('[transfer] "$hookKey" suggested "${item['key']}" without a notSentTo or changedSince of "$service"; it is ignored');
        continue;
      }
      result.add((
        hookKey: hookKey,
        item: {...item, 'label': asQsonString(item['label']) ?? info.label, 'description': asQsonString(item['description']) ?? info.description},
        service: service,
        selector: selector,
      ));
    }
    return (offers: result, problems: [...problems.values]);
  }

  /// The calls [qso] is owed to: those it was made under ([_stationCallsOf])
  /// less the one it worked. The export leaves a contact with its own station
  /// out of that call's file, so filed there it would have no record to send
  /// and fail on every push. A deleted contact keeps them all: a record sent
  /// there before still has to be withdrawn.
  List<String> _owedCallsOf(Qso qso, _PushLog log) {
    final calls = _stationCallsOf(qso, log);
    if (qso.deleted) return calls;
    final worked = qso.theirCall.trim().toUpperCase();
    return [
      for (final call in calls)
        if (call.toUpperCase() != worked) call,
    ];
  }

  /// The station callsigns a contact was made under, as the exporter files
  /// it ([contactUsesStationCall]): the calls it lists, else its segment's.
  /// A contact outside any operation has its own.
  List<String> _stationCallsOf(Qso qso, _PushLog log) {
    final listed = stationCallsOfOur(asQsonMap(qso.data['our']));
    if (listed != null) return listed;
    if (log.operation.uuid.isNotEmpty) {
      final calls = [
        for (final call in stationCallsOfData(log.segmented.effectiveAt(qso.startAtMillis)))
          if (call.isNotEmpty) call,
      ];
      if (calls.isNotEmpty) return calls;
    }
    return [if (qso.ourCall.isNotEmpty) qso.ourCall.toUpperCase()];
  }

  /// The operations [uuid]s name, each read once with its live contacts and
  /// segments; the empty uuid, or one gone, reads as an empty operation.
  /// [seed] is one already read.
  Future<_PushLog> Function(String uuid) _logReader({({Operation operation, List<Qso> qsos})? seed}) {
    _PushLog logOf(Operation operation, List<Qso> all) {
      final segmented = SegmentedOperation.from(operation: operation.data, qsos: all);
      return (
        operation: operation,
        qsos: all,
        segmented: segmented,
        perCall: allStationCallsOf(segmented, all.where((qso) => !qso.isEvent)).length >= 2,
        hash: operation.uuid.isEmpty ? null : operationHash(operation, all.where((qso) => qso.isEvent)),
      );
    }

    final byUuid = <String, Future<_PushLog>>{if (seed case (:final operation, :final qsos)) operation.uuid: Future.value(logOf(operation, qsos))};
    return (uuid) => byUuid[uuid] ??= () async {
      final operation = (uuid.isEmpty ? null : await operations.get(uuid)) ?? Operation(uuid: '', data: const {});
      return logOf(operation, operation.uuid.isEmpty ? const <Qso>[] : await qsos.forOperation(operation.uuid));
    }();
  }

  /// The scope's contacts, live and deleted.
  Future<List<Qso>> _contactsOf(PushScope scope) async => _withoutSharedDeletes(switch (scope) {
    OperationPushScope(:final operation) => await qsos.forOperation(operation.uuid, includeDeleted: true),
    ChasingPushScope(:final stationCall) => [
      for (final qso in await qsos.forOperation('', includeDeleted: true))
        if (!qso.isEvent && qso.ourCall.toUpperCase() == stationCall.trim().toUpperCase()) qso,
    ],
    LogPushScope(:final stationCall) => await _pushableHere(await qsos.forOurCall(stationCall, includeDeleted: true)),
  });

  /// [contacts] without those of a shared operation this device may not
  /// push ([push] refuses it as an [OperationPushScope]): sent, they would be
  /// refused at the write-back, with the service already holding them.
  Future<List<Qso>> _pushableHere(List<Qso> contacts) async {
    final refused = <String>{
      for (final uuid in {for (final qso in contacts) qso.operationUuid})
        if (WritePolicy.forMemberOperation(await memberAccessFor(operations.db, uuid)) != null) uuid,
    };
    return refused.isEmpty
        ? contacts
        : [
            for (final qso in contacts)
              if (!refused.contains(qso.operationUuid)) qso,
          ];
  }

  /// [contacts] with each tombstone's records for an id a live contact also
  /// holds there left out. That contact is the service's record now (a
  /// duplicate imported on two devices, one copy deleted): a delete owed for
  /// the tombstone would take the survivor's QSO from the service, while the
  /// survivor still reads as sent.
  Future<List<Qso>> _withoutSharedDeletes(List<Qso> contacts) async {
    final idsByKey = <String, Set<String>>{};
    for (final qso in contacts) {
      if (!qso.deleted) continue;
      for (final MapEntry(:key, :value) in (asQsonMap(qso.data[qsoTransferKey]) ?? const <String, dynamic>{}).entries) {
        if (asQsonString(asQsonMap(value)?['id']) case final id? when id.isNotEmpty) (idsByKey[key] ??= {}).add(id);
      }
    }
    if (idsByKey.isEmpty) return contacts;
    final held = <String, Set<String>>{for (final MapEntry(:key, value: ids) in idsByKey.entries) key: (await qsos.withExternalIds(key, ids)).keys.toSet()};
    return [
      for (final qso in contacts)
        if (!qso.deleted || asQsonMap(qso.data[qsoTransferKey]) == null)
          qso
        else
          Qso(
            uuid: qso.uuid,
            operationUuid: qso.operationUuid,
            deleted: true,
            purged: qso.purged,
            scoreCache: qso.scoreCache,
            data: {
              ...qso.data,
              qsoTransferKey: {
                for (final MapEntry(:key, :value) in asQsonMap(qso.data[qsoTransferKey])!.entries)
                  if (!(held[key]?.contains(asQsonString(asQsonMap(value)?['id'])) ?? false)) key: value,
              },
            },
          ),
    ];
  }

  /// Sends everything due in [row], one suggestion after another, adding
  /// to [outcome] as it goes, so a caller holding it knows what went before
  /// a throw. A contact two suggestions select goes with the first only.
  /// Only a push that ends with every record accepted marks an operation
  /// scope's operation processed (transfer.md §7); the Chasing and Logs
  /// scopes are no operation's to mark.
  Future<PushOutcome> push(PushScope scope, PushServiceStatus row, {PushOutcome? outcome, void Function(int done, int total)? onProgress}) async {
    if (!enabled) throw StateError('Pushing is off (EXP PUSH)');
    final destination = row.destination;
    if (destination == null) throw StateError('"${row.service}" names no destination to push to');
    // Refused before anything is sent: refused at the write-back instead, the
    // service would hold contacts with no id saved here, and the next push
    // would make copies. A shared operation is pushed from its owner's and
    // managers' devices only: the push writes its summary to the operation
    // record, and a member's partial copy of the log is a partial upload.
    final refusal = switch (scope) {
      OperationPushScope(:final operation) =>
        WritePolicy.forQso(operation: operation) ?? WritePolicy.forMemberOperation(await memberAccessFor(operations.db, operation.uuid)),
      ChasingPushScope(:final stationCall) => WritePolicy.forQso(operation: null, ourCall: stationCall),
      LogPushScope(:final stationCall) => WritePolicy.forQso(operation: null, ourCall: stationCall ?? ''),
    };
    if (refusal != null) throw refusal;
    final result = outcome ?? PushOutcome();
    final service = (await extensions.transferServices()).byKey[row.service];
    if (service == null || service.hookKey != row.hookKey || !service.pushes) {
      throw StateError('No extension sends to "${row.service}" any more');
    }
    final logOf = _logReader();
    final recordKey = transferKey(row.service, destination.id);
    final total = row.toSend + row.toDelete;
    final seen = <String>{};
    final touched = <String>{};
    var done = 0;
    // What already went is at the service, so its summary is recorded even
    // when a chunk throws; a failure recording it then must not replace the
    // chunk's own error.
    Future<void> recordSummaries() async {
      for (final uuid in touched) {
        if (uuid.isEmpty) continue;
        final held = (await qsos.forOperation(uuid)).where((qso) => !qso.isEvent && transferRecordOf(qso.data, recordKey) != null).length;
        await operations.recordTransfer(uuid, recordKey, {'key': row.hookKey, 'sentAtMillis': realNowMillis(), 'sentCount': held});
      }
    }

    try {
      for (final suggestion in row.due) {
        final contacts = [
          for (final qso in [...suggestion.contacts, ...suggestion.deletes])
            if (seen.add(qso.uuid)) qso,
        ];
        await _push(suggestion, destination, recordKey, contacts, service.chunkSize, logOf, result, touched, (count) => onProgress?.call(done += count, total));
      }
    } catch (_) {
      await recordSummaries().catchError((Object e, StackTrace stack) => ErrorReportingService.report(e, stack, context: 'transfer summary'));
      await _reportForReview(recordKey, '${service.label} · ${destination.label}', result);
      rethrow;
    }
    await recordSummaries();
    await _reportForReview(recordKey, '${service.label} · ${destination.label}', result);
    if (scope is OperationPushScope && result.failures.isEmpty) await operations.markExported(scope.operation.uuid);
    return result;
  }

  /// Keeps what [outcome] says about the contacts it reached in the Review
  /// Set for [recordKey]: those refused join it with the service's reason,
  /// and those that went leave it. A refused delete leaves it too: a deleted
  /// contact is not in the log to review. Never throws: what the push did
  /// is done whether or not the set is written.
  ///
  /// With `EXP LOGS` off no contact joins: a set opens only in the Logs
  /// view, and one written without it is never seen before it expires. Those
  /// that went still leave a set kept earlier, or turning Logs back on
  /// shows them as refused.
  Future<void> _reportForReview(String recordKey, String title, PushOutcome outcome) async {
    final reviewSets = this.reviewSets;
    if (reviewSets == null) return;
    final keeping = settings.experimentEnabled('logs') /* stored key, see experiments.yaml */;
    try {
      final failed = <String, String>{};
      final gone = <String>{};
      final held = {
        for (final qso in await qsos.getMany([...outcome.failures.keys])) qso.uuid: qso,
      };
      for (final MapEntry(key: uuid, value: message) in outcome.failures.entries) {
        if (held[uuid]?.deleted ?? true) {
          gone.add(uuid);
        } else {
          failed[uuid] = message;
        }
      }
      await reviewSets.report(source: reviewSource(recordKey), title: title, failed: keeping ? failed : const {}, settled: {...outcome.settled, ...gone});
      // Kept across restarts: left up, it says the list could not be
      // prepared beside a push row that now offers it.
      statusBar?.dismissNotice(_reviewNoticeKey(recordKey));
    } catch (e, stack) {
      outcome.reviewNotWritten = true;
      // Only where it can be followed: with Logs on there is a list to
      // prepare, and with refusals the push row still offers Push again.
      // Elsewhere the generic notice speaks for the failure.
      final statusBar = this.statusBar;
      ErrorReportingService.report(
        e,
        stack,
        context: 'transfer review set',
        notice: statusBar != null && keeping && outcome.failures.isNotEmpty
            ? ErrorNotice(statusBar, key: _reviewNoticeKey(recordKey), title: title, text: t.operation.export.push.reviewNotKept)
            : null,
      );
    }
  }

  static String _reviewNoticeKey(String recordKey) => 'transfer:review:$recordKey';

  /// Sends [contacts] of [suggestion] to [destination] in chunks of
  /// [chunkSize], one bounded crossing each so an interrupted push keeps what
  /// already landed, one station callsign at a time (the destination's, or
  /// each contact's own when it names none); records unchanged since they
  /// were sent are skipped, and every result the service gives is written
  /// back under [recordKey]
  /// (transfer.md §5–§7). The operations whose contacts it wrote go into
  /// [touched].
  Future<void> _push(
    PushSuggestion suggestion,
    TransferDestination destination,
    String recordKey,
    List<Qso> contacts,
    int chunkSize,
    Future<_PushLog> Function(String uuid) logOf,
    PushOutcome outcome,
    Set<String> touched,
    void Function(int count) advanced,
  ) async {
    final byCall = <String, List<Qso>>{};
    for (final qso in contacts) {
      final call = destination.stationCall ?? _owedCallsOf(qso, await logOf(qso.operationUuid)).firstOrNull ?? '';
      byCall.putIfAbsent(call, () => []).add(qso);
    }
    for (final MapEntry(key: call, value: contacts) in byCall.entries) {
      for (var start = 0; start < contacts.length; start += chunkSize) {
        final chunk = contacts.sublist(start, (start + chunkSize).clamp(0, contacts.length));
        // As stored now, not as the suggestion read them: a push run just
        // before this one may have sent these contacts and saved their ids,
        // and sending them again without one makes a copy at the service.
        final stored = {
          for (final qso in await qsos.getMany([for (final qso in chunk) qso.uuid])) qso.uuid: qso,
        };
        final fresh = [for (final qso in chunk) ?stored[qso.uuid]];
        // The revision each record is built from: an edit landing before
        // the write-back leaves its record behind, to go next time.
        final sentFrom = {for (final qso in fresh) qso.uuid: asQsonNum(qso.data['updatedAtMillis'])?.toInt()};
        final current = <String, Map<String, dynamic>>{};
        final records = await _recordsFor(suggestion, fresh, call, recordKey, logOf, outcome, current);
        // An unchanged record is not sent, but its revision moves forward,
        // or `changedSince` selects the contact again on every count.
        if (current.isNotEmpty) await qsos.writeTransfers(recordKey, current, sentFrom: sentFrom);
        if (records.isNotEmpty) {
          touched.addAll(await _send(suggestion, call, destination, recordKey, records, outcome, sentFrom));
        }
        advanced(chunk.length);
      }
    }
  }

  /// [chunk]'s `PushRecord`s: deletes by id, and each live contact's ADIF
  /// unless its hash matches its record under [recordKey], what that
  /// destination was last sent. A matching record that is behind the
  /// contact goes into [current], to be written back as it is.
  Future<List<Map<String, dynamic>>> _recordsFor(
    PushSuggestion suggestion,
    List<Qso> chunk,
    String call,
    String recordKey,
    Future<_PushLog> Function(String uuid) logOf,
    PushOutcome outcome,
    Map<String, Map<String, dynamic>> current,
  ) async {
    final payload = suggestion.payload;
    final records = <Map<String, dynamic>>[];
    final live = <String, List<Qso>>{};
    for (final qso in chunk) {
      if (qso.deleted) {
        // A record already cleared has nothing left to delete at the service.
        final sent = transferRecordOf(qso.data, recordKey);
        if (sent == null) {
          outcome.unchanged++;
          outcome.settled.add(qso.uuid);
          continue;
        }
        records.add({'uuid': qso.uuid, 'adif': const <String>[], 'deleted': true, 'id': ?sent['id'], '_operation': qso.operationUuid});
      } else {
        live.putIfAbsent(qso.operationUuid, () => []).add(qso);
      }
    }
    for (final MapEntry(key: operationUuid, value: contacts) in live.entries) {
      final log = await logOf(operationUuid);
      final errors = <String, String>{};
      final adif = await exports.adifRecordsByQso(
        log.operation,
        contacts,
        stationCall: call,
        log: log.operation.uuid.isEmpty ? null : (qsos: log.qsos, segmented: log.segmented, perCall: log.perCall),
        mainHandler: asQsonString(payload['mainHandler']),
        includeFieldsFrom: [...?asQsonList(payload['includeFieldsFrom'])?.whereType<String>()],
        includePrivateData: payload['includePrivateData'] == true,
        omit: [...?asQsonList(payload['omit'])?.whereType<String>()],
        errors: errors,
      );
      for (final qso in contacts) {
        final lines = adif[qso.uuid];
        // Edited since it was counted into a contact with [call] itself: the
        // export leaves it out, and it is no longer owed here ([_owedCallsOf]).
        if (lines == null && errors[qso.uuid] == null && qso.theirCall.trim().toUpperCase() == call.toUpperCase()) continue;
        if (lines == null) {
          outcome.failures[qso.uuid] = errors[qso.uuid] ?? 'No ADIF record could be written for this contact';
          continue;
        }
        final sent = transferRecordOf(qso.data, recordKey);
        final hash = recordHash(lines);
        if (sent != null && sent['hash'] == hash) {
          if (transferIsBehind(qso.data, recordKey) || sent['operationHash'] != log.hash) {
            current[qso.uuid] = {...sent, 'operationHash': ?log.hash};
          }
          outcome.unchanged++;
          outcome.settled.add(qso.uuid);
          continue;
        }
        records.add({'uuid': qso.uuid, 'adif': lines, 'id': ?sent?['id'], '_hash': hash, '_operation': qso.operationUuid, '_operationHash': log.hash});
      }
    }
    return records;
  }

  /// Sends [records] and writes back what the service said; answers the
  /// operations whose contacts it changed.
  Future<Set<String>> _send(
    PushSuggestion suggestion,
    String call,
    TransferDestination destination,
    String recordKey,
    List<Map<String, dynamic>> records,
    PushOutcome outcome,
    Map<String, int?> sentFrom,
  ) async {
    final List<Map<String, dynamic>> results;
    final timeout = pushTimeoutFor(records.length);
    try {
      results = await extensions.pushRecords(suggestion.hookKey, timeout: timeout, {
        'service': suggestion.service,
        'timeLimitMillis': timeout.inMilliseconds,
        'stationCall': call,
        'destination': destination.toJson(),
        'records': [
          for (final record in records)
            {...record}
              ..remove('_hash')
              ..remove('_operation')
              ..remove('_operationHash'),
        ],
      });
    } on HookTimeoutException {
      // The hook may still be sending this chunk, and the service may hold
      // some of it with no id saved here: sending the next chunk, or this
      // one again, before it answers is how copies are made. A hook that
      // throws stops the push for the same reason, as it is: it may have
      // sent part of the chunk before it did.
      throw const PushTimedOut();
    }
    final byUuid = {for (final result in results) ?asQsonString(result['uuid']): result};
    final writes = <String, Map<String, dynamic>?>{};
    final touched = <String>{};
    for (final record in records) {
      final uuid = record['uuid'] as String;
      final result = byUuid[uuid];
      // Any `error` at all, not only a string: a JS Error crosses the bridge
      // as `{}`, and read as no error it records a refused contact as sent.
      final error = switch (result?['error']) {
        _ when result == null => 'The service gave no answer for this contact',
        null => null,
        final String text => text,
        final other => 'The service refused this contact ($other)',
      };
      if (error != null) {
        outcome.failures[uuid] = error;
        continue;
      }
      if (record['deleted'] == true) {
        writes[uuid] = null;
        outcome.deleted++;
      } else {
        writes[uuid] = {
          'key': suggestion.hookKey,
          'id': ?(asQsonString(result!['id']) ?? record['id']),
          'sentAtMillis': realNowMillis(),
          'hash': record['_hash'],
          'operationHash': ?record['_operationHash'],
        };
        outcome.sent++;
      }
      outcome.settled.add(uuid);
      touched.add(record['_operation'] as String);
    }
    await qsos.writeTransfers(recordKey, writes, sentFrom: sentFrom);
    return touched;
  }

  /// The content [operationUuid] writes into its contacts' records now
  /// ([operationHash]); null for contacts in no operation. Null too, and
  /// reported, when the operation cannot be read: a record without it reads
  /// as written from other content, which costs a later push the contacts it
  /// offers again, never the import or pull writing it.
  Future<String?> operationHashOf(String operationUuid) async {
    try {
      return (await _logReader()(operationUuid)).hash;
    } catch (e, stack) {
      ErrorReportingService.report(e, stack, context: 'transfer:operationHash');
      return null;
    }
  }

  /// What [operation] writes into its contacts' records beyond their own
  /// data: its fields and its segments' [events], without the bookkeeping
  /// that moves on every status change (status, transfer summaries,
  /// timestamps, the maker of each version), which would make every contact
  /// read as changed after each.
  ///
  /// Keys are sorted, and null or empty values dropped, at every depth: a
  /// status change rewrites the events with empty fields filled in, and a
  /// copy sync brings back may hold its keys in another order, neither of
  /// which is an edit.
  static String operationHash(Operation operation, Iterable<Qso> events) {
    Object? normal(Object? value) => switch (value) {
      Map() => {
        for (final key in value.keys.map((k) => '$k').toList()..sort())
          if (normal(value[key]) case final item? when item != '' && (item is! Map || item.isNotEmpty)) key: item,
      },
      List() => [for (final item in value) normal(item)],
      _ => value,
    };
    final canonical = jsonEncode(
      normal({
        'operation': {
          for (final MapEntry(:key, :value) in operation.data.entries)
            if (key != 'status' && key != qsoTransferKey && key != 'changedBy' && !key.endsWith('Millis')) key: value,
        },
        'segments': [
          for (final event in events)
            {
              'startAtMillis': event.startAtMillis,
              'event': asQsonString(asQsonMap(event.data['event'])?['event']),
              'operation': asQsonMap(event.data['event'])?['operation'],
            },
        ],
      }),
    );
    return sha256.convert(utf8.encode(canonical)).toString();
  }

  /// What a record set is compared by: the hash of exactly the lines sent.
  static String recordHash(List<String> lines) => sha256.convert(utf8.encode(lines.join('\n'))).toString();
}
