// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

export 'hdxip_mdns_web.dart' if (dart.library.io) 'hdxip_mdns_io.dart';

/// A program found advertising HDXIP on the local network.
class HdxipPeer {
  /// Its instance name, `NR0Q-EpicLog`: what the operator sees.
  final String name;
  final String address;
  final int port;

  /// `tcp`, `udp` or both.
  final List<String> transports;
  final String? program;
  final String? programVersion;
  final String? call;
  final String? adifVersion;

  const HdxipPeer({
    required this.name,
    required this.address,
    required this.port,
    required this.transports,
    this.program,
    this.programVersion,
    this.call,
    this.adifVersion,
  });

  Map<String, Object?> toJson() => {
    'name': name,
    'address': address,
    'port': port,
    'transports': transports,
    'program': ?program,
    'programVersion': ?programVersion,
    'call': ?call,
    'adifVersion': ?adifVersion,
  };
}

/// A browse or a withdrawal of an advertisement that failed. Each leaves
/// the operator something already said elsewhere (no programs found, or an
/// advertisement the platform drops with the app), so it is reported
/// without a notice (error_policy.dart).
class HdxipMdnsFailure implements Exception {
  final String what;
  final Object cause;
  const HdxipMdnsFailure(this.what, this.cause);

  @override
  String toString() => 'HDXIP $what failed: $cause';
}
