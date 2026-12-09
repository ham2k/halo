// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

void main() {
  // The samples are what an operator copies to start a theme of their own, so
  // one with something wrong in it teaches the mistake.
  test('every sample theme reads and resolves with nothing wrong, in the modes it is made for', () {
    expect(sampleThemeDocuments, isNotEmpty);
    final keys = <String>{};
    for (final raw in sampleThemeDocuments) {
      final document = ThemeDocument.read(raw);
      expect(document.problems, isEmpty, reason: document.key);
      expect(keys.add(document.key), isTrue, reason: 'two samples keyed ${document.key}');
      expect(document.key, isNot(ham2kThemeKey));
      for (final mode in themeModesOf(document)) {
        final resolved = resolveThemeDocument(document, mode);
        expect(resolved.problems, isEmpty, reason: '${document.key} in ${mode.name}');
        expect(resolved.theme.mode, mode);
        expect(resolved.theme.colors, isNot(ham2kTheme(mode).colors), reason: '${document.key} changes nothing in ${mode.name}');
      }
    }
  });

  // The picker fixes Theme Mode for a theme made for one mode, and the sample
  // is the only theme that ships showing it.
  test('one sample is made for a single mode and one for both', () {
    final modes = [for (final raw in sampleThemeDocuments) themeModesOf(ThemeDocument.read(raw)).length];
    expect(modes, containsAll([1, 2]));
  });

  group('a theme drawn from the colors kept for it', () {
    final base = ham2kTheme(ColorMode.dark);

    // The kept colors are whatever an older or newer version of the app
    // wrote: a token it did not know, or one whose value is not a color,
    // must not leave the theme short of a token a widget reads.
    test('has every token: the kept color where there is one, the base theme\'s elsewhere', () {
      final kept = ResolvedTheme.kept(base, key: 'mine', colors: {'surface': 0xFF0A0000, 'onSurface': 'red', 'notAToken': 0xFF123456});
      expect(kept.key, 'mine');
      expect(kept.mode, ColorMode.dark);
      expect(kept.colors.keys, unorderedEquals(base.colors.keys));
      expect(kept['surface'], 0xFF0A0000);
      expect(kept['onSurface'], base['onSurface']);
    });
  });
}
