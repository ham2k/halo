// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Map tab backend for platforms with no webview to run MapLibre GL JS
// in: OpenStreetMap raster tiles via flutter_map (see map_panel.dart's
// facade routing). Has no globe — flutter_map is a 2D tile compositor, not
// a 3D renderer.
//
// QSOs are band-colored circles, or pills with their calls, the QTH a black
// circle, connected by great-circle polylines (pre-densified by the facade);
// tapping a marker opens a callout with the QSO's details, tapping anywhere
// else closes it.

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart'; // ignore: deprecated_member_use -- HALO-952 material_ui migration
import 'package:flutter_map/flutter_map.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:latlong2/latlong.dart';
import 'package:halo_core/halo_core.dart' show GridLocation;

import '../../services/connectivity_service.dart';
import '../../services/error_policy.dart' show ErrorPolicy;
import '../../services/map_error_reporter.dart';
import 'map_marker_data.dart';
import 'map_grayline.dart';
import 'map_overlays.dart';
import 'map_popup.dart';
import 'map_zoom_controller.dart';

class OsmMapView extends StatefulWidget {
  final List<MapMarkerData> markers;
  final List<MapLineData> lines;

  /// Reference footprints — a SOTA activation zone and the like — filled
  /// under everything else. See map_marker_data.dart's MapShapeData.
  final List<MapShapeData> shapes;
  final bool isDark;
  final MapZoomController? zoomController;

  /// When set, a marker tap reports here instead of opening the built-in
  /// [MapPopupCard] callout — mirrors the GL backends' `notifyClicks`. Null
  /// for the QSO map, which keeps its own callout.
  final ValueChanged<String>? onMarkerTap;

  /// Where the camera came to rest — its centre, its zoom on the GL
  /// backends' scale (512-pixel tiles) whatever the backend, see
  /// [MapZoomController.glZoomOf], and the box it shows. Reported after every
  /// move.
  final ValueChanged<MapCameraSettled>? onCameraChanged;

  /// A tap that landed on no marker, at the map point it landed on — for a
  /// host that decides what else is there (the Activities map's outlines).
  /// Only reported alongside [onMarkerTap]: the QSO map keeps its own popup.
  final ValueChanged<GridLocation>? onMapTap;

  /// What this map fades in as it closes in — see [MapZoomFades].
  final MapZoomFades? zoomFades;

  /// Makes this a picture of the map rather than a map to explore — see
  /// [MapFrame]. Unlike the GL backends' this does not lay the map out at the
  /// frame's size: the caller puts it in a box of that size, since scaling a
  /// Flutter map is Flutter's job. Read once, when the map is first built.
  final MapFrame? frame;

  /// What this map lays over its basemap — of [MapOverlays], only the
  /// imagery: the boundaries and facilities are drawn by the GL script alone.
  final MapOverlays? overlays;

  /// See MapboxWebviewMapView's field of the same name.
  final DateTime? graylineAt;

  /// The marker brought forward over the rest, and what steps back behind
  /// it — see [MapMarkerFocus].
  final MapMarkerFocus? focus;

  const OsmMapView({
    super.key,
    required this.markers,
    this.lines = const [],
    this.shapes = const [],
    required this.isDark,
    this.zoomController,
    this.onMarkerTap,
    this.onCameraChanged,
    this.onMapTap,
    this.zoomFades,
    this.frame,
    this.overlays,
    this.graylineAt,
    this.focus,
  });

  /// How long the online edge waits before tiles that failed are reset. Like
  /// the GL backends' reload (map_gl_script.dart): the edge can arrive the
  /// moment an interface does, before DNS answers, and a reset into that gap
  /// fails every tile again with no second edge coming.
  static const backOnlineDelay = Duration(seconds: 2);

  @override
  State<OsmMapView> createState() => _OsmMapViewState();
}

class _OsmMapViewState extends State<OsmMapView> {
  final _mapController = MapController();

  /// Coming back online refetches the tiles, when one went unanswered since
  /// the last time: flutter_map keeps a failed tile as failed, so a map that lost
  /// coverage stays grey where it did. A map with nothing failed is left
  /// alone — a reset drops every tile before reloading, and a healthy map
  /// would flash grey on every connectivity flap.
  final _reset = StreamController<void>.broadcast();
  StreamSubscription<bool>? _offlineChanges;
  Timer? _resetTimer;
  bool _tileFailed = false;
  Timer? _replayFit;
  String? _selectedMarkerId;

  @override
  void initState() {
    super.initState();
    _offlineChanges = ConnectivityService.offlineChanges.listen((offline) {
      _resetTimer?.cancel();
      if (offline) return;
      _resetTimer = Timer(OsmMapView.backOnlineDelay, () {
        if (!_tileFailed) return;
        _tileFailed = false;
        _reset.add(null);
      });
    });
    widget.zoomController
      ?..onZoomIn = _zoomIn
      ..onZoomOut = _zoomOut
      ..onMoveTo = _moveTo
      ..onPanTo = _panTo
      ..onFitTo = _fitTo
      ..onRefit = _fitCamera
      ..onCamera = _camera
      ..onResetNorth = _resetNorth;
    if (widget.frame != null) widget.zoomController?.onSettled = _settled;
  }

  /// The tile a framed map draws at each place, to say when the picture is
  /// whole — see [_settled]. By place, and the latest: a reset after coming
  /// back online replaces every tile with a new one at the same place, and a
  /// TileImage equals any other at its place, so a set would keep the
  /// disposed ones — never ready — for good.
  final _tiles = <TileCoordinates, TileImage>{};

  Widget _trackTile(BuildContext context, Widget tileWidget, TileImage tile) {
    _tiles[tile.coordinates] = tile;
    return tileWidget;
  }

  /// Once every tile has arrived or failed, and a frame has drawn them: a
  /// picture taken sooner has holes where the network was slow.
  Future<void> _settled() async {
    const step = Duration(milliseconds: 100);
    for (var waited = Duration.zero; waited < mapSnapshotTimeout; waited += step) {
      if (!mounted) break;
      if (_tiles.isNotEmpty && _tiles.values.every((t) => t.readyToDisplay)) {
        await WidgetsBinding.instance.endOfFrame;
        return;
      }
      await Future<void>.delayed(step);
    }
    throw const MapSnapshotException('the map did not finish loading');
  }

  Future<MapCameraView?> _camera() async {
    final camera = _mapController.camera;
    return (
      camera: MapCameraPosition(latitude: camera.center.latitude, longitude: camera.center.longitude, zoom: camera.zoom, bearing: -camera.rotation),
      viewport: camera.nonRotatedSize,
      popup: widget.onMarkerTap == null ? _selectedMarkerId : null,
    );
  }

  void _moveTo(double latitude, double longitude, double zoom) => _mapController.move(LatLng(latitude, longitude), zoom);
  void _panTo(double latitude, double longitude) => _mapController.move(LatLng(latitude, longitude), _mapController.camera.zoom);

  void _fitTo(List<GridLocation> points) {
    if (points.isEmpty) return;
    _mapController.fitCamera(_UnwrappedFit(points));
  }

  void _zoomIn() => _mapController.move(_mapController.camera.center, _mapController.camera.zoom + 1);
  void _zoomOut() => _mapController.move(_mapController.camera.center, _mapController.camera.zoom - 1);
  void _resetNorth() => _mapController.rotate(0);

  @override
  void didUpdateWidget(OsmMapView oldWidget) {
    super.didUpdateWidget(oldWidget);
    _pruneCaches();
    if (!listEquals(oldWidget.markers, widget.markers)) {
      if (!widget.markers.any((m) => m.id == _selectedMarkerId)) _selectedMarkerId = null;
      // Refit only when the BASE markers change (a QSO logged), not on each
      // keystroke's highlight update — otherwise the map pans/zooms out from
      // under the operator as they type a call. A map that keys its fit
      // (MapMarkerData.fitKey) refits when the key changes, and only then.
      final oldFitted = _fitted(oldWidget.markers), newFitted = _fitted(widget.markers);
      final newKey = newFitted.map((m) => m.fitKey).nonNulls.firstOrNull;
      final baseChanged = newKey != null ? newKey != oldFitted.map((m) => m.fitKey).nonNulls.firstOrNull : !listEquals(oldFitted, newFitted);
      // While the camera follows a QSO (MapZoomController.follows), the
      // markers' own fit stands aside, as in the GL script.
      if (baseChanged && widget.frame == null && !(widget.zoomController?.follows ?? false)) _fitCamera();
    }
  }

  /// The markers the camera fits: the base ones, less any a host keeps out of
  /// the fit ([MapMarkerData.fitsCamera]).
  static List<MapMarkerData> _fitted(List<MapMarkerData> markers) => [
    for (final m in markers)
      if (!m.highlight && m.fitsCamera) m,
  ];

  /// [MapZoomController.fitMaxZoom] on flutter_map's own scale.
  static const _fitMaxZoom = MapZoomController.fitMaxZoom + 1;

  /// The GL-scale zoom of the camera [context] is under, for a fade.
  static double _glZoom(BuildContext context) => MapZoomController.glZoomOf(osmZoom: MapCamera.of(context).zoom);

  void _fitCamera() {
    final fitted = _fitted(widget.markers);
    if (fitted.isEmpty) return;
    _mapController.fitCamera(_UnwrappedFit.markers(fitted));
  }

  @override
  void dispose() {
    // Guarded, never a blind null: when the facade swaps backends
    // (a webview probe answering, so OsmMapView gives way to the GL view),
    // Flutter runs the incoming State's initState during the build and this
    // dispose afterwards — so clearing unconditionally would wipe the
    // handlers the live backend has just installed and leave the camera
    // inert for the rest of the session. By `==`, not `identical`: each
    // tear-off of a method is a new object, equal to the one installed but
    // never identical to it, and a handler left behind is called on a dead
    // map by the camera's timers.
    final controller = widget.zoomController;
    if (controller?.onZoomIn == _zoomIn) controller?.onZoomIn = null;
    if (controller?.onZoomOut == _zoomOut) controller?.onZoomOut = null;
    if (controller?.onMoveTo == _moveTo) controller?.onMoveTo = null;
    if (controller?.onPanTo == _panTo) controller?.onPanTo = null;
    if (controller?.onFitTo == _fitTo) controller?.onFitTo = null;
    if (controller?.onRefit == _fitCamera) controller?.onRefit = null;
    if (controller?.onCamera == _camera) controller?.onCamera = null;
    if (controller?.onResetNorth == _resetNorth) controller?.onResetNorth = null;
    if (controller?.onSettled == _settled) controller?.onSettled = null;
    _replayFit?.cancel();
    _offlineChanges?.cancel();
    _resetTimer?.cancel();
    _reset.close();
    _mapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selected = _selectedMarkerId == null || widget.onMarkerTap != null ? null : widget.markers.where((m) => m.id == _selectedMarkerId).firstOrNull;
    final frame = widget.frame?.camera;
    final footprints = _footprintLayers();
    // Wrapped at full strength too, so the highlight coming and going does
    // not remount every base marker under it.
    final baseOpacity = widget.markers.any((m) => m.highlight) ? mapDimmedOpacity : 1.0;
    final focus = widget.focus;
    final focusId = focus?.id;
    // While a focus is set, each of the two base layers below is split in
    // two, the markers it dims under one Opacity of their own — one layer
    // for them all, as the highlight's dimming does, and a focus moving
    // rebuilds no marker.
    bool dimmed(MapMarkerData m) => focus != null && !focus.steady.contains(m.id);
    final othersOpacity = focus?.othersOpacity ?? 1.0;

    return FlutterMap(
      mapController: _mapController,
      options: frame != null
          ? MapOptions(
              initialCenter: LatLng(frame.latitude, frame.longitude),
              initialZoom: frame.zoom,
              // flutter_map turns the map clockwise; a bearing names the
              // direction that ends up at the top.
              initialRotation: -frame.bearing,
              interactionOptions: const InteractionOptions(flags: InteractiveFlag.none),
            )
          : MapOptions(
              // Where a map with nothing to fit opens: the whole world, as the
              // GL map does (its zoom 1, one less than flutter_map's). Unset,
              // flutter_map opens on its own default, a city at street level.
              initialCenter: const LatLng(0, 0),
              initialZoom: 2,
              initialCameraFit: _UnwrappedFit.markers(_fitted(widget.markers)),
              // A QSO framed before this backend came up: the fit above is
              // to the markers. Once the frame is over — flutter_map applies
              // that fit after this callback, in the same frame.
              onMapReady: () {
                if (!(widget.zoomController?.follows ?? false)) return;
                _replayFit = Timer(Duration.zero, () {
                  if (widget.zoomController?.lastFit case final points?) _fitTo(points);
                  if (widget.zoomController?.lastPan case final at?) _panTo(at.latitude, at.longitude);
                });
              },
              onTap: (_, point) {
                setState(() => _selectedMarkerId = null);
                if (widget.onMarkerTap != null) widget.onMapTap?.call(GridLocation(point.latitude, point.longitude));
              },
              // Every event, not just onPositionChanged's: a turn on its own
              // is not a change of position to flutter_map. It has no tilt.
              onMapEvent: (event) => widget.zoomController?.reportOrientation(MapOrientation(bearing: -event.camera.rotation)),
              onPositionChanged: (camera, _) => widget.onCameraChanged?.call((
                camera: MapCameraPosition(
                  latitude: camera.center.latitude,
                  longitude: camera.center.longitude,
                  zoom: MapZoomController.glZoomOf(osmZoom: camera.zoom),
                ),
                bounds: mapViewBounds(
                  south: camera.visibleBounds.south,
                  west: camera.visibleBounds.west,
                  north: camera.visibleBounds.north,
                  east: camera.visibleBounds.east,
                ),
              )),
            ),
      children: [
        TileLayer(
          // CARTO's Dark Matter tiles in dark mode — plain OSM has no dark
          // variant of its own — free and tokenless like the light tiles,
          // but built from OSM data via CARTO rather than OSM's own server,
          // hence the attribution swap below.
          urlTemplate: widget.isDark ? 'https://basemaps.cartocdn.com/dark_all/{z}/{x}/{y}.png' : 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.ham2k.poloNext',
          // A picture is taken once, so its tiles show at full strength the
          // moment they arrive, and say when they have.
          tileDisplay: widget.frame != null ? const TileDisplay.instantaneous() : const TileDisplay.fadeIn(),
          tileBuilder: widget.frame != null ? _trackTile : null,
          reset: _reset.stream,
          // Otherwise a failed tile is swallowed by flutter_map and the pane
          // just shows grey squares with no evidence anywhere. The tile URL
          // is stripped from the message (NetworkImageLoadException embeds
          // it): the reporter dedups by message, and one per-URL variant per
          // tile would burn its whole upload budget on one failure class.
          errorTileCallback: (tile, error, stackTrace) {
            // An answer — a 404, OSM's 429 or 403 — is no better after a reset.
            if (ErrorPolicy.isTransportFailure(error)) _tileFailed = true;
            MapErrorReporter.report(backend: 'osm', kind: 'tile-load', message: '$error'.replaceAll(RegExp(r'https?://\S+'), '<tile url>'), stack: stackTrace);
          },
        ),
        if (widget.overlays?.imagery ?? false)
          TileLayer(
            urlTemplate: esriImageryTiles,
            maxNativeZoom: esriImageryMaxZoom,
            userAgentPackageName: 'com.ham2k.poloNext',
            errorTileCallback: (tile, error, stackTrace) => MapErrorReporter.report(
              backend: 'osm',
              kind: 'imagery-load',
              message: '$error'.replaceAll(RegExp(r'https?://\S+'), '<tile url>'),
              stack: stackTrace,
            ),
          ),
        if (widget.graylineAt case final at?) ..._graylineLayers(at),
        // Base lines, then base markers, then the current QSO's highlight line
        // and marker in layers ABOVE them — flutter_map stacks children in
        // order, so the highlight paints over every base line AND marker.
        if (widget.shapes.any((shape) => shape.dashed)) _fadedWithZoom(footprints.dashed, widget.zoomFades?.dashedShapes),
        _fadedWithZoom(footprints.solid, widget.zoomFades?.solidShapes),
        if (widget.shapes.any((shape) => shape.isLine && !shape.dashed)) _fadedWithZoom(footprints.lines, widget.zoomFades?.solidShapes),
        Opacity(
          opacity: baseOpacity,
          child: _lineLayer([
            for (final l in widget.lines)
              if (!l.highlight) l,
          ]),
        ),
        if (focus != null)
          Opacity(
            opacity: baseOpacity * othersOpacity,
            child: _markerLayer([
              for (final m in widget.markers)
                if (!m.highlight && m.dimsBehindHighlight && dimmed(m)) m,
            ]),
          ),
        Opacity(
          opacity: baseOpacity,
          child: _markerLayer([
            for (final m in widget.markers)
              if (!m.highlight && m.dimsBehindHighlight && !dimmed(m) && m.id != focusId) m,
          ]),
        ),
        if (focus != null)
          Opacity(
            opacity: othersOpacity,
            child: _markerLayer([
              for (final m in widget.markers)
                if (!m.highlight && !m.dimsBehindHighlight && dimmed(m)) m,
            ]),
          ),
        _markerLayer([
          for (final m in widget.markers)
            if (!m.highlight && !m.dimsBehindHighlight && !dimmed(m) && m.id != focusId) m,
        ]),
        // Over every other base marker, plain dot or glyph.
        if (focusId != null)
          _markerLayer([
            for (final m in widget.markers)
              if (!m.highlight && m.id == focusId) m,
          ]),
        _lineLayer([
          for (final l in widget.lines)
            if (l.highlight) l,
        ]),
        _markerLayer([
          for (final m in widget.markers)
            if (m.highlight) m,
        ]),
        if (selected != null)
          MarkerLayer(
            markers: [
              Marker(
                point: LatLng(selected.latitude, selected.longitude),
                width: MapPopupCard.maxWidth,
                height: 96,
                // The point sits at the popup's bottom center, so the card
                // floats just above the tapped circle.
                alignment: Alignment.topCenter,
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: Space.lg),
                    child: MapPopupCard(marker: selected),
                  ),
                ),
              ),
            ],
          ),
        // A picture carries its credit in its own layout (see [osmAttribution]).
        if (widget.frame == null)
          _OsmAttribution(isDark: widget.isDark, imagery: widget.overlays?.imagery ?? false, outlines: mapOutlinesCredit(context.t, widget.shapes)),
      ],
    );
  }

  /// The grayline's layers as last built, and the instant and tone they were
  /// built for: an instant holds for a minute, and the map rebuilds far more
  /// often than that.
  (DateTime, bool)? _graylineFor;
  List<Widget> _graylineBuilt = const [];

  /// A layer per cap, so that they stack: one layer fills the polygons it
  /// holds as one path, and the overlaps would show no deeper than the rest.
  List<Widget> _graylineLayers(DateTime at) {
    if (_graylineFor == (at, widget.isDark)) return _graylineBuilt;
    _graylineFor = (at, widget.isDark);
    final color = graylineColor.withValues(alpha: graylineStepOpacity(dark: widget.isDark));
    return _graylineBuilt = [
      for (final ring in graylineCaps(at))
        PolygonLayer(
          polygons: [
            // Each point back within ±180, as LatLng insists: flutter_map
            // carries a ring across that meridian by itself.
            Polygon(points: [for (final p in ring) LatLng(p.latitude, (p.longitude + 180) % 360 - 180)], color: color),
          ],
        ),
    ];
  }

  /// The footprint layers as last built, and the shapes they were built from.
  /// Rebuilt only for different shapes: a layer handed the same instance again is
  /// not rebuilt, and flutter_map keeps its projection of every point — a
  /// fresh layer per frame of a drag would re-project a national forest's
  /// outline sixty times a second.
  List<MapShapeData>? _shapeLayersFrom;
  ({Widget solid, Widget lines, Widget dashed})? _shapeLayers;

  ({Widget solid, Widget lines, Widget dashed}) _footprintLayers() {
    // Equal, not identical: a pane builds its list afresh each time, and a
    // shape compares by id and colour, never point by point.
    if (_shapeLayers case final built? when listEquals(_shapeLayersFrom, widget.shapes)) return built;
    _shapeLayersFrom = widget.shapes;
    return _shapeLayers = (
      solid: PolygonLayer(
        // Off for the same reason as the polylines below: a boundary is a
        // survey's own outline, and simplifying it moves the edge the
        // activator is judging their position against.
        simplificationTolerance: 0,
        polygons: [
          for (final shape in widget.shapes)
            if (!shape.isLine && !shape.dashed)
              Polygon(
                points: [for (final p in shape.rings.first) LatLng(p.latitude, p.longitude)],
                holePointsList: [
                  for (final ring in shape.rings.skip(1)) [for (final p in ring) LatLng(p.latitude, p.longitude)],
                ],
                color: shape.color.withValues(alpha: 0.18),
                borderColor: shape.color.withValues(alpha: 0.9),
                borderStrokeWidth: 2,
              ),
        ],
      ),
      // The footprints that are lines — a trail or a river that is the park —
      // stroked like an area's edge, and never closed into one.
      lines: PolylineLayer(
        simplificationTolerance: 0,
        polylines: [
          for (final shape in widget.shapes)
            if (shape.isLine && !shape.dashed)
              Polyline(points: [for (final p in shape.rings.first) LatLng(p.latitude, p.longitude)], color: shape.color.withValues(alpha: 0.9), strokeWidth: 2),
        ],
      ),
      // Suggestions nobody has picked, as edges alone, under every solid
      // shape. Every ring is stroked, holes included, so a dashed area and
      // its solid form trace the same lines.
      dashed: PolylineLayer(
        simplificationTolerance: 0,
        polylines: [
          for (final shape in widget.shapes)
            if (shape.dashed)
              for (final ring in shape.rings)
                Polyline(
                  points: [for (final p in ring) LatLng(p.latitude, p.longitude)],
                  color: shape.color.withValues(alpha: 0.8),
                  strokeWidth: 1.25,
                  // Dots: a suggestion's edge is context, and any length of
                  // dash reads as a boundary of its own.
                  pattern: const StrokePattern.dotted(spacingFactor: 2),
                ),
        ],
      ),
    );
  }

  /// [layer] faded in over [band] ([MapZoomFades]), following the camera
  /// frame by frame. The layer itself is the same instance every frame — only
  /// the opacity around it changes — and at full strength it is not wrapped.
  Widget _fadedWithZoom(Widget layer, MapZoomFade? band) {
    if (band == null) return layer;
    return Builder(
      builder: (context) {
        final opacity = mapZoomFadeOpacity(band, _glZoom(context));
        return opacity >= 1 ? layer : Opacity(opacity: opacity, child: layer);
      },
    );
  }

  /// The layer objects by id, kept across builds and replaced only for an
  /// entry whose data changed: a rebuild of this widget — every emission of a
  /// long log, every settings notification — otherwise turned thousands of
  /// contacts back into `LatLng` lists and `Marker` subtrees for the layers to
  /// diff against what they already had.
  final _polylines = <String, ({MapLineData data, Polyline line})>{};
  final _markerWidgets = <String, ({MapMarkerData data, double scale, Marker marker})>{};

  Polyline _polylineFor(MapLineData line) {
    final cached = _polylines[line.id];
    if (cached != null && cached.data == line) return cached.line;
    final built = Polyline(
      points: [for (final p in line.points) LatLng(p.latitude, p.longitude)],
      color: line.color,
      // The current QSO's line is drawn thick so it stands out.
      strokeWidth: line.highlight ? 6 : 1.5,
    );
    _polylines[line.id] = (data: line, line: built);
    return built;
  }

  Marker _markerFor(MapMarkerData marker, double scale) {
    final cached = _markerWidgets[marker.id];
    if (cached != null && cached.data == marker && cached.scale == scale) return cached.marker;
    if (marker.labelColor != null) return (_markerWidgets[marker.id] = (data: marker, scale: scale, marker: _pillMarkerFor(marker, scale))).marker;
    final built = Marker(
      point: LatLng(marker.latitude, marker.longitude),
      // A generous transparent hit area around the small circle.
      width: 28 * marker.sizeFactor,
      height: 28 * marker.sizeFactor,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => widget.onMarkerTap != null ? widget.onMarkerTap!(marker.id) : setState(() => _selectedMarkerId = marker.id),
        child: Center(
          child: marker.fadesWithZoom
              // A builder of its own, so the fade follows the camera frame
              // by frame without rebuilding every other marker.
              ? Builder(
                  builder: (context) => Opacity(
                    opacity: mapZoomFadeOpacity(widget.zoomFades?.markers, _glZoom(context)),
                    child: MapCircleMarker(marker: marker, scale: scale),
                  ),
                )
              : MapCircleMarker(marker: marker, scale: scale),
        ),
      ),
    );
    _markerWidgets[marker.id] = (data: marker, scale: scale, marker: built);
    return built;
  }

  /// Wide enough for any call: the box is laid out around the pill, and only
  /// the pill itself takes a tap — the rest of the box passes it through to
  /// whatever is under it.
  Marker _pillMarkerFor(MapMarkerData marker, double scale) => Marker(
    point: LatLng(marker.latitude, marker.longitude),
    width: 160,
    height: 28,
    child: Center(
      child: GestureDetector(
        onTap: () => widget.onMarkerTap != null ? widget.onMarkerTap!(marker.id) : setState(() => _selectedMarkerId = marker.id),
        child: MapPillMarker(marker: marker, scale: scale),
      ),
    ),
  );

  /// Drops cache entries for ids no longer drawn, so a long session does not
  /// hold every contact ever deleted.
  void _pruneCaches() {
    final lineIds = {for (final l in widget.lines) l.id};
    final markerIds = {for (final m in widget.markers) m.id};
    _polylines.removeWhere((id, _) => !lineIds.contains(id));
    _markerWidgets.removeWhere((id, _) => !markerIds.contains(id));
  }

  PolylineLayer _lineLayer(List<MapLineData> lines) => PolylineLayer(
    // Off (default is ~0.4): the great-circle arcs are already densified
    // to a smooth curve by greatCirclePoints, and flutter_map's
    // Douglas–Peucker simplification otherwise collapses each into a few
    // straight segments — the whole point of the densified points is lost.
    simplificationTolerance: 0,
    polylines: [for (final line in lines) _polylineFor(line)],
  );

  /// Under a builder reading the camera, so the markers shrink with the zoom
  /// ([mapMarkerScaleAt], [mapPillScaleAt] for a pill). The scale is rounded
  /// to a twentieth: each step rebuilds every marker, and a pinch would
  /// otherwise do it every frame.
  Widget _markerLayer(List<MapMarkerData> markers) => Builder(
    builder: (context) {
      final zoom = _glZoom(context);
      final scale = (mapMarkerScaleAt(zoom) * 20).round() / 20;
      final pillScale = (mapPillScaleAt(zoom) * 20).round() / 20;
      return MarkerLayer(markers: [for (final marker in markers) _markerFor(marker, marker.labelColor != null ? pillScale : scale)]);
    },
  );
}

/// The credit for this backend's tiles. CARTO's dark tiles are still built
/// from OSM's data, so both credits apply — the tile usage policy requires the
/// one whose server actually served the tiles.
String osmAttribution({required bool isDark}) => isDark ? '© OpenStreetMap contributors © CARTO' : '© OpenStreetMap contributors';

/// The OSM credit the tile usage policy requires, in the map's bottom-right:
/// the basemap's and the imagery's owners always in view, as their terms ask,
/// and a link that opens every source's credit in full — wrapped, so none is
/// cut off — as the GL maps' credits do (map_gl_script.dart).
///
/// Ours rather than flutter_map's [SimpleAttributionWidget], which lays its
/// prefix and source out in an unconstrained `Row(mainAxisSize: min)` and so
/// overflows — visibly striped in debug, silently clipped in release — on any
/// map pane narrower than the credit's natural width. The Map tab in the split
/// layout is routinely that narrow. Text has no flex to overflow: the short
/// line ellipsizes into whatever width it is given, the full one wraps.
class _OsmAttribution extends StatefulWidget {
  final bool isDark;
  final bool imagery;

  /// The outlines' credit ([mapOutlinesCredit]), when any are drawn.
  final String? outlines;

  const _OsmAttribution({required this.isDark, required this.imagery, this.outlines});

  @override
  State<_OsmAttribution> createState() => _OsmAttributionState();
}

class _OsmAttributionState extends State<_OsmAttribution> {
  bool _full = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = context.t.map;
    final style = theme.textTheme.bodySmall;
    final credits = _full
        ? [osmAttribution(isDark: widget.isDark), if (widget.imagery) esriImageryAttribution, ?widget.outlines]
        : [osmAttribution(isDark: widget.isDark), if (widget.imagery) esriImageryCredit];
    return SafeArea(
      child: Align(
        alignment: Alignment.bottomRight,
        child: ColoredBox(
          color: theme.colorScheme.surface,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.xs, vertical: Space.xxs),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => setState(() => _full = !_full),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: '${credits.join(' · ')} · '),
                    TextSpan(
                      text: _full ? t.fewerCredits : t.fullCredits,
                      style: const TextStyle(decoration: TextDecoration.underline),
                    ),
                  ],
                ),
                style: style,
                maxLines: _full ? null : 1,
                overflow: _full ? null : TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// [CameraFit.coordinates] for points whose longitudes may run past ±180:
/// fitted around longitude 0 and moved back, as flutter_map takes no
/// longitude past ±180 and a fit is the same at any longitude on a Mercator
/// map.
class _UnwrappedFit extends CameraFit {
  final List<GridLocation> points;

  const _UnwrappedFit(this.points);

  /// Each of [markers] where the fit counts it ([MapMarkerData.fitLongitude]).
  _UnwrappedFit.markers(List<MapMarkerData> markers) : points = [for (final m in markers) GridLocation(m.latitude, m.fitLongitude ?? m.longitude)];

  @override
  MapCamera fit(MapCamera camera) {
    // flutter_map fits nothing to a camera centred on NaN, and throws.
    if (points.isEmpty) return camera;
    final longitudes = points.map((p) => p.longitude);
    final offset = (longitudes.reduce(math.min) + longitudes.reduce(math.max)) / 2;
    final fitted = CameraFit.coordinates(
      coordinates: [for (final p in points) LatLng(p.latitude, p.longitude - offset)],
      padding: const EdgeInsets.all(48),
      maxZoom: _OsmMapViewState._fitMaxZoom,
    ).fit(camera);
    return fitted.withPosition(center: LatLng(fitted.center.latitude, (fitted.center.longitude + offset + 540) % 360 - 180));
  }
}
