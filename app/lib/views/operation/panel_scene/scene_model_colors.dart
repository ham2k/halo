// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

part of 'scene_model.dart';

/// The theme of the scene being read, null outside a read. Reading is
/// synchronous, so one scene is being read at a time.
HaloTokens? _reading;

/// [raw] as a color of the scene being read ([parseExtensionColor]): a
/// token's name is its theme's color for it. Outside a read, only the hex
/// notations are colors.
Color? sceneColor(String raw) => parseExtensionColor(raw, tokens: _reading);

/// Where the only hex notation is `#RRGGBB`: that, or a token's name.
bool _opaqueOrToken(String raw) => raw.startsWith('#') ? raw.length == 7 && sceneColor(raw) != null : sceneColor(raw) != null;

/// `#RRGGBB`, `#AARRGGBB` for a color with its own transparency, or a theme
/// token's name ([sceneColor]).
Color? _color(Map<dynamic, dynamic> json, String key) {
  final raw = json[key];
  if (raw == null) return null;
  final color = raw is String ? sceneColor(raw) : null;
  if (color == null) throw FormatException("Invalid scene color $key: '$raw' is not #RRGGBB, #AARRGGBB or a color's name");
  return color;
}
