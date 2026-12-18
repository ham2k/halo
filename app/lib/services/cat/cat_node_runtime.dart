// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What CatService keeps for each node while it is connected.

part of 'cat_service.dart';

class _NodeRuntime {
  final String uuid;

  _NodeRuntime(this.uuid);

  EquipmentState state = const EquipmentState();
  EquipmentConnection? connection;
  EquipmentSession? session;

  /// The Flex connection this node leases, by its pool key: which station
  /// it was bound to when it connected.
  String? flexPoolKey;

  /// On a Flex's device entry: its slices are being moved onto their
  /// stations' connections.
  bool flexRebinding = false;
  bool flexRebindAgain = false;
  StreamSubscription<Uint8List>? subscription;
  CatCancelToken? cancel;

  /// Raw commands awaiting their reply ([_RadioControls.sendNodeRaw]): each
  /// sees every chunk received, before the driver does.
  final rawTaps = <void Function(Uint8List chunk)>{};

  void heard(Uint8List chunk) {
    if (rawTaps.isEmpty) return;
    for (final tap in [...rawTaps]) {
      tap(chunk);
    }
  }

  /// The last value moved between this node and the app's VFO, in either
  /// direction — the echo guard. Without it an app→radio tune and the
  /// radio's confirmation of it keep re-triggering each other.
  VfoReading? lastSent;

  /// What this connection has heard the radio itself say ([RadioProofWatch]).
  final proof = RadioProofWatch();

  /// A band picked by name that this radio is on its way to
  /// (`cat_band_pick.dart`).
  String? bandPick;
  Timer? bandPickTimer;

  /// Whether the radio reported another band while [bandPick] waited.
  bool bandPickHeldReport = false;

  /// The frequency this radio was last heard on, by band and
  /// [bandModeFamily] ([bandMemoryKey]): where a band pick sends it. Kept
  /// across reconnects, like a radio's own band stack.
  final lastFreqByBand = <String, double>{};

  /// [lastSent]'s counterpart for transmit power, which travels on its own
  /// commands rather than inside a [VfoReading].
  num? lastSentPower;

  /// Per-node, deliberately: two overlapping connects to the SAME node race
  /// to own it, and the loser must not install its connection.
  int attemptSeq = 0;

  /// Watches for a connection that is up but saying nothing — see
  /// [EquipmentState.stale].
  Timer? staleTimer;

  /// Watches a designated radio that has gone silent long enough to be
  /// reconnected — see [CatService.silentDropAfter].
  Timer? silenceTimer;

  /// Readings in a row that found a rotator where the last one left it,
  /// counted from its last turn — see [rotatorStalledAfterReadings].
  int rotatorStillReadings = 0;

  /// When this session's radio first and last answered, in real milliseconds
  /// — what [silenceTimer] waits on before it may be armed. Null until it
  /// answers.
  int? answeringSinceMillis;
  int? lastHeardMillis;

  /// Silent drops in a row that each ended a short session. Kept across
  /// reconnects; cleared by [CatService.connect].
  int shortSilentDrops = 0;

  /// The operator pressed Disconnect. Distinct from every other route to
  /// `disconnected`, and the distinction is the whole safety of the idle
  /// retry: without it, "off because I said so" and "off because the radio
  /// vanished" are the same state, and a retry loop would keep switching the
  /// radio back on under the operator. app-polo's auto-reconnect did exactly
  /// that. Cleared by [connect], so asking for it again resumes retrying.
  bool userDisconnected = false;

  /// The last attempt opened the port and refused it over its control lines
  /// ([SerialFailure.lines]) — hardware flow control another program left
  /// on, which lasts until the cable is replugged. Retrying on its own would
  /// only open the port again, and opening raises RTS: on a Digirig, a key-up
  /// per retry for the rest of the session. Cleared by [connect], the
  /// operator's own try after replugging.
  bool linesRefused = false;

  /// The port the idle retry watches for a return, with the transport that
  /// can say when it is back: set when an attempt finds it missing
  /// ([SerialFailure.missing]), or at a drop when its transport can list it,
  /// so a replugged cable reconnects at once rather than at the next step of
  /// its backoff. Null once an attempt gets past it.
  ({EquipmentTransport transport, Map<String, dynamic> target})? missingPort;

  /// Whether the watch has seen [missingPort] unlisted since it was set: a
  /// port only counts as back once it has been seen gone.
  bool missingPortSeenGone = false;

  /// See [CatService.spectrumFrames]. Created by the first display to ask.
  /// Each sweep goes with the scope it is from: 0 for the session's own, and
  /// a key of [spectrumScopes] for the others.
  StreamController<(int, SpectrumFrame)>? spectrum;

  /// See [CatService.listenIq]: whoever hears the scope's IQ, each a reason
  /// for the scope to run as a display is.
  final iqListeners = <IqListener>{};

  /// The session the listeners hear, and what stops them hearing it.
  IqSession? iqSession;
  void Function()? iqDetach;

  /// Whether anything wants the scope running: a display, or an IQ listener
  /// where the scope may give IQ. A scope the radio sweeps itself gives an
  /// IQ listener nothing, so it alone does not start one.
  bool get spectrumWanted => (spectrum?.hasListener ?? false) || (iqListeners.isNotEmpty && (session == null || session is IqSession));

  /// The sweeps opened beyond the session's own ([MultiScopeSession]), by
  /// key, with the span and bin each was last asked for.
  final spectrumScopes = <int, ({SpectrumScope scope, int? span, double? binHz})>{};
  int spectrumScopeKeys = 0;

  /// The scope whose sweeps each display draws; absent is the session's own.
  final spectrumScopeOf = <Object, int>{};

  /// How many sweeps beyond its own the session has run at most since one
  /// was turned down or failed: asked for no more until [spectrumScopeRetry]
  /// fires, for one turned down, or the scope restarts.
  int? spectrumScopeLimit;

  /// Why the last sweep beyond the session's own was turned down or ended, in
  /// the operator's words: what a display cropping for want of one says,
  /// kept while it is asked for again. Null where there is nothing to tell
  /// the operator, as for a driver that threw.
  String? spectrumScopeRefusal;

  /// The next ask for a sweep turned down, and how many were turned down in a
  /// row since one last drew a sweep: the wait doubles with each
  /// ([CatServiceSpectrum._spectrumScopeRetryWait]).
  Timer? spectrumScopeRetry;
  int spectrumScopeRefusals = 0;

  /// Why each display drawing a wider sweep than its own width has no sweep
  /// of its own, in the operator's words: see [CatService.spectrumCroppedWhy].
  final spectrumCrops = <Object, String>{};

  /// For an SDR, the radio each display naming it asked it to follow, in the
  /// order they asked: see [CatService.followSdr].
  final sdrFollows = <Object, String>{};

  /// The speed and reference level the other sweeps were last given.
  (SpectrumSpeed?, double?)? spectrumLook;

  /// Whether this connection's scope was started — what a demand changes.
  bool spectrumStarted = false;

  /// The width in Hz each display drawing this scope shows, by display: see
  /// [CatService.wantSpectrumWidth].
  final spectrumWidths = <Object, int>{};

  /// How many logical pixels wide each display in [spectrumWidths] draws it, where it says.
  final spectrumPixels = <Object, int>{};

  /// The Hz each point of the session's own sweep covers, from its latest: what a
  /// display cropping it gets, which [CatService.wantSpectrumWidth] weighs.
  double? spectrumPointHz;

  /// The displays in [spectrumWidths] that may move the scope: neither
  /// secondary nor on a panel that may not command the radio
  /// ([CatService.spectrumLedElsewhere]).
  final spectrumLeaders = <Object>{};

  /// A change of [spectrumLeaders] is on its way to CatService's listeners.
  bool spectrumLeadersTelling = false;

  /// The span last asked of this scope since it started, for those widths:
  /// what the radio reports lags the ask, and a start re-reports the last
  /// session's, so neither says whether this one was asked.
  int? spectrumSpanAsked;

  /// The operator pressed Connect on this SDR: it stays connected with no
  /// display drawing it, until they press Disconnect.
  bool sdrPinned = false;

  /// Connects, disconnects and edits of this SDR under way. While any is,
  /// nothing else starts one — two connects to a one-client server
  /// supersede each other — and each settles the SDR again as it ends.
  int sdrBusy = 0;

  /// An SDR's pending idle release, and its next try at connecting while a
  /// display waits — see [CatServiceSpectrum._settleSdr].
  Timer? sdrRelease;
  Timer? sdrRetry;

  /// Why this SDR's last connection ended, in the operator's words: what a
  /// display shows while it is tried again, until a sweep arrives. A server
  /// that fails the same way on every try would otherwise read as one that
  /// is still being waited for. Forgotten once no display wants it, and when
  /// the operator connects, disconnects or edits it.
  String? sdrDropReason;

  void cancelSdrTimers() {
    sdrRelease?.cancel();
    sdrRelease = null;
    sdrRetry?.cancel();
    sdrRetry = null;
  }

  /// Each scope's last sweep, by its key in [spectrum]: the window and scale
  /// the quiet sweeps of a transmission keep, and how often it sweeps
  /// ([CatService.spectrumFrames]).
  final spectrumLastSweeps = <int, _LastSweep>{};

  /// When the radio was last seen keyed (real millis).
  int? spectrumKeyedAt;
  Timer? spectrumQuiet;

  /// A Monitor slider's sets, at most one per [_monitorSetEvery]: what is
  /// asked while one is held waits for it, the latest replacing the rest.
  Timer? monitorSetTimer;
  double? monitorSetPending;

  /// The same, per Radio Volume slider and per receiver level or balance, by what each sets.
  final pacedTimers = <String, Timer>{};
  final pacedPending = <String, void Function()>{};

  void stopQuietSweeps() {
    spectrumQuiet?.cancel();
    spectrumQuiet = null;
    spectrumLastSweeps.clear();
    spectrumKeyedAt = null;
  }

  /// For a runtime going away: its quiet sweeps, and a wait to ask again for
  /// a sweep the radio turned down.
  void cancelSpectrumTimers() {
    stopQuietSweeps();
    spectrumScopeRetry?.cancel();
  }

  /// The transmission under way: SWR readings taken with RF out.
  double _swrSum = 0;
  int _swrCount = 0;

  /// The last SWR read with RF out while the radio did not yet say it was
  /// transmitting.
  ({num value, int atMillis})? _swrBeforeKeying;
  ({double? swrAverage, int endedAtMillis})? lastTransmission;

  /// Whether the transmission under way, or else the last one, was a tune:
  /// the tuner said it was tuning, or the radio that its carrier was a tune
  /// ([tuneCarrier]), at key-down or while on the air.
  bool tune = false;

  /// What this session last said of its tune carrier — see [TuneCarrierSink].
  bool tuneCarrier = false;

  /// When the tuner last turned to tuning, while it still says so. A polled
  /// rig reads its tuner every few polls, so a `tuning` can outlast the tune
  /// by seconds: only a fresh one makes the next key-down a tune.
  int? _tuningSinceMillis;

  void noteTuner(TunerStatus? status) => _tuningSinceMillis = status == TunerStatus.tuning ? realNowMillis() : null;

  /// What the radio said of its tune for the session just closed: the next
  /// one says it again, or has none.
  void forgetTune() {
    tuneCarrier = false;
    _tuningSinceMillis = null;
  }

  /// An SWR reading. Counted only while RF is out: between words on SSB a
  /// radio reads SWR 1.0 at no power, which would flatter every average.
  void noteSwr(num value, {required num? powerOut, required bool? transmitting}) {
    if ((powerOut ?? 0) <= 0) return;
    if (transmitting == true) {
      _swrSum += value;
      _swrCount++;
    } else {
      _swrBeforeKeying = (value: value, atMillis: realNowMillis());
    }
  }

  /// A key-down this soon after the last key-up continues that transmission
  /// rather than starting one: CW break-in unkeys between characters, and
  /// averaging each element alone leaves a reading or two per average.
  static const _breakInMillis = 500;

  /// A polled driver reports the first meters of a transmission just BEFORE
  /// the transmission itself — its poller reads on the transition — so a
  /// reading from the second before keying belongs to this one.
  ///
  /// A radio that reports a tune before its carrier has reported it by now.
  /// A tune and an ordinary over are never one transmission, however close:
  /// break-in would otherwise carry a released TUNE into the CW after it.
  void startTransmission() {
    final now = realNowMillis(), last = lastTransmission, since = _tuningSinceMillis;
    final tuning = tuneCarrier || (since != null && now - since <= 1000);
    if (last == null || now - last.endedAtMillis > _breakInMillis || tuning != tune) {
      _swrSum = 0;
      _swrCount = 0;
    }
    tune = tuning;
    final early = _swrBeforeKeying;
    if (early != null && now - early.atMillis <= 1000) {
      _swrSum += early.value;
      _swrCount++;
    }
    _swrBeforeKeying = null;
  }

  /// The transmission under way's average so far; null before a reading with RF out.
  double? get swrRunning => _swrCount == 0 ? null : _swrSum / _swrCount;

  void endTransmission() {
    lastTransmission = (swrAverage: _swrCount == 0 ? null : _swrSum / _swrCount, endedAtMillis: realNowMillis());
  }
}

class _MeterReadings extends ChangeNotifier {
  void notify() => notifyListeners();
}

/// A scope's last sweep, when it arrived (real millis), and the time its
/// sweeps typically lie apart.
class _LastSweep {
  final SpectrumFrame frame;
  final int at;
  final int? every;
  const _LastSweep(this.frame, this.at, this.every);
}
