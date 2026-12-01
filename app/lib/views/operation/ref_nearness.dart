// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Whether a GPS fix is at a reference — which decides, in the setup sheet,
// whether the fix or the reference's published point is the operation's
// location (docs/design/locations.md, "GPS or the reference").

import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart' show Colors;
import 'package:halo_core/halo_core.dart';

import '../../services/error_reporting_service.dart';
import '../../services/geoshape_service.dart';
import '../../services/outline_grid_service.dart';
import '../map/map_marker_data.dart';
import '../map/ref_shapes.dart';

/// How far past a reference's outline, or its activation radius, a fix still
/// counts as at it: a phone's fix wanders, and an outline is simplified.
const refEdgeMarginMeters = 500.0;

/// How far from a reference's point a fix still counts as at it, for one
/// that publishes no outline and no radius. Most parks are smaller, but the
/// point may sit anywhere in one, and a fix taken in the next town over is
/// further still.
const refPointMarginKm = 10.0;

/// How long the outline may take before the check falls back to the radius
/// or the point: the operator has just picked the reference and is waiting.
const refOutlineWait = Duration(seconds: 4);

/// How far a fix is from a reference, and whether that counts as at it —
/// [near] null when nothing could decide it (see [refNearness]).
typedef RefNearness = ({double km, bool? near});

/// How far [fix] is from [ref] — 0 inside its outline or radius — and
/// whether that counts as at it. Null when [ref] has no location to measure
/// against.
///
/// The outline answers first — a POTA park's from the bundles [outlineGrid]
/// keeps for the nearby search, any other from [geoshapes] when it arrives
/// in time — then the program's activation radius around the point, then the
/// point (or the center of its square) on its own, each with its own margin.
///
/// The bundles come first for a park because they are already on the device
/// for the search that offered it, while its whole outline is a fetch of up
/// to megabytes that can outlast [outlineWait].
///
/// The point's margin is a guess at a reference's size, so it decides "near"
/// only for a reference known to publish no outline. One whose outline could
/// not be read — offline, nothing kept, a fetch outlasting [outlineWait] —
/// answers `near: null` within it rather than claim a fix up to
/// [refPointMarginKm] away is at the park. Past it, the answer is still
/// "away": the operator is asked either way.
Future<RefNearness?> refNearness(
  Map<String, dynamic> ref,
  GridLocation fix, {
  OutlineGridService? outlineGrid,
  GeoshapeService? geoshapes,
  Duration outlineWait = refOutlineWait,
}) async {
  var outlineUnread = false;
  final park = ref['ref'];
  if (outlineGrid != null && ref['type'] == OutlineGridService.potaActivationType && park is String) {
    final answer = await _within(outlineGrid.distanceKmToPark(park, fix, radiusKm: refPointMarginKm), outlineWait);
    if (answer?.km case final km?) return (km: km, near: km * 1000 <= refEdgeMarginMeters);
    if (answer == null || !answer.settled) outlineUnread = true;
  }
  if (geoshapes != null) {
    final shape = await _within(geoshapes.shapeForRef(ref), outlineWait);
    if (shape != null) {
      if (_outlineDistanceMeters(shape, fix) case final meters?) return (km: meters / 1000, near: meters <= refEdgeMarginMeters);
    }
    if (shape == null || !shape.resolved) outlineUnread = true;
  }
  final point = refLocation(ref);
  if (point == null) return null;
  final km = distanceOnEarthKm(fix, point);
  final radius = locationFromLatLon(ref['lat'], ref['lon']) == null ? null : activationRadiusMeters(ref);
  if (radius != null) {
    final past = km * 1000 - radius;
    return (km: past <= 0 ? 0.0 : past / 1000, near: past <= refEdgeMarginMeters);
  }
  if (km > refPointMarginKm) return (km: km, near: false);
  return (km: km, near: outlineUnread ? null : true);
}

/// [future]'s answer, or null when it takes longer than [wait]. The work goes
/// on after that, and what it fetches is kept for the next ask — and a
/// failure it meets later is still reported, since nobody is left waiting to.
Future<T?> _within<T>(Future<T> future, Duration wait) async {
  try {
    return await future.timeout(wait);
  } on TimeoutException {
    unawaited(future.then((_) {}, onError: (Object e, StackTrace stack) => ErrorReportingService.report(e, stack, context: 'refNearness:late')));
    return null;
  }
}

/// The distance from [fix] to [shape]'s outline in meters, 0 inside it, or
/// null when it holds none.
double? _outlineDistanceMeters(Geoshape shape, GridLocation fix) {
  final geojson = shape.geojson;
  if (geojson == null) return null;
  final Object? document;
  try {
    document = jsonDecode(geojson);
  } on FormatException {
    return null;
  }
  final shapes = mapShapesFromGeojson(document, idPrefix: 'nearness', color: Colors.transparent);
  var nearest = double.infinity;
  for (final shape in shapes) {
    final (:edgeDistance, :inside, size: _) = measureShape(shape, fix);
    if (inside) return 0;
    if (edgeDistance < nearest) nearest = edgeDistance;
  }
  return nearest.isFinite ? nearest : null;
}
