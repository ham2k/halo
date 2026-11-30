// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/views/map/map_overlays.dart';
import 'package:ham2k_logger/views/map/native_map_overlays.dart';

void main() {
  test("the cells in view go by the bundles' names at each scale", () {
    // A name off by a digit asks services.ham2k.net for a cell that isn't
    // there, and the view draws nothing where it should.
    const view = (south: 41.5, west: -76.5, north: 41.9, east: -74.1);
    expect(nativeOverlayCells(view, NativeOverlayCell.field), ['FN']);
    expect(nativeOverlayCells(view, NativeOverlayCell.block), ['FN00-11', 'FN20-31']);
    expect(nativeOverlayCells(view, NativeOverlayCell.square), ['FN11', 'FN21']);
  });

  test('a view across the antimeridian asks for the cells on both sides of it, and no others', () {
    // The engine reads each corner within ±180, so the box of a view from
    // 175°E to 175°W comes back as -175..175: taken as it stands, one stop
    // over the Aleutians asks for every cell around the world.
    const wrapped = (south: 50.5, west: -175.0, north: 51.5, east: 175.0);
    final view = nativeOverlayView(wrapped, 180)!;
    expect(view, (south: 50.5, west: 175.0, north: 51.5, east: 185.0));
    expect(nativeOverlayCells(view, NativeOverlayCell.field), ['RO', 'AO']);
    expect(nativeOverlayCells(view, NativeOverlayCell.block), ['RO60-71', 'RO80-91', 'AO00-11', 'AO20-31']);
    // A view that doesn't cross it stays as it is, whichever way the camera
    // wrapped to get there.
    const home = (south: 41.5, west: -76.5, north: 41.9, east: -74.1);
    expect(nativeOverlayView(home, -75), home);
    expect(nativeOverlayView(home, 285), home);
  });

  test('a view with a corner off the globe asks for nothing', () {
    // Out in space, a corner reads as no number at all, and the cell
    // arithmetic throws on it at every camera stop.
    expect(nativeOverlayView((south: double.nan, west: -80, north: 45, east: -70), -75), isNull);
    expect(nativeOverlayView((south: 40, west: -80, north: 45, east: double.infinity), -75), isNull);
  });

  test('a view past the poles or around the whole world asks only for cells that exist', () {
    // A cell past ±180 or ±90 has a name no bundle goes by.
    final cells = nativeOverlayCells((south: -95, west: -200, north: 95, east: 200), NativeOverlayCell.field);
    expect(cells, hasLength(18 * 18));
    expect(cells, everyElement(matches(RegExp(r'^[A-R][A-R]$'))));
  });

  test('a bundle fetched once is not fetched again, and a failed one is', () async {
    // Every pan would otherwise ask for each cell again; and a failure kept
    // (a 403 from a firewall, a 429) would leave its cell empty for as long
    // as the app runs.
    final asked = <String>[];
    var fail = true;
    final bundles = NativeOverlayBundles(
      fetch: (url) async {
        asked.add(url);
        if (fail) throw Exception('HTTP 403');
        return '{"features": [{"id": 1}]}';
      },
    );
    expect(await bundles.features(['a']), [isEmpty]);
    fail = false;
    expect(await bundles.features(['a']), [
      [
        {'id': 1},
      ],
    ]);
    expect(await bundles.features(['a']), [hasLength(1)]);
    expect(asked, ['a', 'a']);
  });

  test('a fetch that fails before it starts is fetched again too', () async {
    // Failing at once, before the cache holds it, the fetch would be stored
    // already failed, and its cell left empty for good.
    var fail = true;
    final bundles = NativeOverlayBundles(
      fetch: (url) {
        if (fail) throw Exception('no client');
        return Future.value('{"features": [{"id": 1}]}');
      },
    );
    expect(await bundles.features(['a']), [isEmpty]);
    fail = false;
    expect(await bundles.features(['a']), [hasLength(1)]);
  });

  test('only the most recently used bundles are kept, but all of the view in hand', () async {
    final asked = <String>[];
    final bundles = NativeOverlayBundles(
      fetch: (url) async {
        asked.add(url);
        return '{"features": []}';
      },
    );
    for (var i = 0; i <= nativeBundlesKept; i++) {
      await bundles.features(['$i']);
      // The first, used again, stays.
      await bundles.features(['0']);
    }
    asked.clear();
    await bundles.features(['0', '1']);
    expect(asked, ['1']);
    // A wide view at zoom 3 holds more cells than are kept: kept to the
    // cache's size, it would drop its own first cells and fetch them again on
    // every stop.
    final wide = [for (var i = 0; i < nativeBundlesKept + 20; i++) 'wide$i'];
    await bundles.features(wide);
    asked.clear();
    await bundles.features(wide);
    expect(asked, isEmpty);
  });

  test('a style with no boundary source still gets the bundled overlays', () {
    // A boundary line on a source the style lacks is refused, and with it
    // the rest of the pass.
    Set<Object?> ids(String? vector) => {
      for (final (json, below: _) in nativeOverlayLayers(
        const MapOverlays(boundaries: true),
        dark: false,
        vector: vector,
        font: const ['Noto Sans Regular'],
        labels: null,
        host: null,
      ))
        json['id'],
    };
    expect(ids('openmaptiles'), containsAll(['halo-boundary-countries', 'halo-region-labels-states']));
    final none = ids(null);
    expect(none.where((id) => '$id'.startsWith('halo-boundary-')), isEmpty);
    expect(none, containsAll(['halo-region-counties', 'halo-region-labels-counties', 'halo-facilities-11.0']));
  });

  test('an overlay that is off keeps its layers, hidden', () {
    // Removed and added back on each toggle, the layers would lose their
    // place under the labels to whatever was added in between.
    final layers = nativeOverlayLayers(const MapOverlays(facilities: true), dark: false, vector: 'v', font: const ['F'], labels: null, host: null);
    String visibility(String id) => (layers.firstWhere((layer) => layer.$1['id'] == id).$1['layout']! as Map)['visibility']! as String;
    expect(visibility('halo-boundary-states'), 'none');
    expect(visibility('halo-region-labels-states'), 'none');
    expect(visibility('halo-facilities-14.5'), 'visible');
  });
}
