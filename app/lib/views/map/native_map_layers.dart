// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The native map's own layers and the data they draw (native_map_view.dart),
// as style JSON for MapLibre Native. The same layers, paint and properties as
// the GL scripts' (map_gl_layers_script.dart, and setMarkers and
// applyOpacities in map_gl_script.dart), which are a const JS string this
// side can't read: a change to one is a change to the other.

import 'map_marker_data.dart';
import 'native_map_images.dart' show nativePillImageId;
import 'native_map_spread.dart' show nativeSpreadFromZoom;

const nativeShapesSource = 'halo-shapes';
const nativeLinesSource = 'halo-lines';
const nativeMarkersSource = 'halo-markers';

/// The glyph markers (a reference's program icon, the location pin, the GPS
/// dot), each drawn from its own image.
const nativeIconsSource = 'halo-marker-icons';

/// The log's Show Callsigns pills, and the current QSO's apart from them: a
/// keystroke moves only that one, and a source re-tiles whole when it changes.
const nativePillsSource = 'halo-marker-pills';
const nativePillsHighlightSource = 'halo-marker-pills-highlight';

/// A spread marker's own point (native_map_spread.dart): a line from there to
/// the marker, and a dot on it.
const nativeLeadersSource = 'halo-leaders';

/// The layers a tap or a hover finds a marker in, topmost first.
const nativeMarkerLayers = ['halo-marker-icons', 'halo-marker-pills-highlight', 'halo-markers-highlight', 'halo-markers', 'halo-marker-pills'];

const _dashedOpacity = 0.8;
const _fillOpacity = 0.18;
const _edgeOpacity = 0.9;

const _color = [
  'coalesce',
  ['get', 'color'],
  '#000000',
];

/// What the layers' paint depends on beyond their data: whether a marker is
/// highlighted (every other marker and line then steps back, see
/// [mapDimmedOpacity]), the lines' shared opacity (see [mapLinesPayload]),
/// what fades in with the zoom, and the marker brought forward.
typedef NativeMapPaint = ({bool highlighted, double linesOpacity, MapZoomFades? fades, MapMarkerFocus? focus});

/// Every marker shrinks as the map zooms out ([mapMarkerSmallAtZoom]): a zoom
/// expression, so the size follows a pinch frame by frame.
Object _scaledWithZoom(Object size) => [
  'interpolate',
  ['linear'],
  ['zoom'],
  mapMarkerSmallAtZoom,
  size is num ? size * mapMarkerSmallScale : ['*', size, mapMarkerSmallScale],
  mapMarkerFullAtZoom,
  size,
];

Object _fading(MapZoomFade? band, double full) => band == null
    ? full
    : [
        'interpolate',
        ['linear'],
        ['zoom'],
        band.from,
        0,
        band.to,
        full,
      ];

/// The layers, bottom to top: shapes first, so an area never paints over the
/// lines and dots inside it, and the highlighted QSO's line and dot over
/// everything else.
List<Map<String, Object?>> nativeMapLayers(NativeMapPaint paint) {
  final highlighted = paint.highlighted;
  // A steady marker keeps its full strength (MapMarkerData.dimsBehindHighlight).
  final Object dimming = highlighted
      ? [
          'case',
          [
            '==',
            ['get', 'steady'],
            true,
          ],
          1,
          mapDimmedOpacity,
        ]
      : 1;
  // As the GL script's setFocus: the markers around the focused one keep
  // their strength, and the rest step back.
  final focus = paint.focus;
  final Object strength = focus == null
      ? dimming
      : [
          '*',
          dimming,
          [
            'case',
            [
              'in',
              ['get', 'id'],
              ['literal', focus.steady.toList()],
            ],
            1,
            focus.othersOpacity,
          ],
        ];
  // The focused marker over the others, by sort key rather than by moving it
  // to the end of the data, which would be a whole new set.
  final Object? focusFirst = focus == null
      ? null
      : [
          'case',
          [
            '==',
            ['get', 'id'],
            focus.id,
          ],
          1,
          0,
        ];
  // The strength goes inside the interpolate: a zoom expression has to be
  // the outermost one.
  final markerFade = paint.fades?.markers;
  final Object markerOpacity = markerFade == null
      ? strength
      : [
          'interpolate',
          ['linear'],
          ['zoom'],
          markerFade.from,
          [
            'case',
            [
              '==',
              ['get', 'fades'],
              true,
            ],
            0,
            strength,
          ],
          markerFade.to,
          strength,
        ];
  Map<String, Object?> line(String id, {required bool highlight, required double width, required double opacity}) => {
    'id': id,
    'type': 'line',
    'source': nativeLinesSource,
    'filter': [
      highlight ? '==' : '!=',
      ['get', 'highlight'],
      true,
    ],
    'paint': {'line-color': _color, 'line-width': width, 'line-opacity': opacity},
  };
  Map<String, Object?> circles(String id, {required bool highlight, required Object opacity}) => {
    'id': id,
    'type': 'circle',
    'source': nativeMarkersSource,
    'filter': [
      highlight ? '==' : '!=',
      ['get', 'highlight'],
      true,
    ],
    'layout': {'circle-sort-key': ?focusFirst},
    'paint': {
      'circle-radius': _scaledWithZoom(['get', 'radius']),
      'circle-color': _color,
      'circle-stroke-width': _scaledWithZoom(['get', 'strokeWidth']),
      'circle-stroke-color': ['get', 'strokeColor'],
      'circle-opacity': opacity,
      'circle-stroke-opacity': opacity,
    },
  };
  // Every symbol drawn, however crowded: a collision-placed one would take
  // its contact off the map. In the host's order, not the screen's.
  Map<String, Object?> symbols(String id, String source, {required Object size, required Object opacity}) => {
    'id': id,
    'type': 'symbol',
    'source': source,
    'layout': {
      'icon-image': ['get', 'image'],
      'icon-size': size,
      'icon-allow-overlap': true,
      'icon-ignore-placement': true,
      'symbol-z-order': 'source',
      'symbol-sort-key': ?focusFirst,
    },
    'paint': {'icon-opacity': opacity},
  };
  // A pill shrinks less than a dot (mapPillSmallScale): a call drawn at half
  // size is no longer one anyone can read.
  const pillSize = [
    'interpolate',
    ['linear'],
    ['zoom'],
    mapMarkerSmallAtZoom,
    mapPillSmallScale,
    mapMarkerFullAtZoom,
    1,
  ];
  return [
    // A suggestion's edge, dotted: round caps on zero-length dashes, in its
    // own layer under every solid one, since line-dasharray cannot be set
    // per feature.
    {
      'id': 'halo-shapes-dashed',
      'type': 'line',
      'source': nativeShapesSource,
      'filter': [
        '==',
        ['get', 'dashed'],
        true,
      ],
      'layout': {'line-cap': 'round'},
      'paint': {
        'line-color': _color,
        'line-width': 1.25,
        'line-opacity': _fading(paint.fades?.dashedShapes, _dashedOpacity),
        'line-dasharray': [0, 2],
      },
    },
    // Polygons only, so a trail or river is never closed into an area.
    {
      'id': 'halo-shapes-fill',
      'type': 'fill',
      'source': nativeShapesSource,
      'filter': [
        'all',
        [
          '==',
          ['geometry-type'],
          'Polygon',
        ],
        [
          '!=',
          ['get', 'dashed'],
          true,
        ],
      ],
      'paint': {'fill-color': _color, 'fill-opacity': _fading(paint.fades?.solidShapes, _fillOpacity)},
    },
    {
      'id': 'halo-shapes-outline',
      'type': 'line',
      'source': nativeShapesSource,
      'filter': [
        '!=',
        ['get', 'dashed'],
        true,
      ],
      'paint': {'line-color': _color, 'line-width': 2, 'line-opacity': _fading(paint.fades?.solidShapes, _edgeOpacity)},
    },
    line('halo-lines', highlight: false, width: 1.5, opacity: paint.linesOpacity * (highlighted ? mapDimmedOpacity : 1)),
    // Under every marker, so a spread marker covers the end of its own line.
    ..._leaderLayers,
    // Under the dots, so a QTH is never buried under the contacts' pills.
    symbols('halo-marker-pills', nativePillsSource, size: pillSize, opacity: markerOpacity),
    circles('halo-markers', highlight: false, opacity: markerOpacity),
    line('halo-lines-highlight', highlight: true, width: 6, opacity: paint.linesOpacity),
    circles('halo-markers-highlight', highlight: true, opacity: 1),
    symbols('halo-marker-pills-highlight', nativePillsHighlightSource, size: pillSize, opacity: 1),
    // Last, so a glyph is never buried under a plain dot on its spot.
    symbols('halo-marker-icons', nativeIconsSource, size: _scaledWithZoom(1), opacity: markerOpacity),
  ];
}

/// Shown as the markers part, from the zoom they start to.
const _leaderShowing = [
  'interpolate',
  ['linear'],
  ['zoom'],
  nativeSpreadFromZoom,
  0,
  nativeSpreadFromZoom + 0.5,
  0.9,
];

const _leaderLayers = [
  {
    'id': 'halo-leader-lines',
    'type': 'line',
    'source': nativeLeadersSource,
    'filter': [
      '==',
      ['geometry-type'],
      'LineString',
    ],
    'layout': {'line-cap': 'round'},
    'paint': {
      'line-color': [
        'coalesce',
        ['get', 'color'],
        '#000000',
      ],
      'line-width': 3,
      'line-opacity': _leaderShowing,
    },
  },
  {
    'id': 'halo-leader-dots',
    'type': 'circle',
    'source': nativeLeadersSource,
    'filter': [
      '==',
      ['geometry-type'],
      'Point',
    ],
    'paint': {
      // With the stroke, native_map_spread.dart's _dot across from the centre.
      'circle-radius': 3.5,
      'circle-color': [
        'coalesce',
        ['get', 'color'],
        '#000000',
      ],
      'circle-stroke-width': 1,
      'circle-stroke-color': [
        'coalesce',
        ['get', 'strokeColor'],
        '#ffffff',
      ],
      'circle-opacity': _leaderShowing,
      'circle-stroke-opacity': _leaderShowing,
    },
  },
];

/// The markers, each in the source of the layer that draws it: a glyph's
/// marker as its image when [registered] says the map has it, a marker with
/// a label colour as its pill (see [nativePillImageId]) likewise, and the
/// rest, or a glyph or pill the map has no image for, as a dot. Each where
/// [placed] says it is drawn, when spreading moved it off its own point.
({Map<String, Object?> dots, Map<String, Object?> icons, Map<String, Object?> pills, Map<String, Object?> highlightPills}) nativeMarkerSources(
  List<MapMarkerData> markers, {
  required bool Function(String imageId) registered,
  required double pillRatio,
  (double, double)? Function(String id)? placed,
}) {
  final dots = <Map<String, Object?>>[];
  final icons = <Map<String, Object?>>[];
  final pills = <Map<String, Object?>>[];
  final highlightPills = <Map<String, Object?>>[];
  for (final marker in markers) {
    final (lon, lat) = placed?.call(marker.id) ?? (marker.longitude, marker.latitude);
    final geometry = {
      'type': 'Point',
      'coordinates': [lon, lat],
    };
    final glyph = marker.glyph?.image;
    if (glyph != null && registered(glyph.id)) {
      icons.add({
        'type': 'Feature',
        'geometry': geometry,
        'properties': {'id': marker.id, 'steady': !marker.dimsBehindHighlight, 'fades': marker.fadesWithZoom, 'image': glyph.id},
      });
      continue;
    }
    if (marker.labelColor != null && registered(nativePillImageId(marker, pillRatio))) {
      (marker.highlight ? highlightPills : pills).add({
        'type': 'Feature',
        'geometry': geometry,
        'properties': {
          'id': marker.id,
          'steady': !marker.dimsBehindHighlight,
          'highlight': marker.highlight,
          'fades': marker.fadesWithZoom,
          'image': nativePillImageId(marker, pillRatio),
        },
      });
      continue;
    }
    dots.add(_markerFeature(marker, geometry));
  }
  Map<String, Object?> collection(List<Map<String, Object?>> features) => {'type': 'FeatureCollection', 'features': features};
  return (dots: collection(dots), icons: collection(icons), pills: collection(pills), highlightPills: collection(highlightPills));
}

/// A marker as the circle layers draw it. Sizes are outer diameters, and the
/// stroke goes outward from the radius, so the radius makes room for it. A
/// marker that wanted a glyph keeps the glyph's diameter: at the plain size
/// it would look like a suggestion dot of the same colour.
Map<String, Object?> _markerFeature(MapMarkerData marker, Map<String, Object?> geometry) {
  final image = marker.glyph?.image;
  final glyphSize = image == null ? 0.0 : image.width / image.pixelRatio;
  final qth = marker.kind == MapMarkerKind.qth;
  final size = glyphSize > 0 ? glyphSize : (qth ? 12.0 : 14 * marker.sizeFactor);
  final strokeWidth = marker.strokeWidth ?? (glyphSize > 0 || qth ? 2.0 : 1.5);
  return {
    'type': 'Feature',
    'id': marker.id,
    'geometry': geometry,
    'properties': {
      'id': marker.id,
      'steady': !marker.dimsBehindHighlight,
      'highlight': marker.highlight,
      'fades': marker.fadesWithZoom,
      'color': mapColorToHex(marker.color),
      'radius': (size / 2 - strokeWidth).clamp(1.0, double.infinity),
      'strokeWidth': strokeWidth,
      'strokeColor': mapColorToHex(marker.strokeColor),
    },
  };
}

Map<String, Object?> nativeLinesJson(List<MapLineData> lines) => {'type': 'FeatureCollection', 'features': mapLinesPayload(lines)['features']};

Map<String, Object?> nativeShapesJson(List<MapShapeData> shapes) => {'type': 'FeatureCollection', 'features': mapShapesPayload(shapes)['features']};

/// The lines' shared opacity, which [mapLinesPayload] carries apart from
/// their colours.
double nativeLinesOpacity(List<MapLineData> lines) => (mapLinesPayload(lines)['opacity'] as num).toDouble();

/// Light on the globe from the top left: a highlight there, falling off into
/// a shadow at the bottom right, so the sphere reads as a ball in space, and
/// a glow around it, as if backlit. The engine draws it under the symbol
/// layers, so labels keep their contrast. Lengths are in radii of the globe's
/// disc; the shadow eases in from `shadow-start` to `radius`, and the glow
/// fades out over `glow-width` past the edge. The polar grayline, drawn over
/// it, applies it to its own color (native_map_grayline.dart).
const nativeGlobeShading = <String, Object?>{
  'center': [-0.45, -0.45],
  'radius': 1.6,
  'highlight-opacity': 0.35,
  'highlight-end': 0.4,
  'shadow-opacity': 0.6,
  'shadow-start': 0.7,
  'glow-color': [0.75, 0.85, 1.0],
  'glow-opacity': 0.5,
  'glow-width': 0.15,
};
