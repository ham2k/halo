// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

// WCAG 2.1 contrast ratio.
double _contrast(Color a, Color b) {
  final la = a.computeLuminance(), lb = b.computeLuminance();
  return (la > lb ? la + 0.05 : lb + 0.05) / (la > lb ? lb + 0.05 : la + 0.05);
}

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

    // A menu the color of the pane it opens over is held apart by its shadow
    // alone, and one the color of the band dims what is written on it: the
    // error red has to stay readable, as on the radio picker's trouble line.
    test('a stock menu is a step off the surface, and the error red still reads on it', () {
      for (final brightness in Brightness.values) {
        final scheme = buildHaLoTheme(brightness).colorScheme;
        expect(scheme.surfaceContainer, isNot(scheme.surface), reason: '$brightness');
        expect(scheme.surfaceContainer, isNot(scheme.surfaceContainerHighest), reason: '$brightness');
        expect(_contrast(scheme.error, scheme.surfaceContainer), greaterThanOrEqualTo(3.3), reason: '$brightness');
      }
    });

    // A band the app knows and the table lacks draws in `band.other`'s grey
    // with nothing to say so: on a map it is one more grey dot.
    test('every band the app knows has a color', () {
      expect(HaLoColors.light.bands.keys, unorderedEquals(extendedBands));
      expect(HaLoColors.dark.bands.keys, unorderedEquals(extendedBands));
    });

    // Both levels are green and bold, so luminance is what tells one from the
    // other, and each still has to read as text where a spot row puts it. The
    // lower level is the one a worked row most often carries, at 60%: an
    // accent that fades below the plain label beside it marks nothing.
    test('the two attention greens read on the surface and apart from each other', () {
      for (final brightness in Brightness.values) {
        final theme = buildHaLoTheme(brightness);
        final colors = HaLoColors.fromTheme(theme);
        final surface = theme.colorScheme.surface;
        Color worked(Color color) => Color.alphaBlend(color.withValues(alpha: 0.6), surface);
        expect(_contrast(colors.important, surface), greaterThanOrEqualTo(3.0), reason: 'important, $brightness');
        expect(_contrast(colors.lessImportant, surface), greaterThanOrEqualTo(4.5), reason: 'lessImportant, $brightness');
        expect(_contrast(colors.important, colors.lessImportant), greaterThanOrEqualTo(1.5), reason: 'apart, $brightness');
        expect(
          _contrast(worked(colors.lessImportant), surface),
          greaterThanOrEqualTo(_contrast(worked(theme.colorScheme.outline), surface) * 0.9),
          reason: 'lessImportant on a worked row, $brightness',
        );
      }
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

      const light = (barrier: Color(0x8A000000), sheet: Color(0xFFF7F8FA), row: Color(0xFFFFFFFF));
      const dark = (barrier: Color(0x4DFFFFFF), sheet: Color(0xFF1E2224), row: Color(0xFF212426));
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
  'scheme.surfaceContainer': (t) => t.colorScheme.surfaceContainer,
  'scheme.surfaceContainerHighest': (t) => t.colorScheme.surfaceContainerHighest,
  'scheme.onSurfaceVariant': (t) => t.colorScheme.onSurfaceVariant,
  'scheme.outline': (t) => t.colorScheme.outline,
  'scheme.outlineVariant': (t) => t.colorScheme.outlineVariant,
  'colors.important': (t) => HaLoColors.fromTheme(t).important,
  'colors.notice': (t) => HaLoColors.fromTheme(t).notice,
  'colors.onNotice': (t) => HaLoColors.fromTheme(t).onNotice,
  'colors.devMode': (t) => HaLoColors.fromTheme(t).devMode,
  'colors.lessImportant': (t) => HaLoColors.fromTheme(t).lessImportant,
  'colors.alert': (t) => HaLoColors.fromTheme(t).alert,
  'colors.onAlert': (t) => HaLoColors.fromTheme(t).onAlert,
  for (final band in extendedBands) 'band.$band': (t) => HaLoColors.fromTheme(t).bands[band]!,
  for (final name in _pinnedTokens.keys) name: (t) => HaloTokens.fromTheme(t)[name],
};

/// The tokens a widget reads by name, with no role or field between: what
/// each is in the built-in theme, light then dark.
const _pinnedTokens = <String, (int, int)>{
  'accent': (0xFF006783, 0xFF00B4E6),
  'background': (0xFFFBFCFE, 0xFF191C1E),
  'text': (0xFF191C1E, 0xFFE1E3E5),
  'textMuted': (0xFF40484C, 0xFFC0C8CD),
  'border': (0xFF70787D, 0xFF8A9296),
  'divider': (0xFFDCE6E8, 0xFF283034),
  'surfaceContainer': (0xFFDCE4E9, 0xFF40484C),
  'selection': (0x24006783, 0x2400B4E6),
  // The post-it's ink, the same in both modes like the post-it.
  'onNotice': (0xFF15140A, 0xFF15140A),
  'header.background': (0xFF006783, 0xFF006783),
  'header.text': (0xFFF0F0F0, 0xFFF0F0F0),
  'tab.text': (0xB3F0F0F0, 0xB3F0F0F0),
  'tab.selectedText': (0xFFF0F0F0, 0xFFF0F0F0),
  'tab.indicator': (0xFFBCE9FF, 0xFFBCE9FF),
  'statusBar.background': (0xFF006783, 0xFF006783),
  'statusBar.text': (0xFFF0F0F0, 0xFFF0F0F0),
  'statusBar.warning': (0xFFFFD54F, 0xFFFFD54F),
  'statusBar.critical': (0xFFFFB4AB, 0xFFFFB4AB),
  'rail.background': (0xFFDCE4E9, 0xFF40484C),
  'rail.icon': (0xFF40484C, 0xFFC0C8CD),
  'rail.selected': (0xFF006783, 0xFF6FC7E0),
  'splitter.background': (0xFF006783, 0xFF006783),
  'splitter.grip': (0xFFF0F0F0, 0xFFF0F0F0),
  // A shadow in light and a glow in dark, where a black shadow disappears
  // into the surfaces; the glow needs less strength to read as the same
  // weight.
  'chrome.shadow': (0x29000000, 0x1AFFFFFF),
  // Fully transparent in light: the shadow does the whole job there.
  'chrome.hairline': (0x00000000, 0xFF616161),
  'chrome.grip': (0xFF40484C, 0xFFC0C8CD),
  // Dimmed in light; black in dark, where a half-transparent light line
  // vanishes against the glow.
  'chrome.restingGrip': (0x8040484C, 0xFF000000),
  'button.action': (0xFF00B4E6, 0xFF00B4E6),
  'field.label': (0xFF40484C, 0xFFC0C8CD),
  'field.border': (0xFF70787D, 0xFF8A9296),
  'field.background': (0x00000000, 0x00000000),
  'field.cursor': (0xFF006783, 0xFF00B4E6),
  'field.focused.label': (0xFF40484C, 0xFFC0C8CD),
  'field.focused.border': (0xFF000000, 0xFFFFFFFF),
  'field.focused.background': (0x00000000, 0x00000000),
  'field.disabled.label': (0xFF40484C, 0xFFC0C8CD),
  'field.disabled.border': (0x1F191C1E, 0x1FE1E3E5),
  'field.disabled.background': (0x00000000, 0x00000000),
  'field.error': (0xFFFF1A1A, 0xFFF79797),
  // Near the surface in both modes: the rows are `list.row`, and this only
  // has to differ from them where it shows below the last one.
  'list.background': (0xFFF7F8FA, 0xFF1E2224),
  'list.row': (0xFFFBFCFE, 0xFF191C1E),
  'list.rowText': (0xFF0D0E0F, 0xFFF0F1F2),
  'list.rowTextMuted': (0xFF2D3235, 0xFFD1D6D9),
  'list.rowSelected': (0xFFD2E3FC, 0xFF3E6096),
  'list.rowSelectedText': (0xFF001C3A, 0xFFD2E3FC),
  'list.rowSelectedBorder': (0xFF005FAF, 0xFF5B9EDE),
  'list.rowHighlighted': (0xFFEBF2FD, 0xFF28374E),
  'list.header.background': (0xFFDCE4E9, 0xFF40484C),
  'list.header.text': (0xFF40484C, 0xFFC0C8CD),
  'list.header.border': (0xFF70787D, 0xFF8A9296),
  // Opaque: each is a wash mixed into the surface, not laid over it.
  'list.eventRow': (0xFFD8E7ED, 0xFF142D34),
  'list.eventRowBorder': (0xFFA3C8D3, 0xFF0D4251),
  'list.noteRow': (0xFFFCF5B4, 0xFFADA877),
  'log.background': (0xFFDCE4E9, 0xFF40484C),
  'dialog.background': (0xFFFBFCFE, 0xFF191C1E),
  // The band a step toward `primary`: what Material's tint made of
  // `surfaceContainer` on a surface raised to a pane's elevation.
  'dialog.header': (0xFFC4D6DE, 0xFF394B52),
  'dialog.headerText': (0xFF191C1E, 0xFFE1E3E5),
  'dialog.secondaryHeader': (0xFFE0E9EE, 0xFF293438),
  'dialog.footer': (0xFFC4D6DE, 0xFF394B52),
  'dialog.barrier': (0x8A000000, 0x4DFFFFFF),
  'dialog.shadow': (0x4D000000, 0x4D000000),
  // The surface a step toward `primary`, as `dialog.header` is of its band.
  'pane.fullSize.background': (0xFFDFECF0, 0xFF162429),
  // The logging area's two sets hold the same parts, one in each hue.
  'logging.new.background': (0xFFFFDCC6, 0xFF8C4F20),
  'logging.new.text': (0xFF311300, 0xFFFFDCC6),
  'logging.new.accent': (0xFF964900, 0xFFD9904C),
  'logging.new.onAccent': (0xFFF0F0F0, 0xFF4C2700),
  'logging.new.chip': (0xFFE6AB73, 0xFF5D3918),
  'logging.new.disabledChip': (0xFFE6BF9F, 0xFF66452B),
  'logging.new.onDisabledChip': (0xFF473021, 0xFFCBB1A0),
  'logging.edit.background': (0xFFD2E3FC, 0xFF3E6096),
  'logging.edit.text': (0xFF001C3A, 0xFFD2E3FC),
  'logging.edit.accent': (0xFF005FAF, 0xFF5B9EDE),
  'logging.edit.onAccent': (0xFFF0F0F0, 0xFF002B4C),
  'logging.edit.chip': (0xFF5B9EDE, 0xFF244462),
  'logging.edit.disabledChip': (0xFF91B5DB, 0xFF364E6A),
  'logging.edit.onDisabledChip': (0xFF1E334A, 0xFFA7B6C9),
  'logging.field.background': (0xFFFBFCFE, 0xFF191C1E),
  // The filter bar starts from the logging area's new-QSO colors.
  'spots.filter.background': (0xFFFFDCC6, 0xFF8C4F20),
  'spots.filter.text': (0xFF311300, 0xFFFFDCC6),
  'spots.filter.chip': (0xFFE6AB73, 0xFF5D3918),
  // Half the logging area's ground over the list's.
  'spots.current': (0xFFFDECE2, 0xFF53361F),
  'spots.currentEditing': (0xFFE7F0FD, 0xFF2C3E5A),
  'fyi.alert': (0xFFFF1A1A, 0xFFFF1A1A),
  'fyi.warning': (0xFF9A7B00, 0xFFFFC107),
  'self': (0xFF964900, 0xFFD9904C),
  'pending': (0xFF964900, 0xFFD9904C),
  'caution.background': (0xFFFFDCC6, 0xFF8C4F20),
  'caution.text': (0xFF311300, 0xFFFFDCC6),
  'edit.dropTarget': (0xFF964900, 0xFFD9904C),
  // The status steps and series a widget reads directly, and the tokens of
  // single places.
  'danger': (0xFFD04A34, 0xFFD04A34),
  'onDanger': (0xFFFFFFFF, 0xFFFFFFFF),
  'seriesA': (0xFF6B4BC8, 0xFFA08CF0),
  'onSeriesA': (0xFFFFFFFF, 0xFF24124F),
  'seriesAText': (0xFF5A3DB0, 0xFFB9A9F5),
  'seriesB': (0xFFFF9A00, 0xFFFFB000),
  'onSeriesB': (0xFF3A2A00, 0xFF3A2A00),
  'seriesBText': (0xFF945200, 0xFFFFBF1F),
  'link': (0xFF005FAF, 0xFF5B9EDE),
  'edit.frame': (0xFF00B4E6, 0xFF00B4E6),
  'edit.selectedTab': (0xFF003049, 0xFF003049),
  'edit.scrim': (0x80808080, 0x80808080),
  'tone.good': (0xFF005000, 0xFF81C784),
  'tone.good.onAccent': (0xFF81C784, 0xFF005000),
  'tone.partial': (0xFF553F00, 0xFFFFD54F),
  'tone.partial.onAccent': (0xFFFFD54F, 0xFF553F00),
  'tone.bad': (0xFF900000, 0xFFF79797),
  'tone.bad.onAccent': (0xFFF79797, 0xFF900000),
  'connected': (0xFF2E9E4F, 0xFF4E9A51),
  'pill.positive.background': (0xFF2E7D32, 0xFF2E7D32),
  'pill.positive.text': (0xFFFFFFFF, 0xFFFFFFFF),
  'pill.info.background': (0xFF666666, 0xFF666666),
  'pill.info.text': (0xFFFFFFFF, 0xFFFFFFFF),
  'location.missing': (0xFFB3261E, 0xFFB3261E),
  'location.onPin': (0xFFFFFFFF, 0xFFFFFFFF),
  'errorTile.text': (0xFFB3261E, 0xFFB3261E),
  'errorTile.background': (0x14B3261E, 0x14B3261E),
  'errorTile.border': (0x66B3261E, 0x66B3261E),
  'solar.good': (0xFF2E9E4F, 0xFF4E9A51),
  'solar.fair': (0xFFC08316, 0xFFC08316),
  'solar.poor': (0xFFD04A34, 0xFFD04A34),
  'solar.severe': (0xFF8B5CC7, 0xFF8B5CC7),
  'field.error.wash': (0x1AFF1A1A, 0x33F79797),
  'notice.link': (0xFF005FAF, 0xFF005FAF),
  'logging.link': (0xFF005FAF, 0xFFD2E3FC),
  'logging.manualTime': (0xFF900000, 0xFF900000),
  'spotting.respotSoon': (0xFF001C99, 0xFF7DF9FF),
  'spotting.respotSoon.onAccent': (0xFF7DF9FF, 0xFF001C99),
  'suggestion.added': (0xFF00B400, 0xFF3CF03C),
  'glyph.glow': (0x40000000, 0x66FFFFFF),
  'fyi.run': (0xFF4F8559, 0xFF4F8559),
  'fyi.sp': (0xFF7787A3, 0xFF7787A3),
  'scroll.shadow': (0x38000000, 0x38000000),
  'palette.shadow': (0x73000000, 0x73000000),
  'palette.results.shadow': (0x59000000, 0x59000000),
  'button.action.shadow': (0x26000000, 0x26000000),
  'statusBar.menu.background': (0xFF1A768F, 0xFF1A768F),
  'operation.chip.companion': (0xFF408DA2, 0xFF408DA2),
  'screenshots.more.background': (0x8A000000, 0x8A000000),
  'screenshots.more.text': (0xFFFFFFFF, 0xFFFFFFFF),
  'extension.accent': (0xFF52525B, 0xFF52525B),
  'extension.onAccent': (0xFFFFFFFF, 0xFFFFFFFF),
  'postcard.light.band': (0xB3F2F8FA, 0xB3F2F8FA),
  'postcard.light.ink': (0xFF222222, 0xFF222222),
  'postcard.light.glow': (0x59000000, 0x00000000),
  'postcard.dark.band': (0xB3121A20, 0xB3121A20),
  'postcard.dark.ink': (0xFFEEEEEE, 0xFFEEEEEE),
  'postcard.dark.glow': (0x00FFFFFF, 0x59FFFFFF),
  'postcard.custom': (0xFF00BFA5, 0xFF00BFA5),
  'home.branding.veil': (0x8CFBFCFE, 0x9E191C1E),
  'home.branding.name': (0xFF212121, 0xFF212121),
  'supporter.background': (0xFFFBFAE6, 0xFF30322C),
  'supporter.border': (0xFFB07B4B, 0xFFB07B4B),
  'qr.background': (0xFFFFFFFF, 0xFFFFFFFF),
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
  'scheme.onSecondaryContainer': (0xFF001C3A, 0xFFD2E3FC),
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
  // What a stock menu paints with: a step off `surface`, not the band.
  'scheme.surfaceContainer': (0xFFF1F3F6, 0xFF212426),
  'scheme.surfaceContainerHighest': (0xFFDCE4E9, 0xFF40484C),
  'scheme.onSurfaceVariant': (0xFF40484C, 0xFFC0C8CD),
  'scheme.outline': (0xFF70787D, 0xFF8A9296),
  'scheme.outlineVariant': (0xFFDCE6E8, 0xFF283034),
  'colors.important': (0xFF1AA01A, 0xFF1AC81A),
  'colors.notice': (0xFFFCF4A7, 0xFFFCF4A7),
  'colors.onNotice': (0xFF15140A, 0xFF15140A),
  'colors.devMode': (0xFFDB7204, 0xFFF7A145),
  'colors.lessImportant': (0xFF005000, 0xFF4E9A51),
  'colors.alert': (0xFFFF1A1A, 0xFFFF1A1A),
  'colors.onAlert': (0xFFFFFFFF, 0xFFFFFFFF),
  'band.2190m': (0xFF51015C, 0xFF51015C),
  'band.630m': (0xFF70017E, 0xFF70017E),
  'band.560m': (0xFF9002A3, 0xFF9002A3),
  'band.160m': (0xFFB402CC, 0xFFB402CC),
  'band.80m': (0xFF6E20F5, 0xFF6E20F5),
  'band.60m': (0xFF1E3DEB, 0xFF1E3DEB),
  'band.40m': (0xFF1686F0, 0xFF1686F0),
  'band.30m': (0xFF15C2BC, 0xFF15C2BC),
  'band.20m': (0xFF49C215, 0xFF49C215),
  'band.17m': (0xFFB9D624, 0xFFB9D624),
  'band.15m': (0xFFF2F211, 0xFFF2F211),
  'band.12m': (0xFFE69119, 0xFFE69119),
  'band.11m': (0xFFE67919, 0xFFE67919),
  'band.10m': (0xFFE66119, 0xFFE66119),
  'band.6m': (0xFFEB1018, 0xFFEB1018),
  'band.5m': (0xFFB402CC, 0xFFB402CC),
  'band.4m': (0xFF6E20F5, 0xFF6E20F5),
  'band.2m': (0xFF1E3DEB, 0xFF1E3DEB),
  'band.1.25m': (0xFF15C2BC, 0xFF15C2BC),
  'band.70cm': (0xFF49C215, 0xFF49C215),
  'band.33cm': (0xFFF2F211, 0xFFF2F211),
  'band.23cm': (0xFFE69119, 0xFFE69119),
  'band.13cm': (0xFFEB1018, 0xFFEB1018),
  'band.9cm': (0xFFB402CC, 0xFFB402CC),
  'band.6cm': (0xFF6E20F5, 0xFF6E20F5),
  'band.3cm': (0xFF1E3DEB, 0xFF1E3DEB),
  'band.1.25cm': (0xFF1686F0, 0xFF1686F0),
  'band.6mm': (0xFF15C2BC, 0xFF15C2BC),
  'band.4mm': (0xFF49C215, 0xFF49C215),
  'band.2.5mm': (0xFFB9D624, 0xFFB9D624),
  'band.2mm': (0xFFF2F211, 0xFFF2F211),
  'band.1mm': (0xFFE69119, 0xFFE69119),
  'band.submm': (0xFFEB1018, 0xFFEB1018),
  'band.other': (0xFF808080, 0xFF808080),
  ..._pinnedTokens,
};
