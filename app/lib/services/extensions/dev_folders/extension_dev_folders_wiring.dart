// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The extension folders' place among the app's services
// (docs/extensions/plain-scripts.md): built at boot in a desktop build,
// and let go at exit.

import 'dart:io';

import 'package:flutter/foundation.dart';

import '../../halo_services.dart';
import 'extension_dev_folders.dart';

final _folders = Expando<ExtensionDevFolders>('extensionDevFolders');

extension ExtensionDevFoldersServices on HaLoServices {
  /// The linked folders, or null where there is no folder to link: in a
  /// browser, and on a phone, where nobody writes an extension.
  ExtensionDevFolders? get extensionDevFolders => _folders[this];
}

/// Puts [folders] where Developer settings looks for them, as a desktop boot
/// does.
@visibleForTesting
void debugSetExtensionDevFolders(HaLoServices services, ExtensionDevFolders? folders) => _folders[services] = folders;

/// At boot: builds the service in a desktop build. The boot loads what is
/// linked once the extension runtime is up ([ExtensionDevFolders.start]).
void startExtensionDevFolders(HaLoServices services) {
  if (kIsWeb || !(Platform.isMacOS || Platform.isWindows || Platform.isLinux)) return;
  _folders[services] = services.closedOnExit<ExtensionDevFolders>(
    'extension-dev-folders',
    ExtensionDevFolders(extensions: services.extensions, settings: services.settings),
    (folders) => folders.closeForExit(),
  );
}
