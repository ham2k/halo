// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An extension panel's pane as a view draws it, in a slot of its dock or in
// the pane `host.showPanel` opens (docs/extensions/host.md § host.showPanel):
// one of an extension's own panels, in a Modal Pane over the view in front,
// drawn and kept live as that view draws its placed panes. A part of
// dock_host.dart for the set of mounted hosts, which is private to that
// library.

part of '../dock_host.dart';

extension ExtensionPanes on DockHost {
  /// An extension [panel]'s pane, as this view draws it: in a slot of the
  /// dock, or in the pane `host.showPanel` opens over the view
  /// ([DockPanelModals]), which [onClose] closes.
  Widget extensionPane(
    PanelDefinition panel, {
    Key? key,
    ValueChanged<String?>? onTitle,
    VoidCallback? onClose,
    GridLocation? operationLocation,
    GridLocation? callLocation,
  }) {
    final radio = dockServices.extensions.radioCalls;
    return ExtensionPanel(
      key: key,
      panel: panel,
      panels: dockServices.panels,
      onTitle: onTitle,
      onClose: onClose,
      renderContext: panelRenderContext,
      markdownImages: extensionImagesFor(dockServices.extensions, panel.hookKey),
      sceneImages: sceneImagesFor(dockServices.extensions, panel.extensionKey),
      spectrum: radio.canRead(panel.hookKey)
          ? CatSpectrumSource(
              dockServices.cat,
              settings: dockServices.settings,
              canCommand: radio.canWrite(panel.hookKey),
              radios: dockServices.panelRadio,
              // Core's API is the app's own (null); a bundle that cannot be looked up keeps
              // the older behaviour, whose clicks are its own to tune by.
              nativeGestures: switch (dockServices.extensions.extensionInfo(panel.hookKey ?? '')) {
                final info? => (info.runtimeApi ?? 17) >= 17,
                null => false,
              },
            )
          : null,
      rotator: radio.canRead(panel.hookKey)
          ? CatRotatorSource(
              dockServices.cat,
              canCommand: radio.canWrite(panel.hookKey),
              viewOnly: dockServices.radio.viewOnly(),
              home: operationLocation,
              call: callLocation,
            )
          : null,
      home: operationLocation,
      miles: dockServices.settings.distanceUnits == DistanceUnits.miles,
      integration: panelIntegrationOf(panel),
    );
  }

  /// The integration [panel] names, when its extension offers one by that
  /// key: not a listener, which is the whole app's rather than an
  /// operation's. Only in a view with an operation, the one view that
  /// listens to the integrations and builds again as they arrive; elsewhere,
  /// Chasing's stand-in among them, there is nothing for it to be on in.
  WatcherDefinition? panelIntegrationOf(PanelDefinition panel) => switch ((panel.integrationId, panelRenderContext.operation)) {
    (final id?, final operation?) when operation.uuid.isNotEmpty =>
      dockServices.integrations.catalog.where((integration) => integration.id == id && !integration.listener).firstOrNull,
    _ => null,
  };
}

class DockPanelModals implements PanelModals {
  DockPanelModals(this.services);

  final HaLoServices services;

  /// The panels open in a modal now, by descriptor id: one at a time each,
  /// since the modal's placement and its config are the panel's one `#modal`.
  final _open = <String>{};

  /// The view in front: of those on screen ([DockHost.inFront]), the one
  /// mounted last, since a view opened over another mounts after it.
  DockHost? get _front => DockHost._mountedHosts.where((host) => host.inFront).lastOrNull;

  PanelDefinition? _panel(String? extensionKey, String key) => extensionKey == null
      ? null
      : services.panels.catalog
            .where((panel) => panel.source == PanelSource.extension && panel.extensionKey == extensionKey && panel.panelKey == key)
            .firstOrNull;

  @override
  String? refusal(String? extensionKey, String key) {
    final panel = _panel(extensionKey, key);
    if (panel == null) return 'invalid';
    if (_open.contains(panel.id)) return 'open';
    if (_front == null) return 'unavailable';
    return null;
  }

  @override
  Future<String?> open(String? extensionKey, String key, {String? title}) async {
    // Asked again: the call may have waited for another extension's dialogs.
    if (refusal(extensionKey, key) case final reason?) return reason;
    final panel = _panel(extensionKey, key)!;
    final host = _front!;
    final modal = services.panels[PanelDefinition.modalIdFor(panel.id)]!;
    // Never disposed: the pane inside may finish a render, and name a title,
    // while the route plays its way out after this call has returned.
    final liveTitle = ValueNotifier<String>(title ?? panel.title);
    _open.add(panel.id);
    // The view wakes the modal's triggers as it does its own panes' (DockHost.panelIds).
    host._rebuild(() => host._modalPanelIds.add(modal.id));
    try {
      await showModalPane<void>(
        host.context,
        liveTitle: liveTitle,
        scrollable: false,
        fillHeight: true,
        closeLabel: t.common.close,
        builder: (context) => _ModalExtensionPane(
          host: host,
          panel: modal,
          // The render's own title, as a placed pane's tab takes it; the caller's stands until one comes.
          onTitle: (rendered) => liveTitle.value = rendered ?? title ?? panel.title,
          onClose: () => _close(context),
        ),
      );
    } finally {
      _open.remove(panel.id);
      if (host.mounted) {
        host._rebuild(() => host._modalPanelIds.remove(modal.id));
      } else {
        host._modalPanelIds.remove(modal.id);
      }
    }
    return null;
  }
}

/// Closes the modal [context] is in, and only it: a pane opened over it, a
/// form, or the view itself must not be what an event answer's `close`
/// takes away. One already on its way out (the operator's Escape, as the
/// answer was coming) is left to go.
void _close(BuildContext context) {
  final route = ModalRoute.of(context);
  if (route == null || !route.isActive) return;
  if (route.isCurrent) {
    Navigator.of(context).pop();
  } else {
    Navigator.of(context).removeRoute(route);
  }
}

/// The modal's pane, built again as its view is: the render context it hands
/// the panel is the view's, so the panel's triggers fire in the modal as they
/// do in the view's own panes.
class _ModalExtensionPane extends StatefulWidget {
  const _ModalExtensionPane({required this.host, required this.panel, required this.onTitle, required this.onClose});

  final DockHost host;
  final PanelDefinition panel;
  final ValueChanged<String?> onTitle;
  final VoidCallback onClose;

  @override
  State<_ModalExtensionPane> createState() => _ModalExtensionPaneState();
}

class _ModalExtensionPaneState extends State<_ModalExtensionPane> {
  @override
  void initState() {
    super.initState();
    widget.host._viewBuilt.addListener(_rebuild);
  }

  @override
  void dispose() {
    widget.host._viewBuilt.removeListener(_rebuild);
    super.dispose();
  }

  void _rebuild() => setState(() {});

  bool _closing = false;

  @override
  Widget build(BuildContext context) {
    final host = widget.host;
    // The view went from under the modal, and with it the render context its
    // panel was drawn in.
    if (!host.mounted) {
      if (!_closing) {
        _closing = true;
        WidgetsBinding.instance.addPostFrameCallback((_) => widget.onClose());
      }
      return const SizedBox.shrink();
    }
    return host.extensionPane(
      widget.panel,
      onTitle: widget.onTitle,
      onClose: widget.onClose,
      operationLocation: host._paneLocations.operation,
      callLocation: host._paneLocations.call,
    );
  }
}
