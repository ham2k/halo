// Copyright ©️ 2026 Robert Jackson <me@rwjblue.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import '../drivers/k4_remote_codec.dart';
import '../os_error_detail.dart';
import '../transport.dart';

class K4AudioNotSent implements Exception {
  final String why;

  const K4AudioNotSent(this.why);

  @override
  String toString() => 'K4AudioNotSent: $why';
}

/// Multiplexes CAT, spectrum and audio over an authenticated TLS stream.
/// Every transmitted audio packet keys the K4: [sendAudio] is for an
/// active microphone over or recorded voice message.
class K4RemoteConnection implements EquipmentConnection, ExplainsClose, OutputBacklog {
  final EquipmentConnection _secure;
  final _decoder = K4RemoteDecoder();
  late final _data = StreamController<Uint8List>(
    sync: true,
    onListen: _updateBackpressure,
    onPause: _updateBackpressure,
    onResume: _updateBackpressure,
    // CatService cancels its reader before session teardown sends RX. Only
    // explicit connection.close may close the underlying TLS connection.
    onCancel: _updateBackpressure,
  );
  final _pan = StreamController<K4RemotePanPacket>.broadcast(sync: true);
  late final _audio = StreamController<K4RemoteAudioPacket>.broadcast(
    sync: true,
    onListen: () => _decoder.decodeAudio = !_closed.isCompleted,
    onCancel: () => _decoder.decodeAudio = false,
  );
  final _closed = Completer<void>();
  final _closeDone = Completer<void>();
  StreamSubscription<Uint8List>? _subscription;
  Timer? _heartbeat;
  Timer? _watchdog;
  bool _paused = false;

  @override
  String? closeReason;

  K4RemoteConnection(this._secure) {
    _subscription = _secure.data.listen(
      _receive,
      onDone: () => _drop('the other end closed the connection'),
      onError: (Object e, StackTrace _) => _drop('read error: ${osErrorDetail(e) ?? e.runtimeType}'),
    );
    _updateBackpressure();
    unawaited(_secure.closed.then((_) => _drop('the TLS link closed'), onError: (Object e, StackTrace _) => _drop('the TLS link failed (${e.runtimeType})')));
    _heartbeat = Timer.periodic(const Duration(seconds: 1), (_) => send(ascii.encode('PING;')));
    _armWatchdog();
  }

  Stream<K4RemotePanPacket> get pan => _pan.stream;

  /// Unwatched blocks are discarded while CAT and PAN continue.
  Stream<K4RemoteAudioPacket> get audio => _audio.stream;

  @override
  Stream<Uint8List> get data => _data.stream;

  @override
  Future<void> get closed => _closed.future;

  // A paused CAT consumer pauses the shared source, propagating all the way
  // to TCP instead of buffering an unbounded stream in this adapter.
  void _updateBackpressure() {
    if (_closed.isCompleted || _subscription == null) return;
    final pause = !_data.hasListener || _data.isPaused;
    if (pause == _paused) return;
    _paused = pause;
    pause ? _subscription!.pause() : _subscription!.resume();
  }

  void _armWatchdog() {
    _watchdog?.cancel();
    _watchdog = Timer(const Duration(seconds: 10), () => _drop('nothing from the radio for 10 s'));
  }

  void _receive(Uint8List bytes) {
    if (_closed.isCompleted) return;
    for (final packet in _decoder.add(bytes)) {
      if (_closed.isCompleted) return;
      _armWatchdog();
      switch (packet) {
        case K4RemoteCatPacket():
          _data.add(packet.data);
        case K4RemotePanPacket():
          _pan.add(packet);
        case K4RemoteAudioPacket():
          _audio.add(packet);
      }
    }
  }

  @override
  void send(List<int> bytes) {
    if (_closed.isCompleted) return;
    try {
      _secure.send(encodeK4RemoteCat(bytes));
    } catch (e) {
      unawaited(_drop('a write failed (${e.runtimeType})'));
    }
  }

  @override
  int get outputBacklog => switch (_secure) {
    final OutputBacklog secure => secure.outputBacklog,
    _ => 0,
  };

  /// An audio envelope from [encodeK4RemoteAudio]. Throws [K4AudioNotSent]
  /// when the link will not take it, so the message stops rather than
  /// playing on into a closed connection.
  void sendAudio(Uint8List envelope) {
    if (_closed.isCompleted) throw const K4AudioNotSent('the connection is closed');
    try {
      _secure.send(envelope);
    } catch (e) {
      unawaited(_drop('a write failed (${e.runtimeType})'));
      throw K4AudioNotSent('$e');
    }
  }

  /// Never the error's own text, which can name the radio's address.
  Future<void> _drop(String reason) {
    if (!_closed.isCompleted) closeReason = reason;
    return close();
  }

  @override
  Future<void> close() async {
    if (_closed.isCompleted) return _closeDone.future;
    _closed.complete();
    _heartbeat?.cancel();
    _watchdog?.cancel();
    _decoder.reset();
    final subscription = _subscription;
    _subscription = null;
    if (subscription != null) unawaited(subscription.cancel());
    // A listener may disconnect from inside a synchronous CAT/PAN callback.
    // Finish that dispatch before delivering either stream's done event.
    scheduleMicrotask(() {
      unawaited(_data.close());
      unawaited(_pan.close());
      unawaited(_audio.close());
    });
    try {
      await _secure.close();
    } finally {
      _closeDone.complete();
    }
  }
}
