// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:convert';

import 'package:halo_core/halo_core.dart' show ThemeOverride;
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:halo_i18n/halo_i18n.dart';

import '../error_reporting_service.dart';
import '../status_bar_service.dart';
import 'extension_info.dart';
import 'extension_theme_layers.dart';

/// What writing a setting for an extension came to: refused for [reason]
/// (with the store's own [message] for `rejected`), left as it was, or
/// written, with [label] and [valueLabel] to say so.
typedef SettingWrite = ({String? reason, String? message, bool unchanged, String? label, String? valueLabel});

/// What applying a layout document came to: refused for [reason] (with what
/// was wrong with the document as [message]), or written into the layout
/// [id], called [name], with the panels left out as [skipped] and whether a
/// theme override it carried was left out as [themeDropped].
typedef LayoutWrite = ({String? reason, String? message, String? id, String? name, List<String> skipped, bool themeDropped});

/// The layouts every customizable view draws, as an extension may reach
/// them. A refusal is one of the reasons docs/extensions/host.md lists.
/// [owner] is the calling extension's bundle: the layouts it made are the
/// only ones it may write.
abstract interface class LayoutControl {
  /// Every view, the layouts it keeps, which one it draws, and whether one
  /// of it is open or being edited; [owner]'s own layouts are marked.
  List<Map<String, dynamic>> list(String? owner);

  /// Draws [view]'s layout [id]: the refusal, or the name of the layout now
  /// drawn.
  ({String? reason, String? name}) switchTo(String view, String id);

  /// Brings [panel]'s tab to the front wherever [view] holds it: the
  /// refusal, or null.
  String? focus(String view, String panel);

  /// [view]'s layout [id], the one it draws when null, as a layout document.
  Future<({String? reason, Map<String, dynamic>? document})> read(String view, String? id);

  /// [document] as a new layout of [owner]'s (`mode` `new`), or in place of
  /// (`replace`) or added to (`add`) [owner]'s layout [id]. Its theme
  /// overrides are kept only with [keepTheme], [owner]'s
  /// `requiresThemeControl`.
  Future<LayoutWrite> apply(
    String view,
    Object? document, {
    required String mode,
    String? id,
    String? name,
    String? description,
    required String owner,
    bool keepTheme = false,
  });

  /// Deletes [owner]'s layout [id].
  Future<({String? reason, String? name})> remove(String view, String id, {required String owner});
}

/// The host calls that change the app itself, unasked: a setting
/// (`updateSetting`, under `requiresSettingsWrite`, the grant a command
/// hook's `updateSetting` action already takes) and the layouts its views
/// draw (`listLayouts`, `switchLayout`, `focusPanel`, `getLayout`,
/// `applyLayout`, `removeLayout`, under `requiresLayoutControl`), and the
/// theme layers it lays over the operator's (`overrideTheme`, `clearTheme`,
/// under `requiresThemeControl`).
///
/// A setting changed, a layout switched, added, changed or removed, or the
/// colors changed or put back, is named on the status bar with the extension
/// that did it: the operator did not do it, and without the line a theme
/// turning dark or a layout swapping would come from nowhere.
/// A tab brought to the front is not: what is in front is the change.
/// A change that fails on the way, rather than being refused, is named too,
/// as a notice: what it did before it failed is as unexplained as what it
/// would have done.
///
/// `params['extensionKey']` is the kernel's stamp (kernel.ts
/// `IDENTITY_HOST_METHODS`), not the caller's.
class AppControlHostCalls {
  static const _settingCalls = {'updateSetting'};
  static const _layoutCalls = {'listLayouts', 'switchLayout', 'focusPanel', 'getLayout', 'applyLayout', 'removeLayout'};
  static const _themeCalls = {'overrideTheme', 'clearTheme'};
  static const _changeCalls = {'updateSetting', 'switchLayout', 'applyLayout', 'removeLayout', 'overrideTheme', 'clearTheme'};

  static bool handles(String method) => _settingCalls.contains(method) || _layoutCalls.contains(method) || _themeCalls.contains(method);

  /// The views a theme layer may sit over, as `host.layouts` names them.
  static const themeViews = {'operation', 'logs', 'chase', 'home'};

  /// Writes a setting by the key `host.searchSettings` answers with, for the
  /// extension [callerKey]. Null on a host with nothing behind it: every
  /// write is refused `invalid`.
  Future<SettingWrite> Function(String key, Object? value, String? callerKey)? settings;

  /// The API at which `requiresSettingsWrite` reaches settings changed
  /// unasked. An extension consented to under an older one agreed to
  /// settings changed through its commands only.
  static const unaskedSettingsApi = 23;

  /// Null on a host with no views: nothing to list, every change refused
  /// `unavailable`.
  LayoutControl? layouts;

  StatusBarService? statusBar;

  /// Where `overrideTheme` lays its layers. Null on a host with no themes:
  /// every layer refused `unavailable`.
  ExtensionThemeLayers? themeLayers;

  /// Whether the app draws themes at all: a layer it would not draw is
  /// refused `unavailable`, rather than announced as a change nobody sees.
  bool Function() themesDrawn = () => true;

  /// [nameOf] names the caller as the command bar does: the bundle that
  /// defines it, in the operator's language.
  Future<dynamic> handle(
    String method,
    Map<String, dynamic> params,
    Iterable<ExtensionInfo> available, {
    required String Function(String? extensionKey) nameOf,
  }) async {
    final extensionKey = params['extensionKey'] as String?;
    final (grant, name) = _settingCalls.contains(method)
        ? ((ExtensionInfo info) => info.requiresSettingsWrite, 'requiresSettingsWrite')
        : _themeCalls.contains(method)
        ? ((ExtensionInfo info) => info.requiresThemeControl, 'requiresThemeControl')
        : ((ExtensionInfo info) => info.requiresLayoutControl, 'requiresLayoutControl');
    if (!CapabilityGrant.among(available, grant).allows(extensionKey)) {
      throw ExtensionHostException("$method blocked: extension '${extensionKey ?? 'unknown'}' does not declare $name");
    }
    if (_settingCalls.contains(method)) {
      final owner = CapabilityGrant.among(available, grant).ownerOf(extensionKey);
      // An installed bundle whose manifest declares no level is the oldest,
      // never exempt; only one built with the app is at the app's own.
      final info = available.where((info) => info.key == owner).firstOrNull;
      final api = info?.api ?? info?.runtimeApi;
      if (api != null && api < unaskedSettingsApi) {
        throw ExtensionHostException("$method blocked: extension '$extensionKey' declares api $api, and changing settings unasked needs $unaskedSettingsApi");
      }
    }
    final extensionName = nameOf(extensionKey);
    // The bundle, for a sub-extension: the layouts it made are the bundle's.
    final owner = CapabilityGrant.among(available, grant).ownerOf(extensionKey)!;
    try {
      return await Future<dynamic>.sync(
        () => switch (method) {
          'updateSetting' => _updateSetting(params, extensionKey, extensionName),
          'listLayouts' => layouts?.list(owner) ?? const [],
          'switchLayout' => _switchLayout(params, extensionKey, extensionName),
          'getLayout' => _getLayout(params),
          'applyLayout' => _applyLayout(
            params,
            extensionKey,
            extensionName,
            owner,
            keepTheme: CapabilityGrant.among(available, (info) => info.requiresThemeControl).allows(extensionKey),
          ),
          'overrideTheme' => _overrideTheme(params, extensionKey!, extensionName),
          'clearTheme' => _clearTheme(params, extensionKey!, extensionName),
          'removeLayout' => _removeLayout(params, extensionKey, extensionName, owner),
          _ => _focusPanel(params),
        },
      );
    } catch (e, stack) {
      if (_changeCalls.contains(method)) {
        final bar = statusBar;
        ErrorReportingService.report(
          e,
          stack,
          context: 'extension:app-control',
          notice: bar == null
              ? null
              : ErrorNotice(
                  bar,
                  key: 'extension:${extensionKey ?? ''}:failed',
                  title: switch (method) {
                    'updateSetting' => t.extensionService.settingChangeFailed(name: extensionName),
                    'overrideTheme' || 'clearTheme' => t.extensionService.themeChangeFailed(name: extensionName),
                    _ => t.extensionService.layoutChangeFailed(name: extensionName),
                  },
                ),
        );
      }
      // The extension hears of it as of any call that failed.
      rethrow;
    }
  }

  Future<Map<String, dynamic>> _updateSetting(Map<String, dynamic> params, String? extensionKey, String extensionName) async {
    final key = params['key'];
    final write = settings;
    if (key is! String || key.isEmpty || write == null) return _refused('invalid');
    final result = await write(key, params['value'], extensionKey);
    if (result.reason case final reason?) return _refused(reason, message: result.message);
    if (result.unchanged) return {'accepted': true, 'unchanged': true};
    _say(extensionKey, t.extensionService.changedSetting(name: extensionName, setting: result.label ?? key, value: result.valueLabel ?? ''));
    return {'accepted': true};
  }

  Map<String, dynamic> _switchLayout(Map<String, dynamic> params, String? extensionKey, String extensionName) {
    final view = params['view'], id = params['id'];
    final control = layouts;
    if (view is! String || id is! String) return _refused('invalid');
    if (control == null) return _refused('unavailable');
    final (:reason, :name) = control.switchTo(view, id);
    if (reason != null) return _refused(reason);
    if (name != null) _say(extensionKey, t.extensionService.switchedLayout(name: extensionName, layout: name));
    return {'accepted': true};
  }

  Map<String, dynamic> _focusPanel(Map<String, dynamic> params) {
    final view = params['view'] ?? 'operation', panel = params['panel'];
    final control = layouts;
    if (view is! String || panel is! String) return _refused('invalid');
    if (control == null) return _refused('missing');
    if (control.focus(view, panel) case final reason?) return _refused(reason);
    return {'accepted': true};
  }

  Future<Map<String, dynamic>> _getLayout(Map<String, dynamic> params) async {
    final view = params['view'], id = params['id'];
    final control = layouts;
    if (view is! String || (id != null && id is! String)) return _refused('invalid');
    if (control == null) return _refused('closed');
    final (:reason, :document) = await control.read(view, id as String?);
    if (reason != null) return _refused(reason);
    return {'accepted': true, 'document': document};
  }

  Future<Map<String, dynamic>> _applyLayout(
    Map<String, dynamic> params,
    String? extensionKey,
    String extensionName,
    String owner, {
    bool keepTheme = false,
  }) async {
    final view = params['view'], mode = params['as'] ?? 'new', id = params['id'], name = params['name'], description = params['description'];
    final control = layouts;
    if (view is! String ||
        mode is! String ||
        (id != null && id is! String) ||
        (name != null && name is! String) ||
        (description != null && description is! String)) {
      return _refused('invalid');
    }
    if (control == null) return _refused('closed');
    final result = await control.apply(
      view,
      params['document'],
      mode: mode,
      id: id as String?,
      name: name as String?,
      description: description as String?,
      owner: owner,
      keepTheme: keepTheme,
    );
    if (result.reason case final reason?) return {..._refused(reason, message: result.message), if (result.skipped.isNotEmpty) 'skipped': result.skipped};
    final layoutName = result.name ?? result.id!;
    _say(
      extensionKey,
      mode == 'new'
          ? t.extensionService.addedLayout(name: extensionName, layout: layoutName)
          : t.extensionService.changedLayout(name: extensionName, layout: layoutName),
    );
    return {'accepted': true, 'id': result.id, if (result.skipped.isNotEmpty) 'skipped': result.skipped, if (result.themeDropped) 'themeDropped': true};
  }

  /// A layer's own key: the extension's to pick, as a panel's is.
  static bool _isLayerKey(Object? key) => key is String && key.isNotEmpty && key.length <= 64;

  Map<String, dynamic> _overrideTheme(Map<String, dynamic> params, String extensionKey, String extensionName) {
    final key = params['key'], scope = params['scope'], patch = params['patch'];
    final layers = themeLayers;
    if (!_isLayerKey(key) || scope is! Map || patch is! Map) return _refused('invalid');
    final view = scope['view'], layout = scope['layout'], panel = scope['panel'];
    if (!themeViews.contains(view) || (layout != null && layout is! String) || (panel != null && panel is! String) || (layout != null && panel != null)) {
      return _refused('invalid');
    }
    // A layer the operator could not see the reason for is no layer: what is
    // wrong with it is the extension's to hear, in the resolver's words.
    if (jsonEncode(patch).length > ExtensionThemeLayers.maxPatchLength) {
      return _refused('invalid', message: 'the patch is over ${ExtensionThemeLayers.maxPatchLength} characters as JSON');
    }
    final override = ThemeOverride.read(key as String, patch);
    if (override.problems.isNotEmpty) return _refused('invalid', message: override.problems.map((problem) => problem.detail).join('; '));
    // Laid, either would be announced as a change the operator never sees.
    if (override.setsNothing) return _refused('invalid', message: 'the patch sets nothing');
    if (layout != null && !_hasLayout(view as String, layout as String)) {
      return _refused('invalid', message: 'the $view view has no layout "$layout"');
    }
    if (layers == null || !themesDrawn()) return _refused('unavailable');
    if (!layers.hasRoom(extensionKey, key)) {
      return _refused('tooMany', message: 'it holds ${ExtensionThemeLayers.maxLayersPerExtension} layers already');
    }
    final layer = ExtensionThemeLayer(extensionKey, (
      view: view as String,
      layout: layout as String?,
      panel: panel as String?,
    ), Map<String, dynamic>.from(patch));
    if (layers.put(key, layer)) _say(extensionKey, t.extensionService.changedTheme(name: extensionName));
    return {'accepted': true};
  }

  Map<String, dynamic> _clearTheme(Map<String, dynamic> params, String extensionKey, String extensionName) {
    final key = params['key'];
    if (!_isLayerKey(key)) return _refused('invalid');
    final cleared = themeLayers?.clear(extensionKey, key as String) ?? false;
    // Where no theme is drawn, the layer never showed: nothing comes back.
    if (cleared && themesDrawn()) _say(extensionKey, t.extensionService.restoredTheme(name: extensionName));
    return {'accepted': true};
  }

  /// Whether [view] keeps the layout [id]. True on a host with no layouts to
  /// ask, where no layer is drawn anyway.
  bool _hasLayout(String view, String id) {
    final control = layouts;
    if (control == null) return true;
    final kept = control.list(null).where((entry) => entry['view'] == view).firstOrNull?['layouts'];
    return kept is List && kept.any((layout) => layout is Map && layout['id'] == id);
  }

  Future<Map<String, dynamic>> _removeLayout(Map<String, dynamic> params, String? extensionKey, String extensionName, String owner) async {
    final view = params['view'], id = params['id'];
    final control = layouts;
    if (view is! String || id is! String) return _refused('invalid');
    if (control == null) return _refused('closed');
    final (:reason, :name) = await control.remove(view, id, owner: owner);
    if (reason != null) return _refused(reason);
    _say(extensionKey, t.extensionService.removedLayout(name: extensionName, layout: name ?? id));
    return {'accepted': true};
  }

  Map<String, dynamic> _refused(String reason, {String? message}) => {'accepted': false, 'reason': reason, 'message': ?message};

  /// One line per extension, so a second change replaces the first rather
  /// than stacking a line for each.
  void _say(String? extensionKey, String text) => statusBar?.setMessage(
    key: 'extension:${extensionKey ?? ''}:changed',
    icon: 'cog-outline',
    text: text,
    dismissAfter: StatusBarService.completedDismissDelay,
  );
}
