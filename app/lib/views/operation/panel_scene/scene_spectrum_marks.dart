// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What a spectrum control marks on its picture at the radio's frequencies:
// the scene's overlays and the dial's line, and the station's other VFOs
// beside it — a split's transmit side, the other SO2R set, a second
// receiver — drawn fainter, with their pills (docs/design/panel-scenes.md
// § Spectrum).

part of 'scene_spectrum.dart';

/// One of the station's VFOs as a scope marks it: [key] names it to
/// [SceneSpectrumOtherVfos.tuneBeside], [tag] is its pill's letter, [series]
/// the logging set (`A`, `B`) whose colors the pill takes, null for the dial
/// line's own, and [tx] whether the station transmits there.
typedef SceneVfoMark = ({String key, double hz, String tag, String? series, bool tx});

/// A [SceneSpectrumSource] that knows the station's other VFOs.
abstract interface class SceneSpectrumOtherVfos {
  /// The station's VFOs beside [uuid]'s dial — a split's transmit frequency,
  /// the other SO2R set's, a second receiver — and the dial's own mark, null
  /// while there is nothing beside it.
  ({SceneVfoMark? own, List<SceneVfoMark> others}) vfosBeside(String uuid);

  /// Moves the mark [key] names beside [uuid]'s dial to [hz]; false where
  /// the panel may not, or it names nothing there now.
  bool tuneBeside(String uuid, String key, double hz);
}

/// What the tuned-frequency line and the overlays need: the spec, how to read
/// its numbers, and where the radio is tuned.
/// [vfoHz] is read at paint: a dragged line moves with the pointer, between builds.
/// While [strung], the line is a bow's string, which [_BowPainter] draws over every part.
/// [others] are the station's other VFOs ([SceneSpectrumOtherVfos]), each drawn as a fainter,
/// thinner copy of the line.
typedef _Marks = ({
  SceneSpectrumSpec spec,
  double? Function(SceneNumber?) number,
  double? Function() vfoHz,
  List<double> Function() others,
  bool Function() strung,
});

/// How much of the dial's opacity the station's other VFOs are drawn with: lines, areas and labels.
const _besideOpacity = .7;

/// The overlays and the tuned-frequency line on one part, in two passes:
/// what goes behind whatever the part draws next, and what goes in [front].
void _paintMarks(Canvas canvas, Size size, SpectrumFrame? frame, _Marks marks, _Style style, {required bool pan, required bool front}) {
  if (frame == null || frame.highHz <= frame.lowHz) return;
  final span = (frame.highHz - frame.lowHz).toDouble();
  double x(double hz) => (hz - frame.lowHz) / span * size.width;
  SceneSpectrumStyle? styleOf(SceneSpectrumMark mark) => pan ? mark.pan : mark.waterfall;
  // The dial's areas go with every VFO beside it too, as faint as its line.
  Color faint(Color c) => c.withValues(alpha: c.a * _besideOpacity);
  for (final mark in marks.spec.overlays) {
    final s = styleOf(mark);
    if (s == null) continue;
    final anchors = switch (mark.anchor) {
      SceneSpectrumAnchor.vfo => [(marks.vfoHz(), false), for (final hz in marks.others()) (hz, true)],
      SceneSpectrumAnchor.center => [((frame.lowHz + frame.highHz) / 2, false)],
      SceneSpectrumAnchor.absolute => [(0.0, false)],
    };
    final linesNow = front != mark.behind;
    final (at, from, to) = (marks.number(mark.at), marks.number(mark.from), marks.number(mark.to));
    for (final (anchor, beside) in anchors) {
      if (anchor == null) continue;
      final color = s.color ?? style.marker;
      final edge = Paint()
        ..color = beside ? faint(color) : color
        ..strokeWidth = marks.number(s.width) ?? 1;
      if (at != null) {
        if (linesNow && s.color != null) canvas.drawLine(Offset(x(anchor + at), 0), Offset(x(anchor + at), size.height), edge);
        continue;
      }
      if (from == null || to == null) continue;
      final (left, right) = (x(anchor + math.min(from, to)), x(anchor + math.max(from, to)));
      if (!front && s.fill != null) canvas.drawRect(Rect.fromLTRB(left, 0, right, size.height), Paint()..color = beside ? faint(s.fill!) : s.fill!);
      if (linesNow && s.color != null) {
        canvas.drawLine(Offset(left, 0), Offset(left, size.height), edge);
        canvas.drawLine(Offset(right, 0), Offset(right, size.height), edge);
      }
    }
  }
  if (!front || marks.strung()) return;
  final center = marks.spec.center;
  final s = center == null ? null : styleOf(center);
  if (center != null && s == null) return;
  final color = s?.color ?? style.marker, width = marks.number(s?.width) ?? 1;
  // The station's other VFOs, under the dial's own line where they meet it.
  final other = Paint()
    ..color = color.withValues(alpha: color.a * _besideOpacity)
    ..strokeWidth = width / 2;
  for (final hz in marks.others()) {
    final ox = x(hz);
    if (ox >= 0 && ox <= size.width) canvas.drawLine(Offset(ox, 0), Offset(ox, size.height), other);
  }
  final vfo = marks.vfoHz();
  if (vfo == null) return;
  final vx = x(vfo);
  if (vx < 0 || vx > size.width) return;
  canvas.drawLine(
    Offset(vx, 0),
    Offset(vx, size.height),
    Paint()
      ..color = color
      ..strokeWidth = width,
  );
}

/// [mark]'s pill: a logging set's series color, as its SO2R pill has it, or the dial [line]'s own;
/// its letter in the scope's [background], cut out of the pill.
_Pill? _pillOf(SceneVfoMark? mark, Color line, Color background, HaloTokens tokens) {
  if (mark == null) return null;
  final fill = switch (mark.series) {
    'A' => tokens['seriesA'],
    'B' => tokens['seriesB'],
    _ => line,
  };
  return (text: mark.tag, fill: fill, ink: background, tx: mark.tx);
}
