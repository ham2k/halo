// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// HDXIP for `host.protocols` (docs/extensions/host.md#protocols): what an
// extension's listen, transmit and discover become, and what it is handed
// back. Unlike the datagram protocols beside it (network_protocols.dart),
// HDXIP is an exchange, not a message: the app holds the whole of it —
// acknowledgements, retries, framing, discovery — and an extension sees
// one batch of records arriving, or the count a peer took of what it sent.
//
// Records cross to the extension as ADIF fields, each with the contact the
// app reads from them; they go out as ADIF text, which is what the app's
// ADIF exporter writes for a contact.

import 'dart:typed_data';

import 'package:halo_core/halo_core.dart';
import 'package:halo_extension_host/halo_extension_host.dart' show allowlistAllows, isLocalNetworkHost;
import 'package:halo_widgets/halo_widgets.dart' show ham2kMachineName;

import '../../config/version.dart';
import '../udp_datagram.dart';
import 'hdxip_http.dart';
import 'hdxip_mdns.dart';
import 'hdxip_transport.dart';
import 'network_protocols.dart';
import 'protocol_address.dart';

/// The spec's limit for one UDP batch (§5.1): a larger send goes out as
/// several.
const hdxipUdpBatchSize = 100;

class HdxipProtocol extends NetworkProtocol {
  const HdxipProtocol();

  @override
  String get program => 'HDXIP (EpicLog, GridTracker and other logging programs)';

  @override
  Set<String> get directions => const {'listen', 'transmit'};

  // Never asked: protocol_host_calls.dart hands HDXIP to [HdxipCalls].
  @override
  Map<String, Object?>? decode(Uint8List data) => null;

  @override
  Uint8List encode(Map<String, Object?> message) => throw const FormatException('hdxip is an exchange, sent by the app as a whole');
}

/// The header of everything this app sends.
HdxipHeader _header(int count) => HdxipHeader(programId: ham2kMachineName, programVersion: kPublicVersion, recordCount: count);

/// What an extension is handed for [batch]: each record's ADIF fields, and
/// the contact read from them where they make one.
Map<String, Object?> hdxipBatchMessage(HdxipBatch batch) => {
  'type': 'records',
  'transport': batch.transport,
  'program': {'id': batch.header.programId, 'version': batch.header.programVersion},
  'adifVersion': batch.header.adifVersion,
  'records': [for (final record in batch.records) _recordMessage(record)],
};

Map<String, Object?> _recordMessage(Map<String, Object?> record) {
  final fields = adifFieldsOfHdxipRecord(record);
  final read = parseAdifLog(adifTextOfHdxipRecords([record])).qsos.firstOrNull;
  return {'fields': fields, 'qso': ?read?.qso};
}

/// One place a transmit goes: a peer on the local network over UDP or TCP,
/// or a service's URL.
sealed class HdxipDestination {
  const HdxipDestination();

  /// Read from a transmit's parameters. [domains] is the extension's
  /// manifest `domains`: a URL off the local network must be https and on
  /// one of them.
  static HdxipDestination parse(Map<String, dynamic> params, {required List<String> domains}) {
    final url = params['url'];
    if (url != null) {
      final uri = url is String ? Uri.tryParse(url) : null;
      if (uri == null || !(uri.isScheme('http') || uri.isScheme('https')) || uri.host.isEmpty) {
        throw const HdxipDestinationRefused('url must be an http or https URL');
      }
      if (!isLocalNetworkHost(uri.host)) {
        if (!uri.isScheme('https')) throw const HdxipDestinationRefused('a URL off the local network must be https');
        if (!allowlistAllows(domains, uri.host)) throw HdxipDestinationRefused("'${uri.host}' is not in the extension's declared domains");
      }
      final authorization = params['authorization'];
      if (authorization != null && authorization is! String) throw const HdxipDestinationRefused('authorization must be text');
      return HdxipUrl(uri, authorization as String?);
    }
    final address = params['address'];
    if (address is! String || !isProtocolAddress(address) || isMulticastAddress(address) || isBroadcastAddress(address)) {
      throw const HdxipDestinationRefused('address must be this device or one on the local network');
    }
    final port = params['port'];
    if (port is! int || port < 1 || port > 65535) throw const HdxipDestinationRefused('port must be 1-65535');
    final transport = params['transport'] ?? 'tcp';
    if (transport != 'tcp' && transport != 'udp') throw const HdxipDestinationRefused('transport is "tcp" or "udp"');
    return HdxipPeerAddress(address, port, transport as String);
  }
}

class HdxipPeerAddress extends HdxipDestination {
  final String address;
  final int port;
  final String transport;
  const HdxipPeerAddress(this.address, this.port, this.transport);
}

class HdxipUrl extends HdxipDestination {
  final Uri url;
  final String? authorization;
  const HdxipUrl(this.url, this.authorization);
}

class HdxipDestinationRefused implements Exception {
  final String message;
  const HdxipDestinationRefused(this.message);
}

/// An exchange's sending side; tests stand in for the network.
class HdxipCalls {
  final Future<HdxipSendResult> Function(String address, int port, HdxipHeader header, List<Map<String, Object?>> records) sendUdp;
  final Future<HdxipSendResult> Function(String address, int port, HdxipHeader header, List<Map<String, Object?>> records) sendTcp;
  final Future<HdxipSendResult> Function(Uri url, HdxipHeader header, List<Map<String, Object?>> records, Map<String, String> headers) sendHttp;
  final Future<HdxipQueryAnswer> Function(String address, int port, Map<String, Object?> query) queryTcp;
  final Future<List<HdxipPeer>> Function() discover;

  HdxipCalls({
    Future<HdxipSendResult> Function(String, int, HdxipHeader, List<Map<String, Object?>>)? sendUdp,
    Future<HdxipSendResult> Function(String, int, HdxipHeader, List<Map<String, Object?>>)? sendTcp,
    Future<HdxipSendResult> Function(Uri, HdxipHeader, List<Map<String, Object?>>, Map<String, String>)? sendHttp,
    Future<HdxipQueryAnswer> Function(String, int, Map<String, Object?>)? queryTcp,
    Future<List<HdxipPeer>> Function()? discover,
  }) : sendUdp = sendUdp ?? sendHdxipUdp,
       sendTcp = sendTcp ?? sendHdxipTcp,
       sendHttp = sendHttp ?? ((url, header, records, headers) => sendHdxipHttp(url, header, records, headers: headers)),
       queryTcp = queryTcp ?? queryHdxipTcp,
       discover = discover ?? discoverHdxipPeers;

  /// Sends [message] to [to], and answers what the peer said: for records,
  /// `{ expected, received, confirmed, rejected }` by the index of each
  /// `adif` entry; for a query, `{ type: 'answer', program, adifVersion,
  /// count, adif, lastQsoDate? }`, the peer's records as one ADIF file.
  Future<Map<String, Object?>> transmit(Map<String, Object?> message, HdxipDestination to) async {
    switch (message['type']) {
      case 'records':
        return _sendRecords(message, to);
      case 'query':
        return _query(message, to);
      default:
        throw const FormatException('hdxip transmits records and query');
    }
  }

  Future<Map<String, Object?>> _sendRecords(Map<String, Object?> message, HdxipDestination to) async {
    for (final key in message.keys) {
      if (key != 'type' && key != 'adif') throw FormatException('hdxip: records have no $key, only adif');
    }
    final adif = message['adif'];
    if (adif is! List || adif.any((entry) => entry is! String)) throw const FormatException('hdxip: adif lists ADIF text, one entry per contact');
    // Each entry may hold several records (a contact its program splits);
    // a peer's answer about any of them is about its entry.
    final records = <Map<String, Object?>>[];
    final entryOf = <int>[];
    for (final (index, text) in adif.cast<String>().indexed) {
      for (final fields in adifFieldsOfAdifText(text)) {
        records.add(hdxipRecordOf(fields));
        entryOf.add(index);
      }
    }
    if (records.length > maxHdxipRecords) throw FormatException('hdxip: at most $maxHdxipRecords records at a time');
    if (records.isEmpty) return {'expected': 0, 'received': 0, 'confirmed': true, 'rejected': const <Object?>[]};

    final results = <(int, HdxipSendResult)>[];
    switch (to) {
      case HdxipPeerAddress(:final address, :final port, transport: 'udp'):
        for (var start = 0; start < records.length; start += hdxipUdpBatchSize) {
          final batch = records.sublist(start, (start + hdxipUdpBatchSize).clamp(0, records.length));
          try {
            results.add((start, await sendUdp(address, port, _header(batch.length), batch)));
          } on HdxipRefused {
            // Nothing went yet: the transmit fails as a whole. Otherwise the
            // batches before were taken, and a failure here must not send
            // them again: this one and the rest count as never acknowledged.
            if (start == 0) rethrow;
            results.add((
              start,
              HdxipSendResult(
                expected: records.length - start,
                received: 0,
                confirmed: false,
                missing: [for (var index = 0; index < records.length - start; index++) index],
              ),
            ));
            break;
          }
        }
      case HdxipPeerAddress(:final address, :final port):
        results.add((0, await sendTcp(address, port, _header(records.length), records)));
      case HdxipUrl(:final url, :final authorization):
        results.add((0, await sendHttp(url, _header(records.length), records, {'Authorization': ?authorization})));
    }

    // A reason only where the peer gave one: an entry without was never
    // acknowledged, and may yet have arrived.
    final rejected = <int, String?>{};
    for (final (start, result) in results) {
      for (final index in result.missing) {
        final entry = entryOf[start + index];
        rejected[entry] = rejected[entry] ?? result.reasons[index];
      }
    }
    return {
      'expected': records.length,
      'received': results.fold<int>(0, (sum, result) => sum + result.$2.received),
      'confirmed': results.every((result) => result.$2.confirmed),
      'rejected': [
        for (final MapEntry(:key, :value) in (rejected.entries.toList()..sort((a, b) => a.key.compareTo(b.key)))) {'index': key, 'reason': ?value},
      ],
    };
  }

  Future<Map<String, Object?>> _query(Map<String, Object?> message, HdxipDestination to) async {
    for (final key in message.keys) {
      if (key != 'type' && key != 'filters') throw FormatException('hdxip: a query has no $key, only filters');
    }
    final filters = message['filters'] ?? const <String, Object?>{};
    if (filters is! Map) throw const FormatException('hdxip: filters is an object');
    final typed = filters.cast<String, Object?>();
    if (hdxipFiltersProblem(typed) case final problem?) throw FormatException('hdxip: $problem');
    // The spec defines a query's answer over TCP alone.
    if (to is! HdxipPeerAddress || to.transport != 'tcp') throw const FormatException('hdxip: a query goes to a peer over tcp');
    final answer = await queryTcp(to.address, to.port, hdxipQuery({for (final MapEntry(:key, :value) in typed.entries) key.toUpperCase(): value}));
    return {
      'type': 'answer',
      'program': {'id': answer.header.programId, 'version': answer.header.programVersion},
      'adifVersion': answer.header.adifVersion,
      'count': answer.count,
      'adif': answer.adif,
      'lastQsoDate': ?answer.lastQsoDate,
    };
  }
}
