// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Windows secrets file, read and written the way
// flutter_secure_storage_windows does, for app_storage.dart's move of the
// support directory. Split off because the native implementation reaches for
// `package:win32`, which doesn't compile for web.

export 'windows_secrets_web.dart' if (dart.library.io) 'windows_secrets_io.dart';
