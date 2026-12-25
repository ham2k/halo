// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Modems on the station's radios (docs/design/modems.md § The app). One
// modem per radio and kind, shared by everything that watches it, open
// while anything does and while the radio's receive audio reaches the
// engine; found again each time that audio comes back. Skimmers beside
// them, each its own, reading a range of the radio's IQ. None of them
// spots: what goes on the board is for whoever shows what they read.

import 'dart:async';
import 'dart:math' as math;

import 'package:halo_audio/halo_audio.dart';
import 'package:halo_core/halo_core.dart' show looksLikeCallsign, modeForFrequency, realNowMillis;
import 'package:flutter/foundation.dart';

import '../audio/radio_audio.dart';
import '../cat/cat_service.dart';
import '../cat/computer_voice_keyer.dart' show MadeMessagePlayer;
import '../cat/equipment_brands.dart';
import '../cat/spectrum.dart' show IqListener;
import '../error_reporting_service.dart';
import '../settings_service.dart';
import 'ftx_transmit.dart';

/// Whether modems exist in this build: the experiment on, and an audio
/// engine on this device to tap.
bool modemsAvailable(SettingsService settings) => settings.experimentEnabled('modem') /* stored key, see experiments.yaml */ && HaloAudio.isSupported;

/// Why a [ModemWatch] reads nothing.
enum ModemProblem {
  /// The radio's receive audio does not reach this device: no Receive Audio
  /// is picked for it, or it is not connected.
  noAudio,

  /// The radio's Data answer is None: the operator keeps modems off it.
  dataOff,

  /// The modem would not open on that audio.
  failed,

  /// The radio's IQ does not reach the app, for a [SkimmerWatch]: it is not
  /// connected, or its scope is not one the app transforms from IQ.
  noIq,

  /// None of a [SkimmerWatch]'s range lies in the IQ the radio gives: a
  /// range on another band than the one the radio's scope is on.
  outOfRange,
}

/// One stream as a watch shows it: where it is, its figures, and what it
/// has read, latest last.
class ModemStreamView {
  ModemStreamView(this.id);

  final int id;
  ModemStreamState state = ModemStreamState.acquiring;
  double audioHz = 0;
  double widthHz = 0;
  double? snrDb;
  double? wpm;

  /// The radio frequency the stream sits on, while the radio's mode says
  /// how audio maps to it ([rfHzFor]). A skimmer's streams have it always,
  /// and no [audioHz]: they are read from IQ, not heard as a tone.
  double? rfHz;

  /// What it has read, latest last: its final copy, then [pending].
  String get text => _copy + pending;
  String _copy = '';

  /// What it has read since its final copy, and may still read
  /// differently: each segment that is not final replaces it.
  String pending = '';

  void _hear(ModemTextEvent event) {
    if (!event.isFinal) {
      pending = event.text;
      return;
    }
    pending = '';
    final copy = _copy + event.text;
    _copy = copy.length > kModemTextKept ? copy.substring(copy.length - kModemTextKept) : copy;
  }

  /// Whether it has ever locked: a search opens streams on what only looks
  /// like a station, as FT8's signals do to RTTY's, and shows them once
  /// they read.
  bool locked = false;
}

/// The audio tone a radio in RTTY mode hears the mark on, its dial showing
/// the mark's frequency: most makers' default.
const kRttyMarkHz = 2125.0;

/// The mark tone a radio by [manufacturer] hears in RTTY mode out of the
/// box: Elecraft's is its PITCH, 915 Hz from the factory. The operator can
/// set either otherwise, and the app does not read it from the radio.
double rttyMarkHzOf(String? manufacturer) => manufacturer == elecraftBrand ? 915 : kRttyMarkHz;

/// The radio frequency [audioHz] of audio sits at, with the radio's dial at
/// [dialKHz] in [mode]: above the dial on an upper sideband, below it on a
/// lower one, and in RTTY from the mark heard at [markHz] the way the
/// mode's sideband runs. Drivers name RTTY's two ways `RTTY`/`RTTY-R` or
/// `RTTY-LSB`/`RTTY-USB`, after the radio's own. Null in every other mode:
/// in CW the dial is the carrier the radio's CW pitch is heard at, which
/// the app does not know.
double? rfHzFor(double? dialKHz, String? mode, double audioHz, {double markHz = kRttyMarkHz}) {
  if (dialKHz == null || dialKHz <= 0) return null;
  final dialHz = dialKHz * 1000;
  return switch (mode) {
    'USB' || 'DATA-USB' => dialHz + audioHz,
    'LSB' || 'DATA-LSB' => dialHz - audioHz,
    'RTTY' || 'RTTY-LSB' => dialHz - (audioHz - markHz),
    'RTTY-R' || 'RTTY-USB' => dialHz + (audioHz - markHz),
    _ => null,
  };
}

/// How far a station's tone moves when the radio's dial moves [movedHz] in
/// [mode]: against the dial on an upper sideband, CW's own included, and
/// with it on a lower one. Null where the mode names no sideband.
double? toneShiftHz(String? mode, double movedHz) => switch (mode) {
  'CW' || 'CW-U' || 'USB' || 'DATA-USB' => -movedHz,
  'CW-R' || 'CW-L' || 'CWR' || 'LSB' || 'DATA-LSB' => movedHz,
  _ => null,
};

/// Whether a radio in [mode] hears RTTY's mark above its space: an upper
/// sideband turns the higher radio frequency, the mark, into the higher
/// tone.
bool rttyReversedIn(String? mode) => mode == 'USB' || mode == 'DATA-USB' || mode == 'RTTY-R' || mode == 'RTTY-USB';

/// What a modem reads.
enum DecoderKind {
  cw('cw'),
  rtty('rtty'),
  ft8('ft8'),
  ft4('ft4');

  const DecoderKind(this.id);

  /// The native modem's kind.
  final String id;

  /// Whether it reads whole messages in timed slots, rather than streams of
  /// text at a pitch.
  bool get framed => this == ft8 || this == ft4;

  /// A framed kind's slot.
  Duration get slot => this == ft4 ? const Duration(milliseconds: 7500) : const Duration(seconds: 15);
}

/// The kind a radio in [mode] with its dial at [dialKHz] is read with: FT8
/// or FT4 on an upper sideband or a data mode where the band plan keeps
/// their window, RTTY in RTTY and the other data modes, CW in every other.
/// Radios put FT8, FT4 and RTTY all in DATA-USB, or plain USB: the dial is
/// what tells them apart.
DecoderKind decoderKindFor(String? mode, {double? dialKHz}) {
  if (dialKHz != null && (mode == 'USB' || mode == 'DATA-USB' || mode == 'DATA-LSB')) {
    switch (modeForFrequency(dialKHz)) {
      case 'FT8':
        return DecoderKind.ft8;
      case 'FT4':
        return DecoderKind.ft4;
    }
  }
  return switch (mode) {
    'RTTY' || 'RTTY-R' || 'RTTY-LSB' || 'RTTY-USB' || 'DATA-LSB' || 'DATA-USB' => DecoderKind.rtty,
    _ => DecoderKind.cw,
  };
}

/// One message an FT8 or FT4 modem decoded, as a watch shows it.
class ModemDecodeView {
  ModemDecodeView(this.decode, {this.dialKHz, this.rfHz});

  final ModemDecodeEvent decode;

  /// The dial while its slot was heard, not where it went in the seconds
  /// the decode took to arrive. Every station in the passband shares it.
  final double? dialKHz;

  /// Where it was on the air, from [dialKHz] and its tone.
  final double? rfHz;

  /// The station calling CQ, when it is one ([cqOf]).
  late final ({String call, String? grid})? cq = cqOf(decode.message);
}

/// The station a decoded [message] calls CQ from, and its grid when it says
/// one: `CQ K1ABC FN42`, `CQ DX K1ABC`, `CQ POTA K1ABC FN42`. Null for any
/// other message, and for a call sent only as its hash.
({String call, String? grid})? cqOf(String message) {
  final words = message.trim().split(RegExp(r'\s+'));
  if (words.length < 2 || words.length > 4 || words.first != 'CQ') return null;
  final grid = RegExp(r'^[A-R]{2}[0-9]{2}$');
  final hasGrid = words.length > 2 && grid.hasMatch(words.last);
  final call = words[hasGrid ? words.length - 2 : words.length - 1];
  if (words.length - (hasGrid ? 1 : 0) > 3) return null;
  if (!looksLikeCallsign(call)) return null;
  return (call: call, grid: hasGrid ? words.last : null);
}

/// The most decodes a watch keeps: a busy band's last ten minutes or so.
const kModemDecodesKept = 600;

/// How long a watch remembers where the dial was: past a decode's slot and
/// the seconds it takes to arrive.
const kDialHistoryKept = Duration(minutes: 1);

/// The most of a stream's text a watch keeps.
const kModemTextKept = 600;

/// Where a CW stream is read at until the operator says.
const kCwPitchHz = 600.0;

/// How many streams a search opens at most.
const kModemSearchStreams = 4;

/// The least SNR an operator may ask a CW or RTTY decoder for, and the
/// most, in dB: under it a decoder reads its own least.
const kModemMinSnrRange = (low: 3.0, high: 40.0);

/// The CW speed a station is expected at, in wpm, and the range one is
/// normally keyed in: what the decoder weighs its reading of a station's
/// speed against, never a limit (docs/design/modems.md § 4). A range left
/// out is the decoder's own around [wpm].
typedef ModemSpeed = ({double wpm, double? lowWpm, double? highWpm});

/// The speeds a [ModemSpeed] names, in wpm.
const kModemSpeedRange = (low: 5.0, high: 60.0);

/// The most words a CW modem or skimmer is told to expect.
const kModemHintsMax = 2000;

/// The CW decoder's own expected speed, where none is set.
const kCwDefaultWpm = 20.0;

/// How often a CW watch looks at whether its radio is on the air.
const kOnAirPoll = Duration(milliseconds: 50);

/// How long before the radio is seen on the air its text is still the
/// operator's: a rig's own report of keying, through the operator's paddle,
/// reaches the app a CAT poll after the sidetone starts.
const kOnAirLeadMicros = 500000.0;

/// How long after the radio is seen back on receive its text is still the
/// operator's: the last element's sidetone and the report's own lag. A
/// station answering at once starts later than this.
const kOnAirTailMicros = 200000.0;

/// The most transmissions a watch remembers: more than a word read late
/// reaches back over.
const kOnAirSpansKept = 16;

/// [speed] said to a CW modem or skimmer: the decoder's own for null.
void _setSpeedOn(Modem modem, ModemSpeed? speed) {
  modem
    ..set('wpm', speed?.wpm ?? kCwDefaultWpm)
    ..set('wpm_low', speed?.lowWpm ?? 0)
    ..set('wpm_high', speed?.highWpm ?? 0);
}

/// The tones a [kind] watch may be read at: the 200 to 3000 Hz a receiver
/// passes, and in RTTY with the space, 170 Hz either side of the mark,
/// inside it too.
({double low, double high}) pitchRangeOf(DecoderKind kind) => kind == DecoderKind.rtty ? (low: 370, high: 2830) : (low: 200, high: 3000);

/// What a [ModemWatch] hears, one at a time, for whoever passes it on
/// rather than shows it: an extension's `host.modems` handle.
sealed class ModemHeard {}

/// A stream found, moved, locked or [ModemStreamState.lost]: the view as it
/// is now, its state the event's.
final class HeardStream extends ModemHeard {
  HeardStream(this.view, {required this.state, required this.tracked});
  final ModemStreamView view;
  final ModemStreamState state;

  /// Whether it is the stream read at the watch's pitch, not one a search
  /// found.
  final bool tracked;
}

/// A piece of text read on [view].
final class HeardText extends ModemHeard {
  HeardText(this.view, this.text, {this.own = false});
  final ModemStreamView view;
  final ModemTextEvent text;

  /// Read while the radio was transmitting: the operator's own sending, in
  /// the radio's sidetone or monitor, not a station on the air.
  final bool own;
}

/// An FT8 or FT4 message decoded.
final class HeardDecode extends ModemHeard {
  HeardDecode(this.view);
  final ModemDecodeView view;
}

/// An FT8 or FT4 slot read whole, after its decodes: what a QSO answers.
final class HeardSlot extends ModemHeard {
  HeardSlot(this.slotMillis, this.decodes);
  final int slotMillis;
  final int decodes;
}

/// What the watch reads and why it might read nothing changed: its
/// [ModemWatch.problem], [ModemWatch.searching] or [ModemWatch.pitchHz].
final class HeardState extends ModemHeard {}

/// The operator stopped FT8 and FT4 transmitting, as Escape does: a QSO an
/// extension sequences between its messages has nothing waiting for the
/// stop to take off the air, and must hear it to end.
final class HeardStop extends ModemHeard {}

class ModemService {
  ModemService({
    required this.cat,
    AudioEndpoint? Function(String radio)? receiveAudio,
    String? Function(String radio)? manufacturer,
    MadeMessagePlayer? Function(String radio)? player,
    AudioEngine? Function()? engine,
    RadioIq? iq,
    this.settings,
  }) : _receiveAudio = receiveAudio ?? ((radio) => _heardFrom(cat, radio)),
       _manufacturer = manufacturer ?? ((radio) => _madeBy(cat, radio)),
       _player = player ?? ((radio) => cat.computerVoiceKeyerFor(radio)),
       _engine = engine ?? (() => cat.audioEngine),
       _iq = iq ?? RadioIq(cat);

  /// Where a skimmer's IQ comes from.
  final RadioIq _iq;

  /// Whether [radio] (a station node) is on the air, in the parts a CW
  /// watch times apart: a logging set's radio as its set has it
  /// ([CatService.onAirParts]); any other by its rig's own report.
  ({bool rig, bool keyer, ({bool on, Duration ago})? keyerChange}) _onAir(String radio) => switch (cat.setOfRadio(radio)) {
    final set? => cat.onAirParts(set),
    null => (rig: cat.stateFor(radio).telemetry.isTransmitting, keyer: false, keyerChange: null),
  };

  /// The engine a skimmer's modem opens on: the one the radios' audio runs
  /// through.
  final AudioEngine? Function() _engine;

  /// What plays [radio]'s FT8 and FT4 messages: its computer voice keyer,
  /// while it plays voice messages from this computer.
  final MadeMessagePlayer? Function(String radio) _player;

  bool _stopsWithEscape = false;

  /// Stops every radio's FT8 and FT4 transmitting, as Escape does, and
  /// tells every FT8 and FT4 watch's leaseholders so: whether any message
  /// was waiting or on the air.
  bool stopTransmitting() {
    var stopped = false;
    for (final watch in [..._watches.values]) {
      stopped = (watch._transmitter?.stop() ?? false) | stopped;
      if (watch.kind.framed && !watch._heard.isClosed) watch._heard.add(HeardStop());
    }
    return stopped;
  }

  final CatService cat;

  /// Who made [radio], when the station knows.
  final String? Function(String radio) _manufacturer;

  static String? _madeBy(CatService cat, String radio) {
    final node = cat.nodeFor(radio);
    return node == null ? null : cat.typeFor(node)?.manufacturer;
  }

  /// The endpoint [radio]'s receive audio reaches the engine through, or
  /// null while it reaches none.
  final AudioEndpoint? Function(String radio) _receiveAudio;

  static AudioEndpoint? _heardFrom(CatService cat, String radio) {
    final audio = cat.radioAudio;
    if (audio == null) return null;
    for (final e in audio.loopEndpoints) {
      if (e.role == LoopRole.receive && e.radio == radio && !e.endpoint.isClosed) return e.endpoint;
    }
    return null;
  }

  final _watches = <String, ModemWatch>{};
  final _skimmers = <SkimmerWatch>{};

  /// Where the operator's least SNR for each decoder kind (`cw`, `rtty`)
  /// and skimmer kind (`cwSkimmer`, `rttySkimmer`) is kept, in dB, under
  /// the radio settings' [_minSnrKey]. Read once and written through: a
  /// settings write lands a while later, and a modem set at once must read
  /// what was just set.
  final SettingsService? settings;
  static const _minSnrKey = 'modemMinSnr';
  Map<String, dynamic>? _minSnrs;

  Map<String, dynamic> get _storedMinSnrs => _minSnrs ??= switch (settings?.settingValue(SettingsService.radioGroup, _minSnrKey)) {
    final Map<String, dynamic> byKind => {...byKind},
    _ => {},
  };

  /// [kind]'s least SNR, as the operator set it; null for the decoder's own.
  double? minSnr(String kind) {
    return (_storedMinSnrs[kind] as num?)?.clamp(kModemMinSnrRange.low, kModemMinSnrRange.high).toDouble();
  }

  /// Sets [kind]'s least SNR, null for the decoder's own, on every modem or
  /// skimmer of that kind on every radio, and keeps it for those opened
  /// later.
  void setMinSnr(String kind, double? db) {
    final clamped = db?.clamp(kModemMinSnrRange.low, kModemMinSnrRange.high).toDouble();
    final byKind = _minSnrs = {..._storedMinSnrs}..remove(kind);
    if (clamped != null) byKind[kind] = clamped;
    if (settings case final settings?) unawaited(settings.setSettingValue(SettingsService.radioGroup, _minSnrKey, {...byKind}));
    for (final watch in [..._watches.values]) {
      if (watch.kind.id == kind) watch._minSnrChanged();
    }
    for (final skimmer in [..._skimmers]) {
      if (skimmer.minSnrKind == kind) skimmer._minSnrChanged();
    }
  }

  /// Reads the kept levels again, for settings that changed without
  /// [setMinSnr].
  void reloadMinSnrs() {
    _minSnrs = null;
    for (final watch in [..._watches.values]) {
      watch._minSnrChanged();
    }
    for (final skimmer in [..._skimmers]) {
      skimmer._minSnrChanged();
    }
  }

  /// Whether [radio]'s Data answer is None (audio.md § 11.3): no modem reads it and none sends
  /// on it. Never answered reads it while it is heard, as before the question was asked.
  bool _dataOff(String radio) => cat.dataAnswer(radio) == false;

  /// A lease on the [kind] modem on [radio] (a station node's uuid).
  /// Release it when done; the modem closes with the last.
  ModemWatch watch(String radio, DecoderKind kind) {
    final watch = _watches.putIfAbsent('$radio ${kind.id}', () => ModemWatch._(this, radio, kind));
    watch._leases++;
    return watch;
  }

  /// A CW or RTTY skimmer on [radio]'s IQ (docs/design/modems.md § 10):
  /// every [kind] station from [fromHz] to [toHz] on the air, the IQ's own
  /// span where they are not given, at most [streams] at once. Each is its
  /// own, beside the radio's other modems and skimmers: two read two bands.
  /// Release it when done.
  SkimmerWatch skim(String radio, {DecoderKind kind = DecoderKind.cw, double? fromHz, double? toHz, int streams = kSkimmerStreams}) {
    if (kind.framed) throw ArgumentError.value(kind, 'kind', 'a skimmer reads CW or RTTY');
    final skimmer = SkimmerWatch._(this, radio, kind, fromHz, toHz, streams: streams);
    _skimmers.add(skimmer);
    return skimmer;
  }

  void _transmits() {
    if (_stopsWithEscape) return;
    _stopsWithEscape = true;
    cat.scheduledKeying.add(stopTransmitting);
  }

  void _drop(ModemWatch watch) {
    final key = '${watch.radio} ${watch.kind.id}';
    if (_watches[key] == watch) _watches.remove(key);
  }
}

/// What a modem on one radio reads, kept for whoever shows it. Shared by
/// every [ModemService.watch] of its kind on that radio.
class ModemWatch extends ChangeNotifier {
  ModemWatch._(this._service, this.radio, this.kind) : markHz = rttyMarkHzOf(_service._manufacturer(radio)) {
    _pitchHz = kind == DecoderKind.rtty ? markHz : kCwPitchHz;
    _service.cat.addListener(_onCat);
    _onCat();
  }

  final ModemService _service;
  final String radio;
  final DecoderKind kind;

  /// The tone the radio hears RTTY's mark on in RTTY mode ([rttyMarkHzOf]).
  final double markHz;

  int _leases = 0;
  Modem? _modem;

  final _heard = StreamController<ModemHeard>.broadcast(sync: true);

  /// Each thing the watch hears, as it hears it. Synchronous: a listener
  /// reads the views it is handed before the next event changes them.
  Stream<ModemHeard> get heard => _heard.stream;
  StreamSubscription<ModemEvent>? _events;
  AudioEndpoint? _source;

  /// The audio a modem would not open on, tried again only once the radio's
  /// audio changes: the station reports changes many times a second.
  AudioEndpoint? _failedOn;

  ModemProblem? _problem;
  ModemProblem? get problem => _problem;

  /// The radio's transmissions as its rig reports them, and as its keyer
  /// keys them: apart, because the keyer's are timed where they flip and
  /// the rig's only when a look sees them.
  final _rigOnAir = _OnAirSpans(), _keyerOnAir = _OnAirSpans();
  Timer? _onAirPoll;

  @visibleForTesting
  Modem? get modem => _modem;

  final _streams = <int, ModemStreamView>{};

  final _decodes = <ModemDecodeView>[];

  /// What an FT8 or FT4 modem decoded, oldest first.
  List<ModemDecodeView> get decodes => List.unmodifiable(_decodes);

  /// Where the dial has been, oldest first, from when on the system's clock:
  /// a slot's decodes arrive seconds after it ends, and belong to the dial
  /// as it was while the slot was heard.
  final _dials = <({int atMillis, double? kHz, String? mode})>[];

  /// The streams, lowest pitch first: the one read at the pitch, and each
  /// the search found once it has locked. Lost ones are gone.
  List<ModemStreamView> get streams => _streams.values.where((s) => s.locked || s.id == _tracked).toList()..sort((a, b) => a.audioHz.compareTo(b.audioHz));

  bool _searching = true;
  late double _pitchHz;
  int? _tracked;

  /// Whether the modem was last told the radio's sideband reverses RTTY's
  /// tones.
  bool? _reversed;

  /// Whether the modem finds its own streams, or reads one at [pitchHz].
  bool get searching => _searching;
  double get pitchHz => _pitchHz;

  /// Reads every tone that stands clear, each on a stream of its own.
  void search() {
    _searching = true;
    _apply();
    _heard.add(HeardState());
    notifyListeners();
  }

  /// The least SNR its decoder reads at, as the operator set it for the
  /// kind; null for the decoder's own.
  double? get minSnr => _service.minSnr(kind.id);

  /// Sets the kind's least SNR on every radio ([ModemService.setMinSnr]).
  void setMinSnr(double? db) => _service.setMinSnr(kind.id, db);

  void _minSnrChanged() {
    final modem = _modem;
    if (modem != null && !modem.isClosed && !kind.framed) modem.set('min_snr', minSnr ?? 0);
    _heard.add(HeardState());
    notifyListeners();
  }

  ModemSpeed? _speed;

  /// The CW speed it expects, as the last to steer it set it; null for the
  /// decoder's own.
  ModemSpeed? get speed => _speed;

  /// Expects a CW station at [speed], null for the decoder's own: shared
  /// steering, as [search] and [listenAt] are.
  void setSpeed(ModemSpeed? speed) {
    _speed = speed;
    final modem = _modem;
    if (modem != null && !modem.isClosed && kind == DecoderKind.cw) _setSpeedOn(modem, speed);
    _heard.add(HeardState());
    notifyListeners();
  }

  List<String> _hints = const [];

  /// The words a CW station is expected to send, as the last to steer it
  /// set them.
  List<String> get hints => _hints;

  /// Reads [words] — calls and exchange the operation expects — more
  /// readily than others, in place of those set before: shared steering, as
  /// [setSpeed] is.
  void setHints(List<String> words) {
    _hints = List.unmodifiable(words);
    final modem = _modem;
    if (modem != null && !modem.isClosed && kind == DecoderKind.cw) modem.hint(_hints);
  }

  /// Reads one stream at [hz].
  void listenAt(double hz) {
    _searching = false;
    _pitchHz = hz;
    _apply();
    _heard.add(HeardState());
    notifyListeners();
  }

  /// The stream read at [pitchHz], while one is.
  int? get trackedStream => _tracked;

  FtxTransmitter? _transmitter;

  /// FT8 and FT4 transmit on this radio; null for the kinds that only read.
  FtxTransmitter? get transmitter {
    if (!kind.framed) return null;
    return _transmitter ??= (() {
      _service._transmits();
      return FtxTransmitter(
        kind,
        player: () => _service._dataOff(radio) ? null : _service._player(radio),
        dataOff: () => _service._dataOff(radio),
        siblings: () => [
          for (final other in _service._watches.values)
            if (other != this && other.radio == radio) ?other._transmitter,
        ],
      );
    })();
  }

  /// Ends the message [owner] asked this radio to send, if it has one due
  /// or on the air.
  void stopSending(Object owner) => _transmitter?.stopFor(owner);

  /// The radio's dial, in kHz, while it is known.
  double? get dialKHz => _service.cat.stateFor(radio).vfo.freqKHz;

  /// Ends this lease; the last closes the modem.
  void release() {
    if (--_leases > 0) return;
    _service._drop(this);
    _service.cat.removeListener(_onCat);
    _transmitter?.dispose();
    _close();
    unawaited(_heard.close());
    dispose();
  }

  void _onCat() {
    _noteDial();
    if (_onAirPoll != null) _noteOnAir();
    final source = _service._dataOff(radio) ? null : _service._receiveAudio(radio);
    if (source != null && identical(source, _source) && _modem != null && !_modem!.isClosed) {
      _restamp();
      _reverse();
      _shift();
      return;
    }
    if (source != null && identical(source, _failedOn)) return;
    final hadStreams = _streams.isNotEmpty;
    _close();
    if (source == null) {
      _setProblem(_service._dataOff(radio) ? ModemProblem.dataOff : ModemProblem.noAudio);
      return;
    }
    try {
      final modem = source.engine.openModem(source, kind.id);
      _modem = modem;
      _source = source;
      _events = modem.events.listen(_onEvent, onDone: _onModemDone);
      if (kind == DecoderKind.cw) _onAirPoll ??= Timer.periodic(kOnAirPoll, (_) => _noteOnAir());
      _setProblem(null);
      if (hadStreams) notifyListeners();
      _apply();
      _streamsDial = null;
      _shift();
    } on HaloAudioException catch (e, stack) {
      // Whoever holds the watch hears it: the pane shows it, and an
      // extension's handle hears `problem: failed` and words it as it
      // chooses.
      ErrorReportingService.report(e, stack, context: 'modem:open', told: true);
      _failedOn = source;
      _setProblem(ModemProblem.failed);
    }
  }

  /// The modem's own settings, as the watch holds them: a search, or one
  /// stream at the pitch.
  void _apply() {
    final modem = _modem;
    if (modem == null || modem.isClosed || kind.framed) return;
    _reversed = null;
    _reverse();
    if (_tracked case final id?) modem.untrack(id);
    _tracked = null;
    modem.set('min_snr', minSnr ?? 0);
    if (kind == DecoderKind.cw) {
      _setSpeedOn(modem, _speed);
      modem.hint(_hints);
    }
    modem.set('search', _searching ? kModemSearchStreams.toDouble() : 0);
    if (!_searching) _tracked = modem.track(_pitchHz);
  }

  /// The dial the modem's streams were last placed under.
  ({double kHz, String? mode})? _streamsDial;

  /// A dial move moves the stations under it: the CW modem moves each
  /// stream it found with its station, and loses one moved out of its
  /// range. Left where it was, a stream hears nothing, and the search
  /// opens another on its station, its copy split between the two. A
  /// change of mode moves nothing: what it does to a tone depends on
  /// pitches the app does not know.
  void _shift() {
    final vfo = _service.cat.stateFor(radio).vfo;
    final was = _streamsDial;
    final kHz = vfo.freqKHz;
    _streamsDial = kHz == null ? null : (kHz: kHz, mode: vfo.mode);
    final modem = _modem;
    if (kind != DecoderKind.cw || was == null || kHz == null || was.mode != vfo.mode || modem == null || modem.isClosed) return;
    final shift = toneShiftHz(vfo.mode, (kHz - was.kHz) * 1000);
    if (shift != null && shift != 0) modem.set('shift', shift);
  }

  /// RTTY's tones the way round the radio's mode hears them, as the mode
  /// changes.
  void _reverse() {
    final modem = _modem;
    if (kind != DecoderKind.rtty || modem == null || modem.isClosed) return;
    final reversed = rttyReversedIn(_service.cat.stateFor(radio).vfo.mode);
    if (reversed == _reversed) return;
    modem.set('reverse', reversed ? 1 : 0);
    _reversed = reversed;
  }

  void _onEvent(ModemEvent event) {
    switch (event) {
      case ModemStreamEvent():
        if (event.state == ModemStreamState.lost) {
          final view = _streams.remove(event.id);
          if (view != null) _heard.add(HeardStream(view, state: event.state, tracked: event.id == _tracked));
        } else {
          final view = _streams.putIfAbsent(event.id, () => ModemStreamView(event.id))
            ..state = event.state
            ..audioHz = event.audioHz
            ..widthHz = event.widthHz;
          if (event.state == ModemStreamState.locked) view.locked = true;
          if (event.snrDb != null) view.snrDb = event.snrDb;
          if (event.wpm != null) view.wpm = event.wpm;
          view.rfHz = _rfHz(event.audioHz);
          _heard.add(HeardStream(view, state: event.state, tracked: event.id == _tracked));
        }
      case ModemTextEvent():
        final view = _streams[event.streamId];
        if (view == null) return;
        view._hear(event);
        if (event.wpm != null) view.wpm = event.wpm;
        // Looked at first: a keyer that flipped since the last look dates
        // its edge back to the flip, which may decide this text.
        _noteOnAir();
        _heard.add(HeardText(view, event, own: _sentOnAir(event)));
      case ModemDecodeEvent():
        final dial = _dialOver(event.slotMillis + kind.slot.inMilliseconds ~/ 2);
        final view = ModemDecodeView(event, dialKHz: dial.kHz, rfHz: rfHzFor(dial.kHz, dial.mode, event.audioHz));
        _decodes.add(view);
        _heard.add(HeardDecode(view));
        if (_decodes.length > kModemDecodesKept) _decodes.removeRange(0, _decodes.length - kModemDecodesKept);
      case ModemSlotEvent():
        _heard.add(HeardSlot(event.slotMillis, event.decodes));
        return;
      case ModemStoppedEvent():
        // Its source closed. The radio's audio may already come in through
        // another, as when the operator picks another sound card to hear it
        // on, and nothing the station reports would say so.
        final stopped = _source;
        _close();
        final again = _service._dataOff(radio) ? null : _service._receiveAudio(radio);
        if (again != null && !identical(again, stopped)) {
          _onCat();
        } else {
          _setProblem(_service._dataOff(radio) ? ModemProblem.dataOff : ModemProblem.noAudio);
        }
      case ModemLostEvent():
        // Its events backed up past what it holds: the copy has a hole, a
        // defect of the app's draining, not of the signal.
        debugPrint('[modem] ${kind.id} on $radio lost ${event.count} events');
      case ModemRangeEvent() || ModemImpulsesEvent():
        return;
    }
    notifyListeners();
  }

  /// Notes the radio going on the air or coming off it: the rig's word as of
  /// this look, the keyer's as of when it flipped.
  void _noteOnAir() {
    if (kind != DecoderKind.cw) return;
    final on = _service._onAir(radio), now = AudioEngine.nowMicros();
    _rigOnAir.note(on.rig, now);
    final change = on.keyerChange, last = _keyerOnAir.lastEdge;
    final flipped = change != null && change.on == on.keyer ? now - change.ago.inMicroseconds : null;
    // A flip from before the edge it would follow is an older one, standing
    // because this change went untimed: the look dates it. Clamped up to
    // that edge instead, the span would reach back over a station heard
    // between them.
    _keyerOnAir.note(on.keyer, flipped != null && (last == null || flipped >= last) ? flipped : now);
  }

  /// Whether [text] began while the radio was on the air.
  bool _sentOnAir(ModemTextEvent text) {
    final at = text.monoMicros;
    if (at == null) return false;
    return _rigOnAir.covers(at) || _keyerOnAir.covers(at);
  }

  void _onModemDone() {
    if (_modem != null) {
      _close();
      _setProblem(ModemProblem.noAudio);
      notifyListeners();
    }
  }

  void _noteDial() {
    final vfo = _service.cat.stateFor(radio).vfo;
    if (_dials.isNotEmpty && _dials.last.kHz == vfo.freqKHz && _dials.last.mode == vfo.mode) return;
    final now = realNowMillis();
    _dials.add((atMillis: now, kHz: vfo.freqKHz, mode: vfo.mode));
    // The last change before the oldest moment still asked about stays: it
    // says where the dial was then.
    final keep = _dials.lastIndexWhere((dial) => dial.atMillis <= now - kDialHistoryKept.inMilliseconds);
    if (keep > 0) _dials.removeRange(0, keep);
  }

  /// The dial at [utcMillis]: the last change before it, else the oldest
  /// known.
  ({int atMillis, double? kHz, String? mode}) _dialOver(int utcMillis) => _dials.lastWhere((dial) => dial.atMillis <= utcMillis, orElse: () => _dials.first);

  double? _rfHz(double audioHz) {
    final vfo = _service.cat.stateFor(radio).vfo;
    return rfHzFor(vfo.freqKHz, vfo.mode, audioHz, markHz: markHz);
  }

  /// A retune moves every stream's frequency with it.
  void _restamp() {
    var changed = false;
    for (final view in _streams.values) {
      final rf = _rfHz(view.audioHz);
      if (rf != view.rfHz) {
        view.rfHz = rf;
        changed = true;
        _heard.add(HeardStream(view, state: view.state, tracked: view.id == _tracked));
      }
    }
    if (changed) notifyListeners();
  }

  void _setProblem(ModemProblem? problem) {
    if (_problem == problem) return;
    _problem = problem;
    _heard.add(HeardState());
    notifyListeners();
  }

  /// Closes the modem, and with it its streams: another modem numbers its
  /// own from 1 again, and would write into these.
  void _close() {
    // Said lost, as the modem would at their end: a reader keeping streams
    // by id would otherwise write the next modem's stream 1 into this one's.
    for (final view in _streams.values) {
      _heard.add(HeardStream(view, state: ModemStreamState.lost, tracked: view.id == _tracked));
    }
    _streams.clear();
    unawaited(_events?.cancel());
    _events = null;
    _modem?.close();
    _modem = null;
    _source = null;
    _tracked = null;
    _reversed = null;
    _onAirPoll?.cancel();
    _onAirPoll = null;
    _rigOnAir.clear();
    _keyerOnAir.clear();
  }
}

/// One source's transmissions, on [AudioEngine.nowMicros]'s clock, the
/// latest last, one without an end while it is still on the air.
class _OnAirSpans {
  final _spans = <({double from, double? to})>[];

  bool get _on => _spans.isNotEmpty && _spans.last.to == null;

  /// When the source last went on the air or came off it; null before it
  /// first has.
  double? get lastEdge => switch (_spans.lastOrNull) {
    final span? => span.to ?? span.from,
    null => null,
  };

  /// Notes the source on the air or off it, changed at [at]. A change timed
  /// before the one it follows is taken as at that one.
  void note(bool on, double at) {
    if (on == _on) return;
    final last = _spans.lastOrNull, since = last == null ? at : math.max(at, last.to ?? last.from);
    if (on) {
      _spans.add((from: since, to: null));
      if (_spans.length > kOnAirSpansKept) _spans.removeAt(0);
    } else {
      _spans.last = (from: last!.from, to: since);
    }
  }

  /// Whether [at] falls in a transmission, or within its lead or tail.
  bool covers(double at) => _spans.any((span) => at >= span.from - kOnAirLeadMicros && (span.to == null || at <= span.to! + kOnAirTailMicros));

  void clear() => _spans.clear();
}

/// A radio's IQ, as the station gives it to a skimmer.
class RadioIq {
  RadioIq(this.cat);

  final CatService cat;

  /// The node [radio]'s IQ comes from: an SDR picked as its scope, or the
  /// radio.
  String nodeFor(String radio) => cat.spectrumNodeFor(radio);

  /// [listener] hears [node]'s IQ until the returned function is called.
  void Function() listen(String node, IqListener listener) => cat.listenIq(node, listener);

  /// Whether [node]'s IQ reaches its listeners now.
  bool hears(String node) => cat.hearsIq(node);
}

/// How many stations a skimmer reads at once unless told otherwise.
const kSkimmerStreams = 64;

/// The most stations a skimmer reads at once.
const kSkimmerStreamsMax = 64;

/// A CW or RTTY skimmer reading a range of one radio's IQ: every station
/// calling in it, each a stream placed on the air ([ModemStreamView.rfHz]),
/// an RTTY station at its mark. Its own,
/// not shared ([ModemService.skim]); it keeps the radio's scope running, as
/// a display does, while it is open.
class SkimmerWatch extends ChangeNotifier {
  SkimmerWatch._(this._service, this.radio, this.kind, this._fromHz, this._toHz, {required int streams}) : maxStreams = streams.clamp(1, kSkimmerStreamsMax) {
    _open();
    _service.cat.addListener(_onCat);
    _onCat();
  }

  final ModemService _service;
  final String radio;

  /// [DecoderKind.cw] or [DecoderKind.rtty].
  final DecoderKind kind;

  /// The most stations read at once.
  final int maxStreams;

  double? _fromHz;
  double? _toHz;

  /// The range read, on the air; null where it is the IQ's own edge.
  double? get fromHz => _fromHz;
  double? get toHz => _toHz;

  ModemSpeed? _speed;

  /// The CW speed its channels expect; null for the decoder's own.
  ModemSpeed? get speed => _speed;

  /// Expects a CW station at [speed] on each channel it opens from now on.
  void setSpeed(ModemSpeed? speed) {
    _speed = speed;
    final modem = _modem;
    if (modem != null && !modem.isClosed && kind == DecoderKind.cw) _setSpeedOn(modem, speed);
    _heard.add(HeardState());
    notifyListeners();
  }

  List<String> _hints = const [];

  /// The words its channels expect a station to send.
  List<String> get hints => _hints;

  /// Reads [words] more readily than others on every channel, open or
  /// opened later, in place of those set before.
  void setHints(List<String> words) {
    _hints = List.unmodifiable(words);
    final modem = _modem;
    if (modem != null && !modem.isClosed && kind == DecoderKind.cw) modem.hint(_hints);
  }

  /// The kind its least SNR is kept under: a skimmer's own, apart from the
  /// radio's decoder's.
  String get minSnrKind => '${kind.id}Skimmer';

  /// The least SNR its decoders read at; null for their own.
  double? get minSnr => _service.minSnr(minSnrKind);

  /// Sets it for every skimmer of its kind ([ModemService.setMinSnr]).
  void setMinSnr(double? db) => _service.setMinSnr(minSnrKind, db);

  void _minSnrChanged() {
    final modem = _modem;
    if (modem != null && !modem.isClosed) modem.set('min_snr', minSnr ?? 0);
    _heard.add(HeardState());
    notifyListeners();
  }

  Modem? _modem;
  StreamSubscription<ModemEvent>? _events;

  /// The station node whose IQ it reads ([RadioIq.nodeFor]).
  String? _node;
  void Function()? _unlisten;

  final _streams = <int, ModemStreamView>{};
  final _heard = StreamController<ModemHeard>.broadcast(sync: true);

  /// Each thing the skimmer hears, as it hears it, as [ModemWatch.heard].
  Stream<ModemHeard> get heard => _heard.stream;

  ModemProblem? _problem;

  /// [ModemProblem.noIq], [ModemProblem.outOfRange], or
  /// [ModemProblem.failed] when the modem would not open or stopped.
  ModemProblem? get problem => _problem;

  /// Whether the modem last said none of the range lies in the IQ.
  bool _outOfRange = false;

  /// Whether impulse noise, a power line's or an engine's, fills every
  /// frame the skimmer's search looks at: it reads through it, and may miss
  /// stations.
  bool get impulses => _impulses;
  bool _impulses = false;

  @visibleForTesting
  Modem? get modem => _modem;

  /// The stations it reads, lowest first, once each has locked.
  List<ModemStreamView> get streams => _streams.values.where((s) => s.locked).toList()..sort((a, b) => (a.rfHz ?? 0).compareTo(b.rfHz ?? 0));

  /// Reads [fromHz] to [toHz] from now on, the IQ's own edge for either not
  /// given. The stations read outside it are lost.
  void setRange({double? fromHz, double? toHz}) {
    _fromHz = fromHz;
    _toHz = toHz;
    _applyRange();
    _heard.add(HeardState());
    notifyListeners();
  }

  void release() {
    _service._skimmers.remove(this);
    _service.cat.removeListener(_onCat);
    _close();
    unawaited(_heard.close());
    dispose();
  }

  /// Stops reading: every stream lost, the IQ unheard, the modem closed.
  void _close() {
    _unlisten?.call();
    _unlisten = null;
    _node = null;
    for (final view in _streams.values) {
      _heard.add(HeardStream(view, state: ModemStreamState.lost, tracked: false));
    }
    _streams.clear();
    _impulses = false;
    unawaited(_events?.cancel());
    _events = null;
    _modem?.close();
    _modem = null;
  }

  /// The modem is gone under the skimmer, and does not come back: whoever
  /// holds it hears `problem: failed`.
  void _fail() {
    _close();
    _setProblem(ModemProblem.failed);
  }

  void _open() {
    final engine = _service._engine();
    try {
      if (engine == null) throw HaloAudioException('no audio engine');
      final modem = engine.openIqModem('${kind.id}skim');
      _modem = modem;
      _events = modem.events.listen(
        _onEvent,
        onDone: () {
          if (_modem != null) _fail();
        },
      );
      modem.set('streams', maxStreams.toDouble());
      modem.set('min_snr', minSnr ?? 0);
      if (kind == DecoderKind.cw) {
        _setSpeedOn(modem, _speed);
        modem.hint(_hints);
      }
      _applyRange();
    } on HaloAudioException catch (e, stack) {
      // Whoever holds the skimmer hears `problem: failed`, and words it.
      ErrorReportingService.report(e, stack, context: 'modem:open', told: true);
      _problem = ModemProblem.failed;
    }
  }

  void _applyRange() {
    final modem = _modem;
    if (modem == null || modem.isClosed) return;
    // 0 is the IQ's own edge.
    modem
      ..set('from', _fromHz ?? 0)
      ..set('to', _toHz ?? 0);
  }

  /// Follows the radio's scope to the node it comes from, and says whether
  /// its IQ reaches the skimmer.
  void _onCat() {
    if (_modem == null) return;
    final iq = _service._iq;
    final node = iq.nodeFor(radio);
    if (node != _node) {
      _unlisten?.call();
      _node = node;
      _unlisten = iq.listen(node, _onIq);
    }
    _settleProblem();
  }

  void _settleProblem() {
    final node = _node;
    if (_modem == null || node == null) return;
    _setProblem(
      !_service._iq.hears(node)
          ? ModemProblem.noIq
          : _outOfRange
          ? ModemProblem.outOfRange
          : null,
    );
  }

  void _onIq(Float32List iq, int rate, int centerHz) {
    final modem = _modem;
    if (modem == null || modem.isClosed) return;
    try {
      modem.writeIq(iq, rate: rate, centerHz: centerHz.toDouble());
    } on StateError catch (e, stack) {
      // Reported once, and the skimmer stops: left open, every block of IQ
      // would fail and report again.
      ErrorReportingService.report(e, stack, context: 'modem:iq', told: true);
      _fail();
    }
  }

  void _onEvent(ModemEvent event) {
    switch (event) {
      case ModemStreamEvent():
        if (event.state == ModemStreamState.lost) {
          final view = _streams.remove(event.id);
          if (view != null) _heard.add(HeardStream(view, state: event.state, tracked: false));
        } else {
          // A skimmer's stream is placed on the air by the modem itself.
          final view = _streams.putIfAbsent(event.id, () => ModemStreamView(event.id))
            ..state = event.state
            ..rfHz = event.audioHz
            ..widthHz = event.widthHz;
          if (event.state == ModemStreamState.locked) view.locked = true;
          if (event.snrDb != null) view.snrDb = event.snrDb;
          if (event.wpm != null) view.wpm = event.wpm;
          _heard.add(HeardStream(view, state: event.state, tracked: false));
        }
      case ModemTextEvent():
        final view = _streams[event.streamId];
        if (view == null) return;
        view._hear(event);
        if (event.wpm != null) view.wpm = event.wpm;
        _heard.add(HeardText(view, event));
      case ModemLostEvent():
        debugPrint('[modem] ${kind.id}skim on $radio lost ${event.count} events');
      case ModemRangeEvent():
        _outOfRange = event.fromHz == null;
        _settleProblem();
        return;
      case ModemImpulsesEvent():
        if (_impulses == event.on) return;
        _impulses = event.on;
        _heard.add(HeardState());
      case ModemDecodeEvent() || ModemSlotEvent() || ModemStoppedEvent():
        return;
    }
    notifyListeners();
  }

  void _setProblem(ModemProblem? problem) {
    if (_problem == problem) return;
    _problem = problem;
    _heard.add(HeardState());
    notifyListeners();
  }
}
