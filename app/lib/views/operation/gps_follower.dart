// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Following GPS while an operation is open — docs/design/locations.md,
// "Following GPS".

import 'dart:async';

import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';

import '../../services/error_reporting_service.dart';
import '../../services/halo_services.dart';

/// Follows the device's GPS for one open operation, while [followsGps] says
/// this device does: stamps each new contact with the live fix ([stamp]),
/// and every [moveInterval] moves the operation when the fix has left its
/// square.
///
/// The service is started only where permission is already granted: the
/// operator turned following on from the Location screen, which asked, and a
/// prompt appearing mid-log would interrupt the contact being logged. Without
/// it, a notice says following is on but has no position to follow.
class GpsFollower {
  GpsFollower({required this.services});

  final HaLoServices services;

  /// How often the operation's location catches up with the fix — what the
  /// Live GPS location row promises. Each contact carries its own fix, so
  /// the operation needs to be only roughly current, and a write per
  /// position update would sync it every few metres.
  static const moveInterval = Duration(minutes: 5);

  /// The status-bar notice shown while following has no position to follow.
  static const noPermissionNoticeKey = 'gpsFollower:noPermission';

  static const _moveFailureKey = 'gpsFollower:move';

  Operation? _operation;
  bool _listening = false;
  bool _started = false;
  bool _moving = false;
  Timer? _moveTimer;

  /// Which start [_start] belongs to: a stop and a new start while the
  /// permission check is pending would otherwise let both checks take a
  /// listener, and the one [_stop] releases leaves the stream running.
  int _generation = 0;

  /// Whether a fix has been checked against the operation since following
  /// started. Until then each position update checks: a stream just opened
  /// has no fix yet, and the operation opened somewhere new would otherwise
  /// wait a whole interval to catch up.
  bool _caughtUp = false;

  /// The operation as it now stands; starts or stops following to match.
  void update(Operation? operation) {
    _operation = operation;
    final follow = operation != null && !operation.deleted && followsGps(operation);
    if (follow && !_listening) {
      _listening = true;
      _caughtUp = false;
      services.location.addListener(_onLocationChanged);
      _moveTimer = Timer.periodic(moveInterval, (_) => _maybeMove());
      unawaited(_start(++_generation));
    } else if (!follow && _listening) {
      _stop();
    }
  }

  Future<void> _start(int generation) async {
    final started = await services.location.startIfPermitted();
    if (generation != _generation || !_listening) {
      if (started) services.location.stop();
      return;
    }
    _started = started;
    if (!started) {
      final strings = t.gpsFollower;
      services.statusBar.showNotice(
        key: noPermissionNoticeKey,
        icon: 'crosshairs-off',
        title: strings.noPermissionTitle,
        text: strings.noPermission,
        persist: false,
      );
      return;
    }
    _onLocationChanged();
  }

  void _stop() {
    _generation++;
    _listening = false;
    services.location.removeListener(_onLocationChanged);
    _moveTimer?.cancel();
    _moveTimer = null;
    if (_started) services.location.stop();
    _started = false;
    services.statusBar.dismissNotice(noPermissionNoticeKey);
  }

  void dispose() => _stop();

  /// [qso] stamped with the live fix while following ([qsoWithFix]); as it
  /// came otherwise, or with no fix the app would store.
  Map<String, dynamic> stamp(Map<String, dynamic> qso) {
    if (!_listening) return qso;
    final live = services.location.storableFix;
    return live == null ? qso : qsoWithFix(qso, live.fix);
  }

  void _onLocationChanged() {
    if (_caughtUp || services.location.storableFix == null) return;
    _caughtUp = true;
    _maybeMove();
  }

  /// Moves the operation to the fix when the fix's square — at Grid
  /// Precision, the length the operation stores — differs from the
  /// operation's. Within the square the operation stays put.
  void _maybeMove() {
    final operation = _operation;
    if (!_listening || _moving || operation == null) return;
    final live = services.location.storableFix;
    if (live == null) return;
    final moved = gpsLocationData(live.fix);
    if (moved['grid'] == operation.data['grid']) return;
    _moving = true;
    unawaited(_move(operation.uuid, moved));
  }

  /// A failure is retried at the next interval, and reported only once it
  /// keeps failing: a database busy for a moment is not worth a notice, and
  /// the contacts carry their own fix meanwhile.
  Future<void> _move(String uuid, Map<String, dynamic> moved) async {
    bool stillToMove(Operation? stored) => stored != null && !stored.deleted && followsGps(stored) && stored.data['grid'] != moved['grid'];
    try {
      // The stored row, not the copy this view holds: the contacts are
      // pinned to where the operation is now.
      final before = await services.operations.get(uuid);
      if (!stillToMove(before)) return;
      // A background write, skipped rather than refused where this device
      // may not move the operation (shared-operations.md §6.2).
      if (WritePolicy.forMemberOperation(await memberAccessFor(services.db, uuid)) != null) return;
      await services.qsos.freezeLocations(uuid, before!.data);
      // Read again for the save: freezing a long log takes a while, and an
      // edit saved meanwhile — the setup sheet closing, a sync from another
      // device — would otherwise be written back over with [before].
      final stored = await services.operations.get(uuid);
      if (!stillToMove(stored)) return;
      await services.operations.saveData(
        Operation(
          uuid: stored!.uuid,
          data: {...stored.data, ...moved},
          qsoCount: stored.qsoCount,
          startAtMillisMin: stored.startAtMillisMin,
          startAtMillisMax: stored.startAtMillisMax,
          localData: stored.localData,
        ),
      );
      ErrorReportingService.recordSuccess(_moveFailureKey);
    } catch (e, stack) {
      ErrorReportingService.reportIfRepeated(_moveFailureKey, e, stack, context: 'gpsFollower:move');
    } finally {
      _moving = false;
    }
  }
}
