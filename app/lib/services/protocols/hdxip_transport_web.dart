// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A browser has neither UDP nor TCP: protocol_host_calls.dart refuses
// those transports on the web before reaching here. HTTP POST works there
// (hdxip_http.dart).

import 'package:halo_core/halo_core.dart';

import 'hdxip_transport.dart';

const maxHdxipRecords = 10000;

Future<HdxipReceiver> bindHdxipReceiver(int port, {Future<bool> Function(String address)? isAllowedPeer}) =>
    throw UnsupportedError('HDXIP over UDP and TCP is not available on the web');

Future<HdxipSendResult> sendHdxipUdp(String address, int port, HdxipHeader header, List<Map<String, Object?>> records) =>
    throw UnsupportedError('UDP is not available on the web');

Future<HdxipSendResult> sendHdxipTcp(String address, int port, HdxipHeader header, List<Map<String, Object?>> records) =>
    throw UnsupportedError('TCP is not available on the web');

Future<HdxipQueryAnswer> queryHdxipTcp(String address, int port, Map<String, Object?> query) => throw UnsupportedError('TCP is not available on the web');
