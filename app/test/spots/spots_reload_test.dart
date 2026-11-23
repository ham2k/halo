// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/spots_service.dart';

import '../support/halo_test_support.dart';

Map<String, dynamic> spot(String call) => {
  'their': {'call': call},
  'freq': 14062,
  'spot': {'timeInMillis': DateTime.now().millisecondsSinceEpoch - const Duration(minutes: 1).inMilliseconds, 'source': 'test'},
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  /// The `fetchSpots` entries the next fan-out answers with.
  late List<Map<String, dynamic>> entries;

  Map<String, dynamic> answer(String key, String extensionKey, List<Map<String, dynamic>> spots) => {
    'key': key,
    'extensionKey': extensionKey,
    'ok': true,
    'value': spots,
  };

  (ExtensionServiceWithFakeHost, SpotsService) harness() {
    final extensions = ExtensionServiceWithFakeHost(FakeExtensionHost({'spots:*:fetchSpots': (_) => entries}));
    extensions.debugLoadedExtensionKeys = {'ham2k-pota', 'ham2k-sota'};
    final spots = SpotsService(fetchSpots: extensions.getSpots, isExtensionLoaded: extensions.isExtensionLoaded, pushNoticeDelay: Duration.zero);
    extensions.spots = spots;
    addTearDown(spots.dispose);
    addTearDown(extensions.bandAnnotations.dispose);
    return (extensions, spots);
  }

  test('an extension that drops out of a fetch keeps its spots while it is still loaded', () async {
    // A dev-server hot swap, a new build that fails to load, or an extension
    // still activating after a restart, leaves its source out of the fan-out
    // with the extension in the running set.
    // It has said nothing about its band: a missed fetch must not empty it.
    // Switched off, it leaves the running set, and its spots go.
    final (extensions, spots) = harness();
    entries = [
      answer('pota', 'ham2k-pota', [spot('KI2D')]),
      answer('sota', 'ham2k-sota', [spot('N0DEV')]),
    ];
    await spots.refresh();

    entries = [
      answer('pota', 'ham2k-pota', [spot('KI2D')]),
    ];
    await spots.refresh();
    expect(spots.spotsBySource['sota'], hasLength(1));

    extensions.debugLoadedExtensionKeys = {'ham2k-pota'};
    await spots.refresh();
    expect(spots.spotsBySource.containsKey('sota'), isFalse);
  });

  test('a source known only by its pushes is owned by the extension that pushed', () async {
    // A source a fetch never answered for still has an extension behind it:
    // without the push recording it, a reload of that extension would empty
    // a cluster's board at the next fetch. The reload forgets that it pushed
    // (forgetPushers), so only the owner keeps it.
    final (extensions, spots) = harness();
    // Another source answers: a fan-out that asked nobody leaves the whole
    // board standing whatever is loaded.
    entries = [
      answer('pota', 'ham2k-pota', [spot('KI2D')]),
    ];
    await extensions.debugHandleHostCall('replaceSpots', {
      'ns': 'ham2k-sota',
      'extensionKey': 'ham2k-sota',
      'spots': [spot('N0DEV')],
    });
    spots.forgetPushers(['ham2k-sota']);
    await spots.refresh();
    expect(spots.spotsBySource['ham2k-sota'], hasLength(1));

    extensions.debugLoadedExtensionKeys = {'ham2k-pota'};
    await spots.refresh();
    expect(spots.spotsBySource.containsKey('ham2k-sota'), isFalse);
  });
}
