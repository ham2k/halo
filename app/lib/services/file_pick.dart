// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Picking one file to read — the one way in for every picker in the app.
//
// Android goes to the Storage Access Framework directly (`FilePickChannel.kt`)
// rather than through `file_selector`, which every other platform still uses:
// `file_selector_android` answers a file whose provider reports no size —
// Drive and other remote files, routinely — with null, exactly as it answers a
// cancel, so the operator's pick silently does nothing.

import 'dart:typed_data';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;
import 'package:flutter/services.dart';

import 'file_pick_discard.dart';
import 'kiosk/kiosk_mode.dart';

const _androidChannel = MethodChannel('ham2k/file_pick');

/// A pick that failed, in the words the platform gave for it — what callers
/// show the operator, so never the channel's envelope around them.
class FilePickException implements Exception {
  const FilePickException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// The file the operator picks, or null when they cancel. A pick that fails
/// THROWS — never null, which every caller reads as the operator's choice.
///
/// On Android the picker offers every file, whatever [acceptedTypeGroups]
/// asks for: the extensions this app reads map to no MIME type the platform
/// knows, and it greys out what it cannot match. The caller checks what it
/// was handed. The file is a copy in the app's cache, named as the provider
/// names it.
///
/// With [maxBytes], Android stops copying a file past it and throws
/// [PickedFileTooLarge] instead; elsewhere the pick hands back the operator's
/// own file, and [readPickedFile] is what holds the line.
Future<XFile?> pickFile({List<XTypeGroup> acceptedTypeGroups = const [], int? maxBytes}) async {
  // A picker shows a kiosk's visitor the device's files.
  if (refusedInKiosk()) return null;
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
    final String? path;
    try {
      path = await _androidChannel.invokeMethod<String>('pickFile', maxBytes == null ? null : {'maxBytes': maxBytes});
    } on PlatformException catch (e, stack) {
      if (e.code == 'too_large' && maxBytes != null) {
        Error.throwWithStackTrace(PickedFileTooLarge(maxBytes, name: e.details is String ? e.details as String : null), stack);
      }
      Error.throwWithStackTrace(FilePickException(e.message ?? e.code), stack);
    }
    return path == null ? null : XFile(path);
  }
  return openFile(acceptedTypeGroups: acceptedTypeGroups);
}

/// A mobile picker's copy of a file that this app could not remove: it stays
/// until the system or the channel's sweep clears it, and the file may be a
/// credential. The reason names directories, never the file: a file's name
/// often carries a callsign.
class PickedCopyLeftBehind implements Exception {
  const PickedCopyLeftBehind(this.reason);

  final String reason;

  @override
  String toString() => 'A picked copy was left in place: $reason';
}

/// A picked file past what its reader takes.
class PickedFileTooLarge implements Exception {
  const PickedFileTooLarge(this.maxBytes, {this.name});

  final int maxBytes;

  /// The file's name, where the refusal came before the caller had the file.
  final String? name;

  @override
  String toString() => 'The file is larger than $maxBytes bytes';
}

/// The bytes of [file], refused with [PickedFileTooLarge] as soon as they pass
/// [maxBytes]: counted as they arrive, because a provider may report no size,
/// or the wrong one.
///
/// On Android and iOS it then removes the copy the picker made, read or not.
/// The copy otherwise waits for the channel's sweep or the system's, and the
/// file may be a credential.
Future<Uint8List> readPickedFile(XFile file, {required int maxBytes}) async {
  try {
    final bytes = BytesBuilder(copy: false);
    await for (final chunk in file.openRead()) {
      if (bytes.length + chunk.length > maxBytes) throw PickedFileTooLarge(maxBytes);
      bytes.add(chunk);
    }
    return bytes.takeBytes();
  } finally {
    if (!kIsWeb && (defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS)) {
      await discardPickedCopy(file.path);
    }
  }
}
