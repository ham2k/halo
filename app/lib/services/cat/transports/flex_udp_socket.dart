// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The UDP socket a FlexRadio session's `client udpport` names: the radio
// sends it the meters, the panadapter and the DAX audio, and the session
// sends its DAX transmit audio from it.

import 'dart:typed_data';

import 'package:halo_audio/halo_audio.dart' show AudioSocket;

/// The radio's UDP port its LAN streams leave from: the SmartLink API
/// reference names it as the LAN VITA endpoint, and every stream packet
/// comes from it on a FLEX-6600 (4.3.16, captured) as on a FLEX-8600 and a
/// FLEX-8400 (4.3.16, AetherSDR's measurement). The radio listens there: a
/// datagram to it draws no ICMP port-unreachable, where one to a port it
/// does not hold (4999) does. Not 4991, where the radio takes DAX transmit
/// audio.
const flexStreamSourcePort = 4993;

/// How often the stream socket sends the radio a datagram, so a NAT between
/// the app and the radio (a VPN subnet router with SNAT) keeps the mapping
/// the streams come back through. A UDP mapping that sees no outbound
/// traffic expires in 30 s on the most common defaults.
const flexStreamKeepaliveInterval = Duration(seconds: 5);

abstract interface class FlexUdpSocket {
  int get port;

  /// Sends [data] to the radio's UDP [toPort].
  void send(List<int> data, int toPort);

  void close();

  /// The audio engine's socket underneath, for a stream the engine claims
  /// (a slice's `dax_rx`); null for a socket the engine does not own.
  AudioSocket? get audioSocket;

  /// The radio's numeric address, which the engine sends a stream to.
  String get radioAddress;
}

/// The audio engine binds IPv4 only, and the radio's address is not one:
/// the meters and the spectrum still work, on a socket of their own, and
/// the audio cannot.
class FlexAudioNeedsIpv4 implements Exception {
  final String address;
  const FlexAudioNeedsIpv4(this.address);

  @override
  String toString() => 'FlexAudioNeedsIpv4: the audio engine binds IPv4 only, and the radio is at $address';
}

/// Opens a [FlexUdpSocket] to [host]: [onData] gets every datagram the radio
/// sends it that nothing else claims.
typedef FlexUdpSocketOpener =
    Future<FlexUdpSocket?> Function(String host, void Function(Uint8List data) onData, void Function(Object error, StackTrace stack) onError);
