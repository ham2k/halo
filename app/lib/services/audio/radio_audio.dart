// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The audio engine as the app holds it (docs/design/audio.md): one per
// launch, made the first time a radio's audio is wanted, and the operator's
// output devices in it, each opened once and shared by every radio heard on
// it.

import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:halo_audio/halo_audio.dart';
import 'package:halo_core/halo_core.dart' show realNowMillis;
import 'package:halo_i18n/halo_i18n.dart';

import '../cat/driver.dart' show RadioAudioLink, TalkAudioLink, TalkRoute;
import '../cat/so2r_audio.dart' show So2rEar;
import '../error_reporting_service.dart';
import '../settings_service.dart' show SettingsService;

/// Whether HaLo carries radio audio on this device: the experiment on, and
/// the audio engine here.
bool radioAudioAvailable(SettingsService settings) => settings.experimentEnabled('audio') /* stored key, see experiments.yaml */ && HaloAudio.isSupported;

/// Whether the operator hears this radio in HaLo, and talks through it, as
/// flags on its equipment node: what builds before a position's audio slots
/// read (`kSlotReceiveAudio`, `kSlotTransmitAudio`). Read once, to move them
/// there (`CatService._moveAudioChoices`), and left for an older build.
const receiveAudioConfigKey = 'receiveAudio';
const talkAudioConfigKey = 'talkAudio';

/// How far behind the radio its receive audio may fall, in milliseconds, on
/// its equipment node; absent for [receiveAudioDelayDefault]. The route's
/// depth adapts up to it: shorter is more immediate, and drops out at a
/// network stall longer than it. Per radio because it is set by the network
/// the radio is reached over — a wired LAN settles at a few milliseconds,
/// and a Wi-Fi link holds a FlexRadio's packets back for up to 200 ms with
/// nothing lost.
const receiveAudioDelayConfigKey = 'receiveAudioDelay';
const receiveAudioDelays = [40, 100, 250, 500];
const receiveAudioDelayDefault = 250;

/// The buffering [delay] is heard at, when [shortest] is the driver's
/// `shortestReceiveAudioDelay`: the next choice up from one the driver
/// cannot hold to, and the default for anything not a choice.
int receiveAudioDelayFor(Object? delay, {required int shortest}) {
  if (delay is! num || !receiveAudioDelays.contains(delay.toInt())) return receiveAudioDelayDefault;
  return receiveAudioDelays.firstWhere((choice) => choice >= delay.toInt() && choice >= shortest, orElse: () => receiveAudioDelays.last);
}

const _receiveStart = Duration(milliseconds: 20);

/// How far behind its card a radio on a sound card may fall: both ends are
/// this computer's, with no network between them.
const _cardDelayMs = 50;

/// A microphone and the radio's sender are both paced every few
/// milliseconds on this computer, with no network between them.
const _talkStart = Duration(milliseconds: 10);
const _talkMax = Duration(milliseconds: 100);

/// What an endpoint of the operator's audio is, as the loop latency
/// measurement (DEVLATENCY, docs/design/audio.md § 8) names it.
enum LoopRole {
  /// A radio's receive audio, as it reaches the engine.
  receive,

  /// The operator's microphone, for one over.
  microphone,

  /// What stands in for the microphone for one over ([RadioAudio.talkStimulus]).
  stimulus,

  /// A radio's transmit audio, as it leaves the engine.
  transmit,
}

class RadioAudio {
  RadioAudio({
    AudioEngine Function()? engine,
    List<AudioDevice> Function()? outputs,
    List<AudioDevice> Function()? inputs,
    ({List<AudioDevice> playback, List<AudioDevice> capture}) Function()? soundCards,
    ({String? id, String? name})? Function()? microphone,
    ({String? id, String? name})? Function()? output,
    double Function()? volume,
    double Function(String radio)? level,
    double Function(String radio)? balance,
    So2rEar? Function(String radio)? ear,
    bool Function(String radio)? holdsMicrophone,
    int Function(AudioEndpoint microphone)? microphoneFrames,
    this._onOutputGone,
    this._cardsWatchEvery = soundCardsFresh,
  }) : _newEngine = engine ?? AudioEngine.new,
       _outputs = outputs ?? HaloAudio.playbackDevices,
       _inputs = inputs ?? HaloAudio.captureDevices,
       // Without one of its own, the lists given for routing: a caller that
       // keeps the native library out of a test keeps it out of this too.
       _soundCards =
           soundCards ??
           (outputs == null && inputs == null
               ? _countedCards
               : () => (playback: (outputs ?? HaloAudio.playbackDevices)(), capture: (inputs ?? HaloAudio.captureDevices)())),
       _microphone = microphone ?? _systemDefault,
       _output = output ?? _systemDefault,
       _volume = volume ?? _unity,
       _level = level ?? _unityFor,
       _balance = balance ?? _centred,
       _ear = ear ?? _noEar,
       _holdsMicrophone = holdsMicrophone ?? _never,
       _microphoneFrames = microphoneFrames ?? _framesIn;

  final AudioEngine Function() _newEngine;
  final List<AudioDevice> Function() _outputs;
  final List<AudioDevice> Function() _inputs;

  /// The lists with their channel counts, which [_outputs] and [_inputs]
  /// leave out: counting probes every device, and those are read on the way
  /// to a key-down.
  final ({List<AudioDevice> playback, List<AudioDevice> capture}) Function() _soundCards;

  static ({List<AudioDevice> playback, List<AudioDevice> capture}) _countedCards() =>
      (playback: HaloAudio.playbackDevices(channels: true), capture: HaloAudio.captureDevices(channels: true));

  /// The operator's microphone, read at each over, so a change takes effect
  /// at the next key; null for the system's default input.
  final ({String? id, String? name})? Function() _microphone;

  /// The operator's headphones, which every radio heard in HaLo is mixed
  /// into: read as a radio's audio is routed, so a change takes effect as
  /// each radio's audio is routed again ([CatService.setOperatorHeadphones]).
  final ({String? id, String? name})? Function() _output;

  /// The mix's overall volume, and what each radio is mixed at before it:
  /// a route's gain is the two together ([applyGains]).
  final double Function() _volume;
  final double Function(String radio) _level;

  /// Where each radio sits between the ears, -1 (left) to 1 (right), 0 centred: the far ear
  /// turned down, the near one kept, applied over [_ear]'s.
  final double Function(String radio) _balance;

  /// Which ears each radio is heard in, as SO2R's switcher puts it when this
  /// computer is the switcher (`so2rSwitchComputer`): null for both, at its
  /// level, as with no switcher. Read with the gains ([applyGains]).
  final So2rEar? Function(String radio) _ear;

  /// Whether the microphone stays open for [microphoneHold] once an over on
  /// a radio ends, and opens ahead of a voice message on it
  /// ([warmMicrophone]): read at the end of each over, and again at every
  /// [reviewMicrophoneHold].
  final bool Function(String radio) _holdsMicrophone;

  /// The frames a held microphone has delivered so far ([AudioEndpoint.framesIn]).
  final int Function(AudioEndpoint microphone) _microphoneFrames;

  /// The station's output went away (unplugged): every radio heard on it
  /// has to be routed again, into it once it is back or to say it is not.
  final void Function()? _onOutputGone;

  /// How often the cards are read again while a radio waits on one ([awaitCard]).
  final Duration _cardsWatchEvery;

  static ({String? id, String? name})? _systemDefault() => null;
  static double _unity() => 1;
  static double _unityFor(String radio) => 1;
  static double _centred(String radio) => 0;
  static So2rEar? _noEar(String radio) => null;
  static bool _never(String radio) => false;
  static int _framesIn(AudioEndpoint microphone) => microphone.framesIn;
  AudioEngine? _engine;

  /// The output devices open, by the device they were asked for ('' for
  /// the system default).
  final _open = <String, AudioEndpoint>{};

  /// Each radio's routes into the output, to set their gain as the mix
  /// changes: a route the engine no longer has is forgotten as it is found.
  final _routes = <String, List<AudioRoute>>{};

  AudioEngine get engine => _engine ??= _newEngine();

  /// What each endpoint is, as it was opened for it: read by
  /// [loopEndpoints]. Those closed since are forgotten as each is added, or
  /// an over through each PTT press would hold one for the session.
  final _roles = <AudioEndpoint, ({LoopRole role, String? radio})>{};

  void _noteRole(AudioEndpoint endpoint, LoopRole role, [String? radio]) {
    _roles.removeWhere((endpoint, _) => endpoint.isClosed);
    _roles[endpoint] = (role: role, radio: radio);
  }

  /// Each radio's receive endpoint's route to the headphones.
  final _heardThrough = <AudioEndpoint, AudioRoute>{};

  /// How long [source]'s audio waits in HaLo on its way to the headphones,
  /// as the route's ring has averaged over the last half second; null for an
  /// endpoint no longer heard. The playback device's own buffer is not in it.
  double? toHeadphonesMs(AudioEndpoint source) {
    if (source.isClosed) return null;
    try {
      return _heardThrough[source]?.stats.depthMs;
    } on StateError {
      return null;
    }
  }

  /// The endpoints the operator's audio runs through now, each with what it
  /// is and, for a radio's receive or transmit, the radio's uuid. A
  /// microphone held between overs runs into nothing: listed, its probe
  /// would hear the room through a measurement whose over the stimulus
  /// carries.
  List<({AudioEndpoint endpoint, LoopRole role, String? radio})> get loopEndpoints {
    _roles.removeWhere((endpoint, _) => endpoint.isClosed);
    _heardThrough.removeWhere((endpoint, _) => endpoint.isClosed);
    return [
      for (final MapEntry(key: endpoint, value: (:role, :radio)) in _roles.entries)
        if (_overs > 0 || !identical(endpoint, _held)) (endpoint: endpoint, role: role, radio: radio),
    ];
  }

  /// Opened in place of the operator's microphone for each over while set:
  /// a test tone, for the loop latency measurement. Closed with the over.
  AudioEndpoint Function(AudioEngine engine)? talkStimulus;

  /// The sound cards this computer lists each way, each with how many
  /// channels it has: none when they will not list.
  ///
  /// Read again once [soundCardsFresh] has passed rather than on a change,
  /// which the engine is not told of: each read probes every card, and a
  /// picker or the resolver asks on every build.
  ({List<AudioDevice> playback, List<AudioDevice> capture}) get soundCards {
    final now = realNowMillis();
    if (_cards case final cards? when now - _cardsAt < soundCardsFresh.inMilliseconds) return cards;
    _cardsAt = now;
    try {
      return _cards = _soundCards();
    } on HaloAudioException {
      // No backend opened: the shack's state, which the audio mixing
      // settings' pickers say where the operator can act on it.
    } catch (e, st) {
      if (!_cardsFailureReported) ErrorReportingService.report(e, st, context: 'audio:sound-cards');
      _cardsFailureReported = true;
    }
    return _cards = (playback: const [], capture: const []);
  }

  static const soundCardsFresh = Duration(seconds: 5);
  ({List<AudioDevice> playback, List<AudioDevice> capture})? _cards;
  int _cardsAt = 0;

  /// One report a launch: the same failure comes back at every read.
  bool _cardsFailureReported = false;

  /// A link for [radio], whose audio may fall [delayMs] behind.
  RadioAudioLink link({required String radio, int delayMs = receiveAudioDelayDefault, bool Function()? selectedForListening}) =>
      _Link(this, radio, delayMs, selectedForListening);

  /// Sets every route's gain to its radio's level and the overall volume,
  /// in the ears it is put in: as a slider moves, so it is heard as it is
  /// set.
  ///
  /// Sent to the engine only where a radio's gains changed: this runs at
  /// every change of what the operator hears, a radio's every report among
  /// them, and each route's gain is a call into the engine.
  void applyGains() {
    for (final MapEntry(key: radio, value: routes) in _routes.entries) {
      final gains = _gainsFor(radio);
      if (_applied[radio] == gains) continue;
      _applied[radio] = gains;
      final (left, right) = gains;
      routes.removeWhere((route) {
        try {
          route.setGain(left, right);
          return false;
        } on StateError {
          return true;
        }
      });
    }
    _routes.removeWhere((_, routes) => routes.isEmpty);
    _applied.removeWhere((radio, _) => !_routes.containsKey(radio));
  }

  /// The gains each radio's routes were last set to ([applyGains]).
  final _applied = <String, (double, double)>{};

  /// [radio]'s gain in each ear, as its routes are set to it.
  (double, double) gainsFor(String radio) => _gainsFor(radio);

  (double, double) _gainsFor(String radio) {
    final gain = _level(radio) * _volume();
    final balance = _balance(radio).clamp(-1.0, 1.0);
    final (left, right) = (gain * math.min(1.0, 1 - balance), gain * math.min(1.0, 1 + balance));
    return switch (_ear(radio)) {
      null || So2rEar.both => (left, right),
      So2rEar.left => (left, 0.0),
      So2rEar.right => (0.0, right),
      So2rEar.muted => (0.0, 0.0),
    };
  }

  /// Closes every output but the station's: once each radio's audio has
  /// been routed again into the one now picked, the old one plays nothing.
  void closeOtherOutputs() {
    final keep = _outputKey(_output());
    for (final key in [..._open.keys]) {
      if (key != keep) _open.remove(key)?.close();
    }
  }

  static String _outputKey(({String? id, String? name})? device) => device == null ? '' : device.id ?? device.name ?? '';

  AudioRoute? _hear(String radio, int delayMs, AudioEndpoint source, void Function(String reason) why) {
    final output = _openOutput(why);
    if (output == null) return null;
    // The bridge's target stays under half its maximum. A route the engine
    // cannot make (no room for another, an endpoint gone) is the slice not
    // heard, said as such, not an error out of the radio's answer handler.
    try {
      final route = engine.connect(
        source,
        output,
        start: _receiveStart,
        max: Duration(milliseconds: 2 * delayMs),
      );
      _noteRole(source, LoopRole.receive, radio);
      _heardThrough.removeWhere((endpoint, _) => endpoint.isClosed);
      _heardThrough[source] = route;
      if (_channelOf[source] case final channel?) route.sourceChannel = channel;
      final gains = _gainsFor(radio);
      final (left, right) = gains;
      if (left != 1 || right != 1) route.setGain(left, right);
      // The radio's first route says what its routes are at; a later one
      // must not, over routes the next [applyGains] has yet to bring to it.
      if (!_routes.containsKey(radio)) _applied[radio] = gains;
      (_routes[radio] ??= []).add(route);
      return route;
    } on ArgumentError {
      why(t.settings.station.audioProblemRoute);
      return null;
    }
  }

  /// The sound card each radio is heard from ([hearCard]), by radio, and
  /// which card it was asked for: an input that would not open is null, and
  /// asked again for the same card does nothing, so its problem is said
  /// once rather than at every change of the radio's state.
  final _cardInputs = <String, ({String card, AudioEndpoint? input, String? said, bool missing})>{};

  /// Plays [card], a sound card on this computer, into the operator's
  /// headphones as [radio]'s receive audio: a radio on a USB codec. Opened
  /// in stereo, as a codec carries a radio's two receivers left and right;
  /// one with a single channel is heard in both ears. [channel] takes one of its two into both
  /// ears: a codec's main receiver alone, or an interface wired to one side.
  void hearCard(String radio, ({String? id, String? name}) card, void Function(String reason) why, {AudioChannel channel = AudioChannel.both}) {
    final key = '${card.id ?? card.name ?? ''}|${channel.name}';
    if (_cardInputs[radio]?.card == key) return;
    dropCard(radio);
    final reasons = <String>[];
    AudioEndpoint? input;
    var missing = false;
    try {
      final device = matchAudioDevice(_inputs(), id: card.id, name: card.name);
      if (device == null) {
        missing = true;
        reasons.add(t.settings.station.audioProblemReceiveCard(name: card.name ?? card.id ?? ''));
      } else {
        input = engine.openInput(deviceId: device.id, channels: 2);
        if (channel != AudioChannel.both) _channelOf[input] = channel;
        if (_hear(radio, _cardDelayMs, input, reasons.add) == null) {
          _channelOf.remove(input);
          input.close();
          input = null;
        }
      }
    } on HaloAudioException {
      // Not uploaded: a card another program holds is the shack's state.
      input?.close();
      input = null;
      reasons.add(t.settings.station.audioProblemReceiveCardOpen);
    }
    _cardInputs[radio] = (card: key, input: input, said: reasons.firstOrNull, missing: missing);
    // Said only once the attempt is recorded: a reason given changes the
    // radio's state, which asks for its card again.
    reasons.forEach(why);
  }

  /// Whether [radio] is heard from its sound card now.
  bool hearsCard(String radio) => _cardInputs[radio]?.input != null;

  /// Why [radio]'s card is not heard, as [hearCard] said it: null while it is, or was never asked.
  String? cardProblem(String radio) => _cardInputs[radio]?.said;

  /// Whether [radio]'s card was not among those this computer listed when it was asked for: what a
  /// card plugged in can change, unlike one listed that would not open.
  bool cardMissing(String radio) => _cardInputs[radio]?.missing ?? false;

  /// Lets go of [radio]'s card where it would not open, so the next [hearCard] for it tries again.
  void retryCard(String radio) {
    if (_cardInputs.containsKey(radio) && _cardInputs[radio]?.input == null) _cardInputs.remove(radio);
  }

  /// Whether [radio]'s codec was looked for since it became one to pair ([codecLookedFor]).
  bool codecLooked(String radio) => _codecLooked.contains(radio);

  /// Records that [radio]'s codec was looked for, or forgets it once it is no radio to pair.
  void codecLookedFor(String radio, bool looked) => looked ? _codecLooked.add(radio) : _codecLooked.remove(radio);
  final _codecLooked = <String>{};

  /// Whether [radio] waits on a sound card this computer may yet list: a codec to pair with, or its
  /// card that was not there. The engine is not told of a card plugged in, so while any radio
  /// waits the inputs are listed again every [soundCardsFresh] — without counting their channels,
  /// which probes each device — and a change is told to [changed] with the radios waiting then;
  /// with none waiting, nothing is read. A radio that starts waiting is told at the next read
  /// whatever it lists: what it was judged by may be older than the card.
  void awaitCard(String radio, bool waiting, {required void Function(Set<String> radios) changed}) {
    _cardsChanged = changed;
    if (waiting) {
      if (!_awaiting.add(radio)) return;
      _cardsSeen = null;
      _cardsWatch ??= Timer.periodic(_cardsWatchEvery, (_) => _readCardsAgain());
    } else if (_awaiting.remove(radio) && _awaiting.isEmpty) {
      _cardsWatch?.cancel();
      _cardsWatch = null;
      _cardsSeen = null;
    }
  }

  /// Whether any radio waits on a card, and so the cards are being read again.
  @visibleForTesting
  bool get watchesCards => _cardsWatch != null;

  final _awaiting = <String>{};
  Timer? _cardsWatch;
  String? _cardsSeen;
  void Function(Set<String> radios)? _cardsChanged;

  void _readCardsAgain() {
    final String listed;
    try {
      listed = [for (final card in _inputs()) '${card.id}|${card.name}'].join('\n');
    } on HaloAudioException {
      return;
    }
    if (listed == _cardsSeen) return;
    _cardsSeen = listed;
    // The counted list is read afresh by the next to ask, the pairing among them.
    _cardsAt = 0;
    _cardsChanged?.call({..._awaiting});
  }

  /// The input [radio] is heard from now: a new one each time it is routed
  /// again.
  @visibleForTesting
  AudioEndpoint? cardInput(String radio) => _cardInputs[radio]?.input;

  /// The channel [radio]'s sound card is heard from, as its route carries it: null while it is not
  /// heard.
  @visibleForTesting
  AudioChannel? cardChannel(String radio) => _heardThrough[cardInput(radio)]?.sourceChannel;

  /// Whether an over is going out through a sound card now.
  @visibleForTesting
  bool get talksToCard => _cardOver != null;

  /// Stops hearing [radio]'s sound card: its route goes with its input.
  void dropCard(String radio) {
    final input = _cardInputs.remove(radio)?.input;
    _channelOf.remove(input);
    input?.close();
  }

  /// The channel a stereo source is heard from, where it is not both: kept with the source, so
  /// a route made again to a new output hears the same one.
  final _channelOf = <AudioEndpoint, AudioChannel>{};

  /// The over going out through a sound card ([speakToCard]): the
  /// microphone's route and the card, closed together after it.
  ({TalkRoute over, AudioEndpoint card})? _cardOver;

  /// Opens the operator's microphone and [card], a sound card on this
  /// computer, and routes the one into the other, for one over: a radio on
  /// a USB codec takes its transmit audio from the card. False, with the
  /// reason given to [why], when either will not open.
  bool speakToCard(({String? id, String? name}) card, void Function(String reason) why, {String? radio}) {
    endCardOver();
    final AudioEndpoint output;
    try {
      final device = matchAudioDevice(_outputs(), id: card.id, name: card.name);
      if (device == null) {
        why(t.settings.station.audioProblemTalkCard(name: card.name ?? card.id ?? ''));
        return false;
      }
      output = engine.openOutput(deviceId: device.id);
    } on HaloAudioException {
      why(t.settings.station.audioProblemTalkCardOpen);
      return false;
    }
    final over = _speak(output, radio, why);
    if (over == null) {
      output.close();
      return false;
    }
    _cardOver = (over: over, card: output);
    return true;
  }

  /// Closes the over [speakToCard] opened: the microphone's route first, so
  /// the card is not left playing what it last had.
  void endCardOver() {
    final over = _cardOver;
    _cardOver = null;
    over?.over.close();
    over?.card.close();
  }

  /// A link that carries the station's microphone to [radio].
  TalkAudioLink talkLink({String? radio}) => _Talk(this, radio);

  TalkRoute? _speak(AudioEndpoint sink, String? radio, void Function(String reason) why) {
    final stimulus = talkStimulus;
    final source = stimulus == null ? _heldMicrophone(why) : stimulus(engine);
    if (source == null) return null;
    if (stimulus != null) _noteRole(source, LoopRole.stimulus);
    final AudioRoute route;
    try {
      route = engine.connect(source, sink, start: _talkStart, max: _talkMax);
    } on ArgumentError {
      if (stimulus != null) {
        source.close();
      } else if (_overs == 0) {
        _holdFor(radio);
      }
      why(t.settings.station.audioProblemMicrophoneOpen);
      return null;
    }
    _noteRole(sink, LoopRole.transmit, radio);
    // The stimulus is the measurement's, opened for this over alone.
    if (stimulus != null) return _Over(source.close);
    _overs++;
    _holdTimer?.cancel();
    return _Over(() {
      try {
        route.disconnect();
      } on StateError {
        // The engine closed first: its routes went with it.
      }
      if (_overs > 0 && --_overs == 0) _holdFor(radio);
    });
  }

  /// How long the operator's microphone stays open after an over or a voice
  /// message on a radio that holds it ([_holdsMicrophone]), for the next
  /// over: opening a device takes long enough to clip the first syllable,
  /// and a Bluetooth headset switches profiles, its sound changing, each
  /// time its microphone opens or closes.
  static const microphoneHold = Duration(minutes: 5);

  /// The operator's microphone while it is open: for the overs routed from
  /// it ([_overs]), and between them while it is held ([_holdTimer]). An
  /// open microphone is one the system shows as listening, so it is never
  /// open past an over except for a radio that holds it.
  AudioEndpoint? _held;

  /// The device [_held] was opened for, as [_deviceKey] names it.
  String? _heldKey;

  /// The radio the microphone was last used or opened ahead for, whose
  /// [_holdsMicrophone] keeps it open.
  String? _heldFor;

  /// [_held]'s frames when it was last known to be delivering, and when that
  /// was, on the real clock: how long a device was quiet is not the
  /// operator's time travel.
  int _heldFrames = 0;
  int _heldSeenAt = 0;

  /// The overs routed from [_held] now.
  int _overs = 0;
  Timer? _holdTimer;

  /// Whether the operator's microphone is open now.
  @visibleForTesting
  bool get microphoneOpen => !(_held?.isClosed ?? true);

  static String _deviceKey(({String? id, String? name})? device) => device == null ? '' : device.id ?? device.name ?? '';

  /// How long a held microphone may deliver nothing before the next over
  /// opens it again: a device delivers every few milliseconds, and one just
  /// opened takes a moment to start.
  static const microphoneSilentFor = Duration(milliseconds: 250);

  /// The operator's microphone, opened unless it is held open already. One
  /// held for a device no longer picked is closed and the pick opened,
  /// except under a live over, which keeps the one it has. So is one that
  /// stopped delivering while held: a device the system left started as it
  /// slept or its sound server restarted carries every over as silence,
  /// with nothing to say so.
  AudioEndpoint? _heldMicrophone(void Function(String reason) why) {
    final wanted = _deviceKey(_microphone());
    if (_held case final held? when !held.isClosed && (_overs > 0 || (_heldKey == wanted && _delivering(held)))) return held;
    _releaseMicrophone();
    final microphone = _openOperatorMicrophone(why);
    if (microphone == null) return null;
    _noteRole(microphone, LoopRole.microphone);
    _held = microphone;
    _heldKey = wanted;
    _heldFrames = _microphoneFrames(microphone);
    _heldSeenAt = realNowMillis();
    // Unplugged, or its Bluetooth link dropped: the next over opens it again.
    microphone.gone.then((_) {
      if (identical(_held, microphone)) _releaseMicrophone();
    }).ignore();
    return microphone;
  }

  /// Whether [held] delivered since it was last seen to, where long enough
  /// has passed to tell.
  bool _delivering(AudioEndpoint held) {
    final now = realNowMillis();
    if (now - _heldSeenAt < microphoneSilentFor.inMilliseconds) return true;
    final frames = _microphoneFrames(held);
    if (frames == _heldFrames) return false;
    _heldFrames = frames;
    _heldSeenAt = now;
    return true;
  }

  /// Opens the operator's microphone ahead of an over on [radio] — a voice
  /// message starting, which the operator may break into at any moment —
  /// and holds it for [microphoneHold], where [radio] holds it at all. One
  /// that will not open is given to [why] for the record; the over that
  /// needs it opens it again, and says so on the radio's row.
  void warmMicrophone(String radio, {required void Function(String reason) why}) {
    if (_overs > 0 || talkStimulus != null || !_holdsMicrophone(radio)) return;
    if (_heldMicrophone(why) == null) return;
    _holdFor(radio);
  }

  /// Closes a microphone held between overs once what held it changed: its
  /// radio out of a phone mode or gone, or another microphone picked.
  void reviewMicrophoneHold() {
    if (_held == null || _overs > 0) return;
    if (!_holds(_heldFor)) _releaseMicrophone();
  }

  bool _holds(String? radio) => radio != null && _heldKey == _deviceKey(_microphone()) && _holdsMicrophone(radio);

  /// With no over routed from it, keeps the microphone open for [radio]'s
  /// next over, or closes it.
  void _holdFor(String? radio) {
    _holdTimer?.cancel();
    _holdTimer = null;
    _heldFor = radio;
    if (_held == null) return;
    if (!_holds(radio)) return _releaseMicrophone();
    _holdTimer = Timer(microphoneHold, _releaseMicrophone);
  }

  void _releaseMicrophone() {
    _holdTimer?.cancel();
    _holdTimer = null;
    final held = _held;
    _held = null;
    _heldKey = null;
    _heldFor = null;
    held?.close();
  }

  AudioEndpoint? _openOperatorMicrophone(void Function(String reason) why) {
    final wanted = _microphone();
    String? deviceId;
    if (wanted != null) {
      final List<AudioDevice> devices;
      try {
        devices = _inputs();
      } on HaloAudioException {
        why(t.settings.station.audioProblemMicrophoneOpen);
        return null;
      }
      final device = matchAudioDevice(devices, id: wanted.id, name: wanted.name);
      if (device == null) {
        why(t.settings.station.audioProblemMicrophone(name: wanted.name ?? wanted.id ?? ''));
        return null;
      }
      deviceId = device.id;
    }
    try {
      return engine.openInput(deviceId: deviceId);
    } on HaloAudioException {
      why(t.settings.station.audioProblemMicrophoneOpen);
      return null;
    }
  }

  AudioEndpoint? _openOutput(void Function(String reason) why) {
    final wanted = _output();
    final name = _outputKey(wanted);
    final open = _open[name];
    if (open != null) return open;
    String? deviceId;
    if (wanted != null) {
      final List<AudioDevice> devices;
      try {
        devices = _outputs();
      } on HaloAudioException {
        why(t.settings.station.audioProblemOutputOpen);
        return null;
      }
      final device = matchAudioDevice(devices, id: wanted.id, name: wanted.name);
      if (device == null) {
        why(t.settings.station.audioProblemOutput(name: wanted.name ?? wanted.id ?? ''));
        return null;
      }
      deviceId = device.id;
    }
    try {
      final endpoint = engine.openOutput(deviceId: deviceId);
      _open[name] = endpoint;
      // Unplugged: every route into it died with it, so each radio heard on
      // it is routed again ([_onOutputGone]), into it if it is back or to
      // say it is not.
      endpoint.gone.then((_) {
        if (!identical(_open[name], endpoint)) return;
        _open.remove(name)?.close();
        _onOutputGone?.call();
      }).ignore();
      return endpoint;
    } on HaloAudioException {
      // Not uploaded: a device another program holds, or one just
      // unplugged, is the shack's state, not a defect.
      why(t.settings.station.audioProblemOutputOpen);
      return null;
    }
  }

  void close() {
    _cardsWatch?.cancel();
    _cardsWatch = null;
    _awaiting.clear();
    _codecLooked.clear();
    _roles.clear();
    _heardThrough.clear();
    _applied.clear();
    _cardOver = null;
    _holdTimer?.cancel();
    _holdTimer = null;
    _held = null;
    _heldKey = null;
    _heldFor = null;
    _overs = 0;
    _cardInputs.clear();
    _channelOf.clear();
    _open.clear();
    _routes.clear();
    _engine?.close();
    _engine = null;
  }
}

class _Link implements RadioAudioLink {
  _Link(this._audio, this._radio, this._delayMs, this._selectedForListening);

  final RadioAudio _audio;
  final String _radio;
  final int _delayMs;
  final bool Function()? _selectedForListening;

  @override
  AudioEngine get engine => _audio.engine;

  @override
  bool get selectedForListening => _selectedForListening?.call() ?? true;

  @override
  AudioRoute? hear(AudioEndpoint source, {required void Function(String reason) why}) => _audio._hear(_radio, _delayMs, source, why);
}

class _Talk implements TalkAudioLink {
  _Talk(this._audio, this._radio);

  final RadioAudio _audio;
  final String? _radio;

  @override
  AudioEngine get engine => _audio.engine;

  @override
  TalkRoute? speak(AudioEndpoint sink, {required void Function(String reason) why}) => _audio._speak(sink, _radio, why);
}

/// One over: the route from the microphone, and what ends with it.
class _Over implements TalkRoute {
  _Over(this._end);

  void Function()? _end;

  @override
  void close() {
    final end = _end;
    _end = null;
    end?.call();
  }
}
