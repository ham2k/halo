// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The native MapLibre backend (EXP nativemap, macOS only): MapLibre's engine
// drawn into a Flutter texture through the `maplibre` package, with no
// webview. It draws the style's globe itself, so the projection toggle works
// as it does on the GL JS backends. It covers the basemap, the projection,
// the markers as dots, glyphs and callsign pills, spread apart where they
// would overlap, their popups, lines, reference shapes and their zoom fades,
// the highlight, the camera's fit and moves, snapshots, the grayline, and
// the sources' credits, in a line as the GL map's (native_map_credits.dart).
// A map that doesn't come up says so as the webview's does
// (MapReadyWatchdog, MapUnavailableState), and the engine tries the network
// again as soon as the device is back online.

import 'dart:async';
import 'dart:math' show sqrt2;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:halo_core/halo_core.dart' show GridLocation;
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart' show DockPaneVisibility, Space;
import 'package:material_ui/material_ui.dart';
import 'package:maplibre/maplibre.dart' as ml;

import '../../services/connectivity_service.dart';
import '../../services/map_error_reporter.dart';
import 'map_gl_script.dart' show mapSky, paintMapSpaceBackground;
import 'map_globe_projection.dart';
import 'map_overlays.dart' show MapOverlays, mapOutlinesCredit, mapOverlaysCredits;
import 'map_marker_data.dart';
import 'map_ready_watchdog.dart';
import 'map_unavailable_state.dart';
import 'map_zoom_controller.dart';
import 'native_map_available.dart';
import 'native_map_credits.dart';
import 'native_map_grayline.dart';
import 'native_map_images.dart';
import 'native_map_layers.dart';
import 'native_map_overlays.dart';
import 'native_map_poles.dart';
import 'native_map_spread.dart';

class NativeMapView extends StatefulWidget {
  final List<MapMarkerData> markers;
  final List<MapLineData> lines;
  final List<MapShapeData> shapes;
  final MapProjection projection;
  final bool isDark;
  final String styleUrl;
  final String styleUrlDark;
  final MapZoomController zoomController;
  final MapFrame? frame;

  /// Where the camera came to rest, as the GL backends report it.
  final ValueChanged<MapCameraSettled>? onCameraChanged;

  /// What fades in as the map closes in.
  final MapZoomFades? zoomFades;

  /// The instant whose night side the map shades, or null for none.
  final DateTime? graylineAt;

  /// Whether the credits sit in the lower left, the host's own controls
  /// holding the lower right.
  final bool creditsLeft;

  /// A tap on a marker, by its id, for a host that shows its own card: the
  /// map then opens no popup of its own.
  final ValueChanged<String>? onMarkerTap;

  /// A tap anywhere else, reported only alongside [onMarkerTap], as the GL
  /// backends report it.
  final ValueChanged<GridLocation>? onMapTap;

  /// The marker brought forward, the others stepping back.
  final MapMarkerFocus? focus;

  /// What the map lays over its basemap: imagery, boundaries, facilities.
  final MapOverlays? overlays;

  /// Whether markers that would overlap close in are moved apart, each with
  /// a line back to a dot on its own point (native_map_spread.dart). For a
  /// map of places, never one of contacts, where a grid square's worth of
  /// stations on one point is the picture. Only with an [onMarkerTap] of the
  /// host's own: the built-in popup opens over a marker's own point, not
  /// where spreading draws it.
  final bool spreadOverlaps;

  const NativeMapView({
    super.key,
    required this.markers,
    required this.lines,
    required this.shapes,
    required this.projection,
    required this.isDark,
    required this.styleUrl,
    required this.styleUrlDark,
    required this.zoomController,
    this.frame,
    this.onCameraChanged,
    this.zoomFades,
    this.graylineAt,
    this.creditsLeft = false,
    this.onMarkerTap,
    this.onMapTap,
    this.focus,
    this.overlays,
    this.spreadOverlaps = false,
  });

  @override
  State<NativeMapView> createState() => _NativeMapViewState();
}

/// Whether gestures turn and tilt the map (a right or Ctrl drag, a trackpad
/// twist). Off: the map stays north-up and flat, and the compass only shows
/// for a map that something else turned.
const _turning = false;

/// The grayline's two source and layer ids, which take turns so that a new
/// picture goes up before the last one comes down.
const _graylineIds = ['halo-grayline-a', 'halo-grayline-b'];

/// Where the grayline's picture lies: the whole world, as far north and south
/// as it reaches.
const _graylineQuad = ml.LngLatQuad(
  topLeft: ml.Geographic(lon: -180, lat: nativeGraylineLimit),
  topRight: ml.Geographic(lon: 180, lat: nativeGraylineLimit),
  bottomRight: ml.Geographic(lon: 180, lat: -nativeGraylineLimit),
  bottomLeft: ml.Geographic(lon: -180, lat: -nativeGraylineLimit),
);

/// How the camera moves to a place it is sent: as the GL backends' easeTo.
const _move = ml.CameraAnimation.ease(duration: Duration(milliseconds: 500));

/// The room a fit leaves around the markers, as the GL backends' fitBounds.
const _fitPadding = EdgeInsets.all(48);

class _NativeMapViewState extends State<NativeMapView> with WidgetsBindingObserver {
  ml.MapController? _controller;
  ml.StyleController? _style;

  late final _overlays = NativeMapOverlays(onChange: _busy);

  /// The map alone, without the space behind it: what a snapshot takes, the
  /// postcard painting its own space behind the picture.
  final _mapKey = GlobalKey();

  /// Completes once the style has loaded and HaLo's layers are on it; a new
  /// one for each style the map loads. [_style] is set only once it has.
  Completer<void> _ready = Completer<void>()..future.ignore();

  /// Counts the styles the map has started to load, so that the setup of
  /// one that was replaced while it ran stops.
  int _styleGeneration = 0;

  /// HaLo's layers on the loaded style, by id, for their paint to follow
  /// [_paint].
  final _layers = <String, ml.StyleLayer>{};

  /// Whether the map last said it was idle, with nothing changed since: every
  /// tile in, nothing moving or fading. A snapshot waits for it.
  bool _idle = false;
  Completer<void>? _idleWait;

  /// Where a new map starts: the frame's camera, the operator's last fit or
  /// pan, the markers, or the camera of the map it replaces.
  late ml.CameraUpdate _initCamera;

  /// What the camera last fit itself to (see [_fitToData]), and the points.
  String? _baseSig;
  List<ml.Geographic> _basePoints = const [];

  /// The lines cut where MapLibre's tiles end: the parts it draws, and the
  /// polar parts drawn over the globe (native_map_poles.dart).
  late var _split = nativeSplitAtPoles(widget.lines);

  /// The night round the poles, past where the grayline's picture ends.
  late NativePolarNight? _polarNight = _polarNightAt(widget.graylineAt);
  static NativePolarNight? _polarNightAt(DateTime? at) => at == null ? null : nativePolarNight(at);

  /// The images HaLo's symbol layers draw, by id, registered on the style on
  /// show; a new style starts with none.
  final _images = <String>{};

  /// Image pixels per logical pixel for the pills, from the screen.
  double _pillRatio = 2;

  /// The markers moved apart, while [NativeMapView.spreadOverlaps].
  late final _spreading = NativeSpreading(zoom: () => mounted && _style != null ? _zoom : null, send: () => unawaited(_updateData(placedOnly: true)));

  /// The zoom of the camera's latest move. The controller's camera follows
  /// the frame on screen, a frame or more behind: placed at that zoom after
  /// a jump, the spread markers settle where the zoom jumped from.
  double? _eventZoom;
  double? get _zoom => _eventZoom ?? _controller?.camera?.zoom;

  /// The marker whose popup is open, while it is still on the map.
  String? _popupId;
  MapMarkerData? get _popup => _popupId == null ? null : widget.markers.where((marker) => marker.id == _popupId).firstOrNull;

  /// Whether the pointer is over a marker, for the hand cursor; a query
  /// for it is in flight while [_hoverBusy], and [_hoverPending] is where
  /// the pointer went since.
  bool _hovering = false;
  bool _hoverBusy = false;
  bool _pointerInside = false;

  /// Whether a button is down on the map: a drag shows the map's own
  /// cursor, whatever it passes over.
  bool _pressed = false;
  Offset? _hoverPending;

  MapCameraPosition? _reportedCamera;
  MapOrientation _orientation = MapOrientation.northUp;

  // ---- Coming up, and failing to ----

  /// Drives [MapUnavailableState]: raised when the style fails, or when the
  /// map takes too long to come up, and cleared once one comes up.
  bool _unavailable = false;

  /// Whether the last style failed to load, so that the map tries again:
  /// once the device is back online, and meanwhile at [_retry].
  bool _styleFailed = false;

  /// The next try at a style that failed, and how long the one after it
  /// waits: a style server, or the network on the way to it, can come back
  /// without the device ever going offline. Doubling, so a style that is
  /// gone for good costs a fetch every few minutes, not every few seconds.
  Timer? _retry;
  Duration _retryDelay = _firstRetry;
  static const _firstRetry = Duration(seconds: 15);
  static const _lastRetry = Duration(minutes: 5);

  void _scheduleRetry() {
    // A framed map is a picture, whose postcard has given up on it.
    if (_retry != null || widget.frame != null) return;
    // Offline too: the verdict can be wrong, and only a reconnect, which
    // tries at once, would ever clear it.
    _retry = Timer(_retryDelay, () {
      _retry = null;
      if (_styleFailed && mounted) _retryStyle();
    });
    final doubled = _retryDelay * 2;
    _retryDelay = doubled > _lastRetry ? _lastRetry : doubled;
  }

  /// A style asked for afresh fails on its own if it does.
  void _forgetFailure() {
    _retry?.cancel();
    _retry = null;
    _styleFailed = false;
  }

  /// A new map asks for the style again, whether or not the engine would
  /// have retried it on its own.
  void _retryStyle() => setState(() {
    _replaceMap();
    _mapGeneration++;
  });

  /// Counts the maps built, each new one fetching its style afresh at the
  /// camera the last one left.
  int _mapGeneration = 0;

  /// How long the map gets to come up; see [MapReadyWatchdog]. A new one
  /// for each map, so that one replaced after the first came up is watched
  /// too. Not for a framed map, a picture whose postcard reports its own
  /// failure.
  late var _readyWatchdog = _newWatchdog();

  MapReadyWatchdog _newWatchdog() => MapReadyWatchdog(
    backend: 'native',
    onUnavailable: () {
      if (mounted && widget.frame == null) setState(() => _unavailable = true);
    },
  );

  /// A new map in place of the one on show, starting where it is: for a new
  /// tone, or to fetch a style that failed again.
  void _replaceMap() {
    _unready();
    _forgetFailure();
    if (_controller?.camera case final camera?) {
      _initCamera = ml.CameraUpdate.position(center: camera.center, zoom: camera.zoom, bearing: camera.bearing, pitch: camera.pitch);
    }
    // The new map hands over its own.
    _controller = null;
    _eventZoom = null;
    _rearmWatchdog();
  }

  /// Watches a new style or map once the last is settled; one still being
  /// waited for keeps its clock.
  void _rearmWatchdog() {
    if (!_readyWatchdog.settled) return;
    _readyWatchdog.dispose();
    _readyWatchdog = _newWatchdog();
    _updateVisible();
  }

  /// As the webview backend's: a map is being painted only while its pane
  /// is shown and the app is on screen.
  bool _appVisible = true;
  bool _dockVisible = false;

  void _updateVisible() => _readyWatchdog.setVisible(widget.frame == null && _dockVisible && _appVisible);

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final visible = state == AppLifecycleState.resumed || state == AppLifecycleState.inactive;
    if (visible == _appVisible) return;
    _appVisible = visible;
    _updateVisible();
  }

  StreamSubscription<bool>? _offlineChanges;

  /// Back online: the overlays' bundles that failed are asked for again, and
  /// a style that failed is tried again at once, and soon again if the
  /// network isn't quite up yet.
  void _onOfflineChange(bool offline) {
    if (offline || !mounted) return;
    _overlays.refetch();
    if (!_styleFailed || widget.frame != null) return;
    _retryDelay = _firstRetry;
    _retryStyle();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    nativeMapRetryOnReconnect();
    _offlineChanges = ConnectivityService.offlineChanges.listen(_onOfflineChange);
    _initCamera = _startingCamera();
    _overlays.set(widget.overlays, dark: widget.isDark);
    widget.zoomController
      ..onZoomIn = _zoomIn
      ..onZoomOut = _zoomOut
      ..onMoveTo = _moveTo
      ..onPanTo = _panTo
      ..onFitTo = _fitTo
      ..onRefit = _refit
      ..onResetNorth = _resetNorth
      ..onCamera = _camera
      ..onSnapshot = _snapshot
      ..resetOrientation();
  }

  // Guarded, never a blind null: a backend coming up installs its handlers
  // before the one it replaces is disposed. By `==`: each tear-off is a new
  // object, equal to the one installed but not identical to it.
  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_offlineChanges?.cancel());
    _retry?.cancel();
    _readyWatchdog.dispose();
    _overlays.dispose();
    final controller = widget.zoomController;
    if (controller.onZoomIn == _zoomIn) controller.onZoomIn = null;
    if (controller.onZoomOut == _zoomOut) controller.onZoomOut = null;
    if (controller.onMoveTo == _moveTo) controller.onMoveTo = null;
    if (controller.onPanTo == _panTo) controller.onPanTo = null;
    if (controller.onFitTo == _fitTo) controller.onFitTo = null;
    if (controller.onRefit == _refit) controller.onRefit = null;
    if (controller.onResetNorth == _resetNorth) controller.onResetNorth = null;
    if (controller.onCamera == _camera) controller.onCamera = null;
    if (controller.onSnapshot == _snapshot) controller.onSnapshot = null;
    _idleWait?.completeError(const MapSnapshotException(mapSnapshotRemovedMessage));
    if (!_ready.isCompleted) _ready.completeError(const MapSnapshotException(mapSnapshotRemovedMessage));
    super.dispose();
  }

  // ---- The camera ----

  /// A framed map holds its frame. Otherwise the operator's own fit or pan
  /// wins over the markers, as it does when the GL backends come up.
  ml.CameraUpdate _startingCamera() {
    final frame = widget.frame;
    if (frame != null) {
      final camera = frame.camera;
      return ml.CameraUpdate.position(
        center: ml.Geographic(lon: camera.longitude, lat: camera.latitude),
        zoom: camera.zoom,
        bearing: camera.bearing,
        pitch: camera.pitch,
      );
    }
    final (sig, points) = _baseOf(widget.markers);
    final lastFit = widget.zoomController.lastFit;
    final lastPan = widget.zoomController.lastPan;
    if (points.isNotEmpty) _baseSig = sig;
    _basePoints = points;
    if (lastFit != null && lastFit.isNotEmpty) return _fitting(_geographic(lastFit));
    if (lastPan != null) {
      return ml.CameraUpdate.position(
        center: ml.Geographic(lon: lastPan.longitude, lat: lastPan.latitude),
      );
    }
    if (points.isNotEmpty) return _fitting(points);
    return ml.CameraUpdate.position(center: ml.Geographic(lon: 0, lat: 20), zoom: 1);
  }

  static ml.CameraUpdate _fitting(List<ml.Geographic> points) => points.length == 1
      ? ml.CameraUpdate.position(center: points.single, zoom: MapZoomController.fitMaxZoom)
      : ml.CameraUpdate.points(points, padding: _fitPadding, maxZoom: MapZoomController.fitMaxZoom);

  static List<ml.Geographic> _geographic(List<GridLocation> points) => [for (final p in points) ml.Geographic(lon: p.longitude, lat: p.latitude)];

  /// What the camera fits: the markers that aren't the QSO being typed and
  /// don't ask to stay out of it, each on its line's side of the
  /// antimeridian; and what says they changed: the host's key when it keys
  /// its fit, else the points themselves.
  static (String, List<ml.Geographic>) _baseOf(List<MapMarkerData> markers) {
    final points = <ml.Geographic>[];
    String? key;
    for (final marker in markers) {
      if (marker.highlight || !marker.fitsCamera) continue;
      points.add(ml.Geographic(lon: marker.fitLongitude ?? marker.longitude, lat: marker.latitude));
      if (marker.fitKey case final fitKey?) key = fitKey;
    }
    return (key != null ? 'key:$key' : [for (final p in points) '${p.lon},${p.lat}'].join(','), points);
  }

  /// Fits the camera to the markers when they change, as the GL backends'
  /// setMarkers does: typing a call moves only the highlight, so it never
  /// refits, and the operator's own fit or pan stands until [_refit]. A
  /// framed map keeps the camera it was given.
  void _fitToData() {
    if (widget.frame != null) return;
    final (sig, points) = _baseOf(widget.markers);
    _basePoints = points;
    if (sig == _baseSig || points.isEmpty) return;
    final first = _baseSig == null;
    _baseSig = sig;
    final controller = _controller;
    if (controller == null) return;
    final lastFit = widget.zoomController.lastFit;
    final lastPan = widget.zoomController.lastPan;
    if (lastFit != null) {
      if (first) unawaited(controller.moveCamera(_fitting(_geographic(lastFit))));
    } else if (lastPan == null) {
      unawaited(controller.moveCamera(_fitting(points)));
    } else if (first) {
      // A pan before the first markers: their zoom, the pan's centre.
      unawaited(
        controller
            .moveCamera(_fitting(points))
            .then(
              (_) => controller.moveCamera(
                ml.CameraUpdate.position(
                  center: ml.Geographic(lon: lastPan.longitude, lat: lastPan.latitude),
                ),
              ),
            ),
      );
    }
  }

  void _zoomIn() => _zoomBy(1);
  void _zoomOut() => _zoomBy(-1);

  void _zoomBy(double levels) {
    final controller = _controller;
    final camera = controller?.camera;
    if (controller == null || camera == null) return;
    controller.animateCamera(ml.CameraUpdate.position(zoom: camera.zoom + levels));
  }

  void _moveTo(double latitude, double longitude, double zoom) => _controller?.animateCamera(
    ml.CameraUpdate.position(
      center: ml.Geographic(lon: longitude, lat: latitude),
      zoom: zoom,
    ),
    animation: _move,
  );

  void _panTo(double latitude, double longitude) => _controller?.animateCamera(
    ml.CameraUpdate.position(
      center: ml.Geographic(lon: longitude, lat: latitude),
    ),
    animation: _move,
  );

  void _fitTo(List<GridLocation> points) {
    if (points.isEmpty) return;
    _controller?.animateCamera(_fitting(_geographic(points)), animation: _move);
  }

  void _refit() {
    if (_basePoints.isEmpty) return;
    _controller?.animateCamera(_fitting(_basePoints), animation: _move);
  }

  void _resetNorth() => _controller?.animateCamera(const ml.CameraUpdate.position(bearing: 0, pitch: 0), animation: _move);

  static MapCameraPosition _haloCamera(ml.CameraPosition camera) => MapCameraPosition(
    latitude: camera.center.lat.toDouble(),
    longitude: camera.center.lon.toDouble(),
    zoom: camera.zoom,
    bearing: camera.bearing,
    pitch: camera.pitch,
  );

  /// Which way the map faces, for the compass: only when it changes, since a
  /// turn reports every frame.
  void _reportOrientation(ml.CameraPosition camera) {
    final orientation = MapOrientation(bearing: camera.bearing, pitch: camera.pitch);
    if (orientation.bearing == _orientation.bearing && orientation.pitch == _orientation.pitch) return;
    _orientation = orientation;
    widget.zoomController.reportOrientation(orientation);
  }

  /// Where the camera came to rest, once per place: the outlines, the info
  /// box and the Activities map's fetches hang on it.
  void _reportCamera() {
    final onCameraChanged = widget.onCameraChanged;
    final camera = _controller?.camera;
    if (onCameraChanged == null || camera == null) return;
    final settled = _haloCamera(camera);
    if (settled.latitude == _reportedCamera?.latitude && settled.longitude == _reportedCamera?.longitude && settled.zoom == _reportedCamera?.zoom) return;
    _reportedCamera = settled;
    final box = _controller!.getVisibleBounds();
    onCameraChanged((
      camera: MapCameraPosition(latitude: settled.latitude, longitude: _wrapped(settled.longitude), zoom: settled.zoom),
      bounds: mapViewBounds(south: box.min.lat.toDouble(), west: box.min.lon.toDouble(), north: box.max.lat.toDouble(), east: box.max.lon.toDouble()),
    ));
  }

  /// Where the overlays' bundles are read for.
  void _overlaysMoved() {
    final controller = _controller;
    final camera = controller?.camera;
    if (controller == null || camera == null || _style == null) return;
    final box = controller.getVisibleBounds();
    final view = nativeOverlayView((
      south: box.min.lat.toDouble(),
      west: box.min.lon.toDouble(),
      north: box.max.lat.toDouble(),
      east: box.max.lon.toDouble(),
    ), camera.center.lon.toDouble());
    if (view != null) _overlays.moved(view, camera.zoom);
  }

  static double _wrapped(double longitude) => ((longitude + 180) % 360 + 360) % 360 - 180;

  void _onCameraMove(ml.MapEventCameraMove event) {
    _reportOrientation(event.camera);
    _eventZoom = event.camera.zoom;
    _spreading.moved();
  }

  void _onCameraMoveEnd(ml.MapEventCameraMoveEnd event) {
    _reportOrientation(event.camera);
    _reportCamera();
    _overlaysMoved();
    // A framed map moved by the operator tells its postcard where to, once
    // per gesture: each report drops the postcard's pictures and renders
    // them again.
    if (widget.frame != null && event.reason == ml.CameraChangeReason.gesture) {
      widget.zoomController.reportMoved(_haloCamera(event.camera));
    }
  }

  /// Null while the map has not come up within [mapCameraWait], or when its
  /// style failed to.
  Future<MapCameraView?> _camera() async {
    try {
      await _ready.future.timeout(mapCameraWait, onTimeout: () {});
    } on MapSnapshotException {
      return null;
    }
    // A wait that timed out: the controller has a camera from creation on,
    // before any style is up to frame.
    if (!_ready.isCompleted) return null;
    final camera = _controller?.camera;
    final size = _mapKey.currentContext?.size;
    if (camera == null || size == null) return null;
    return (camera: _haloCamera(camera), viewport: size, popup: _popup?.id);
  }

  // ---- Snapshots ----

  /// A PNG of the map once it has come up and settled. The engine draws at
  /// the screen's pixel ratio, so a larger [pixelRatio] scales that picture
  /// up rather than drawing more detail.
  Future<Uint8List> _snapshot(double pixelRatio) async {
    final deadline = Stopwatch()..start();
    Duration left() => mapSnapshotTimeout - deadline.elapsed;
    await _ready.future.timeout(left(), onTimeout: () => throw const MapSnapshotException('the map never came up'));
    if (_graylinePass case final pass?) await pass.timeout(left(), onTimeout: () => throw const MapSnapshotException(mapSnapshotTimeoutMessage));
    if (_overlays.pass case final pass?) await pass.timeout(left(), onTimeout: () => throw const MapSnapshotException(mapSnapshotTimeoutMessage));
    if (!_idle) {
      final wait = _idleWait ??= Completer<void>();
      await wait.future.timeout(left(), onTimeout: () => throw const MapSnapshotException(mapSnapshotTimeoutMessage));
    }
    // The texture on screen trails the engine by a frame or two.
    await WidgetsBinding.instance.endOfFrame;
    await WidgetsBinding.instance.endOfFrame;
    final boundary = _mapKey.currentContext?.findRenderObject();
    if (!mounted || boundary is! RenderRepaintBoundary) throw const MapSnapshotException(mapSnapshotRemovedMessage);
    final image = await boundary.toImage(pixelRatio: pixelRatio);
    try {
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      if (bytes == null) throw StateError('map snapshot failed: no PNG');
      return bytes.buffer.asUint8List();
    } finally {
      image.dispose();
    }
  }

  void _busy() => _idle = false;

  /// What the engine couldn't load, reported as the GL backends report
  /// theirs; a style that failed leaves the map without its layers, so what
  /// waits for them stops waiting.
  void _onError(ml.MapEventError event) {
    MapErrorReporter.report(backend: 'native', kind: event.kind.name, message: event.message);
    if (event.kind != ml.MapErrorKind.style) return;
    if (!_ready.isCompleted) _ready.completeError(const MapSnapshotException('the map never came up'));
    // A style that failed after another came up leaves that one up.
    if (_style == null) _noStyle();
  }

  /// No style is no map: the operator is told at once rather than at the
  /// watchdog's horizon, the failure is counted under its own kind, and the
  /// style is tried again.
  void _noStyle() {
    _styleFailed = true;
    _scheduleRetry();
    _readyWatchdog.standDown();
    if (mounted && widget.frame == null && !_unavailable) setState(() => _unavailable = true);
  }

  void _onIdle() {
    _idle = true;
    final wait = _idleWait;
    _idleWait = null;
    wait?.complete();
    // A camera that moved without reporting its end still settles here.
    _reportCamera();
    _overlaysMoved();
    _spreading.moved();
  }

  /// The map is loading a style: HaLo's layers are not on it yet, and a
  /// snapshot waits for them.
  void _unready() {
    _busy();
    _images.clear();
    // A style setup still running belongs to the style being replaced.
    _styleGeneration++;
    _style = null;
    _overlays.detach();
    _layers.clear();
    if (_ready.isCompleted) _ready = Completer<void>()..future.ignore();
  }

  // ---- Taps and the pointer ----

  /// The marker drawn topmost at [point], if any: the engine answers
  /// topmost first. A query that fails is reported, and finds nothing.
  Future<String?> _markerAt(Offset point) async {
    final controller = _controller;
    if (controller == null || _style == null) return null;
    final List<ml.RenderedFeature> hits;
    try {
      hits = await controller.queryRenderedFeatures(ml.QueryGeometry.point(point), layerIds: nativeMarkerLayers);
    } on Object catch (error, stack) {
      MapErrorReporter.report(backend: 'native', kind: 'query-failed', message: '$error', stack: stack);
      return null;
    }
    for (final hit in hits) {
      final id = hit.properties['id'];
      if (id is String && widget.markers.any((marker) => marker.id == id)) return id;
    }
    return null;
  }

  /// A tap on a marker opens its popup, or goes to the host that shows its
  /// own; anywhere else closes the popup, or goes to the host as well.
  Future<void> _onClick(ml.MapEventClick event) async {
    final id = await _markerAt(event.screenPoint);
    if (!mounted) return;
    if (widget.onMarkerTap case final onMarkerTap?) {
      if (id != null) {
        onMarkerTap(id);
      } else {
        widget.onMapTap?.call(GridLocation(event.point.lat.toDouble(), event.point.lon.toDouble()));
      }
      return;
    }
    if (id != _popupId) setState(() => _popupId = id);
  }

  /// One query at a time while the pointer moves, each for where it went
  /// last: a query per pointer event would queue faster than the engine
  /// answers.
  void _onPointerMove(ml.MapEventPointerMove event) {
    _hoverPending = event.screenPoint;
    if (!_hoverBusy) unawaited(_hover());
  }

  Future<void> _hover() async {
    _hoverBusy = true;
    try {
      for (var point = _hoverPending; point != null; point = _hoverPending) {
        _hoverPending = null;
        final over = await _markerAt(point) != null;
        if (!mounted) return;
        // An answer that arrives after the pointer left is about nowhere.
        if (_pointerInside && over != _hovering) setState(() => _hovering = over);
      }
    } finally {
      _hoverBusy = false;
    }
  }

  // ---- The style and the data ----

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Outside a dock this answers true from the first call on.
    _dockVisible = DockPaneVisibility.of(context);
    _updateVisible();
    final ratio = nativePillPixelRatio(MediaQuery.devicePixelRatioOf(context));
    if (ratio == _pillRatio) return;
    // A screen of another density: the pills are drawn again for it.
    _pillRatio = ratio;
    if (_style != null) unawaited(_updateData());
  }

  String? _imageIdOf(MapMarkerData marker) => marker.glyph?.image.id ?? (marker.labelColor != null ? nativePillImageId(marker, _pillRatio) : null);

  /// Registers on [style] the glyph and pill images that [markers] draw and
  /// it lacks. One that can't be made is reported, and its marker draws as a
  /// dot.
  Future<void> _registerImages(ml.StyleController style, List<MapMarkerData> markers, int generation) async {
    final missing = <String, MapMarkerData>{};
    for (final marker in markers) {
      if (_imageIdOf(marker) case final id? when !_images.contains(id)) missing[id] = marker;
    }
    // A few at a time: one after another, a log's worth of pills takes
    // seconds; all at once, they all hold their pictures together.
    final entries = missing.entries.toList();
    for (var start = 0; start < entries.length; start += 32) {
      if (generation != _styleGeneration || !mounted) return;
      await Future.wait([for (final MapEntry(key: id, value: marker) in entries.skip(start).take(32)) _registerImage(style, id, marker, generation)]);
    }
  }

  Future<void> _registerImage(ml.StyleController style, String id, MapMarkerData marker, int generation) async {
    try {
      if (marker.glyph?.image case final glyph?) {
        await style.addImageFromPremultipliedRgba(id: id, pixels: glyph.rgba, width: glyph.width, height: glyph.height, pixelRatio: glyph.pixelRatio);
      } else {
        final image = await nativePillImage(marker, _pillRatio);
        try {
          await style.addImageFromUiImage(id: id, image: image, pixelRatio: _pillRatio);
        } finally {
          image.dispose();
        }
      }
      if (generation == _styleGeneration) _images.add(id);
    } on Object catch (error) {
      MapErrorReporter.report(backend: 'native', kind: 'image-failed', message: 'could not register $id: $error');
    }
  }

  /// Drops the images no marker draws any more: the current QSO's pill
  /// changes with every keystroke, and each spelling would otherwise stay
  /// registered.
  void _releaseImages(ml.StyleController style, List<MapMarkerData> markers) {
    final used = {for (final marker in markers) _imageIdOf(marker)};
    for (final id in _images.where((id) => !used.contains(id)).toList()) {
      _images.remove(id);
      unawaited(style.removeImage(id));
    }
  }

  /// The markers' four sources' data, each marker in the one that draws it
  /// and where spreading draws it, and the spread markers' leaders.
  List<(String, Map<String, Object?>)> _markerSources(List<MapMarkerData> markers) {
    final sources = nativeMarkerSources(markers, registered: _images.contains, pillRatio: _pillRatio, placed: _spreading.placed);
    return [
      (nativeMarkersSource, sources.dots),
      (nativeIconsSource, sources.icons),
      (nativePillsSource, sources.pills),
      (nativePillsHighlightSource, sources.highlightPills),
      (nativeLeadersSource, _spreading.leadersJson),
    ];
  }

  @override
  void didUpdateWidget(NativeMapView old) {
    super.didUpdateWidget(old);
    _overlays.set(widget.overlays, dark: widget.isDark);
    // Only the style on show reloads the map: a change to the other tone's
    // URL alone loads nothing, and waiting for it would leave the map
    // without its layers for good.
    if (old.isDark != widget.isDark) {
      // A new tone is a new map.
      _replaceMap();
    } else if (_shownStyle(old) != _shownStyle(widget)) {
      _unready();
      _forgetFailure();
      _rearmWatchdog();
    }
    if (old.projection != widget.projection) _applyProjection();
    if (old.graylineAt != widget.graylineAt) {
      _polarNight = _polarNightAt(widget.graylineAt);
      unawaited(_applyGrayline());
    }
    if (!identical(old.lines, widget.lines)) _split = nativeSplitAtPoles(widget.lines);
    if (_popupId != null && _popup == null) _popupId = null;
    final dataChanged =
        !identical(old.markers, widget.markers) ||
        !identical(old.lines, widget.lines) ||
        !identical(old.shapes, widget.shapes) ||
        old.spreadOverlaps != widget.spreadOverlaps;
    if (dataChanged) _updateData();
    if (dataChanged || old.zoomFades != widget.zoomFades || old.focus != widget.focus) _applyPaint();
  }

  static String _shownStyle(NativeMapView view) => view.isDark ? view.styleUrlDark : view.styleUrl;

  void _applyProjection() {
    final style = _style;
    if (style == null) return;
    _busy();
    style.setProjection(.literal(widget.projection == MapProjection.globe ? ml.MapProjection.globe : ml.MapProjection.mercator));
  }

  NativeMapPaint get _paint => (
    highlighted: widget.markers.any((marker) => marker.highlight),
    linesOpacity: nativeLinesOpacity(widget.lines),
    fades: widget.zoomFades,
    focus: widget.focus,
  );

  /// What the layers' paint was last brought in line with.
  NativeMapPaint? _painted;

  /// Brings the layers' paint in line with [_paint]; only what changed
  /// reaches the map, and a change makes a snapshot wait for it to draw.
  void _applyPaint() {
    final paint = _paint;
    if (_layers.isEmpty || paint == _painted) return;
    _painted = paint;
    _busy();
    for (final json in nativeMapLayers(paint)) {
      _layers[json['id']]?.updateFrom(ml.StyleLayer.fromJson(json));
    }
  }

  // ---- The grayline ----

  /// The instant the grayline on the style on show was drawn for. What is
  /// up is read from the style's layers and sources, which take back an add
  /// the engine refused: a record of its own would drift from them after a
  /// pass that failed half way, and every pass after it would fail the same.
  ({ml.StyleController style, DateTime at})? _grayline;

  /// The pass running, and whether the grayline changed since it started.
  Future<void>? _graylinePass;
  bool _graylineAgain = false;

  /// Brings the grayline in line with [NativeMapView.graylineAt], one pass at
  /// a time, the latest instant winning. Completes once the grayline is up,
  /// so a snapshot waits for it.
  Future<void> _applyGrayline() {
    if (_graylinePass case final pass?) {
      _graylineAgain = true;
      return pass;
    }
    return _graylinePass = _runGrayline().whenComplete(() {
      _graylinePass = null;
      // A change that came after the pass's last look.
      if (_graylineAgain && mounted) unawaited(_applyGrayline());
    });
  }

  Future<void> _runGrayline() async {
    do {
      _graylineAgain = false;
      final style = _style;
      if (style == null || !mounted) return;
      try {
        await _sendGrayline(style);
      } catch (error, stack) {
        // As the GL script reports its own; a style taken down mid-pass
        // cancels what was sent to it, and the next style has its own pass.
        if (identical(style, _style) && mounted) {
          MapErrorReporter.report(backend: 'native', kind: 'deferred-update', message: 'grayline failed: $error', stack: stack);
        }
      }
    } while (_graylineAgain && mounted);
  }

  Future<void> _sendGrayline(ml.StyleController style) async {
    final at = widget.graylineAt;
    // Each pass puts its own id up and takes the other down in one batch,
    // so at most one is up.
    final shown = _graylineIds.where((id) => style.layers[id] != null).firstOrNull;
    final drawn = identical(_grayline?.style, style) ? _grayline!.at : null;
    if (at == drawn && (at == null) == (shown == null)) return;
    _busy();
    _grayline = null;
    if (at == null) {
      if (shown != null) await style.layers.remove(shown);
      for (final id in _graylineIds) {
        await style.sources.remove(id);
      }
      return;
    }
    final png = await nativeGraylinePng(at, dark: widget.isDark);
    if (!identical(style, _style) || !mounted) return;
    final id = shown == _graylineIds.first ? _graylineIds.last : _graylineIds.first;
    // One a pass that failed left without its layer.
    await style.sources.remove(id);
    // Decoded before the future completes: the layer never shows an empty
    // picture.
    await style.sources.add(ml.ImageSource.bytes(id: id, bytes: png, coordinates: _graylineQuad));
    if (!identical(style, _style) || !mounted) return;
    final layer = ml.StyleLayer.fromJson({
      'id': id,
      'type': 'raster',
      'source': id,
      'paint': {'raster-fade-duration': 0},
    });
    late Future<void> added;
    Future<void>? removed;
    // In one frame, so the night is never shaded twice or not at all.
    style.batch(() {
      added = style.layers.add(layer, belowLayerId: shown ?? _firstLabelLayer(style));
      if (shown != null) removed = style.layers.remove(shown);
    });
    await Future.wait([added, ?removed]);
    _grayline = (style: style, at: at);
    // The new picture draws next; a snapshot waits for that to settle.
    _busy();
    if (shown != null) await style.sources.remove(shown);
  }

  /// Under the basemap's labels, so place names stay legible at night, and
  /// under HaLo's own layers, which go on top of the style.
  static String? _firstLabelLayer(ml.StyleController style) =>
      style.layers.where((layer) => layer.type == 'symbol' && !layer.id.startsWith('halo-')).firstOrNull?.id ??
      style.layers.where((layer) => layer.id.startsWith('halo-')).firstOrNull?.id;

  /// Puts HaLo's sources and layers on a style that has just loaded. Data
  /// that changes meanwhile is sent once they are in: until then there is no
  /// source to send it to.
  Future<void> _onStyleLoaded(ml.StyleController style) async {
    _unready();
    final generation = ++_styleGeneration;
    final ready = _ready;
    final (markers, lines, shapes, split) = (widget.markers, widget.lines, widget.shapes, _split);
    final layers = <String, ml.StyleLayer>{};
    final paintedWith = _paint;
    try {
      style
        ..setProjection(.literal(widget.projection == MapProjection.globe ? ml.MapProjection.globe : ml.MapProjection.mercator))
        // The sky's colors without its atmosphere: the globe's shading
        // lights it instead, under the labels.
        ..setSky({...mapSky, 'atmosphere-blend': 0})
        ..setGlobeShading(nativeGlobeShading);
      final steps = <Future<void> Function()>[
        () => style.sources.add(ml.GeoJsonSource.data(id: nativeShapesSource, data: .json(nativeShapesJson(shapes)))),
        () => style.sources.add(ml.GeoJsonSource.data(id: nativeLinesSource, data: .json(nativeLinesJson(split.tiled)))),
        () async {
          for (final (id, json) in _markerSources(markers)) {
            await style.sources.add(ml.GeoJsonSource.data(id: id, data: .json(json)));
          }
        },
        for (final json in nativeMapLayers(paintedWith))
          () {
            final layer = ml.StyleLayer.fromJson(json);
            layers[layer.id] = layer;
            return style.layers.add(layer);
          },
      ];
      for (final step in steps) {
        if (generation != _styleGeneration || !mounted) return;
        await step();
      }
    } catch (error) {
      if (!ready.isCompleted) ready.completeError(const MapSnapshotException('the map never came up'));
      // Without HaLo's layers the map shows none of HaLo's data.
      if (generation == _styleGeneration && mounted) _noStyle();
      rethrow;
    }
    if (generation != _styleGeneration || !mounted) return;
    _style = style;
    _layers.addAll(layers);
    _painted = paintedWith;
    _fitToData();
    _reportCamera();
    _applyPaint();
    unawaited(_applyGrayline());
    _overlays.attach(style);
    _overlaysMoved();
    // The markers are dots until their glyphs and pills are drawn; the first
    // pass of the data draws them, and sends whatever changed meanwhile. The
    // map is ready once it has, so a picture never catches the dots; one
    // that failed was reported, and leaves the map unready.
    if (!await _updateData()) return;
    if (generation != _styleGeneration || !mounted) return;
    // What was just added draws next; a snapshot waits for that to settle.
    _busy();
    if (!ready.isCompleted) ready.complete();
    _styleFailed = false;
    _retry?.cancel();
    _retry = null;
    _retryDelay = _firstRetry;
    _readyWatchdog.markReady();
    if (_unavailable) setState(() => _unavailable = false);
  }

  /// Whether a pass is running; the callers waiting on the next full pass,
  /// once one is asked for; and whether the spread markers moved since the
  /// running pass started.
  bool _updating = false;
  Completer<bool>? _fullPass;
  bool _placeAgain = false;

  /// Sends the data, or with [placedOnly] only where the spread markers are
  /// drawn, one pass at a time, the latest data winning: a pass that draws
  /// new pills takes longer than one that draws none, and two at once would
  /// let the older finish last, or release an image the newer one draws
  /// with. A full pass answers whether it sent the data, once it has; a
  /// placed one at once, since frames come faster than passes, and waiting
  /// on them would last as long as a pinch does.
  Future<bool> _updateData({bool placedOnly = false}) {
    final Future<bool> sent;
    if (placedOnly) {
      _placeAgain = true;
      sent = Future.value(true);
    } else {
      sent = (_fullPass ??= Completer<bool>()).future;
    }
    if (!_updating) unawaited(_runUpdates());
    return sent;
  }

  Future<void> _runUpdates() async {
    _updating = true;
    try {
      while (mounted && (_fullPass != null || _placeAgain)) {
        final full = _fullPass;
        _fullPass = null;
        _placeAgain = false;
        final style = _style;
        try {
          await (full != null ? _sendData() : _sendPlaced());
          full?.complete(true);
        } catch (error, stack) {
          // As the GL script reports its own; a style taken down mid-pass
          // cancels what was sent to it, and the next style has its own
          // pass. Thrown on instead, the data asked for meanwhile is never
          // sent.
          if (identical(style, _style) && mounted) {
            MapErrorReporter.report(backend: 'native', kind: 'deferred-update', message: 'sending the data failed: $error', stack: stack);
          }
          full?.complete(false);
        }
      }
    } finally {
      _updating = false;
      // Gone: nothing will be sent.
      _fullPass?.complete(false);
      _fullPass = null;
    }
  }

  /// Sends the data to a style that has HaLo's sources, stopping if that
  /// style is replaced meanwhile; the next one gets it as it loads.
  Future<void> _sendData() async {
    final style = _style;
    if (style == null) return;
    final generation = _styleGeneration;
    _busy();
    _fitToData();
    final markers = widget.markers;
    await _registerImages(style, markers, generation);
    _spreading.layout(widget.spreadOverlaps ? markers : null);
    for (final (id, json) in [
      (nativeShapesSource, nativeShapesJson(widget.shapes)),
      (nativeLinesSource, nativeLinesJson(_split.tiled)),
      ..._markerSources(markers),
    ]) {
      if (generation != _styleGeneration || !identical(style, _style)) return;
      await style.sources.updateGeoJsonData(id, .json(json));
    }
    if (generation == _styleGeneration && identical(style, _style)) _releaseImages(style, markers);
  }

  /// Sends where the spread markers are drawn, and their leaders: the
  /// sources the last [_sendData] sent them in, the current QSO's aside,
  /// since it is never moved.
  Future<void> _sendPlaced() async {
    final style = _style;
    final markers = _spreading.markers;
    if (style == null || markers == null) return;
    final generation = _styleGeneration;
    _busy();
    for (final (id, json) in _markerSources(markers)) {
      if (id == nativePillsHighlightSource) continue;
      if (generation != _styleGeneration || !identical(style, _style)) return;
      await style.sources.updateGeoJsonData(id, .json(json));
    }
  }

  // Clipped as the webview's map is at its edges: the popup and the polar
  // lines are widgets over the map, and a popup near an edge would otherwise
  // spill over what lies around the pane.
  @override
  Widget build(BuildContext context) => ClipRect(
    child: Stack(
      fit: StackFit.expand,
      children: [
        // The same starry space as the GL backends' CSS backdrop, showing
        // wherever the map leaves its texture transparent around the globe.
        const CustomPaint(painter: _SpacePainter()),
        _framed(
          RepaintBoundary(
            key: _mapKey,
            child: _cursor(
              ml.MapLibreMap(
                key: ValueKey((widget.isDark, _mapGeneration)),
                options: ml.MapOptions(
                  style: .url(_shownStyle(widget)),
                  initCamera: _initCamera,
                  movements: const ml.MapMovements(rotate: _turning, pitch: _turning),
                ),
                onMapCreated: (controller) => _controller = controller,
                onStyleLoaded: _onStyleLoaded,
                onCameraMoveStart: (_) => _busy(),
                onCameraMove: _onCameraMove,
                onCameraMoveEnd: _onCameraMoveEnd,
                onIdle: (_) => _onIdle(),
                onError: _onError,
                // A framed map is a picture: its postcard draws the popup.
                onClick: widget.frame == null ? _onClick : null,
                onPointerMove: widget.frame == null ? _onPointerMove : null,
                children: [
                  if (_polarNight case final night? when widget.projection == MapProjection.globe) NativePolarGrayline(night: night, dark: widget.isDark),
                  if (widget.projection == MapProjection.globe && _split.polar.isNotEmpty)
                    NativePolarLines(arcs: _split.polar, opacity: nativeLinesOpacity(widget.lines), highlighted: _paint.highlighted),
                  if (_popup case final marker? when widget.frame == null) _NativePopup(marker: marker, globe: widget.projection == MapProjection.globe),
                  // A framed map is a picture, whose postcard credits it.
                  if (widget.frame == null)
                    NativeMapCredits(
                      overlays: mapOverlaysCredits(widget.overlays ?? MapOverlays.none, context.t),
                      outlines: mapOutlinesCredit(context.t, widget.shapes),
                      alignment: widget.creditsLeft ? Alignment.bottomLeft : Alignment.bottomRight,
                    ),
                ],
              ),
            ),
          ),
        ),
        // Over the map, which stays up to come back when its style does.
        if (_unavailable) const Positioned.fill(child: MapUnavailableState()),
      ],
    ),
  );

  /// The hand over a marker, as the GL map shows it; elsewhere, the map's own.
  Widget _cursor(Widget map) => MouseRegion(
    cursor: _hovering && !_pressed ? SystemMouseCursors.click : MouseCursor.defer,
    onEnter: (_) => _pointerInside = true,
    onExit: (_) {
      _pointerInside = false;
      _hoverPending = null;
      if (_hovering) setState(() => _hovering = false);
    },
    child: Listener(
      onPointerDown: (_) => setState(() => _pressed = true),
      onPointerUp: (_) => setState(() => _pressed = false),
      onPointerCancel: (_) => setState(() => _pressed = false),
      child: map,
    ),
  );

  /// A framed map lays out at the frame's size whatever space it is given,
  /// and is scaled to fit, so its preview and its snapshot differ only in
  /// resolution.
  Widget _framed(Widget map) {
    final frame = widget.frame;
    if (frame == null) return map;
    return FittedBox(
      child: SizedBox(width: frame.width, height: frame.height, child: map),
    );
  }
}

class _SpacePainter extends CustomPainter {
  const _SpacePainter();

  @override
  void paint(Canvas canvas, Size size) => paintMapSpaceBackground(canvas, size, pixelRatio: 1);

  @override
  bool shouldRepaint(_SpacePainter oldDelegate) => false;
}

/// How far from its marker a popup's tip ends: the GL script's popup
/// offset, and for a corner anchor, as GL scales it, that offset along the
/// diagonal.
const _popupOffset = 12.0;
final _popupCornerOffset = (_popupOffset / sqrt2).roundToDouble();

/// Where a popup sits against its marker, as GL's Popup names its anchors:
/// the side of the popup that faces the marker.
enum _PopupAnchor { bottom, top, left, right, bottomLeft, bottomRight, topLeft, topRight }

/// The open popup over its marker, in a [ml.MapLibreMap]'s children, where
/// the map's controller and the camera of the frame on screen are at hand:
/// it moves with the map's image, frame by frame. Above its marker unless
/// that leaves the map, then turned the way GL's Popup turns, which needs
/// the popup's size: it is measured on its first frame, unseen. Hidden while
/// its marker is on the back of the globe, as GL's is.
class _NativePopup extends StatefulWidget {
  final MapMarkerData marker;
  final bool globe;

  const _NativePopup({required this.marker, required this.globe});

  @override
  State<_NativePopup> createState() => _NativePopupState();
}

class _NativePopupState extends State<_NativePopup> {
  final _measured = GlobalKey();
  Size? _size;

  @override
  void didUpdateWidget(_NativePopup old) {
    super.didUpdateWidget(old);
    if (old.marker.id != widget.marker.id) _size = null;
  }

  /// GL's Popup `_getAnchor`: below the marker when it doesn't fit above,
  /// above when it doesn't fit below, and to one side near an edge.
  static _PopupAnchor _anchorFor(Offset at, Size popup, Size map) {
    final vertical = at.dy - _popupOffset < popup.height
        ? 'top'
        : at.dy > map.height - popup.height
        ? 'bottom'
        : '';
    final horizontal = at.dx < popup.width / 2
        ? 'left'
        : at.dx > map.width - popup.width / 2
        ? 'right'
        : '';
    return switch ((vertical, horizontal)) {
      ('top', 'left') => _PopupAnchor.topLeft,
      ('top', 'right') => _PopupAnchor.topRight,
      ('bottom', 'left') => _PopupAnchor.bottomLeft,
      ('bottom', 'right') => _PopupAnchor.bottomRight,
      ('top', _) => _PopupAnchor.top,
      ('', 'left') => _PopupAnchor.left,
      ('', 'right') => _PopupAnchor.right,
      _ => _PopupAnchor.bottom,
    };
  }

  @override
  Widget build(BuildContext context) {
    final controller = ml.MapController.maybeOf(context);
    // Read here for the rebuild on every frame the camera moves, too.
    final camera = ml.CameraPosition.maybeOf(context);
    if (controller == null || camera == null) return const SizedBox.shrink();
    final marker = widget.marker;
    final at = controller.toScreenLocation(ml.Geographic(lon: marker.longitude, lat: marker.latitude));
    final size = _size;
    if (size == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final measured = _measured.currentContext?.size;
        if (mounted && measured != null) setState(() => _size = measured);
      });
    }
    return IgnorePointer(
      child: LayoutBuilder(
        builder: (context, constraints) {
          // The engine places a point on the back of the globe as if seen
          // through it, up to the zoom the globe is gone, past where
          // [mapGlobePoint] matches it: until then the test hides only points
          // the map is too close in to show. The test needs no bearing, but a
          // tilted globe has another horizon; there the engine's place
          // stands, as the polar lines step aside.
          if (widget.globe && camera.zoom < mapGlobeFlatAtZoom && camera.pitch == 0) {
            final view = MapCameraPosition(latitude: camera.center.lat.toDouble(), longitude: camera.center.lon.toDouble(), zoom: camera.zoom);
            if (mapGlobePoint(view, constraints.biggest, GridLocation(marker.latitude, marker.longitude)) == null) {
              return const SizedBox.shrink();
            }
          }
          final anchor = size == null ? _PopupAnchor.bottom : _anchorFor(at, size, constraints.biggest);
          final corner = _popupCornerOffset;
          // The offset from the marker, and how far the popup is shifted by
          // its own size, per anchor: GL's anchorTranslate and offsets.
          final (offset, shift) = switch (anchor) {
            _PopupAnchor.bottom => (const Offset(0, -_popupOffset), const Offset(-0.5, -1)),
            _PopupAnchor.top => (const Offset(0, _popupOffset), const Offset(-0.5, 0)),
            _PopupAnchor.left => (const Offset(_popupOffset, 0), const Offset(0, -0.5)),
            _PopupAnchor.right => (const Offset(-_popupOffset, 0), const Offset(-1, -0.5)),
            _PopupAnchor.bottomLeft => (Offset(corner, -corner), const Offset(0, -1)),
            _PopupAnchor.bottomRight => (Offset(-corner, -corner), const Offset(-1, -1)),
            _PopupAnchor.topLeft => (Offset(corner, corner), Offset.zero),
            _PopupAnchor.topRight => (Offset(-corner, corner), const Offset(-1, 0)),
          };
          return SizedBox.expand(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: at.dx + offset.dx,
                  top: at.dy + offset.dy,
                  child: FractionalTranslation(
                    translation: shift,
                    child: Opacity(
                      opacity: size == null ? 0 : 1,
                      child: KeyedSubtree(
                        key: _measured,
                        child: _GlPopup(marker: marker, anchor: anchor),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// MapLibre GL's popup as the webview map shows it (maplibre-gl.css, with
/// mapbox_webview_map_view.dart's padding and corners, and the GL script's
/// `showPopup`): white, a faint shadow, its tip on the side that faces the
/// marker, square at a corner anchor's corner; 13-pixel text in #333, the
/// title bold, the band bold in its colour. Not the app's theme: it matches
/// the other backend's map.
class _GlPopup extends StatelessWidget {
  final MapMarkerData marker;
  final _PopupAnchor anchor;

  const _GlPopup({required this.marker, required this.anchor});

  @override
  Widget build(BuildContext context) {
    const bold = TextStyle(fontWeight: FontWeight.w700);
    const round = Radius.circular(8);
    final hasDetail = marker.popupDetailPrefix.isNotEmpty || marker.popupBand.isNotEmpty || marker.popupDetailSuffix.isNotEmpty;
    final card = Container(
      constraints: const BoxConstraints(maxWidth: 240),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: Space.sm),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: anchor == _PopupAnchor.topLeft ? Radius.zero : round,
          topRight: anchor == _PopupAnchor.topRight ? Radius.zero : round,
          bottomLeft: anchor == _PopupAnchor.bottomLeft ? Radius.zero : round,
          bottomRight: anchor == _PopupAnchor.bottomRight ? Radius.zero : round,
        ),
        boxShadow: const [BoxShadow(color: Color(0x1A000000), offset: Offset(0, 1), blurRadius: 2)],
      ),
      child: DefaultTextStyle(
        style: const TextStyle(fontSize: 13, color: Color(0xFF333333)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(marker.popupTitle.isEmpty ? marker.label : marker.popupTitle, style: bold),
            if (hasDetail)
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: marker.popupDetailPrefix),
                    TextSpan(
                      text: marker.popupBand,
                      style: bold.copyWith(color: marker.color),
                    ),
                    TextSpan(text: marker.popupDetailSuffix),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
    final sideways = anchor == _PopupAnchor.left || anchor == _PopupAnchor.right;
    final tip = CustomPaint(
      size: switch (anchor) {
        _PopupAnchor.bottom || _PopupAnchor.top => const Size(20, 10),
        _PopupAnchor.left || _PopupAnchor.right => const Size(10, 20),
        _ => const Size(10, 10),
      },
      painter: _PopupTipPainter(anchor),
    );
    final tipFirst = switch (anchor) {
      _PopupAnchor.top || _PopupAnchor.topLeft || _PopupAnchor.topRight || _PopupAnchor.left => true,
      _ => false,
    };
    final align = switch (anchor) {
      _PopupAnchor.bottomLeft || _PopupAnchor.topLeft => CrossAxisAlignment.start,
      _PopupAnchor.bottomRight || _PopupAnchor.topRight => CrossAxisAlignment.end,
      _ => CrossAxisAlignment.center,
    };
    final children = tipFirst ? [tip, card] : [card, tip];
    return sideways
        ? Row(mainAxisSize: MainAxisSize.min, children: children)
        : Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: align, children: children);
  }
}

/// The popup's tip: a white triangle pointing at the marker, as GL's
/// border-drawn one; a right triangle at a corner anchor.
class _PopupTipPainter extends CustomPainter {
  final _PopupAnchor anchor;

  const _PopupTipPainter(this.anchor);

  @override
  void paint(Canvas canvas, Size size) {
    final (w, h) = (size.width, size.height);
    final points = switch (anchor) {
      _PopupAnchor.bottom => [Offset.zero, Offset(w, 0), Offset(w / 2, h)],
      _PopupAnchor.top => [Offset(0, h), Offset(w, h), Offset(w / 2, 0)],
      _PopupAnchor.left => [Offset(w, 0), Offset(w, h), Offset(0, h / 2)],
      _PopupAnchor.right => [Offset.zero, Offset(0, h), Offset(w, h / 2)],
      _PopupAnchor.bottomLeft => [Offset.zero, Offset(w, 0), Offset(0, h)],
      _PopupAnchor.bottomRight => [Offset.zero, Offset(w, 0), Offset(w, h)],
      _PopupAnchor.topLeft => [Offset.zero, Offset(0, h), Offset(w, h)],
      _PopupAnchor.topRight => [Offset(w, 0), Offset(0, h), Offset(w, h)],
    };
    canvas.drawPath(Path()..addPolygon(points, true), Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(_PopupTipPainter oldDelegate) => oldDelegate.anchor != anchor;
}
