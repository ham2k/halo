// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:io';

/// The full path of a program that comes with Windows, [relative] to the
/// Windows folder.
///
/// Every one this app starts goes through here. Windows looks for a bare name
/// in the app's own folder and then in the one the app was started in, before
/// its own. After a double click on a log or an extension, that is the folder
/// the file sits in, where whoever sent it can have put a program too.
String windowsProgram(String relative, {Map<String, String>? environment}) =>
    '${(environment ?? Platform.environment)['SystemRoot'] ?? r'C:\Windows'}\\$relative';
