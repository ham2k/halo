// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// HDXIP over HTTP POST (§6): one request carrying the header's fields and
// a RECORDS array, answered with the count taken and the records refused.

import 'dart:convert';

import 'package:halo_core/halo_core.dart';
import 'package:http/http.dart' as http;

import 'hdxip_transport.dart';

const _httpWait = Duration(seconds: 30);

Future<HdxipSendResult> sendHdxipHttp(
  Uri url,
  HdxipHeader header,
  List<Map<String, Object?>> records, {
  Map<String, String> headers = const {},
  http.Client? client,
}) async {
  final own = client == null;
  final transport = client ?? http.Client();
  try {
    final response = await transport
        .post(url, headers: {...headers, 'Content-Type': 'application/json'}, body: jsonEncode({...header.toJson(), 'RECORDS': records}))
        .timeout(_httpWait);
    if (response.statusCode >= 300) {
      throw HdxipRefused(switch (response.statusCode) {
        400 => 'the service could not read the batch (HTTP 400)',
        401 || 403 => 'the service refused the credentials (HTTP ${response.statusCode})',
        413 => 'the batch is too large for the service (HTTP 413)',
        _ => 'the service failed (HTTP ${response.statusCode})',
      });
    }
    final Object? answer;
    try {
      answer = jsonDecode(response.body);
    } on FormatException {
      // A 2xx with no count in it: the service took the batch and said
      // nothing more.
      return HdxipSendResult(expected: records.length, received: records.length, confirmed: false);
    }
    if (answer is! Map) return HdxipSendResult(expected: records.length, received: records.length, confirmed: false);
    final reasons = <int, String>{
      for (final entry in (answer['REJECTED'] is List ? answer['REJECTED'] as List<Object?> : const <Object?>[]).whereType<Map<Object?, Object?>>())
        if (entry['INDEX'] case final num index when index >= 0 && index < records.length) index.toInt(): '${entry['REASON'] ?? ''}',
    };
    final received = answer['RCVD'];
    return HdxipSendResult(
      expected: records.length,
      received: received is num ? received.toInt() : records.length - reasons.length,
      missing: reasons.keys.toList()..sort(),
      reasons: reasons,
    );
  } finally {
    if (own) transport.close();
  }
}
