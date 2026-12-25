// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The header's layout controls and the options buttons on panes and views,
// as the dock host draws them (docs/design/layouts.md). A part of
// dock_host.dart, like named_layouts.dart, for the host's private state.
//
// These are extension members, so a view cannot override them: one it
// declares under the same name shadows it only for the view's own calls,
// while every call from the host still reaches the one here.

part of '../dock_host.dart';

extension LayoutControls<T extends StatefulWidget> on DockHost<T> {
  /// Whether any extension the operator could enable contributes a panel. The
  /// Extensions list this opens is filtered to the `panel` hook, and a gated
  /// extension is not in it either.
  bool get _hasPanelExtensions {
    final extensions = dockServices.extensions;
    return extensions.availableExtensions.any((info) => !info.core && info.hooks.contains(HookCategories.panel) && extensions.isExtensionAvailable(info));
  }

  double? get _addPanelButtonRightInset {
    final box = _addPanelButtonKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.attached) return null;
    final rightEdge = box.localToGlobal(Offset(box.size.width, 0)).dx;
    return math.max(0.0, MediaQuery.sizeOf(context).width - rightEdge);
  }

  /// The one control a pane carries while the layout is being edited, at the
  /// trailing end of its own header: its LAYOUT options.
  ///
  /// Deliberately not the panel's own settings, which are a different kind of
  /// thing and reachable from the panel while it is being used. These are the
  /// dock's business — what the pane is called here, whether it shows a
  /// header, how big it draws — and every pane has them whichever panel is in
  /// it (see [PaneLayoutOptions]).
  ///
  /// Removing a pane is NOT here: it is the drag target at the top of the
  /// dock. A delete button on every pane is one an operator can hit while
  /// doing something else, and what it destroys is a pane they arranged and
  /// configured.
  Widget paneEditControls(BuildContext context, String id) {
    final theme = Theme.of(context);
    final panel = dockServices.panels[id];
    final options = paneOptions[id] ?? PaneLayoutOptions.none;
    // What the pane would be called with no override — the placeholder the
    // dialog shows, so the operator can see what they are replacing.
    final defaultTitle = defaultTitleFor(id);
    // A plain-form extension panel's settings embed as an
    // [EmbeddedPanelSettingsForm]; a pane the VIEW answers for natively is
    // reached through a target instead and builds its own form above.
    final integration = panel == null ? null : paneIntegrationOf(panel);
    final embeddablePanel = _panelSettingsOverride(context, id) == null && panel != null && (shownFormFields(panel).isNotEmpty || integration != null)
        ? panel
        : null;
    return IconButton(
      icon: Icon(
        MdiIcons.viewDashboardEdit,
        color: HaloTokens.fromTheme(theme)['header.text'],
        semanticLabel: _t.paneOptionsTitle(panel: options.title ?? defaultTitle),
      ),
      onPressed: () async {
        // A mutable copy, not the host's own map — kept current below as each
        // field commits, so a later edit's no-op check compares against what
        // was actually last WRITTEN, not this snapshot from when the dialog
        // opened. Against a snapshot that never moves, an edit landing back on
        // the value the dialog opened with reads as "already this" and is
        // dropped, even after a real commit moved it away and back.
        final panelConfig = embeddablePanel != null ? Map<String, dynamic>.of(await dockServices.panels.configFor(embeddablePanel)) : null;
        final (section, sectionValues) = embeddablePanel == null || integration == null
            ? (const <Map<String, dynamic>>[], const <String, dynamic>{})
            : await integration.load(dockServices);
        panelConfig?.addAll(sectionValues);
        final panelFields = embeddablePanel == null
            ? null
            : [...await panelFormElements(dockServices.systemLists, embeddablePanel, embedded: true), ...section];
        if (!context.mounted) return;
        unawaited(
          showPaneLayoutOptions(
            context,
            paneTitle: options.title ?? defaultTitle,
            defaultTitle: defaultTitle,
            // The header is the tab strip once a pane shares a group, so hiding it
            // is not on offer there — nor for a CONTAINER at all, whose tab is the
            // only thing naming it and the only handle for moving or removing it.
            // A toggle that wrote a setting nothing reads would be worse than none.
            inTabset: groupSizeOf(id) > 1 || isDockContainerId(id),
            // A container's subtree is rendered by the DOCK, not through this
            // view's per-pane wrapper, so these three would be stored and never
            // read. Its title still is — that comes from `dockTitles`.
            showSizeFields: !isDockContainerId(id),
            headerByDefault: !defaultHeaderlessModules.contains(id),
            developerMode: dockServices.settings.developerMode,
            themes: dockServices.themes,
            current: options,
            resetTitle: _t.resetPaneConfirm(panel: options.title ?? defaultTitle),
            resetBody: _t.resetPaneConfirmBody,
            onReset: () => _rebuild(() => paneOptions.remove(id)),
            // The keyboard/screen-reader route to what the delete target does: a
            // drag cannot be made without a pointer, and Restore Defaults is the
            // whole arrangement. Absent for the last pane, which the dock refuses
            // to remove — an empty dock has no tab left to drag anything back
            // with — and for a pinned one, which it refuses for its own reasons
            // (see [pinnedModuleIds]); an offered Remove that silently did nothing
            // would be worse than none.
            onDelete: _canRemove(id)
                ? () {
                    final dock = dockKey.currentState;
                    // NOT asserted-impossible: the dialog this button lives in is
                    // a route, which outlives the dock across a breakpoint that
                    // crosses the two-pane threshold and unmounts it — same
                    // condition [AddPanelSheet.openAddPanelSheet] and `onAdd` guard against.
                    if (dock == null) return;
                    // No forget here: the dock reports every module it actually
                    // dropped through `onModuleDeleted`, which is one id for a
                    // pane and several for a container.
                    dock.removeModule(id);
                  }
                : null,
            // Hiding a pane's header takes the tab action with it, and that is the
            // only other way to a panel's own settings.
            //
            // No `actions` / no `type: 'action'` elements in any of these: an
            // action here would need a route of its own to signal "done" by
            // closing, and this embed has none — it lives inside the pane layout
            // options dialog, not behind a route it owns.
            panelSettingsBuilder:
                _panelSettingsOverride(context, id) ??
                (embeddablePanel != null && panelConfig != null && panelFields != null
                    ? (builderContext) => ExtensionMarkdownImages.owning(
                        dockServices.extensions,
                        embeddablePanel.hookKey,
                        child: EmbeddedPanelSettingsForm(
                          fields: panelFields,
                          initial: panelConfig,
                          developerMode: dockServices.settings.developerMode,
                          onFieldChange: (key, value, state) async {
                            if (integration != null && integration.owns(key)) {
                              if (await integration.commitEdit(dockServices, key, value, previous: panelConfig[key])) panelConfig[key] = value;
                              return;
                            }
                            final field = embeddablePanel.configFields.firstWhere((f) => f['key'] == key, orElse: () => const {});
                            if (sameConfigValue(value, panelConfig[key], field['value'])) return;
                            await dockServices.extensions.commitSettingsFieldValue(
                              kind: 'simple',
                              hookKey: embeddablePanel.hookKey ?? embeddablePanel.id,
                              panelKey: embeddablePanel.id,
                              fieldKey: key,
                              value: value,
                              state: state,
                              isSecret: field['fieldType'] == 'secret',
                            );
                            // Keeps the no-op check above comparing against what
                            // was actually last committed.
                            panelConfig[key] = value;
                            dockServices.panels.markConfigChanged(embeddablePanel.id);
                          },
                          // Native panels only, as in showPanelSettings: an extension's action
                          // would have to reach a hook, which nothing here routes.
                          onAction: embeddablePanel.source != PanelSource.native
                              ? null
                              : (actionKey, method, state) async => builderContext.mounted
                                    ? runNativePanelAction(builderContext, dockServices, embeddablePanel, actionKey, method, embedded: true)
                                    : null,
                        ),
                      )
                    : null),
            onChanged: (next) => _rebuild(() {
              // Dropped rather than stored empty, so a layout carries options only
              // for the panes that actually have any.
              if (next.isEmpty) {
                paneOptions.remove(id);
              } else {
                paneOptions[id] = next;
              }
            }),
          ),
        );
      },
    );
  }

  /// The integration [panel] names, as its pane's settings show it: in an
  /// operation's view only, the one it is switched on in, and not in kiosk
  /// mode, where which integrations are on is the owner's.
  PanelIntegrationSettings? paneIntegrationOf(PanelDefinition panel) => switch ((panelIntegrationOf(panel), panelRenderContext.operation)) {
    _ when dockServices.kiosk.active => null,
    (final integration?, final operation?) when operation.uuid.isNotEmpty => PanelIntegrationSettings(integration, operation),
    _ => null,
  };

  /// Whether [panel]'s settings button ([buildPanelSettingsButton]) has
  /// anything to open. In kiosk mode a file is the owner's to import and
  /// export, and so are some fields, and a panel may offer nothing else.
  bool paneHasSettings(PanelDefinition panel) =>
      shownFormFields(panel).isNotEmpty ||
      (panel.file != null && !dockServices.kiosk.active) ||
      dockServices.panels.menuOf(panel.id) != null ||
      paneIntegrationOf(panel) != null;

  /// An extension panel's own configuration, on its tab — the counterpart of
  /// the logging pane's tune button, and the only route to a form whose fields
  /// configure that pane and nothing else.
  Widget buildPanelSettingsButton(PanelDefinition panel, {required BuildContext context}) {
    return Builder(
      builder: (buttonContext) => buildTuneButton(
        context,
        label: _t.panelSettings(panel: panel.title),
        onPressed: () => unawaited(
          // A placement that rendered a form or menu entries, or a panel with a file, offers a
          // menu: its own settings, its entries, then the file.
          dockServices.panels.menuOf(panel.id) != null || panel.file != null
              ? _openPanelMenu(buttonContext, panel)
              :
                // The panels that answer for their own settings do so from BOTH
                // routes — this button and the pane layout options' embed — or the
                // same panel would offer two different settings surfaces depending
                // on which way in the operator took.
                switch (_panelSettingsOverride(buttonContext, panel.id)) {
                  final override? => showHaloDialog<void>(
                    context: buttonContext,
                    builder: (dialogContext) => HaloDialog(
                      title: Text(panel.title),
                      // An override scrolls itself, as the pane layout options'
                      // embed already requires of it; a second scroll view around a
                      // reorderable list would leave a drag nothing to auto-scroll.
                      scrollable: false,
                      content: Builder(builder: override),
                      cancel: TextButton(onPressed: () => Navigator.of(dialogContext).pop(), child: Text(dialogContext.t.common.done)),
                    ),
                  ),
                  null => showPanelSettings(buttonContext, services: dockServices, panel: panel, integration: paneIntegrationOf(panel)),
                },
        ),
      ),
    );
  }

  /// The pane's menu, under its settings button: the placement's own form, its render's menu
  /// entries, and Import and Export when the panel declares a file (`PanelContent.menu`).
  Future<void> _openPanelMenu(BuildContext buttonContext, PanelDefinition panel) async {
    final menu = dockServices.panels.menuOf(panel.id);
    final box = buttonContext.findRenderObject() as RenderBox?;
    if (box == null || !box.attached) return;
    // In the overlay's own coordinates, which a Font Scale other than 100% sets apart from the window's.
    final overlay = Overlay.of(buttonContext).context.findRenderObject()! as RenderBox;
    final under = Rect.fromPoints(
      box.localToGlobal(box.size.bottomLeft(Offset.zero), ancestor: overlay),
      box.localToGlobal(box.size.bottomRight(Offset.zero), ancestor: overlay),
    );
    final actions = <(String, Future<void> Function())>[
      // Before its first render has said what it offers, the panel's own form is the way in.
      if (menu == null && (shownFormFields(panel).isNotEmpty || paneIntegrationOf(panel) != null))
        (_t.panelSettingsAction, () => showPanelSettings(buttonContext, services: dockServices, panel: panel, integration: paneIntegrationOf(panel))),
      if (menu?.form case final form?) (form.title, () => showPlacementSettings(buttonContext, services: dockServices, panel: panel, form: form)),
      for (final entry in menu?.entries ?? const <PanelMenuEntry>[])
        (
          entry.label,
          () async => entry.settings
              ? showPanelSettings(buttonContext, services: dockServices, panel: panel, integration: paneIntegrationOf(panel))
              : sendPanelMenuEvent(dockServices, panel, {
                  'controlId': 'menu',
                  'action': entry.event,
                  'phase': 'activate',
                  'sequence': 0,
                }, failed: _t.panelMenuFailed(panel: panel.title, entry: entry.label)),
        ),
      if (panel.file != null && !dockServices.kiosk.active) ...[
        (_t.panelImportFile, () => importPanelFile(buttonContext, services: dockServices, panel: panel)),
        (_t.panelExportFile, () => exportPanelFile(buttonContext, services: dockServices, panel: panel, title: dockTitles()[panel.id] ?? panel.title)),
      ],
    ];
    final picked = await showMenu<int>(
      context: buttonContext,
      position: RelativeRect.fromRect(under, Offset.zero & overlay.size),
      items: [for (final (i, (label, _)) in actions.indexed) PopupMenuItem(value: i, child: Text(label))],
    );
    if (picked == null || !buttonContext.mounted) return;
    await actions[picked].$2();
  }

  /// A pane's settings button for a panel that answers it with a dialog of
  /// its own — the Spots panel's filters — in the same tune glyph as
  /// [buildTargetSettingsButton] and [buildPanelSettingsButton].
  Widget buildTuneButton(BuildContext context, {required String label, required VoidCallback onPressed}) {
    final theme = Theme.of(context);
    return IconButton(
      icon: Icon(MdiIcons.tune, color: HaloTokens.fromTheme(theme)['header.text'], semanticLabel: label),
      onPressed: onPressed,
    );
  }

  /// A tune-icon button that opens a target-scoped settings dialog — the
  /// counterpart of [buildPanelSettingsButton] for a pane the VIEW answers
  /// for natively (through its own [nativePanelSettingsForm] override)
  /// rather than through `formFields`.
  Widget buildTargetSettingsButton(
    BuildContext context, {
    required String target,
    required String title,
    List<TargetDialogAction> actions = const [],
    Map<String, SettingsGroup>? groupOverrides,
  }) {
    return Builder(
      builder: (buttonContext) => buildTuneButton(
        context,
        label: MaterialLocalizations.of(context).showMenuTooltip,
        onPressed: () =>
            showSettingsForTarget(buttonContext, services: dockServices, target: target, title: title, actions: actions, groupOverrides: groupOverrides),
      ),
    );
  }

  /// The VIEW's own layout options, leading the header's trailing controls
  /// while editing. Hidden while the Add a Panel sheet is up, like every other
  /// control down there, since the view's header takes no taps under a modal
  /// route.
  Widget? viewOptionsButton(BuildContext context, {required bool editing}) {
    if (!editing || layoutSheetOpen) return null;
    final theme = Theme.of(context);
    return IconButton(
      // The same glyph a pane's options carry, because it is the same kind of
      // thing one level up. What tells them apart is where they are.
      icon: Icon(MdiIcons.viewDashboardEdit, color: HaloTokens.fromTheme(theme)['header.text'], semanticLabel: _t.viewOptions),
      onPressed: () => unawaited(
        showPaneLayoutOptions(
          context,
          paneTitle: viewOptions.title ?? _t.viewName,
          defaultTitle: _t.viewName,
          inTabset: false,
          // A view has no header of its own to hide, and this one is the app's,
          // so its name is not the operator's to change.
          showHeaderField: false,
          titleEnabled: false,
          developerMode: dockServices.settings.developerMode,
          themes: dockServices.themes,
          viewTheme: (mode: viewTheme.themeBrightness?.name, override: viewTheme.themeOverride),
          // With one layout there is no telling every layout from this one:
          // but a theme the view already has needs somewhere to be taken off.
          onViewThemeChanged: namedLayoutsOffered || !viewTheme.isEmpty
              ? (choice) => _rebuild(() => viewTheme = PaneLayoutOptions(themeMode: choice.mode, themeOverride: choice.override))
              : null,
          current: viewOptions,
          onChanged: (next) => _rebuild(() => viewOptions = next),
          resetTitle: _t.resetViewConfirm,
          resetBody: _t.resetViewConfirmBody,
          onReset: restoreLayoutDefaults,
        ),
      ),
    );
  }

  /// The header's layout controls.
  ///
  /// Out of edit mode this is one always-visible button, and pressing it goes
  /// straight into editing: there is no sheet in the way, because what an
  /// operator wants when they reach for this is to move a pane.
  ///
  /// Built HERE but rendered in two places, never both at once: the view's own
  /// header while no sheet is up, and the Add a Panel sheet's `headerTrailing`
  /// while one is — the view's header takes no taps under a modal route, so a
  /// button left there would be visible and dead. [inSheet] for the sheet's own
  /// copy. Only the VIEW's copy carries [_addPanelButtonKey]: popping the sheet
  /// completes its route future — and so un-suppresses the view's copy — while
  /// the route is still animating out, so for those few frames both copies are
  /// mounted, and one GlobalKey across two of them throws.
  List<Widget> layoutHeaderControls(BuildContext context, {bool inSheet = false}) {
    // The VIEW's copy is suppressed while the sheet is up — the route draws
    // its own into the strip of header it leaves uncovered, and a copy left
    // here would be a second switcher, visible and dead under a modal route.
    // Enforced HERE rather than at each call site: this method's contract is
    // "rendered in two places, never both at once", and a host that has to
    // remember a guard is a host that will forget it.
    if (!inSheet && layoutSheetOpen) return const [];
    final theme = Theme.of(context);
    // The app shows no hover tooltips (docs/design/user-interface.md), so an
    // icon button's accessible name is the only place it is named.
    final onHeader = HaloTokens.fromTheme(theme)['header.text'];
    if (!layoutEditing) {
      return [
        // With one layout there is nothing to switch to, and the editor is
        // where a second one is made.
        if (namedLayoutsOffered && viewLayouts.layouts.length > 1) _layoutSwitcher(context, onHeader, inSheet: inSheet),
        Listener(
          // Pointer-down, not `onPressed`. A click anywhere outside a text
          // field unfocuses it first — TextField's own tap-outside — and that
          // unfocus clears the scope's memory of WHICH child had it. By the
          // time the callback runs, `primaryFocus` is the scope, and handing
          // that back at the end of the edit focuses nothing.
          onPointerDown: (_) => _focusAtPress = FocusManager.instance.primaryFocus,
          // Dropped again once the press is over. A press dragged off the
          // button never becomes a tap, and a capture left behind is one a
          // LATER keyboard-activated entry would restore instead of what was
          // actually focused then — putting the operator's next keystrokes in
          // a field they left minutes ago. The post-frame is what lets
          // [startLayoutEditing] claim it first on a real tap.
          onPointerUp: (_) => _dropPressFocusCapture(),
          onPointerCancel: (_) => _dropPressFocusCapture(),
          child: IconButton(
            icon: Icon(MdiIcons.viewDashboard, color: onHeader, semanticLabel: _t.editLayout),
            onPressed: startLayoutEditing,
          ),
        ),
      ];
    }
    // Disabled rather than removed in the sheet's copy: the edit does not end
    // under the sheet, and removing them would shift the row each time the
    // sheet opens and closes. Disabled AND pointer-transparent: the sheet's
    // copy sits above the route's header-strip dismiss layer, and a disabled
    // button still takes the hit, so a press on Save there would do nothing
    // at all instead of closing the sheet and leaving Save live.
    final canEnd = !inSheet;
    final dimmed = onHeader.withValues(alpha: 0.38);
    return [
      // With named layouts, the edit says WHICH layout it is saving into: the
      // same switcher as outside the edit.
      if (namedLayoutsOffered) _layoutSwitcher(context, onHeader, inSheet: inSheet),
      // Not in the sheet's own copy: this is the button that OPENED it, and
      // pressing it again is refused (see [AddPanelSheet.openAddPanelSheet]). An enabled,
      // focusable, screen-reader-announced control that does nothing is worse
      // than one that is not there — the sheet in front of the operator is
      // already the answer.
      if (!inSheet)
        IconButton(
          key: _addPanelButtonKey,
          icon: Icon(MdiIcons.plus, color: onHeader, semanticLabel: _t.title),
          onPressed: () => unawaited(openAddPanelSheet()),
        ),
      IgnorePointer(
        ignoring: !canEnd,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              // An icon, not a second labelled button: saving is what the
              // operator came here to do, and discarding is the way back out
              // from a rearrangement they thought better of.
              icon: Icon(MdiIcons.undoVariant, semanticLabel: _t.revertLayout),
              color: onHeader,
              disabledColor: dimmed,
              onPressed: canEnd ? revertLayout : null,
            ),
            // Filled in the accent, as the operation setup sheet's OK is: the
            // one control in the header that ends the mode by keeping what
            // was done.
            FilledButton.icon(
              onPressed: canEnd ? saveLayout : null,
              icon: const Icon(MdiIcons.contentSave, size: 18),
              label: Text(context.t.common.save),
              style: FilledButton.styleFrom(
                backgroundColor: HaloTokens.fromTheme(theme)['button.action'],
                foregroundColor: theme.colorScheme.onPrimary,
                disabledBackgroundColor: HaloTokens.fromTheme(theme)['button.action'].withValues(alpha: 0.38),
                disabledForegroundColor: dimmed,
              ),
            ),
          ],
        ),
      ),
      const SizedBox(width: Space.sm),
    ];
  }

  /// The view's header title while its layout is being edited: the mode, by
  /// name.
  ///
  /// Edit mode makes every pane ignore taps and keys, so a view in it looks
  /// like a logger that has stopped answering. Naming the mode where the
  /// view's own name was is what tells the operator why; the filled Save at
  /// the right is what tells them how to get back.
  ///
  /// Before it squeezes, it drops to "Editing" — the word that says why the
  /// panes stopped answering — rather than cut "Editing Layout" mid-word.
  Widget editingLayoutTitle(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final full = _t.editingLayout;
      final fits = textWidth(context, full, DefaultTextStyle.of(context).style) <= constraints.maxWidth;
      return shrinkToFitText(Text(fits ? full : _t.editingLayoutShort));
    },
  );
}
