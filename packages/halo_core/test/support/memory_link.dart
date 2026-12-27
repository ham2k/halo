// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Two peer links wired mouth-to-ear, for a session test that drives one
// side by hand.

import 'dart:async';

import 'package:halo_core/halo_core.dart';

/// Delivery is asynchronous, as a real socket's is, which is what makes a
/// session's serialization meaningful under test.
class MemoryLinkPair {
  MemoryLinkPair._(this.a, this.b);

  factory MemoryLinkPair() {
    final a = MemoryLink._();
    final b = MemoryLink._();
    a._peer = b;
    b._peer = a;
    return MemoryLinkPair._(a, b);
  }

  final MemoryLink a;
  final MemoryLink b;
}

class MemoryLink implements PeerLink {
  MemoryLink._();

  late MemoryLink _peer;
  final _controller = StreamController<List<int>>();
  final _closed = Completer<void>();
  bool _isClosed = false;

  /// Everything this side puts on the wire, decoded.
  final sent = <PeerMessage>[];

  bool expectsLarge = false;

  @override
  void expectLarge() => expectsLarge = true;

  @override
  String? get remoteAddress => null;

  @override
  Stream<List<int>> get inbound => _controller.stream;

  @override
  void send(List<int> message) {
    if (_isClosed) return;
    final decoded = PeerMessage.decode(message);
    if (decoded != null) sent.add(decoded);
    scheduleMicrotask(() {
      if (_peer._isClosed || _peer._controller.isClosed) return;
      _peer._controller.add(message);
    });
  }

  @override
  Future<void> get closed => _closed.future;

  @override
  Future<void> close() async {
    if (_isClosed) return;
    _isClosed = true;
    if (!_closed.isCompleted) _closed.complete();
    await _controller.close();
    if (!_peer._isClosed) unawaited(_peer.close());
  }
}

/// Lets every queued microtask and database future drain.
Future<void> settle() async {
  for (var i = 0; i < 40; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}
