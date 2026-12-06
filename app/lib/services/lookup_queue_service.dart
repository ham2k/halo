// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Background callsign-lookup queue: QSOs get logged immediately and their
// online lookups (QRZ, HamDB…) run afterwards, off the logging path, so a
// slow or absent network never delays the operator. Results are merged back
// onto the stored QSO via `QsosRepository.update`, and the operation view's
// drift watch stream repaints the row on its own.
//
// Lookups run strictly one at a time — each is its own small `lookupCall`
// bridge round-trip, never a single large batch call, so the user's own
// debounced typing lookups (and any other extension traffic) interleave
// freely with a long queue instead of waiting behind it. Results are
// *applied* in small batches instead of per-lookup: every `update` restamps
// the row, which re-arms the operation view's debounced full-log rescore
// and the sync engine's push debounce, so writing after every (often >1s)
// network lookup would trigger a rescore and a sync round per QSO. Grouping
// writes lands them within one debounce window apiece.

import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart' show CallLookup;

import 'error_reporting_service.dart';
import 'status_bar_service.dart';

class LookupQueueService {
  /// Same shape as `ExtensionService.lookupCall` — injected as a function so
  /// tests don't need a JS runtime.
  final CallLookup lookup;

  /// [lookup] for an operation without assistance, when the operator has
  /// confirmed going online anyway (`ExtensionService.lookupCallDespiteAssistance`).
  /// Null falls back to [lookup].
  final CallLookup? lookupDespiteAssistance;

  /// Settles a contact's guess again from what it already stores
  /// (`ExtensionService.resolveCallInfo`) — for a contact whose online answer
  /// is in and that has been edited since. Null skips it (tests that only
  /// exercise the online path).
  final Future<Map<String, dynamic>?> Function(Map<String, dynamic> qso)? resolve;
  final QsosRepository qsos;
  final OperationsRepository operations;
  final StatusBarService statusBar;

  /// Whether the extension runtime is up (`ExtensionService.ready`). The
  /// lookup function returns null while the runtime is booting or
  /// restarting after a crash — without this gate a batch queued at app
  /// launch would drain instantly, reporting "N of N" with zero lookups
  /// actually performed. Null skips the gate (tests, or a always-ready host).
  final bool Function()? lookupReady;

  /// How long one drain run will wait, in total, for [lookupReady] before
  /// giving up and processing anyway (overridable for tests).
  final Duration runtimeWaitBudget;

  /// Whether the app believes it has no internet. While it does the queue
  /// holds rather than drains: every entry here is an ONLINE lookup by
  /// definition (see `_needsOnlineLookup`), so draining offline spends a
  /// timeout per QSO to write nothing.
  ///
  /// Holding, not dropping, and this is the one lookup path where that is
  /// right: these are logged QSOs being enriched in the background, and the
  /// answer is as good in an hour as it is now. The operator's own typed
  /// lookups take the opposite rule — they fail fast and are never replayed,
  /// because a lookup for a call typed ten minutes ago is worthless by the
  /// time it would land. Null skips the gate (tests).
  final bool Function()? isOffline;

  /// Edges of the offline state. The queue holds while offline, and nothing
  /// else would ever restart it: its entries were enqueued while
  /// [_ensureProcessing] was refusing, so no later enqueue is coming to carry
  /// them along.
  final Stream<bool>? offlineChanges;

  LookupQueueService({
    required this.lookup,
    this.lookupDespiteAssistance,
    this.resolve,
    required this.qsos,
    required this.operations,
    required this.statusBar,
    this.lookupReady,
    this.isOffline,
    this.offlineChanges,
    this.runtimeWaitBudget = const Duration(seconds: 20),
  }) {
    offlineChanges?.listen((offline) {
      if (!offline) _ensureProcessing();
    });
  }

  /// Status-bar item key for queue progress.
  static const statusKey = 'lookup_queue_progress';

  /// How many completed lookups are merged per write burst — see the header
  /// comment on why writes are grouped.
  static const _applyBatchSize = 8;

  final List<_PendingLookup> _queue = [];
  final Set<String> _queuedUuids = {};

  /// The contacts whose lookup is queued or running and not yet written
  /// back, with their operations — see [settlingIn].
  final Map<String, String> _unsettled = {};

  /// Whether a contact of [operationUuid] has a lookup this queue is about to
  /// write back: queued or running, and the app online, since offline the
  /// queue holds its entries until it is back. A rescore that folds such a
  /// contact before the write has to fold the whole log again after it
  /// (`OperationRuntimeState.scheduleRescore`).
  bool settlingIn(String operationUuid) => !(isOffline?.call() ?? false) && _unsettled.containsValue(operationUuid);

  void _settled(List<String> uuids) {
    for (final uuid in uuids) {
      if (!_queuedUuids.contains(uuid)) _unsettled.remove(uuid);
    }
    uuids.clear();
  }

  bool _processing = false;

  /// Above this many QSOs accepted in one [enqueueAll], the batch shows
  /// progress. At or below it, nothing is shown at all.
  static const _progressThreshold = 3;

  // Progress counters for the status bar: `_batchTotal` accumulates while
  // work keeps arriving and both reset once no tracked work is left, so a
  // later enqueue starts a fresh "0 of N" batch instead of continuing an old
  // one. They count only the entries marked progress-worthy, since a silent
  // and a tracked lookup can be in flight in the same queue at once.
  int _batchTotal = 0;
  int _batchDone = 0;

  // One-entry cache for the lookup context: batches overwhelmingly come
  // from a single operation, so this avoids one operations-table read (and
  // JSON decode) per QSO without inventing real cache machinery.
  Operation? _cachedOperation;

  /// Completes when the queue is idle — for tests and callers that need to
  /// observe a drained queue; enqueuing itself never waits on this.
  Future<void> get idle => Future.wait([_processing ? (_idleCompleter ??= Completer<void>()).future : Future<void>.value(), ..._resolving]);
  Completer<void>? _idleCompleter;
  final Set<Future<void>> _resolving = {};

  /// Queues [qso] for a background online lookup. Event markers, deleted
  /// QSOs, and too-short calls (mirroring `lookupCall`'s own gate) are
  /// skipped, as is anything already waiting in the queue. A QSO that
  /// already carries online lookup data is skipped too — pass [force] (the
  /// explicit "Lookup all QSOs" refresh) to re-run those as well. An edit
  /// that may change what a stored guess has to say goes to [settle].
  ///
  /// Never shows progress: one QSO is one QSO however it got here, and an
  /// operator logging a run of contacts shouldn't see a "Callsign lookups"
  /// bar chattering away for what's ordinary background enrichment, even
  /// when several land close enough together to look like one batch. Only
  /// [enqueueAll] can cross [_progressThreshold], because only it knows how
  /// many QSOs arrived together.
  void enqueue(Qso qso, {bool force = false}) {
    _enqueueOne(qso, force: force);
    _ensureProcessing();
  }

  /// The shared body of [enqueue] and [enqueueAll]. Returns the queued entry,
  /// or null if the QSO was skipped — [enqueueAll] counts what it returns to
  /// decide whether the batch is big enough to be worth a status bar, which
  /// is why the skips have to be visible to the caller rather than swallowed
  /// here.
  _PendingLookup? _enqueueOne(Qso qso, {required bool force, bool despiteAssistance = false}) {
    // An incomplete call would send a callbook the letters around the `?`.
    if (!qso.isRealContact || qso.theirCall.length < 3 || qso.hasIncompleteCall) return null;
    if (!force && _hasOnlineLookup(qso)) return null;
    if (!_queuedUuids.add(qso.uuid)) {
      // Already waiting from an ordinary enqueue: the confirmed pass takes
      // it over, or that entry would run local-only and this one never run.
      if (despiteAssistance) {
        for (final waiting in _queue) {
          if (waiting.qsoUuid == qso.uuid) waiting.despiteAssistance = true;
        }
      }
      return null;
    }
    final entry = _PendingLookup(qso.uuid, qso.operationUuid)..despiteAssistance = despiteAssistance;
    _queue.add(entry);
    _unsettled[qso.uuid] = qso.operationUuid;
    return entry;
  }

  /// Batch lookup: the explicit "Lookup all QSOs" action (default [force]:
  /// true, refreshes even already-enriched QSOs), command-added QSOs
  /// (`logging_controls.dart`'s `addQso` handling) and rows adopted from an
  /// inbound capture — the last two [force]: false, since those never carry
  /// real online data yet, so there's nothing to preserve by skipping, but
  /// it shouldn't silently start forcing refreshes if that ever changes.
  /// SEED skips this path entirely (`skipOnlineLookup` on its
  /// interpretation) since its QSOs are fabricated test data.
  ///
  /// **Size decides the status bar, not the caller.** A handful of QSOs is
  /// over before a progress bar has said anything useful, whoever asked for
  /// it; a few hundred is worth reporting even when nobody asked, because
  /// the alternative is minutes of serialized network round-trips with no
  /// sign the app is doing anything. So progress is marked here, after the
  /// loop, once the accepted count is known — the entries are stamped only
  /// then, and skipped QSOs never count toward the threshold or the total.
  ///
  /// One progress update for the whole batch — an enqueue-time update per
  /// QSO would rebuild the status bar N times in a single synchronous burst.
  ///
  /// [despiteAssistance] goes online for an operation without assistance —
  /// only for a batch the operator confirmed (`confirmLookupDespiteAssistance`).
  void enqueueAll(Iterable<Qso> qsos, {bool force = true, bool despiteAssistance = false}) {
    final accepted = <_PendingLookup>[];
    for (final qso in qsos) {
      final entry = _enqueueOne(qso, force: force, despiteAssistance: despiteAssistance);
      if (entry != null) accepted.add(entry);
    }
    if (accepted.length > _progressThreshold) {
      for (final entry in accepted) {
        entry.showProgress = true;
      }
      _batchTotal += accepted.length;
      _showProgress();
    }
    _ensureProcessing();
  }

  /// `source` values that always meant "a real network fetch answered"
  /// before `online` (LookupResult, extensions/sdk/src/types.ts) existed to
  /// say so directly. A QSO enriched before this flag shipped has no
  /// `online` key on any of its stored `their.lookups` entries at all — an
  /// unqualified flag check alone would read every one of them as
  /// unenriched and silently re-queue the operator's entire existing log
  /// for a live QRZ/Ham2K Lookup fetch the moment each QSO is next opened.
  /// This is a closed, backward-compatibility-only list for data that
  /// predates the flag: it must never grow — a NEW source proves itself via
  /// `online: true` on its own results, not by being added here.
  static const _legacySourcesBeforeOnlineFlag = {'qrz.com', 'services.ham2k.net'};

  /// Whether the stored record already carries an answer that required a
  /// real network fetch — generically, via `online: true` on the stored
  /// lookup entry, never by checking which `source` produced it (except for
  /// the closed legacy set above, for data written before that flag
  /// existed). A source sets `online` itself, only on a result it could not
  /// have produced with `ctx.online` false (qrz.com, services.ham2k.net);
  /// everything else — the offline annotation step, `call-history`,
  /// `call-notes`, a POTA/SOTA answer that happened to hit their local
  /// reference-data cache rather than the network — omits it and so never
  /// counts here, without this queue needing to know any of those sources
  /// by name.
  bool _hasOnlineLookup(Qso qso) {
    final lookups = asQsonList(asQsonMap(qso.data['their'])?['lookups'])?.whereType<Map<dynamic, dynamic>>();
    if (lookups == null) return false;
    return lookups.any(_isOnlineLookup);
  }

  /// Whether one stored or fresh lookup entry took a network fetch; see
  /// [_hasOnlineLookup].
  static bool _isOnlineLookup(Map<dynamic, dynamic> l) =>
      l['online'] == true || (!l.containsKey('online') && _legacySourcesBeforeOnlineFlag.contains(l['source']));

  void _ensureProcessing() {
    if (_processing) return;
    _processing = true;
    unawaited(_drain());
  }

  Future<void> _drain() async {
    final completed = <_CompletedLookup>[];
    // Looked up, with or without an answer, and not yet past the write that
    // follows ([settlingIn]).
    final looked = <String>[];
    var waitBudget = runtimeWaitBudget;
    try {
      while (_queue.isNotEmpty) {
        // Removing from the dedup set *now* (not after the lookup) means an
        // explicit re-request arriving while this entry's lookup is in
        // flight queues a fresh attempt instead of being silently dropped.
        // The whole offline gate, and per entry rather than once at the top:
        // an outage that starts partway through a long queue would otherwise
        // spend a timeout on every remaining QSO. Entries are left where they
        // are, and the recovery edge above starts the drain again.
        if (isOffline?.call() ?? false) break;
        final entry = _queue.removeAt(0);
        _queuedUuids.remove(entry.qsoUuid);

        // Hold (bounded) while the extension runtime is booting/restarting,
        // rather than burning the whole queue on null results.
        while (lookupReady != null && !lookupReady!() && waitBudget > Duration.zero) {
          const step = Duration(milliseconds: 250);
          await Future<void>.delayed(step);
          waitBudget -= step;
        }

        try {
          final result = await _lookupOne(entry);
          if (result != null) completed.add(result);
        } catch (e) {
          // One failed lookup (network, runtime restart…) must not stall the
          // rest of the queue — the QSO just keeps whatever data it had.
          debugPrint('[lookup queue] lookup failed for ${entry.qsoUuid}: $e');
        }
        looked.add(entry.qsoUuid);
        if (entry.showProgress) {
          _batchDone += 1;
          _showProgress();
        }

        if (completed.length >= _applyBatchSize || _queue.isEmpty) {
          await _applyResults(completed);
          completed.clear();
          _settled(looked);
        }
      }
    } finally {
      if (completed.isNotEmpty) {
        try {
          await _applyResults(completed);
        } catch (e) {
          debugPrint('[lookup queue] failed to apply results: $e');
        }
      }
      _settled(looked);
      _processing = false;
      // Only once nothing tracked is left waiting. A drain can end with a
      // reported batch still outstanding — the offline `break` above holds
      // its entries, and a fresh `enqueueAll` can land during the `await`
      // just above, where [_ensureProcessing] sees `_processing` still true
      // and leaves the entries for the re-arm below. Zeroing either one
      // strands the item the operator is looking at: the resumed drain
      // counts `_batchDone` against a zero `_batchTotal`, hits the guard in
      // [_showProgress], and the bar never moves again — while the lookups
      // it describes quietly finish. `setProgress` self-dismisses only at
      // 1.0, so a stranded item is there for the rest of the session.
      if (!_queue.any((entry) => entry.showProgress)) {
        _batchTotal = 0;
        _batchDone = 0;
      }
      _cachedOperation = null;
      _idleCompleter?.complete();
      _idleCompleter = null;
      // The results above are written while `_processing` is still true, and
      // that write is long enough (a database round-trip) for the recovery
      // edge to land inside it — where [_ensureProcessing] sees a queue
      // already draining and does nothing. Nothing else would ever restart
      // it: these entries were enqueued before the outage, so no later
      // enqueue is coming to carry them. Re-armed here, once the flag is
      // down, rather than by moving the write.
      if (_queue.isNotEmpty && !(isOffline?.call() ?? false)) _ensureProcessing();
    }
  }

  /// Settles saved [qso]'s guess again from what it stores, and nothing more:
  /// an edit to its entries or refs may change what the guess has to say,
  /// and saving an edit never starts a network lookup. Not for opening a
  /// record or logging a new one — neither changes the entries the guess was
  /// settled against, and each would cost a write or a runtime call.
  void settle(Qso qso) {
    if (!qso.isRealContact || qso.theirCall.length < 3 || qso.hasIncompleteCall) return;
    _resolveNow(qso.uuid);
  }

  /// Settles the stored contact [uuid]'s guess again ([resolve]) and writes
  /// it through the same guards as a lookup. Not queued: it asks no source
  /// anything, so neither the offline hold nor the progress count is about
  /// it, and behind a long queue an edit would wait minutes to show.
  void _resolveNow(String uuid) {
    final resolve = this.resolve;
    if (resolve == null) return;
    final settling = _settle(uuid, resolve);
    _resolving.add(settling);
    unawaited(settling.whenComplete(() => _resolving.remove(settling)));
  }

  /// [_resolveNow]'s work. Never completes with an error, so [idle] never
  /// rethrows one.
  Future<void> _settle(String uuid, Future<Map<String, dynamic>?> Function(Map<String, dynamic> qso) resolve) async {
    try {
      final qso = await qsos.get(uuid);
      if (qso == null || qso.deleted) return;
      final result = await resolve(qso.data);
      if (result == null || (result['guess'] == null && result['lookups'] == null)) {
        // No runtime yet, a timeout, or stored data for a call since
        // corrected: the stored guess stands until the next settling.
        debugPrint('[lookup queue] settle skipped for $uuid: no answer');
        return;
      }
      await _applyOne(_CompletedLookup(_PendingLookup(qso.uuid, qso.operationUuid), qso.theirCall, result, readAtMillis: qso.updatedAtMillis));
    } catch (e, st) {
      debugPrint('[lookup queue] failed to settle $uuid: $e');
      ErrorReportingService.report(e, st, context: 'lookup-queue:resolve');
    }
  }

  /// Runs the (network) lookup for one entry. Reads, no writes — the merge
  /// happens later in `_applyResults`, in a batch.
  Future<_CompletedLookup?> _lookupOne(_PendingLookup entry) async {
    // Re-read rather than trusting the enqueue-time snapshot: the QSO may
    // have been edited or deleted while earlier entries were processed.
    final qso = await qsos.get(entry.qsoUuid);
    if (qso == null || !qso.isRealContact) return null;
    final call = qso.theirCall;
    if (call.length < 3 || qso.hasIncompleteCall) return null;

    if (_cachedOperation?.uuid != entry.operationUuid) {
      _cachedOperation = await operations.get(entry.operationUuid);
    }
    final lookup = entry.despiteAssistance ? lookupDespiteAssistance ?? this.lookup : this.lookup;
    final result = await lookup(call, qso: qso.data, operation: _cachedOperation?.data ?? const {}, online: true);
    // Nothing came back (runtime down mid-call) — leave the record alone.
    if (result == null || (result['guess'] == null && result['lookups'] == null)) return null;
    return _CompletedLookup(entry, call, result, readAtMillis: qso.updatedAtMillis);
  }

  Future<void> _applyResults(List<_CompletedLookup> completed) async {
    for (final item in completed) {
      try {
        await _applyOne(item);
      } catch (e, st) {
        // The write path that actually persists a lookup onto a QSO — a
        // failure here means the lookup ran but nothing got saved, which
        // reads to the operator as "lookups just don't work."
        debugPrint('[lookup queue] failed to apply result for ${item.entry.qsoUuid}: $e');
        ErrorReportingService.report(e, st, context: 'lookup-queue:apply-result');
      }
    }
  }

  Future<void> _applyOne(_CompletedLookup item) async {
    // Re-read: the network round-trip is the long pole, and an edit made
    // meanwhile must not be clobbered by our older snapshot. Only the nested
    // guess/lookups are replaced — manually entered top-level `their` fields
    // (name, grid…) always win over the guess (see Qso model) and are left
    // untouched.
    final current = await qsos.get(item.entry.qsoUuid);
    if (current == null || current.deleted) return;
    // The callsign was corrected while the lookup was in flight — this
    // result belongs to a different station; the corrected call gets its
    // own lookup when (re-)enqueued.
    if (current.theirCall != item.call) return;

    final their = asQsonMap(current.data['their']) ?? <String, dynamic>{};
    var result = item.result;
    // The answer was settled against the record as it was read, and the
    // record has moved since — an edit to the entries or refs the guess is
    // settled against. Written as it stands, it would bring back what that
    // edit overruled, so it is settled again against the record as it is.
    final resolve = this.resolve;
    if (resolve != null && current.updatedAtMillis != item.readAtMillis) {
      final settled = await resolve({
        ...current.data,
        'their': {...their, 'guess': result['guess'] ?? their['guess'], 'lookups': result['lookups'] ?? their['lookups']},
      });
      // Unsettled, it is settled against what the edit overruled; the record
      // keeps what it has until the next lookup or settling.
      if (settled == null || settled['guess'] == null) {
        debugPrint('[lookup queue] ${item.entry.qsoUuid} moved during its lookup and did not settle again; not written');
        return;
      }
      result = {...result, 'guess': settled['guess'], 'lookups': settled['lookups'] ?? result['lookups']};
    }
    final newGuess = result['guess'];
    final newLookups = result['lookups'];

    // Fail-safe against a crossed lookup result. The merged guess is seeded
    // from the callsign we asked for (annotate.ts always sets `guess.call` to
    // the uppercased lookup call), so a guess whose call disagrees is a result
    // that got mixed up in flight — persisting it is exactly the reported
    // "wrong station's name on a QSO" bug. Drop it rather than write it, and
    // log loudly: this path is unreproduced locally, so a hit in the wild is
    // the trace we need. A guess with no `call` at all still passes through.
    final guessCall = asQsonString(asQsonMap(newGuess)?['call']);
    if (guessCall != null && guessCall.toUpperCase() != item.call.toUpperCase()) {
      debugPrint(
        '[lookup queue] DROPPED crossed result: asked for ${item.call}, '
        'guess was for $guessCall (qso ${item.entry.qsoUuid})',
      );
      ErrorReportingService.report(
        StateError('crossed lookup result: asked for ${item.call}, guess was for $guessCall'),
        StackTrace.current,
        context: 'lookup-queue:crossed-result',
      );
      return;
    }

    // A degraded result (offline, or a source erroring) must not wipe
    // richer stored data: the pipeline always returns at least the offline
    // annotation entry, so "sources that answered" is the real signal. Only
    // write when the new result covers every source already stored. A stored
    // guess filed as a lookup (`stored-guess`, the lookups pipeline's
    // `resolveCallInfo`) is no source: no lookup ever answers as one, and
    // requiring it would refuse every lookup the contact gets from then on.
    //
    // A result that brings an online answer need cover only the stored
    // ONLINE sources. A local one (an offline callsign set, a notes file) can
    // stop answering for good — the set removed, or swapped for a smaller
    // one — and required, it would refuse every lookup from then on, the
    // online answer the contact is queued for included. An online source
    // that is missing may only be failing for now, so it stays required.
    Iterable<Map<dynamic, dynamic>> entriesOf(dynamic lookups) => (asQsonList(lookups) ?? const []).whereType<Map<dynamic, dynamic>>();
    final fresh = entriesOf(newLookups);
    final freshOnline = fresh.any(_isOnlineLookup);
    final required = {
      for (final l in entriesOf(their['lookups']))
        if (!freshOnline || _isOnlineLookup(l)) l['source'],
    }.whereType<String>().toSet().difference(const {'stored-guess'});
    if (!fresh.map((l) => l['source']).whereType<String>().toSet().containsAll(required)) return;

    // Identical result — don't dirty the record: an update restamps
    // `updatedAtMillis` and re-syncs the row, and a vacuous newer stamp can
    // even win the last-write-wins merge against another device's real edit.
    const eq = DeepCollectionEquality();
    if (eq.equals(newGuess, their['guess']) && eq.equals(newLookups, their['lookups'])) return;

    // Enrichment is a write like any other, so the travelled clock refuses it
    // on a real contact. Caught rather than propagated only so one refused
    // contact does not stop the queue for every other one — the refusal
    // stands, the enrichment is simply not applied.
    //
    // The batch counter counts contacts ATTEMPTED, so a travelled bulk
    // re-lookup over real contacts still runs to "N of N" having written
    // nothing. Acceptable only because travel is developer-only and every
    // refusal is on the console; a progress bar that means something else to
    // an ordinary operator would not be.
    try {
      await qsos.update(
        Qso(
          uuid: current.uuid,
          operationUuid: current.operationUuid,
          data: {
            ...current.data,
            'their': {...their, 'guess': ?asQsonMap(newGuess), 'lookups': ?asQsonList(newLookups)},
          },
          deleted: current.deleted,
          scoreCache: current.scoreCache,
        ),
        // `current` was just read, but the row can still move in the gap — an
        // operator edit landing mid-lookup must not be reverted by this write.
        basedOn: current,
        // A guess the app went and fetched, not something the operator
        // changed — so it leaves the operation's lifecycle alone.
        operatorEdit: false,
        source: QsoChangeSource.lookup,
      );
    } on WriteRefused catch (refusal) {
      debugPrint('[lookups] enrichment skipped for ${current.uuid}: $refusal');
    }
  }

  void _showProgress() {
    // Guards the silent majority: every lookup below the threshold drains
    // with `_batchTotal` still 0, and each one still reaches here through
    // the drain's per-entry update.
    if (_batchTotal == 0) return;
    statusBar.setProgress(
      key: statusKey,
      icon: 'account-search',
      title: 'Callsign lookups',
      text: '$_batchDone of $_batchTotal',
      value: _batchDone / _batchTotal,
    );
  }
}

class _PendingLookup {
  final String qsoUuid;
  final String operationUuid;

  /// Set by [LookupQueueService.enqueueAll] after its loop, once the batch
  /// is known to be large enough to report — never at construction, because
  /// the count that decides it isn't known until the last QSO is in.
  bool showProgress = false;

  /// From a batch the operator confirmed going online for despite the
  /// operation's assistance being off ([LookupQueueService.enqueueAll]).
  bool despiteAssistance = false;

  _PendingLookup(this.qsoUuid, this.operationUuid);
}

class _CompletedLookup {
  final _PendingLookup entry;

  /// The callsign the lookup was issued for — compared against the stored
  /// record again at apply time.
  final String call;
  final Map<String, dynamic> result;

  /// The record's `updatedAtMillis` when [result] was asked for — the guess
  /// in it is settled against that record (see `_applyOne`).
  final int? readAtMillis;
  const _CompletedLookup(this.entry, this.call, this.result, {required this.readAtMillis});
}
