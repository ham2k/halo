// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The native map's overlays (native_map_view.dart): the imagery under the
// basemap's labels, the boundaries, and the park facilities, as the GL
// script lays them (map_gl_overlays_script.dart): a change to one is a
// change to the other. The cell bundles are fetched here, in Dart, as the
// camera comes to rest.

import 'dart:async';
import 'dart:convert';
import 'dart:math' show max;

import 'package:halo_widgets/halo_widgets.dart' show MdiIcons;
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:maplibre/maplibre.dart' as ml;

import '../../config/user_agent.dart';
import '../../services/map_error_reporter.dart';
import 'map_overlays.dart';

const _imagerySource = 'halo-imagery';
const _regionsSource = 'halo-regions';
const _facilitiesSource = 'halo-facilities';
const _boundaryLayers = ['halo-boundary-countries', 'halo-boundary-states', 'halo-boundary-counties'];
const _regionLines = 'halo-region-counties';
const _regionLabels = ['halo-region-labels-states', 'halo-region-labels-counties'];

/// The facility kinds the bundles carry, each with its icon and the zoom it
/// shows from, the busiest kinds last.
final _facilityKinds = <(String, IconData, double)>[
  ('visitor_centre', MdiIcons.information, 11),
  ('parking', MdiIcons.parking, 12),
  ('ranger_station', MdiIcons.shieldAccount, 13.5),
  ('shelter', MdiIcons.homeRoof, 13.5),
  ('picnic_site', MdiIcons.tableFurniture, 13.5),
  ('viewpoint', MdiIcons.binoculars, 14.5),
  ('trailhead', MdiIcons.signDirection, 14.5),
  ('campsite', MdiIcons.tent, 14.5),
  ('toilets', MdiIcons.toilet, 14.5),
  ('drinking_water', MdiIcons.water, 14.5),
  ('picnic_table', MdiIcons.tableFurniture, 14.5),
  ('bbq', MdiIcons.grill, 14.5),
  ('bench', MdiIcons.bench, 14.5),
];
final _facilityTiers = {for (final (_, _, tier) in _facilityKinds) tier}.toList();
String _facilityLayer(double tier) => 'halo-facilities-$tier';
String _facilityImage(String kind) => 'halo-facility-$kind';

/// The most recently used bundles kept: the Maps view lives as long as the
/// app, and a pan across a country would otherwise keep every county it
/// crossed.
const nativeBundlesKept = 32;

/// The grid cells covering a view, by the names services.ham2k.net's bundles
/// go by: a field (20°×10°, `FN`), a block (4°×2°, `FN20-31`) or a square
/// (2°×1°, `FN31`).
enum NativeOverlayCell { field, block, square }

typedef NativeOverlayView = ({double south, double west, double north, double east});

double _wrappedLon(double lon) => (lon + 180) % 360 - 180;

/// The view the camera shows, west to east. The engine reads each corner's
/// longitude within ±180, so a view across the antimeridian comes back, by
/// its corners' least and greatest, as the rest of the world; the camera's
/// center then falls outside that span, and the view is the other side of
/// it, running past 180. Null when a corner is no place at all (off the
/// globe, out in space), as nothing can say which cells it shows.
NativeOverlayView? nativeOverlayView(NativeOverlayView box, double centerLon) {
  if (![box.south, box.west, box.north, box.east, centerLon].every((value) => value.isFinite)) return null;
  final center = _wrappedLon(centerLon);
  if (center >= box.west && center <= box.east) return box;
  return (south: box.south, west: box.east, north: box.north, east: box.west + 360);
}

/// [view]'s west may run below -180 and its east past 180: the cells past
/// either edge are those on the far side of the antimeridian.
List<String> nativeOverlayCells(NativeOverlayView view, NativeOverlayCell scale) {
  final (width, height) = switch (scale) {
    NativeOverlayCell.field => (20, 10),
    NativeOverlayCell.block => (4, 2),
    NativeOverlayCell.square => (2, 1),
  };
  final span = view.east - view.west;
  final west = _wrappedLon(view.west), east = west + span;
  final spans = span >= 360
      ? [(-180.0, 179.999)]
      : east < 180
      ? [(west, east)]
      : [(west, 179.999), (-180.0, east - 360)];
  final south = view.south.clamp(-90.0, 89.999), north = view.north.clamp(-90.0, 89.999);
  String letter(int n) => String.fromCharCode(65 + n);
  return {
    for (final (west, east) in spans)
      for (var x = ((west + 180) / width).floor(); x <= ((east + 180) / width).floor(); x++)
        for (var y = ((south + 90) / height).floor(); y <= ((north + 90) / height).floor(); y++)
          if (scale == NativeOverlayCell.field)
            letter(x) + letter(y)
          else
            () {
              final (lon, lat) = (x * width, y * height);
              final field = letter(lon ~/ 20) + letter(lat ~/ 10);
              final (lonDigit, latDigit) = ((lon % 20) ~/ 2, lat % 10);
              return scale == NativeOverlayCell.square ? '$field$lonDigit$latDigit' : '$field$lonDigit$latDigit-${lonDigit + 1}${latDigit + 1}';
            }(),
  }.toList();
}

/// A bundle's text; anything but a 200 throws. services.ham2k.net answers a
/// cell with nothing in it (ocean, a country no dataset covers) with an empty
/// collection, so a 4xx is a refusal (a firewall, a rate limit, a proxy),
/// never an empty cell.
typedef NativeOverlayFetch = Future<String> Function(String url);

Future<String> _fetch(String url) async {
  final response = await http.get(Uri.parse(url), headers: {'User-Agent': await ham2kUserAgent()}).timeout(const Duration(seconds: 30));
  if (response.statusCode != 200) throw http.ClientException('HTTP ${response.statusCode}', Uri.parse(url));
  return response.body;
}

/// Each bundle's fetch, by URL, the most recently used: a pan back over a
/// cell asks nothing new. A failed one is reported and dropped, so the next
/// move asks again.
class NativeOverlayBundles {
  final NativeOverlayFetch _fetchText;
  final _fetches = <String, Future<List<Object?>>>{};

  NativeOverlayBundles({NativeOverlayFetch? fetch}) : _fetchText = fetch ?? _fetch;

  /// The features of each of [urls], in order. All of them are kept, past
  /// [nativeBundlesKept] if need be: a view holding more cells than that
  /// would otherwise drop its own first ones, and fetch them again on every
  /// stop.
  Future<List<List<Object?>>> features(List<String> urls) {
    final fetching = [for (final url in urls) _fetches.remove(url) ?? _start(url)];
    for (final (i, url) in urls.indexed) {
      _fetches[url] = fetching[i];
    }
    while (_fetches.length > max(nativeBundlesKept, urls.length)) {
      _fetches.remove(_fetches.keys.first);
    }
    return Future.wait(fetching);
  }

  Future<List<Object?>> _start(String url) {
    final done = Completer<List<Object?>>();
    unawaited(() async {
      try {
        // Through a future even when it throws at once, so the catch below
        // finds this fetch already in the cache to drop.
        final text = await Future.sync(() => _fetchText(url));
        done.complete(((jsonDecode(text) as Map<String, Object?>)['features'] as List<Object?>?) ?? const []);
      } catch (error, stack) {
        // Only its own entry: dropped while it ran and asked for again, the
        // cell holds a newer fetch.
        if (identical(_fetches[url], done.future)) _fetches.remove(url)?.ignore();
        MapErrorReporter.report(backend: 'native', kind: 'overlay-failed', message: '$url: $error', stack: stack);
        done.complete(const []);
      }
    }());
    return done.future;
  }
}

/// The overlays' layers, for a style whose boundaries come from [vector]
/// (null for one that has none) and whose labels use [font]. [dark] is
/// whether what lies under the lines and labels is dark-toned.
List<(Map<String, Object?>, {String? below})> nativeOverlayLayers(
  MapOverlays overlays, {
  required bool dark,
  required String? vector,
  required List<String> font,
  required String? labels,
  required String? host,
}) {
  final line = dark ? '#c4a1ff' : '#7e22ce';
  final halo = dark ? '#1c1c22' : '#ffffff';
  String visibility(bool on) => on ? 'visible' : 'none';
  final boundaries = visibility(overlays.boundaries);
  List<Object> zoomed(List<num> stops) => [
    'interpolate',
    ['linear'],
    ['zoom'],
    ...stops,
  ];
  final level = ['get', 'admin_level'];
  Map<String, Object?> boundary(String id, List<Object> filter, List<num> width, double minzoom, {bool dashed = false}) => {
    'id': id,
    'type': 'line',
    'source': vector,
    'source-layer': 'boundary',
    'minzoom': minzoom,
    'filter': [
      'all',
      ...filter,
      [
        '!=',
        ['get', 'maritime'],
        1,
      ],
      [
        '!=',
        ['get', 'disputed'],
        1,
      ],
    ],
    'layout': {'line-join': 'round', 'visibility': boundaries},
    'paint': {
      'line-color': line,
      'line-width': zoomed(width),
      'line-opacity': 0.8,
      if (dashed) 'line-dasharray': [3, 2],
    },
  };
  List<Object> of(String kind, int level) => [
    'all',
    [
      '==',
      ['get', 'kind'],
      kind,
    ],
    [
      '==',
      ['get', 'level'],
      level,
    ],
  ];
  Map<String, Object?> text(double size) => {
    'visibility': boundaries,
    'text-field': ['get', 'name'],
    'text-font': font,
    'text-size': size,
    'text-max-width': 8,
    'symbol-sort-key': [
      '-',
      0,
      ['get', 'areaKm2'],
    ],
  };
  final labelPaint = {'text-color': line, 'text-halo-color': halo, 'text-halo-width': 1.5, 'text-opacity': 0.85};
  final kind = ['get', 'kind'];
  return [
    if (vector != null) ...[
      (
        boundary(
          'halo-boundary-counties',
          [
            ['>=', level, 5],
            ['<=', level, 6],
          ],
          [9, 1.2, 12, 2.0, 15, 2.6],
          9,
          dashed: true,
        ),
        below: labels,
      ),
      (
        boundary(
          'halo-boundary-states',
          [
            ['>=', level, 3],
            ['<=', level, 4],
          ],
          [3, 0.8, 8, 1.8, 12, 2.6],
          0,
        ),
        below: labels,
      ),
      (
        boundary(
          'halo-boundary-countries',
          [
            ['==', level, 2],
          ],
          [2, 1.6, 6, 2.8, 12, 4.5],
          0,
        ),
        below: labels,
      ),
    ],
    (
      {
        'id': _regionLines,
        'type': 'line',
        'source': _regionsSource,
        'minzoom': 6,
        'maxzoom': 9,
        'filter': of('boundary', 2),
        'layout': {'line-join': 'round', 'visibility': boundaries},
        'paint': {
          'line-color': line,
          'line-width': zoomed([6, 0.6, 9, 1.2]),
          'line-opacity': zoomed([6, 0.5, 9, 0.8]),
          'line-dasharray': [3, 2],
        },
      },
      below: labels,
    ),
    (
      {
        'id': _regionLabels.first,
        'type': 'symbol',
        'source': _regionsSource,
        'minzoom': 3,
        'filter': of('label', 1),
        'layout': {...text(12), 'text-transform': 'uppercase', 'text-letter-spacing': 0.08},
        'paint': labelPaint,
      },
      below: host,
    ),
    (
      {'id': _regionLabels.last, 'type': 'symbol', 'source': _regionsSource, 'minzoom': 7.5, 'filter': of('label', 2), 'layout': text(11), 'paint': labelPaint},
      below: host,
    ),
    for (final tier in _facilityTiers.reversed)
      (
        {
          'id': _facilityLayer(tier),
          'type': 'symbol',
          'source': _facilitiesSource,
          'minzoom': tier,
          'filter': [
            'in',
            kind,
            [
              'literal',
              [
                for (final (name, _, at) in _facilityKinds)
                  if (at == tier) name,
              ],
            ],
          ],
          'layout': {
            'visibility': visibility(overlays.facilities),
            'icon-image': [
              'match',
              kind,
              for (final (name, _, _) in _facilityKinds) ...[name, _facilityImage(name)],
              _facilityImage(_facilityKinds.first.$1),
            ],
            'text-field': [
              'coalesce',
              ['get', 'name'],
              '',
            ],
            'text-font': font,
            'text-size': 11,
            'text-offset': [0, 1.1],
            'text-anchor': 'top',
            'text-optional': true,
            'text-max-width': 8,
          },
          'paint': {'text-halo-width': 1.2, 'text-color': dark ? '#e8e8e8' : '#3a3a3a', 'text-halo-color': halo},
        },
        below: host,
      ),
  ];
}

/// The overlays on a native map's style: [attach] each style once HaLo's own
/// layers are on it, [set] what the host lays over the map, and [moved]
/// where the camera came to rest.
class NativeMapOverlays {
  /// Called before each change that reaches the map, which a snapshot waits
  /// for to draw.
  final VoidCallback onChange;
  final NativeOverlayBundles _bundles;

  NativeMapOverlays({required this.onChange, NativeOverlayFetch? fetch}) : _bundles = NativeOverlayBundles(fetch: fetch);

  ml.StyleController? _style;
  MapOverlays _overlays = MapOverlays.none;
  bool _dark = false;
  NativeOverlayView? _view;
  double _zoom = 0;

  /// The features last read for each bundled overlay, so a new style puts
  /// them straight back rather than waiting for the camera to move.
  List<Object?> _regions = const [];
  List<Object?> _facilities = const [];
  int _regionsRequest = 0;
  int _facilitiesRequest = 0;

  /// The facility icons on the style attached, so a pass adds only the ones
  /// it lacks: one that failed is tried again by the next.
  final _images = <String>{};

  /// The pass running, and whether anything changed since it started.
  Future<void>? _pass;

  /// The pass bringing the style in line, which a snapshot waits for.
  Future<void>? get pass => _pass;
  bool _again = false;

  bool get _darkUnder => _dark || _overlays.imagery;

  void attach(ml.StyleController style) {
    _style = style;
    _images.clear();
    unawaited(_apply());
  }

  void detach() => _style = null;

  void dispose() {
    _style = null;
    _regionsRequest++;
    _facilitiesRequest++;
  }

  void set(MapOverlays? overlays, {required bool dark}) {
    final next = overlays ?? MapOverlays.none;
    if (next == _overlays && dark == _dark) return;
    _overlays = next;
    _dark = dark;
    unawaited(_apply());
    _refresh();
  }

  /// Called at each camera stop and each idle, so only a view that changed
  /// asks again: an answer's upload sets the map busy and then idle.
  void moved(NativeOverlayView view, double zoom) {
    if (view == _view && zoom == _zoom) return;
    _view = view;
    _zoom = zoom;
    _refresh();
  }

  /// Asks again for the view in hand: back online, the bundles that failed
  /// are fetched.
  void refetch() => _refresh();

  /// Brings the style in line with the overlays, one pass at a time, the
  /// latest overlays winning.
  Future<void> _apply() {
    if (_pass case final pass?) {
      _again = true;
      return pass;
    }
    return _pass = _run().whenComplete(() {
      _pass = null;
      if (_again) unawaited(_apply());
    });
  }

  Future<void> _run() async {
    do {
      _again = false;
      final style = _style;
      if (style == null) return;
      try {
        await _send(style);
      } catch (error, stack) {
        // As the GL script reports its own; a style taken down mid-pass has
        // the next style's pass.
        if (identical(style, _style)) MapErrorReporter.report(backend: 'native', kind: 'overlay-update', message: '$error', stack: stack);
      }
    } while (_again);
  }

  Future<void> _send(ml.StyleController style) async {
    // A map that has never shown an overlay (the Map tab's) is spared the
    // sources, the icons and the hidden layers.
    if (_overlays.isEmpty && style.sources[_regionsSource] == null && style.layers[_imagerySource] == null) return;
    onChange();
    bool current() => identical(style, _style);
    final labels = _firstBasemapLabel(style);
    // Under HaLo's own layers, the first of which is the dashed shapes'.
    final host = style.layers['halo-shapes-dashed']?.id;
    // Each piece on its own: one that failed is added by the next pass
    // rather than leaving the rest missing for as long as the style lasts.
    for (final id in [_regionsSource, _facilitiesSource]) {
      if (style.sources[id] != null) continue;
      final features = _features(id);
      await style.sources.add(ml.GeoJsonSource.data(id: id, data: .json(_collection(features))));
      if (!current()) return;
      // Bundles that landed while it was being added found no source to
      // take them.
      if (!identical(_features(id), features)) await _sendData(id, _features(id));
      if (!current()) return;
    }
    for (final (name, icon, _) in _facilityKinds) {
      final id = _facilityImage(name);
      if (_images.contains(id)) continue;
      try {
        await style.addImageFromCanvas(id: id, width: 22, height: 22, painter: (canvas) => _paintFacility(canvas, icon));
        if (!current()) return;
        _images.add(id);
      } catch (error, stack) {
        if (current()) MapErrorReporter.report(backend: 'native', kind: 'overlay-update', message: 'could not register $id: $error', stack: stack);
      }
    }
    await _sendImagery(style, below: _imageryBelow(style, labels: labels));
    if (!current()) return;
    final vector =
        style.layers
                .map((layer) => layer.toJson())
                .where((json) => json['source-layer'] == 'boundary' && !'${json['id']}'.startsWith('halo-'))
                .firstOrNull?['source']
            as String?;
    for (final (json, :below) in nativeOverlayLayers(_overlays, dark: _darkUnder, vector: vector, font: _styleFont(style), labels: labels, host: host)) {
      final layer = ml.StyleLayer.fromJson(json);
      if (style.layers[layer.id] case final shown?) {
        shown.updateFrom(layer);
      } else {
        await style.layers.add(layer, belowLayerId: below);
        if (!current()) return;
      }
    }
    // The basemap's own boundary lines step aside for the bold ones.
    for (final layer in style.layers) {
      if (layer.id.startsWith('halo-') || layer.toJson()['source-layer'] != 'boundary') continue;
      if (layer.visible == _overlays.boundaries) layer.visible = !_overlays.boundaries;
    }
  }

  Future<void> _sendImagery(ml.StyleController style, {required String? below}) async {
    final shown = style.layers[_imagerySource] != null;
    if (shown == _overlays.imagery) return;
    if (!_overlays.imagery) {
      await style.layers.remove(_imagerySource);
      await style.sources.remove(_imagerySource);
      return;
    }
    // One a pass that failed left without its layer.
    await style.sources.remove(_imagerySource);
    await style.sources.add(ml.RasterSourceTiles(id: _imagerySource, tiles: const [esriImageryTiles], tileSize: 256, maxZoom: esriImageryMaxZoom.toDouble()));
    if (!identical(style, _style)) return;
    await style.layers.add(ml.StyleLayer.fromJson({'id': _imagerySource, 'type': 'raster', 'source': _imagerySource}), belowLayerId: below);
  }

  /// The bundles for the cells in view, for each overlay that is on and
  /// close enough in to draw; latest-wins, so a slow answer for a view
  /// already left never lands over the current one.
  void _refresh() {
    final view = _view;
    if (view == null) return;
    // An overlay off or zoomed past drops its pending answer too: it would
    // replace the features a new style is seeded with.
    if (!_overlays.boundaries || _zoom < 3) _regionsRequest++;
    if (!_overlays.facilities || _zoom < _facilityTiers.first) _facilitiesRequest++;
    if (_overlays.boundaries && _zoom >= 3) {
      final request = ++_regionsRequest;
      final cells = nativeOverlayCells(view, _zoom < 6 ? NativeOverlayCell.field : NativeOverlayCell.block);
      unawaited(
        _bundles.features([for (final cell in cells) '$mapRegionsBundles$cell.geojson']).then((all) async {
          if (request != _regionsRequest) return;
          _regions = [for (final features in all) ...features];
          await _sendData(_regionsSource, _regions);
        }),
      );
    }
    if (_overlays.facilities && _zoom >= _facilityTiers.first) {
      final request = ++_facilitiesRequest;
      final cells = nativeOverlayCells(view, NativeOverlayCell.square);
      unawaited(
        _bundles.features([for (final cell in cells) '$mapFacilitiesBundles$cell.geojson']).then((all) async {
          if (request != _facilitiesRequest) return;
          _facilities = [for (final features in all) ...features];
          await _sendData(_facilitiesSource, _facilities);
        }),
      );
    }
  }

  List<Object?> _features(String source) => source == _regionsSource ? _regions : _facilities;

  Future<void> _sendData(String source, List<Object?> features) async {
    final style = _style;
    if (style == null || style.sources[source] == null) return;
    onChange();
    try {
      await style.sources.updateGeoJsonData(source, .json(_collection(features)));
    } catch (error, stack) {
      if (identical(style, _style)) MapErrorReporter.report(backend: 'native', kind: 'overlay-data', message: '$source: $error', stack: stack);
    }
  }

  static Map<String, Object?> _collection(List<Object?> features) => {'type': 'FeatureCollection', 'features': features};

  /// The basemap's own first label layer: imagery and boundary lines go
  /// under it, so place names stay legible over a photo.
  static String? _firstBasemapLabel(ml.StyleController style) =>
      style.layers.where((layer) => layer.type == 'symbol' && !layer.id.startsWith('halo-')).firstOrNull?.id;

  /// Under the bold boundary lines, the grayline and the labels, whichever
  /// comes first: added after them, the photo would cover them.
  static String? _imageryBelow(ml.StyleController style, {required String? labels}) => style.layers
      .where((layer) => _boundaryLayers.contains(layer.id) || layer.id == _regionLines || layer.id.startsWith('halo-grayline') || layer.id == labels)
      .firstOrNull
      ?.id;

  /// A label font the basemap's glyph server has: each provider names its
  /// own, and a font it lacks draws no text at all.
  static List<String> _styleFont(ml.StyleController style) {
    for (final layer in style.layers) {
      if (layer.type != 'symbol') continue;
      final font = (layer.toJson()['layout'] as Map<String, Object?>?)?['text-font'];
      if (font is List && font.isNotEmpty && font.every((name) => name is String)) return font.cast<String>();
    }
    return const ['Noto Sans Regular'];
  }

  /// A facility's icon in the GL map's disc.
  static void _paintFacility(Canvas canvas, IconData icon) {
    const center = Offset(11, 11);
    canvas
      ..drawCircle(center, 10.25, Paint()..color = const Color(0xFFFFFFFF))
      ..drawCircle(
        center,
        10.25,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = const Color(0xFF9E9E9E),
      );
    final glyph = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(icon.codePoint),
        style: TextStyle(fontFamily: icon.fontFamily, package: icon.fontPackage, fontSize: 14, height: 1, color: const Color(0xFF725A50)),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    glyph.paint(canvas, center - Offset(glyph.width / 2, glyph.height / 2));
    glyph.dispose();
  }
}
