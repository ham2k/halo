// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:halo_extension_host/halo_extension_host.dart' show ExtensionHostException;
import 'package:halo_i18n/halo_i18n.dart';

import '../error_reporting_service.dart';
import '../halo_services.dart';

/// An extension command's `showPanel` and `showFullSize` actions, for
/// [HaLoServices.handleCommandAction]: the command's own extension, as the
/// gate stamped it, and only its own panels (docs/extensions/commands.md).
CommandActionOutcome? panelCommandAction(HaLoServices services, String action, Map<String, dynamic>? params) {
  final extensionKey = params?['extensionKey'], key = params?['panel'], title = params?['title'];
  if (extensionKey is! String || key is! String || (title != null && title is! String)) return (text: t.commands.panelNotShown, failed: true);
  try {
    final reason = action == 'showPanel'
        ? services.extensions.showPanel(extensionKey, key, title: title as String?)
        : services.panels.showPanelFullSize(extensionKey, key);
    return reason == null ? null : (text: t.commands.panelNotShown, failed: true);
  } on ExtensionHostException catch (e, stack) {
    // Past the dialog budget: the command bar says so, and nothing opens.
    ErrorReportingService.report(e, stack, context: 'command:$action', told: true);
    return (text: t.commands.panelNotShown, failed: true);
  }
}
