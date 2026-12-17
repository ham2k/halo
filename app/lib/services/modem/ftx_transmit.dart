// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// FT8 and FT4 transmit on one radio (docs/design/modems.md § 9): a message
// made as audio and played by the radio's computer voice keyer, keyed so it
// starts half a second into its slot, and a QSO run slot by slot from what
// the radio's modem hears.

import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:halo_audio/halo_audio.dart';
import 'package:halo_core/halo_core.dart' show realNowMillis;

import '../cat/computer_voice_keyer.dart';
import '../error_reporting_service.dart';
import 'ftx_qso.dart';
import 'modem_service.dart';

/// Where a transmission starts in its slot: where the decoders look for it.
const kFtxStart = Duration(milliseconds: 500);

/// How late past [kFtxStart] a transmission may still start, waiting for the
/// slot before it to be read so it answers what that slot said. Another
/// station's decoder still finds it, a second off.
const kFtxLateStart = Duration(seconds: 1);

/// How loud a message is made, below full scale: the radio's own input
/// sets the drive, and a full-scale tone clips some sound cards.
const _ftxLevel = 0.5;

/// Why a transmission did not go.
enum FtxTransmitProblem {
  /// This computer's audio does not reach the radio: it is not connected,
  /// or takes no key from here.
  noComputerAudio,

  /// The radio's Data answer is None: the operator keeps modems off it.
  dataOff,

  /// The radio's keyer would not play it ([FtxTransmitter.keyerProblem]).
  refused,

  /// The encoder would not make it: no message FT8 or FT4 can send.
  unsendable,

  /// The operator stopped it, or another took its place.
  stopped,

  /// A transmission or QSO already holds the radio.
  busy,

  /// Making or playing it failed, as a full disk or a radio dropping its
  /// link mid-command would.
  failed,
}

class FtxTransmitter extends ChangeNotifier {
  /// Sends [kind] on a radio whose modem of that kind is heard on [heard]
  /// (its [ModemWatch.heard]), through what [_player] finds to play it.
  FtxTransmitter(
    this.kind,
    Stream<ModemHeard> heard, {
    required this._player,
    bool Function()? dataOff,
    Iterable<FtxTransmitter> Function()? siblings,
    String Function(Float32List samples)? writeAudio,
    Float32List Function(String kind, String message, double audioHz)? synthesize,
  }) : _dataOff = dataOff ?? (() => false),
       _siblings = siblings ?? (() => const []),
       _writeAudio = writeAudio ?? _writeTemp,
       _synthesize = synthesize ?? ((kind, message, audioHz) => Modem.synthesize(kind, message, audioHz: audioHz)) {
    _heard = heard.listen(_onHeard);
  }

  final DecoderKind kind;
  final MadeMessagePlayer? Function() _player;

  /// Whether the radio's Data answer keeps modems off it, which [_player] then finds nothing for.
  final bool Function() _dataOff;

  /// Why nothing plays, once [_player] found nothing: the operator's None, or no audio.
  FtxTransmitProblem get _noPlayer => _dataOff() ? FtxTransmitProblem.dataOff : FtxTransmitProblem.noComputerAudio;

  /// The radio's transmitters of the other kinds: one keyer plays for them
  /// all, so the radio holds one transmission at a time among them.
  final Iterable<FtxTransmitter> Function() _siblings;

  /// Writes a message's audio where the keyer can play it from: its path.
  final String Function(Float32List samples) _writeAudio;

  /// Makes a message's audio; throws [HaloAudioException] for one the mode
  /// cannot send.
  final Float32List Function(String kind, String message, double audioHz) _synthesize;
  StreamSubscription<ModemHeard>? _heard;

  int get _slotMs => kind.slot.inMilliseconds;

  /// The tone our messages' lowest is sent at.
  double audioHz = 1500;

  FtxQso? _qso;

  /// The QSO running, until it is over and a new one starts.
  FtxQso? get qso => _qso;

  /// Called each time the QSO moves on or a message of it goes out.
  void Function(FtxQso qso)? onProgress;

  _Due? _due;

  /// The slot index (UTC milliseconds over the slot's length) a message is
  /// due in, while one is.
  int? get dueSlot => _due?.slot;

  /// Whether a message is on the air.
  bool get sending => _due?.playing ?? false;

  /// Whether a QSO or a single message holds this transmitter.
  bool get busy => (_qso != null && !_qso!.over) || _due != null;

  /// Whether anything holds the radio, on this kind or another.
  bool get _radioBusy => busy || _siblings().any((other) => other.busy);

  FtxTransmitProblem? _problem;

  /// Why the QSO's last message did not go, until it next starts one. A
  /// single message answers for itself ([sendOnce]).
  FtxTransmitProblem? get problem => _problem;

  /// The keyer's own reason, when it refused.
  ComputerVoiceProblem? get keyerProblem => _keyerProblem;
  ComputerVoiceProblem? _keyerProblem;

  /// The latest slot read whole.
  int? _lastRead;

  /// Each slot's decodes since the QSO started, until it is read.
  final _slots = <int, List<FtxHeard>>{};

  bool _disposed = false;

  /// Starts [qso] in place of anything the radio sends, on this kind or
  /// another: its first message in the first of its slots there is still
  /// time for. The operator's to start, so it takes the radio.
  void start(FtxQso qso) {
    stop();
    for (final other in _siblings()) {
      other.stop();
    }
    _problem = null;
    _keyerProblem = null;
    _qso = qso;
    if (_player() == null) {
      _problem = _noPlayer;
      qso.stop();
    } else {
      _schedule(_firstSlot(qso.parity), qso: qso);
    }
    notifyListeners();
  }

  /// Sends [message] once, for [owner], in the next slot of [parity] or the
  /// next slot of any, its lowest tone at [audioHz] or this radio's
  /// [audioHz]: null once it went out, or why it did not. Refused, busy,
  /// while anything else holds the radio.
  Future<FtxTransmitProblem?> sendOnce(String message, {int? parity, double? audioHz, Object? owner}) {
    if (_disposed || _radioBusy) return Future.value(FtxTransmitProblem.busy);
    if (_player() == null) return Future.value(_noPlayer);
    final done = Completer<FtxTransmitProblem?>();
    _schedule(_firstSlot(parity), message: message, done: done, audioHz: audioHz, owner: owner);
    notifyListeners();
    return done.future;
  }

  /// Ends whatever this radio sends — the QSO, the message due, the one on
  /// the air. Whether there was anything to end.
  bool stop() {
    if (_disposed) return false;
    final qso = _qso;
    final active = _due != null || (qso != null && !qso.over);
    if (qso != null && !qso.over) {
      qso.stop();
      _problem ??= FtxTransmitProblem.stopped;
    }
    if (_due case final due?) _cancel(due);
    if (active) notifyListeners();
    return active;
  }

  /// Ends the QSO alone, and its message: what goes when the pane that
  /// started it does. A single message an extension asked for still goes.
  bool stopQso() {
    final due = _due, qso = _qso;
    if (_disposed || qso == null || qso.over) return false;
    qso.stop();
    _problem ??= FtxTransmitProblem.stopped;
    if (due != null && identical(due.qso, qso)) _cancel(due);
    notifyListeners();
    return true;
  }

  /// Ends the message [owner] asked for, waiting or on the air: what goes
  /// when its extension's handle closes. Whether there was one.
  bool stopFor(Object owner) {
    final due = _due;
    if (_disposed || due == null || !identical(due.owner, owner)) return false;
    _cancel(due);
    notifyListeners();
    return true;
  }

  /// [due] ends unsent, stopped: off the air if it was on it.
  void _cancel(_Due due) {
    if (identical(_due, due)) _due = null;
    due.cancel();
    if (due.playing) _player()?.stopVoice();
    if (!(due.done?.isCompleted ?? true)) due.done!.complete(FtxTransmitProblem.stopped);
  }

  @override
  void dispose() {
    stop();
    _disposed = true;
    unawaited(_heard?.cancel());
    super.dispose();
  }

  Duration get _lead => _player()?.lead ?? Duration.zero;

  int _keyAt(int slot) => slot * _slotMs + (kFtxStart - _lead).inMilliseconds;

  /// The first slot of [parity] (either, when null) whose message can
  /// still start in it, late as [kFtxLateStart] allows.
  int _firstSlot(int? parity) {
    final now = realNowMillis();
    var slot = now ~/ _slotMs;
    if (now - _keyAt(slot) > kFtxLateStart.inMilliseconds) slot++;
    if (parity != null && slot % 2 != parity) slot++;
    return slot;
  }

  /// A QSO's message answers the slot before its own, so at its time it
  /// waits for that slot to be read, until [kFtxLateStart] past its time at
  /// most. A single message has nothing to wait on.
  void _schedule(int slot, {FtxQso? qso, String? message, Completer<FtxTransmitProblem?>? done, double? audioHz, Object? owner}) {
    final due = _Due(slot, qso: qso, message: message, done: done, audioHz: audioHz, owner: owner);
    _due = due;
    due.timer = Timer(Duration(milliseconds: _keyAt(slot) - realNowMillis()), () => _keyTime(due));
  }

  void _keyTime(_Due due) {
    if (!identical(_due, due)) return;
    if (due.qso == null || (_lastRead ?? -1) >= due.slot - 1) return _fire(due);
    due.late = true;
    // The deadline is the slot's, not the timer's: a timer that fired late,
    // or a slot joined part-way, has less of the second left.
    final left = _keyAt(due.slot) + kFtxLateStart.inMilliseconds - realNowMillis();
    due.timer = Timer(Duration(milliseconds: left < 0 ? 0 : left), () => _fire(due));
  }

  void _fire(_Due due) {
    if (!identical(_due, due) || due.playing) return;
    due.cancel();
    final qso = due.qso;
    due.step = qso?.step;
    final message = qso == null ? due.message : qso.message;
    if (message == null) return _end(due, FtxTransmitProblem.stopped);
    final player = _player();
    if (player == null) return _end(due, _noPlayer);
    try {
      final Float32List samples;
      try {
        samples = _synthesize(kind.id, message, due.audioHz ?? audioHz);
      } on HaloAudioException {
        return _end(due, FtxTransmitProblem.unsendable);
      }
      for (var i = 0; i < samples.length; i++) {
        samples[i] *= _ftxLevel;
      }
      final path = _writeAudio(samples);
      due.playing = true;
      notifyListeners();
      player.playMade(
        path,
        done: (sent) {
          if (!identical(_due, due)) return;
          if (sent) return _end(due, null);
          final problem = player.problem;
          if (qso != null) _keyerProblem = problem;
          _end(due, problem == null ? FtxTransmitProblem.stopped : FtxTransmitProblem.refused);
        },
      );
    } catch (e, st) {
      // The pane's status line or the extension's answer says it failed.
      ErrorReportingService.report(e, st, context: 'ftx:send', told: true);
      if (due.playing) player.stopVoice();
      if (identical(_due, due)) _end(due, FtxTransmitProblem.failed);
    }
  }

  /// [due] ended: sent when [problem] is null. Only a QSO's own message
  /// moves that QSO, or says why it stopped.
  void _end(_Due due, FtxTransmitProblem? problem) {
    if (identical(_due, due)) _due = null;
    due.playing = false;
    if (!(due.done?.isCompleted ?? true)) due.done!.complete(problem);
    final qso = due.qso;
    if (qso != null) {
      if (problem == null) {
        qso.wentOut(due.step!);
        if (!qso.over) _schedule(due.slot + 2, qso: qso);
      } else {
        _problem = problem;
        qso.stop();
      }
      onProgress?.call(qso);
    }
    notifyListeners();
  }

  void _onHeard(ModemHeard heard) {
    switch (heard) {
      case HeardDecode(:final view):
        if (_qso == null || _qso!.over) return;
        final slot = view.decode.slotMillis ~/ _slotMs;
        (_slots[slot] ??= []).add((message: view.decode.message, snrDb: view.decode.snrDb));
      case HeardSlot(:final slotMillis):
        final slot = slotMillis ~/ _slotMs;
        _lastRead = slot;
        final said = _slots.remove(slot) ?? const [];
        _slots.removeWhere((s, _) => s < slot);
        final qso = _qso;
        if (qso == null || qso.over || slot % 2 == qso.parity) return;
        if (qso.heard(said)) {
          onProgress?.call(qso);
          notifyListeners();
        }
        // The slot it waited on is read: one held past its time goes now.
        final due = _due;
        if (due != null && due.late && due.slot == slot + 1) _fire(due);
      default:
    }
  }

  static int _written = 0;

  /// A WAV of [samples] in the system's temporary directory; each one made
  /// replaces the one two before it, which has long finished playing.
  static String _writeTemp(Float32List samples) {
    final dir = Directory('${Directory.systemTemp.path}/halo-ftx')..createSync(recursive: true);
    final path = '${dir.path}/message-${_written++ % 2}.wav';
    File(path).writeAsBytesSync(wavOf(samples, AudioEngine.rate));
    return path;
  }
}

/// [samples] as a 16-bit mono WAV at [rate].
@visibleForTesting
Uint8List wavOf(Float32List samples, int rate) {
  final data = samples.length * 2;
  final bytes = ByteData(44 + data);
  void text(int at, String s) {
    for (var i = 0; i < s.length; i++) {
      bytes.setUint8(at + i, s.codeUnitAt(i));
    }
  }

  text(0, 'RIFF');
  bytes.setUint32(4, 36 + data, Endian.little);
  text(8, 'WAVE');
  text(12, 'fmt ');
  bytes.setUint32(16, 16, Endian.little);
  bytes.setUint16(20, 1, Endian.little);
  bytes.setUint16(22, 1, Endian.little);
  bytes.setUint32(24, rate, Endian.little);
  bytes.setUint32(28, rate * 2, Endian.little);
  bytes.setUint16(32, 2, Endian.little);
  bytes.setUint16(34, 16, Endian.little);
  text(36, 'data');
  bytes.setUint32(40, data, Endian.little);
  for (var i = 0; i < samples.length; i++) {
    bytes.setInt16(44 + i * 2, (samples[i].clamp(-1.0, 1.0) * 32767).round(), Endian.little);
  }
  return bytes.buffer.asUint8List();
}

/// A message due in [slot]: a QSO's, asked of it when it is keyed, or one
/// [message] sent for [owner].
class _Due {
  _Due(this.slot, {this.qso, this.message, this.done, this.audioHz, this.owner});

  final int slot;
  final FtxQso? qso;
  final String? message;
  final double? audioHz;
  final Object? owner;
  final Completer<FtxTransmitProblem?>? done;
  Timer? timer;

  /// The QSO's step when it went on the air: what went out.
  FtxStep? step;

  /// Its time came before the slot it answers was read.
  bool late = false;
  bool playing = false;

  void cancel() => timer?.cancel();
}
