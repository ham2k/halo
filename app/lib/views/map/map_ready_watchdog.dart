// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// How long a webview or native map gets to draw itself, and what its failure
// to do so is allowed to mean.
//
// Held by the map backends rather than written into them because the
// decision has three inputs arriving at different times — the pane becoming
// visible, the horizons elapsing, and the page finally reporting in — and all
// of the behavior is in how they interleave. Reaching `poloMapReady` in a
// widget test means reaching a JavaScript handler registered in
// `onWebViewCreated`, which never fires without a platform view, so the
// 'ready-late' path cannot be exercised through the widget at all.

import 'dart:async';

import 'package:halo_core/halo_core.dart' show realNowMillis;

import '../../services/connectivity_service.dart';
import '../../services/map_error_reporter.dart';

/// The two horizons, and what separates them.
///
/// A single timer conflates two different findings: a map that arrives at 20
/// seconds was SLOW, one that never arrives is BROKEN, and counting them
/// together is what makes the rate unreadable. A cold webview start fetching
/// the GL script off a CDN, then a style, then tiles, can pass [grace] on a
/// working connection and still turn up.
///
/// So the operator is told at [grace] — a blank pane with no explanation is
/// the part that matters to them — and nothing is reported there, because at
/// that moment the two are still the same picture. A map arriving after it is
/// 'ready-late'; one still missing at [giveUp] is 'never-ready'. Exactly one
/// of the two is ever sent, so a session cannot be counted in both.
///
/// Both horizons count only time the map was actually on screen, because
/// MapLibre's `load` waits for the first RENDER and a pane that is laid out
/// but never painted (a dock group's `IndexedStack`, an unselected tab, a
/// backgrounded app) cannot produce one. A map never given a frame has not
/// failed at anything.
///
/// Nor does a time the device was offline count toward a finding: a map
/// waits for the network then, and the reports it would file are about the
/// connection, not the map. The operator is still told at [grace], offline
/// or not, but [giveUp] counts only time on screen AND online, and a map
/// that arrives after [grace] is late only if it spent that long waiting
/// online. Stamped offline, an offline-time report would be quiet; but one
/// that arrives after the device is back is stamped online, and would count
/// the spell against the map.
///
/// The native map is owed less: its engine is in the app, and it is ready
/// once its style and HaLo's layers are in, with no script to fetch first and
/// no tiles to wait for.
class MapReadyWatchdog {
  /// When the pane stops claiming a map is coming. Operator-facing only.
  static const grace = Duration(seconds: 15);

  /// When its absence becomes evidence.
  static const giveUp = Duration(seconds: 60);

  /// [grace] and [giveUp] for the native map. Its give-up horizon lies past
  /// the engine's own request timeout, so a style request that times out is
  /// counted as the style failure it is, not as a map that never came.
  static const nativeGrace = Duration(seconds: 8);
  static const nativeGiveUp = Duration(seconds: 45);

  /// Raise the empty state. Called at most once.
  final void Function() onUnavailable;

  /// The backend whose map is awaited, 'webview' or 'native', as
  /// [MapErrorReporter] names it.
  final String backend;

  MapReadyWatchdog({required this.onUnavailable, this.backend = 'webview'}) {
    _offline = _sawOffline = ConnectivityService.isOffline;
    _offlineChanges = ConnectivityService.offlineChanges.listen(_setOffline);
  }

  bool get _native => backend == 'native';
  Duration get _grace => _native ? nativeGrace : grace;
  Duration get _giveUp => _native ? nativeGiveUp : giveUp;

  /// What the map is called in the reports: their wording is what the crash
  /// backend groups them by, so the webview's stays as it is.
  String get _map => _native ? 'the map' : 'the map page';

  Timer? _graceTimer;
  Timer? _giveUpTimer;

  bool _visible = false;
  late bool _offline;

  /// Whether the device was offline at any time in the wait. Only then does
  /// a late arrival need its online time weighed: the count reads the wall
  /// clock, which can step, while the grace timer does not.
  late bool _sawOffline;
  late final StreamSubscription<bool> _offlineChanges;
  bool _ready = false;
  bool _gaveUp = false;
  bool _reported = false;
  bool _disposed = false;

  /// Milliseconds already counted, on screen and online, and when the current
  /// counted stretch began. [giveUp] accumulates across stretches: the page is not torn down
  /// when a pane is hidden, so sixty seconds of paint time is the same
  /// evidence however many sittings it took. Without this an operator who
  /// reads the empty state at 15s and leaves — the response the empty state
  /// invites — resets the clock every time, and a permanently broken map is
  /// never reported at all.
  ///
  /// [grace] deliberately does NOT accumulate: it exists to decide when to
  /// stop claiming a map is coming, and a map that has just come back on
  /// screen is owed a fresh look before the pane gives up on it.
  ///
  /// Measured on [realNowMillis], not the app clock: what it measures becomes
  /// a [Timer] duration, so a travelled session must not expire every horizon
  /// at once — see docs/design/time.md §1. Swapping it for `nowMillis` reads
  /// as an ordinary application of the app-clock rule and nothing in the
  /// clock-discipline check would catch it, so a test travels the clock and
  /// pins that the horizon does not follow.
  int _countedMillis = 0;
  int? _countedSince;

  bool get _counting => _visible && !_offline;

  int get _counted {
    final since = _countedSince;
    return _countedMillis + (since == null ? 0 : realNowMillis() - since);
  }

  void setVisible(bool visible) {
    if (_disposed || visible == _visible) return;
    final was = _counting;
    _visible = visible;
    // The count starts first, so that it never trails the grace timer.
    _countingChanged(was);
    if (visible) {
      _startGrace();
    } else {
      _stopGrace();
    }
  }

  void _setOffline(bool offline) {
    if (_disposed || offline == _offline) return;
    final was = _counting;
    _offline = offline;
    if (offline) _sawOffline = true;
    _countingChanged(was);
  }

  void _countingChanged(bool was) {
    if (_counting == was) return;
    if (_counting) {
      _countedSince = realNowMillis();
      _startGiveUp();
    } else {
      _countedMillis = _counted;
      _countedSince = null;
      _stopGiveUp();
    }
  }

  /// The page reported in. A late arrival is its own kind, so that what is
  /// left on 'never-ready' is only ever a map that never came — [_reported]
  /// is what holds that: past [giveUp] the map is already counted as one that
  /// never arrived, and saying so twice under two names would put the same
  /// session in both populations.
  void markReady() {
    if (_disposed || _ready) return;
    final counted = _counted;
    _ready = true;
    _stop();
    if (!_gaveUp || _reported) return;
    // The pane gave up while the device was offline, and the map came soon
    // after it was back: the wait was the connection's.
    if (_sawOffline && counted < _grace.inMilliseconds) return;
    _reported = true;
    // Fixed wording, carrying no elapsed time: the message is what the crash
    // backend titles and GROUPS the issue by, so a number in it would split
    // one finding into an issue per session — which is exactly what the
    // per-tile map errors already do.
    MapErrorReporter.report(backend: backend, kind: 'ready-late', message: '$_map reported ready only after the pane gave up on it');
  }

  /// The map failed in a way already reported under a kind of its own: it
  /// is counted there, and neither horizon counts it again, nor does a late
  /// arrival. The empty state is the backend's to raise.
  void standDown() {
    if (_disposed) return;
    _gaveUp = true;
    _reported = true;
    _stop();
  }

  /// Whether nothing is left to decide: the map came, or it is counted.
  bool get settled => _ready || _reported;

  void dispose() {
    _disposed = true;
    _stop();
    unawaited(_offlineChanges.cancel());
  }

  void _startGrace() {
    // Not re-armed once it has fired: the operator has already been told, and
    // saying it again on every return to the pane says nothing new.
    if (_ready || _gaveUp) return;
    _stopGrace();
    _graceTimer = Timer(_grace, () {
      if (_ready || _disposed) return;
      _gaveUp = true;
      onUnavailable();
    });
  }

  void _startGiveUp() {
    if (_ready || _reported) return;
    _stopGiveUp();
    final remaining = _giveUp - Duration(milliseconds: _countedMillis);
    _giveUpTimer = Timer(remaining.isNegative ? Duration.zero : remaining, () {
      if (_ready || _disposed || _reported) return;
      _reported = true;
      MapErrorReporter.report(backend: backend, kind: 'never-ready', message: '$_map never reported ready');
    });
  }

  void _stopGrace() {
    _graceTimer?.cancel();
    _graceTimer = null;
  }

  void _stopGiveUp() {
    _giveUpTimer?.cancel();
    _giveUpTimer = null;
  }

  void _stop() {
    _stopGrace();
    _stopGiveUp();
  }
}
