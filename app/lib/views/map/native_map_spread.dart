// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Markers that would overlap, moved apart, on the native map: the GL map's
// spreading (map_gl_spread_script.dart) in Dart, with the same constants and
// the same layout, step for step. That one is a const JS string this side
// can't run: a change to one is a change to the other, or the two maps fan
// the same crowd out differently. The tests hold this one to a table of
// the places the GL script draws (test/fixtures/native_map_spread/).
//
// Below [nativeSpreadFromZoom] each marker sits on its own point, overlapping
// or not; from there those that collide ease out to places in a ring around
// their group's centre, reached at [nativeSpreadFullZoom]. Closer in, each
// marker draws back toward its point as far as it can without a collision. A
// place — the kind qth, "you are here" — is never moved, nor is the
// highlighted marker.
//
// The rings are laid out once per set of markers, at the full zoom, and every
// zoom moves a marker only along the line that layout gave it: laid out
// afresh at each zoom, groups merge and split and their centres shift, and a
// marker swings from one side of its point to the other.

import 'dart:math' as math;

import 'package:collection/collection.dart';
import 'package:flutter/scheduler.dart';

import '../../services/map_error_reporter.dart';
import 'map_marker_data.dart';

const nativeSpreadFromZoom = 10.0;
const nativeSpreadFullZoom = 13.0;

/// Pixels kept clear between spread markers, and between a marker and any
/// leader's dot.
const _gap = 3.0;

/// Pixels of leader line left showing between a spread marker's edge and the
/// centre of its group: without it a pair on one point sits edge to edge
/// right over the dot that says where that point is.
const _leader = 12.0;

/// A leader's dot, as the leader layers draw it: radius and stroke.
const _dot = 4.5;

/// The share of the way to its place a marker covers each frame.
const _ease = 0.3;

/// Pixels in the world at [zoom], as GL's 512-pixel tiles count them.
double _worldAt(double zoom) => 512 * math.pow(2, zoom).toDouble();

/// One marker that may be moved: its own point in Web Mercator's unit
/// square, its size, and the offsets the layout works with, in pixels.
class _Entry {
  _Entry(this.marker, this.size, this.ux, this.uy, this.ox, this.oy);

  final MapMarkerData marker;
  final double size;
  final double ux;
  final double uy;

  /// The offset it is drawn at, easing toward [tx], [ty].
  double ox;
  double oy;

  /// Its point, and its offset, at the zoom being laid out.
  double px = 0;
  double py = 0;
  double tx = 0;
  double ty = 0;

  /// Its offset from the layout, and the share of it taken at the zoom on
  /// show, from its point there ([zx], [zy]).
  double fx = 0;
  double fy = 0;
  double zx = 0;
  double zy = 0;
  double share = 0;
}

double _hypot(double x, double y) => math.sqrt(x * x + y * y);

(double, double) _toUnit(double lon, double lat) {
  final sin = math.sin(lat * math.pi / 180);
  return ((lon + 180) / 360, 0.5 - math.log((1 + sin) / (1 - sin)) / (4 * math.pi));
}

(double, double) _fromUnit(double x, double y) => (x * 360 - 180, 360 / math.pi * math.atan(math.exp((0.5 - y) * 2 * math.pi)) - 90);

/// The overlapping markers of one set, spread apart; [step] eases them a
/// frame's way toward their places at a zoom.
class NativeMarkerSpread {
  List<_Entry> _entries = const [];

  /// The groups of two or more the layout made, each moved as one.
  List<List<_Entry>> _groups = const [];

  /// The offsets last drawn, by marker id, so a new set of markers picks up
  /// where the old one left off instead of snapping.
  Map<String, (double, double)> _offsets = {};

  /// Where each marker drawn off its own point is drawn, by id.
  Map<String, (double, double)> _placed = {};
  List<Map<String, Object?>> _leaders = const [];
  bool _idle = true;
  bool _changed = false;

  /// No group to spread and every marker back on its own point: a zoom
  /// moves nothing, and sending every marker for it would re-tile them all
  /// on each frame of a pinch.
  bool get idle => _idle || _entries.isEmpty;

  /// Whether the last [step] drew any marker somewhere else: one that
  /// didn't has nothing to send, and below the zoom spreading starts at,
  /// sending every marker on each frame of a pinch re-tiles them all for
  /// nothing.
  bool get changed => _changed;

  /// Where the marker [id] is drawn, when that isn't its own point.
  (double, double)? placed(String id) => _placed[id];

  /// The leaders: a line from each moved marker's own point to where it is
  /// drawn, and a dot on that point.
  Map<String, Object?> get leadersJson => {'type': 'FeatureCollection', 'features': _leaders};

  /// Every marker back on its own point, as with spreading off.
  void clear() {
    _entries = const [];
    _groups = const [];
    _offsets = {};
    _placed = {};
    _leaders = const [];
    _idle = true;
    _changed = false;
  }

  /// Lays out [markers], each from where it was last drawn. Until the next
  /// [step] every marker is drawn on its own point: the places last drawn
  /// belong to the last set, and may name markers this one moves elsewhere
  /// or not at all.
  void layout(List<MapMarkerData> markers) {
    _entries = [
      for (final marker in markers)
        if (!marker.highlight && marker.kind != MapMarkerKind.qth) ?_entry(marker),
    ];
    _groups = const [];
    _placed = {};
    _leaders = const [];
    _idle = false;
    _targets(nativeSpreadFullZoom);
    // Each offset trimmed to what the full zoom itself needs: a ring is as
    // big as its most crowded member needs, and past the full zoom each
    // marker draws back to its own least (_sharesAt) — untrimmed, the markers
    // would all jump inward the moment the zoom passed it.
    final fullScale = _worldAt(nativeSpreadFullZoom);
    for (final group in _groups) {
      _sharesAt(group, fullScale);
      for (final e in group) {
        e.fx *= e.share;
        e.fy *= e.share;
      }
    }
    // Only this set's, but kept: laid out again before a step, the set
    // would otherwise start over from its own points.
    _offsets = {for (final e in _entries) e.marker.id: (e.ox, e.oy)};
  }

  /// The entry for [marker], or none for one Web Mercator can't place: at a
  /// pole, or with no coordinate at all, its point is off the end of the
  /// world, where the layout's arithmetic throws.
  _Entry? _entry(MapMarkerData marker) {
    // The size the dot layers draw it at (native_map_layers.dart's
    // _markerFeature), a qth aside, since one never moves.
    final image = marker.glyph?.image;
    final glyphSize = image == null ? 0.0 : image.width / image.pixelRatio;
    final size = glyphSize > 0 ? glyphSize : 14 * marker.sizeFactor;
    final (ux, uy) = _toUnit(marker.longitude, marker.latitude);
    if (!ux.isFinite || !uy.isFinite) return null;
    final (ox, oy) = _offsets[marker.id] ?? (0.0, 0.0);
    return _Entry(marker, size, ux, uy, ox, oy);
  }

  /// Each entry's offset, in pixels, to its place at [zoom]: zero for one
  /// that collides with nothing there, otherwise its place in a ring around
  /// its group's centre big enough to hold the group's markers apart and
  /// clear of every one of the group's dots.
  ///
  /// A ring can land on a marker outside its group, or on another group's
  /// dot, so the groups are formed again from where the rings put their
  /// markers — whatever such a marker touches joins its group — until no
  /// marker is left on another or on a dot.
  void _targets(double zoom) {
    final entries = _entries;
    final scale = _worldAt(zoom);
    for (final e in entries) {
      e
        ..px = e.ux * scale
        ..py = e.uy * scale
        ..tx = 0
        ..ty = 0;
    }
    final parent = List.generate(entries.length, (i) => i);
    int root(int i) {
      while (parent[i] != i) {
        parent[i] = parent[parent[i]];
        i = parent[i];
      }
      return i;
    }

    bool join(int i, int j) {
      final ri = root(i), rj = root(j);
      if (ri == rj) return false;
      parent[rj] = ri;
      return true;
    }

    // Neighbours by cell rather than every pair against every other: a cell
    // wider than any marker means touching ones are a cell apart at most.
    const cell = 64.0;
    void Function(double, double, void Function(int)) near(double Function(_Entry) xOf, double Function(_Entry) yOf) {
      final cells = <(int, int), List<int>>{};
      for (var i = 0; i < entries.length; i++) {
        final e = entries[i];
        cells.putIfAbsent(((xOf(e) / cell).floor(), (yOf(e) / cell).floor()), () => []).add(i);
      }
      return (x, y, visit) {
        final cx = (x / cell).floor(), cy = (y / cell).floor();
        for (var dx = -1; dx <= 1; dx++) {
          for (var dy = -1; dy <= 1; dy++) {
            cells[(cx + dx, cy + dy)]?.forEach(visit);
          }
        }
      };
    }

    bool touching(_Entry a, _Entry b, double ax, double ay, double bx, double by) => _hypot(ax - bx, ay - by) < (a.size + b.size) / 2 + _gap;
    final atOwn = near((e) => e.px, (e) => e.py);
    for (var i = 0; i < entries.length; i++) {
      final a = entries[i];
      atOwn(a.px, a.py, (j) {
        if (j > i && touching(a, entries[j], a.px, a.py, entries[j].px, entries[j].py)) join(i, j);
      });
    }
    double drawnX(_Entry e) => e.px + e.tx;
    double drawnY(_Entry e) => e.py + e.ty;
    for (var pass = 0; pass < 8; pass++) {
      _rings(root);
      final atDrawn = near(drawnX, drawnY);
      var joined = false;
      for (var i = 0; i < entries.length; i++) {
        final a = entries[i];
        atDrawn(drawnX(a), drawnY(a), (j) {
          final b = entries[j];
          if (j > i && root(i) != root(j) && touching(a, b, drawnX(a), drawnY(a), drawnX(b), drawnY(b))) joined = join(i, j) || joined;
        });
        // A moved marker leaves a dot on its own point.
        if (a.tx == 0 && a.ty == 0) continue;
        atDrawn(a.px, a.py, (j) {
          final b = entries[j];
          if (root(i) != root(j) && _hypot(drawnX(b) - a.px, drawnY(b) - a.py) < b.size / 2 + _dot + _gap) joined = join(i, j) || joined;
        });
      }
      if (!joined) break;
    }
    final groups = <int, List<_Entry>>{};
    for (var i = 0; i < entries.length; i++) {
      final e = entries[i];
      e
        ..fx = e.tx
        ..fy = e.ty;
      groups.putIfAbsent(root(i), () => []).add(e);
    }
    _groups = [
      for (final group in groups.values)
        if (group.length > 1) group,
    ];
  }

  /// Sets the offsets of every group [root] makes: a ring for each of two or
  /// more, nothing for a marker alone.
  void _rings(int Function(int) root) {
    final groups = <int, List<_Entry>>{};
    for (var i = 0; i < _entries.length; i++) {
      final e = _entries[i]
        ..tx = 0
        ..ty = 0;
      groups.putIfAbsent(root(i), () => []).add(e);
    }
    for (final members in groups.values) {
      final n = members.length;
      if (n < 2) continue;
      final cx = members.fold(0.0, (sum, e) => sum + e.px) / n;
      final cy = members.fold(0.0, (sum, e) => sum + e.py) / n;
      final size = members.map((e) => e.size).max + _gap;
      // Around the centre in the order they already sit, so no two lines
      // cross; points on top of one another — the same place listed by two
      // programs — keep their listed order, starting on the left. A stable
      // sort, as JS's is: List.sort is not.
      double? angleOf(_Entry e) => _hypot(e.px - cx, e.py - cy) < 0.5 ? null : math.atan2(e.py - cy, e.px - cx);
      final ordered = [...members];
      mergeSort(
        ordered,
        compare: (a, b) {
          final aa = angleOf(a), ab = angleOf(b);
          return aa == null || ab == null ? 0 : (aa - ab).sign.toInt();
        },
      );
      final start = angleOf(ordered.first) ?? math.pi;
      final angles = [for (var k = 0; k < n; k++) start + 2 * math.pi * k / n];
      // The smallest ring that holds the markers apart and off the centre,
      // grown until no marker sits on any of the group's dots.
      var radius = math.max(n == 2 ? size / 2 : size / (2 * math.sin(math.pi / n)), size / 2 + _leader);
      final clear = size / 2 + _dot;
      for (var tries = 0; tries < 40; tries++) {
        final covers = angles.any((angle) {
          final x = cx + radius * math.cos(angle), y = cy + radius * math.sin(angle);
          return members.any((dot) => _hypot(x - dot.px, y - dot.py) < clear);
        });
        if (!covers) break;
        radius += 2;
      }
      for (var k = 0; k < n; k++) {
        final e = ordered[k];
        e
          ..tx = cx + radius * math.cos(angles[k]) - e.px
          ..ty = cy + radius * math.sin(angles[k]) - e.py;
      }
    }
  }

  /// Sets each of [group]'s markers' share of its full offset at [scale]: as
  /// little as it can be drawn at, along its own line, with no marker on
  /// another and none on a dot — its own dot kept a leader's length off. Each
  /// from where the layout put it, so a marker whose point has drawn clear of
  /// the rest goes back to it while those still crowded stay out.
  static void _sharesAt(List<_Entry> group, double scale) {
    for (final e in group) {
      e
        ..zx = e.ux * scale
        ..zy = e.uy * scale
        ..share = 1;
    }
    bool clearFor(_Entry a, double share) {
      final ax = a.zx + a.fx * share, ay = a.zy + a.fy * share;
      return group.every((b) {
        if (identical(b, a)) return share == 0 || _hypot(a.fx * share, a.fy * share) >= a.size / 2 + _leader;
        final bx = b.zx + b.fx * b.share, by = b.zy + b.fy * b.share;
        if (_hypot(ax - bx, ay - by) < (a.size + b.size) / 2 + _gap) return false;
        if (b.share > 0 && _hypot(ax - b.zx, ay - b.zy) < a.size / 2 + _dot + _gap) return false;
        return share == 0 || _hypot(bx - a.zx, by - a.zy) >= b.size / 2 + _dot + _gap;
      });
    }

    for (var pass = 0; pass < 2; pass++) {
      for (final a in group) {
        for (var step = 0; step < 20; step++) {
          if (step / 20 >= a.share) break;
          if (clearFor(a, step / 20)) {
            a.share = step / 20;
            break;
          }
        }
      }
    }
  }

  /// Moves each marker a step toward its place at [zoom], and its leader
  /// with it. Answers whether any is still on its way, and so needs another
  /// frame.
  bool step(double zoom) {
    final factor = ((zoom - nativeSpreadFromZoom) / (nativeSpreadFullZoom - nativeSpreadFromZoom)).clamp(0.0, 1.0);
    final scale = _worldAt(zoom);
    for (final group in _groups) {
      if (zoom > nativeSpreadFullZoom) {
        _sharesAt(group, scale);
      } else {
        for (final e in group) {
          e.share = factor;
        }
      }
      for (final e in group) {
        e
          ..tx = e.fx * e.share
          ..ty = e.fy * e.share;
      }
    }
    final placed = <String, (double, double)>{};
    final leaders = <Map<String, Object?>>[];
    var moving = false;
    for (final e in _entries) {
      e
        ..ox += (e.tx - e.ox) * _ease
        ..oy += (e.ty - e.oy) * _ease;
      if (_hypot(e.tx - e.ox, e.ty - e.oy) < 0.5) {
        e
          ..ox = e.tx
          ..oy = e.ty;
      } else {
        moving = true;
      }
      _offsets[e.marker.id] = (e.ox, e.oy);
      if (e.ox == 0 && e.oy == 0) continue;
      final at = _fromUnit(e.ux + e.ox / scale, e.uy + e.oy / scale);
      placed[e.marker.id] = at;
      final own = [e.marker.longitude, e.marker.latitude];
      final properties = {'color': mapColorToHex(e.marker.color), 'strokeColor': mapColorToHex(e.marker.strokeColor)};
      leaders
        ..add({
          'type': 'Feature',
          'properties': properties,
          'geometry': {
            'type': 'LineString',
            'coordinates': [
              own,
              [at.$1, at.$2],
            ],
          },
        })
        ..add({
          'type': 'Feature',
          'properties': properties,
          'geometry': {'type': 'Point', 'coordinates': own},
        });
    }
    _changed = placed.length != _placed.length || placed.entries.any((place) => _placed[place.key] != place.value);
    _placed = placed;
    _leaders = leaders;
    _idle = !moving && _groups.isEmpty;
    return moving;
  }
}

/// A native map's spread markers: laid out for each new set, and placed
/// once a frame at most, for as long as the zoom is changing or one is still
/// on its way.
class NativeSpreading {
  NativeSpreading({required this.zoom, required this.send});

  /// The zoom on show, or null while the map can't take the markers: before
  /// its camera or its style, or once it is gone.
  final double? Function() zoom;

  /// Sends where the markers are drawn, after a frame drew any elsewhere.
  final void Function() send;

  final _spread = NativeMarkerSpread();
  List<MapMarkerData>? _markers;
  double? _placedAt;
  bool _framed = false;

  /// The set laid out, or null with spreading off.
  List<MapMarkerData>? get markers => _markers;

  /// Where the marker [id] is drawn, when that isn't its own point.
  (double, double)? placed(String id) => _spread.placed(id);

  /// The leaders: see [NativeMarkerSpread.leadersJson].
  Map<String, Object?> get leadersJson => _spread.leadersJson;

  /// Lays [markers] out when they are a new set, and places them for the
  /// zoom on show; null puts every marker back on its own point.
  void layout(List<MapMarkerData>? markers) {
    if (markers == null) {
      _spread.clear();
      _markers = null;
      return;
    }
    if (!identical(markers, _markers)) {
      _markers = markers;
      _guarded(() => _spread.layout(markers));
    }
    final at = zoom();
    if (at == null) return;
    _placedAt = at;
    if (_guarded(() => _spread.step(at)) ?? false) _soon();
  }

  /// The camera moved, or settled. A pan moves nothing: a spread marker's
  /// offset is in pixels, which only a zoom makes a different distance on
  /// the ground. Settled, a frame that came while the map couldn't take the
  /// markers is placed again.
  void moved() {
    if (zoom() != _placedAt) _soon();
  }

  void _soon() {
    if (_framed || _spread.idle || _markers == null) return;
    _framed = true;
    SchedulerBinding.instance.scheduleFrameCallback((_) {
      _framed = false;
      final at = zoom();
      if (at == null || _markers == null) return;
      _placedAt = at;
      final moving = _guarded(() => _spread.step(at));
      // A failure put every marker back on its own point, which is news.
      if (moving == null || _spread.changed) send();
      if (moving ?? false) _soon();
    });
  }

  /// Runs [spreading]. One that fails is reported, as the GL script reports
  /// its own, and leaves every marker on its own point: thrown on, the pass
  /// sending the data would send none of it, and each frame after would
  /// fail the same way.
  T? _guarded<T>(T Function() spreading) {
    try {
      return spreading();
    } catch (error, stack) {
      MapErrorReporter.report(backend: 'native', kind: 'deferred-update', message: 'spreading the markers failed: $error', stack: stack);
      _spread.clear();
      return null;
    }
  }
}
