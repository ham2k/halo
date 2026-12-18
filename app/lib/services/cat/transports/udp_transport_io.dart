// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// UDP for every platform that has sockets. The reply port is a LISTENING
// socket, so on macOS it needs `com.apple.security.network.server`, which
// both entitlement files carry for udp_broadcast_io.dart.
//
// "Connected" here means the reply port is bound and the host resolved:
// UDP has no handshake, so whether anything answers is for the session's
// first reply — and the silence watch — to say. Nothing about the far end
// ends the connection either; see [_UdpConnection._rebind].

import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:halo_i18n/halo_i18n.dart';

import '../os_error_detail_io.dart';
import '../transport.dart';
import 'mdns_io.dart';
import 'udp_transport_config.dart';

/// EADDRINUSE on macOS and iOS, on Linux and Android, and on Windows.
const _addressInUse = {48, 98, 10048};

/// How long a reply port that is in use is waited for: a socket closed a
/// moment ago — this node's own, on a reconnect — is released by the IO
/// service only after `close` returns.
const _bindAttempts = 5;
const _bindRetryDelay = Duration(milliseconds: 100);

/// EHOSTDOWN and EHOSTUNREACH on macOS and iOS, on Linux and Android, and on
/// Windows. A host that stops answering ARP gives either, alternating as
/// the OS's neighbour entry ages, so they are one cause to the log.
const _hostUnreachable = {64, 65, 112, 113, 10064, 10065};

/// What makes two socket errors the same outage to the log: the OS's error,
/// with a host that does not answer counted as one, whichever code says so.
@visibleForTesting
String udpErrorCause(Object error) {
  final code = switch (error) {
    SocketException(osError: final os?) => os.errorCode,
    OSError(:final errorCode) => errorCode,
    _ => null,
  };
  if (_hostUnreachable.contains(code)) return 'host unreachable';
  return osErrorDetail(error) ?? '${error.runtimeType}';
}

String _socketErrors(int count) => count == 1 ? '1 socket error' : '$count socket errors';

class UdpTransport extends EquipmentTransport with UdpTransportConfig {
  const UdpTransport({required this.portConfigKey, this.replyPortOffset});

  @override
  final String portConfigKey;

  @override
  final int? replyPortOffset;

  static const transportKey = 'udp';

  /// How long with no socket error ends an outage for the log, so the next
  /// error starts a new one: a host whose sends are accepted but never
  /// answered — the PC awake, PstRotator not running — gives no reply to
  /// end it by.
  @visibleForTesting
  static Duration outageQuietGap = const Duration(minutes: 1);

  @override
  String get key => transportKey;

  /// Stands in for [replyAddresses] in a test, which has no host name with
  /// two addresses to dial.
  @visibleForTesting
  static Future<Set<String>> Function(String host, InternetAddress dialled)? debugReplyAddresses;

  @override
  Future<EquipmentConnection> connect(Map<String, dynamic> target, {required CatCancelToken cancel}) async {
    if (cancel.isCancelled) throw const CatCancelledException();
    final host = target['host'] as String? ?? '';
    final port = (target['port'] as num?)?.toInt() ?? 0;
    final replyPort = (target['replyPort'] as num?)?.toInt() ?? 0;

    final address = await lookupHost(host);
    final peers = await (debugReplyAddresses ?? replyAddresses)(host, address);
    if (cancel.isCancelled) throw const CatCancelledException();
    final socket = await _bindReplyPort(replyPort);
    if (cancel.isCancelled) {
      socket.close();
      throw const CatCancelledException();
    }
    return _UdpConnection(socket, replyPort, address, port, peers);
  }
}

/// The addresses a reply to [host] may come from: the one dialled, and every
/// other IPv4 address the name has. A PC with two interfaces on one network
/// answers from whichever its routing prefers, which is one of its own
/// addresses but not necessarily the one dialled. Any other sender is
/// someone else on the network, whose `AZ:` would be read as the rotator's.
///
/// A name the OS resolver cannot answer for — an mDNS-only one that
/// `lookupHost` found without it, or one it is slow on — leaves the dialled
/// address alone, which is what a host given as an address is anyway.
@visibleForTesting
Future<Set<String>> replyAddresses(String host, InternetAddress dialled) async {
  final addresses = {dialled.address};
  try {
    final found = await InternetAddress.lookup(host, type: InternetAddressType.IPv4).timeout(const Duration(seconds: 2));
    addresses.addAll(found.map((a) => a.address));
  } on SocketException {
    // No answer from the OS resolver: the dialled address alone.
  } on TimeoutException {
    // Nor in time.
  }
  return addresses;
}

/// Not shared: two listeners on one reply port each get only some of the
/// answers, and a heading that skips every other poll reads as a stall.
/// Held, the bind fails and says so ([UdpReplyPortTaken]) rather than
/// half-working; any other bind failure is the OS's own.
Future<RawDatagramSocket> _bindReplyPort(int port) async {
  for (var attempt = 1; ; attempt++) {
    try {
      return await RawDatagramSocket.bind(InternetAddress.anyIPv4, port, reuseAddress: false);
    } on SocketException catch (e) {
      if (!_addressInUse.contains(e.osError?.errorCode)) rethrow;
      if (attempt >= _bindAttempts) throw UdpReplyPortTaken(port, e.osError);
      await Future<void>.delayed(_bindRetryDelay);
    }
  }
}

/// The reply port is in use — by another program, or by another node here
/// on the same port. Not a SocketException, which the equipment row words
/// as a network that cannot reach the host: the host was never asked, and
/// what to do is free a port on this device.
class UdpReplyPortTaken implements CatUnreachable, CarriesOsError {
  final int port;
  @override
  final OSError? osError;

  const UdpReplyPortTaken(this.port, [this.osError]);

  @override
  String toString() => t.settings.station.connectFailedReplyPort(port: port);
}

class _UdpConnection implements EquipmentConnection, ExplainsClose {
  RawDatagramSocket _socket;
  final int _replyPort;
  final InternetAddress _address;
  final int _port;

  /// See [replyAddresses].
  final Set<String> _peers;

  /// The senders whose replies were dropped, each said once: either someone
  /// else on the network or a PC answering from an address its name does not
  /// resolve to, and the second shows only as a rotator that never answers.
  /// A few, so a chatty stranger arriving first does not hide the PC's own.
  final _droppedFrom = <String>{};
  final _dataController = StreamController<Uint8List>();
  final _closedCompleter = Completer<void>();
  bool _open = true;
  bool _rebinding = false;

  /// The outage the log is following: the socket errors since it began,
  /// its cause ([udpErrorCause]) and how long since the last error. A host
  /// that is down refuses every poll for as long as it is down, and a line
  /// a poll buries every other line in the log: an outage gets one line as
  /// it starts, and one as a reply, a new cause, a quiet gap or the close
  /// ends it.
  int _errors = 0;
  String? _cause;
  final _sinceError = Stopwatch();

  @override
  String? closeReason;

  _UdpConnection(this._socket, this._replyPort, this._address, this._port, this._peers) {
    _listen(_socket);
  }

  void _listen(RawDatagramSocket socket) {
    socket.listen(
      (event) {
        if (event != RawSocketEvent.read || !identical(socket, _socket)) return;
        final datagram = socket.receive();
        if (datagram == null || _dataController.isClosed) return;
        final from = datagram.address.address;
        if (!_peers.contains(from)) {
          if (_droppedFrom.length < 4 && _droppedFrom.add(from)) {
            debugPrint('[cat] udp reply from $from dropped: not one of the host\'s addresses (${_peers.join(', ')})');
          }
          return;
        }
        if (_errors > 0) {
          debugPrint('[cat] udp replies again from $from, after ${_socketErrors(_errors)} ($_cause)');
          _errors = 0;
        }
        _dataController.add(datagram.data);
      },
      onError: (Object error) {
        if (identical(socket, _socket)) unawaited(_rebind(error));
      },
      onDone: () {
        if (identical(socket, _socket) && !_rebinding) _markClosed('the reply socket closed');
      },
    );
  }

  /// A failed send arrives at the listener, and the SDK closes the socket
  /// after it. Left closed, one unanswered ARP — the PstRotator PC asleep —
  /// or a Local Network grant not given would end the node for good, since
  /// nothing reconnects a rotator. Bound again instead, the silence watch
  /// says "not responding" and the next answer brings it back; only a
  /// reply port that cannot be bound again ends it.
  Future<void> _rebind(Object error) async {
    if (!_open || _rebinding) return;
    _rebinding = true;
    final why = osErrorDetail(error) ?? '${error.runtimeType}';
    _noteError(error, why);
    _socket.close();
    try {
      final socket = await _bindReplyPort(_replyPort);
      if (!_open) {
        socket.close();
        return;
      }
      _socket = socket;
      _listen(socket);
    } catch (e) {
      _markClosed('socket error: $why; binding the reply port again failed: ${osErrorDetail(e) ?? e.runtimeType}');
    } finally {
      _rebinding = false;
    }
  }

  void _noteError(Object error, String why) {
    final cause = udpErrorCause(error);
    if (_errors > 0 && cause == _cause && _sinceError.elapsed < UdpTransport.outageQuietGap) {
      _errors++;
    } else {
      final before = _errors > 0 ? '; before it, ${_socketErrors(_errors)} ($_cause) and no reply' : '';
      debugPrint('[cat] udp socket error ($why), binding the reply port again, here and on each like it until a reply$before');
      _errors = 1;
      _cause = cause;
    }
    _sinceError
      ..reset()
      ..start();
  }

  void _markClosed([String? reason]) {
    if (!_open) return;
    if (_errors > 0) debugPrint('[cat] udp closed after ${_socketErrors(_errors)} ($_cause) and no reply');
    _open = false;
    closeReason = reason;
    if (!_closedCompleter.isCompleted) _closedCompleter.complete();
    unawaited(_dataController.close());
  }

  @override
  Stream<Uint8List> get data => _dataController.stream;

  @override
  Future<void> get closed => _closedCompleter.future;

  /// Uncaught, unlike TCP's: a closed datagram socket returns 0 rather than
  /// throwing, and a send the OS refuses reaches the listener's `onError`.
  /// What could still throw here is a bug.
  @override
  void send(List<int> bytes) {
    if (!_open) return;
    _socket.send(bytes, _address, _port);
  }

  @override
  Future<void> close() async {
    _markClosed();
    _socket.close();
  }
}
