// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The row Manage Extensions shows for an installed extension the app refuses
// to load (extensions_panel.dart). A part of extensions_panel.dart, sharing
// its rows' trailing geometry.

part of 'extensions_panel.dart';

/// An installed extension the app refuses to load ([RefusedInstall]), under
/// its category. No switch, as for a revoked release: one that could not
/// turn it on would only say the panel is broken. What is left is why, and
/// the way out; a release that lifts the refusal is the catalog's offer
/// under the same heading.
class _RefusedInstallRow extends StatelessWidget {
  final RefusedInstall refused;
  final String locale;
  final VoidCallback onUninstall;

  const _RefusedInstallRow({required this.refused, required this.locale, required this.onUninstall});

  @override
  Widget build(BuildContext context) {
    final info = refused.info;
    return ListTile(
      key: ValueKey('refused-${info.key}'),
      leading: ExtensionIconTile(icon: info.icon, accentColor: info.accentColor, fallbackIcon: extensionCategoryIcon(info.category)),
      title: Text(info.nameFor(locale)),
      subtitle: Text('${t.extensionsPanel.refusedBadge} · ${refused.why}'),
      trailing: _TrailingWithCaption(
        caption: info.version,
        control: SizedBox(
          height: _trailingControlHeight,
          child: OutlinedButton(onPressed: onUninstall, child: Text(t.extensionsPanel.uninstallAction)),
        ),
      ),
    );
  }
}
