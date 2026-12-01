// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Whether a fix is at a reference decides whether the setup sheet asks the
// operator which location to use (docs/design/locations.md, "GPS or the
// reference"). The margins are the contract: a summit's radius is tight and
// a park with only a point is loose, and swapping or dropping either one
// asks about a station standing at its reference, or stays silent about one
// two towns away.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/services/outline_grid_service.dart';
import 'package:ham2k_logger/views/operation/ref_nearness.dart';

/// The bundles' answer for one park, whatever the point says; [settled]
/// false is a device that could not read every bundle around the fix.
class _Outlines implements OutlineGridService {
  _Outlines(this.km, {this.settled = true});
  final double? km;
  final bool settled;

  @override
  Future<({double? km, bool settled})> distanceKmToPark(String park, GridLocation point, {required double radiusKm}) async => (km: km, settled: settled);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

const _summit = GridLocation(44.27, -71.30);

/// [km] north of [_summit], along its meridian.
GridLocation _north(double km) => GridLocation(_summit.latitude + km / 111.2, _summit.longitude);

void main() {
  group('a reference with an activation radius', () {
    final ref = {'type': 'sota', 'ref': 'W1/HA-001', 'lat': _summit.latitude, 'lon': _summit.longitude, 'activationRadiusInMeters': 100};

    test('is near within the radius and its margin', () async {
      final nearness = await refNearness(ref, _north(0.5));
      expect(nearness!.near, isTrue);
      expect(nearness.km, closeTo(0.4, 0.01), reason: 'measured from the edge of the radius, not the point');
    });

    test('is not near past them, though well inside the point margin', () async {
      final nearness = await refNearness(ref, _north(2));
      expect(nearness!.near, isFalse, reason: 'a radius says how far the program lets an activator be');
    });
  });

  group('a reference with only a point', () {
    final ref = {'type': 'pota', 'ref': 'US-0001', 'lat': _summit.latitude, 'lon': _summit.longitude};

    test('is near within ten kilometres', () async {
      expect((await refNearness(ref, _north(8)))!.near, isTrue, reason: 'the point may sit anywhere in a park');
    });

    test('is not near past them', () async {
      final nearness = await refNearness(ref, _north(15));
      expect(nearness!.near, isFalse);
      expect(nearness.km, closeTo(15, 0.1));
    });
  });

  // A park's whole outline is a fetch that can outlast the wait, and the
  // point's ten kilometres then call a park two towns away "near" — the
  // bundles already on the device for the nearby search answer first.
  group('a POTA park the outline bundles hold', () {
    final park = {'type': OutlineGridService.potaActivationType, 'ref': 'US-0003', 'lat': _summit.latitude, 'lon': _summit.longitude};

    test('is measured from its outline, not its point', () async {
      final nearness = await refNearness(park, _north(6.8), outlineGrid: _Outlines(6.8));
      expect(nearness!.near, isFalse, reason: 'within the point margin, but 6.8 km outside the park');
    });

    test('is near inside its outline, however far its point', () async {
      expect((await refNearness(park, _north(20), outlineGrid: _Outlines(0)))!.near, isTrue);
    });

    test('is near within half a kilometre of its outline, and not past it', () async {
      expect((await refNearness(park, _north(20), outlineGrid: _Outlines(0.4)))!.near, isTrue, reason: 'a fix wanders, and an outline is simplified');
      expect((await refNearness(park, _north(20), outlineGrid: _Outlines(0.6)))!.near, isFalse);
    });

    test('falls back to its point when the bundles were all read and hold none of it', () async {
      expect((await refNearness(park, _north(6.8), outlineGrid: _Outlines(null)))!.near, isTrue);
    });

    // Offline, nothing kept: the point's ten kilometres would place the
    // station at a park whose edge may be anywhere — the operator decides.
    test('is undecided by its point when its outline could not be read', () async {
      final nearness = await refNearness(park, _north(6.8), outlineGrid: _Outlines(null, settled: false));
      expect(nearness!.near, isNull);
      expect(nearness.km, closeTo(6.8, 0.1), reason: 'still says how far the point is, for the question');
    });

    test('is still away past the point margin when its outline could not be read', () async {
      expect((await refNearness(park, _north(15), outlineGrid: _Outlines(null, settled: false)))!.near, isFalse);
    });
  });

  test('a reference with only a grid is measured from its square\'s center', () async {
    final ref = {'type': 'pota', 'ref': 'US-0002', 'grid': 'FN44ag'};
    final center = gridToLocation('FN44ag')!;
    expect((await refNearness(ref, center))!.near, isTrue);
    expect((await refNearness(ref, GridLocation(center.latitude + 0.3, center.longitude)))!.near, isFalse);
  });

  test('a reference with no location has nothing to measure against', () async {
    expect(await refNearness({'type': 'contest', 'ref': 'CQWW'}, _summit), isNull);
  });
}
