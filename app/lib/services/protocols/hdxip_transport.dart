// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// HDXIP's transports: UDP and TCP where the platform has sockets
// (hdxip_transport_io.dart), HTTP POST everywhere (hdxip_http.dart).

import 'package:halo_core/halo_core.dart';

export 'hdxip_transport_web.dart' if (dart.library.io) 'hdxip_transport_io.dart';

/// One batch a peer sent: its header and its records, in the order sent. A
/// batch too large to hold whole comes as several, each with its header.
///
/// A record is its ADIF fields alone, as text.
class HdxipBatch {
  final HdxipHeader header;
  final List<Map<String, Object?>> records;
  final String sender;
  final int senderPort;

  /// `udp` or `tcp`.
  final String transport;

  const HdxipBatch({required this.header, required this.records, required this.sender, required this.senderPort, required this.transport});
}

/// A peer's answer to a query, written as ADIF as it arrives rather than
/// held record by record: a whole log is far larger than any batch.
class HdxipQueryAnswer {
  final HdxipHeader header;

  /// The records the answer held, and [adif]'s header and records.
  final int count;
  final String adif;

  /// The latest QSO_DATE among them, `YYYYMMDD`.
  final String? lastQsoDate;

  const HdxipQueryAnswer({required this.header, required this.count, required this.adif, this.lastQsoDate});
}

/// A port taking batches over UDP and TCP alike.
abstract class HdxipReceiver {
  int get port;

  /// Each batch as it completes. An error is a socket's failure, after
  /// which the stream ends.
  Stream<HdxipBatch> get batches;

  Future<void> close();
}

/// What a peer said it took of a batch.
class HdxipSendResult {
  final int expected;
  final int received;

  /// Whether the peer said so. A TCP receiver need not answer; then
  /// [received] is what was written.
  final bool confirmed;

  /// The 0-based index of each record the peer refused or never
  /// acknowledged, with its reason when it gave one.
  final List<int> missing;
  final Map<int, String> reasons;

  const HdxipSendResult({required this.expected, required this.received, this.confirmed = true, this.missing = const [], this.reasons = const {}});
}

/// A peer refused, or never answered.
class HdxipRefused implements Exception {
  final String message;
  const HdxipRefused(this.message);

  @override
  String toString() => message;
}
