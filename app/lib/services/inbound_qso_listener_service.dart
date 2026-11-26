// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Listens for another logging program's QSOs on the network and buffers them
// until the operator decides whether to add them to an operation's log — see
// "Listen for other apps" (HALO-306). Two DIFFERENT protocols, both
// started and stopped together off one setting:
//   - N1MM Logger+'s UDP broadcast: a `<contactinfo>` XML datagram once per
//     QSO logged. `<contactreplace>`/delete messages are not handled — see
//     `n1mm_contact_info.dart`'s header.
//   - WSJT-X's own UDP protocol: multicast, binary, a "QSO Logged" message
//     once the operator accepts its Log QSO dialog — see
//     `wsjtx_qso_logged.dart`'s header. NOT a variant of N1MM's protocol,
//     despite both existing to answer the same operator need.
//
// App-wide, like the buffer it fills (`InboundCaptures`): the listener starts
// and stops with `SettingsService.listenForOtherAppsEnabled`, independent of
// which operation is open. Routing a capture INTO an operation's log is a
// second, separate decision — [receivingOperationUuid] — since the buffer
// exists specifically so captures survive while no operation wants them yet.

import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart';

import 'package:halo_i18n/halo_i18n.dart';
import 'error_reporting_service.dart';
import 'lookup_queue_service.dart';
import 'settings_service.dart';
import 'status_bar_service.dart';
import 'protocols/protocol_sockets.dart';
import 'udp_datagram.dart';
import 'udp_multicast.dart' show isThisDevice;

class InboundQsoListenerService extends ChangeNotifier {
  final SettingsService settings;
  final InboundCaptureRepository captures;
  final QsosRepository qsos;
  final OperationsRepository operations;
  final LookupQueueService lookupQueue;

  /// Where a capture failure gets ANNOUNCED. Listening runs app-wide off a
  /// setting, usually with the Integrations panel closed — a warning that only
  /// renders inside that panel is invisible exactly when it matters, and
  /// the queued QSOs are unreplayable. Optional only for tests.
  final StatusBarService? statusBar;

  /// How long a failed capture waits before its retry — tests shrink it.
  final Duration captureRetryInterval;

  /// Whether an address is this device's own ([isThisDevice]); tests stand
  /// in for the network.
  final Future<bool> Function(String address) isOwnAddress;

  /// The sockets it listens on, shared with extensions listening to the same
  /// protocols (`host.protocols`): a port and group is one socket.
  final ProtocolSockets sockets;

  InboundQsoListenerService({
    required this.settings,
    required this.captures,
    required this.qsos,
    required this.operations,
    required this.lookupQueue,
    this.statusBar,
    this.captureRetryInterval = const Duration(seconds: 5),
    this.isOwnAddress = isThisDevice,
    ProtocolSockets? sockets,
  }) : sockets = sockets ?? ProtocolSockets.shared {
    settings.addListener(_onSettingsChanged);
    _onSettingsChanged();
  }

  StreamSubscription<UdpDatagram>? _n1mmSubscription;
  int? _n1mmBoundPort;

  StreamSubscription<UdpDatagram>? _wsjtxSubscription;
  int? _wsjtxBoundPort;
  String? _wsjtxBoundGroup;

  /// When each protocol last delivered ANY datagram — not just a QSO. This
  /// is what the settings dialog's status light reads: RadioInfo/Heartbeat
  /// chatter proves the network path and the configured address/port are
  /// right even on a day nobody has logged a contact yet, which a QSO-only
  /// signal couldn't tell the operator.
  int? n1mmLastReceivedAtMillis;
  int? wsjtxLastReceivedAtMillis;

  /// Why binding/joining failed, if it did — e.g. the port is already held
  /// by another program, or the configured address doesn't parse. `.report`
  /// (called alongside setting this) only logs and uploads; it never shows
  /// anything on screen, so without this field a failed bind was completely
  /// silent — a status light that never turns green looks identical to
  /// "nothing has arrived yet" and "this is broken and will never work".
  /// Cleared on the next (re)start attempt, successful or not, so a stale
  /// error doesn't linger after the operator fixes the setting that caused it.
  String? n1mmError;
  String? wsjtxError;

  /// Why the most recent capture insert failed, if any failure is still
  /// unresolved (a successful retry clears it). Same reasoning as
  /// [n1mmError]: `.report` never shows anything on screen, and a capture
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

  /// The operation currently receiving captures as they arrive, or null if
  /// none is. Set by the Integrations panel when the operator turns "add to this
  /// operation" on, cleared when they turn it off or the operation view
  /// closes. Only one operation can receive at a time: the ask is "if the
  /// operator switches operations, we stop adding QSOs", which a single slot
  /// gives for free, without needing a stack that tracks every open
  /// OperationView.
  String? receivingOperationUuid;

  void setReceivingOperation(String? operationUuid) {
    if (receivingOperationUuid == operationUuid) return;
    receivingOperationUuid = operationUuid;
    notifyListeners();
  }

  /// Stops receiving for [operationUuid] specifically — a closing
  /// OperationView must not clear a DIFFERENT operation's receiver that took
  /// over after it opened.
  void stopReceivingFor(String operationUuid) {
    if (receivingOperationUuid == operationUuid) setReceivingOperation(null);
  }

  void _onSettingsChanged() {
    final on = settings.listenForOtherAppsEnabled;
    if (on && settings.n1mmProtocolEnabled) {
      if (_n1mmBoundPort != settings.n1mmListenPort) _startN1mm();
    } else {
      _stopN1mm();
    }
    if (on && settings.wsjtxProtocolEnabled) {
      if (_wsjtxBoundPort != settings.wsjtxListenPort || _wsjtxBoundGroup != settings.wsjtxMulticastGroup) {
        _startWsjtx();
      }
    } else {
      _stopWsjtx();
    }
  }

  void _startN1mm() {
    _stopN1mm();
    final port = settings.n1mmListenPort;
    _n1mmBoundPort = port;
    debugPrint('[inbound-qso] binding N1MM UDP broadcast on port $port');
    _n1mmSubscription = sockets
        .datagrams(port: port)
        .listen(
          _onN1mmDatagram,
          onError: (Object e, StackTrace st) {
            debugPrint('[inbound-qso] N1MM listen error on port $port: $e');
            ErrorReportingService.report(e, st, context: 'InboundQsoListenerService:listenN1mm');
            n1mmError = e.toString();
            notifyListeners();
          },
        );
  }

  void _stopN1mm() {
    _n1mmSubscription?.cancel();
    _n1mmSubscription = null;
    _n1mmBoundPort = null;
    // Also runs at the start of every (re)start attempt, so a stale error
    // never survives past the next bind — successful or not.
    if (n1mmError != null) {
      n1mmError = null;
      notifyListeners();
    }
  }

  void _startWsjtx() {
    _stopWsjtx();
    final port = settings.wsjtxListenPort;
    final group = settings.wsjtxMulticastGroup;
    _wsjtxBoundPort = port;
    _wsjtxBoundGroup = group;
    debugPrint('[inbound-qso] listening for WSJT-X on $group:$port');
    _wsjtxSubscription = sockets
        .datagrams(port: port, group: group)
        .listen(
          _onWsjtxDatagram,
          onError: (Object e, StackTrace st) {
            debugPrint('[inbound-qso] WSJT-X listen error on $group:$port: $e');
            ErrorReportingService.report(e, st, context: 'InboundQsoListenerService:listenWsjtx');
            wsjtxError = e.toString();
            notifyListeners();
          },
        );
  }

  void _stopWsjtx() {
    _wsjtxSubscription?.cancel();
    _wsjtxSubscription = null;
    _wsjtxBoundPort = null;
    _wsjtxBoundGroup = null;
    if (wsjtxError != null) {
      wsjtxError = null;
      notifyListeners();
    }
  }

  void _onN1mmDatagram(UdpDatagram datagram) {
    // Not `notifyListeners()`: WSJT-X's sibling handler below can fire many
    // times a second during heavy decode traffic, and the Integrations panel
    // rebuilding on every one of those (nobody displays this field there)
    // would be pure waste. The settings dialog's status light polls this
    // field on its own timer instead of listening for it.
    n1mmLastReceivedAtMillis = nowMillis();
    final N1mmContactInfo? info;
    try {
      info = parseN1mmContactInfo(utf8.decode(datagram.data, allowMalformed: true));
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'InboundQsoListenerService:parseN1mm');
      return;
    }
    // Every OTHER datagram N1MM broadcasts lands here too (RadioInfo,
    // lookupinfo, ...) — ignored silently rather than logged per-datagram,
    // since N1MM sends RadioInfo on an interval and would otherwise spam
    // the console for as long as listening stays on.
    if (info == null) return;
    _log('N1MM', info.qso);
    unawaited(captureIncoming(source: n1mmSource, dedupeKey: n1mmDedupeKey(info), qso: info.qso, sender: datagram.sender));
  }

  void _onWsjtxDatagram(UdpDatagram datagram) {
    // See the note on `_onN1mmDatagram` — deliberately not `notifyListeners()`.
    wsjtxLastReceivedAtMillis = nowMillis();
    final WsjtxQsoLogged? info;
    try {
      info = parseWsjtxQsoLogged(datagram.data);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'InboundQsoListenerService:parseWsjtx');
      return;
    }
    // Every other WSJT-X message (Heartbeat, Status, Decode, ...) lands here
    // too — WSJT-X sends Status/Decode continuously while it's running, so
    // this is silent for the same reason N1MM's RadioInfo is.
    if (info == null) return;
    _log('WSJT-X', info.qso);
    unawaited(captureIncoming(source: wsjtxSource, dedupeKey: wsjtxDedupeKey(info), qso: info.qso, sender: datagram.sender));
  }

  /// Why [qso] cannot be a capture, worded for an extension's author, or
  /// null when it can.
  static String? captureRefusal(Map<String, dynamic> qso) {
    final their = qso['their'];
    final call = their is Map ? their['call'] : null;
    if (call is! String || call.trim().isEmpty) return 'a contact needs their.call';
    if (qso['startAtMillis'] is! int) return 'a contact needs startAtMillis, in milliseconds';
    return null;
  }

  /// A contact a listener integration heard (`host.captures.add`), taken as
  /// the app's own listeners' are, under [source], the integration's id. Null
  /// when it is taken, otherwise why not. Without a [dedupeKey], the key is
  /// the one N1MM's contacts get when they carry no id of their own, so a
  /// contact heard both here and by the app's own listener is one capture.
  Future<String?> captureFromListener(String source, Map<String, dynamic> qso, {String? dedupeKey, String? sender}) async {
    final refused = captureRefusal(qso);
    if (refused != null) return refused;
    final our = qso['our'];
    final myCall = our is Map && our['call'] is String ? our['call'] as String : '';
    _log(source, qso);
    final call = (qso['their'] as Map)['call'];
    await captureIncoming(
      source: source,
      dedupeKey: dedupeKey ?? [myCall, call, qso['band'], qso['mode'], qso['startAtMillis']].join('|'),
      qso: qso,
      sender: sender,
    );
    return null;
  }

  /// The program changed the contact [source] captured under [dedupeKey]
  /// (`host.captures.replace`): one still waiting becomes [qso], and one in a
  /// log takes the fields the program changed, keeping what the operator or
  /// a lookup put there since. False when [source] captured none under that
  /// key. [qso] must pass [captureRefusal] first.
  Future<bool> replaceFromListener(String source, String dedupeKey, Map<String, dynamic> qso) async {
    final row = await captures.byDedupeKey(dedupeKey);
    if (row == null || row.source != source) return false;
    final operationUuid = row.addedToOperation;
    if (operationUuid != null) {
      final logged = await qsos.get(row.uuid);
      if (logged != null && !logged.deleted) {
        final operation = await operations.get(operationUuid);
        final data = mergeConcurrentEdit(
          base: _forOperation(row.uuid, row.qso, operation),
          current: logged.data,
          edited: _forOperation(row.uuid, qso, operation),
        );
        final edited = Qso(uuid: logged.uuid, operationUuid: logged.operationUuid, data: data);
        await qsos.update(edited, basedOn: logged, source: QsoChangeSource(row.source));
        lookupQueue.enqueueAll([edited], force: false);
      }
    }
    _log(source, qso, verb: 'replaced');
    await captures.replaceData(row.uuid, qso);
    return true;
  }

  /// The program deleted the contact [source] captured under [dedupeKey]
  /// (`host.captures.delete`): one still waiting is dropped, and one in a log
  /// is deleted there, which the operator can undo. False when [source]
  /// captured none under that key.
  Future<bool> deleteFromListener(String source, String dedupeKey) async {
    final row = await captures.byDedupeKey(dedupeKey);
    if (row == null || row.source != source) return false;
    debugPrint('[inbound-qso] deleted ($source) ${row.qso['their'] is Map ? (row.qso['their'] as Map)['call'] : '?'}');
    if (row.addedToOperation == null) {
      await captures.discard([row.uuid]);
      return true;
    }
    // The row stays, marked added: a late copy of the contact's first
    // broadcast must not capture it again.
    final logged = await qsos.get(row.uuid);
    if (logged != null && !logged.deleted) await qsos.softDelete(logged, source: QsoChangeSource(row.source));
    return true;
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
  final Set<String> _inFlight = {};

  /// [sender] is the address the datagram came from; null for a caller with
  /// no network in between.
  @visibleForTesting
  Future<void> captureIncoming({required String source, required String dedupeKey, required Map<String, dynamic> qso, String? sender}) async {
    // A copy of a capture already in flight has nothing to add: it is the
    // same row, and that row's routing is already under way.
    if (!_inFlight.add(dedupeKey)) return;
    try {
      await _captureIncoming(source: source, dedupeKey: dedupeKey, qso: qso, sender: sender);
    } finally {
      _inFlight.remove(dedupeKey);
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
    final receiving = receivingOperationUuid;
    if (receiving == null) return;
    // The stored row's sender, not this datagram's: a copy of a capture
    // already stored is that row, whoever sent the copy.
    final from = row.sender;
    if (from == null || await addsOnItsOwn(from)) {
      await addToOperation(receiving, [row]);
    } else {
      statusBar?.showNotice(
        key: _heldNoticeKey(from),
        icon: 'lan-pending',
        text: t.operation.import.heldNotice(sender: from),
        persist: false,
      );
    }
  }

  /// Whether a contact [sender] sent is added to the receiving operation as
  /// it arrives: this device's own, or another the operator allowed. Neither
  /// protocol says who sent a datagram, and anyone on the network can send
  /// one, so any other's waits in the Integrations panel.
  Future<bool> addsOnItsOwn(String sender) async => settings.inboundSendersAllowed.contains(sender) || await isOwnAddress(sender);

  /// Adds [sender]'s contacts as they arrive, from now on.
  Future<void> allowSender(String sender) async {
    await settings.setInboundSenderAllowed(sender, true);
    dismissHeldNotice(sender);
  }

  /// Takes down the notice that [sender]'s contacts are waiting, once none are.
  void dismissHeldNotice(String sender) => statusBar?.dismissNotice(_heldNoticeKey(sender));

  /// The captures an [addToOperation] has taken, kept once added: a caller's
  /// rows are a snapshot, still unmarked until the database says otherwise,
  /// and a second call with them — a second tap — would log each contact
  /// twice.
  final _claimed = <String>{};

  static String _heldNoticeKey(String sender) => 'inboundQsos:held:$sender';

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
          // the post-insert routing (addsOnItsOwn, addToOperation) — the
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

  /// Adds [rows] to [operationUuid]'s log, applying the operation's own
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
    final operation = await operations.get(operationUuid);

    final added = <Qso>[];
    final addedUuids = <String>[];
    try {
      for (final row in pending) {
        final data = _forOperation(row.uuid, row.qso, operation);
        // A travelled clock may not log into a real operation. The capture
        // stays in `inbound_captures` unmarked — dropping it would lose a
        // contact another program already believes it logged — and shows in
        // the operation's Integrations panel, which is where the operator picks it
        // up. Nothing re-drives the backlog on its own: a later datagram
        // carries only its own row, so the panel is the recovery path.
        //
        // Logged rather than reported: the refusal notice says "add /T or
        // /TEST to the station callsign", which is advice for someone who just
        // typed a contact, not for a program that sent one.
        final Qso qso;
        try {
          qso = await qsos.add(operationUuid, data, origin: QsoChangeSource(row.source));
        } on WriteRefused catch (refusal) {
          debugPrint('[inbound-qso] refused into $operationUuid, left pending: $refusal');
          break;
        }
        added.add(qso);
        addedUuids.add(row.uuid);
      }
    } finally {
      _claimed.removeAll(pending.map((r) => r.uuid).where((uuid) => !addedUuids.contains(uuid)));
      if (addedUuids.isNotEmpty) await captures.markAdded(addedUuids, operationUuid);
      if (added.isNotEmpty) lookupQueue.enqueueAll(added, force: false);
    }
    final stillWaiting = {
      for (final row in pending)
        if (!addedUuids.contains(row.uuid)) ?row.sender,
    };
    for (final sender in {for (final row in pending) ?row.sender}.difference(stillWaiting)) {
      dismissHeldNotice(sender);
    }
    return added;
  }

  /// Capture [uuid]'s [qso] as it is logged into [operation]: under the
  /// capture's own uuid, which is how an edit the program sends later finds
  /// the QSO, with the operation's station call and its operator.
  Map<String, dynamic> _forOperation(String uuid, Map<String, dynamic> qso, Operation? operation) {
    final stationCall = operation != null && operation.stationCalls.length == 1 ? operation.stationCalls.first : null;
    var data = (stationCall == null || stationCall.isEmpty) ? qso : qsoForStation(qso, stationCall);
    // Both parsers report an operator only where the datagram named one
    // DIFFERENT from its own station call — an unconditional one would
    // block this stamp on every capture, since `qsoWithOperator` reads a
    // value already present as a fact it must not overwrite.
    if (operation != null) data = qsoWithOperator(data, operation);
    return {...data, 'uuid': uuid};
  }

  /// The app is quitting: lets both ports go, and stops following the
  /// settings, so nothing binds them again. Not [dispose]: the Integrations panel
  /// may still be listening as the window goes.
  void closeForExit() {
    settings.removeListener(_onSettingsChanged);
    _captureRetryTimer?.cancel();
    _captureRetryTimer = null;
    _stopN1mm();
    _stopWsjtx();
  }

  @override
  void dispose() {
    _disposed = true;
    settings.removeListener(_onSettingsChanged);
    _stopN1mm();
    _stopWsjtx();
    _captureRetryTimer?.cancel();
    super.dispose();
  }
}

const n1mmSource = 'n1mm';
const wsjtxSource = 'wsjtx';
