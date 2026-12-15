// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A browser can neither browse nor advertise mDNS: protocol_host_calls.dart
// refuses both on the web before reaching here.

import 'hdxip_mdns.dart';

Future<List<HdxipPeer>> discoverHdxipPeers({Duration wait = const Duration(seconds: 2)}) async => const [];

Future<int> advertiseHdxip({required String instance, required int port, required Map<String, String> txt}) =>
    throw UnsupportedError('mDNS is not available on the web');

Future<void> stopAdvertisingHdxip(int id) async {}

Map<String, String> hdxipTxt({required String programId, required String programVersion, String? call}) => const {};
