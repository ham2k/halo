// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Great-circle math and QSO location resolution for the Map tab — the Dart
// ports of @ham2k/lib-geo-tools' distanceOnEarth/fmtDistance/
// locationForQSONInfo and app-polo's geodesic line interpolation
// (MapboxMapWithQSOs' _generateGeodesicPoints), kept in core Dart for the
// same reason as grid.dart: the map is core UI, not extension territory.

import 'dart:math';

import 'entity_locations.dart';
import 'grid.dart';

const _earthRadiusKm = 6371.0;

/// For unit conversion by display code — formatting (separators, unit
/// labels) is the app layer's job, where locale and i18n live.
const kmPerMile = 1.609344;

double _deg2rad(double deg) => deg * pi / 180;

/// Haversine distance between two points, in kilometers.
double distanceOnEarthKm(GridLocation a, GridLocation b) {
  final lat1 = _deg2rad(a.latitude);
  final lon1 = _deg2rad(a.longitude);
  final lat2 = _deg2rad(b.latitude);
  final lon2 = _deg2rad(b.longitude);
  final sinLat = sin((lat2 - lat1) / 2);
  final sinLon = sin((lon2 - lon1) / 2);
  final h = sinLat * sinLat + cos(lat1) * cos(lat2) * sinLon * sinLon;
  return _earthRadiusKm * 2 * atan2(sqrt(h), sqrt(1 - h));
}

/// Initial great-circle bearing from [from] to [to], in degrees clockwise
/// from true north (0–360). The port of @ham2k/lib-geo-tools' bearingForQSON,
/// used by the logging panel's call-info line when the "show bearing" setting
/// is on.
double bearingOnEarthDeg(GridLocation from, GridLocation to) {
  final lat1 = _deg2rad(from.latitude);
  final lat2 = _deg2rad(to.latitude);
  final dLon = _deg2rad(to.longitude - from.longitude);
  final y = sin(dLon) * cos(lat2);
  final x = cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(dLon);
  final deg = atan2(y, x) * 180 / pi;
  return (deg + 360) % 360;
}

/// Which source [locationForQsoInfoWithSource] used — `exact` is a real
/// coordinate, `grid` the center of a square the station is somewhere inside;
/// `region` (state/province centroid) and `entity` (DXCC centroid) are coarse
/// enough that display code marks them approximate or suppresses them.
enum QsoLocationSource { exact, grid, region, entity }

extension QsoLocationSourceProximity on QsoLocationSource {
  /// Whether the location is a centroid standing in for a station that could
  /// be anywhere in a state or a country — a distance or bearing computed
  /// from one is not a fact about the station, and display code says so.
  ///
  /// A `grid` fix is NOT approximate by this measure even though a square has
  /// real width: the station is inside it, which is what the operator was
  /// told and what app-polo's map has always drawn.
  bool get isApproximate => this == QsoLocationSource.region || this == QsoLocationSource.entity;
}

/// Resolves the best-available coordinates for one end of a QSO: the [exact]
/// coordinate when the record carries one, else the center of an actual grid
/// square, else — following app-polo's map — the state/province centroid for
/// `entityPrefix`+`state` (US/Canada/Australia), else the DXCC entity
/// centroid for `entityPrefix`, else null. Also reports which source produced
/// the location.
///
/// [exact] outranks [grid] rather than being a fallback for a missing one:
/// where both are present the coordinate is what the grid was derived FROM
/// (a GPS fix, a park's published position, a QRZ record), so decoding the
/// square instead would throw away the precision this whole path exists to
/// carry. Callers holding raw JSON parse it with [locationFromLatLon] first,
/// so "is this a usable coordinate?" is answered in one place.
({GridLocation location, QsoLocationSource source})? locationForQsoInfoWithSource({GridLocation? exact, String? grid, String? entityPrefix, String? state}) {
  if (exact != null) return (location: exact, source: QsoLocationSource.exact);
  if (grid != null && !isPlaceholderGrid(grid)) {
    if (gridToLocation(grid) case final location?) {
      return (location: location, source: QsoLocationSource.grid);
    }
  }
  if (entityPrefix == null || entityPrefix.isEmpty) return null;
  final region = state?.trim().toUpperCase();
  if (region != null && region.isNotEmpty) {
    if (entityRegionLocations['$entityPrefix-$region'] case final location?) {
      return (location: location, source: QsoLocationSource.region);
    }
  }
  if (entityLocations[entityPrefix] case final location?) {
    return (location: location, source: QsoLocationSource.entity);
  }
  return null;
}

/// The location alone (see [locationForQsoInfoWithSource]) — kept for callers
/// (e.g. the map) that don't need the source.
GridLocation? locationForQsoInfo({GridLocation? exact, String? grid, String? entityPrefix, String? state}) =>
    locationForQsoInfoWithSource(exact: exact, grid: grid, entityPrefix: entityPrefix, state: state)?.location;

/// How far, in widths of the Web Mercator world, the great circle may stray
/// from the straight segment a map draws between two of its points: about
/// half a pixel at zoom 6, on 512-pixel tiles. MapLibre draws a line's
/// segments straight in Web Mercator on the globe too, so the same measure
/// holds for both projections.
const greatCircleTolerance = 1.5e-5;

/// Points along the great circle from [start] to [end], split into multiple
/// polylines where the arc crosses the antimeridian (so a 2D map doesn't
/// draw a line smeared across the whole world). Each inner list is one
/// contiguous polyline. Returns an empty list for (near-)zero-length arcs.
///
/// As many points as the arc's bend needs and no more: a segment is halved
/// while the great circle strays from it by more than [tolerance] (see
/// [greatCircleTolerance]), so a short or nearly straight arc takes a
/// handful and one swinging up toward a pole takes hundreds.
List<List<GridLocation>> greatCirclePoints(GridLocation start, GridLocation end, {double tolerance = greatCircleTolerance}) {
  final lam1 = _deg2rad(start.longitude);
  final phi1 = _deg2rad(start.latitude);
  final lam2 = _deg2rad(end.longitude);
  final phi2 = _deg2rad(end.latitude);

  // Angular distance (haversine, on the unit sphere).
  final d = 2 * asin(sqrt(pow(sin((phi2 - phi1) / 2), 2) + cos(phi1) * cos(phi2) * pow(sin((lam2 - lam1) / 2), 2)));
  if (d < 1e-9) return const [];
  // (Near-)antipodal endpoints have no unique great-circle path, and the
  // slerp below divides by sin(d) ≈ 0, producing garbage points smeared
  // across the map — skip the line rather than draw nonsense.
  if (pi - d < 1e-6) return const [];

  // Spherical interpolation at fraction f of the way along the arc.
  GridLocation pointAt(double f) {
    final a = sin((1 - f) * d) / sin(d);
    final b = sin(f * d) / sin(d);
    final x = a * cos(phi1) * cos(lam1) + b * cos(phi2) * cos(lam2);
    final y = a * cos(phi1) * sin(lam1) + b * cos(phi2) * sin(lam2);
    final z = a * sin(phi1) + b * sin(phi2);
    final lon = (atan2(y, x) * 180 / pi + 540) % 360 - 180;
    final lat = atan2(z, sqrt(x * x + y * y)) * 180 / pi;
    return GridLocation(lat, lon);
  }

  final points = <GridLocation>[pointAt(0)];
  void refine(double f0, GridLocation p0, double f1, GridLocation p1, int depth) {
    final fm = (f0 + f1) / 2;
    final pm = pointAt(fm);
    // A segment across the antimeridian is halved as far as it goes, so the
    // crossing below is placed between two close points.
    final crosses = (p1.longitude - p0.longitude).abs() > 180 && p0.latitude.abs() < 90 - 1e-9 && p1.latitude.abs() < 90 - 1e-9;
    if (depth < _greatCircleMaxDepth && (crosses || _mercatorStray(p0, pm, p1) > tolerance)) {
      refine(f0, p0, fm, pm, depth + 1);
      refine(fm, pm, f1, p1, depth + 1);
    } else {
      points.add(p1);
    }
  }

  // An even first split, every 20° of arc at most: an arc that crosses the
  // equator is an S in Mercator, and its middle can sit on the chord between
  // its ends however far the rest strays.
  final pieces = max(2, (d / (pi / 9)).ceil());
  final fractions = [for (var i = 1; i <= pieces; i++) i / pieces];
  // Ends half a turn of longitude apart lie on one meridian circle, and the
  // arc runs over the pole between them. The pole goes in as a point of its
  // own: past the tiles' edge the Mercator stray reads nothing to halve, so
  // no refinement would ever land on it, and the turn there would draw as a
  // jump across the map.
  final turn = (lam2 - lam1).abs() % (2 * pi);
  GridLocation? pole;
  double? poleAt;
  if ((turn - pi).abs() < 1e-9) {
    final north = phi1 + phi2 > 0;
    poleAt = (pi / 2 - (north ? phi1 : -phi1)) / d;
    pole = GridLocation(north ? 90 : -90, 0);
    if (poleAt > 0 && poleAt < 1) {
      final at = poleAt;
      fractions
        ..removeWhere((f) => (f - at).abs() < 1e-9)
        ..add(at)
        ..sort();
    }
  }
  var previous = points.first;
  var from = 0.0;
  for (final f in fractions) {
    final point = f == poleAt ? pole! : pointAt(f);
    refine(from, previous, f, point, 0);
    previous = point;
    from = f;
  }

  final segments = <List<GridLocation>>[[]];
  GridLocation? prev;

  for (var i = 0; i < points.length; i++) {
    final point = points[i];
    if (point.latitude.abs() > 90 - 1e-9) {
      // A pole has no longitude of its own (the sample's is atan2(0, 0)):
      // the arc arrives on one meridian and leaves on the opposite one. The
      // line ends at the pole on the way in and starts again there on the
      // way out, so no map draws the turn as a stroke along its top edge,
      // nor takes it for a crossing of the antimeridian.
      final before = prev?.longitude;
      final after = i + 1 < points.length ? points[i + 1].longitude : null;
      if (before != null) segments.last.add(GridLocation(point.latitude, before));
      if (after != null) {
        if (before != null) segments.add([]);
        segments.last.add(GridLocation(point.latitude, after));
      }
      prev = GridLocation(point.latitude, after ?? before ?? point.longitude);
      continue;
    }
    if (prev != null && (point.longitude - prev.longitude).abs() > 180) {
      // The arc jumped across the ±180° antimeridian between this point and
      // the previous one, which are a fraction of a degree apart there (see
      // `crosses` above): interpolate the crossing latitude by each point's
      // longitude-distance to the meridian, close the current polyline at the edge, and start a new
      // one on the other side.
      final prevGap = 180 - prev.longitude.abs();
      final gapSum = prevGap + (180 - point.longitude.abs());
      final f = gapSum == 0 ? 0.5 : prevGap / gapSum;
      final crossingLat = prev.latitude + (point.latitude - prev.latitude) * f;
      final exitLon = prev.longitude < 0 ? -180.0 : 180.0;
      segments.last.add(GridLocation(crossingLat, exitLon));
      segments.add([GridLocation(crossingLat, -exitLon)]);
    }

    segments.last.add(point);
    prev = point;
  }
  return segments;
}

/// How many times [greatCirclePoints] may halve one of its first pieces.
const _greatCircleMaxDepth = 6;

/// How far [middle] sits from the straight segment between [a] and [b], in
/// widths of the Web Mercator world, with longitudes taken on [a]'s side of
/// the antimeridian.
double _mercatorStray(GridLocation a, GridLocation middle, GridLocation b) {
  double x(GridLocation p) {
    var longitude = p.longitude;
    while (longitude - a.longitude > 180) {
      longitude -= 360;
    }
    while (longitude - a.longitude < -180) {
      longitude += 360;
    }
    return longitude / 360;
  }

  double y(GridLocation p) {
    final phi = _deg2rad(p.latitude.clamp(-85.05112878, 85.05112878));
    return (1 - log(tan(pi / 4 + phi / 2)) / pi) / 2;
  }

  final (ax, ay, mx, my, bx, by) = (x(a), y(a), x(middle), y(middle), x(b), y(b));
  final (dx, dy) = (bx - ax, by - ay);
  final length = sqrt(dx * dx + dy * dy);
  if (length < 1e-12) return sqrt((mx - ax) * (mx - ax) + (my - ay) * (my - ay));
  return ((mx - ax) * dy - (my - ay) * dx).abs() / length;
}

/// A closed ring of [numPoints] + 1 points, [radiusKm] from [center] along
/// the ground — an activation radius drawn as an area on the map.
///
/// Longitudes are left unwrapped, so a ring near the antimeridian may run a
/// little past ±180 — unlike [greatCirclePoints], it is never split there: an
/// area cut in two is two open halves with nothing to fill.
List<GridLocation> circleOnEarth(GridLocation center, double radiusKm, {int numPoints = 64}) {
  final phi1 = _deg2rad(center.latitude);
  final lam1 = _deg2rad(center.longitude);
  final delta = radiusKm / _earthRadiusKm;
  GridLocation pointAt(double theta) {
    final phi2 = asin(sin(phi1) * cos(delta) + cos(phi1) * sin(delta) * cos(theta));
    final lam2 = lam1 + atan2(sin(theta) * sin(delta) * cos(phi1), cos(delta) - sin(phi1) * sin(phi2));
    return GridLocation(phi2 * 180 / pi, lam2 * 180 / pi);
  }

  // `i % numPoints`: the last point repeats the first exactly, so the ring
  // closes as GeoJSON and MapLibre require.
  return [for (var i = 0; i <= numPoints; i++) pointAt(2 * pi * (i % numPoints) / numPoints)];
}
