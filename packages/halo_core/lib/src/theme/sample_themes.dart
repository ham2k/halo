// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

/// The theme documents that ship beside the built-in theme
/// (docs/design/themes.md §8), as a theme file decodes to: each is read with
/// `ThemeDocument.read`, as an imported one is. They are examples as much as
/// themes, so each shows something a theme can do: one made for a single
/// mode, and one that gives each mode its own neutrals in `colors`.
const sampleThemeDocuments = <Map<String, Object?>>[
  {
    'ham2k-theme': 1,
    'key': 'night-ops',
    'name': 'Night Ops',
    'modes': ['dark'],
    'dark': {
      'surface': '#0A0000',
      'surfaceBright': '#160404',
      'surfaceDim': '#100202',
      'surfaceContainer': '#2E0C0A',
      'onSurface': '#FF6B5E',
      'onSurfaceVariant': '#C9544A',
      'outline': '#8C332C',
      'outlineVariant': '#3C1412',
      'primary': '#7A1610',
      'secondary': '#8C5F5B',
      'tertiary': '#B3261E',
    },
  },
  {
    'ham2k-theme': 1,
    'key': 'high-contrast',
    'name': 'High Contrast',
    'colors': {
      'surface': {'light': '#FFFFFF', 'dark': '#000000'},
      'surfaceBright': {'light': '#FFFFFF', 'dark': '#0C0C0C'},
      'surfaceDim': {'light': '#F1F1F1', 'dark': '#060606'},
      'surfaceContainer': {'light': '#C4CDD3', 'dark': '#3C4247'},
      'onSurface': {'light': '#000000', 'dark': '#FFFFFF'},
      'onSurfaceVariant': {'light': '#1E2327', 'dark': '#E8ECEF'},
      'outline': {'light': '#2E3438', 'dark': '#C6CCD0'},
      'outlineVariant': {'light': '#868E94', 'dark': '#6C747A'},
      'primary': '#004A60',
      'secondary': '#00427F',
    },
  },
];
