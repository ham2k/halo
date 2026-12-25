// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Kiosk mode: this device locked to one operation for public use, until its
// PIN is given or the app is closed (docs/design/kiosk.md). Holds whether it
// is on, what it allows, and the settings to go back to. The database refuses
// what it does not allow (`WritePolicy.forKioskContact`); the screens leave it
// out.

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';

import '../error_reporting_service.dart';
import '../settings_service.dart';
import '../status_bar_service.dart';
import 'kiosk_settings_snapshot.dart';
import 'stored_kiosk.dart';

/// The fewest digits a PIN may have.
const kioskPinMinLength = 4;

/// Whether [pin] can be set: digits alone, so any phone's number pad types it.
bool kioskPinIsValid(String pin) => pin.length >= kioskPinMinLength && RegExp(r'^[0-9]+$').hasMatch(pin);

/// What came of a try at the PIN: [wait] is how long until the next one is
/// looked at, zero while tries are still free.
typedef KioskUnlock = ({bool unlocked, Duration wait});

class KioskMode extends ChangeNotifier {
  KioskMode({required this.settings, required this.operations, required this.statusBar, this.onSettingsRestored, this.keepOnScreen}) {
    _latest = this;
    if (StoredKiosk.read(settings) case final closed?) closedEnded = _endClosed(closed);
  }

  /// Done once nothing is left of a kiosk the app was closed in, and null when
  /// it was not. Its settings went back as they were loaded
  /// ([StoredKiosk.restoreSettings]).
  Future<void>? closedEnded;

  Future<void> _endClosed(ClosedKiosk closed) async {
    if (!closed.settingsBack) statusBar.showNotice(key: _restoreKey, text: t.kiosk.notRestored);
    if (closed.operationUuid case final operationUuid?) await _putOperationBack(operationUuid, closed.own);
    await _forget();
  }

  /// A hold that did not take is the owner's to hear of: the header shows a
  /// kiosk all the same. Not kept past the kiosk, which ends with this launch
  /// at the latest.
  Future<void> _hold(bool keep) async {
    if (!keep) statusBar.dismissNotice(_holdNoticeKey);
    try {
      await keepOnScreen?.call(keep);
    } catch (error, stack) {
      ErrorReportingService.report(
        error,
        stack,
        context: 'kiosk:keep-on-screen',
        notice: keep ? ErrorNotice(statusBar, key: _holdNoticeKey, icon: 'lock-open-alert', text: t.kiosk.notKeptOnScreen, persist: false) : null,
      );
    }
  }

  final SettingsService settings;
  final OperationsRepository operations;
  final StatusBarService statusBar;

  /// Runs after the settings went back, for what keeps its own copy of them.
  final Future<void> Function()? onSettingsRestored;

  /// Holds the app on this device's screen, or lets it go
  /// (`WindowChromeService.keepOnScreen`).
  final Future<void> Function(bool keep)? keepOnScreen;

  static const _refusedMessageKey = 'kiosk:refused';
  static const _holdNoticeKey = 'kiosk:keep-on-screen';
  static const _restoreKey = 'kiosk:restore';

  /// The mode of the services last built: one app, one kiosk.
  static KioskMode? _latest;

  _KioskSession? _session;

  bool get active => _session != null;

  /// Whether the owner asked for the app to stay on screen and open, not only
  /// locked.
  bool get keptOnScreen => _session?.keepOnScreen ?? false;

  /// What the database holds writes to; null out of kiosk mode.
  KioskLock? get lock => _session?.lock;

  /// Moves when the settings go back under a kiosk that stays on: whatever
  /// read them as it opened (a view's layouts) is built again under it.
  int get epoch => _epoch;
  int _epoch = 0;

  /// Locks this device to [operationUuid]. The settings as they stand are
  /// what [resetSettings] and [unlock] go back to.
  Future<void> start({required String pin, required String operationUuid, required bool canLog, bool keepOnScreen = false}) async {
    if (!kioskPinIsValid(pin)) throw ArgumentError.value(pin.length, 'pin', 'not a PIN');
    if (active) throw StateError('already in kiosk mode');
    // It would take this one's stored settings for its own, and forget them.
    if (closedEnded case final ending?) await ending;
    final operation = await operations.get(operationUuid);
    if (operation == null) throw StateError('no operation to open the kiosk on');
    final session = _KioskSession(
      lock: KioskLock(operationUuid: operationUuid, canLog: canLog),
      pin: pin,
      snapshot: KioskSettingsSnapshot.of(settings.prefs),
      own: OwnLocalData.of(operation),
      startedMillis: realNowMillis(),
      keepOnScreen: keepOnScreen,
    );
    // Stored before it takes effect: closed without it, the app would come
    // back with whatever a visitor made of the settings.
    await StoredKiosk.write(settings.prefs, operationUuid: operationUuid, own: session.own, snapshot: session.snapshot);
    _failures = 0;
    _session = session;
    if (keepOnScreen) unawaited(_hold(true));
    notifyListeners();
  }

  /// Leaves kiosk mode when [pin] is the one it was started with, the
  /// settings and this device's operator callsign back as they were.
  Future<KioskUnlock> unlock(String pin) async {
    final session = _session;
    if (session == null) return (unlocked: true, wait: Duration.zero);
    final wait = waitBeforeTry;
    if (wait > Duration.zero) return (unlocked: false, wait: wait);
    if (session.pin != pin) {
      sinceTry.reset();
      _failures++;
      return (unlocked: false, wait: waitBeforeTry);
    }
    await end();
    return (unlocked: true, wait: Duration.zero);
  }

  /// Leaves kiosk mode, whoever is asking having shown they may: something
  /// that will not go back as it was is told, and never keeps the owner out.
  Future<void> end() async {
    final session = _session;
    if (session == null) return;
    await _orTell(() => _restore(session));
    await _putOperationBack(session.lock.operationUuid, session.own);
    await _forget();
    _session = null;
    if (session.keepOnScreen) unawaited(_hold(false));
    notifyListeners();
  }

  Future<void> _putOperationBack(String operationUuid, OwnLocalData own) =>
      _orTell(() => operations.updateLocalData(operationUuid, {...own.time, ...own.operatorCall}));

  /// Nothing for the owner to act on: at worst the next launch goes back to
  /// this kiosk's copy of the settings.
  Future<void> _forget() async {
    try {
      await StoredKiosk.remove(settings.prefs);
    } catch (error, stack) {
      ErrorReportingService.report(error, stack, context: 'kiosk:forget');
    }
  }

  /// Runs [step], and says on the status bar if something did not go back.
  Future<void> _orTell(Future<void> Function() step) async {
    try {
      await step();
    } catch (error, stack) {
      ErrorReportingService.report(
        error,
        stack,
        context: _restoreKey,
        notice: ErrorNotice(statusBar, key: _restoreKey, text: t.kiosk.notRestored),
      );
    }
  }

  /// Puts the settings back as they were when the kiosk started, and stays
  /// in it. The time set by hand is one of them to whoever is looking; the
  /// operator call is who they are.
  Future<void> resetSettings() async {
    final session = _session;
    if (session == null) return;
    await _orTell(() => _restore(session));
    await _orTell(() => operations.updateLocalData(session.lock.operationUuid, session.own.time));
    _epoch++;
    notifyListeners();
  }

  Future<void> _restore(_KioskSession session) async {
    try {
      await StoredKiosk.restore(settings, session.snapshot, ago: Duration(milliseconds: realNowMillis() - session.startedMillis));
    } finally {
      await onSettingsRestored?.call();
    }
  }

  /// Runs from the last wrong PIN. The device's clock is not asked, since whoever is at the device may be able to move it.
  @visibleForTesting
  Stopwatch sinceTry = Stopwatch()..start();

  /// How long before another PIN is looked at.
  Duration get waitBeforeTry {
    final left = waitAfterFailures(_failures) - sinceTry.elapsed;
    return left.isNegative ? Duration.zero : left;
  }

  /// Four wrong PINs cost nothing; from the fifth each one doubles the wait,
  /// up to a quarter of an hour.
  @visibleForTesting
  static Duration waitAfterFailures(int failures) =>
      failures < 5 ? Duration.zero : Duration(seconds: math.min(30 * math.pow(2, math.min(failures - 5, 10)).toInt(), 900));

  int _failures = 0;

  void _tellRefused() =>
      statusBar.setMessage(key: _refusedMessageKey, icon: 'lock', text: t.kiosk.notAvailable, dismissAfter: StatusBarService.completedDismissDelay);

  @override
  void dispose() {
    if (identical(_latest, this)) _latest = null;
    super.dispose();
  }
}

/// Whether the app is in kiosk mode, for code that is handed no services.
bool get inKioskMode => KioskMode._latest?.active ?? false;

/// Whether that kiosk is one to look at only.
bool get inViewingKiosk => KioskMode._latest?.lock?.canLog == false;

/// The first line of anything a kiosk's visitor may not do that no screen
/// could leave out: true in kiosk mode, having said so on the status bar.
bool refusedInKiosk() {
  final kiosk = KioskMode._latest;
  if (kiosk == null || !kiosk.active) return false;
  kiosk._tellRefused();
  return true;
}

class _KioskSession {
  const _KioskSession({
    required this.lock,
    required this.pin,
    required this.snapshot,
    required this.own,
    required this.startedMillis,
    required this.keepOnScreen,
  });

  final KioskLock lock;

  /// Held in memory alone: the kiosk ends with the app, so nothing stored
  /// needs it, and nobody can read it in the preferences.
  final String pin;
  final KioskSettingsSnapshot snapshot;

  final OwnLocalData own;

  /// By the real clock, as the times it is compared with are.
  final int startedMillis;

  final bool keepOnScreen;
}
