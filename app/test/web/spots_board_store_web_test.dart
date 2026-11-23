// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The web board store runs only in a browser: every VM test of the board
// exercises the file instead. Without this, a web build could keep nothing
// across a reload and the whole native suite would stay green.

@TestOn('browser')
library;

import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/spots_board_store_web.dart';

void main() {
  // Each test its own database: the browser keeps them for the whole run.
  final run = Random().nextInt(1000000000);
  var databases = 0;
  IndexedDbSpotsBoardStore fresh() => IndexedDbSpotsBoardStore(databaseName: 'halo-spots-test-$run-${databases++}');

  Map<String, dynamic> spot(String call) => {
    'their': {'call': call},
    'freq': 14062,
    'spot': {'timeInMillis': 1700000000000, 'source': 'test'},
  };

  test('the board survives a reload', () async {
    final first = fresh();
    await first.save((
      sources: {
        'pota': [spot('KI2D')],
        'sota': [spot('N0DEV')],
      },
      owners: const {'pota': 'ham2k-pota'},
    ));

    final reloaded = IndexedDbSpotsBoardStore(databaseName: first.databaseName);
    final board = await reloaded.load();
    expect(board.sources.keys, unorderedEquals(['pota', 'sota']));
    expect(((board.sources['pota']!.single['their']) as Map)['call'], 'KI2D');
    expect(board.owners, {'pota': 'ham2k-pota'});
  });

  test('a save replaces the board whole', () async {
    // A source the newer board no longer holds must not come back from the
    // older one.
    final store = fresh();
    await store.save((
      sources: {
        'pota': [spot('KI2D')],
        'sota': [spot('N0DEV')],
      },
      owners: const {},
    ));
    await store.save((
      sources: {
        'pota': [spot('W1AW')],
      },
      owners: const {},
    ));
    final board = await store.load();
    expect(board.sources.keys, ['pota']);
    expect(((board.sources['pota']!.single['their']) as Map)['call'], 'W1AW');
  });

  test('a browser that never saved a board has an empty one', () async {
    expect((await fresh().load()).sources, isEmpty);
  });
}
