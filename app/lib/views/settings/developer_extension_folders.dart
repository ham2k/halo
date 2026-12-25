// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

part of 'developer_panel.dart';

/// Settings → Developer → Extension Folders
/// (docs/extensions/plain-scripts.md): a row per folder the operator linked,
/// saying how its extension is doing, and the row that links another. A tap
/// on a folder opens [_ExtensionDevFolderDialog].
class _ExtensionDevFolderRows extends StatelessWidget {
  final HaLoServices services;
  final ExtensionDevFolders folders;

  const _ExtensionDevFolderRows({required this.services, required this.folders});

  Future<void> _link(BuildContext context) async {
    final messenger = ScaffoldMessenger.maybeOf(context);
    final t = context.t.settings.developer;
    final path = await getDirectoryPath(confirmButtonText: t.extDevFolderLinkConfirm);
    if (path == null || !context.mounted) return;
    final agreed = await showHaloDialog<bool>(
      context: context,
      builder: (dialogContext) => HaloDialog(
        title: Text(t.extDevFolderLinkTitle),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(t.extDevFolderLinkBody(path: path)),
            const SizedBox(height: Space.md),
            Text(t.extDevFolderLinkWarning),
          ],
        ),
        actions: [FilledButton(onPressed: () => Navigator.of(dialogContext).pop(true), child: Text(t.extDevFolderLinkConfirm))],
        cancel: TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(dialogContext.t.common.cancel)),
      ),
    );
    if (agreed != true) return;
    try {
      await folders.link(path);
    } on ExtensionFolderException catch (e) {
      messenger?.showSnackBar(haloSnackBar(e.message));
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: folders,
      builder: (context, _) {
        final t = context.t.settings.developer;
        final linked = folders.folders;
        return _settingsRows(
          [
            for (final (index, folder) in linked.indexed)
              {
                'type': 'action',
                'style': 'row',
                'key': 'extensionDevFolder:$index',
                'label': folder.loaded?.name ?? p.basename(folder.path),
                'description': [folder.path, _folderStatusLine(context, folder)].join('\n'),
                'icon': 'folder-outline',
              },
            {
              'type': 'action',
              'style': 'row',
              'key': 'extensionDevFolderLink',
              'label': t.extDevFolderLink,
              'description': t.extDevFolderLinkDescription,
              'icon': 'folder-plus-outline',
            },
          ],
          onAction: (key) async {
            if (key == 'extensionDevFolderLink') return _link(context);
            final index = int.tryParse(key.split(':').last);
            if (index == null || index >= linked.length) return;
            await showHaloDialog<void>(
              context: context,
              builder: (_) => _ExtensionDevFolderDialog(services: services, folders: folders, folder: linked[index]),
            );
          },
        );
      },
    );
  }
}

/// What is running from [folder], or why what is there now is not.
String _folderStatusLine(BuildContext context, LinkedExtensionFolder folder) {
  final t = context.t.settings.developer;
  if (folder.error case final error?) return error;
  final loaded = folder.loaded;
  if (loaded == null) return t.extDevFolderNotLoaded;
  return t.extDevFolderLoaded(name: loaded.name, version: loaded.version, time: TimeOfDay.fromDateTime(loaded.at).format(context));
}

/// One linked folder: where it is, how its extension is doing as that
/// changes, and what to do with it — read it again, export the `.h2kext`
/// another device installs, or unlink it.
class _ExtensionDevFolderDialog extends StatelessWidget {
  final HaLoServices services;
  final ExtensionDevFolders folders;
  final LinkedExtensionFolder folder;

  const _ExtensionDevFolderDialog({required this.services, required this.folders, required this.folder});

  Future<void> _export(BuildContext context) async {
    final messenger = ScaffoldMessenger.maybeOf(context);
    final t = context.t.settings.developer;
    final exportFailed = context.t.operation.export.exportFailed;
    try {
      final built = await folders.export(folder);
      final saved = await services.exports.saveToDisk([
        {'filename': built.filename, 'content': built.bytes},
      ]);
      if (saved != null) messenger?.showSnackBar(haloSnackBar(t.extDevFolderExported(location: saved.location)));
    } on ExtensionFolderException catch (e) {
      messenger?.showSnackBar(haloSnackBar(e.message));
    } on ExportException catch (e) {
      messenger?.showSnackBar(haloSnackBar(exportFailed(error: e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = context.t.settings.developer;
    return ListenableBuilder(
      listenable: folders,
      builder: (context, _) => HaloDialog(
        title: Text(folder.loaded?.name ?? p.basename(folder.path)),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(folder.path),
            const SizedBox(height: Space.md),
            Text(
              _folderStatusLine(context, folder),
              style: theme.textTheme.bodySmall?.copyWith(color: folder.error != null ? theme.colorScheme.error : theme.colorScheme.onSurfaceVariant),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              unawaited(folders.unlink(folder));
            },
            child: Text(t.extDevFolderUnlink),
          ),
          TextButton(onPressed: () => unawaited(folders.reload(folder)), child: Text(t.extDevFolderReload)),
          FilledButton(onPressed: () => _export(context), child: Text(t.extDevFolderExport)),
        ],
        cancel: TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.t.common.done)),
      ),
    );
  }
}
