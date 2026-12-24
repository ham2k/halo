// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Extension panels, both kinds: the `panel` hooks a layout renders and the
// `settingsPanel` hooks Settings renders, with the Dart-owned storage a
// panel's fields persist to.

part of 'extension_service.dart';

mixin _ExtensionPanels implements PanelExtensionSource, PanelEventSource, PanelPlacementSink, PanelConfigSink, PanelSceneUpdateSource, PanelFullSizeSource {
  /// Where `host.updateScene` calls go: the panel service, once it has one.
  @override
  bool Function(String? extensionKey, Map<String, dynamic> params)? sceneUpdates;

  /// Where `host.showPanel` opens a panel: the views, once one is wired.
  PanelModals? panelModals;

  /// [extensionKey]'s panel [key] opened over the view in front, on the
  /// dialog surface and its budget ([dialogs], throwing past it): the
  /// refusal, or null. Never awaits the pane: the operator action that asks
  /// for it — a panel's `onEvent`, a command — answers in seconds, and the
  /// pane stays open for as long as the operator wants. Refused `busy`, not
  /// queued, while another extension's dialog is up: opened once that one
  /// closes, it would come over whatever the operator does by then.
  String? showPanel(String? extensionKey, String key, {String? title}) {
    final modals = panelModals;
    if (modals == null || extensionKey == null) return 'unavailable';
    if (modals.refusal(extensionKey, key) case final reason?) return reason;
    if (dialogs.heldByOther(extensionKey)) return 'busy';
    dialogs.show(extensionKey, () => modals.open(extensionKey, key, title: title));
    return null;
  }

  /// Where `host.showFullSize` calls go: the panel service, once it has one.
  @override
  Map<String, dynamic> Function(String? extensionKey, Map<String, dynamic> params)? fullSizeRequests;

  // Owned by the class or by another part of this library.
  ExtensionDialogGate get dialogs;
  ExtensionHost? get host;
  SettingsService? get settings;
  Future<void>? get _restartFuture;
  Future<void> restartRuntime({bool fresh});
  FlutterSecureStorage get _secureStorage;
  Future<Map<String, String>?> getAccountCredentials(String kvKey);
  List<ExtensionInfo> get availableExtensions;
  CapabilityGrant get _keyOwners;

  /// Every panel across every extension's `settingsPanel` registration, one
  /// entry per PANEL (not per registration — a Tier 2 hook's `getPanels()`
  /// can fan one registration out to several), sorted by `order`. Each
  /// entry is `{panelKey, hookKey, extensionKey, title, icon, order, kind}`
  /// — `hookKey` is what routes `getSettingsPanelDefinition`/action calls
  /// back to the right registered object; `panelKey` is what's passed as
  /// `args.panelKey`. They're equal for Tier 1; only a multi-panel Tier 2
  /// registration tells them apart.
  ///
  /// Each is placed as its extension's manifest allows ([placeSettingsPanel]):
  /// `section` and `sidebar` say where it actually goes, which may not be
  /// where the code asked, and `mayBeCommon` whether its `common: true`
  /// fields reach Common Preferences.
  Future<List<Map<String, dynamic>>> getSettingsPanels() async {
    final host = this.host;
    if (host == null) return const [];
    try {
      final entries = await host.invokeAll(Hooks.settingsPanelGetPanels, timeout: const Duration(seconds: 2));
      final panels = <Map<String, dynamic>>[];
      for (final entry in entries) {
        if (entry['ok'] == true && entry['value'] is Map) {
          final panel = (entry['value'] as Map).cast<String, dynamic>();
          final extensionKey = panel['extensionKey'];
          // A panel is its own extension's, by the kernel's namespacing rule,
          // checked again here: its panel key names the secrets the form is
          // filled from, and its hook key the extension the form is handed to.
          final panelKey = panel['panelKey'];
          final hookKey = panel['hookKey'];
          if (extensionKey is! String ||
              panelKey is! String ||
              hookKey is! String ||
              !accountKvKeyBelongsTo(extensionKey, panelKey) ||
              !accountKvKeyBelongsTo(extensionKey, hookKey)) {
            debugPrint('[extensions] settings panel $panelKey not shown: not in the namespace of "$extensionKey"');
            continue;
          }
          final owner = owningExtension(extensionKey, availableExtensions, (ExtensionInfo info) => info.key);
          // Only what the app shipped is trusted with whatever it registers.
          // A panel nobody can be found to own gets the narrowest placement.
          // One whose manifest does not declare `settingsPanel` is not shown:
          // the catalog reviews a category of its own by that declaration,
          // so an undeclared panel is one no reviewer was asked about.
          final trusted = owner?.source == ExtensionSource.asset;
          if (owner != null && !trusted && !owner.hooks.contains(HookCategories.settingsPanel)) {
            debugPrint(
              '[extensions] settings panel ${panel['panelKey']} not shown: "${owner.key}" does not declare "${HookCategories.settingsPanel}" in its manifest hooks',
            );
            continue;
          }
          if (owner == null) debugPrint('[extensions] settings panel ${panel['panelKey']} from "$extensionKey" has no owning extension, placed as undeclared');
          panels.add(placeSettingsPanel(panel, trusted: trusted, declared: owner?.settings));
        }
      }
      panels.sort((a, b) => ((a['order'] as num?) ?? 0).compareTo((b['order'] as num?) ?? 0));
      return panels;
    } catch (e) {
      debugPrint('[extensions] getSettingsPanels failed: $e');
      return const [];
    }
  }

  /// Every panel every `panel` hook contributes, tagged with the `hookKey`
  /// that routes [renderPanel] back to it (see docs/extensions/hooks.md).
  /// Discovery only — nothing here renders anything, and a panel the
  /// operator has not put in a layout is never asked to.
  ///
  /// **Null means "could not ask"** — no runtime yet, or the call failed —
  /// as distinct from an empty list, which means the extensions genuinely
  /// offer no panels. Deliberately NOT [_collectHookResults], whose swallow
  /// to `const []` is right for an additive list (one missing export option
  /// degrades a menu) and wrong here: a caller reconciling a SAVED LAYOUT
  /// against this would read a failed call as "that panel no longer exists"
  /// and throw the operator's arrangement away.
  @override
  Future<List<Map<String, dynamic>>?> getExtensionPanels() async {
    // The getter, not the field, like every other hook call here — the field
    // is invisible to a subclass supplying its own host.
    final host = this.host;
    if (host == null) {
      debugPrint('[extensions] getExtensionPanels: no runtime yet');
      return null;
    }
    try {
      final entries = await host.invokeAll(Hooks.panelGetPanels, args: const <String, dynamic>{}, timeout: const Duration(seconds: 10));
      final hearing = await _panelHooksHearingPlacement(host);
      // Unknown, the catalog keeps what it had: read as none, a pane already
      // placed would never hear it was removed.
      if (hearing == null) return null;
      final results = <Map<String, dynamic>>[];
      for (final entry in entries) {
        // One hook failing is that hook's panels lost, not the catalog's —
        // but it still says so, unlike the whole call failing above.
        if (entry['ok'] != true) {
          debugPrint('[extensions] panel hook "${entry['key']}" getPanels failed: ${entry['error']}');
          continue;
        }
        if (entry['value'] is! List) {
          // A hook resolving with a single object rather than a list would
          // otherwise lose its panels with nothing said anywhere.
          debugPrint('[extensions] panel hook "${entry['key']}" getPanels did not return a list');
          continue;
        }
        for (final item in (entry['value'] as List)) {
          if (item is Map) {
            results.add({
              ...item.cast<String, dynamic>(),
              'hookKey': entry['key'],
              'extensionKey': entry['extensionKey'],
              'hearsPlacement': hearing.contains(entry['key']),
            });
          }
        }
      }
      return results;
    } catch (e) {
      debugPrint('[extensions] getExtensionPanels failed: $e');
      return null;
    }
  }

  /// One panel's content, right now. Returns null only when there is no
  /// runtime or the hook answered with something that isn't a document; a
  /// hook that throws or times out THROWS here, so the caller can tell "this
  /// panel has nothing to say" from "this panel is broken" and show the
  /// second as a panel-sized error.
  ///
  /// The timeout is short on purpose: this runs while the operator is
  /// looking at the pane, and a panel that can't answer promptly should say
  /// so rather than hold a repaint.
  @override
  Future<Map<String, dynamic>?> renderPanel({required String hookKey, required String panelKey, required Map<String, dynamic> args}) async {
    final host = this.host;
    if (host == null) return null;
    try {
      final result = await host.invoke(Hooks.panelRender, key: hookKey, args: {...args, 'panelKey': panelKey}, timeout: const Duration(seconds: 5));
      if (result is! Map) return null;
      return result.cast<String, dynamic>();
    } catch (e) {
      debugPrint('[extensions] renderPanel($hookKey/$panelKey) failed: $e');
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>?> panelEvent({required String hookKey, required String panelKey, required Map<String, dynamic> args}) async {
    final host = this.host;
    if (host == null) throw StateError('Extension runtime unavailable');
    final result = await host.invoke(Hooks.panelOnEvent, key: hookKey, args: {...args, 'panelKey': panelKey}, timeout: const Duration(seconds: 5));
    return result is Map ? result.cast<String, dynamic>() : null;
  }

  /// The keys of the panel hooks that implement `onPlacement`, or null where
  /// the runtime cannot say.
  Future<Set<String>?> _panelHooksHearingPlacement(ExtensionHost host) async {
    try {
      final hooks = await host.invoke(Hooks.runtimeListHooks, key: 'kernel', timeout: const Duration(seconds: 5));
      return {
        if (hooks is List)
          for (final hook in hooks)
            if (hook is Map &&
                hook['category'] == Hooks.panelOnPlacement.category &&
                hook['key'] is String &&
                hook['methods'] is List &&
                (hook['methods'] as List).contains(Hooks.panelOnPlacement.method))
              hook['key'] as String,
      };
    } catch (e, stack) {
      ErrorReportingService.report(e, stack, context: 'extensions:panel-placement');
      return null;
    }
  }

  /// Tells a placement's extension where it stands. No one waits on the
  /// answer, so a failure is reported here.
  @override
  Future<bool> panelPlacement({required String hookKey, required String panelKey, required Map<String, dynamic> args}) async {
    final host = this.host;
    if (host == null) return false;
    try {
      await host.invoke(Hooks.panelOnPlacement, key: hookKey, args: {...args, 'panelKey': panelKey}, timeout: const Duration(seconds: 5));
      return true;
    } catch (e, stack) {
      ErrorReportingService.report(e, stack, context: 'extensions:panel-placement');
      return false;
    }
  }

  /// Writes a placement's own config values, as its settings form would ([readPanelConfig] reads
  /// them back). Secret fields go to the keychain, as there.
  @override
  Future<void> writePanelConfig({required String panelKey, required List<Map<String, dynamic>> fields, required Map<String, dynamic> values}) async {
    for (final MapEntry(:key, :value) in values.entries) {
      final field = fields.firstWhere((f) => f['key'] == key, orElse: () => const {});
      await _writeSettingsValue(panelKey: panelKey, fieldKey: key, value: value, isSecret: field['fieldType'] == 'secret');
    }
    settingsGeneration.value++;
  }

  /// A panel's own config values, keyed by field — the same declarative
  /// storage a Tier 1 settings panel's fields use, under the panel's id, so
  /// a panel's form needs no persistence code of its own.
  @override
  Future<Map<String, dynamic>> readPanelConfig({required String panelKey, required List<Map<String, dynamic>> fields}) async {
    final values = <String, dynamic>{};
    for (final field in fields) {
      final key = field['key'] as String?;
      if (key == null) continue;
      final stored = await _readSettingsValue(panelKey: panelKey, fieldKey: key, isSecret: field['fieldType'] == 'secret');
      if (stored != null) values[key] = stored;
    }
    return values;
  }

  /// The `FormDefinition` for one panel. For a Tier 1 (`kind: 'simple'`)
  /// panel, this is the ONLY bridge call in its whole lifecycle — every
  /// plain/secret field's live value is overlaid from Dart-owned storage
  /// right here, and every subsequent read/write/validate happens locally
  /// (see [commitSettingsFieldValue]/[validateSettingsField]), matching
  /// Tier 1's "no bridge call per keystroke" design. A Tier 2
  /// (`kind: 'dynamic'`) panel's other fields are already current as
  /// returned — that tier owns its own persistence, so nothing is
  /// overlaid for them. `fieldType: 'account'` fields are resolved here
  /// regardless of tier — neither tier can know live account connection
  /// status itself, since that's entirely host-owned (see AccountHook). Only
  /// [extensionKey]'s own accounts are resolved: the panel names the account,
  /// and naming another extension's must not tell it who is connected there.
  Future<Map<String, dynamic>?> getSettingsPanelDefinition({
    required String hookKey,
    required String panelKey,
    required String kind,
    required String extensionKey,
  }) async {
    final host = this.host;
    if (host == null) return null;
    try {
      final result = await host.invoke(Hooks.settingsPanelGetDefinition, key: hookKey, args: {'panelKey': panelKey}, timeout: const Duration(seconds: 5));
      if (result is! Map) return null;
      final definition = Map<String, dynamic>.from(result);
      // A field naming another extension's account is left out: its row
      // would read as the app's own word on that account, and its button
      // would open that account's sign-in from inside this panel.
      final elements = [
        for (final e in (definition['elements'] as List?) ?? const [])
          if (!_namesAnotherAccount(e as Map, extensionKey)) Map<String, dynamic>.from(e),
      ];
      for (final el in elements) {
        if (el['type'] != 'field') continue;
        final fieldKey = el['key'] as String?;
        if (fieldKey == null) continue;
        if (el['fieldType'] == 'account') {
          final accountKey = (el['account'] as Map?)?['key'] as String?;
          if (accountKey != null) el['value'] = await _resolveAccountStatus(accountKey);
          continue;
        }
        if (kind != 'simple') continue;
        final stored = await _readSettingsValue(panelKey: panelKey, fieldKey: fieldKey, isSecret: el['fieldType'] == 'secret');
        if (stored != null) el['value'] = stored;
      }
      definition['elements'] = elements;
      return definition;
    } catch (e) {
      debugPrint('[extensions] getSettingsPanelDefinition failed: $e');
      return null;
    }
  }

  /// Whether [element] is an account field naming an account that is not
  /// [extensionKey]'s own.
  static bool _namesAnotherAccount(Map<dynamic, dynamic> element, String extensionKey) {
    if (element['type'] != 'field' || element['fieldType'] != 'account') return false;
    final accountKey = (element['account'] as Map?)?['key'];
    if (accountKey is! String || accountKvKeyBelongsTo(extensionKey, accountKey)) return false;
    debugPrint('[extensions] settings panel field "${element['key']}" not shown: account "$accountKey" is not in the namespace of "$extensionKey"');
    return true;
  }

  /// `{connected, label}` for a `fieldType: 'account'` field — `label` is
  /// only set when connected (a human-readable "Connected as X"). Guarded
  /// on its own: a credential-storage failure here must not take down the
  /// whole panel the way an unguarded exception bubbling up to
  /// [getSettingsPanelDefinition]'s own try/catch would.
  Future<Map<String, dynamic>> _resolveAccountStatus(String accountKey) async {
    try {
      final creds = await getAccountCredentials(accountKey);
      // Null is "we could not look", not "not connected" — say so, so an
      // extension's own UI can tell the difference too.
      if (creds == null) return {'connected': false, 'unavailable': true};
      if (creds.isEmpty) return {'connected': false};
      final identity = ExtensionService.identityFromCredentials(creds);
      return {'connected': true, if (identity != null) 'label': t.extensionService.connectedAs(identity: identity)};
    } catch (e) {
      debugPrint('[extensions] _resolveAccountStatus failed for $accountKey: $e');
      return {'connected': false};
    }
  }

  /// Validates one field's value. Tier 1 checks `pattern`/`patternError`
  /// declaratively, entirely in Dart — no bridge call. Tier 2 forwards to
  /// its `validateField` hook method.
  Future<String?> validateSettingsField({
    required String kind,
    required String hookKey,
    required String panelKey,
    required Map<String, dynamic> field,
    required String fieldKey,
    required dynamic value,
    required Map<String, dynamic> state,
  }) async {
    if (kind == 'simple') {
      final pattern = field['pattern'] as String?;
      if (pattern == null || pattern.isEmpty) return null;
      try {
        if (RegExp(pattern).hasMatch(value?.toString() ?? '')) return null;
      } catch (e) {
        // A malformed pattern is an extension bug, not a user input error —
        // still can't let it crash the caller, which (unlike submit()'s own
        // validator call) doesn't wrap this in a try/catch on the on-blur path.
        debugPrint('[extensions] settingsPanel field "${field['key']}" has an invalid pattern "$pattern": $e');
        return t.extensionService.invalidFieldConfiguration;
      }
      return field['patternError'] as String? ?? t.extensionService.invalidValue;
    }
    final host = this.host;
    if (host == null) return null;
    try {
      final res = await host.invoke(
        Hooks.settingsPanelValidateField,
        key: hookKey,
        args: {'panelKey': panelKey, 'fieldKey': fieldKey, 'value': value, 'state': state},
      );
      return res as String?;
    } catch (e) {
      return t.extensionService.validationError(error: e);
    }
  }

  /// Commits one field's value after it's been accepted (validated, and for
  /// Tier 2, transformed). Tier 1 persists directly to Dart-owned storage —
  /// kv (SharedPreferences) normally, `FlutterSecureStorage` for
  /// `fieldType: 'secret'`. Tier 2 has no local persistence at all; the
  /// call is forwarded to `onChangeField` and the extension is responsible
  /// for storing it itself (e.g. its own `host.setSettings` — NOT
  /// `host.kvSet`, which is in-memory only).
  ///
  /// [restartOnChange] (the field's own `restartOnChange` attribute, see
  /// docs/extensions/settings.md's "Restarting the runtime after a Tier 2
  /// field commits") restarts the extension runtime once the commit above
  /// finishes, so `onActivation` re-runs and can pick up the new value via
  /// `getSettings()` — for a value nothing else re-reads on its own.
  Future<bool> commitSettingsFieldValue({
    required String kind,
    required String hookKey,
    required String panelKey,
    required String fieldKey,
    required dynamic value,
    required Map<String, dynamic> state,
    bool isSecret = false,
    bool restartOnChange = false,
  }) async {
    if (kind == 'simple') {
      await _writeSettingsValue(panelKey: panelKey, fieldKey: fieldKey, value: value, isSecret: isSecret);
      settingsGeneration.value++;
      return true;
    }
    // Wait out any in-flight restart before touching `host` — it's briefly
    // null while `_replaceRuntime` tears down and reboots. Without this, a
    // commit landing in that window bailed out below (host == null) without
    // ever calling onChangeField, silently dropping that edit rather than
    // just delaying it.
    final inFlightRestart = _restartFuture;
    if (inFlightRestart != null) await inFlightRestart;
    final host = this.host;
    if (host == null) return false;
    // Counted so a pending debounce timer cannot restart the runtime UNDER
    // this commit's bridge call — disposing the host completes the pending
    // invokeHook with an exception and the edit would be silently dropped.
    // The timer waits for quiescence before restarting.
    _inFlightFieldCommits++;
    try {
      await host.invoke(Hooks.settingsPanelOnChangeField, key: hookKey, args: {'panelKey': panelKey, 'fieldKey': fieldKey, 'value': value, 'state': state});
    } catch (e) {
      debugPrint('[extensions] settingsPanel onChangeField failed: $e');
      // Not restarted below: onChangeField is the extension's own persistence
      // call (e.g. host.setSettings) — if IT failed, the value never
      // actually saved, so restarting anyway would just re-run onActivation
      // against the same stale settings for no benefit.
      return false;
    } finally {
      _inFlightFieldCommits--;
      if (_inFlightFieldCommits == 0) {
        _fieldCommitsIdle?.complete();
        _fieldCommitsIdle = null;
      }
    }
    settingsGeneration.value++;
    if (restartOnChange) await _debouncedRestartRuntime();
    return true;
  }

  /// Bumped whenever an extension's own settings value is committed —
  /// neither path notifies [settings], since one writes straight to prefs
  /// and the other hands the value to the extension, so a panel showing
  /// that field has nothing else to learn the change from.
  ///
  /// The Settings panel mounts a panel's fields TWICE — once under Common
  /// Settings, once in the panel's own category — and without this the copy
  /// that did not commit keeps the old value and writes it back on the next
  /// interaction, silently reverting what the operator typed.
  final ValueNotifier<int> settingsGeneration = ValueNotifier(0);

  int _inFlightFieldCommits = 0;
  Completer<void>? _fieldCommitsIdle;

  Timer? _restartOnChangeDebounce;
  Completer<void>? _restartOnChangeCompleter;

  /// Coalesces a burst of `restartOnChange` commits (e.g. deleting or
  /// reordering several rows of an inline list field one at a time) into a
  /// SINGLE runtime restart once they settle, instead of tearing down and
  /// rebooting every OTHER loaded extension once per row action — a full
  /// [restartRuntime] is the existing, already-accepted cost of
  /// `restartOnChange` (the same one an extension enable/disable toggle
  /// pays), but nothing before call-notes' `customFiles` field exercised it
  /// from a rapid, un-awaited per-row UI action.
  Future<void> _debouncedRestartRuntime() {
    _restartOnChangeDebounce?.cancel();
    final completer = _restartOnChangeCompleter ??= Completer<void>();
    _restartOnChangeDebounce = Timer(const Duration(milliseconds: 400), () async {
      // A commit whose onChangeField round trip is still in flight when this
      // timer fires must finish before the restart tears the host down; the
      // loop re-checks because a waiting commit can itself be followed by
      // another within the same window.
      while (_inFlightFieldCommits > 0) {
        await (_fieldCommitsIdle ??= Completer<void>()).future;
      }
      // A commit that finished DURING that wait re-armed the timer onto this
      // same completer — but its write is already durable and the restart
      // below will read it, so that re-arm is redundant: absorb it. If a
      // parallel firing of this callback got here first, the completer no
      // longer matches and this one stands down.
      if (!identical(_restartOnChangeCompleter, completer)) return;
      _restartOnChangeCompleter = null;
      _restartOnChangeDebounce?.cancel();
      unawaited(restartRuntime().then(completer.complete, onError: completer.completeError));
    });
    return completer.future;
  }

  /// Transforms one field's value (Tier 2 only — Tier 1 fields never carry
  /// a transform, by construction of the `SettingsField` type).
  /// `transformField` is optional on `DynamicSettingsPanel` — a hook that
  /// doesn't implement it has nothing to distinguish "no transform
  /// declared" from "explicitly transformed to null" once the call comes
  /// back over the bridge (kernel.ts's generic dispatch has no per-field
  /// fallback the way the `form` category's kernel-side wrapper does), so
  /// a bare `null` result falls back to the original value rather than
  /// silently nulling out the field being committed.
  Future<dynamic> transformSettingsField({
    required String hookKey,
    required String panelKey,
    required String fieldKey,
    required dynamic value,
    required Map<String, dynamic> state,
  }) async {
    final host = this.host;
    if (host == null) return value;
    try {
      final result = await host.invoke(
        Hooks.settingsPanelTransformField,
        key: hookKey,
        args: {'panelKey': panelKey, 'fieldKey': fieldKey, 'value': value, 'state': state},
      );
      return result ?? value;
    } catch (e) {
      return value;
    }
  }

  /// Invokes a `FormActionElement`'s `method` (e.g. a "Test Connection" or
  /// "Clear Cache" button) against the panel's current state and returns
  /// the result string to show as a banner. `method` isn't a fixed hook
  /// method — it's resolved against whatever extra property the extension
  /// put on its registered panel object (see docs/extensions/settings.md's
  /// "The action element").
  Future<String?> runSettingsAction({required String hookKey, required String panelKey, required String method, required Map<String, dynamic> state}) async {
    final host = this.host;
    if (host == null) return t.extensionService.runtimeNotReady;
    try {
      final res = await host.invoke(
        Hooks.settingsPanelAction(method),
        key: hookKey,
        args: {'panelKey': panelKey, 'state': state},
        timeout: const Duration(seconds: 10),
      );
      return res is String ? res : res?.toString();
    } catch (e) {
      return t.extensionService.actionFailed(error: e);
    }
  }

  Future<dynamic> _readSettingsValue({required String panelKey, required String fieldKey, required bool isSecret}) async {
    final raw = isSecret
        ? await _secureStorage.read(key: _settingsSecretStorageKey(panelKey, fieldKey))
        : settings?.prefs.getString(_settingsPrefsKey(panelKey, fieldKey));
    return raw == null ? null : _decodeSettingsValue(raw);
  }

  dynamic _decodeSettingsValue(String raw) {
    try {
      return jsonDecode(raw);
    } catch (_) {
      return raw;
    }
  }

  /// Every plain value stored for [panelKey], whatever its fields are — for a
  /// panel whose extension is not loaded to declare them. Secrets are not
  /// among them: the keychain cannot be listed everywhere the app runs
  /// (see extension_keychain.dart).
  Map<String, dynamic> readStoredPanelValues(String panelKey) {
    final prefs = settings?.prefs;
    if (prefs == null) return const {};
    final prefix = _settingsPrefsKey(panelKey, '');
    return {
      for (final key in prefs.getKeys())
        if (prefs.get(key) case final String raw when key.startsWith(prefix)) key.substring(prefix.length): _decodeSettingsValue(raw),
    };
  }

  /// The settings groups `host.getSettings()` shows [callerKey] — the caller
  /// as the kernel stamped it: its bundle's own, and no other extension's.
  /// What `host.setSettings` wrote, with each Tier 1 settings panel's stored
  /// fields laid over it. A panel keyed `<key>` or `<key>_<suffix>` reads as
  /// group `extension_<panelKey>`, and its field wins over a `setSettings`
  /// value of the same name, since it is what the operator sees in Settings.
  /// A docked panel's values, stored the same way under its `ext:` panel id,
  /// are a placement's, not a setting, and stay out, as do secrets.
  ///
  /// A group belongs to the bundle its key belongs to, by the grants' rule
  /// ([CapabilityGrant.ownerOf]), so a sub-extension reads its bundle's
  /// groups and the bundle reads its sub-extensions'. Asked among every key
  /// the app holds something for ([knownExtensionKeys]): an install held
  /// back at start keeps its settings, and they are not a shorter key's to
  /// read for its absence from the list. Empty for a caller no bundle owns:
  /// the kernel reading for a hook's context, or a call through the kernel's
  /// public entry, which names nobody — and would otherwise be how one
  /// extension reads what the operator typed into another's settings.
  Map<String, Map<String, dynamic>> extensionSettingsView(String? callerKey) {
    final grant = _keyOwners;
    final bundle = grant.ownerOf(callerKey);
    if (bundle == null) return const {};
    const groupPrefix = 'extension_';
    bool own(String group) => group.startsWith(groupPrefix) && grant.ownerOf(group.substring(groupPrefix.length)) == bundle;
    final groups = {
      for (final MapEntry(key: group, value: values) in {...?settings?.extensionSettingsGroups()}.entries)
        if (own(group)) group: values,
    };
    final prefs = settings?.prefs;
    if (prefs == null) return groups;
    final panels = <String, Map<String, dynamic>>{};
    const prefix = 'settingsPanel.';
    for (final prefsKey in prefs.getKeys()) {
      if (!prefsKey.startsWith(prefix)) continue;
      final dot = prefsKey.indexOf('.', prefix.length);
      if (dot < 0) continue;
      final group = '$groupPrefix${prefsKey.substring(prefix.length, dot)}';
      if (!own(group)) continue;
      if (prefs.get(prefsKey) case final String raw) {
        (panels[group] ??= {})[prefsKey.substring(dot + 1)] = _decodeSettingsValue(raw);
      }
    }
    // Copied, never written into: an empty stored group is a const map.
    panels.forEach((group, values) => groups[group] = {...?groups[group], ...values});
    return groups;
  }

  /// Forgets every value [readStoredPanelValues] reads.
  Future<void> forgetStoredPanelValues(String panelKey) async {
    final prefs = settings?.prefs;
    if (prefs == null) return;
    final prefix = _settingsPrefsKey(panelKey, '');
    for (final key in prefs.getKeys().where((key) => key.startsWith(prefix)).toList()) {
      await prefs.remove(key);
    }
  }

  Future<void> _writeSettingsValue({required String panelKey, required String fieldKey, required dynamic value, required bool isSecret}) async {
    final encoded = jsonEncode(value);
    if (isSecret) {
      final name = _settingsSecretStorageKey(panelKey, fieldKey);
      await _secureStorage.write(key: name, value: encoded);
      await settings?.recordExtensionSecretName(name);
      return;
    }
    await settings?.prefs.setString(_settingsPrefsKey(panelKey, fieldKey), encoded);
  }

  /// Forgets everything stored for one panel's own form.
  ///
  /// Only a panel INSTANCE is ever forgotten (see PanelService), so this is
  /// not a settings reset — it is a placement being thrown away along with
  /// what the operator put in it. Secrets go too: leaving a keychain entry
  /// behind for an id that will be handed to the next placement of the same
  /// panel is exactly the resurrection this exists to prevent.
  @override
  Future<void> forgetPanelConfig({required String panelKey, required List<Map<String, dynamic>> fields}) async {
    for (final field in fields) {
      final key = field['key'] as String?;
      if (key == null) continue;
      if (field['fieldType'] == 'secret') {
        await _secureStorage.delete(key: _settingsSecretStorageKey(panelKey, key));
      } else {
        await settings?.prefs.remove(_settingsPrefsKey(panelKey, key));
      }
    }
  }

  String _settingsPrefsKey(String panelKey, String fieldKey) => 'settingsPanel.$panelKey.$fieldKey';

  String _settingsSecretStorageKey(String panelKey, String fieldKey) => 'settingsPanel_secret_${panelKey}_$fieldKey';
}
