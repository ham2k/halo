// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:convert';

import 'package:flutter/foundation.dart';

export 'spots_board_store_io.dart' if (dart.library.js_interop) 'spots_board_store_web.dart' show createSpotsBoardStore;

/// The spots board as it stood at the last fetch: each source's spots, and
/// the extension behind each source, which decides whether a source a fetch
/// left out is reloading or switched off (SpotsService).
typedef SavedSpotsBoard = ({Map<String, List<Map<String, dynamic>>> sources, Map<String, String> owners});

const SavedSpotsBoard emptySpotsBoard = (sources: {}, owners: {});

/// The board kept between launches, so a source that cannot answer the first
/// fetch after one still shows what it last said. A cache: one that is
/// missing or unreadable is an empty board, never an error.
abstract interface class SpotsBoardStore {
  /// The board as it was saved; [emptySpotsBoard] when there is none.
  Future<SavedSpotsBoard> load();

  /// Replaces the saved board with [board], whole: one interrupted midway
  /// leaves the previous board rather than half of one.
  Future<void> save(SavedSpotsBoard board);
}

const _version = 1;

/// [board] as it is kept.
String encodeSpotsBoard(SavedSpotsBoard board) => jsonEncode({'version': _version, 'sources': board.sources, 'owners': board.owners});

/// The board [text] keeps; [emptySpotsBoard] for text that is not one.
SavedSpotsBoard decodeSpotsBoard(String text) {
  try {
    final decoded = jsonDecode(text);
    if (decoded is! Map || decoded['version'] != _version || decoded['sources'] is! Map) return emptySpotsBoard;
    final owners = decoded['owners'];
    return (
      sources: {
        for (final MapEntry(:key, :value) in (decoded['sources'] as Map).entries)
          if (key is String && value is List)
            key: [
              for (final spot in value)
                if (spot is Map) spot.cast<String, dynamic>(),
            ],
      },
      owners: {
        if (owners is Map)
          for (final MapEntry(:key, :value) in owners.entries)
            if ((key, value) case (final String source, final String owner)) source: owner,
      },
    );
  } catch (e) {
    debugPrint('[spots] saved board unreadable, starting empty: $e');
    return emptySpotsBoard;
  }
}
