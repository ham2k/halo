// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:convert';
import 'dart:ffi';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';
import 'package:path_provider_windows/path_provider_windows.dart';
import 'package:win32/win32.dart';

/// The roaming AppData folder, found the way path_provider finds it for
/// flutter_secure_storage_windows, so both name the same directory. Unlike
/// path_provider's support directory, asking for it creates nothing.
Future<String?> windowsRoamingAppDataPath() => PathProviderWindows().getPath(_roamingAppDataFolderId);

/// `FOLDERID_RoamingAppData`, as path_provider_windows' `WindowsKnownFolder`
/// spells it — a class the analyzer only sees the empty stub of.
const _roamingAppDataFolderId = '{3EB685DB-65F9-4CF6-A03A-E3EF65729F3D}';

/// The secrets in a `flutter_secure_storage.dat`: a JSON object of strings,
/// encrypted with DPAPI for the current user and no extra entropy, exactly as
/// flutter_secure_storage_windows writes it. Throws when the file is not one.
Map<String, String> decryptWindowsSecrets(Uint8List encrypted) {
  final plain = _dpapi(encrypted, protect: false);
  final decoded = jsonDecode(utf8.decode(plain));
  if (decoded is! Map) throw const FormatException('the secrets file is not a JSON object');
  return {
    for (final MapEntry(:key, :value) in decoded.entries)
      if (key is String && value is String) key: value,
  };
}

/// [secrets] as flutter_secure_storage_windows writes its file.
Uint8List encryptWindowsSecrets(Map<String, String> secrets) => _dpapi(utf8.encode(jsonEncode(secrets)), protect: true);

Uint8List _dpapi(Uint8List input, {required bool protect}) => using((alloc) {
  final data = alloc<Uint8>(input.length);
  data.asTypedList(input.length).setAll(0, input);
  final inBlob = alloc<CRYPT_INTEGER_BLOB>();
  inBlob.ref
    ..cbData = input.length
    ..pbData = data;
  final outBlob = alloc<CRYPT_INTEGER_BLOB>();
  final Win32Result(:value, :error) = protect
      ? CryptProtectData(inBlob, null, null, null, 0, outBlob)
      : CryptUnprotectData(inBlob, null, null, null, 0, outBlob);
  if (!value) throw WindowsException(error.toHRESULT(), message: protect ? 'CryptProtectData failed' : 'CryptUnprotectData failed');
  try {
    return Uint8List.fromList(outBlob.ref.pbData.asTypedList(outBlob.ref.cbData));
  } finally {
    LocalFree(HLOCAL(outBlob.ref.pbData.cast()));
  }
});
