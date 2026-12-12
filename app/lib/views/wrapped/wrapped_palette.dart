// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Every color Wrapped draws. The slides are posters, shared as images, and
// look the same in every theme and on every device (themes.md §6: a surface
// that keeps colors of its own), so no theme token reaches them. They are
// all here, so that this file alone holds Wrapped's color literals.

import 'dart:ui' show Color;

const wrappedWhite = Color(0xFFFFFFFF);
const wrappedYellow = Color(0xFFFFD23F);
const wrappedGreen = Color(0xFF3DDC97);
const wrappedRed = Color(0xFFFF5E5B);

/// The line between the footer's logo and its call and year.
const wrappedDivider = Color(0x59FFFFFF);

/// Accents a slide draws in beside the shared ones above.
const wrappedMint = Color(0xFF95D5B2);
const wrappedSeafoam = Color(0xFF9EE6C9);
const wrappedApricot = Color(0xFFFFB870);
const wrappedCream = Color(0xFFFFE3C2);
const wrappedLilac = Color(0xFFE0AAFF);
const wrappedSky = Color(0xFF90E0EF);
const wrappedCyan = Color(0xFF5BC0EB);
const wrappedTeal = Color(0xFF0F5257);

/// Each slide's background, top to bottom.
abstract final class WrappedGradients {
  static const intro = [Color(0xFF1B1464), Color(0xFF0B0B2B)];
  static const totals = [wrappedRed, Color(0xFF7A1F5C)];
  static const bandsModes = [wrappedTeal, Color(0xFF062A30)];
  static const timeHabits = [Color(0xFF2B1055), Color(0xFF0B0B2B)];
  static const endings = [Color(0xFFD81B60), Color(0xFF3B0918)];
  static const activations = [Color(0xFF2D6A4F), Color(0xFF081C15)];
  static const hunting = [Color(0xFFC4661F), Color(0xFF3A1A08)];
  static const people = [Color(0xFF7B2CBF), Color(0xFF240046)];
  static const dxcc = [Color(0xFF0077B6), Color(0xFF03045E)];
  static const map = [Color(0xFF14213D), Color(0xFF000814)];
  static const distance = [Color(0xFF0B3C5D), Color(0xFF071A2B)];
  static const support = [Color(0xFF6A1B9A), Color(0xFF1C0630)];
}
