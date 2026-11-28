// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The native map's own layers and the data they draw (native_map_view.dart),
// as style JSON for MapLibre Native. The same layers, paint and properties as
// the GL scripts' (map_gl_layers_script.dart, and setMarkers and
// applyOpacities in map_gl_script.dart), which are a const JS string this
// side can't read: a change to one is a change to the other.

import 'map_marker_data.dart';

const nativeShapesSource = 'halo-shapes';
const nativeLinesSource = 'halo-lines';
const nativeMarkersSource = 'halo-markers';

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
/// and what fades in with the zoom.
typedef NativeMapPaint = ({bool highlighted, double linesOpacity, MapZoomFades? fades});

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
  final Object strength = highlighted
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
    'paint': {
      'circle-radius': _scaledWithZoom(['get', 'radius']),
      'circle-color': _color,
      'circle-stroke-width': _scaledWithZoom(['get', 'strokeWidth']),
      'circle-stroke-color': ['get', 'strokeColor'],
      'circle-opacity': opacity,
      'circle-stroke-opacity': opacity,
    },
  };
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
    circles('halo-markers', highlight: false, opacity: markerOpacity),
    line('halo-lines-highlight', highlight: true, width: 6, opacity: paint.linesOpacity),
    circles('halo-markers-highlight', highlight: true, opacity: 1),
  ];
}

/// The markers as the circle layers draw them. Sizes are outer diameters,
/// and the stroke goes outward from the radius, so the radius makes room for
/// it. A marker with a glyph keeps the glyph's diameter: at the plain size it
/// would look like a suggestion dot of the same colour.
Map<String, Object?> nativeMarkersJson(List<MapMarkerData> markers) => {
  'type': 'FeatureCollection',
  'features': [for (final marker in markers) _markerFeature(marker)],
};

Map<String, Object?> _markerFeature(MapMarkerData marker) {
  final image = marker.glyph?.image;
  final glyphSize = image == null ? 0.0 : image.width / image.pixelRatio;
  final qth = marker.kind == MapMarkerKind.qth;
  final size = glyphSize > 0 ? glyphSize : (qth ? 12.0 : 14 * marker.sizeFactor);
  final strokeWidth = marker.strokeWidth ?? (glyphSize > 0 || qth ? 2.0 : 1.5);
  return {
    'type': 'Feature',
    'id': marker.id,
    'geometry': {
      'type': 'Point',
      'coordinates': [marker.longitude, marker.latitude],
    },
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
