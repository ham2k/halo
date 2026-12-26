// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// linux/runner/font_family_guard.cc keeps fonts without a family name from
// hanging the engine by standing in for the one fontconfig call the engine
// loads its fonts with. A Flutter upgrade that hands Skia a font config of its
// own stops making that call: the guard then compiles, links and does nothing,
// and the hang is back with no build or test saying so.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the engine still leaves loading the fonts to FcInitLoadConfigAndFonts', () {
    final flutterRoot = Platform.environment['FLUTTER_ROOT'];
    if (flutterRoot == null) fail('FLUTTER_ROOT is unset; the guard cannot be checked against the engine');
    final source = File('$flutterRoot/engine/src/flutter/txt/src/txt/platform_linux.cc');
    if (!source.existsSync()) fail('${source.path} is missing; revisit linux/runner/font_family_guard.cc against the engine');
    expect(
      source.readAsStringSync().replaceAll(RegExp(r'\s'), ''),
      contains('SkFontMgr_New_FontConfig(nullptr,'),
      reason: 'Only a null config makes Skia call FcInitLoadConfigAndFonts; revisit linux/runner/font_family_guard.cc',
    );
  });
}
