// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The contacts other logging programs log, captured and held until the
// operator decides whether to add them to an operation's log. The listening
// itself is the extensions' listener integrations
// (docs/extensions/integrations.md#listeners), which hand what they hear
// here through `host.captures`.
//
// App-wide, like the buffer it fills (`InboundCaptures`), independent of
// which operation is open. Routing a capture INTO an operation's log is a
// second, separate decision, made per listener and sender — [addingTo] —
// since the buffer exists specifically so captures survive while no
// operation wants them yet.

import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart';

import 'package:halo_i18n/halo_i18n.dart';
import 'chase_station.dart';
import 'error_reporting_service.dart';
import 'extensions/retired_listeners.dart' show listenerIdOf;
import 'lookup_queue_service.dart';
import 'settings_service.dart';
import 'status_bar_service.dart';
import 'udp_multicast.dart' show computerName, isThisDevice;

class InboundQsoListenerService extends ChangeNotifier {
  final SettingsService settings;
  final InboundCaptureRepository captures;
  final QsosRepository qsos;
  final OperationsRepository operations;
  final LookupQueueService lookupQueue;

  /// Where the contacts waiting are counted, and a capture failure gets
  /// ANNOUNCED. Listening runs app-wide off a
  /// setting, usually with the Integrations panel closed — a warning that only
  /// renders inside that panel is invisible exactly when it matters, and
  /// the queued QSOs are unreplayable. Optional only for tests.
  final StatusBarService? statusBar;

  /// How long a failed capture waits before its retry — tests shrink it.
  final Duration captureRetryInterval;

  /// Whether an address is this device's own ([isThisDevice]); tests stand
  /// in for the network.
  final Future<bool> Function(String address) isOwnAddress;

  /// The name an address's computer goes by on the network ([computerName]);
  /// tests stand in for the network.
  @visibleForTesting
  Future<String?> Function(String address) lookUpName;

  /// How long an address stays among those [heard] after its last message.
  final Duration heardLapse;

  /// The short name of the program [listener] hears, for the footer's count
  /// of the contacts waiting; null leaves that listener's out, as the
  /// Integrations dialog does while it is off.
  final String? Function(String listener) programName;

  /// Ticks when what [programName] answers may have changed: the extensions
  /// answering what they offer, or one installed or removed.
  final Listenable? programsChanged;

  static String? _listenerItself(String listener) => listener;

  InboundQsoListenerService({
    required this.settings,
    required this.captures,
    required this.qsos,
    required this.operations,
    required this.lookupQueue,
    this.statusBar,
    this.captureRetryInterval = const Duration(seconds: 5),
    this.isOwnAddress = isThisDevice,
    this.lookUpName = computerName,
    this.heardLapse = const Duration(hours: 1),
    this.programName = _listenerItself,
    this.programsChanged,
  }) {
    _operationsHeard = [
      // Heard after the operator may already have switched a sender on in
      // the new operation: that one stays.
      operations.creations.listen((uuid) => unawaited(settings.stopInboundAdding(except: uuid))),
      operations.deletions.listen((uuid) => unawaited(_stopAddingToDeleted(uuid))),
    ];
    _waitingHeard = captures.watchPending().listen((rows) {
      _waiting = rows;
      _showWaiting();
    });
    // A listener switched off takes its contacts out of the count.
    _waitingTold.addListener(_showWaiting);
  }

  late final StreamSubscription<List<InboundCaptureRow>> _waitingHeard;
  late final _waitingTold = Listenable.merge([settings, ?programsChanged]);
  List<InboundCaptureRow> _waiting = const [];
  String? _waitingText;

  static const _waitingKey = 'inboundQsos:waiting';

  /// Says in the footer how many contacts wait for the operator, and from
  /// which programs, for as long as any do. One still being captured or
  /// added is not waiting: counted, it would flash up as a switched-on
  /// sender's contacts arrive. One that fails to be added is, once the
  /// attempt is over.
  void _showWaiting() {
    if (_disposed) return;
    final counts = <String, int>{};
    for (final row in _waiting) {
      if (_inFlight.containsKey(row.dedupeKey) || _claimed.contains(row.uuid)) continue;
      final name = programName(listenerIdOf(row.source));
      if (name != null) counts[name] = (counts[name] ?? 0) + 1;
    }
    final count = counts.values.sum;
    final text = count == 0 ? null : t.operation.import.waitingStatus(count: count, programs: joinList([...counts.keys]));
    if (text == _waitingText) return;
    _waitingText = text;
    if (text == null) {
      statusBar?.clear(_waitingKey);
    } else {
      statusBar?.setMessage(key: _waitingKey, icon: 'lan-pending', text: text);
    }
  }

  late final List<StreamSubscription<String>> _operationsHeard;

  /// Why the most recent capture insert failed, if any failure is still
  /// unresolved (a successful retry clears it). `.report` never shows
  /// anything on screen, and a capture
  /// that fails to write is a QSO the source program will never resend —
  /// without this (and the retry queue behind it) a database error at the
  /// moment a datagram arrives loses the QSO invisibly. Rendered by the
  /// Integrations panel AND pushed to the status bar ([_setCaptureError]) — the
  /// panel is usually closed while listening runs.
  String? captureError;

  /// Captures whose insert threw, held in memory and retried on a timer.
  /// The queue does not survive a quit — but the failing resource IS the
  /// database, so there is nowhere durable to spool them; the visible
  /// [captureError] is what turns "lost invisibly" into "lost loudly" in
  /// the worst case.
  final List<({String source, String dedupeKey, Map<String, dynamic> qso, String? sender})> _captureRetryQueue = [];
  Timer? _captureRetryTimer;

  /// A retry drain can be mid-flight when [dispose] runs (the timer nulls
  /// itself at entry, so cancel can't reach it) — this is what keeps that
  /// drain from notifying a disposed notifier or re-arming a leaked timer.
  bool _disposed = false;

  /// How long a sender's contacts keep being added to an operation after
  /// the last one was, or after the operator switched it on.
  static const addingLapse = Duration(hours: 6);

  /// The operation the contacts captured under [source] from [sender] are
  /// added to as they arrive, or null while they wait for the operator; a
  /// null [sender] is one that came without saying who sent it, and
  /// [InboundCaptureRepository.chasing] the Chasing log. The operator
  /// switches each listener's sender on in one operation's Integrations
  /// panel, or Chasing's (`listenerIdOf` names the listener of a [source]),
  /// and it stays on, whichever is open, until it is switched on in another,
  /// a new operation is created, or [addingLapse] passes with nothing added.
  String? addingTo(String source, String? sender) {
    final listener = listenerIdOf(source);
    final adding = settings.inboundAdding.firstWhereOrNull((adding) => adding.listener == listener && adding.sender == sender);
    // Real time: the stamp persists, so it outlives a session's travelled
    // clock (docs/design/time.md).
    if (adding == null || realNowMillis() - adding.lastMillis > addingLapse.inMilliseconds) return null;
    return adding.operation;
  }

  /// Adds the contacts captured under [source] from [sender] to
  /// [operationUuid] as they arrive, from now on.
  Future<void> startAdding(String source, String? sender, String operationUuid) async {
    await _addedFrom(source, sender, operationUuid);
  }

  /// Holds the contacts captured under [source] from [sender] for the
  /// operator again.
  Future<void> stopAdding(String source, String? sender) => settings.setInboundAdding(listenerIdOf(source), sender, null);

  /// A contact added under a switch keeps it on for another [addingLapse].
  Future<void> _addedFrom(String source, String? sender, String operationUuid) =>
      settings.setInboundAdding(listenerIdOf(source), sender, (operation: operationUuid, lastMillis: realNowMillis()));

  Future<void> _stopAddingToDeleted(String operationUuid) async {
    final operation = await operations.get(operationUuid);
    if (operation == null || operation.deleted) await settings.stopInboundAdding(operation: operationUuid);
  }

  /// The addresses a listener heard a message from in the last
  /// [heardLapse], each with the extensions that heard it: a program there
  /// may not have logged a contact yet, and its row is where the operator
  /// switches it on before it does. One gone quiet for longer is dropped: a
  /// computer that left the network, or got another address.
  Map<String, Set<String>> get heard => {for (final MapEntry(:key, :value) in _heard.entries) key: value.keys.toSet()};

  /// By address, then by the extension that heard it, when it last did, by
  /// the real clock: a Timer counts the lapse.
  final _heard = <String, Map<String, int>>{};
  Timer? _heardSweep;

  /// When [extensionKey]'s listener last heard [sender], by the real clock,
  /// or null when it has not in the last [heardLapse].
  int? heardAtMillis(String extensionKey, String sender) => _heard[sender]?[extensionKey];

  /// Ticks as a listener hears an address again, at most once a second for
  /// each: what shows how lately each was heard follows it, while the rest
  /// of the panel is told only of a new address ([heard]).
  Listenable get heardAgain => _heardAgain;
  final _heardAgain = ValueNotifier(0);

  /// [extensionKey]'s listener heard a message from [sender].
  void heardFrom(String extensionKey, String sender) {
    if (_disposed) return;
    final now = realNowMillis();
    final byExtension = _heard[sender] ??= {};
    final before = byExtension[extensionKey];
    byExtension[extensionKey] = now;
    _heardSweep ??= Timer.periodic(heardLapse ~/ 60, (_) => _sweepHeard());
    if (before == null) {
      notifyListeners();
    } else if (now - before >= 1000) {
      _heardAgain.value++;
    }
  }

  void _sweepHeard() {
    final cutoff = realNowMillis() - heardLapse.inMilliseconds;
    var dropped = false;
    _heard.removeWhere((_, byExtension) {
      final count = byExtension.length;
      byExtension.removeWhere((_, lastMillis) => lastMillis < cutoff);
      dropped |= byExtension.length != count;
      return byExtension.isEmpty;
    });
    if (_heard.isEmpty) {
      _heardSweep?.cancel();
      _heardSweep = null;
    }
    if (dropped) notifyListeners();
  }

  /// The name [address]'s computer goes by on the network, or null while
  /// it is looked up and when it has none. Looked up once per address, and
  /// listeners are told when a name arrives.
  String? computerNameOf(String address) {
    if (_names.containsKey(address)) return _names[address];
    _names[address] = null;
    unawaited(
      lookUpName(address).catchError((Object _) => null).then((name) {
        if (name == null || _disposed) return;
        _names[address] = name;
        notifyListeners();
      }),
    );
    return null;
  }

  final _names = <String, String?>{};

  /// Why [qso] cannot be a capture, worded for an extension's author, or
  /// null when it can.
  static String? captureRefusal(Map<String, dynamic> qso) {
    final their = qso['their'];
    final call = their is Map ? their['call'] : null;
    if (call is! String || call.trim().isEmpty) return 'a contact needs their.call';
    if (qso['startAtMillis'] is! int) return 'a contact needs startAtMillis, in milliseconds';
    return null;
  }

  /// A contact a listener integration heard (`host.captures.add`), under
  /// [source], the integration's id. Null when it is taken, otherwise why
  /// not. Without a [dedupeKey], the key is made of the station call, their
  /// call, band, mode and start time, the key the app's own N1MM listener
  /// gave a contact without N1MM's id, so a contact it captured before the
  /// extensions took over is not captured again.
  /// Without a [sender], it is added under the switch for contacts that
  /// came without one ([addingTo]).
  Future<String?> captureFromListener(String source, Map<String, dynamic> qso, {String? dedupeKey, String? sender}) async {
    final refused = captureRefusal(qso);
    if (refused != null) return refused;
    final our = qso['our'];
    final myCall = our is Map && our['call'] is String ? our['call'] as String : '';
    _log(source, qso);
    final call = (qso['their'] as Map)['call'];
    try {
      await captureIncoming(
        source: source,
        dedupeKey: dedupeKey ?? [myCall, call, qso['band'], qso['mode'], qso['startAtMillis']].join('|'),
        qso: qso,
        sender: sender,
      );
    } catch (error, stack) {
      // A failed insert is retried and noticed inside; what fails after it,
      // adding the contact to the operation, would reach only the
      // extension, as a string.
      ErrorReportingService.report(error, stack, context: 'InboundQsoListenerService:capture-route');
      rethrow;
    }
    return null;
  }

  /// The program changed the contact [source] captured under [dedupeKey]
  /// (`host.captures.replace`): one still waiting becomes [qso], and one in a
  /// log takes the fields the program changed, keeping what the operator or
  /// a lookup put there since. False when [source] captured none under that
  /// key; see [_followed] for [following] and [sender]. [qso] must pass
  /// [captureRefusal] first.
  Future<bool> replaceFromListener(String source, String dedupeKey, Map<String, dynamic> qso, {Set<String> following = const {}, String? sender}) async {
    try {
      final row = await _followed(source, dedupeKey, following, sender);
      if (row == null) return false;
      final operationUuid = row.addedToOperation;
      if (operationUuid != null && operationUuid != InboundCaptureRepository.dropped) {
        final logged = await qsos.get(row.uuid);
        if (logged != null && !logged.deleted) {
          final operation = await _target(operationUuid);
          var data = mergeConcurrentEdit(
            base: _forOperation(row.uuid, row.qso, operation),
            current: logged.data,
            edited: _forOperation(row.uuid, qso, operation),
          );
          // What a lookup found is about the call it looked up.
          final their = asQsonMap(data['their']);
          if (their != null && their['call'] != logged.theirCall) {
            data = {
              ...data,
              'their': {...their}
                ..remove('guess')
                ..remove('lookups'),
            };
          }
          final edited = Qso(uuid: logged.uuid, operationUuid: logged.operationUuid, data: data);
          await qsos.update(edited, basedOn: logged, source: QsoChangeSource(source));
          lookupQueue.enqueueAll([edited], force: false);
        }
      }
      _log(source, qso, verb: 'replaced');
      await captures.replaceData(row.uuid, qso);
      return true;
    } catch (error, stack) {
      ErrorReportingService.report(error, stack, context: 'InboundQsoListenerService:replace');
      rethrow;
    }
  }

  /// The program deleted the contact [source] captured under [dedupeKey]
  /// (`host.captures.delete`): one still waiting is dropped, and one in a log
  /// is deleted there, which the operator can undo. False when [source]
  /// captured none under that key; see [_followed] for [following] and
  /// [sender].
  Future<bool> deleteFromListener(String source, String dedupeKey, {Set<String> following = const {}, String? sender}) async {
    try {
      final row = await _followed(source, dedupeKey, following, sender);
      if (row == null) return false;
      debugPrint('[inbound-qso] deleted ($source) ${row.qso['their'] is Map ? (row.qso['their'] as Map)['call'] : '?'}');
      // Either way the row stays: a late copy of the contact's first
      // broadcast must not capture it again.
      final operationUuid = row.addedToOperation;
      if (operationUuid == null) {
        await captures.drop(row.uuid);
      } else if (operationUuid != InboundCaptureRepository.dropped) {
        final logged = await qsos.get(row.uuid);
        if (logged != null && !logged.deleted) await qsos.softDelete(logged, source: QsoChangeSource(source));
      }
      return true;
    } catch (error, stack) {
      ErrorReportingService.report(error, stack, context: 'InboundQsoListenerService:delete');
      rethrow;
    }
  }

  /// The capture under [dedupeKey] that [source] may follow, once whatever
  /// is adding it to a log has finished: its own, or one the app's own
  /// listener for a program in [following] captured before the extensions
  /// took over, which no one else follows.
  ///
  /// Only for [sender], the address the edit or delete came from, when the
  /// contact came from there too, or when the operator has switched it on:
  /// another computer of the program's own network. A program broadcasts the
  /// key with the contact, so anyone on the network can name it. A contact
  /// that came without a sender has none to hold an edit to.
  Future<InboundCaptureRow?> _followed(String source, String dedupeKey, Set<String> following, String? sender) async {
    // Without the waits, an edit reads the row as still waiting while its
    // add logs the old contact, and a delete drops a row its add then logs.
    await _inFlight[dedupeKey];
    var row = await captures.byDedupeKey(dedupeKey);
    final adding = row == null ? null : _adding[row.uuid];
    if (adding != null) {
      await adding;
      row = await captures.byDedupeKey(dedupeKey);
    }
    if (row == null) return null;
    final followable = row.source == source || (following.contains(row.source) && const {n1mmSource, wsjtxSource}.contains(row.source));
    if (!followable) return null;
    if (row.sender != null && row.sender != sender && (sender == null || addingTo(source, sender) == null)) {
      debugPrint('[inbound-qso] ignored ($source) a change to $dedupeKey from ${sender ?? 'an unknown sender'}, not ${row.sender}');
      return null;
    }
    return row;
  }

  void _log(String source, Map<String, dynamic> qso, {String verb = 'captured'}) {
    final their = qso['their'] as Map;
    debugPrint('[inbound-qso] $verb ($source) ${their['call']} on ${qso['band']}/${qso['mode']}');
  }

  /// Dedupe keys with a capture mid-flight. `capture()`'s unique index makes
  /// two datagrams for one contact a single ROW, but not a single QSO: the
  /// second copy arrives while the first's `addToOperation` has yet to reach
  /// `markAdded`, reads the row as still pending, and logs it again. A WSJT-X
  /// with two outgoing interfaces ticked sends every datagram twice,
  /// microseconds apart, so without this every auto-routed QSO lands twice.
  final Map<String, Future<void>> _inFlight = {};

  /// [sender] is the address the contact came from, null when nothing says.
  @visibleForTesting
  Future<void> captureIncoming({required String source, required String dedupeKey, required Map<String, dynamic> qso, String? sender}) async {
    // A copy of a capture already in flight has nothing to add: it is the
    // same row, and that row's routing is already under way.
    if (_inFlight.containsKey(dedupeKey)) return;
    final settled = Completer<void>();
    _inFlight[dedupeKey] = settled.future;
    try {
      await _captureIncoming(source: source, dedupeKey: dedupeKey, qso: qso, sender: sender);
    } finally {
      unawaited(_inFlight.remove(dedupeKey));
      settled.complete();
      _showWaiting();
    }
  }

  Future<void> _captureIncoming({required String source, required String dedupeKey, required Map<String, dynamic> qso, String? sender}) async {
    final InboundCaptureRow row;
    try {
      row = await captures.capture(source: source, dedupeKey: dedupeKey, qsoData: qso, sender: sender);
    } catch (e, st) {
      // A streak report, not one per attempt: the retry loop below re-enters
      // here every interval, and a device already refusing writes gains
      // nothing from a Sentry upload per tick.
      ErrorReportingService.reportIfRepeated(_captureFailureKey, e, st, context: 'InboundQsoListenerService:capture');
      _captureRetryQueue.add((source: source, dedupeKey: dedupeKey, qso: qso, sender: sender));
      _setCaptureError(e.toString());
      _scheduleCaptureRetry();
      return;
    }
    ErrorReportingService.recordSuccess(_captureFailureKey);
    // A resent duplicate datagram for a capture already added is returned
    // by `capture()` as the SAME existing row, `addedToOperation` included —
    // routing it through `addToOperation` again would log the QSO twice.
    if (row.addedToOperation != null) return;
    // The stored row's sender, not this datagram's: a copy of a capture
    // already stored is that row, whoever sent the copy.
    final from = row.sender;
    final operationUuid = addingTo(row.source, from);
    // Kept on only while still on for that operation: a Stop, or a new
    // operation, while the contact was being added must not be undone.
    if (operationUuid != null && (await addToOperation(operationUuid, [row])).isNotEmpty && addingTo(row.source, from) == operationUuid) {
      await _addedFrom(row.source, from, operationUuid);
    }
  }

  /// The captures an [addToOperation] has taken, kept once added: a caller's
  /// rows are a snapshot, still unmarked until the database says otherwise,
  /// and a second call with them — a second tap — would log each contact
  /// twice.
  final _claimed = <String>{};

  /// The captures an [addToOperation] is adding now, each to when it has
  /// finished, marking them added included.
  final _adding = <String, Future<void>>{};

  static const _captureFailureKey = 'inbound-capture';
  static const _captureNoticeKey = 'inboundQsos:captureFailed';

  /// The failure is announced on the status bar as well as the panel field:
  /// listening runs app-wide with the Integrations panel usually closed, and a
  /// warning only that panel renders is invisible exactly when the queued,
  /// unreplayable QSOs are at risk.
  void _setCaptureError(String? error) {
    if (captureError == error) return;
    captureError = error;
    if (error == null) {
      statusBar?.dismissNotice(_captureNoticeKey);
    } else {
      statusBar?.showNotice(
        key: _captureNoticeKey,
        icon: 'database-alert',
        text: t.operation.import.captureFailed(error: error),
        persist: false,
      );
    }
    if (!_disposed) notifyListeners();
  }

  /// Re-inserts everything in [_captureRetryQueue], re-queueing (and
  /// re-arming the timer) for whatever fails again. `capture()`'s
  /// unique-index dedupe makes a retry of an entry that actually committed
  /// harmless. A fixed short interval, no backoff: the queue only exists
  /// while the database is refusing writes, and each attempt is one cheap
  /// local insert.
  void _scheduleCaptureRetry() {
    _captureRetryTimer ??= Timer(captureRetryInterval, () async {
      _captureRetryTimer = null;
      final batch = List.of(_captureRetryQueue);
      _captureRetryQueue.clear();
      for (var i = 0; i < batch.length; i++) {
        final entry = batch[i];
        try {
          await captureIncoming(source: entry.source, dedupeKey: entry.dedupeKey, qso: entry.qso, sender: entry.sender);
        } catch (e, st) {
          // captureIncoming's own catch covers the insert; a throw here is
          // the post-insert routing (addingTo, addToOperation) — the
          // entry itself IS durably captured and visible as pending, but the
          // REST of the batch must not be dropped with the queue already
          // cleared. Reported at once: the insert before it ends any streak.
          ErrorReportingService.report(e, st, context: 'InboundQsoListenerService:retryRoute');
          _captureRetryQueue.addAll(batch.sublist(i + 1));
          if (!_disposed) _scheduleCaptureRetry();
          return;
        }
        if (_disposed) return;
      }
      if (_captureRetryQueue.isEmpty && captureError != null) {
        _setCaptureError(null);
      }
    });
  }

  /// Adds [rows] to [operationUuid]'s log, or with
  /// [InboundCaptureRepository.chasing] to the Chasing log, applying the operation's own
  /// station call regardless of what each capture recorded (the same policy
  /// ADIF import uses — `qsoForStation` in `qso_merge.dart`), stamping the
  /// operator and position the way the logging panel does for a hand-logged
  /// contact — the parsers stay pure, and who was at the key is a fact of the
  /// operation the capture lands in, not of the datagram — running the
  /// normal online lookup on whatever succeeded, and marking those rows
  /// added — even if a later row in the batch throws, via `finally`, so a
  /// QSO that fails partway through a large "add the whole backlog" batch
  /// leaves only the rows that never got written still pending, rather than
  /// re-adding (duplicating) every row that already landed the next time
  /// this runs. One batched `markAdded`/`enqueueAll` call for the whole
  /// batch, not one per row — a large backlog would otherwise trigger a
  /// reactive `watchPending` re-run (and an Integrations panel rebuild) for
  /// every single row.
  Future<List<Qso>> addToOperation(String operationUuid, List<InboundCaptureRow> rows) async {
    final pending = rows.where((r) => r.addedToOperation == null && !_claimed.contains(r.uuid)).toList();
    if (pending.isEmpty) return const [];
    _claimed.addAll(pending.map((r) => r.uuid));
    final settled = Completer<void>();
    for (final row in pending) {
      _adding[row.uuid] = settled.future;
    }

    final added = <Qso>[];
    final addedUuids = <String>[];
    try {
      final operation = await _target(operationUuid);
      for (final row in pending) {
        final data = _forOperation(row.uuid, row.qso, operation);
        // A travelled clock may not log into a real operation. The capture
        // stays in `inbound_captures` unmarked — dropping it would lose a
        // contact another program already believes it logged — and shows in
        // the operation's Integrations panel, which is where the operator picks it
        // up. Nothing re-drives the backlog on its own: a later datagram
        // carries only its own row, so the panel is the recovery path.
        //
        // A travelled clock's refusal is logged rather than reported: its
        // notice says "add /T or /TEST to the station callsign", which is
        // advice for someone who just typed a contact, not for a program that
        // sent one. A shared operation's says why this device cannot log
        // there, which is the one thing the waiting count does not.
        final Qso qso;
        try {
          qso = await qsos.add(operation?.uuid ?? operationUuid, data, origin: QsoChangeSource(row.source));
        } on WriteRefused catch (refusal) {
          debugPrint('[inbound-qso] refused into $operationUuid, left pending: $refusal');
          if (refusal.kind != WriteRefusalKind.travel) ErrorReportingService.noticeWriteRefused(refusal);
          break;
        }
        added.add(qso);
        addedUuids.add(row.uuid);
      }
    } finally {
      try {
        _claimed.removeAll(pending.map((r) => r.uuid).where((uuid) => !addedUuids.contains(uuid)));
        if (addedUuids.isNotEmpty) await captures.markAdded(addedUuids, operationUuid);
        if (added.isNotEmpty) lookupQueue.enqueueAll(added, force: false);
      } finally {
        for (final row in pending) {
          unawaited(_adding.remove(row.uuid));
        }
        settled.complete();
        _showWaiting();
      }
    }
    return added;
  }

  /// The operation the captures marked [operationUuid] went to: Chasing's
  /// stand-in, as it stands now, for [InboundCaptureRepository.chasing].
  Future<Operation?> _target(String operationUuid) async =>
      operationUuid == InboundCaptureRepository.chasing ? chasingStandIn(settings) : await operations.get(operationUuid);

  /// Capture [uuid]'s [qso] as it is logged into [operation]: under the
  /// capture's own uuid, which is how an edit the program sends later finds
  /// the QSO, with the operation's station call and its operator, and in
  /// Chasing's stand-in (no uuid) the chasing location, as a contact logged
  /// there by hand carries it.
  Map<String, dynamic> _forOperation(String uuid, Map<String, dynamic> qso, Operation? operation) {
    final stationCall = operation != null && operation.stationCalls.length == 1 ? operation.stationCalls.first : null;
    var data = (stationCall == null || stationCall.isEmpty) ? qso : qsoForStation(qso, stationCall);
    // Both parsers report an operator only where the datagram named one
    // DIFFERENT from its own station call — an unconditional one would
    // block this stamp on every capture, since `qsoWithOperator` reads a
    // value already present as a fact it must not overwrite.
    if (operation != null) data = qsoWithOperator(data, operation);
    if (operation != null && operation.uuid.isEmpty) data = qsoWithChaseLocation(data, operation.data);
    return {...data, 'uuid': uuid};
  }

  /// The app is quitting: stops retrying. Not [dispose]: the Integrations
  /// panel may still be listening as the window goes.
  void closeForExit() {
    _captureRetryTimer?.cancel();
    _captureRetryTimer = null;
    _heardSweep?.cancel();
    _heardSweep = null;
    unawaited(_waitingHeard.cancel());
    _waitingTold.removeListener(_showWaiting);
  }

  @override
  void dispose() {
    _disposed = true;
    _captureRetryTimer?.cancel();
    _heardSweep?.cancel();
    _heardAgain.dispose();
    _waitingTold.removeListener(_showWaiting);
    unawaited(_waitingHeard.cancel());
    for (final subscription in _operationsHeard) {
      unawaited(subscription.cancel());
    }
    super.dispose();
  }
}

/// The sources the app's own N1MM and WSJT-X listeners captured under, before
/// the extensions took the listening over: their captures can still be
/// waiting, or followed by the extension that listens for the same program.
const n1mmSource = 'n1mm';
const wsjtxSource = 'wsjtx';
