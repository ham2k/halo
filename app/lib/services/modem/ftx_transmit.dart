// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// FT8 and FT4 transmit on one radio (docs/design/modems.md § 9): a message
// made as audio and played by the radio's computer voice keyer, keyed so it
// starts half a second into its slot. A QSO is sequenced by whoever asks
// for each message, an extension, slot by slot from what the modem hears.

import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:halo_audio/halo_audio.dart';
import 'package:halo_core/halo_core.dart' show realNowMillis;

import '../cat/computer_voice_keyer.dart';
import '../error_reporting_service.dart';
import 'modem_service.dart';

/// Where a transmission starts in its slot: where the decoders look for it.
const kFtxStart = Duration(milliseconds: 500);

/// How late past [kFtxStart] a transmission may still start: asked for once
/// the slot before it is read, it answers what that slot said. Another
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

  /// The radio's keyer would not play it.
  refused,

  /// The encoder would not make it: no message FT8 or FT4 can send.
  unsendable,

  /// The operator stopped it, or another took its place.
  stopped,

  /// Another message already holds the radio.
  busy,

  /// Making or playing it failed, as a full disk or a radio dropping its
  /// link mid-command would.
  failed,
}

class FtxTransmitter extends ChangeNotifier {
  /// Sends [kind] on a radio, through what [_player] finds to play it.
  FtxTransmitter(
    this.kind, {
    required this._player,
    bool Function()? dataOff,
    Iterable<FtxTransmitter> Function()? siblings,
    String Function(Float32List samples)? writeAudio,
    Float32List Function(String kind, String message, double audioHz)? synthesize,
  }) : _dataOff = dataOff ?? (() => false),
       _siblings = siblings ?? (() => const []),
       _writeAudio = writeAudio ?? _writeTemp,
       _synthesize = synthesize ?? ((kind, message, audioHz) => Modem.synthesize(kind, message, audioHz: audioHz));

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

  int get _slotMs => kind.slot.inMilliseconds;

  /// The tone a message's lowest is sent at when its sender names none.
  double audioHz = 1500;

  _Due? _due;

  /// The slot index (UTC milliseconds over the slot's length) a message is
  /// due in, while one is.
  int? get dueSlot => _due?.slot;

  /// Whether a message is on the air.
  bool get sending => _due?.playing ?? false;

  /// Whether a message holds this transmitter, waiting or on the air.
  bool get busy => _due != null;

  /// Whether anything holds the radio, on this kind or another.
  bool get _radioBusy => busy || _siblings().any((other) => other.busy);

  bool _disposed = false;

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

  /// The slot index the last message went out in, while its exchange may
  /// still be running.
  int? _lastSlot;

  /// Ends whatever this radio sends, waiting or on the air, and the exchange
  /// its messages were part of. Whether there was anything to end: a
  /// message, or one sent in the last two slots, which is an FT8 or FT4 QSO
  /// between its messages. Without the second, Escape between messages
  /// would end the QSO and also do its usual job in the logging fields,
  /// which docs/design/logging-fields.md forbids.
  bool stop() {
    final due = _due;
    final last = _lastSlot;
    _lastSlot = null;
    final between = last != null && realNowMillis() ~/ _slotMs - last <= 2;
    if (_disposed || due == null) return between && !_disposed;
    _cancel(due);
    notifyListeners();
    return true;
  }

  /// Ends the message [owner] asked for, waiting or on the air: what goes
  /// when its extension stops it, or its handle closes. Whether there was one.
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
    if (!due.done.isCompleted) due.done.complete(FtxTransmitProblem.stopped);
  }

  @override
  void dispose() {
    stop();
    _disposed = true;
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

  void _schedule(int slot, {required String message, required Completer<FtxTransmitProblem?> done, double? audioHz, Object? owner}) {
    final due = _Due(slot, message: message, done: done, audioHz: audioHz, owner: owner);
    _due = due;
    final wait = _keyAt(slot) - realNowMillis();
    due.timer = Timer(Duration(milliseconds: wait < 0 ? 0 : wait), () => _fire(due));
  }

  void _fire(_Due due) {
    if (!identical(_due, due) || due.playing) return;
    due.cancel();
    final player = _player();
    if (player == null) return _end(due, _noPlayer);
    try {
      final Float32List samples;
      try {
        samples = _synthesize(kind.id, due.message, due.audioHz ?? audioHz);
      } on HaloAudioException {
        return _end(due, FtxTransmitProblem.unsendable);
      }
      for (var i = 0; i < samples.length; i++) {
        samples[i] *= _ftxLevel;
      }
      final path = _writeAudio(samples);
      due.playing = true;
      _lastSlot = due.slot;
      notifyListeners();
      player.playMade(
        path,
        done: (sent) {
          if (!identical(_due, due)) return;
          if (sent) return _end(due, null);
          _end(due, player.problem == null ? FtxTransmitProblem.stopped : FtxTransmitProblem.refused);
        },
      );
    } catch (e, st) {
      // The extension's answer says it failed.
      ErrorReportingService.report(e, st, context: 'ftx:send', told: true);
      if (due.playing) player.stopVoice();
      if (identical(_due, due)) _end(due, FtxTransmitProblem.failed);
    }
  }

  /// [due] ended: sent when [problem] is null.
  void _end(_Due due, FtxTransmitProblem? problem) {
    if (identical(_due, due)) _due = null;
    due.playing = false;
    if (!due.done.isCompleted) due.done.complete(problem);
    notifyListeners();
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

/// A message due in [slot], sent for [owner].
class _Due {
  _Due(this.slot, {required this.message, required this.done, this.audioHz, this.owner});

  final int slot;
  final String message;
  final double? audioHz;
  final Object? owner;
  final Completer<FtxTransmitProblem?> done;
  Timer? timer;
  bool playing = false;

  void cancel() => timer?.cancel();
}
