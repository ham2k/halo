// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The images the native map's symbol layers draw (native_map_layers.dart):
// a marker's glyph, which arrives as pixels, and a Show Callsigns pill, drawn
// here with the GL script's geometry (map_gl_pill_script.dart's
// `ensurePillImage`), so the two backends' pills read alike.

import 'dart:math';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import 'map_marker_data.dart';

/// The GL script's PILL_TEXT_SIZE, PILL_PAD_X, PILL_PAD_Y and PILL_RING.
const _textSize = 12.0;
const _padX = 6.0;
const _padY = 2.0;
const _ring = 1.5;

/// The id a pill's image goes by: one per look, call and density, so a
/// window moved to a screen of another density draws its pills again.
String nativePillImageId(MapMarkerData marker, double pixelRatio) =>
    'halo-pill-${mapColorToHex(marker.color)}${mapColorToHex(marker.strokeColor)}${mapColorToHex(marker.labelColor!)}@${pixelRatio}x-${marker.label}';

/// Image pixels per logical pixel for a pill: the screen's own density, so a
/// call is not upscaled on a dense screen, but never under the 2x an
/// Operation Postcard is taken at, and never over 3x.
double nativePillPixelRatio(double devicePixelRatio) => min(max(devicePixelRatio.ceilToDouble(), 2), 3);

/// [marker]'s label on a pill of its colour, ringed in its stroke colour, at
/// [pixelRatio] image pixels per logical pixel. The caller disposes it.
Future<ui.Image> nativePillImage(MapMarkerData marker, double pixelRatio) async {
  final text = TextPainter(
    text: TextSpan(
      text: marker.label,
      style: TextStyle(fontSize: _textSize, fontWeight: FontWeight.w700, color: marker.labelColor, height: 1),
    ),
    textDirection: TextDirection.ltr,
  )..layout();
  final h = (_textSize * 1.2 + 2 * _padY).ceilToDouble();
  final w = max((text.width + 2 * _padX).ceilToDouble(), h);
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder)..scale(pixelRatio);
  // Inset by half the ring, which straddles the outline.
  final pill = RRect.fromRectAndRadius(Rect.fromLTWH(0, 0, w, h).deflate(_ring / 2), Radius.circular(h / 2 - _ring / 2));
  canvas
    ..drawRRect(pill, Paint()..color = marker.color)
    ..drawRRect(
      pill,
      Paint()
        ..color = marker.strokeColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = _ring,
    );
  // Centred on the ink, not the line box: a call is capitals and digits,
  // which sit high in a line box that leaves room for descenders.
  final baseline = text.computeDistanceToActualBaseline(TextBaseline.alphabetic);
  const capHeight = _textSize * 0.7;
  text.paint(canvas, Offset((w - text.width) / 2, h / 2 + capHeight / 2 - baseline));
  text.dispose();
  final picture = recorder.endRecording();
  try {
    return await picture.toImage((w * pixelRatio).ceil(), (h * pixelRatio).ceil());
  } finally {
    picture.dispose();
  }
}
