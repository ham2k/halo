// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Where a place shows on a globe map, in Dart, for what Flutter draws over
// a MapLibre globe (the native map's polar lines and popup).

import 'dart:math';
import 'dart:ui' show Offset, Size;

import 'package:halo_core/halo_core.dart' show GridLocation;

import 'map_zoom_controller.dart' show MapCameraPosition;

/// MapLibre's default field of view, in radians (mln-rs `DEFAULT_FOV`; GL
/// JS's is the same).
const _fov = 0.6435011087932844;

/// The latitude where Web Mercator ends, past which the globe's scale stops
/// growing.
const _latitudeMax = 85.051128779806604;

/// The zoom from which the engine's globe turns into Web Mercator
/// (mln-rs `ProjectionDefinition::at_zoom`), where [mapGlobePoint] stops
/// matching it.
const mapGlobeFlattensAtZoom = 11.0;

/// The zoom from which the engine's map is all Web Mercator, its globe gone.
const mapGlobeFlatAtZoom = 12.0;

/// Where [point] shows on a globe map [size] across, looking as [camera]
/// does, as MapLibre's vertical perspective projection draws it
/// (mln-rs `globe_view_projection_matrix`): a sphere whose nearest point is
/// the map's centre, seen from [_fov]'s focal length in front of the screen.
/// Null past the globe's horizon. North-up and flat only: [camera]'s
/// bearing and pitch are not applied.
Offset? mapGlobePoint(MapCameraPosition camera, Size size, GridLocation point) {
  final lat0 = camera.latitude * pi / 180;
  final lon0 = camera.longitude * pi / 180;
  final (radius, focal) = (_globeRadius(camera), _focal(size));
  final (phi, dl) = (point.latitude * pi / 180, point.longitude * pi / 180 - lon0);
  final x = cos(phi) * sin(dl);
  final y = cos(lat0) * sin(phi) - sin(lat0) * cos(phi) * cos(dl);
  final z = sin(lat0) * sin(phi) + cos(lat0) * cos(phi) * cos(dl);
  // The tangent cone from the camera touches the sphere where z is this.
  if (z <= radius / (focal + radius)) return null;
  final scale = focal * radius / (focal + radius - radius * z);
  return size.center(Offset.zero) + Offset(x * scale, -y * scale);
}

/// The radius, on the screen, of the globe's outline in [mapGlobePoint]'s
/// projection: where the cone from the camera touches the sphere, at the
/// focal length (mln-rs `GlobeShadingPass`'s disc). Its centre is the map's.
double mapGlobeDiscRadius(MapCameraPosition camera, Size size) {
  final (radius, focal) = (_globeRadius(camera), _focal(size));
  // The camera's distance from the globe's centre, in its radii.
  final distance = (focal + radius) / radius;
  return focal / sqrt(distance * distance - 1);
}

/// The globe's radius in pixels at [camera]'s zoom.
double _globeRadius(MapCameraPosition camera) => 512 * pow(2, camera.zoom) / (2 * pi) / cos(min((camera.latitude * pi / 180).abs(), _latitudeMax * pi / 180));

/// The distance from the camera to the screen, in pixels.
double _focal(Size size) => 0.5 * size.height / tan(_fov / 2);
