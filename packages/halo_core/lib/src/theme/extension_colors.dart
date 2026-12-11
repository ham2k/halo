// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A theme's colors as extensions are told them and write them back
// (docs/design/themes.md §10): a panel's render environment, `host.theme.get`,
// and the names a scene or an FYI message may give as a color. One table, so
// a name told is a name read, and read as the color told.

import 'theme_values.dart';

/// The names every extension API level tells a panel. A panel built before
/// themes reads them as `#RRGGBB` and may put them where only that notation
/// is accepted (an SVG fill, a scene text's color), so each is opaque: a
/// translucent one is told as it looks over `surface`.
const extensionColorRoles = [
  'surface',
  'surfaceContainer',
  'onSurface',
  'onSurfaceVariant',
  'accent',
  'primary',
  'onPrimary',
  'secondary',
  'outline',
  'outlineVariant',
  'error',
  'onError',
];

/// The two of [extensionColorRoles] that are not tokens, and the token each
/// one is: the Material error pair.
const _aliases = {'error': 'material.error', 'onError': 'material.onError'};

/// Every color [theme] tells an extension, by name, as `0xAARRGGBB`: each
/// token, and `error` and `onError`. Kept per theme: a scene panel's
/// environment is resolved on every layout pass.
Map<String, int> extensionColorValues(ResolvedTheme theme) => _values[theme] ??= _tell(theme);

final _values = Expando<Map<String, int>>();

Map<String, int> _tell(ResolvedTheme theme) {
  final ground = theme['surface'] | 0xff000000;
  return Map.unmodifiable({...theme.colors, for (final role in extensionColorRoles) role: _over(theme[_aliases[role] ?? role], ground)});
}

/// [color] drawn over the opaque [ground].
int _over(int color, int ground) {
  final alpha = (color >>> 24) / 255;
  int channel(int shift) => (((color >> shift) & 0xff) * alpha + ((ground >> shift) & 0xff) * (1 - alpha)).round();
  return 0xff000000 | channel(16) << 16 | channel(8) << 8 | channel(0);
}

/// [extensionColorValues] as extensions write a color: `#RRGGBB`, or
/// `#AARRGGBB` for a translucent one.
Map<String, String> extensionColors(ResolvedTheme theme) =>
    _hex[theme] ??= Map.unmodifiable({for (final color in extensionColorValues(theme).entries) color.key: _written(color.value)});

final _hex = Expando<Map<String, String>>();

String _written(int argb) =>
    (argb & 0xff000000) == 0xff000000 ? '#${(argb & 0xffffff).toRadixString(16).padLeft(6, '0')}' : '#${argb.toRadixString(16).padLeft(8, '0')}';

/// [theme] as `host.theme.get` answers it: its key, its mode, and
/// [extensionColors].
Map<String, Object> extensionTheme(ResolvedTheme theme) => {'key': theme.key, 'brightness': theme.mode.name, 'colors': extensionColors(theme)};
