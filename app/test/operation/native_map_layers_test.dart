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

  // The few style expressions the focus is written in, evaluated for one
  // feature's properties.
  Object? evaluate(Object? expression, Map<String, Object?> properties) {
    if (expression is! List) return expression;
    final [op, ...args] = expression;
    return switch (op) {
      'get' => properties[args[0]],
      'literal' => args[0],
      '==' => evaluate(args[0], properties) == evaluate(args[1], properties),
      'in' => (evaluate(args[1], properties)! as List).contains(evaluate(args[0], properties)),
      '*' => (evaluate(args[0], properties)! as num) * (evaluate(args[1], properties)! as num),
      'case' => evaluate(evaluate(args[0], properties) == true ? args[1] : args[2], properties),
      _ => throw UnsupportedError('$op'),
    };
  }

  test('the focused marker draws over the others, and only the markers off its steady set step back', () {
    // An id read from the wrong property, or a steady set left out of the
    // expression, dims every marker or none; a sort key left behind once the
    // focus clears keeps one marker over the rest for good.
    const focus = MapMarkerFocus(id: 'k1a', steady: {'k1a', 'ref'}, othersOpacity: 0.3);
    final layers = {for (final layer in nativeMapLayers((highlighted: false, linesOpacity: 1, fades: null, focus: focus))) layer['id']: layer};
    Map<String, Object?> feature(String id) => {'id': id, 'steady': true};
    for (final (id, sortKey) in const [
      ('halo-markers', 'circle-sort-key'),
      ('halo-marker-icons', 'symbol-sort-key'),
      ('halo-marker-pills', 'symbol-sort-key'),
    ]) {
      final layout = layers[id]!['layout']! as Map;
      expect(evaluate(layout[sortKey], feature('k1a')), 1, reason: id);
      expect(evaluate(layout[sortKey], feature('ref')), 0, reason: id);
    }
    final opacity = (layers['halo-markers']!['paint']! as Map)['circle-opacity'];
    expect(evaluate(opacity, feature('k1a')), 1);
    expect(evaluate(opacity, feature('ref')), 1);
    expect(evaluate(opacity, feature('w1aw')), 0.3);

    final unfocused = {for (final layer in nativeMapLayers((highlighted: false, linesOpacity: 1, fades: null, focus: null))) layer['id']: layer};
    expect((unfocused['halo-markers']!['layout']! as Map).containsKey('circle-sort-key'), isFalse);
    expect((unfocused['halo-marker-icons']!['layout']! as Map).containsKey('symbol-sort-key'), isFalse);
    expect(evaluate((unfocused['halo-markers']!['paint']! as Map)['circle-opacity'], feature('w1aw')), 1);
  });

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
