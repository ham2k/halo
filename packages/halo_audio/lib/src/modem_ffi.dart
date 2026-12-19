// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Modems' binding (docs/design/modems.md, halo_modem.h). A part of
// audio_ffi.dart, so it opens the same library and reaches the engine's
// handle.

part of 'audio_ffi.dart';

final _modemOpen = _lib
    .lookupFunction<
      Pointer<Void> Function(Pointer<Void>, Int32, Pointer<Utf8>, Int64, Int64, Pointer<Utf8>, Int32),
      Pointer<Void> Function(Pointer<Void>, int, Pointer<Utf8>, int, int, Pointer<Utf8>, int)
    >('halo_modem_open');
final _modemNew = _lib.lookupFunction<Pointer<Void> Function(Pointer<Utf8>, Pointer<Utf8>, Int32), Pointer<Void> Function(Pointer<Utf8>, Pointer<Utf8>, int)>(
  'halo_modem_new',
);
final _modemFeed = _lib.lookupFunction<Int32 Function(Pointer<Void>, Pointer<Float>, Int32, Int32), int Function(Pointer<Void>, Pointer<Float>, int, int)>(
  'halo_modem_feed',
);
final _modemSet = _lib.lookupFunction<Int32 Function(Pointer<Void>, Pointer<Utf8>, Double), int Function(Pointer<Void>, Pointer<Utf8>, double)>(
  'halo_modem_set',
);
final _modemHint = _lib.lookupFunction<Int32 Function(Pointer<Void>, Pointer<Utf8>), int Function(Pointer<Void>, Pointer<Utf8>)>('halo_modem_hint');
final _modemTrack = _lib.lookupFunction<Int64 Function(Pointer<Void>, Double, Double), int Function(Pointer<Void>, double, double)>('halo_modem_track');
final _modemUntrack = _lib.lookupFunction<Int32 Function(Pointer<Void>, Int64), int Function(Pointer<Void>, int)>('halo_modem_untrack');
final _modemTake = _lib.lookupFunction<Int32 Function(Pointer<Void>, Pointer<Utf8>, Int32), int Function(Pointer<Void>, Pointer<Utf8>, int)>('halo_modem_take');
final _modemClose = _lib.lookupFunction<Void Function(Pointer<Void>), void Function(Pointer<Void>)>('halo_modem_close');
final _modemOpenIq = _lib
    .lookupFunction<
      Pointer<Void> Function(Pointer<Utf8>, Int64, Int64, Pointer<Utf8>, Int32),
      Pointer<Void> Function(Pointer<Utf8>, int, int, Pointer<Utf8>, int)
    >('halo_modem_open_iq');
final _modemNewIq = _lib.lookupFunction<Pointer<Void> Function(Pointer<Utf8>, Pointer<Utf8>, Int32), Pointer<Void> Function(Pointer<Utf8>, Pointer<Utf8>, int)>(
  'halo_modem_new_iq',
);
final _modemWriteIq = _lib
    .lookupFunction<Int32 Function(Pointer<Void>, Pointer<Float>, Int32, Int32, Double), int Function(Pointer<Void>, Pointer<Float>, int, int, double)>(
      'halo_modem_write_iq',
    );
final _modemFeedIq = _lib
    .lookupFunction<Int32 Function(Pointer<Void>, Pointer<Float>, Int32, Int32, Double), int Function(Pointer<Void>, Pointer<Float>, int, int, double)>(
      'halo_modem_feed_iq',
    );
final _modemFtxSynth = _lib
    .lookupFunction<
      Int32 Function(Pointer<Utf8>, Pointer<Utf8>, Double, Int32, Pointer<Float>, Int32, Pointer<Utf8>, Int32),
      int Function(Pointer<Utf8>, Pointer<Utf8>, double, int, Pointer<Float>, int, Pointer<Utf8>, int)
    >('halo_modem_ftx_synth');

const _modemTakeBytes = 64 * 1024;

/// Modems on an engine still open, by the token their notice carries.
final _engineModems = <int, Modem>{};
final _onModemEvents = _port((token) => _engineModems[token]?._drain());

/// A modem: a decoder of [kind] on its own thread, reading a tap on one of
/// an [AudioEngine]'s sources, or fed by hand ([Modem.offline]).
class Modem {
  Modem._(this.kind, this._handle, this._engine, this._token);

  /// A modem of [kind] fed by [feed] on this isolate: for a recording, and
  /// for tests. Throws [HaloAudioException] for a kind there is none of.
  factory Modem.offline(String kind) {
    final k = kind.toNativeUtf8();
    final err = malloc<Uint8>(_errLen);
    err[0] = 0;
    try {
      final handle = _modemNew(k, err.cast(), _errLen);
      if (handle == nullptr) throw HaloAudioException(err.cast<Utf8>().toDartString());
      return Modem._(kind, handle, null, null);
    } finally {
      malloc.free(k);
      malloc.free(err);
    }
  }

  /// A modem of an IQ [kind] ("cwskim", "rttyskim") fed by [feedIq] on this isolate: for
  /// tests. Throws [HaloAudioException] for a kind there is none of, or one
  /// that reads audio.
  factory Modem.offlineIq(String kind) {
    final k = kind.toNativeUtf8();
    final err = malloc<Uint8>(_errLen);
    err[0] = 0;
    try {
      final handle = _modemNewIq(k, err.cast(), _errLen);
      if (handle == nullptr) throw HaloAudioException(err.cast<Utf8>().toDartString());
      return Modem._(kind, handle, null, null);
    } finally {
      malloc.free(k);
      malloc.free(err);
    }
  }

  /// [message] as [kind] ("ft8", "ft4") sends it, its lowest tone at
  /// [audioHz], at [rate] samples a second: from its first symbol to its
  /// last, with no silence either side. Throws [HaloAudioException] for a
  /// mode there is none of, or a message the mode cannot carry.
  static Float32List synthesize(String kind, String message, {required double audioHz, int rate = AudioEngine.rate}) {
    final k = kind.toNativeUtf8();
    final text = message.toNativeUtf8();
    final err = malloc<Uint8>(_errLen);
    err[0] = 0;
    Pointer<Float> out = nullptr;
    try {
      final n = _modemFtxSynth(k, text, audioHz, rate, nullptr, 0, err.cast(), _errLen);
      if (n < 0) throw HaloAudioException(err.cast<Utf8>().toDartString());
      out = malloc<Float>(n);
      if (_modemFtxSynth(k, text, audioHz, rate, out, n, err.cast(), _errLen) != n) throw HaloAudioException(err.cast<Utf8>().toDartString());
      return Float32List.fromList(out.asTypedList(n));
    } finally {
      malloc.free(k);
      malloc.free(text);
      malloc.free(err);
      if (out != nullptr) malloc.free(out);
    }
  }

  final String kind;
  Pointer<Void> _handle;
  final AudioEngine? _engine;
  final int? _token;

  /// Not sync: a listener that closes the modem on [ModemStoppedEvent] would
  /// close the controller while it is still delivering.
  final _events = StreamController<ModemEvent>.broadcast();
  Pointer<Float> _feedBuffer = nullptr;
  int _feedSamples = 0;

  /// What the modem finds and hears, a few times a second.
  Stream<ModemEvent> get events => _events.stream;

  bool get isClosed => _handle == nullptr;

  Pointer<Void> get _live {
    if (_handle == nullptr) throw StateError('halo_audio: the modem is closed');
    return _handle;
  }

  /// Sets the kind's parameter [key]. Throws [ArgumentError] for a key the
  /// kind does not have, and [StateError] while the modem has more waiting
  /// than it takes between blocks.
  void set(String key, double value) {
    final k = key.toNativeUtf8();
    try {
      switch (_modemSet(_live, k, value)) {
        case 0:
          break;
        case -1:
          throw ArgumentError.value(key, 'key', 'not a parameter of the $kind modem');
        default:
          throw StateError(_busy);
      }
    } finally {
      malloc.free(k);
    }
  }

  /// Words the kind reads more readily than others — the calls and exchange
  /// an operation expects — in place of those given before, from the next
  /// block on. False for a kind that takes no words.
  bool hint(Iterable<String> words) {
    final w = words.map((word) => word.trim().toUpperCase()).where((word) => word.isNotEmpty && !word.contains(' ')).join(' ').toNativeUtf8();
    try {
      return _modemHint(_live, w) == 0;
    } finally {
      malloc.free(w);
    }
  }

  /// Decodes a stream at [audioHz], [widthHz] wide (the kind's own width
  /// for 0). The stream's id.
  int track(double audioHz, {double widthHz = 0}) {
    final id = _modemTrack(_live, audioHz, widthHz);
    if (id < 0) throw StateError(_busy);
    return id;
  }

  /// Stops decoding [stream]; its last event says it is lost. Throws
  /// [StateError] while the modem has more waiting than it takes between
  /// blocks.
  void untrack(int stream) {
    if (_modemUntrack(_live, stream) != 0) throw StateError(_busy);
  }

  static const _busy = 'halo_audio: the modem has more controls waiting than it takes between blocks';

  /// Runs interleaved 48 kHz [samples] of [channels] channels through an
  /// offline modem, and answers what it found.
  List<ModemEvent> feed(Float32List samples, {int channels = 1}) {
    if (_engine != null) throw StateError('halo_audio: a modem on an engine reads its own source');
    final frames = samples.length ~/ channels;
    if (_modemFeed(_live, _staged(samples, frames * channels), frames, channels) != 0) {
      throw StateError('halo_audio: the $kind modem does not read audio');
    }
    return _take();
  }

  /// Interleaved I and Q [samples] at [rate] a second around [centerHz] (the
  /// radio's frequency, in Hz), for an IQ modem's thread to read. A new rate
  /// or centre drops what it has not read yet.
  void writeIq(Float32List samples, {required int rate, required double centerHz}) {
    if (_engine == null) throw StateError('halo_audio: an offline modem is fed with feedIq');
    final frames = samples.length ~/ 2;
    switch (_modemWriteIq(_live, _staged(samples, frames * 2), frames, rate, centerHz)) {
      case 0:
        return;
      case -2:
        throw StateError('halo_audio: no memory to hold IQ at $rate a second');
      default:
        throw StateError('halo_audio: the $kind modem does not read IQ');
    }
  }

  /// [writeIq] for a modem from [Modem.offlineIq]: runs the samples through
  /// it now, and answers what it found.
  List<ModemEvent> feedIq(Float32List samples, {required int rate, required double centerHz}) {
    if (_engine != null) throw StateError('halo_audio: a modem on an engine reads what writeIq gives it');
    final frames = samples.length ~/ 2;
    if (_modemFeedIq(_live, _staged(samples, frames * 2), frames, rate, centerHz) != 0) {
      throw StateError('halo_audio: the $kind modem does not read IQ');
    }
    return _take();
  }

  /// [samples]' first [count] in native memory, reused from call to call.
  Pointer<Float> _staged(Float32List samples, int count) {
    if (count > _feedSamples) {
      if (_feedBuffer != nullptr) malloc.free(_feedBuffer);
      _feedBuffer = malloc<Float>(count);
      _feedSamples = count;
    }
    _feedBuffer.asTypedList(count).setRange(0, count, samples);
    return _feedBuffer;
  }

  List<ModemEvent> _take() {
    final buffer = malloc<Uint8>(_modemTakeBytes);
    final events = <ModemEvent>[];
    try {
      while (true) {
        final n = _modemTake(_live, buffer.cast(), _modemTakeBytes);
        if (n <= 0) break;
        events.addAll(parseModemEvents(buffer.cast<Utf8>().toDartString(length: n)));
        if (n < _modemTakeBytes ~/ 2) break;
      }
    } finally {
      malloc.free(buffer);
    }
    return events;
  }

  void _drain() {
    if (_handle == nullptr) return;
    for (final event in _take()) {
      _events.add(event);
    }
  }

  /// Stops the modem and its thread. Safe to call more than once.
  void close() {
    if (_handle == nullptr) return;
    // Events written before the stop still reach a listener; one that
    // cannot be read must not keep the thread running.
    try {
      if (_engine != null) _drain();
    } finally {
      _release();
      _engine?._modems.remove(this);
    }
  }

  void _release() {
    if (_handle == nullptr) return;
    _modemClose(_handle);
    _handle = nullptr;
    if (_token != null) _engineModems.remove(_token);
    if (_feedBuffer != nullptr) malloc.free(_feedBuffer);
    _feedBuffer = nullptr;
    _feedSamples = 0;
    _events.close();
  }
}
