// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Where a contact is, said in one line — "2,605 km to Santo Domingo, DN –
// Dominican Republic".
//
// A top-level function rather than a method on the logging panel because two
// surfaces compose the same line now: the call-info area, and the peer
// positions panel showing what other operating positions are working. Both
// answer it against THEIR OWN operation and settings, which is why the
// operation and the units come in as arguments — a distance is to wherever
// the reader is, and a line rendered once by the sender would be wrong for
// everybody else.

import 'package:flutter/widgets.dart';
import 'package:halo_core/halo_core.dart';

import 'package:halo_i18n/halo_i18n.dart';
import 'distance_format.dart';

/// How [guess]'s station is operating away from home — "Portable",
/// "🚢 Maritime Mobile" — from the lookup's `awayIndicator`, with app-polo's
/// call-info emoji for the three that have one. Null for a station at home.
String? awayDescription(BuildContext context, Map<String, dynamic>? guess) {
  final t = context.t.callInfo;
  return switch (asQsonString(guess?['awayIndicator'])) {
    'P' => t.awayPortable,
    'M' => t.awayMobile,
    'MM' => '🚢 ${t.awayMaritimeMobile}',
    'AM' => '✈️ ${t.awayAeronauticalMobile}',
    'PM' => '🪂 ${t.awayParachuteMobile}',
    _ => null,
  };
}

/// [line] tagged with how the station is operating — "~350 km to England
/// (Portable)" — or the description alone where [line] says nothing. A tag
/// after the place, never the place itself: "350 km to Portable" names
/// nowhere.
String? withAwayTag(BuildContext context, String? line, Map<String, dynamic>? guess) {
  final away = awayDescription(context, guess);
  if (away == null) return line;
  if (line == null || line.isEmpty) return away;
  return context.t.callInfo.withAway(place: line, away: away);
}

/// The location string for [guess] — distance (and bearing, if the setting is
/// on) to the contact, then a location label. The label is the location, or
/// the state where no location was given; country is shown only for DX
/// contacts, never our own entity. Untagged: a caller adds [withAwayTag]
/// where it shows the line on its own, and words it differently where the
/// line follows a name ("Joe in …", which must never end up "Joe in
/// Portable"). A distance from a centroid (not a real grid) is shown
/// approximate ("~") and rounded. Null when nothing is known.
String? callLocationLine(
  BuildContext context,
  Map<String, dynamic> guess, {
  required GridLocation? ourLocation,
  required bool miles,
  required bool showBearing,
  bool showReverseBearing = false,
  String? ourEntityPrefix,
}) {
  final t = context.t.loggingControls.info;
  final entityPrefix = asQsonString(guess['entityPrefix']);

  final resolved = locationForQsoInfoWithSource(
    exact: locationFromGuess(guess),
    grid: asQsonString(guess['grid']),
    entityPrefix: entityPrefix,
    state: asQsonString(guess['state']),
  );

  String? distStr;
  int? bearingDeg;
  int? reverseDeg;
  // Skip an entity-centroid distance for the largest countries — the country
  // center is a poor estimate; show a distance for them only once we know the
  // state (a state-centroid fix).
  final skipCentroid = resolved?.source == QsoLocationSource.entity && kLargeEntities.contains(entityPrefix);
  if (ourLocation != null && resolved != null && !skipCentroid) {
    final approximate = resolved.source.isApproximate;
    final km = distanceOnEarthKm(resolved.location, ourLocation);
    distStr = fmtDistance(approximate ? approxRoundedKm(km, miles: miles) : km, miles: miles);
    if (approximate) distStr = '~$distStr'; // centroid-based, not a real fix
    if (showBearing) {
      bearingDeg = bearingOnEarthDeg(ourLocation, resolved.location).round();
      // The great-circle bearing back to us — not bearing + 180° on a long path.
      if (showReverseBearing) reverseDeg = bearingOnEarthDeg(resolved.location, ourLocation).round();
    }
  }

  final location = [guess['location'], guess['state']].map((v) => asQsonString(v)?.trim()).nonNulls.where((s) => s.isNotEmpty).firstOrNull;
  final country = asQsonString(guess['country'])?.trim();
  // Location + country (country for DX only, never our own entity), joined
  // with an en dash rather than a bullet.
  final label = [
    if (location != null && location.isNotEmpty) location,
    if (country != null && country.isNotEmpty && entityPrefix != ourEntityPrefix) country,
  ].join(' – ');

  if (distStr != null && label.isNotEmpty) {
    // The distance's "to" flows straight into the place — "2,605 km to
    // Santo Domingo, DN – Dominican Republic".
    final phrase = bearingDeg == null
        ? t.distanceTo(distance: distStr)
        : reverseDeg == null
        ? t.distanceBearingTo(distance: distStr, bearing: bearingDeg)
        : t.distanceBearingsTo(distance: distStr, bearing: bearingDeg, reverse: reverseDeg);
    return '$phrase $label';
  }
  if (label.isNotEmpty) return label;
  // No place to point "to" — say the distance "away" instead ("15 km away").
  if (distStr != null) {
    return bearingDeg == null
        ? t.distanceAway(distance: distStr)
        : reverseDeg == null
        ? t.distanceBearingAway(distance: distStr, bearing: bearingDeg)
        : t.distanceBearingsAway(distance: distStr, bearing: bearingDeg, reverse: reverseDeg);
  }
  return null;
}
