// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The keys out of a layout edit, beside its Discard and Save
// (docs/design/layouts.md § The edit is a draft): Escape and the system back
// discard, ⌘S (Ctrl+S off a Mac) saves. And what every way out does last. A
// part of dock_host.dart, for the host's private state.

part of '../dock_host.dart';

extension _LayoutEditExits<T extends StatefulWidget> on DockHost<T> {
  /// Whether the edit is on the screen the operator sees. The DOCK's ticker,
  /// not the host's: Home's host sits above the layer the other Home
  /// destinations cover, so the host alone reads as in front under Chasing.
  bool get _editOnScreen {
    final dockContext = dockKey.currentContext;
    return mounted && dockContext != null && TickerMode.valuesOf(dockContext).enabled;
  }

  /// Escape discards the edit and ⌘S saves it. A late handler: only what
  /// nothing focused took — Quick Lookup's Escape is its own, and so is an
  /// open menu's. The keyer hears the key before the focus tree does, so an
  /// Escape that stopped a transmission is already marked here, and did
  /// only that (cat.md).
  KeyEventResult _onLayoutEditKey(KeyEvent event) {
    if (event is! KeyDownEvent || !layoutEditing || testerOverlayCovering.value) return KeyEventResult.ignored;
    if (!_editOnScreen || !(ModalRoute.of(context)?.isCurrent ?? false)) return KeyEventResult.ignored;
    final keyboard = HardwareKeyboard.instance;
    if (const SingleActivator(LogicalKeyboardKey.escape).accepts(event, keyboard)) {
      if (!dockServices.cat.escapeStoppedKeying) _discardFromKeys();
      return KeyEventResult.handled;
    }
    final apple = isApplePlatform();
    if (!SingleActivator(LogicalKeyboardKey.keyS, meta: apple, control: !apple).accepts(event, keyboard)) return KeyEventResult.ignored;
    saveLayout();
    return KeyEventResult.handled;
  }

  bool _discardFromKeys() {
    revertLayout();
    return true;
  }

  /// A key reaches the focus tree, and so [_onLayoutEditKey], only with
  /// something focused. Editing takes focus out of the panes, and a view
  /// where nothing held it to begin with has nowhere for it to go.
  void _keysReachTheEdit() {
    if (FocusManager.instance.primaryFocus == null) FocusScope.of(context).requestFocus();
  }

  /// Every way out of edit mode ends here: focus goes back a frame later —
  /// the panes are still excluded from traversal during the build that ends
  /// edit mode, and a request made then is refused.
  void _afterLayoutEdit() {
    final node = _focusBeforeLayoutEditing;
    _focusBeforeLayoutEditing = null;
    if (node == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Gone with a pane the edit removed, or with the view itself. Asked of
      // the ELEMENT: `FocusNode.detach` leaves `context` pointing at the dead
      // one, so a null check here never fires — and `requestFocus` on a
      // detached node silently latches, stealing focus if that pane is ever
      // remounted.
      if (!mounted || node.context?.mounted != true) return;
      // A scope is what an unfocus leaves behind, and focusing one puts the
      // caret nowhere — worse than leaving it where it is, since it also takes
      // focus off whatever did have it.
      if (node is FocusScopeNode) return;
      node.requestFocus();
    });
  }
}

/// ⌘S on an iPad, where UIKit takes the chord before a key event reaches the
/// app and sends it as a key command instead (AppDelegate.swift): saves the
/// edit the key would have.
void saveLayoutEditOnScreen() {
  if (testerOverlayCovering.value) return;
  for (final host in DockHost._mountedHosts.toList()) {
    if (host.layoutEditing && host._editOnScreen && (ModalRoute.of(host.context)?.isCurrent ?? false)) return host.saveLayout();
  }
}
