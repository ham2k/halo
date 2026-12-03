// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:typed_data';

/// Web keeps no Windows secrets file. See windows_secrets.dart.
Future<String?> windowsRoamingAppDataPath() async => null;

/// See windows_secrets.dart.
Map<String, String> decryptWindowsSecrets(Uint8List encrypted) => throw UnsupportedError('Windows only');

/// See windows_secrets.dart.
Uint8List encryptWindowsSecrets(Map<String, String> secrets) => throw UnsupportedError('Windows only');
