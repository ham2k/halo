// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:convert';

import 'package:flutter/foundation.dart';

/// Where an extension's theme layer sits (docs/design/themes.md §10): a
/// view, one layout of it, or the pane that holds one panel of it.
typedef ThemeLayerScope = ({String view, String? layout, String? panel});

/// An override an extension laid over the operator's at [scope]
/// (`host.themes.override`): [patch] is an override document, as a layout's
/// `themeOverride` is.
final class ExtensionThemeLayer {
  ExtensionThemeLayer(this.extensionKey, this.scope, this.patch);

  /// The key the kernel stamped the call with: a sub-extension's own.
  final String extensionKey;
  final ThemeLayerScope scope;
  final Map<String, dynamic> patch;

  late final String _said = jsonEncode([scope.view, scope.layout, scope.panel, patch]);
}

/// The theme layers extensions hold. Never stored: an extension states its
/// layers again when its runtime starts, so one that is gone leaves none.
class ExtensionThemeLayers extends ChangeNotifier {
  /// Most layers one extension holds at once, and the largest patch, as
  /// JSON: every layer is resolved again for each scope it draws in.
  static const maxLayersPerExtension = 16, maxPatchLength = 16 * 1024;

  /// By extension and the layer's own key, in the order first stated, which
  /// is the order layers at one scope are laid in.
  final _layers = <(String, String), ExtensionThemeLayer>{};

  /// The layers held from before a restart, not yet stated again: drawn
  /// until the new runtime has activated, so the colors do not blink off and
  /// back, and dropped then by [dropStale].
  final _stale = <(String, String)>{};

  /// Lays [layer] under [key], in place of what [key] held. Whether the
  /// operator should hear of it: false when it says what [key] already held,
  /// which is what a layer stated again after a restart does.
  bool put(String key, ExtensionThemeLayer layer) {
    final id = (layer.extensionKey, key);
    _stale.remove(id);
    final current = _layers[id];
    if (current != null && current._said == layer._said) return false;
    _layers[id] = layer;
    notifyListeners();
    return true;
  }

  /// Whether [extensionKey] may lay another layer under [key]: it holds
  /// fewer than [maxLayersPerExtension], or already one under [key].
  bool hasRoom(String extensionKey, String key) =>
      _layers.containsKey((extensionKey, key)) || _layers.keys.where((id) => id.$1 == extensionKey).length < maxLayersPerExtension;

  /// Takes away [extensionKey]'s layer [key]: whether there was one.
  bool clear(String extensionKey, String key) {
    _stale.remove((extensionKey, key));
    if (_layers.remove((extensionKey, key)) == null) return false;
    notifyListeners();
    return true;
  }

  /// Every layer of an extension [owns] names, as its bundle is reloaded or
  /// uninstalled.
  void clearExtension(String extension, {bool Function(String key)? owns}) {
    final ours = owns ?? (key) => key == extension;
    _stale.removeWhere((id) => ours(id.$1));
    final before = _layers.length;
    _layers.removeWhere((id, _) => ours(id.$1));
    if (_layers.length != before) notifyListeners();
  }

  /// As the runtime restarts: every layer held is stale until stated again.
  void markStale() => _stale
    ..clear()
    ..addAll(_layers.keys);

  /// Once the new runtime has activated: every layer not stated again since
  /// [markStale] goes, as its extension did.
  void dropStale() {
    if (_stale.isEmpty) return;
    _layers.removeWhere((id, _) => _stale.contains(id));
    _stale.clear();
    notifyListeners();
  }

  /// The patches laid over [view] as a whole; over its layout [layout]; over
  /// the pane holding [panel]; in the order they were first stated.
  List<Map<String, dynamic>> at(String view, {String? layout, String? panel}) => [
    for (final layer in _layers.values)
      if (layer.scope.view == view && layer.scope.layout == layout && layer.scope.panel == panel) layer.patch,
  ];
}
