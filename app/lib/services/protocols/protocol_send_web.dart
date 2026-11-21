// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A browser has no UDP: protocol_host_calls.dart refuses every protocol call
// on the web before reaching here.

import 'dart:typed_data';

Future<void> sendDatagram(Uint8List data, String address, int port) => throw UnsupportedError('UDP is not available on the web');

bool isSendingPort(int port) => false;
