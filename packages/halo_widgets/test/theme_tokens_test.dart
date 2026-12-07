// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('HaloTokens', () {
    // The fallback below hides a theme that lost its tokens: it would go on
    // drawing the built-in colors under any theme that is selected.
    test('the app theme carries the tokens of its own mode', () {
      for (final (brightness, mode) in [(Brightness.light, ColorMode.light), (Brightness.dark, ColorMode.dark)]) {
        final tokens = buildHaLoTheme(brightness).extension<HaloTokens>();
        expect(tokens?.resolved.mode, mode, reason: '$brightness');
      }
    });

    // Light tokens on a dark surface is the failure that is hardest to see,
    // and most widget tests pump a bare MaterialApp.
    test('a theme without tokens gets the built-in ones in its own brightness', () {
      expect(HaloTokens.fromTheme(ThemeData(brightness: Brightness.dark)), HaloTokens.dark);
      expect(HaloTokens.fromTheme(ThemeData(brightness: Brightness.light)), HaloTokens.light);
    });

    // Every role and field is read through a token name, and every value sits
    // in one table, so a wrong name at a read or a wrong digit in the table
    // shows nowhere but here. An edit to these pins is a visible change to the
    // app, and belongs with the change that means it.
    test('the built-in theme paints exactly these colors', () {
      final light = buildHaLoTheme(Brightness.light), dark = buildHaLoTheme(Brightness.dark);
      expect(_painted.keys, unorderedEquals(_pinned.keys));
      for (final MapEntry(key: name, value: read) in _painted.entries) {
        final (inLight, inDark) = _pinned[name]!;
        expect(read(light), Color(inLight), reason: '$name, light');
        expect(read(dark), Color(inDark), reason: '$name, dark');
      }
    });

    // A band added to the table and not to the pins would be a color nothing
    // holds still.
    test('every band color is pinned', () {
      final pinned = [
        for (final name in _pinned.keys)
          if (name.startsWith('band.')) name.substring('band.'.length),
      ];
      expect(HaLoColors.light.bands.keys, unorderedEquals(pinned));
      expect(HaLoColors.dark.bands.keys, unorderedEquals(pinned));
    });

    test('the band colors cannot be written to', () {
      expect(() => HaLoColors.light.bands['2m'] = const Color(0xFF000000), throwsUnsupportedError);
    });

    // Through the functions the app calls, not a second copy of the names
    // they read: a misspelled name inside one throws here rather than the
    // first time somebody opens a sheet.
    testWidgets('the sheet and barrier helpers paint exactly these colors', (tester) async {
      Future<({Color barrier, Color sheet, Color row})> under(ThemeData theme) async {
        late ({Color barrier, Color sheet, Color row}) read;
        await tester.pumpWidget(
          MaterialApp(
            theme: theme,
            home: Builder(
              builder: (context) {
                read = (barrier: haloBarrierColor(context), sheet: haloSheetListBackground(context), row: haloSheetRowColor(context));
                return const SizedBox();
              },
            ),
          ),
        );
        // MaterialApp animates from the theme it had: the first build after a
        // change still paints the old one.
        await tester.pumpAndSettle();
        return read;
      }

      const light = (barrier: Color(0x8A000000), sheet: Color(0xFFF3F4F6), row: Color(0xFFFFFFFF));
      const dark = (barrier: Color(0x4DFFFFFF), sheet: Color(0xFF141618), row: Color(0xFF212426));
      expect(await under(buildHaLoTheme(Brightness.light)), light);
      expect(await under(buildHaLoTheme(Brightness.dark)), dark);

      // The Information panel draws a dark face inside a light app by swapping
      // the ColorScheme and keeping the theme's extensions. What is under it
      // paints for the face it sits on, not for the app around it.
      final appLight = buildHaLoTheme(Brightness.light);
      final darkFace = appLight.copyWith(colorScheme: buildHaLoTheme(Brightness.dark).colorScheme);
      expect(darkFace.extension<HaloTokens>(), HaloTokens.light, reason: 'the face keeps the app\'s tokens, which is the trap');
      expect(await under(darkFace), dark);
    });

    test('a prefix no token has is refused, as a name is', () {
      expect(() => HaloTokens.light.under('bnad.'), throwsArgumentError);
      expect(() => HaloTokens.light['sheet.rwo'], throwsArgumentError);
    });

    test('band colors are keyed by band, without the token prefix', () {
      expect(HaloTokens.light.under('band.').keys, containsAll(['160m', '20m', 'other']));
      expect(HaloTokens.light.under('band.')['20m'], HaloTokens.light['band.20m']);
    });

    // ThemeData compares extensions with ==; an unequal copy of the same
    // colors restarts the theme animation on every rebuild.
    test('compares by the colors it resolved to', () {
      final again = HaloTokens(resolveTheme(key: ham2kThemeKey, mode: ColorMode.light, tokens: ham2kThemeTokens));
      expect(again, HaloTokens.light);
      expect(again.hashCode, HaloTokens.light.hashCode);
      expect(HaloTokens.light, isNot(HaloTokens.dark));
    });
  });
}

/// Every color the app theme hands out, by where it is read from.
final _painted = <String, Color Function(ThemeData)>{
  'scheme.primary': (t) => t.colorScheme.primary,
  'scheme.onPrimary': (t) => t.colorScheme.onPrimary,
  'scheme.primaryContainer': (t) => t.colorScheme.primaryContainer,
  'scheme.onPrimaryContainer': (t) => t.colorScheme.onPrimaryContainer,
  'scheme.secondary': (t) => t.colorScheme.secondary,
  'scheme.onSecondary': (t) => t.colorScheme.onSecondary,
  'scheme.secondaryContainer': (t) => t.colorScheme.secondaryContainer,
  'scheme.onSecondaryContainer': (t) => t.colorScheme.onSecondaryContainer,
  'scheme.tertiary': (t) => t.colorScheme.tertiary,
  'scheme.onTertiary': (t) => t.colorScheme.onTertiary,
  'scheme.tertiaryContainer': (t) => t.colorScheme.tertiaryContainer,
  'scheme.onTertiaryContainer': (t) => t.colorScheme.onTertiaryContainer,
  'scheme.error': (t) => t.colorScheme.error,
  'scheme.onError': (t) => t.colorScheme.onError,
  'scheme.errorContainer': (t) => t.colorScheme.errorContainer,
  'scheme.onErrorContainer': (t) => t.colorScheme.onErrorContainer,
  'scheme.surface': (t) => t.colorScheme.surface,
  'scheme.onSurface': (t) => t.colorScheme.onSurface,
  'scheme.surfaceContainerHighest': (t) => t.colorScheme.surfaceContainerHighest,
  'scheme.onSurfaceVariant': (t) => t.colorScheme.onSurfaceVariant,
  'scheme.outline': (t) => t.colorScheme.outline,
  'scheme.outlineVariant': (t) => t.colorScheme.outlineVariant,
  'colors.important': (t) => HaLoColors.fromTheme(t).important,
  'colors.notice': (t) => HaLoColors.fromTheme(t).notice,
  'colors.onNotice': (t) => HaLoColors.fromTheme(t).onNotice,
  'colors.tertiaryLight': (t) => HaLoColors.fromTheme(t).tertiaryLight,
  'colors.secondaryLight': (t) => HaLoColors.fromTheme(t).secondaryLight,
  'colors.devMode': (t) => HaLoColors.fromTheme(t).devMode,
  'colors.tabIndicator': (t) => HaLoColors.fromTheme(t).tabIndicator,
  'colors.onSurfaceAccent': (t) => HaLoColors.fromTheme(t).onSurfaceAccent,
  'colors.spotMultiplier': (t) => HaLoColors.fromTheme(t).spotMultiplier,
  'colors.listBackground': (t) => HaLoColors.fromTheme(t).listBackground,
  'colors.alert': (t) => HaLoColors.fromTheme(t).alert,
  'colors.onAlert': (t) => HaLoColors.fromTheme(t).onAlert,
  for (final band in const ['160m', '80m', '60m', '40m', '30m', '20m', '17m', '15m', '12m', '10m', '6m', '2m', '70cm', 'other'])
    'band.$band': (t) => HaLoColors.fromTheme(t).bands[band]!,
};

/// What each of [_painted] is in the built-in theme: light, then dark.
const _pinned = <String, (int, int)>{
  'scheme.primary': (0xFF006783, 0xFF006783),
  'scheme.onPrimary': (0xFFF0F0F0, 0xFFF0F0F0),
  'scheme.primaryContainer': (0xFFBCE9FF, 0xFF006783),
  'scheme.onPrimaryContainer': (0xFF001F29, 0xFFBCE9FF),
  'scheme.secondary': (0xFF005FAF, 0xFF5B9EDE),
  'scheme.onSecondary': (0xFFF0F0F0, 0xFF002B4C),
  'scheme.secondaryContainer': (0xFFD2E3FC, 0xFF3E6096),
  'scheme.onSecondaryContainer': (0xFF001C3A, 0xFFD4E3FF),
  'scheme.tertiary': (0xFF964900, 0xFFD9904C),
  'scheme.onTertiary': (0xFFF0F0F0, 0xFF4C2700),
  'scheme.tertiaryContainer': (0xFFFFDCC6, 0xFF8C4F20),
  'scheme.onTertiaryContainer': (0xFF311300, 0xFFFFDCC6),
  'scheme.error': (0xFFFF1A1A, 0xFFF79797),
  'scheme.onError': (0xFFFFFFFF, 0xFF680003),
  'scheme.errorContainer': (0xFFFFDAD6, 0xFFF79797),
  'scheme.onErrorContainer': (0xFF410002, 0xFF680003),
  'scheme.surface': (0xFFFBFCFE, 0xFF191C1E),
  'scheme.onSurface': (0xFF191C1E, 0xFFE1E3E5),
  'scheme.surfaceContainerHighest': (0xFFDCE4E9, 0xFF40484C),
  'scheme.onSurfaceVariant': (0xFF40484C, 0xFFC0C8CD),
  'scheme.outline': (0xFF70787D, 0xFF8A9296),
  'scheme.outlineVariant': (0xFFDCE6E8, 0xFF283034),
  'colors.important': (0xFF1AA01A, 0xFF1AC81A),
  'colors.notice': (0xFFFCF4A7, 0xFFFCF4A7),
  'colors.onNotice': (0xFF15140A, 0xFF15140A),
  'colors.tertiaryLight': (0xFFE6AB73, 0xFF5D3918),
  'colors.secondaryLight': (0xFF69A9DF, 0xFF244462),
  'colors.devMode': (0xFFDB7204, 0xFFF7A145),
  'colors.tabIndicator': (0xFFBCE9FF, 0xFFBCE9FF),
  'colors.onSurfaceAccent': (0xFF006783, 0xFF00A8D6),
  'colors.spotMultiplier': (0xFFC2500F, 0xFFFF8A4C),
  'colors.listBackground': (0xFFF7F8FA, 0xFF1E2224),
  'colors.alert': (0xFFFF1A1A, 0xFFFF1A1A),
  'colors.onAlert': (0xFFFFFFFF, 0xFFFFFFFF),
  'band.160m': (0xFFB402CC, 0xFFB402CC),
  'band.80m': (0xFF6E20F5, 0xFF6E20F5),
  'band.60m': (0xFF1E3DEB, 0xFF1E3DEB),
  'band.40m': (0xFF1686F0, 0xFF1686F0),
  'band.30m': (0xFF15C2BC, 0xFF15C2BC),
  'band.20m': (0xFF49C215, 0xFF49C215),
  'band.17m': (0xFFB9D624, 0xFFB9D624),
  'band.15m': (0xFFF2F211, 0xFFF2F211),
  'band.12m': (0xFFE69119, 0xFFE69119),
  'band.10m': (0xFFE66119, 0xFFE66119),
  'band.6m': (0xFFEB1018, 0xFFEB1018),
  'band.2m': (0xFFEB1018, 0xFFEB1018),
  'band.70cm': (0xFF7E10EB, 0xFF7E10EB),
  'band.other': (0xFF000000, 0xFF000000),
};
