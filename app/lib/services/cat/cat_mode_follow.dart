// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Tuning into another part of the band plan changes the mode to match, as a
// typed frequency does (docs/design/cat.md § The mode follows the frequency).

part of 'cat_service.dart';

/// How long a radio's own knob, or an on-screen dial, must hold still before
/// its mode is changed: long enough that a sweep across the band does not
/// pick up the mode of each narrow data window on its way.
const modeFollowDialDelay = Duration(seconds: 1);

/// The same for a tune that names where to go — a click on a scope, a step
/// key — which has arrived already, but may be one of several in a row.
const modeFollowTuneDelay = Duration(milliseconds: 300);

/// How long a mode set here is still known to be the band plan's rather than
/// what the operator, or a program on the radio, has gone on to work in.
const modeFollowedFor = Duration(minutes: 1);

/// The furthest a radio moves its own frequency for a change of mode (its CW
/// pitch, a data mode's offset), as it reports it.
const _modeShiftKHz = 1.5;

/// The mode a VFO moved from [fromKHz], where it was in [fromMode], to
/// [toKHz] should change to, or null to leave it in [mode].
///
/// Only a move into a part of the band plan with another mode: within one,
/// the operator's own choice stands, CW among the phone stations included.
/// With no [ituRegion] there is no telling which plan is the operator's, and
/// the worldwide one puts phone where some may not transmit it.
///
/// [byRadio] is a move only the radio reported. The app cannot tell its knob
/// from a memory, or from another program tuning it, so two of those moves
/// keep the radio's mode: one to another band, which a radio recalls with a
/// mode of its own, and one in a data mode, which a program such as WSJT-X
/// is likely to be running — unless [followed], this having just put it there.
String? modeToFollow({
  required double fromKHz,
  required String? fromMode,
  required double toKHz,
  required String mode,
  bool byRadio = false,
  bool followed = false,
  int? ituRegion,
  String? countryCode,
}) {
  if (ituRegion == null) return null;
  // Changed on the way, by the radio or the operator: that is the answer.
  if (superModeForMode(fromMode) != superModeForMode(mode)) return null;
  if (byRadio) {
    if (bandForFrequency(fromKHz) != bandForFrequency(toKHz)) return null;
    if (superModeForMode(mode) == 'Digital' && !followed) return null;
  }
  final planned = modeForFrequency(toKHz, ituRegion: ituRegion, countryCode: countryCode);
  if (planned == null || planned == modeForFrequency(fromKHz, ituRegion: ituRegion, countryCode: countryCode)) return null;
  // Either sideband is SSB: one on the band's far side was put there.
  if (planned == mode || (planned == 'SSB' && isSidebandMode(mode))) return null;
  return planned;
}

/// One VFO's last resting place, and the move away from it, if any.
class _ModeWatch {
  /// Where the VFO last rested. Null until its first change.
  Vfo? at;

  /// Where the move under way has got to, or null at rest.
  double? movedToKHz;
  Timer? settle;

  /// Whether only the radio's own reports have moved it.
  bool byRadio = true;

  /// Whether the radio was on the air at any time during the move.
  bool onAir = false;

  /// The radio's session as the move was last heard. Another by the time it
  /// settles is another radio, which has not moved.
  EquipmentSession? movedOn;

  /// Where the VFO rested before an over cut a move short. A radio working a
  /// split the app cannot see reports its transmit frequency during the over
  /// and comes back here after it, which is no move either.
  double? beforeOverKHz;

  /// The session whose reports of a frequency have been heard: another
  /// radio's first, or a reconnected one's, says where it is, not that it
  /// moved. Forgotten once the radio reports while driving no VFO: back in
  /// the role, it says where it is again.
  EquipmentSession? heard;

  /// The mode this last set, while the VFO is still in it and for
  /// [modeFollowedFor].
  String? followed;
  Timer? _followedTimer;

  void rest(Vfo? vfo, {double? beforeOverKHz}) {
    settle?.cancel();
    settle = null;
    movedToKHz = null;
    byRadio = true;
    onAir = false;
    movedOn = null;
    at = vfo;
    this.beforeOverKHz = beforeOverKHz;
    if (vfo?.mode != followed) follow(null);
  }

  void follow(String? mode) {
    _followedTimer?.cancel();
    followed = mode;
    _followedTimer = mode == null ? null : Timer(modeFollowedFor, () => followed = null);
  }
}

mixin _ModeFollow on _So2r {
  @override
  Map<String, _NodeRuntime> get _runtimes;
  @override
  bool get _disposed;
  CatTrafficLog? get trafficLog;
  String _logLabel(String uuid);

  /// The two VFOs contacts are logged from; a radio no logging set works
  /// keeps the mode it is put in.
  final _modeWatches = {'vfoA': _ModeWatch(), 'vfoB': _ModeWatch()};

  late final Listenable _modeOnAirChanges;

  void _startModeFollow() {
    _modeOnAirChanges = Listenable.merge([this, _keyerFlips, _ptt.held])..addListener(_noteModeOnAir);
  }

  void _stopModeFollow() {
    _modeOnAirChanges.removeListener(_noteModeOnAir);
    for (final watch in _modeWatches.values) {
      watch.rest(null);
    }
  }

  static String _modeRadio(String key) => key == 'vfoB' ? 'B' : 'A';

  EquipmentSession? _modeSession(String key) => _runtimes[_radioUuid(_modeRadio(key))]?.session;

  /// Every change of a VFO comes through here, whoever made it. [snapped]:
  /// Smart VFO Snap rounding where the knob stopped.
  void _noteModeMove(RadioService radio, {bool snapped = false}) {
    final key = radio.lastVfoKey, watch = _modeWatches[key];
    if (watch == null) return;
    final vfo = radio.vfo(key), freqKHz = vfo.freq;
    final at = watch.at ??= radio.lastVfoBefore;
    final reported = radio.lastVfoOrigin == VfoOrigin.radio;
    final session = _modeSession(key);
    // A paired device's radio has no session here, and its own device follows
    // its knob: only a tune made on this screen is this one's to settle.
    final arrived = reported && (session == null ? watch.byRadio : !identical(session, watch.heard));
    if (arrived) watch.follow(null);
    if (snapped && watch.movedToKHz != null) {
      watch.movedToKHz = freqKHz;
      return;
    }
    if (!_settings.modeFollowsFrequency ||
        freqKHz == null ||
        vfo.mode == null ||
        at.freq == null ||
        arrived ||
        // Split, the listening side crossing a segment says nothing of the
        // mode the transmitting side is in.
        vfo.txFreq != null ||
        (!reported && radio.lastVfoKeepsMode)) {
      return watch.rest(vfo);
    }
    if (freqKHz == at.freq) return watch.rest(vfo, beforeOverKHz: watch.beforeOverKHz);
    if (reported && freqKHz == watch.beforeOverKHz) return watch.rest(vfo);
    // The mode or the power alone, no tune: at rest on a shift let pass below,
    // or during a move, where the mode it was changed from still counts.
    if (freqKHz == radio.lastVfoBefore.freq) return;
    // The radio shifting for the mode it was just put in. Taken for a move, a
    // shift across a segment's edge would change the mode back, and that
    // shift change it again, for good.
    if (reported && watch.movedToKHz == null && watch.followed != null && (freqKHz - at.freq!).abs() <= _modeShiftKHz) return;
    watch
      ..movedToKHz = freqKHz
      ..byRadio = watch.byRadio && reported
      ..onAir = watch.onAir || isTransmitting(_modeRadio(key))
      ..movedOn = session
      ..settle?.cancel()
      ..settle = Timer(switch (radio.lastVfoOrigin) {
        // A polled radio's silence says nothing until its next poll is due
        // (docs/design/cat.md § Smart VFO Snap).
        VfoOrigin.radio => modeFollowDialDelay + (session?.expectedUpdateInterval ?? Duration.zero),
        VfoOrigin.dial => modeFollowDialDelay,
        VfoOrigin.user => modeFollowTuneDelay,
      }, () => _settleMode(key));
  }

  /// An over may be shorter than the move takes to settle: seen as it starts,
  /// not looked for once the move has settled.
  void _noteModeOnAir() {
    for (final MapEntry(:key, value: watch) in _modeWatches.entries) {
      if (watch.movedToKHz != null && isTransmitting(_modeRadio(key))) watch.onAir = true;
    }
  }

  void _settleMode(String key) {
    final watch = _modeWatches[key]!, radio = _radio, uuid = _radioUuid(_modeRadio(key));
    if (_disposed || radio == null) return;
    final vfo = radio.vfo(key), at = watch.at, byRadio = watch.byRadio, followed = watch.followed;
    final fromKHz = at?.freq, toKHz = vfo.freq, mode = vfo.mode;
    final sameRadio = identical(watch.movedOn, _modeSession(key));
    // An operator transmitting has taken the mode they are in, and the one
    // thing worse than the wrong mode is changing it during the contact.
    final onAir = watch.onAir || isTransmitting(_modeRadio(key));
    watch.rest(vfo, beforeOverKHz: onAir ? at?.freq : null);
    if (onAir || !sameRadio || !_settings.modeFollowsFrequency) return;
    if (fromKHz == null || toKHz == null || mode == null) return;
    final next = modeToFollow(
      fromKHz: fromKHz,
      fromMode: at?.mode,
      toKHz: toKHz,
      mode: mode,
      byRadio: byRadio,
      followed: followed != null && followed == mode,
      ituRegion: radio.ourItuRegion,
      countryCode: radio.ourCountryCode,
    );
    if (next == null) return;
    if (uuid != null) {
      trafficLog?.note(_logLabel(uuid), 'mode follows frequency: $mode to $next at $toKHz');
      // The frequency was sent in the old mode, and some radios shift it as
      // the mode changes: forgotten, it is sent again after the mode.
      if (!byRadio) _runtimes[uuid]?.lastSent = null;
    }
    radio.setVfo(key, mode: next);
    // As the VFO holds it: `SSB` is a sideband by now, and a viewer's app
    // refused the write.
    if (radio.vfo(key).mode case final now? when now != mode) watch.follow(now);
  }
}
