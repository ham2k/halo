// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The filter the app sets on the node, so it sends fewer lines
// (docs/design/cluster.md § Node filters). It is a hint, never the last word:
// the node gets the union of what every subscriber asked for, so an extension
// is sent AT LEAST the spots it asked for, and still narrows what it shows.
// Every translation below therefore errs towards sending more — a filter
// that drops one spot a subscriber asked for is a bug, one that lets a few
// extra through is not.
//
// Each program's syntax is as its node answered it (K3LR for AR-Cluster 6.6,
// W3LPL for DXSpider 1.57, VE7CC-1 for CC Cluster 3.397).

import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart' as core;

/// The node software behind a session, as its command prompt names it.
enum ClusterProgram {
  arCluster('AR-Cluster'),
  dxSpider('DXSpider'),
  ccCluster('CC Cluster');

  const ClusterProgram(this.label);

  /// As extensions read it in `clusterStatus().node.program`.
  final String label;
}

/// Which of the Reverse Beacon Network's skimmer spots a subscriber wants.
/// None unless asked for, as on every node: they come by the thousand an
/// hour on a contest weekend.
enum ClusterSkimmers {
  /// CW, and the CW beacons they hear.
  cw,

  /// RTTY and PSK.
  digital,

  /// FT8 and FT4, the largest flood by far.
  ft,
}

const clusterContinents = {'NA', 'SA', 'EU', 'AF', 'AS', 'OC', 'AN'};

/// What a subscriber asks the node to send at least: spots on [bands]
/// (any band when null), by a spotter on [spotterContinents] (any when
/// null), and the [skimmers] spots named. Lines that are not spots are
/// never filtered here.
@immutable
class ClusterSpotFilter {
  const ClusterSpotFilter({this.bands, this.skimmers = const {}, this.spotterContinents});

  final Set<String>? bands;
  final Set<ClusterSkimmers> skimmers;
  final Set<String>? spotterContinents;

  /// The filter `filter` describes, or null for none. A band is one of the
  /// app's band names (`20m`, `70cm`); a continent one of
  /// [clusterContinents]. Anything else throws [FormatException].
  static ClusterSpotFilter? fromJson(Object? json) {
    if (json == null) return null;
    if (json is! Map) throw const FormatException('cluster: `filter` must be an object');
    final unknown = json.keys.where((key) => !const {'bands', 'skimmers', 'spotterContinents'}.contains(key));
    if (unknown.isNotEmpty) throw FormatException("cluster: unknown `filter` field '${unknown.first}'");
    final names = {for (final band in core.bands) band.name};
    for (final field in const ['bands', 'spotterContinents']) {
      // A filter for no band at all would be one for no spot: leaving the
      // field out is how a subscriber says any.
      if (json[field] is List && (json[field] as List).isEmpty) throw FormatException('cluster: `filter.$field` must name at least one; leave it out for any');
    }
    return ClusterSpotFilter(
      bands: _strings(json['bands'], 'bands', (band) => names.contains(band) ? band : null),
      skimmers: _strings(json['skimmers'], 'skimmers', (name) => ClusterSkimmers.values.where((s) => s.name == name).firstOrNull)?.toSet() ?? const {},
      spotterContinents: _strings(json['spotterContinents'], 'spotterContinents', (c) => clusterContinents.contains(c.toUpperCase()) ? c.toUpperCase() : null),
    );
  }

  static Set<T>? _strings<T>(Object? value, String field, T? Function(String) parse) {
    if (value == null) return null;
    if (value is! List) throw FormatException('cluster: `filter.$field` must be a list');
    final parsed = <T>{};
    for (final item in value) {
      final known = item is String ? parse(item) : null;
      if (known == null) throw FormatException("cluster: unknown `filter.$field` value '$item'");
      parsed.add(known);
    }
    return parsed;
  }

  /// What the node has to send for every one of [filters] to get what it
  /// asked for: per field, the union, and a field one of them leaves open
  /// stays open. Wider than any of them, which is the point — the node
  /// filter can only be set once for the session. Null for no filters.
  static ClusterSpotFilter? union(Iterable<ClusterSpotFilter> filters) {
    if (filters.isEmpty) return null;
    Set<String>? join(Iterable<Set<String>?> sets) => sets.any((s) => s == null) ? null : {for (final s in sets) ...s!};
    return ClusterSpotFilter(
      bands: join(filters.map((f) => f.bands)),
      skimmers: {for (final f in filters) ...f.skimmers},
      spotterContinents: join(filters.map((f) => f.spotterContinents)),
    );
  }

  Map<String, dynamic> toJson() => {
    if (bands != null)
      'bands': [
        for (final band in core.bands)
          if (bands!.contains(band.name)) band.name,
      ],
    'skimmers': [
      for (final s in ClusterSkimmers.values)
        if (skimmers.contains(s)) s.name,
    ],
    if (spotterContinents != null)
      'spotterContinents': [
        for (final c in clusterContinents)
          if (spotterContinents!.contains(c)) c,
      ],
  };

  @override
  bool operator ==(Object other) =>
      other is ClusterSpotFilter &&
      setEquals(other.bands, bands) &&
      setEquals(other.skimmers, skimmers) &&
      setEquals(other.spotterContinents, spotterContinents);

  @override
  int get hashCode => Object.hash(
    bands == null ? null : Object.hashAllUnordered(bands!),
    Object.hashAllUnordered(skimmers),
    spotterContinents == null ? null : Object.hashAllUnordered(spotterContinents!),
  );
}

/// The commands that set [filter] on a [program] node, and what the node
/// will then actually let through — [filter] or wider, where the program
/// cannot say all of it. Each starts by clearing what the call had set
/// there before: a filter the operator left on the node would otherwise
/// narrow it further, past what anyone asked for.
({List<String> commands, ClusterSpotFilter applied}) clusterNodeFilterCommands(ClusterProgram program, ClusterSpotFilter filter) => switch (program) {
  ClusterProgram.arCluster => _arCluster(filter),
  ClusterProgram.dxSpider => _dxSpider(filter),
  ClusterProgram.ccCluster => _ccCluster(filter),
};

/// The app's own edges for [names]: generous, the widest any region uses,
/// so a spot the app calls 40 m is one the node sends for 40 m.
Iterable<core.BandInfo> _edges(Set<String> names) => core.bands.where((band) => names.contains(band.name));

String _khz(double khz) => khz == khz.roundToDouble() ? khz.toStringAsFixed(0) : '$khz';

/// One expression: `SET DX FILTER` with nothing after it clears the filter,
/// and a filter that does not opt in to FT spots (`FtSkimmer`) leaves them
/// out.
({List<String> commands, ClusterSpotFilter applied}) _arCluster(ClusterSpotFilter filter) {
  final clauses = <String>[
    if (filter.bands != null) '(${_edges(filter.bands!).map((b) => '(Freq>=${_khz(b.minKHz)} And Freq<=${_khz(b.maxKHz)})').join(' Or ')})',
    if (filter.spotterContinents != null)
      'SpotterCont=[${[for (final c in clusterContinents)
        if (filter.spotterContinents!.contains(c)) c].join(',')}]',
    '(${['Not Skimmer', if (filter.skimmers.contains(ClusterSkimmers.cw) && filter.skimmers.contains(ClusterSkimmers.digital)) 'Skimmer' else if (filter.skimmers.contains(ClusterSkimmers.cw)) '(Skimmer And Mode=[CW])' else if (filter.skimmers.contains(ClusterSkimmers.digital)) '(Skimmer And Mode=[RTTY,PSK])', if (filter.skimmers.contains(ClusterSkimmers.ft)) 'FtSkimmer'].join(' Or ')})',
  ];
  return (commands: ['SET DX FILTER ${clauses.join(' And ')}'], applied: filter);
}

/// The CQ zones each continent's stations are in — every zone with any of
/// them, so a few from a neighbouring continent come along (zone 20 is
/// Europe's Balkans and Asia's Turkey and Cyprus, zone 12 Chile and
/// Easter Island). DXSpider filters by
/// zone, not continent.
const _cqZones = {
  'NA': [1, 2, 3, 4, 5, 6, 7, 8, 40],
  'SA': [9, 10, 11, 12, 13],
  'EU': [14, 15, 16, 17, 20, 40],
  'AF': [33, 34, 35, 36, 37, 38, 39],
  'AS': [17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28],
  'OC': [12, 27, 28, 29, 30, 31, 32],
  'AN': [12, 13, 29, 30, 32, 38, 39],
};

/// One `accept/spots` line, and the skimmer categories, which are a setting
/// of their own: the spot filter applies to skimmer spots too, but does not
/// turn them on.
({List<String> commands, ClusterSpotFilter applied}) _dxSpider(ClusterSpotFilter filter) {
  final zones = filter.spotterContinents == null ? null : ({for (final c in filter.spotterContinents!) ...?_cqZones[c]}.toList()..sort());
  final terms = [
    if (filter.bands != null) 'on ${_edges(filter.bands!).map((b) => '${_khz(b.minKHz)}/${_khz(b.maxKHz)}').join(',')}',
    if (zones != null) 'by_zone ${zones.join(',')}',
  ];
  final skimmers = [
    if (filter.skimmers.contains(ClusterSkimmers.cw)) 'cw beacon',
    if (filter.skimmers.contains(ClusterSkimmers.digital)) 'rtty psk',
    if (filter.skimmers.contains(ClusterSkimmers.ft)) 'ft',
  ];
  return (
    commands: [
      'clear/spots all',
      if (terms.isNotEmpty) 'accept/spots 1 ${terms.join(' and ')}',
      skimmers.isEmpty ? 'unset/skimmer' : 'set/skimmer ${skimmers.join(' ')}',
    ],
    applied: filter,
  );
}

/// CC Cluster's band tokens for the app's band names, with the modes it
/// takes for each: a pair it does not know (`160-RTTY`, `60-CW`, `30-SSB`)
/// is answered "Invalid Filter" and skipped. A band left out here is never
/// rejected, so it always comes through.
const _ccBands = {
  '160m': ('160', ['CW', 'SSB']),
  '80m': ('80', ['CW', 'SSB', 'RTTY']),
  '60m': ('60', ['SSB']),
  '40m': ('40', ['CW', 'SSB', 'RTTY']),
  '30m': ('30', ['CW', 'RTTY']),
  '20m': ('20', ['CW', 'SSB', 'RTTY']),
  '17m': ('17', ['CW', 'SSB', 'RTTY']),
  '15m': ('15', ['CW', 'SSB', 'RTTY']),
  '12m': ('12', ['CW', 'SSB', 'RTTY']),
  '10m': ('10', ['CW', 'SSB', 'RTTY', 'FM']),
  '6m': ('6', ['CW', 'SSB', 'FM']),
  '2m': ('2', ['CW', 'SSB', 'FM']),
  '70cm': ('70', ['CW', 'SSB', 'FM']),
};

/// CC Cluster passes bands only as a REJECT list of band-mode pairs, so
/// the bands not asked for are rejected in every mode it names; `PASS` is
/// taken without an error and changes nothing. It has no continent filter
/// (only country prefixes), so [ClusterSpotFilter.spotterContinents] is
/// left open. `SET/NOFILTER` puts back the sysop's default band filter,
/// which rejects some modes on some bands outright, so that is cleared too.
({List<String> commands, ClusterSpotFilter applied}) _ccCluster(ClusterSpotFilter filter) {
  final wanted = filter.bands;
  final rejected = wanted == null
      ? const <String>[]
      : [
          for (final e in _ccBands.entries)
            if (!wanted.contains(e.key)) e.key,
        ];
  final skim = filter.skimmers;
  return (
    commands: [
      'SET/NOFILTER',
      'SET/FILTER DXBM/OFF',
      if (rejected.isNotEmpty)
        'SET/FILTER DXBM/REJECT ${[for (final band in rejected)
          for (final mode in _ccBands[band]!.$2) '${_ccBands[band]!.$1}-$mode'].join(',')}',
      if (skim.contains(ClusterSkimmers.cw) || skim.contains(ClusterSkimmers.digital)) ...[
        'SET/SKIMMER',
        // Its own switch, which SET/NOFILTER leaves as it was.
        skim.contains(ClusterSkimmers.cw) ? 'SET/CW' : 'SET/NOCW',
      ] else
        'SET/NOSKIMMER',
      skim.contains(ClusterSkimmers.ft) ? 'SET/FT8' : 'SET/NOFT8',
      skim.contains(ClusterSkimmers.ft) ? 'SET/FT4' : 'SET/NOFT4',
    ],
    applied: ClusterSpotFilter(
      bands: wanted == null
          ? null
          : {
              for (final band in core.bands)
                if (!rejected.contains(band.name)) band.name,
            },
      skimmers: skim,
    ),
  );
}
