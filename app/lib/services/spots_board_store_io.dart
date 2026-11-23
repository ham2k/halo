// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:io';
import 'dart:isolate';

import 'package:flutter/foundation.dart';

import 'app_storage.dart' show appDataDirectory;
import 'spots_board_store.dart';

SpotsBoardStore createSpotsBoardStore() => SpotsBoardFile(() async => File('${(await appDataDirectory()).path}/spots_board.json'));

/// The board in a file of its own in the app's data directory.
class SpotsBoardFile implements SpotsBoardStore {
  SpotsBoardFile(this._file);

  final Future<File> Function() _file;

  /// Read and decoded off the UI isolate, as [save] encodes: a contest
  /// weekend's board is thousands of spots, read while the app starts.
  @override
  Future<SavedSpotsBoard> load() async {
    try {
      final path = (await _file()).path;
      return await Isolate.run(() async {
        final file = File(path);
        return await file.exists() ? decodeSpotsBoard(await file.readAsString()) : emptySpotsBoard;
      });
    } catch (e) {
      debugPrint('[spots] saved board unreadable, starting empty: $e');
      return emptySpotsBoard;
    }
  }

  /// Encoded and written off the UI isolate, saved at every refresh. Written
  /// beside the file and renamed over it, so a process killed mid-write
  /// leaves the previous one.
  @override
  Future<void> save(SavedSpotsBoard board) async {
    final path = (await _file()).path;
    await Isolate.run(() async {
      final temporary = File('$path.tmp');
      await temporary.writeAsString(encodeSpotsBoard(board), flush: true);
      await temporary.rename(path);
    });
  }
}
