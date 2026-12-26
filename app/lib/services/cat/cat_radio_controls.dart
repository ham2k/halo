// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Commands to one radio by node, and what it measured — beside CatService's
// designation-driven paths, for what addresses a radio directly: an extension
// panel pinned to it, or one following the logging radio.

part of 'cat_service.dart';

/// How soon a tune the radio was asked for shows as one in its reports.
const _tuneShowsWithinMillis = 3000;

/// Longer than a tune runs: a radio tuning this long after the app started
/// one is tuning again on its own.
const _tuneOutlastsMillis = 60000;

/// How often a Monitor slider's drag reaches the radio.
const _monitorSetEvery = Duration(milliseconds: 100);

mixin _RadioControls {
  Map<String, _NodeRuntime> get _runtimes;
  EquipmentSession? connectedSession(String uuid);
  EquipmentState stateFor(String uuid);
  void _setState(String uuid, EquipmentState state);
  Map<String, CatKeying> get _keyers;
  RadioService? get _radio;

  /// Writes an extension's raw commands (`host.sendRadioRaw`) to [uuid]'s
  /// radio. Nothing about them is checked — they may key the transmitter or
  /// change any setting, which is what the extension's `requiresRadioRaw` told
  /// the operator at install. `refused` is `disconnected`, `unsupported` (a
  /// session that is not a [RawCommandSession]) or `invalid` (bytes its
  /// protocol cannot send).
  ///
  /// With a [reply] window it answers, within it, the answers to these
  /// commands alone where the session queues them, or else everything the
  /// connection received — the answers to the driver's own polls included,
  /// since no protocol says which bytes answer a command it never sent. Cut
  /// after the first [until], and at [rawReplyMaxBytes].
  Future<({String? refused, List<int>? reply})> sendNodeRaw(String uuid, List<int> bytes, {Duration reply = Duration.zero, List<int>? until}) async {
    final runtime = _runtimes[uuid];
    final session = connectedSession(uuid);
    final connection = runtime?.connection;
    if (runtime == null || session == null || connection == null) return (refused: 'disconnected', reply: null);
    if (session is! RawCommandSession) return (refused: 'unsupported', reply: null);
    final listening = reply > Duration.zero;
    final done = Completer<void>();
    final received = <int>[];
    void take(List<int> more) {
      if (done.isCompleted) return;
      // Only the bytes that just came can complete a terminator.
      final from = until == null ? 0 : (received.length - until.length + 1).clamp(0, received.length);
      received.addAll(more);
      final at = until == null ? -1 : _indexOfBytes(received, until, from);
      if (at >= 0) received.length = at + until!.length;
      if (received.length >= rawReplyMaxBytes) received.length = rawReplyMaxBytes;
      if (at >= 0 || received.length >= rawReplyMaxBytes) done.complete();
    }

    void tap(Uint8List chunk) {
      // The reply is this connection's: the next one's traffic is not its answer.
      if (identical(runtime.connection, connection)) take(chunk);
    }

    // Null until sendRaw returns: an answer before then is counted below.
    int? expected;
    var answered = 0;
    try {
      expected = session.sendRaw(
        bytes,
        onAnswer: listening
            ? (answer) {
                take(answer);
                if (++answered == expected && !done.isCompleted) done.complete();
              }
            : null,
      );
    } on FormatException {
      return (refused: 'invalid', reply: null);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:send-raw');
      return (refused: 'disconnected', reply: null);
    }
    if (!listening) return (refused: null, reply: null);
    if (expected == null) {
      runtime.rawTaps.add(tap);
    } else if (answered >= expected && !done.isCompleted) {
      done.complete();
    }
    await done.future.timeout(reply, onTimeout: () {});
    runtime.rawTaps.remove(tap);
    return (refused: null, reply: [...received]);
  }

  /// Sets [uuid]'s receive passband, as near as its radio can — see
  /// [PassbandSession]. A no-op for a radio whose driver cannot.
  void setNodePassband(String uuid, Passband passband) {
    final session = connectedSession(uuid);
    if (session is! PassbandSession) return;
    try {
      session.setPassband(passband);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:set-passband');
    }
  }

  /// Tells the operator a radio refused a RIT or XIT change ([RitXitSession.setRitXit]'s
  /// `refused`): one place for the panel, the keys and MIDI alike.
  void Function()? onRitXitRefused;

  /// Changes [uuid]'s RIT and XIT from what its radio last reported — switches one, nudges an
  /// offset, clears both — see [RitXitSession]. A no-op for a radio whose driver cannot, or has not
  /// read them yet: a change made from nothing would switch off what the radio has on. A no-op too
  /// for whoever may only look ([RadioService.viewOnly]): the keys, the Radio panel and a MIDI
  /// knob all come through here.
  void changeNodeRitXit(String uuid, RitXit Function(RitXit now) change) {
    if (_radio?.viewOnly() ?? false) return;
    final session = connectedSession(uuid);
    final now = stateFor(uuid).ritXit;
    if (session is! RitXitSession || now == null) return;
    final wanted = change(now);
    if (wanted == now) return;
    try {
      session.setRitXit(wanted, refused: onRitXitRefused);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:set-rit-xit');
    }
  }

  /// Sets [uuid]'s transmit monitor level for its current mode — see
  /// [MonitorLevelSession]. A no-op for a radio whose driver cannot.
  ///
  /// A drag asks for a level per frame; sent as asked, they queue behind one
  /// another on a radio that takes one command at a time (CI-V), holding up
  /// its transmit watch, and a read answered between two of them pulls the
  /// slider back. So the first goes at once and the rest at most one per
  /// [_monitorSetEvery], the last always sent.
  void setNodeMonitorLevel(String uuid, double level) {
    final runtime = _runtimes[uuid];
    if (runtime == null) return;
    if (runtime.monitorSetTimer != null) {
      runtime.monitorSetPending = level;
      // The slider draws its thumb from this state: held back from the radio,
      // the level still has to show where the drag is.
      _setState(uuid, stateFor(uuid).copyWith(monitorLevel: level));
      return;
    }
    _sendMonitorLevel(uuid, level);
    void hold() => runtime.monitorSetTimer = Timer(_monitorSetEvery, () {
      runtime.monitorSetTimer = null;
      final pending = runtime.monitorSetPending;
      runtime.monitorSetPending = null;
      if (pending == null) return;
      _sendMonitorLevel(uuid, pending);
      hold();
    });
    hold();
  }

  /// Sets [uuid]'s own [output] volume — see [RadioVolumeSession] — paced as a Monitor drag is
  /// ([setNodeMonitorLevel]). A no-op for a radio whose driver cannot.
  void setNodeRadioVolume(String uuid, RadioVolume output, double level) {
    _paced(uuid, 'volume:${output.name}', () => _sendRadioVolume(uuid, output, level));
    if (!stateFor(uuid).radioVolumes.containsKey(output)) return;
    _setState(uuid, stateFor(uuid).copyWith(radioVolumes: {...stateFor(uuid).radioVolumes, output: level}));
  }

  /// Sets the level of [uuid]'s receiver on the radio's own speaker — see [ReceiverAudioSession] —
  /// paced as [setNodeRadioVolume] is, and shown at once: the radio confirms it only on its reply.
  void setNodeReceiverLevel(String uuid, double level) {
    _paced(uuid, 'receiver:level', () => _sendReceiverAudio(uuid, (session) => session.setReceiverLevel(level)));
    if (stateFor(uuid).receiverAudio case final audio?) {
      _setState(uuid, stateFor(uuid).copyWith(receiverAudio: (level: level, balance: audio.balance, muted: audio.muted)));
    }
  }

  /// Sets where [uuid]'s receiver sits between the ears, -1 to 1, paced as its level is.
  void setNodeReceiverBalance(String uuid, double balance) {
    _paced(uuid, 'receiver:balance', () => _sendReceiverAudio(uuid, (session) => session.setReceiverBalance(balance)));
    if (stateFor(uuid).receiverAudio case final audio?) {
      _setState(uuid, stateFor(uuid).copyWith(receiverAudio: (level: audio.level, balance: balance, muted: audio.muted)));
    }
  }

  void setNodeReceiverMuted(String uuid, bool muted) => _sendReceiverAudio(uuid, (session) => session.setReceiverMuted(muted));

  void _sendReceiverAudio(String uuid, void Function(ReceiverAudioSession session) send) {
    final session = connectedSession(uuid);
    if (session is! ReceiverAudioSession) return;
    try {
      send(session);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:set-receiver-audio');
    }
  }

  /// Runs [send] at once, or, while a send under [key] is held, after it, the latest replacing
  /// the rest: at most one per [_monitorSetEvery], the last always sent. The caller shows its
  /// value meanwhile.
  void _paced(String uuid, String key, void Function() send) {
    final runtime = _runtimes[uuid];
    if (runtime == null) return;
    if (runtime.pacedTimers.containsKey(key)) {
      runtime.pacedPending[key] = send;
      return;
    }
    send();
    void hold() => runtime.pacedTimers[key] = Timer(_monitorSetEvery, () {
      runtime.pacedTimers.remove(key);
      final pending = runtime.pacedPending.remove(key);
      if (pending == null) return;
      pending();
      hold();
    });
    hold();
  }

  /// Mutes or unmutes [uuid]'s own [output] — see [RadioVolumeMuteSession]. A no-op for a radio
  /// whose driver cannot.
  void setNodeRadioVolumeMuted(String uuid, RadioVolume output, bool muted) {
    final session = connectedSession(uuid);
    if (session is! RadioVolumeMuteSession) return;
    try {
      session.setRadioVolumeMuted(output, muted);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:set-radio-volume-muted');
    }
  }

  /// Picks the input [uuid]'s radio transmits from — see [RadioMicInputSession]. A no-op for a
  /// radio whose driver cannot.
  void setNodeMicInput(String uuid, String input) {
    final session = connectedSession(uuid);
    if (session is! RadioMicInputSession) return;
    try {
      session.setMicInput(input);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:set-mic-input');
    }
  }

  void _sendRadioVolume(String uuid, RadioVolume output, double level) {
    final session = connectedSession(uuid);
    if (session is! RadioVolumeSession) return;
    try {
      session.setRadioVolume(output, level);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:set-radio-volume');
    }
  }

  void _sendMonitorLevel(String uuid, double level) {
    final session = connectedSession(uuid);
    if (session is! MonitorLevelSession) return;
    try {
      session.setMonitorLevel(level);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:set-monitor-level');
    }
  }

  /// Which receive levels [uuid]'s radio takes — none for a radio whose
  /// driver sets none, or one not connected.
  ReceiveLevels receiveLevelsFor(String uuid) => switch (connectedSession(uuid)) {
    final ReceiveLevelSession session => session.receiveLevels,
    _ => (af: false, rf: false, mute: false),
  };

  /// Sets [uuid]'s AF gain, RF gain or mute — see [ReceiveLevelSession]. A
  /// no-op for one its radio does not take.
  void setNodeReceiveLevel(String uuid, {double? af, double? rf, bool? muted}) {
    final session = connectedSession(uuid);
    if (session is! ReceiveLevelSession) return;
    final levels = session.receiveLevels;
    try {
      if (af != null && levels.af) session.setAfGain(af);
      if (rf != null && levels.rf) session.setRfGain(rf);
      if (muted != null && levels.mute) session.setMute(muted);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:set-receive-level');
    }
  }

  /// Puts [uuid]'s antenna tuner in line or bypasses it. A no-op for a radio
  /// whose driver has no tuner control; on a FlexRadio, in line is a tune —
  /// see [AntennaTunerSession].
  void setNodeTuner(String uuid, {required bool inline}) {
    final session = connectedSession(uuid);
    if (session is! AntennaTunerSession) return;
    try {
      session.setTuner(inline: inline);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:set-tuner');
    }
  }

  /// Whether [uuid]'s radio starts a tune apart from putting its tuner in
  /// line — see [AntennaTunerSession.canStartTune].
  bool canStartTuneFor(String uuid) => switch (connectedSession(uuid)) {
    final AntennaTunerSession session => session.canStartTune,
    _ => false,
  };

  /// When this app last started a tune on each radio: the tunes
  /// [stopNodeTunes] ends.
  final _tunesStarted = <String, int>{};

  /// Starts a tune on [uuid]'s radio — a carrier on the air. Only for an
  /// operator's explicit request; a no-op where [canStartTuneFor] is false.
  void startNodeTune(String uuid) {
    final session = connectedSession(uuid);
    if (session is! AntennaTunerSession) return;
    // A tune takes a moment to show as one in the radio's reports, and until
    // it does a second press would go out into it.
    final started = _tunesStarted[uuid];
    if (started != null && realNowMillis() - started < _tuneShowsWithinMillis) return;
    // Between the words of the app's own CW or voice message the radio reads
    // as receiving, and a tune there keys a carrier into the QSO.
    if (session case CwKeyerSession(cwSending: true)) return;
    if (_keyers.values.any((keyer) => keyer.cwSending)) return;
    if (_keyers.values.any((keyer) => keyer.voiceActivityFor(uuid) != null)) return;
    try {
      session.startTune();
      _tunesStarted[uuid] = realNowMillis();
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:start-tune');
    }
  }

  /// Ends every tune this app started that is still running, or too new to
  /// show yet — Escape's, and a panel's stop. True when it ended one. A tune
  /// started on the radio itself is the operator's at the radio, and left
  /// alone. A tune stopped stays listed while it still is one: a stop the
  /// radio dropped leaves the carrier on, and the next press sends it again.
  bool stopNodeTunes() {
    final now = realNowMillis();
    var stopped = false;
    _tunesStarted.removeWhere((uuid, started) {
      final age = now - started;
      if (age >= _tuneOutlastsMillis || (stateFor(uuid).tuner != TunerStatus.tuning && age >= _tuneShowsWithinMillis)) return true;
      if (connectedSession(uuid) case final AntennaTunerSession session) {
        try {
          session.stopTune();
          stopped = true;
          return false;
        } catch (e, st) {
          ErrorReportingService.report(e, st, context: 'cat:stop-tune');
        }
      }
      return true;
    });
    return stopped;
  }

  /// Pushes [watts] to the radio [uuid] names — what [setPower] does for
  /// radio1, for a panel pinned to another radio. Bypasses [RadioService]: a
  /// radio that is not radio1 has no app-wide value to keep in step.
  void setNodePower(String uuid, num watts) {
    final runtime = _runtimes[uuid];
    final session = runtime?.session;
    // Only a transceiver has RF output to set: a uuid naming a switch or a
    // keyer — radio1's stored designation read back from a stray record
    // included — changes nothing.
    if (session is! TransceiverSession) return;
    // The same echo guard [tuneNode] applies, and needed for the same
    // reason: every VFO notification — a typed frequency, a band pick —
    // arrives here too, and without this each one re-sends a power command
    // the radio already obeyed. Recorded only after the command lands, so a
    // throw doesn't leave a value remembered as delivered.
    if (runtime!.lastSentPower == watts) return;
    try {
      session.setPower(watts);
      runtime.lastSentPower = watts;
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:set-power');
    }
  }

  /// Picks [uuid]'s own antenna ports — see [RadioAntennaSession]. A no-op for
  /// a radio whose driver cannot.
  void setNodeAntenna(String uuid, {String? rx, String? tx}) {
    final session = connectedSession(uuid);
    if (session is! RadioAntennaSession) return;
    try {
      session.setAntenna(rx: rx, tx: tx);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:set-antenna');
    }
  }

  /// The last transmission [uuid] finished since the app started: its average
  /// SWR over the readings taken with RF out (null when there were none), and
  /// when it ended, in real milliseconds — a span to show for a few seconds,
  /// which must not travel with the app clock.
  ({double? swrAverage, int endedAtMillis})? lastTransmissionFor(String uuid) => _runtimes[uuid]?.lastTransmission;

  /// Whether the transmission under way, or else the last one, was a tune —
  /// a carrier into a match the tuner is still finding, or the operator is,
  /// whose SWR says nothing about the antenna.
  bool transmissionIsTuneFor(String uuid) => _runtimes[uuid]?.tune ?? false;

  /// The SWR average of the transmission under way, or else of the last one.
  double? swrAverageFor(String uuid) =>
      stateFor(uuid).telemetry.transmitting == true ? _runtimes[uuid]?.swrRunning : _runtimes[uuid]?.lastTransmission?.swrAverage;
}

/// The most of a raw command's reply kept: a radio streaming its scope would
/// otherwise fill a reply window with sweeps.
const rawReplyMaxBytes = 64 * 1024;

/// Where [needle] first starts in [haystack] at or after [from], or -1.
int _indexOfBytes(List<int> haystack, List<int> needle, [int from = 0]) {
  outer:
  for (var i = from; i + needle.length <= haystack.length; i++) {
    for (var j = 0; j < needle.length; j++) {
      if (haystack[i + j] != needle[j]) continue outer;
    }
    return i;
  }
  return -1;
}
