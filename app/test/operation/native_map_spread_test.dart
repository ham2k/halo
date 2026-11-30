// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/views/map/map_marker_data.dart';
import 'package:ham2k_logger/views/map/native_map_layers.dart';
import 'package:ham2k_logger/views/map/native_map_spread.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  MapMarkerData marker(String id, {double lat = 40, double lon = -74, MapMarkerKind kind = MapMarkerKind.qso, bool highlight = false, double sizeFactor = 1}) =>
      MapMarkerData(
        id: id,
        latitude: lat,
        longitude: lon,
        label: id,
        kind: kind,
        color: Colors.green,
        strokeColor: Colors.black,
        highlight: highlight,
        sizeFactor: sizeFactor,
      );

  /// Where [spread] draws [m], in pixels of the world at [zoom].
  (double, double) drawn(NativeMarkerSpread spread, MapMarkerData m, double zoom) {
    final (lon, lat) = spread.placed(m.id) ?? (m.longitude, m.latitude);
    final sin = math.sin(lat * math.pi / 180);
    final scale = 512 * math.pow(2, zoom);
    return ((lon + 180) / 360 * scale, (0.5 - math.log((1 + sin) / (1 - sin)) / (4 * math.pi)) * scale);
  }

  NativeMarkerSpread settled(List<MapMarkerData> markers, double zoom) {
    final spread = NativeMarkerSpread()..layout(markers);
    for (var i = 0; i < 100 && spread.step(zoom); i++) {}
    return spread;
  }

  // Three programs listing the same park, and a fourth just off it.
  final crowd = [marker('a'), marker('b'), marker('c'), marker('d', lat: 40.0001)];

  test('markers on one point fan apart close in, and stay on it farther out', () {
    // Unspread, a crowd on one point draws as a single marker, and every one
    // but the top is out of reach of a tap.
    for (final zoom in [13.0, 16.0]) {
      final spread = settled(crowd, zoom);
      final places = [for (final m in crowd) drawn(spread, m, zoom)];
      for (var i = 0; i < places.length; i++) {
        for (var j = i + 1; j < places.length; j++) {
          final (ax, ay) = places[i];
          final (bx, by) = places[j];
          expect(math.sqrt(math.pow(ax - bx, 2) + math.pow(ay - by, 2)), greaterThanOrEqualTo(14 + 3 - 1e-9), reason: 'markers $i and $j at zoom $zoom');
        }
      }
      // Each moved marker has a line back to its own point, and a dot there.
      expect((spread.leadersJson['features']! as List).length, 2 * crowd.length);
    }
    // Zoomed out, each sits where it is, as the GL map's do.
    final far = settled(crowd, 9);
    for (final m in crowd) {
      expect(far.placed(m.id), isNull);
    }
    expect(far.leadersJson['features'], isEmpty);
  });

  test('"you are here" and the QSO being typed never move', () {
    // Moved, the operator's own place would be drawn where they aren't, and
    // the current QSO would jump about with each keystroke.
    final markers = [...crowd, marker('qth', kind: MapMarkerKind.qth), marker('now', highlight: true)];
    final spread = settled(markers, 15);
    expect(spread.placed('qth'), isNull);
    expect(spread.placed('now'), isNull);
    expect(spread.placed('a'), isNotNull);
  });

  test('markers clear of one another leave the map idle', () {
    // Not idle, each frame of a pinch would send every marker again for
    // nothing to move.
    final spread = settled([marker('a'), marker('b', lat: 41), marker('c', lon: -75)], 14);
    expect(spread.idle, isTrue);
    expect(settled(crowd, 14).idle, isFalse);
  });

  test('a new set of the same markers picks up where the last one left off', () {
    // Laid out from their own points, every marker would snap back onto the
    // crowd and fan out again whenever the list is rebuilt.
    final spread = settled(crowd, 14);
    final before = [for (final m in crowd) spread.placed(m.id)];
    spread
      ..layout([...crowd])
      ..step(14);
    expect([for (final m in crowd) spread.placed(m.id)], before);
  });

  test('the marker sources draw a spread marker where it is placed', () {
    final spread = settled(crowd, 14);
    final sources = nativeMarkerSources(crowd, registered: (_) => false, pillRatio: 2, placed: spread.placed);
    final features = sources.dots['features']! as List;
    final a = features.firstWhere((feature) => (feature as Map)['id'] == 'a') as Map;
    final (lon, lat) = spread.placed('a')!;
    expect((a['geometry'] as Map)['coordinates'], [lon, lat]);
  });

  test('the native map draws each marker where the GL map draws it', () {
    // The two are one algorithm in two languages (native_map_spread.dart):
    // a change to either alone fans the same crowd out differently on each
    // map. gl_places.js writes the table from the GL script itself.
    final fixture = jsonDecode(File('test/fixtures/native_map_spread/gl_places.json').readAsStringSync()) as Map<String, dynamic>;
    final markers = [
      for (final m in (fixture['markers'] as List).cast<Map<String, dynamic>>())
        marker(m['id'] as String, lat: (m['lat'] as num).toDouble(), lon: (m['lon'] as num).toDouble(), sizeFactor: (m['sizeFactor'] as num).toDouble()),
    ];
    final places = fixture['places'] as Map<String, dynamic>;
    expect(places, hasLength(7));
    for (final MapEntry(key: zoom, value: atZoom) in places.entries) {
      final spread = NativeMarkerSpread()..layout(markers);
      for (var i = 0; i < 300 && spread.step(double.parse(zoom)); i++) {}
      for (final m in markers) {
        final [lon, lat] = ((atZoom as Map<String, dynamic>)[m.id] as List).cast<num>();
        final (placedLon, placedLat) = spread.placed(m.id) ?? (m.longitude, m.latitude);
        expect(placedLon, closeTo(lon, 1e-9), reason: '${m.id} at zoom $zoom');
        expect(placedLat, closeTo(lat, 1e-9), reason: '${m.id} at zoom $zoom');
      }
    }
  });

  test('closer in than the full zoom, a marker clear of the crowd goes back to its point', () {
    // Held at its ring, a marker whose own point has drawn well clear of the
    // rest would sit off it, on a leader, for no reason.
    final markers = [marker('a'), marker('b'), marker('near', lat: 40.0001, lon: -73.9999)];
    expect(settled(markers, 13).placed('near'), isNotNull);
    final close = settled(markers, 19);
    expect(close.placed('near'), isNull);
    expect(close.placed('a'), isNotNull);
  });

  test('past the full zoom, no marker jumps', () {
    // Each offset is trimmed at the full zoom to what that zoom itself
    // needs; untrimmed, every marker that needs less than its ring jumps
    // inward the moment the zoom passes it.
    final markers = [...crowd, marker('e', lat: 40.0002, lon: -74.0001, sizeFactor: 1.5)];
    final at = settled(markers, nativeSpreadFullZoom);
    final past = settled(markers, nativeSpreadFullZoom + 1e-6);
    for (final m in markers) {
      final (ax, ay) = drawn(at, m, nativeSpreadFullZoom);
      final (bx, by) = drawn(past, m, nativeSpreadFullZoom);
      expect(math.sqrt(math.pow(ax - bx, 2) + math.pow(ay - by, 2)), lessThan(0.01), reason: m.id);
    }
  });

  test('a new set draws nothing where the last one did until it is placed', () {
    // The places last drawn belong to the last set: drawn with the new one,
    // a marker that no longer collides would sit off its point until the
    // next frame.
    final spread = settled(crowd, 14)..layout([marker('a')]);
    expect(spread.placed('a'), isNull);
    expect(spread.leadersJson['features'], isEmpty);
  });

  test('a set laid out twice before it is placed still picks up where the last one left off', () {
    // Laid out from the offsets the first layout used up, each marker would
    // snap back onto the crowd and fan out again.
    final spread = settled(crowd, 14);
    final before = [for (final m in crowd) spread.placed(m.id)];
    spread
      ..layout([...crowd])
      ..layout([...crowd])
      ..step(14);
    expect([for (final m in crowd) spread.placed(m.id)], before);
  });

  test('a step that moves nothing says so', () {
    // Each one that claimed a change would send every marker again, on each
    // frame of a pinch, and below the zoom spreading starts at there is
    // never anything to send.
    final spread = settled(crowd, 14)..step(14);
    expect(spread.changed, isFalse);
    spread.step(14.5);
    expect(spread.changed, isTrue);
    for (final zoom in [9.0, 9.5, 8.0]) {
      final far = settled(crowd, 9)..step(zoom);
      expect(far.changed, isFalse, reason: 'zoom $zoom');
    }
  });

  test('a marker at a pole, or with no coordinate, stays where it is and spoils nothing', () {
    // Web Mercator puts a pole off the end of the world: laid out with the
    // rest, its point breaks the arithmetic, and no marker is drawn at all.
    final markers = [...crowd, marker('north', lat: 90), marker('south', lat: -90), marker('nowhere', lat: double.nan)];
    final spread = settled(markers, 14);
    expect(spread.placed('north'), isNull);
    expect(spread.placed('south'), isNull);
    expect(spread.placed('nowhere'), isNull);
    expect(spread.placed('a'), isNotNull);
  });

  testWidgets('a pan or a zoom that moves no marker sends nothing, and a zoom that does sends once a frame', (tester) async {
    // Sent on a pan, below the zoom spreading starts at, or more than once a
    // frame on a pinch, every marker is re-tiled for nothing.
    Future<void> frames(int count) async {
      for (var i = 0; i < count; i++) {
        await tester.pump(const Duration(milliseconds: 16));
      }
    }

    double? zoom = 9;
    var sent = 0;
    final spreading = NativeSpreading(zoom: () => zoom, send: () => sent++)..layout(crowd);
    zoom = 9.5;
    spreading.moved();
    await frames(1);
    expect(sent, 0);
    zoom = 12;
    spreading
      ..moved()
      ..moved();
    await frames(1);
    expect(sent, 1);
    await frames(60);
    sent = 0;
    spreading.moved();
    await frames(1);
    expect(sent, 0);
  });
}
