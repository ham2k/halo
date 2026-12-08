// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The color space a theme's manipulations work in (docs/design/themes.md §7):
// OKLCH, where equal moves in lightness look equal whatever the hue. Plain
// Dart on ARGB integers, as the rest of the resolver is.

import 'dart:math' as math;

/// A color as lightness (0 black to 1 white), chroma (0 grey, upward) and hue
/// in radians.
typedef Oklch = ({double l, double c, double h});

Oklch oklchOf(int argb) {
  final r = _linear((argb >> 16) & 0xFF), g = _linear((argb >> 8) & 0xFF), b = _linear(argb & 0xFF);
  final l = _cbrt(0.4122214708 * r + 0.5363325363 * g + 0.0514459929 * b);
  final m = _cbrt(0.2119034982 * r + 0.6806995451 * g + 0.1073969566 * b);
  final s = _cbrt(0.0883024619 * r + 0.2817188376 * g + 0.6299787005 * b);
  final a = 1.9779984951 * l - 2.4285922050 * m + 0.4505937099 * s;
  final bb = 0.0259040371 * l + 0.7827717662 * m - 0.8086757660 * s;
  return (l: 0.2104542553 * l + 0.7936177850 * m - 0.0040720468 * s, c: math.sqrt(a * a + bb * bb), h: math.atan2(bb, a));
}

/// [color] as `0xAARRGGBB` with the opacity [alpha] (0 to 255).
///
/// A color sRGB cannot show gives up chroma until it can, keeping its
/// lightness and hue: clipping the channels instead would shift the hue, and a
/// lightened orange would come out yellow. It gives up none below [fitting],
/// a chroma the caller knows sRGB can show at this lightness and hue.
int argbOf(Oklch color, int alpha, {double fitting = 0}) {
  final l = color.l.clamp(0.0, 1.0);
  // The two ends have no chroma to keep, and the slack below would leave a
  // trace of the hue in them.
  if (l == 0 || l == 1) return ((alpha & 0xFF) << 24) | (l == 0 ? 0 : 0xFFFFFF);
  final rgb = _rgb(l, _fittingChroma(l, color.c, color.h, fitting), color.h);
  return ((alpha & 0xFF) << 24) | (_encoded(rgb.$1) << 16) | (_encoded(rgb.$2) << 8) | _encoded(rgb.$3);
}

/// The most chroma, [wanted] at most, that sRGB can show at this lightness
/// and hue; [known] is one it can.
///
/// Walked down from [wanted] and not halved up from grey: along sRGB's blue
/// edge a chroma that fits can have one below it that does not, and a search
/// that assumes otherwise settles well under the color it was given. The
/// stretch that fits there can be narrower than a step of the walk, which is
/// why the walk stops at [known] and does not go looking under it.
double _fittingChroma(double lightness, double wanted, double hue, double known) {
  if (wanted <= known || _fits(_rgb(lightness, wanted, hue))) return wanted;
  const walk = 64;
  var low = known, high = wanted;
  for (var step = 1; step < walk; step++) {
    final chroma = wanted - (wanted - known) * step / walk;
    if (_fits(_rgb(lightness, chroma, hue))) {
      low = chroma;
      break;
    }
    high = chroma;
  }
  for (var i = 0; i < 12; i++) {
    final mid = (low + high) / 2;
    if (_fits(_rgb(lightness, mid, hue))) {
      low = mid;
    } else {
      high = mid;
    }
  }
  return low;
}

(double, double, double) _rgb(double lightness, double chroma, double hue) {
  final a = chroma * math.cos(hue), b = chroma * math.sin(hue);
  final l = _cube(lightness + 0.3963377774 * a + 0.2158037573 * b);
  final m = _cube(lightness - 0.1055613458 * a - 0.0638541728 * b);
  final s = _cube(lightness - 0.0894841775 * a - 1.2914855480 * b);
  return (
    4.0767416621 * l - 3.3077115913 * m + 0.2309699292 * s,
    -1.2684380046 * l + 2.6097574011 * m - 0.3413193965 * s,
    -0.0041960863 * l - 0.7034186147 * m + 1.7076147010 * s,
  );
}

/// Within a rounding error of what a channel can hold: an in-gamut color sent
/// through the two conversions lands a hair outside 0 to 1.
bool _fits((double, double, double) rgb) {
  const slack = 0.0001;
  bool within(double channel) => channel >= -slack && channel <= 1 + slack;
  return within(rgb.$1) && within(rgb.$2) && within(rgb.$3);
}

double _linear(int channel) {
  final c = channel / 255;
  return c <= 0.04045 ? c / 12.92 : math.pow((c + 0.055) / 1.055, 2.4).toDouble();
}

int _encoded(double linear) {
  final c = linear.clamp(0.0, 1.0);
  final encoded = c <= 0.0031308 ? c * 12.92 : 1.055 * math.pow(c, 1 / 2.4) - 0.055;
  return (encoded * 255).round().clamp(0, 255);
}

double _cube(double x) => x * x * x;

double _cbrt(double x) => x < 0 ? -math.pow(-x, 1 / 3).toDouble() : math.pow(x, 1 / 3).toDouble();
