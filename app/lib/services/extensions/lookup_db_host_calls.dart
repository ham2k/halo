// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// `host.dbLookup…`: the extensions' reads of the app's lookup datasets
// (parks, summits, counties and the like), answered as rows.

import 'dart:convert';

import 'package:halo_core/halo_core.dart';
import 'package:halo_extension_host/halo_extension_host.dart';

class LookupDbHostCalls {
  LookupDbHostCalls(this._lookups);

  /// Null in a harness that keeps no lookups: every read answers empty.
  final LookupRepository? _lookups;

  static bool handles(String method) => method.startsWith('dbLookup');

  Future<dynamic> handle(String method, Map<String, dynamic> params) => switch (method) {
    'dbLookupSelectOne' => _selectOne(params),
    'dbLookupFindCalls' => _findCalls(params),
    'dbLookupSelectAll' => _selectAll(params),
    'dbLookupSelectByLocation' => _selectByLocation(params),
    'dbLookupSelectInBounds' => _selectInBounds(params),
    _ => throw UnimplementedError('Host call method $method not implemented'),
  };

  /// Backs `host.dbLookupFindCalls`: the rows of a dataset keyed by callsign
  /// whose key the typed text could be, each with how it matched.
  Future<dynamic> _findCalls(Map<String, dynamic> params) async {
    final category = params['category'];
    if (category is! String) throw ExtensionHostException('dbLookupFindCalls: `category` must be a string, got $category');
    final match = CallMatch.fromParams(params, hostCall: 'dbLookupFindCalls', alsoKnown: const {'category'});
    final found = await _lookups?.findLookupCalls(category, match) ?? const [];
    return [
      for (final (row, kind) in found) {..._lookupRowJson(row), 'match': kind.name},
    ];
  }

  /// A lookup row as every `host.dbLookup…` call answers it.
  static Map<String, dynamic> _lookupRowJson(LookupRow row) => {
    'category': row.category,
    'subCategory': row.subCategory,
    'key': row.key,
    'name': row.name,
    'data': row.data != null ? jsonDecode(row.data!) : null,
    'lat': row.lat,
    'lon': row.lon,
    'flags': row.flags,
  };

  Future<dynamic> _selectOne(Map<String, dynamic> params) async {
    final category = params['category'] as String;
    final key = params['key'] as String;
    final row = await _lookups?.getLookup(category, key);
    return row == null ? null : _lookupRowJson(row);
  }

  Future<dynamic> _selectAll(Map<String, dynamic> params) async {
    final category = params['category'] as String;
    final query = params['query'] as String;
    final subCategory = params['subCategory'] as String?;
    final activeOnly = params['activeOnly'] as bool? ?? false;
    final list = await _lookups?.queryLookups(category, query, subCategory: subCategory, activeOnly: activeOnly) ?? const [];
    return list.map(_lookupRowJson).toList();
  }

  Future<dynamic> _selectByLocation(Map<String, dynamic> params) async {
    final category = params['category'] as String;
    final lat = (params['lat'] as num).toDouble();
    final lon = (params['lon'] as num).toDouble();
    final delta = (params['delta'] as num).toDouble();
    final activeOnly = params['activeOnly'] as bool? ?? false;
    final list = await _lookups?.queryLookupsByLocation(category, lat, lon, delta, activeOnly: activeOnly) ?? const [];
    return list.map(_lookupRowJson).toList();
  }

  Future<dynamic> _selectInBounds(Map<String, dynamic> params) async {
    final list =
        await _lookups?.queryLookupsInBounds(
          params['category'] as String,
          south: (params['south'] as num).toDouble(),
          west: (params['west'] as num).toDouble(),
          north: (params['north'] as num).toDouble(),
          east: (params['east'] as num).toDouble(),
          activeOnly: params['activeOnly'] as bool? ?? false,
          limit: (params['limit'] as num?)?.toInt() ?? 500,
        ) ??
        const [];
    return list.map(_lookupRowJson).toList();
  }
}
