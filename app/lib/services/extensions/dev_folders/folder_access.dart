// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Keeping a folder the operator picked across a restart. Everywhere but
// macOS that is its path. A sandboxed macOS app holds a picked folder only
// until it quits; what brings it back is a security-scoped bookmark, made
// while the pick is still good and resolved at the next launch (the
// `com.apple.security.files.bookmarks.app-scope` entitlement).

import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';

/// A folder that could not be opened again, in words for the operator.
class FolderAccessException implements Exception {
  const FolderAccessException(this.message);

  final String message;

  @override
  String toString() => message;
}

abstract class FolderAccess {
  const FolderAccess();

  /// This platform's way of holding a picked folder.
  factory FolderAccess.platform() => !kIsWeb && Platform.isMacOS ? const _MacFolderAccess() : const _PathFolderAccess();

  /// What reopens [path] after a restart, or null where the path alone does.
  /// Called while the operator's pick of [path] is still good.
  Future<String?> remember(String path);

  /// Opens the folder linked as [path], with what [remember] answered for it,
  /// and answers where it is now. Throws a [FolderAccessException].
  Future<String> open(String path, {String? bookmark});

  /// Lets go of a folder [open] answered.
  Future<void> close(String path);
}

class _PathFolderAccess extends FolderAccess {
  const _PathFolderAccess();

  @override
  Future<String?> remember(String path) async => null;

  @override
  Future<String> open(String path, {String? bookmark}) async => path;

  @override
  Future<void> close(String path) async {}
}

class _MacFolderAccess extends FolderAccess {
  const _MacFolderAccess();

  static const _channel = MethodChannel('ham2k/folder_access');

  @override
  Future<String?> remember(String path) async {
    try {
      return await _channel.invokeMethod<String>('bookmark', {'path': path});
    } on PlatformException catch (e) {
      throw FolderAccessException(e.message ?? e.code);
    }
  }

  @override
  Future<String> open(String path, {String? bookmark}) async {
    // No bookmark: the pick of this session, which is still good.
    if (bookmark == null) return path;
    try {
      return await _channel.invokeMethod<String>('open', {'bookmark': bookmark}) ?? path;
    } on PlatformException catch (e) {
      throw FolderAccessException(e.message ?? e.code);
    }
  }

  @override
  Future<void> close(String path) async {
    try {
      await _channel.invokeMethod<void>('close', {'path': path});
    } on PlatformException {
      // Nothing was held under that path.
    }
  }
}
