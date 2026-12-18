// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

part of 'scene_model.dart';

/// How a line or an area is drawn on one part of a `spectrum` control: [color]
/// and [width] for a line or an area's edges, [fill] for the area itself.
class SceneSpectrumStyle {
  final Color? color, fill;
  final SceneNumber? width;

  SceneSpectrumStyle(Map<dynamic, dynamic> json)
    : color = _color(json, 'color'),
      fill = _color(json, 'fill'),
      width = SceneNumber.parse(json, 'width', min: .25, max: 8);

  static SceneSpectrumStyle? parse(Object? raw) => switch (raw) {
    null => null,
    final Map<dynamic, dynamic> json => SceneSpectrumStyle(json),
    _ => throw const FormatException('Invalid scene spectrum style'),
  };
}

/// A line across the control: a border of the gap.
class SceneSpectrumBorder {
  final Color? color;
  final SceneNumber? width;

  SceneSpectrumBorder(Map<dynamic, dynamic> json) : color = _color(json, 'color'), width = SceneNumber.parse(json, 'width', min: 0, max: 20);

  static SceneSpectrumBorder? parse(Object? raw) => switch (raw) {
    null => null,
    final Map<dynamic, dynamic> json => SceneSpectrumBorder(json),
    _ => throw const FormatException('Invalid scene spectrum border'),
  };
}

/// The frequency labels.
///
/// [offset] is pixels from the base of the panadapter — the top of the
/// waterfall where there is no panadapter — to the top of the text: negative
/// rises into the panadapter, positive drops into the gap or the waterfall.
/// Null centers them in the gap.
class SceneSpectrumLabels {
  /// Hz between labels. Null: the gridlines' step.
  final SceneNumber? interval, size, weight, offset;

  /// Decimals of MHz every label shows. Null: as many as tell one label
  /// from the next.
  final int? decimals;
  final String? fontFamily;
  final bool italic;
  final Color? color;

  /// Which edge of each label, across the axis as if flowing down, is at
  /// [offset]: `start` its top, `end` its bottom, `center` its middle. With
  /// no offset, the gap's edge on that side, or its middle. Null: the top at
  /// [offset], or the label centred in the gap.
  final String? align;

  SceneSpectrumLabels(Map<dynamic, dynamic> json)
    : interval = SceneNumber.parse(json, 'interval', min: 1, max: 1e9),
      size = SceneNumber.parse(json, 'size', min: 4, max: 72),
      weight = SceneNumber.parse(json, 'weight', min: 100, max: 900),
      offset = SceneNumber.parse(json, 'offset', min: -2000, max: 2000),
      decimals = json['decimals'] == null ? null : number(json, 'decimals', min: 0, max: 6).round(),
      fontFamily = json['fontFamily'] == null ? null : string(json, 'fontFamily'),
      italic = json['italic'] == true,
      color = _color(json, 'color'),
      align = _oneOf(json, 'align', const ['start', 'center', 'end']);

  Iterable<String> get valueNames => [
    for (final n in [interval, size, weight, offset]) ?n?.value,
  ];
}

/// The tuned frequency's label: how its MHz, kHz and Hz are drawn, and how
/// many Hz digits it shows.
class SceneSpectrumVfoLabel {
  /// Each part takes what it does not name from the one before it — but the
  /// MHz is bold where the kHz is light, and the Hz four fifths the kHz's size.
  final SceneSpectrumVfoLabelPart? mhz, khz, hz;

  /// Hz digits always shown, 0 to 3, cut and never rounded. Null (`auto`): as
  /// many as the frequency has, each sliding in or out as the dial needs it.
  final int? hzDigits;

  /// With the dial out of the window, the label waits at the edge it is
  /// past, an arrow beside it pointing the way: drawn in [arrowColor], the
  /// line's where null, and [arrowSize] pixels long, under half the
  /// label's text height where null; none with [noArrow].
  final Color? arrowColor;
  final SceneNumber? arrowSize;
  final bool noArrow;

  const SceneSpectrumVfoLabel.auto() : mhz = null, khz = null, hz = null, hzDigits = null, arrowColor = null, arrowSize = null, noArrow = false;

  SceneSpectrumVfoLabel(Map<dynamic, dynamic> json)
    : mhz = SceneSpectrumVfoLabelPart.parse(json['mhz']),
      khz = SceneSpectrumVfoLabelPart.parse(json['khz']),
      hz = SceneSpectrumVfoLabelPart.parse(json['hz']),
      hzDigits = switch (json['hzDigits']) {
        null || 'auto' => null,
        final int digits when digits >= 0 && digits <= 3 => digits,
        _ => throw const FormatException('Invalid scene spectrum vfoLabel hzDigits'),
      },
      noArrow = json['arrow'] == false,
      arrowColor = json['arrow'] is Map ? _color(json['arrow'] as Map, 'color') : null,
      arrowSize = json['arrow'] is Map ? SceneNumber.parse(json['arrow'] as Map, 'size', min: 2, max: 72) : null {
    if (json['arrow'] case final arrow? when arrow != false && arrow is! Map) throw const FormatException('Invalid scene spectrum vfoLabel arrow');
  }

  Iterable<String> get valueNames => [...?mhz?.valueNames, ...?khz?.valueNames, ...?hz?.valueNames, ?arrowSize?.value];
}

/// The text of one part of the tuned frequency's label. Null: the part
/// before it's, or the label's own.
class SceneSpectrumVfoLabelPart {
  final SceneNumber? size, weight;
  final String? fontFamily;
  final bool? italic;
  final Color? color;

  SceneSpectrumVfoLabelPart(Map<dynamic, dynamic> json)
    : size = SceneNumber.parse(json, 'size', min: 4, max: 72),
      weight = SceneNumber.parse(json, 'weight', min: 100, max: 900),
      fontFamily = json['fontFamily'] == null ? null : string(json, 'fontFamily'),
      italic = switch (json['italic']) {
        null => null,
        final bool italic => italic,
        _ => throw const FormatException('Invalid scene spectrum vfoLabel italic'),
      },
      color = _color(json, 'color');

  static SceneSpectrumVfoLabelPart? parse(Object? raw) => switch (raw) {
    null => null,
    final Map<dynamic, dynamic> json => SceneSpectrumVfoLabelPart(json),
    _ => throw const FormatException('Invalid scene spectrum vfoLabel part'),
  };

  Iterable<String> get valueNames => [?size?.value, ?weight?.value];
}

/// Tick marks at an [interval] of Hz — the labels' unless given — from
/// [offset] pixels below the base the labels measure from, [length] long.
class SceneSpectrumTicks {
  final SceneNumber? interval, width, offset, length;
  final Color? color;

  /// Which end of each tick is at [offset], across the axis as if flowing
  /// down: its top (`start`, null), each tick growing toward the waterfall,
  /// or its bottom (`end`), growing back toward the spectrum.
  final String? align;

  SceneSpectrumTicks(Map<dynamic, dynamic> json)
    : interval = SceneNumber.parse(json, 'interval', min: 1, max: 1e9),
      width = SceneNumber.parse(json, 'width', min: .25, max: 20),
      offset = SceneNumber.parse(json, 'offset', min: -2000, max: 2000),
      length = SceneNumber.parse(json, 'length', min: 0, max: 2000),
      color = _color(json, 'color'),
      align = _oneOf(json, 'align', const ['start', 'end']);

  Iterable<String> get valueNames => [
    for (final n in [interval, width, offset, length]) ?n?.value,
  ];
}

/// The strip with the panadapter's levels and the waterfall's age, lying
/// along the flow at the [start] or the end of the frequency's way across the
/// screen — the left or right of an upright spectrum, the top or bottom of a
/// sideways one: over the picture on a see-through background, or beside it.
/// Its background, labels and ticks are the frequency axis's where it names none.
class SceneSpectrumLevelScale {
  final bool start, over;
  final SceneNumber? width;
  final Color? background;
  final SceneSpectrumLabels? labels;
  final SceneSpectrumTicks? ticks;

  SceneSpectrumLevelScale(Map<dynamic, dynamic> json)
    : start = (_oneOf(json, 'side', const ['start', 'end']) ?? 'end') == 'start',
      over = switch (json['over']) {
        null || true => true,
        false => false,
        _ => throw const FormatException('Invalid scene spectrum levelScale over'),
      },
      width = SceneNumber.parse(json, 'width', min: 16, max: 200),
      background = _color(json, 'background'),
      labels = switch (json['labels']) {
        null => null,
        final Map<dynamic, dynamic> labels => SceneSpectrumLabels(labels),
        _ => throw const FormatException('Invalid scene spectrum levelScale labels'),
      },
      ticks = switch (json['ticks']) {
        null => null,
        final Map<dynamic, dynamic> ticks => SceneSpectrumTicks(ticks),
        _ => throw const FormatException('Invalid scene spectrum levelScale ticks'),
      };

  Iterable<String> get valueNames => [?width?.value, ...?labels?.valueNames, ...?ticks?.valueNames];
}

/// The gap between the panadapter and the waterfall — above the waterfall
/// where there is no panadapter, below the panadapter where there is no
/// waterfall — with what is drawn in and around it.
class SceneSpectrumScale {
  final SceneNumber? gap;

  /// Over the picture on a see-through background, taking no height of its
  /// own — `waterfall` across the waterfall's head, `spectrum` across the
  /// spectrum's foot — rather than null, in a gap between the parts.
  final String? over;
  final Color? background;
  final SceneSpectrumBorder? borderTop, borderBottom;

  /// Null: no labels — `labels: false`.
  final SceneSpectrumLabels? labels;
  final SceneSpectrumTicks? ticks;

  SceneSpectrumScale(Map<dynamic, dynamic> json)
    : gap = SceneNumber.parse(json, 'gap', min: 0, max: 200),
      over = switch (json['over']) {
        null || false => null,
        true || 'waterfall' => 'waterfall',
        'spectrum' => 'spectrum',
        _ => throw const FormatException('Invalid scene spectrum scale over'),
      },
      background = _color(json, 'background'),
      borderTop = SceneSpectrumBorder.parse(json['borderTop']),
      borderBottom = SceneSpectrumBorder.parse(json['borderBottom']),
      labels = switch (json['labels']) {
        null || true => SceneSpectrumLabels(const {}),
        false => null,
        final Map<dynamic, dynamic> labels => SceneSpectrumLabels(labels),
        _ => throw const FormatException('Invalid scene spectrum labels'),
      },
      ticks = switch (json['ticks']) {
        null || false => null,
        true => SceneSpectrumTicks(const {}),
        final Map<dynamic, dynamic> ticks => SceneSpectrumTicks(ticks),
        _ => throw const FormatException('Invalid scene spectrum ticks'),
      };

  Iterable<String> get valueNames => [?gap?.value, ?borderTop?.width?.value, ?borderBottom?.width?.value, ...?labels?.valueNames, ...?ticks?.valueNames];
}

/// The tuned-frequency line, or a line or area at [at] / [from]..[to] Hz from
/// its [anchor], styled separately on the panadapter and the waterfall. A
/// part with no style is not drawn on.
///
/// On the panadapter an area is drawn behind the trace, and a line in front
/// of it unless [behind]; on the waterfall all of it is drawn over the rows,
/// since nothing under them would show.
class SceneSpectrumMark {
  final SceneNumber? at, from, to;
  final SceneSpectrumAnchor anchor;
  final bool behind;
  final SceneSpectrumStyle? pan, waterfall;

  /// The trace's look over an area's frequencies, in place of the control's.
  final SceneSpectrumTrace? trace;

  SceneSpectrumMark(Map<dynamic, dynamic> json, {bool line = false})
    : at = SceneNumber.parse(json, 'at', min: -1e12, max: 1e12),
      from = SceneNumber.parse(json, 'from', min: -1e12, max: 1e12),
      to = SceneNumber.parse(json, 'to', min: -1e12, max: 1e12),
      anchor = SceneSpectrumAnchor.values.byName(_oneOf(json, 'anchor', const ['vfo', 'center', 'absolute']) ?? 'vfo'),
      // A band edge or a segment is scenery: the signals go in front of it.
      behind = switch (json['behind']) {
        null => json['anchor'] == 'absolute',
        final bool behind => behind,
        _ => throw const FormatException('Invalid scene spectrum behind'),
      },
      // `pan` is the spectrum's name before extension API 17.
      pan = SceneSpectrumStyle.parse(json['spectrum'] ?? json['pan']),
      waterfall = SceneSpectrumStyle.parse(json['waterfall']),
      trace = json['trace'] == null ? null : SceneSpectrumTrace.overlay(_map(json, 'trace')) {
    if (trace != null && (line || at != null)) throw const FormatException('A spectrum trace style covers an area, not a line');
    if (!line && ((at == null) == (from == null || to == null) || (at != null && (from != null || to != null)))) {
      throw const FormatException('A spectrum overlay is a line at one offset or an area between two');
    }
    // An overlay with no style draws nothing, which is the author's mistake;
    // a center with none is how to have no tuned-frequency line at all.
    if (!line && pan == null && waterfall == null && trace == null) throw const FormatException('A spectrum overlay with no style draws nothing');
  }

  Iterable<String> get valueNames => [
    for (final n in [at, from, to, pan?.width, waterfall?.width]) ?n?.value,
    ...?trace?.valueNames,
  ];
}
