// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Shared operations' sync at the service level (docs/design/shared-operations.md
// §6.3, §6.5): the member operations' own rounds, the push channels that
// bring them forward, and the owner's devices following what a manager's
// change leaves to them.

part of 'halo_services.dart';

mixin _SharedSync {
  HaLoServices get _services => this as HaLoServices;

  late final SharedOperationSync sharedSync = SharedOperationSync(
    db: _services.db,
    operations: _services.operations,
    qsos: _services.qsos,
    transport: _services._syncTransportCall,
    settings: _services.settings,
    device: () => {'call': _services.settings.activeProfile.operatorCall, 'deviceName': _services.settings.peerDeviceName},
    log: debugPrint,
    onError: ErrorReportingService.report,
    onChannels: _followSharedChannels,
    // A closure: the getter builds a new list on each read.
    isOpen: (uuid) => _services.openOperationUuids.contains(uuid),
    endingsEnabled: () => _services.settings.experimentEnabled(kSharedOperationsExperiment),
    onCopyOffer: _copyOffers.add,
    onPurged: _purges.add,
  );

  final _copyOffers = StreamController<SharedOperationEnding>.broadcast();
  final _purges = StreamController<SharedOperationEnding>.broadcast();

  /// Each ended operation whose copy this device may take, for its operator
  /// to answer (§6.7), once per launch.
  Stream<SharedOperationEnding> get sharedOperationCopyOffers => _copyOffers.stream;

  /// Each shared operation this device has just purged (§6.7).
  Stream<SharedOperationEnding> get sharedOperationPurges => _purges.stream;

  Map<String, String> _sharedChannels = const {};
  StreamSubscription<PushEvent>? _sharedPushEvents;

  /// Subscribes the channel of every shared operation this device holds, and
  /// drops the ones it no longer does. Listening starts with the first set:
  /// the device's own channel and the account's carry membership events too.
  void _followSharedChannels(Map<String, String> channels) {
    for (final channel in _sharedChannels.values) {
      if (!channels.containsValue(channel)) _services.push?.unsubscribe(channel);
    }
    for (final channel in channels.values) {
      _services.push?.subscribe(channel);
    }
    _sharedChannels = channels;
    _sharedPushEvents ??= _services.push?.events.listen(_onSharedPushEvent);
  }

  /// An event starts a round for what it names; it is never applied as data
  /// (§6.5). Read leniently, as `_onAccountPushEvent` reads its own.
  void _onSharedPushEvent(PushEvent event) {
    final uuid = [
      for (final entry in _sharedChannels.entries)
        if (entry.value == event.channel) entry.key,
    ].firstOrNull;
    if (uuid == null) {
      // The device's own channel, or the account's: a membership of this
      // device, or a member row of one of the account's own operations.
      if (event.event == 'shared_operation' || event.event == 'member') {
        final operation = event.data['operation'];
        sharedSync.notifyMembershipChanged(uuid: operation is String ? operation : null);
      }
      return;
    }
    switch (event.event) {
      case 'member':
        sharedSync.notifyMembershipChanged(uuid: uuid);
      case 'operation' || 'qso' || 'qsos':
        if (!sharedSync.notifyRemoteChanged(uuid)) _services.syncEngine.notifyRemoteChanged(operationUuid: uuid);
    }
  }

  /// A manager's save restates every segment row but the end of the log,
  /// which only the owner's devices may write (§6.2). One of them restates it
  /// once the manager's revision arrives, by sync or from a peer. A failure
  /// is reported, never thrown: it would fail the merge that brought the
  /// revision, and the revision, stored by then, would not come again.
  Future<void> _restateEndOfLog(Operation after) async {
    final by = after.data['changedBy'];
    if (by is! Map || by['level'] != 'manage') return;
    final sharing = after.data['sharing'];
    final accountTag = _services.db.recordMaker?.call()?.accountTag;
    if (accountTag == null || sharing is! Map || sharing['ownerTag'] != accountTag) return;
    try {
      await _services.qsos.restampSegments(
        after.uuid,
        segmentOverrideOf(after.data),
        describe: (kind, rowOverride) => _services.segmentDescription(after, rowOverride, kind: kind),
        ownerRowsOnly: true,
      );
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'sync:restate-end-of-log');
    }
  }

  /// What members' devices kept of this account's operations while its
  /// devices were away, as account sync lists it (§4.4).
  late final ProposedOperations proposedOperations = ProposedOperations(operations: _services.operations, onAsk: _proposedAsks.add);
  final _proposedAsks = StreamController<ProposedOperation>.broadcast();

  /// Each proposed operation this device does not hold, for its operator to
  /// review, once per launch.
  Stream<ProposedOperation> get proposedOperationAsks => _proposedAsks.stream;

  void _takeProposedOperations(Object? entries) {
    if (entries == null || !_services.settings.experimentEnabled(kSharedOperationsExperiment)) return;
    unawaited(proposedOperations.take(entries).catchError((Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'sharing:proposed')));
  }
}
