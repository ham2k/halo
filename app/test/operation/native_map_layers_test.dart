// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/views/map/map_marker_data.dart';
import 'package:ham2k_logger/views/map/native_map_images.dart';
import 'package:ham2k_logger/views/map/native_map_layers.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  MapMarkerData marker(String id, {bool highlight = false, Color? labelColor, MapMarkerGlyph? glyph}) => MapMarkerData(
    id: id,
    latitude: 40,
    longitude: -74,
    label: id.toUpperCase(),
    kind: MapMarkerKind.qso,
    color: Colors.green,
    strokeColor: Colors.black,
    highlight: highlight,
    labelColor: labelColor,
    glyph: glyph,
  );
  final glyph = MapMarkerGlyph(
    icon: const IconData(0xe000),
    color: Colors.green,
    image: MapMarkerImage(id: 'pin', rgba: Uint8List(4), width: 1, height: 1, pixelRatio: 1),
  );
  List<String> ids(Map<String, Object?> collection) => [
    for (final feature in collection['features']! as List) ((feature as Map)['properties'] as Map)['id'] as String,
  ];

  test('a glyph or pill the map has no image for draws as a dot, not as nothing', () {
    // A symbol whose image is missing draws nothing at all: the contact
    // would vanish from the map while its image is still being drawn, or
    // after its registration failed.
    final markers = [marker('k1a', labelColor: Colors.black), marker('ref', glyph: glyph)];
    final none = nativeMarkerSources(markers, registered: (_) => false, pillRatio: 2);
    expect(ids(none.dots), ['k1a', 'ref']);
    expect(ids(none.pills), isEmpty);
    expect(ids(none.icons), isEmpty);
    final all = nativeMarkerSources(markers, registered: (_) => true, pillRatio: 2);
    expect(ids(all.dots), isEmpty);
    expect(ids(all.pills), ['k1a']);
    expect(ids(all.icons), ['ref']);
  });

  test('the QSO being typed has a pill source of its own', () {
    // A keystroke moves only that pill; were it in the log's source, every
    // keystroke would re-tile the whole log's pills.
    final markers = [marker('log', labelColor: Colors.black), marker('typed', highlight: true, labelColor: Colors.black)];
    final sources = nativeMarkerSources(markers, registered: (_) => true, pillRatio: 2);
    expect(ids(sources.pills), ['log']);
    expect(ids(sources.highlightPills), ['typed']);
  });

  test("a pill's image is named for the density it was drawn at", () {
    // Moved to a screen of another density, a pill under the same name would
    // keep the bitmap drawn for the old one.
    final pill = marker('k1a', labelColor: Colors.black);
    expect(nativePillImageId(pill, 2), isNot(nativePillImageId(pill, 3)));
  });
}
