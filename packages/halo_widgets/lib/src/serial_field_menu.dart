// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The serial field's menu, where a position comes off a number series it was
// put on by mistake (docs/design/contests.md §5.8.1).

import 'package:halo_i18n/halo_i18n.dart';
import 'package:material_ui/material_ui.dart';

import 'logging_controls_exchange.dart' show ExchangeFieldsConfig;

/// What [TextField] shows when given no menu of its own, which it does not
/// expose.
Widget plainFieldMenu(BuildContext context, EditableTextState state) => SystemContextMenu.isSupportedByField(state)
    ? SystemContextMenu.editableText(editableTextState: state)
    : AdaptiveTextSelectionToolbar.editableText(editableTextState: state);

/// [plainFieldMenu] with, after its own items, one for each series this
/// position competes on and holds no number of.
Widget serialFieldMenu(BuildContext context, EditableTextState state, ExchangeFieldsConfig config) {
  final source = config.serialNumbers;
  final labels = source?.idleLabels(config.operationUuid) ?? const [];
  if (source == null || labels.isEmpty) return plainFieldMenu(context, state);
  return AdaptiveTextSelectionToolbar.buttonItems(
    anchors: state.contextMenuAnchors,
    buttonItems: [
      ...state.contextMenuButtonItems,
      for (final label in labels)
        ContextMenuButtonItem(
          label: context.t.loggingControls.leaveSerials(series: serialSeriesName(label)),
          onPressed: () {
            state.hideToolbar();
            source.leaveLabel(config.operationUuid, label);
          },
        ),
    ],
  );
}

/// How the operator is told of the series [label] names: by what sets it
/// apart, "2m" or "20m CW", or for a contest's only one by the contest's key.
String serialSeriesName(String label) {
  final parts = label.split('|');
  return parts.length > 1 ? parts.skip(1).join(' ') : label.split('/').first.toUpperCase();
}
