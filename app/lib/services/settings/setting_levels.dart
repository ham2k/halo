// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The levels a setting's value can be stored at, and which of them each
// setting allows (docs/design/settings.md §1–§3).

/// The levels of the cascade, narrowest first: a read takes the first one
/// holding a value.
enum SettingLevel { panel, layout, profile, device, account }

/// The levels a setting may be stored at, and where a plain edit of a value
/// still at its default lands (settings.md §3).
class SettingDeclaration {
  final Set<SettingLevel> levels;
  final SettingLevel defaultLevel;

  /// Pinned to this device and outside the cascade: read from and written to
  /// the flat store, never leveled and never synced.
  final bool local;

  const SettingDeclaration(this.levels, this.defaultLevel) : local = false;

  const SettingDeclaration._local() : levels = const {}, defaultLevel = SettingLevel.device, local = true;

  /// What a setting nothing declares allows (settings.md §3).
  static const standard = SettingDeclaration({SettingLevel.profile, SettingLevel.device, SettingLevel.account}, SettingLevel.profile);

  static const deviceFirst = SettingDeclaration({SettingLevel.device, SettingLevel.account}, SettingLevel.device);

  static const deviceOnly = SettingDeclaration({SettingLevel.device}, SettingLevel.device);

  static const accountFirst = SettingDeclaration({SettingLevel.account, SettingLevel.device}, SettingLevel.account);

  static const pinnedLocal = SettingDeclaration._local();

  /// [levels] in cascade order.
  List<SettingLevel> get cascade => [
    for (final level in SettingLevel.values)
      if (levels.contains(level)) level,
  ];
}

/// The declaration of the settings-group field [key] of [group]
/// (settings.md §3.1). A field not listed allows profile, device and
/// account, defaulting to profile.
SettingDeclaration declarationFor(String group, String key) => switch ((group, key)) {
  ('general', 'homeNavExpanded') => SettingDeclaration.pinnedLocal,
  ('general', 'fontScale' || 'layoutDensity' || 'keepDeviceAwake' || 'themeMode' || 'colorTheme' || 'locale') => SettingDeclaration.deviceFirst,
  // Audio levels and the CAT server name this device's sound cards and ports.
  ('radio', 'microphone' || 'output' || 'volume' || 'levels' || 'muted' || 'volumeMuted') => SettingDeclaration.deviceOnly,
  ('radio', _) when key.startsWith('catServer') => SettingDeclaration.deviceOnly,
  ('privacy', _) => SettingDeclaration.accountFirst,
  _ => SettingDeclaration.standard,
};

/// Where a read starts: inside a panel's pane it names the panel's
/// placement and its layout; elsewhere (Settings, a service) neither, and
/// the cascade starts at the profile (settings.md §2).
class SettingContext {
  final String? placementId;
  final String? view;
  final String? layoutId;

  const SettingContext({this.placementId, this.view, this.layoutId});

  static const none = SettingContext();

  @override
  bool operator ==(Object other) => other is SettingContext && other.placementId == placementId && other.view == view && other.layoutId == layoutId;

  @override
  int get hashCode => Object.hash(placementId, view, layoutId);
}

/// The scope ids of one device and profile (settings.md §1, §5).
class SettingScopes {
  final String deviceId;
  final String profileId;

  const SettingScopes({required this.deviceId, this.profileId = 'default'});

  /// The scope [level] reads and writes in [context], or null where the
  /// context has none (a panel level with no panel).
  String? scopeFor(SettingLevel level, [SettingContext context = SettingContext.none]) => switch (level) {
    SettingLevel.panel => context.placementId == null ? null : 'panel:$profileId:${context.placementId}',
    SettingLevel.layout => context.layoutId == null || context.view == null ? null : 'layout:$profileId:${context.view}:${context.layoutId}',
    SettingLevel.profile => 'profile:$profileId',
    SettingLevel.device => 'device:$deviceId',
    SettingLevel.account => 'account',
  };
}
