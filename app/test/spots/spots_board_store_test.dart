// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/spots_board_store.dart';
import 'package:ham2k_logger/services/spots_board_store_io.dart';
import 'package:ham2k_logger/services/spots_service.dart';

import 'spots_service_test.dart' show spot;

void main() {
  late Directory dir;
  late File path;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('spots_board_store_test');
    path = File('${dir.path}/spots_board.json');
  });
  tearDown(() => dir.delete(recursive: true));

  SpotsBoardFile boardFile() => SpotsBoardFile(() async => path);

  /// Saves [spots] the way the app does: through a service whose one fetch
  /// answers with them.
  Future<void> saveThroughAFetch(List<Map<String, dynamic>> spots) async {
    final service = SpotsService(
      savedBoard: boardFile(),
      fetchSpots: () async =>
          (items: spots, succeeded: {for (final s in spots) s['hookKey'] as String}.toList(), unreachable: const <String>[], failed: const <String>[]),
    );
    final unsubscribe = service.subscribe();
    await service.refresh();
    unsubscribe();
    await service.saving;
    service.dispose();
  }

  test('a source that cannot answer the first fetch after a launch shows what it said before', () async {
    // The whole point of keeping the board: without it, a feed that is down
    // when the app starts shows nothing at all, however recently it spoke.
    await saveThroughAFetch([spot('KI2D', ageMinutes: 5, source: 'pota'), spot('N0DEV', ageMinutes: 5, source: 'sota')]);

    final service = SpotsService(
      savedBoard: boardFile(),
      fetchSpots: () async =>
          (items: [spot('W1AW', ageMinutes: 1, source: 'sota')], succeeded: const ['sota'], unreachable: const ['pota'], failed: const <String>[]),
    );
    addTearDown(service.dispose);
    addTearDown(() => service.saving);
    addTearDown(service.subscribe());
    await service.refresh();

    expect(service.spotsForCall('KI2D', maxAge: const Duration(hours: 1)), hasLength(1), reason: 'pota did not answer: its saved spots stand');
    expect(service.spotsForCall('N0DEV', maxAge: const Duration(hours: 1)), isEmpty, reason: 'sota answered: its answer replaces what was saved');
    expect(service.spotsForCall('W1AW', maxAge: const Duration(hours: 1)), hasLength(1));
  });

  test('a fetch waits for the saved board, so a slow read cannot put back what the fetch replaced', () async {
    // A read that lands after the first answer would resurrect spots a
    // source had just said are gone: an empty band filled from the last
    // session.
    await saveThroughAFetch([spot('KI2D', ageMinutes: 5, source: 'pota')]);
    final reading = Completer<void>();
    final service = SpotsService(
      savedBoard: SpotsBoardFile(() async {
        await reading.future;
        return path;
      }),
      fetchSpots: () async => (items: <Map<String, dynamic>>[], succeeded: const ['pota'], unreachable: const <String>[], failed: const <String>[]),
    );
    addTearDown(service.dispose);
    addTearDown(() => service.saving);
    addTearDown(service.subscribe());
    final restored = service.restoring;
    final refreshed = service.refresh();
    reading.complete();
    await refreshed;
    await restored;

    expect(service.spotsBySource.containsKey('pota'), isFalse);
  });

  test('a saved spot past the age ceiling is not brought back', () async {
    // A board saved on a morning that is over, read in the evening: what
    // the ceiling would have aged off had the app stayed open goes anyway.
    await boardFile().save((
      sources: {
        'pota': [spot('KI2D', ageMinutes: 5, source: 'pota')],
        'sota': [spot('N0DEV', ageMinutes: SpotsService.maxSpotAge.inMinutes + 10, source: 'sota')],
      },
      owners: const {},
    ));

    final service = SpotsService(
      savedBoard: boardFile(),
      fetchSpots: () async => (items: <Map<String, dynamic>>[], succeeded: const <String>[], unreachable: const ['pota', 'sota'], failed: const <String>[]),
    );
    addTearDown(service.dispose);
    addTearDown(() => service.saving);
    addTearDown(service.subscribe());
    await service.refresh();

    expect(service.spotsBySource['pota'], hasLength(1));
    expect(service.spotsBySource.containsKey('sota'), isFalse);
  });

  test('an unreadable saved board is an empty one', () async {
    // A cache, not a record: a file truncated by a crash must not cost the
    // operator the board the next fetch brings.
    await path.writeAsString('{"version":1,"sources":{"pota":[{"their"');
    expect((await boardFile().load()).sources, isEmpty);

    final service = SpotsService(
      savedBoard: boardFile(),
      fetchSpots: () async =>
          (items: [spot('KI2D', ageMinutes: 1, source: 'pota')], succeeded: const ['pota'], unreachable: const <String>[], failed: const <String>[]),
    );
    addTearDown(service.dispose);
    addTearDown(() => service.saving);
    addTearDown(service.subscribe());
    await service.refresh();
    expect(service.spotsBySource['pota'], hasLength(1));
  });

  test('a source a fetch does not ask comes back at launch while its extension is loaded, and not once it is gone', () async {
    // A cluster pushes and has nothing for a fetch to ask: after a launch it
    // may take many seconds to reconnect and push again. The extension saved
    // beside its spots is what keeps them until then, and what lets an
    // extension switched off while the app was closed take its spots away.
    await boardFile().save((
      sources: {
        'ham2k-cluster-spots': [spot('KI2D', ageMinutes: 5, source: 'ham2k-cluster-spots')],
        'ki2d-gone': [spot('N0DEV', ageMinutes: 5, source: 'ki2d-gone')],
      },
      owners: const {'ham2k-cluster-spots': 'ham2k-cluster-spots', 'ki2d-gone': 'ki2d-gone'},
    ));

    final service = SpotsService(
      savedBoard: boardFile(),
      isExtensionLoaded: (key) => key == 'ham2k-cluster-spots',
      fetchSpots: () async =>
          (items: [spot('W1AW', ageMinutes: 1, source: 'pota')], succeeded: const ['pota'], unreachable: const <String>[], failed: const <String>[]),
    );
    addTearDown(service.dispose);
    addTearDown(() => service.saving);
    addTearDown(service.subscribe());
    await service.refresh();

    expect(service.spotsBySource['ham2k-cluster-spots'], hasLength(1));
    expect(service.spotsBySource.containsKey('ki2d-gone'), isFalse);
  });

  test('the extension behind each source is saved with its spots', () async {
    // Without it, a launch has no way to tell a source whose extension is
    // still connecting from one switched off while the app was closed.
    final service = SpotsService(
      savedBoard: boardFile(),
      fetchSpots: () async =>
          (items: [spot('KI2D', ageMinutes: 1, source: 'pota')], succeeded: const ['pota'], unreachable: const <String>[], failed: const <String>[]),
    );
    service.noteSourceOwners({'pota': 'ham2k-pota', 'sota': 'ham2k-sota'});
    await service.refresh();
    await service.saving;
    service.dispose();

    expect((await boardFile().load()).owners, {'pota': 'ham2k-pota'}, reason: 'only the sources on the board');
  });

  test('a store that fails to load leaves the board fetching', () async {
    // The first fetch waits on the restore: a store that throws must not
    // stop the board ever filling.
    final service = SpotsService(
      savedBoard: _ThrowingStore(),
      fetchSpots: () async =>
          (items: [spot('KI2D', ageMinutes: 1, source: 'pota')], succeeded: const ['pota'], unreachable: const <String>[], failed: const <String>[]),
    );
    addTearDown(service.dispose);
    addTearDown(service.subscribe());
    await service.refresh();
    expect(service.error, isNull);
    expect(service.spotsBySource['pota'], hasLength(1));
  });

  // The decoder's spots last only while it hears them: restored after a
  // restart, nothing would take them off, and an operation without
  // assistance would list stations long gone for hours.
  test("the app's decoder's spots are not kept past the session", () async {
    final first = SpotsService(
      savedBoard: boardFile(),
      fetchSpots: () async =>
          (items: [spot('KI2D', ageMinutes: 5, source: 'pota')], succeeded: const ['pota'], unreachable: const <String>[], failed: const <String>[]),
    );
    final unsubscribe = first.subscribe();
    first.putSpots(decoderSpotSource, [
      {...spot('N0DEV', ageMinutes: 1, source: decoderSpotSource), 'key': 'N0DEV 20m FT8'},
    ]);
    await first.refresh();
    unsubscribe();
    await first.saving;
    first.dispose();

    final second = SpotsService(
      savedBoard: boardFile(),
      fetchSpots: () async => (items: <Map<String, dynamic>>[], succeeded: const <String>[], unreachable: const <String>[], failed: const <String>[]),
    );
    addTearDown(second.dispose);
    await second.restoring;
    expect(second.spotsForCall('KI2D', maxAge: const Duration(hours: 1)), hasLength(1));
    expect(second.spotsForCall('N0DEV', maxAge: const Duration(hours: 1)), isEmpty);
  });
}

class _ThrowingStore implements SpotsBoardStore {
  @override
  Future<SavedSpotsBoard> load() async => throw const FileSystemException('unreadable');

  @override
  Future<void> save(SavedSpotsBoard board) async {}
}
