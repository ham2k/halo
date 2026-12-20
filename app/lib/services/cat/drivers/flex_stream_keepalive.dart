// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The radio sends its streams (meters, panadapter, waterfall, DAX) to the
// address it sees on the TCP connection, at the port `client udpport` names.
// Behind SNAT (a VPN subnet router) that address is the router's, and the
// router drops them unless a datagram has already left the stream socket for
// the radio's stream port: the mapping that datagram makes is the one the
// streams come back through. Captured on a FLEX-6600 (4.3.16) reached over a
// Tailscale subnet router: nothing arrived in 10 s after `client udpport`
// and `sub meter all`, and the meters began the moment one zero byte left
// the socket for the radio's 4993.

import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:halo_core/halo_core.dart' show realNowMillis;

import '../transports/flex_udp_socket.dart';

/// The largest datagram the radio is asked to send a stream in. A VPN's
/// tunnel carries less than a LAN does (Tailscale's 1280 bytes), and the
/// radio's panadapter and audio packets are larger than that by default: on
/// such a path they are lost while the meters' small ones arrive, so the
/// scope stays empty with nothing to say why. 1200 leaves room for the IP
/// and UDP headers inside 1280; on a LAN it only splits a sweep into a few
/// more packets.
const flexStreamMtu = 1200;

/// One stream socket's keepalive, for as long as the socket is open: a
/// single zero byte to the radio's [flexStreamSourcePort] at once, and again
/// every [flexStreamKeepaliveInterval]. It is not a command, and the radio
/// drops it: on a plain LAN it changes nothing, and the streams are the ones
/// `client udpport` asked for either way. (FlexLib's `client udp_register`
/// is the SmartLink registration, which moves the streams to wherever it
/// came from; nothing says what it does to a LAN client.)
///
/// The first one goes out before `client udpport` does. Sent after, the
/// radio's first packets reach the router ahead of it, and a router that
/// tracks them may hold the socket's port for them and translate the
/// keepalive to another — a mapping the streams never match.
///
/// It only helps where the router keeps the socket's port as it translates
/// it — Linux masquerading does, unless another flow already holds that
/// port — because the radio still sends to the port `client udpport` named.
class FlexStreamKeepalive {
  final FlexUdpSocket socket;

  /// The socket's port, read while it is open: an engine socket throws on
  /// asking once the engine has closed.
  final int _port;

  /// The real clock: it times the wire.
  final int _startedAt = realNowMillis();

  Timer? _timer;
  bool _heard = false;
  bool _failing = false;
  int _sent = 0;

  FlexStreamKeepalive.start(this.socket) : _port = socket.port {
    _punch();
    if (_stopped) return;
    _timer = Timer.periodic(flexStreamKeepaliveInterval, (_) => _punch());
  }

  bool _stopped = false;

  /// Every datagram from the radio on the socket: the first says the
  /// streams get through, and how long after the socket opened they did.
  void heard(Uint8List data) {
    if (_heard) return;
    _heard = true;
    final type = data.isEmpty ? '?' : '${data[0] >> 4}';
    debugPrint(
      '[cat] flex: first stream packet on UDP $_port: VITA type $type, ${data.length} bytes, '
      '${realNowMillis() - _startedAt} ms after the socket opened, $_sent keepalives sent',
    );
  }

  void stop() {
    _stopped = true;
    _timer?.cancel();
    _timer = null;
  }

  void _punch() {
    final to = '${socket.radioAddress}:$flexStreamSourcePort';
    try {
      socket.send(const [0], flexStreamSourcePort);
    } on StateError catch (error) {
      // The audio engine has closed under the socket: nothing leaves it again.
      debugPrint('[cat] flex: stream keepalive to $to stopped, the socket is closed: $error');
      stop();
      return;
    } on Object catch (error) {
      // A route still coming up, a full send buffer, an address this socket
      // cannot reach: the next one tries again, and the run is said once.
      if (!_failing) debugPrint('[cat] flex: stream keepalive to $to failed, trying again every ${flexStreamKeepaliveInterval.inSeconds} s: $error');
      _failing = true;
      return;
    }
    _failing = false;
    _sent++;
    // Until the first packet arrives, and only now and then: a run of these
    // with no "first stream packet" after them is the streams not getting
    // back, and a session can run for hours that way.
    if (_heard || (_sent > 3 && _sent % 12 != 0)) return;
    final waited = _sent == 1 ? '' : ', no stream packet after ${(realNowMillis() - _startedAt) ~/ 1000} s';
    debugPrint('[cat] flex: stream keepalive #$_sent from UDP $_port to $to$waited');
  }
}
