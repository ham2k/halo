// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/views/map/native_map_available_io.dart';

void main() {
  // The engine is built for macOS 14.3 and HaLo runs from macOS 12: an older
  // system let through would load a library that can crash past any catch.
  test('macOS older than the engine keeps the webview map', () {
    expect(macOSRunsEngine('Version 12.7.6 (Build 21H1320)'), isFalse);
    expect(macOSRunsEngine('Version 13.7.1 (Build 22H221)'), isFalse);
    expect(macOSRunsEngine('Version 14.2.1 (Build 23C71)'), isFalse);
  });

  // Comparing minors as text, or majors alone, would refuse 14.10 or 26.
  test('macOS 14.3 and newer draws with the engine', () {
    expect(macOSRunsEngine('Version 14.3 (Build 23D56)'), isTrue);
    expect(macOSRunsEngine('Version 14.10 (Build 23X1)'), isTrue);
    expect(macOSRunsEngine('Version 15.0 (Build 24A335)'), isTrue);
    expect(macOSRunsEngine('Version 26 (Build 25A354)'), isTrue);
  });

  test('a version that names no number is unreadable, not a pass', () {
    expect(macOSRunsEngine('Version unknown'), isNull);
  });
}
