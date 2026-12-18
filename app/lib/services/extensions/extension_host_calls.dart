// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The reverse API: the calls the extension runtime makes back into the app
// (`host.*` in the SDK), answered against the service's own collaborators.
//
// What an extension may put on the app's own surfaces — its dialogs, through
// extension_dialog_gate.dart, and its footer and its FYI line, here — is budgeted the way the
// host budgets its calls (halo_extension_host's host_budgets.dart): refused at
// the call that would exceed it, with the budget named.

part of 'extension_service.dart';

class _ExtensionHostCalls {
  _ExtensionHostCalls(this._service);

  final ExtensionService _service;

  Future<dynamic> handle(String method, Map<String, dynamic> params) async {
    if (RadioHostCalls.handles(method)) return _service.radioCalls.handle(method, params);
    if (ClusterHostCalls.handles(method)) return _service.clusterCalls.handle(method, params);
    if (ProtocolHostCalls.handles(method)) return _service.protocolCalls.handle(method, params);
    if (CaptureHostCalls.handles(method)) return _service.captureCalls.handle(method, params);
    if (LookupDbHostCalls.handles(method)) return LookupDbHostCalls(_service.lookups).handle(method, params);
    if (AppControlHostCalls.handles(method)) {
      return _service.appCalls.handle(method, params, _service.availableExtensions, nameOf: (key) => _service._commandSource(key).$2);
    }
    return switch (method) {
      'getAccount' => _getAccount(params),
      'sign' => _sign(params),
      'setAccountSession' => _setAccountSession(params),
      'getKeychain' => _getKeychain(params),
      'keychainSet' => _keychainSet(params),
      'getSettings' => _getSettings(),
      'setSettings' => _setSettings(params),
      'searchSettings' => _searchSettings(params),
      'translate' => _translate(params),
      'translateAll' => _translateAll(params),
      'getOperation' => _getOperation(params),
      'listOperations' => _listOperations(params),
      'getQsos' => _getQsos(params),
      'getQsoChanges' => _getQsoChanges(params),
      'getScores' => _getScores(params),
      'getChecklist' => _getChecklist(params),
      'getSpotsForCall' => _getSpotsForCall(params),
      'getSpots' => _getSpots(params),
      'getBandAnnotations' => _getBandAnnotations(params),
      'putBandAnnotations' => _putBandAnnotations(params),
      'removeBandAnnotations' => _removeBandAnnotations(params),
      'replaceSpots' => _replaceSpots(params),
      'putSpots' => _putSpots(params),
      'removeSpots' => _removeSpots(params),
      'markSpots' => _markSpots(params),
      'unmarkSpots' => _unmarkSpots(params),
      'suggestQso' => _suggestQso(params),
      'updateDraft' => _updateDraft(params),
      'logQso' => _logQso(params),
      'updateScene' => _service.sceneUpdates?.call(params['extensionKey'] as String?, params) ?? false,
      'showFullSize' => _service.fullSizeRequests?.call(params['extensionKey'] as String?, params) ?? const {'accepted': false, 'reason': 'missing'},
      'showPanel' => _showPanel(params),
      'getHistoryForCall' => _getHistoryForCall(params),
      'findCalls' => _findCalls(params),
      'scoreCandidates' => _scoreCandidates(params),
      'getLocation' => _getLocation(params),
      'getVersionInfo' => _getVersionInfo(),
      'showForm' => _showForm(params),
      'showMessage' => _showMessage(params),
      'statusBarSetMessage' => _statusBarSetMessage(params),
      'statusBarSetProgress' => _statusBarSetProgress(params),
      'statusBarClear' => _statusBarClear(params),
      'statusBarShowNotice' => _statusBarShowNotice(params),
      'statusBarDismissNotice' => _statusBarDismissNotice(params),
      'fyiPost' => _fyiPost(params),
      'fyiClear' => _fyiClear(params),
      // No capability gate: it says how the app looks, and nothing of the operator's.
      'themeGet' => extensionTheme((_service.onGetTheme?.call() ?? HaloTokens.light).resolved),
      'draftSuggestionsPost' => _draftSuggestionsPost(params),
      'draftSuggestionsClear' => _draftSuggestionsClear(params),
      _ => throw UnimplementedError('Host call method $method not implemented'),
    };
  }

  /// The `kvKey` of an account call, refused unless it sits in the calling
  /// extension's own namespace ([accountKvKeyBelongsTo]). The kernel derives
  /// both from its own records; the host judges the pair again itself.
  String _ownAccountKvKey(String method, Map<String, dynamic> params) {
    final kvKey = params['kvKey'] as String?;
    final ns = params['ns'] as String?;
    if (ns == null || kvKey == null || !accountKvKeyBelongsTo(ns, kvKey)) {
      throw ExtensionHostException("$method blocked: extension '${ns ?? 'unknown'}' asked for account '${kvKey ?? 'none'}', outside its own namespace");
    }
    return kvKey;
  }

  /// The calling extension, as the kernel stamped it: never a key the
  /// extension named itself.
  String _ownNamespace(String method, Map<String, dynamic> params) => switch (params['ns']) {
    final String ns when ns.isNotEmpty => ns,
    _ => throw ExtensionHostException('$method blocked: it names no calling extension'),
  };

  Future<dynamic> _getKeychain(Map<String, dynamic> params) async {
    final ns = _ownNamespace('getKeychain', params);
    // Not reported: the keychain has not refused anything, and the policy's
    // once-a-session line for a refusing keychain would be spent on the boot
    // instead. The kernel asks again once the settings land.
    if (_service.settings == null) throw ExtensionHostException('getKeychain: the settings are not loaded yet');
    try {
      return await _service.keychainValues.read(ns);
    } catch (e, st) {
      // The kernel turns this into no `ctx.keychain` without a word.
      ErrorReportingService.report(ExtensionKeychainUnreadable(ns, e), st, context: 'extensions:keychain-read');
      rethrow;
    }
  }

  Future<dynamic> _keychainSet(Map<String, dynamic> params) async {
    await _service.keychainValues.write(_ownNamespace('keychainSet', params), params['key'], params['value']);
    return null;
  }

  /// `host.sign`: the bytes signed with the key of the caller's own account
  /// field. Only an account in the caller's namespace, so one extension can
  /// never sign with another's certificate.
  Future<dynamic> _sign(Map<String, dynamic> params) async {
    final kvKey = _ownAccountKvKey('sign', params);
    final field = params['field'];
    final data = params['data'];
    final hash = params['hash'];
    if (field is! String || data is! String || hash is! String || !kAccountSignHashes.contains(hash)) {
      throw ExtensionHostException('sign takes a certificate field, Base64 data, and SHA-1 or SHA-256');
    }
    final List<int> bytes;
    try {
      bytes = base64Decode(data);
    } on FormatException {
      throw ExtensionHostException('sign: the data is not Base64');
    }
    if (bytes.length > kMaxSignBytes) throw ExtensionHostException('sign takes at most $kMaxSignBytes bytes');
    // Only a certificate the account's credentials still name signs: a
    // Disconnect whose key delete failed leaves the key, never the account.
    if (!_service.accountKeys.isTrying(kvKey, field)) {
      final account = await _getAccount(params) as Map<String, dynamic>;
      if (account['unavailable'] == true) throw ExtensionHostException('sign: the account could not be read');
      final credentials = account['credentials'];
      if (credentials is! Map || (credentials[field] ?? '') == '') throw AccountKeyMissing(field);
    }
    return base64Encode(await _service.accountKeys.sign(kvKey, field, Uint8List.fromList(bytes), hash));
  }

  Future<dynamic> _getAccount(Map<String, dynamic> params) async {
    final kvKey = _ownAccountKvKey('getAccount', params);
    final cached = _service._accountItems[kvKey];
    if (cached != null) return cached.toHostResult();
    // A read made through the deadlock bypass (below) used device-local
    // options, which may not be this account's — its answer must not
    // outlive the refresh that resolves the real flag.
    final provisional = _service._refreshingAccountSynchronizable;
    final o = await _service._accountKeychainOptions(kvKey, fromHostCall: true);
    // This is the path an extension actually uses at runtime, so it must
    // not lie: an unguarded throw here rejects the host call, the
    // kernel turns a rejection into `undefined` (sdk/src/kernel.ts), and the
    // extension reads that as a logged-out account — the same collapse
    // `getAccountCredentials` refuses to make. Saying `unavailable` instead
    // lets an extension tell "you are signed out" from "we could not look".
    try {
      final credsStr = await _service._secureStorage.read(key: 'account_creds_$kvKey', mOptions: o.mOptions, iOptions: o.iOptions);
      final sessionStr = await _service._secureStorage.read(key: 'account_session_$kvKey', mOptions: o.mOptions, iOptions: o.iOptions);
      final items = AccountItems(creds: credsStr, session: sessionStr);
      if (!provisional) _service._accountItems[kvKey] = items;
      return items.toHostResult();
    } catch (e, st) {
      debugPrint('[extensions] secure storage unavailable for host getAccount $kvKey: $e');
      ErrorReportingService.report(e, st, context: 'accounts:host-get-account');
      final failed = AccountItems.unreadable();
      if (!provisional) _service._accountItems[kvKey] = failed;
      return failed.toHostResult();
    }
  }

  Future<dynamic> _setAccountSession(Map<String, dynamic> params) async {
    final kvKey = _ownAccountKvKey('setAccountSession', params);
    final o = await _service._accountKeychainOptions(kvKey, fromHostCall: true);
    final session = params['session'] as Map<dynamic, dynamic>;
    final encoded = jsonEncode(session);
    await _service._secureStorage.write(key: 'account_session_$kvKey', value: encoded, mOptions: o.mOptions, iOptions: o.iOptions);
    final current = _service._accountItems.current(kvKey);
    if (current == null) return null;
    // The write went through, so a remembered failure no longer holds;
    // the next hook call rereads both items.
    if (current.unavailable) {
      _service._accountItems.remove(kvKey);
    } else {
      _service._accountItems[kvKey] = AccountItems(creds: current.creds, session: encoded);
    }
    return null;
  }

  Future<dynamic> _getSettings() async {
    // The full read view of the app's settings — resolved typed values
    // with defaults applied, so extensions never re-derive fallbacks.
    // Deliberately absent: credentials and accounts (those live in the
    // platform keychain via the account hook system, never in
    // SettingsService) and device identifiers.
    return {
      'developerMode': _service.settings?.developerMode ?? false,
      // So DEVMAPINFO can say which way it is about to flip it.
      'devMapInfo': _service.settings?.devMapInfo ?? false,
      // And DEVIDLE, Show idle metrics.
      'showIdleMetrics': _service.settings?.showIdleMetrics ?? false,
      // The language the app speaks, not the setting: never "system".
      'locale': resolveLocaleSetting(_service.settings?.locale ?? 'en').languageTag,
      // Lets a hook whose effect must stay invisible until its own
      // experiment ships ungated check per-call, rather than hiding at
      // the whole-extension `manifest.experiments` grain (which would
      // also gate every other hook the same extension registers).
      'enabledExperiments': _service.settings?.enabledExperiments ?? const <String>[],
      // The catalog itself, so a hook can resolve a typed key-or-alias
      // to one of those keys (the EXP preview says "Enable"/"Disable"
      // rather than "Toggle"). Private entries included: EXP accepts them.
      'experiments': [
        for (final experiment in await loadExperiments()) {'key': experiment.key, 'name': experiment.name, 'aliases': experiment.aliases},
      ],
      // Machine-facing: extensions put this in ADIF PROGRAMID, a spot's
      // source, etc. — so the fixed, platform-agnostic "Ham2K Logger", not
      // the UI's platform-tailored name.
      'appName': ham2kMachineName,
      // 'dev' | 'next' | 'prod' — for a hook whose static config must
      // vary per build edition (e.g. SOTA's OAuth client).
      'edition': kEdition.name,
      'themeMode': _service.settings?.themeMode.name ?? 'system',
      'fontScale': _service.settings?.fontScale.name ?? 'normal',
      'distanceUnits': _service.settings?.distanceUnits.name ?? 'kilometers',
      // The device's resolved characters, for ordinary numbers — not
      // frequencies, which are always written with periods. Read from the
      // same singleton every Dart number field reads, so a hook and the
      // field beside it cannot disagree.
      'decimalSeparator': NumberFormatting.instance.decimalSeparator,
      'groupingSeparator': NumberFormatting.instance.groupingSeparator,
      // The device's region, not the app's language: English on a British
      // device writes 18/3.
      'dateOrder': dateOrderFor(),
      // Resolved the same way, and for the same reason: a hook writing a
      // locator needs a number of characters, and "six" is not one.
      'gridPrecision': GridPrecision.current.digits,
      'syncEnabled': _service.settings?.syncEnabled ?? false,
      'operatorCall': _service.settings?.activeProfile.operatorCall ?? '',
      // The rest of the active profile — personal details a log generator
      // may need for a submission (Cabrillo headers, Field Day's section).
      // All optional and all free-form; an extension must cope with ''.
      'operatorName': _service.settings?.activeProfile.operatorName ?? '',
      'operatorEmail': _service.settings?.activeProfile.operatorEmail ?? '',
      'operatorClub': _service.settings?.activeProfile.operatorClub ?? '',
      'operatorSection': _service.settings?.activeProfile.operatorSection ?? '',
      // Each logging set's operating style, for the hook context's
      // `opStyle` — logging-fields.md § Operating style.
      'opStyle': ?_service.radioCalls.radio?.opStyles(),
      'leftieMode': _service.settings?.leftieMode ?? false,
      'dxFlags': _service.settings?.dxFlags.name ?? 'dx',
      'showBearing': _service.settings?.showBearing ?? false,
      'switchSentRcvd': _service.settings?.loggingFieldOrder == LoggingFieldOrder.theirsFirst,
      'autoAdvanceFields': _service.settings?.autoAdvanceFields ?? false,
      'defaultReport': _service.settings?.defaultReport ?? '',
      'defaultReportCW': _service.settings?.defaultReportCW ?? '',
      'defaultReportFT8': _service.settings?.defaultReportFT8 ?? '',
      'bands': _service.settings?.enabledBands ?? SettingsService.defaultBands,
      'modes': _service.settings?.enabledModes ?? SettingsService.defaultModes,
      'showRSTFields': _service.settings?.showRSTFields ?? true,
      'showStateField': _service.settings?.showStateField ?? false,
      'showGridField': _service.settings?.showGridField ?? false,
      'showDeletedQSOs': _service.settings?.showDeletedQSOs ?? false,
      'showQsoNumbers': _service.settings?.showQsoNumbers ?? true,
      'consentAppData': _service.settings?.consentAppData ?? false,
      'consentOpData': _service.settings?.consentOpData ?? false,
      // Extension-owned groups, Tier 1 panels' fields included — every
      // extension can read every group (settings are not secrets); writes
      // are another matter.
      'extensions': _service.extensionSettingsView(),
    };
  }

  Future<dynamic> _setSettings(Map<String, dynamic> params) async {
    // Writes are namespaced to the calling extension's own group
    // (`extension_<ns>`), enforced here by the SDK-injected ns — an
    // extension can never write core settings or another extension's.
    final ns = params['ns'] as String?;
    final values = params['values'];
    if (ns == null || ns.isEmpty || values is! Map) {
      debugPrint('[extensions] setSettings: missing ns or values — ignored');
      return null;
    }
    await _service.settings?.updateSettingsGroup('extension_$ns', values.cast<String, dynamic>());
    return null;
  }

  Future<dynamic> _searchSettings(Map<String, dynamic> params) async {
    // SET/SHOW/HIDE, resolved app-side: the settings catalog, the current
    // values, the option lists and the commit routing all live here, so
    // the command hook asks rather than carrying its own copy (which is
    // exactly what goes stale in app-polo's hand-listed version).
    //
    // This re-enters the extension runtime to read every settingsPanel
    // while the calling command hook is still awaiting us. Safe: hook
    // calls are keyed by id with independent completers and no lock (see
    // halo_extension_host.dart's `_send`), so the nested call settles
    // while the outer one waits.
    final search = _service.onSearchSettings;
    if (search == null) return {'found': false};
    return search(params['args'] as String? ?? '', params['kind'] as String?);
  }

  Future<dynamic> _translate(Map<String, dynamic> params) async {
    final key = params['key'] as String;
    final value = t[key];
    return value is String ? value : null;
  }

  Future<dynamic> _translateAll(Map<String, dynamic> params) async {
    final keys = (params['keys'] as List).cast<String>();
    return {for (final key in keys) key: (t[key] is String ? t[key] : null)};
  }

  Future<dynamic> _getOperation(Map<String, dynamic> params) async {
    final uuid = params['uuid'] as String;
    final operation = await _service.operations?.get(uuid);
    // Same shape as qsonPayloadFor's `operation`: the QSON with `uuid`
    // folded in.
    return operation == null ? null : _service.extensionOperation({...operation.data, 'uuid': operation.uuid});
  }

  /// How many operations one `listOperations` call answers at most.
  static const maxListedOperations = 500;

  /// Backs `ctx.listOperations`: the operations list, the most recent first,
  /// with which are open in a view and which is in front; with `open`, only
  /// those, the front one first, read one by one rather than the whole list.
  Future<dynamic> _listOperations(Map<String, dynamic> params) async {
    // `extensionKey` is the caller, which the kernel stamps on every call.
    final unknown = params.keys.where((key) => !const {'limit', 'open', 'extensionKey'}.contains(key));
    if (unknown.isNotEmpty) throw ExtensionHostException('listOperations: unknown option ${unknown.first}');
    final limit = params['limit'] ?? 50;
    if (limit is! int || limit < 1 || limit > maxListedOperations) {
      throw ExtensionHostException('listOperations: `limit` must be a whole number from 1 to $maxListedOperations');
    }
    final openOnly = params['open'] ?? false;
    if (openOnly is! bool) throw ExtensionHostException('listOperations: `open` must be true or false');
    final operations = _service.operations;
    if (operations == null) return const <Map<String, dynamic>>[];
    final open = _service.openOperationUuids?.call() ?? const <String>[];
    final front = _service.frontOperationUuid?.call();
    // `get` answers a deleted operation too, and one a view still shows may
    // have been deleted elsewhere since.
    final list = openOnly
        ? [
            for (final uuid in open.reversed.toSet())
              if (await operations.get(uuid) case final operation? when !operation.deleted) operation,
          ]
        : await operations.watchAll().first;
    return [
      for (final operation in list.take(limit))
        _service.extensionOperation({
          'uuid': operation.uuid,
          'stationCall': operation.stationCall,
          'title': operation.userTitle.isNotEmpty ? operation.userTitle : operation.title,
          'refs': operation.refs,
          'grid': operation.grid,
          'qsoCount': operation.qsoCount,
          'startAtMillisMin': operation.startAtMillisMin,
          'startAtMillisMax': operation.startAtMillisMax,
          'open': open.contains(operation.uuid),
          'front': operation.uuid == front,
        }),
    ];
  }

  Future<dynamic> _getQsos(Map<String, dynamic> params) async {
    final operationUuid = params['operationUuid'];
    if (operationUuid is! String) throw ExtensionHostException('getQsos: `operationUuid` must be a string');
    // Null — not an empty list — when the operation is unknown or this
    // host has no log access, so callers can tell "no such operation"
    // from "operation with no QSOs yet" (see HookContext.getQsos).
    if (_service.operations == null || _service.qsos == null) return null;
    if (await _service.operations!.get(operationUuid) == null) return null;
    // Excludes soft-deleted records, keeps event markers; oldest first.
    final list = await _service.qsos!.forOperation(operationUuid);
    return [for (final qso in list) qso.data];
  }

  /// Backs `ctx.getScores`: each scorer's `operationSummary` as the app last
  /// scored the operation, by scorer key, contests first and `core` last. It
  /// reads what is held and never scores, so a contact logged a moment ago
  /// may not be in it yet. Null exactly where [_getQsos] is null, since the
  /// score is read under the same rule as the log; `{}` for an operation not
  /// scored yet.
  Future<dynamic> _getScores(Map<String, dynamic> params) async {
    final operationUuid = params['operationUuid'];
    if (operationUuid is! String) throw ExtensionHostException('getScores: `operationUuid` must be a string');
    if (_service.operations == null || _service.qsos == null) return null;
    final operation = await _service.operations!.get(operationUuid);
    if (operation == null) return null;
    final held = operation.localData['scoring'];
    final scoring = held is Map ? held.cast<String, dynamic>() : null;
    return {for (final scorerKey in orderedScorerKeys(scoring)) scorerKey: ?operationSummaryFor(scoring, scorerKey)};
  }

  /// The kernel's copy of a log, kept in step (`extensions/sdk/src/logCopy.ts`):
  /// what changed since the cursor it holds — or the whole log, `reset`, when
  /// that cannot be told — and the cursor to hold next. Null exactly where
  /// [_getQsos] is null. Each row carries its uuid from the row itself, since
  /// the copy is keyed on it.
  /// Null where nothing keeps checklists, a harness, but only for a call
  /// the app would have answered.
  Future<dynamic> _getChecklist(Map<String, dynamic> params) async {
    final reader = _service.onGetChecklist;
    if (reader != null) return reader(params);
    checklistParams(params);
    return null;
  }

  Future<dynamic> _getQsoChanges(Map<String, dynamic> params) async {
    final operationUuid = params['operationUuid'] as String;
    if (_service.operations == null || _service.qsos == null) return null;
    if (await _service.operations!.get(operationUuid) == null) return null;
    final changes = await _service.qsos!.changesSince(operationUuid, params['cursor'] as String?);
    return {
      'cursor': changes.cursor,
      'reset': changes.reset,
      'qsos': [
        for (final qso in changes.qsos) {...qso.data, 'uuid': qso.uuid},
      ],
      'removed': changes.removed,
      'count': changes.count,
    };
  }

  Future<dynamic> _getSpotsForCall(Map<String, dynamic> params) async {
    // Reads the already-fetched cache — never triggers a fetch. This
    // runs inside the per-keystroke lookup pipeline, where waiting on a
    // fan-out to every spot source's API would blow the lookup's own 8s
    // budget; an empty answer before the first refresh lands is the
    // correct trade.
    final call = params['call'] as String?;
    final maxAgeMinutes = params['maxAgeMinutes'];
    if (call == null || _service.spots == null) return const <Map<String, dynamic>>[];
    return _service.spots!.spotsForCall(call, maxAge: Duration(minutes: maxAgeMinutes is num ? maxAgeMinutes.toInt() : 30));
  }

  /// Backs `host.suggestQso`. Only what a tapped spot carries reaches the
  /// logging fields — the station, where and how it was heard, and its
  /// references — so an extension can prefill a contact but never write the
  /// rest of one.
  ///
  /// It tunes the radio to the spot, as a tap does, so it is a radio command:
  /// `requiresRadioWrite`. And it answers the operator using the caller's
  /// panel, so only while one of its `panel.onEvent` calls runs — from a
  /// timer or a render it would overwrite a half-typed call with nothing on
  /// screen asking for it. `extensionKey` and `duringPanelEvent` are the
  /// kernel's stamps (kernel.ts `IDENTITY_HOST_METHODS`), not the caller's.
  Future<dynamic> _suggestQso(Map<String, dynamic> params) async {
    final extensionKey = params['extensionKey'] as String?;
    if (!_service.radioCalls.canWrite(extensionKey)) {
      throw ExtensionHostException("suggestQso blocked: extension '${extensionKey ?? 'unknown'}' does not declare requiresRadioWrite");
    }
    if (params['duringPanelEvent'] != true) {
      throw ExtensionHostException("suggestQso blocked: extension '$extensionKey' called it outside its panel's onEvent");
    }
    final qso = params['qso'];
    final call = qso is Map ? (qso['their'] is Map ? (qso['their'] as Map)['call'] : null) : null;
    if (call is! String || call.trim().isEmpty) throw const FormatException('suggestQso needs qso.their.call');
    qso as Map;
    final suggestion = <String, dynamic>{
      'their': {'call': call.trim()},
      if (qso['freq'] is num) 'freq': (qso['freq'] as num).toDouble(),
      if (qso['band'] is String) 'band': qso['band'],
      if (qso['mode'] is String) 'mode': qso['mode'],
      // Each ref's plain fields, as a tapped spot passes its whole ref — a
      // park's name, a summit's points — and nothing nested.
      'refs': [
        for (final ref in qso['refs'] is List ? qso['refs'] as List : const [])
          if (ref is Map && ref['type'] is String && ref['ref'] is String)
            {
              for (final MapEntry(:key, :value) in ref.entries)
                if (key is String && (value is String || value is num || value is bool)) key: value,
            },
      ],
    };
    final operationUuid = params['operationUuid'] is String ? params['operationUuid'] as String : null;
    return {'accepted': _service.onSuggestQso?.call(suggestion, operationUuid) ?? false};
  }

  /// Backs `host.updateDraft`: changes the QSO being composed, any field,
  /// the call included, at any moment — the operator was told so at install
  /// (`requiresDraftWrite`). A frequency, band or mode moves the radio with
  /// the fields, so those take `requiresRadioWrite` as well. `extensionKey`
  /// is the kernel's stamp, not the caller's. Its fields are read as
  /// [_contactFieldsOf] says; every field is open to the patch.
  Future<dynamic> _updateDraft(Map<String, dynamic> params) async {
    final extensionKey = params['extensionKey'] as String?;
    if (!CapabilityGrant.among(_service.availableExtensions, (info) => info.requiresDraftWrite).allows(extensionKey)) {
      throw ExtensionHostException("updateDraft blocked: extension '${extensionKey ?? 'unknown'}' does not declare requiresDraftWrite");
    }
    final patch = _contactFieldsOf('updateDraft', 'patch', params['patch']);
    if ((patch.containsKey('freq') || patch.containsKey('band') || patch.containsKey('mode')) && !_service.radioCalls.canWrite(extensionKey)) {
      throw ExtensionHostException(
        "updateDraft blocked: a frequency, band or mode moves the radio, and extension '$extensionKey' does not declare requiresRadioWrite",
      );
    }
    final replace = params['replace'] ?? false;
    if (replace is! bool) throw const FormatException('updateDraft: `replace` must be true or false');
    if (replace) _needsCall('updateDraft', patch, 'a replacement');
    final operationUuid = params['operationUuid'] is String ? params['operationUuid'] as String : null;
    return {'accepted': _service.onUpdateDraft?.call(_gridClearsCoordinate(patch), operationUuid, replace: replace) ?? false};
  }

  /// Backs `host.logQso`: a contact logged into the operation in front, as
  /// its Log button logs one (`requiresLogWrite`). Its fields are read as
  /// [_updateDraft] reads a patch, since the fields may be what logs it; a
  /// frequency, band or mode moves no radio here, so needs no radio grant.
  /// Timed now when the extension gives no start.
  Future<dynamic> _logQso(Map<String, dynamic> params) async {
    final extensionKey = params['extensionKey'] as String?;
    if (!CapabilityGrant.among(_service.availableExtensions, (info) => info.requiresLogWrite).allows(extensionKey)) {
      throw ExtensionHostException("logQso blocked: extension '${extensionKey ?? 'unknown'}' does not declare requiresLogWrite");
    }
    var qso = _contactFieldsOf('logQso', 'qso', params['qso']);
    _needsCall('logQso', qso, 'a contact');
    if (qso['startAtMillis'] == null) qso = {...qso, 'startAtMillis': nowMillis()};
    // Logged on its own, it is the extension's (docs/design/data-model.md);
    // one the logging fields log is the operator's, as their Log button's.
    qso = {
      ...qso,
      qsoHistoryKey: [QsoChangeSource.extension(extensionKey).pendingOrigin()],
    };
    final operationUuid = params['operationUuid'] is String ? params['operationUuid'] as String : null;
    final log = _service.onLogQso;
    return {'logged': log != null && await log(_gridClearsCoordinate(qso), operationUuid)};
  }

  /// [raw], the fields of a contact an extension wrote, read against the
  /// kinds a contact's fields hold (`normalizeQsoQson`), at the call: a
  /// `notes: 42` or a `their` that is not a map throws in the logging fields
  /// when it lands, out of the extension's reach and in the operator's way.
  /// A value that coerces, a numeric string for `freq`, goes on coerced; a
  /// key the schema does not name goes on as it is. A ref needs a `type`
  /// and plain values only — a contest's exchange ref has no `ref`, a park
  /// carries its coordinates. A grid and a coordinate are read as every
  /// other grid writer reads them (docs/design/locations.md): a grid that is
  /// no locator, or one axis of a pair alone, would leave the contact placed
  /// nowhere, or at a point nobody stated.
  Map<String, dynamic> _contactFieldsOf(String method, String name, Object? raw) {
    if (raw is! Map) throw FormatException('$method: `$name` must be an object, the fields of a QSO');
    final violations = <QsonTypeViolation>[];
    var fields = normalizeQsoQson(raw.cast<String, dynamic>(), violations: violations);
    if (violations.isNotEmpty) {
      throw FormatException('$method: ${violations.map((v) => '`${v.path}` must be ${_kindName(v.expected)}').join('; ')}');
    }
    // Where the contact came from is the app's to say (docs/design/data-model.md
    // § A contact's history): written, it would be stamped as the contact's
    // origin; cleared, a link's pending origin would go with it.
    if (fields.containsKey(qsoHistoryKey)) fields = {...fields}..remove(qsoHistoryKey);
    if (fields['refs'] case final List<dynamic> refs) {
      for (final (index, ref) in refs.indexed) {
        if (ref is! Map || ref['type'] is! String || !ref.values.every((v) => v == null || v is String || v is num || v is bool)) {
          throw FormatException('$method: `refs[$index]` must be { type, … } of plain values: text, numbers and true or false');
        }
      }
    }
    // The logging fields take a start that is an int and nothing else: a
    // fraction of a millisecond would be dropped there, the contact timed by
    // the clock instead, and the call still answer accepted.
    if (fields['startAtMillis'] case final num start when start is! int) {
      if (start != start.truncateToDouble()) throw FormatException('$method: `startAtMillis` must be a whole number of milliseconds');
      fields = {...fields, 'startAtMillis': start.toInt()};
    }
    for (final side in const ['their', 'our']) {
      if (fields[side] case final Map<dynamic, dynamic> part) {
        if (part['grid'] case final String grid when grid.trim().isNotEmpty && !isWellFormedGrid(grid)) {
          throw FormatException('$method: `$side.grid` must be a Maidenhead locator, such as FN31 or FN31pr');
        }
        if (part.containsKey('lat') != part.containsKey('lon')) {
          throw FormatException('$method: `$side.lat` and `$side.lon` go together, a coordinate is both or neither');
        }
      }
    }
    return fields;
  }

  static void _needsCall(String method, Map<String, dynamic> fields, String what) {
    final call = fields['their'] is Map ? (fields['their'] as Map)['call'] : null;
    if (call is! String || call.trim().isEmpty) throw FormatException('$method: $what needs their.call');
  }

  /// How many draft suggestions one list may hold. The line shows as many
  /// as fit whole beside its other items, so a wide panel can show them all
  /// and a phone's only the first few.
  static const maxDraftSuggestions = 10;

  /// The longest text a list's `forCall`, a draft's call or a verdict may
  /// be, and the most verdicts one draft may carry: room for any callsign,
  /// and a bound on what a runaway extension can make the line lay out.
  static const maxDraftCallChars = 32, maxDraftVerdicts = 16, maxDraftVerdictChars = 64;

  /// What a draft may carry: the station — `their`, its values text — the
  /// references worked, and a note. Nothing else of the record: a pick fills
  /// in who the station is, and the rest of the contact (its time, its
  /// frequency, its identity) stays the operator's.
  static const _draftKeys = {'their', 'refs', 'notes'};

  /// Backs `host.draftSuggestions.post` (logging-fields.md § Draft
  /// suggestions): the contacts the call being typed could be, for the line
  /// under the call info. A pick writes the draft, so it takes the grant
  /// [_updateDraft] does. Every draft is read whole here, at the post: one
  /// that would break the contact must be refused to the extension, not
  /// found by the operator's keypress. An empty list takes the caller's
  /// down. `accepted` is false when no operation is open to show it in.
  Future<dynamic> _draftSuggestionsPost(Map<String, dynamic> params) async {
    final extensionKey = _draftSuggestionsCaller(params, 'post');
    final forCall = params['forCall'];
    if (forCall is! String || forCall.trim().isEmpty || forCall.length > maxDraftCallChars) {
      throw const FormatException("draftSuggestions.post: `forCall` must be the call field's text, at most $maxDraftCallChars characters");
    }
    final drafts = params['drafts'];
    if (drafts is! List) throw const FormatException('draftSuggestions.post: `drafts` must be a list');
    if (drafts.length > maxDraftSuggestions) {
      throw ExtensionHostException('draftSuggestions.post: at most $maxDraftSuggestions drafts in one list, got ${drafts.length}');
    }
    final list = DraftSuggestionList(forCall: suggestionCallText(forCall), drafts: [for (final draft in drafts) _draftSuggestion(draft)]);
    final operationUuid = await _draftSuggestionsOperation(params, 'post');
    if (operationUuid == null) return {'accepted': false};
    if (list.drafts.isEmpty) {
      _service.draftSuggestions.clear(extensionKey, operationUuid);
    } else {
      _service.draftSuggestions.post(extensionKey, operationUuid, list);
    }
    return {'accepted': true};
  }

  Future<dynamic> _draftSuggestionsClear(Map<String, dynamic> params) async {
    final extensionKey = _draftSuggestionsCaller(params, 'clear');
    final operationUuid = await _draftSuggestionsOperation(params, 'clear');
    if (operationUuid != null) _service.draftSuggestions.clear(extensionKey, operationUuid);
    return null;
  }

  /// The caller, by the kernel's stamp, when it may write the draft.
  String _draftSuggestionsCaller(Map<String, dynamic> params, String verb) {
    final extensionKey = params['extensionKey'] as String?;
    if (extensionKey == null || !CapabilityGrant.among(_service.availableExtensions, (info) => info.requiresDraftWrite).allows(extensionKey)) {
      throw ExtensionHostException("draftSuggestions.$verb blocked: extension '${extensionKey ?? 'unknown'}' does not declare requiresDraftWrite");
    }
    return extensionKey;
  }

  /// The operation named, when it is in front (Chasing's `''`, which the log
  /// never has, among them) or the log has it; unnamed, the one in front.
  /// Null otherwise: a list kept for an operation that does not exist would
  /// never show, and nobody would hear why.
  Future<String?> _draftSuggestionsOperation(Map<String, dynamic> params, String verb) async {
    final operationUuid = params['operationUuid'];
    final front = _service.frontOperationUuid?.call();
    if (operationUuid == null || operationUuid == front) return front;
    if (operationUuid is! String) throw FormatException('draftSuggestions.$verb: `operationUuid` must be a string, got $operationUuid');
    final operations = _service.operations;
    if (operations != null && await operations.get(operationUuid) == null) return null;
    return operationUuid;
  }

  /// A field's kind as the extension writes it, in JavaScript's words.
  static String _kindName(QsonFieldType type) => switch (type) {
    QsonFieldType.string => 'text',
    QsonFieldType.number || QsonFieldType.latitude || QsonFieldType.longitude => 'a number',
    QsonFieldType.map => 'an object',
    QsonFieldType.list => 'a list',
  };

  /// [patch] with the coordinate pair cleared beside a grid it writes or
  /// clears without one, in `their` or `our`: a pair from before would
  /// outrank the new grid (docs/design/locations.md).
  static Map<String, dynamic> _gridClearsCoordinate(Map<String, dynamic> patch) => {
    ...patch,
    for (final side in const ['their', 'our'])
      if (patch[side] case final Map<dynamic, dynamic> part when part.containsKey('grid') && !part.containsKey('lat'))
        side: {...part.cast<String, dynamic>(), 'lat': null, 'lon': null},
  };

  static DraftSuggestion _draftSuggestion(Object? draft) {
    const shape = 'draftSuggestions.post: each draft is { qso, notices?, alerts? }, its qso with their.call';
    if (draft is! Map || draft['qso'] is! Map) throw const FormatException(shape);
    final qso = (draft['qso'] as Map).cast<String, dynamic>();
    for (final key in qso.keys) {
      if (!_draftKeys.contains(key)) {
        throw FormatException(
          'draftSuggestions.post: a draft carries only their, refs and notes, not `$key` — a pick fills in the station, never the radio, the time or the record',
        );
      }
    }
    final their = qso['their'];
    if (their is! Map || their.values.any((value) => value is! String)) {
      throw const FormatException("draftSuggestions.post: a draft's `their` is text values, their.call among them");
    }
    if (their.containsKey('sent')) throw const FormatException("draftSuggestions.post: a draft never sets their.sent — the report is the operator's");
    final call = their['call'];
    if (call is! String || call.trim().isEmpty || call.length > maxDraftCallChars) throw const FormatException(shape);
    final refs = qso['refs'];
    if (refs != null &&
        (refs is! List || refs.any((ref) => ref is! Map || ref['type'] is! String || ref['ref'] is! String || ref.values.any((v) => v is! String)))) {
      throw const FormatException('draftSuggestions.post: a draft\'s `refs` is a list of { type, ref } of text values');
    }
    if (qso['notes'] case final notes? when notes is! String) throw const FormatException('draftSuggestions.post: a draft\'s `notes` is text');
    Set<String> verdicts(String key) => switch (draft[key]) {
      null => const {},
      final List<dynamic> list when list.length <= maxDraftVerdicts && list.every((v) => v is String && v.length <= maxDraftVerdictChars) =>
        list.cast<String>().toSet(),
      _ => throw FormatException(
        'draftSuggestions.post: `$key` must be a list of at most $maxDraftVerdicts strings of at most $maxDraftVerdictChars characters',
      ),
    };
    final normalized = suggestionCallText(call);
    return DraftSuggestion(
      call: normalized,
      qso: {
        ...qso,
        'their': {
          ...their.cast<String, dynamic>(),
          'call': normalized,
          // A grid written without its coordinate clears the pair, which
          // would otherwise outrank it (docs/design/locations.md).
          if (their.containsKey('grid')) ...{'lat': null, 'lon': null},
        },
      },
      notices: verdicts('notices'),
      alerts: verdicts('alerts'),
    );
  }

  Future<dynamic> _getSpots(Map<String, dynamic> params) async {
    // Reads only what SpotBoardService already worked out — no lookup, no
    // scorer pass — so it can answer from inside a panel render or a lookup
    // (see spots_for_extensions.dart).
    final read = _service.onGetSpots;
    if (read != null) return read(params);
    // Parsed even with nothing to answer from, so a malformed option rejects
    // the same everywhere rather than only where there are spots.
    SpotsQuery.fromParams(params);
    return const <Map<String, dynamic>>[];
  }

  /// Reads what is held and what the hooks already answered; a band read
  /// for the first time asks them in the background (BandAnnotationsService).
  Future<dynamic> _getBandAnnotations(Map<String, dynamic> params) async {
    final band = params['band'], station = params['station'];
    if (band is! String || band.trim().isEmpty) throw const FormatException('getBandAnnotations: `band` must be a band name');
    if (station != null && station is! String) throw const FormatException('getBandAnnotations: `station` must be a callsign');
    return _service.bandAnnotations.forBand(band, station: station as String?);
  }

  String _bandAnnotationSource(Map<String, dynamic> params) {
    final ns = params['ns'] as String;
    if (ns == userBandAnnotationSource) throw ExtensionHostException("band annotations refused: '$ns' is the operator's own");
    return ns;
  }

  /// Under the calling extension's own key: no extension puts or takes
  /// another's, or the operator's.
  Future<dynamic> _putBandAnnotations(Map<String, dynamic> params) async {
    final ns = _bandAnnotationSource(params);
    final annotations = params['annotations'];
    if (annotations is! List) throw const FormatException('putBandAnnotations: `annotations` must be a list');
    _service.bandAnnotations.put(ns, annotations);
    return null;
  }

  /// With `source: 'user'` (API 22), the operator's band tags under `keys`: what the operator sees
  /// on an extension's panel and takes down there. Only by key, never all of them at once.
  Future<dynamic> _removeBandAnnotations(Map<String, dynamic> params) async {
    final keys = params['keys'];
    if (keys != null && (keys is! List || keys.any((k) => k is! String))) {
      throw const FormatException('removeBandAnnotations: `keys` must be a list of strings');
    }
    final named = (keys as List?)?.cast<String>();
    if (params['source'] case final source?) {
      if (source != userBandAnnotationSource) throw const FormatException("removeBandAnnotations: `source` may only be 'user', the operator's band tags");
      if (named == null || named.isEmpty) throw const FormatException("removeBandAnnotations: the operator's band tags are taken by key");
      _service.bandAnnotations.remove(userBandAnnotationSource, named);
      return null;
    }
    _service.bandAnnotations.remove(_bandAnnotationSource(params), named);
    return null;
  }

  /// The spots source a push is for: `source`, by default the caller's own
  /// key, and only ever one of the caller's — a key any of its hooks could be
  /// registered under (its own, or prefixed `<key>_`), never another
  /// extension's source or the operator's own spots.
  String _spotSource(String method, Map<String, dynamic> params) {
    final ns = params['ns'] as String;
    final source = params['source'] ?? ns;
    if (source is! String || source.isEmpty) throw FormatException('$method: `source` must be a spots hook key');
    if ((source != ns && !source.startsWith('${ns}_')) || source == localSpotSource) {
      throw ExtensionHostException("$method refused: '$source' is not a spots source of '$ns'");
    }
    // Shown where no source is, as heard here: only the app's own panes
    // may say a station was.
    if (ownRadioSpotSources.contains(source) && !_service.availableExtensions.any((info) => info.key == ns && info.core)) {
      throw ExtensionHostException("$method refused: '$source' is the app's own");
    }
    _service.spots?.noteSourceOwners({source: ns});
    return source;
  }

  /// [params]' `spots`, each a spot as `fetchSpots` answers one; a malformed
  /// one rejects the call and pushes none.
  List<Map<String, dynamic>> _pushedSpots(String method, Map<String, dynamic> params) {
    final spots = params['spots'];
    if (spots is! List) throw FormatException('$method: `spots` must be a list');
    return [
      for (final spot in spots)
        if (spot is! Map)
          throw FormatException('$method: every spot must be an object')
        else if (_malformedSpotField(spot.cast<String, dynamic>()) case final String field)
          throw FormatException("$method: a spot's `$field` is malformed")
        else if (spot['key'] != null && spot['key'] is! String)
          throw FormatException("$method: a spot's `key` must be a string")
        else
          spot.cast<String, dynamic>(),
    ];
  }

  /// The board a push lands on, or a refusal: before the services are wired
  /// there is none, and a push the extension was told had landed would be
  /// lost without a word.
  SpotsService _spotsBoard(String method) {
    final spots = _service.spots;
    if (spots == null) throw ExtensionHostException('$method refused: there is no spots board yet');
    return spots;
  }

  /// Runs [push], a refusal from the board named for [method].
  void _pushSpots(String method, void Function(SpotsService spots) push) {
    final spots = _spotsBoard(method);
    try {
      push(spots);
    } on SpotsPushRefused catch (e) {
      throw ExtensionHostException('$method refused: ${e.message}');
    }
  }

  Future<dynamic> _replaceSpots(Map<String, dynamic> params) async {
    final source = _spotSource('replaceSpots', params);
    final spots = _pushedSpots('replaceSpots', params);
    _pushSpots('replaceSpots', (board) => board.replaceSpots(source, spots));
    return null;
  }

  Future<dynamic> _putSpots(Map<String, dynamic> params) async {
    final source = _spotSource('putSpots', params);
    final spots = _pushedSpots('putSpots', params);
    _pushSpots('putSpots', (board) => board.putSpots(source, spots));
    return null;
  }

  Future<dynamic> _removeSpots(Map<String, dynamic> params) async {
    final source = _spotSource('removeSpots', params);
    final keys = params['keys'];
    if (keys != null && (keys is! List || keys.any((k) => k is! String))) {
      throw const FormatException('removeSpots: `keys` must be a list of strings');
    }
    _pushSpots('removeSpots', (board) => board.removeSpots(source, keys: (keys as List?)?.cast<String>()));
    return null;
  }

  /// The caller, when it may mark spots: only an extension whose manifest
  /// declares `assistant`, the hook its operator was warned about at
  /// install (docs/extensions/assistants.md), or one the app ships.
  String _spotMarker(String method, Map<String, dynamic> params) {
    final ns = params['ns'] as String;
    final owner = owningExtension(ns, _service.availableExtensions, (ExtensionInfo info) => info.key);
    if (owner == null || (owner.source != ExtensionSource.asset && !owner.hooks.contains(HookCategories.assistant))) {
      throw ExtensionHostException("$method refused: '$ns' does not declare \"${HookCategories.assistant}\" in its manifest hooks");
    }
    return ns;
  }

  /// [params]' `ids`: the spot ids a mark is about, as `getSpots` hands them.
  static List<String> _spotIds(String method, Object? ids) {
    if (ids is! List || ids.any((id) => id is! String)) throw FormatException('$method: `ids` must be a list of spot ids');
    return ids.cast<String>();
  }

  /// The longest note a mark carries: it shares the spot's label line.
  static const _maxSpotNote = 200;

  Future<dynamic> _markSpots(Map<String, dynamic> params) async {
    final source = _spotMarker('markSpots', params);
    final ids = _spotIds('markSpots', params['ids']);
    final mark = params['mark'];
    if (mark is! Map) throw const FormatException('markSpots: `mark` must be an object');
    final icon = mark['icon'], color = mark['color'], note = mark['note'], boost = mark['boost'] ?? 0, hidden = mark['hidden'] ?? false;
    if (icon != null && (icon is! String || icon.isEmpty)) throw const FormatException('markSpots: `icon` must be an icon name');
    if (color != null && (color is! String || resolveExtensionColor(color) == null)) {
      throw const FormatException('markSpots: `color` must be a #RRGGBB color');
    }
    if (note != null && (note is! String || note.length > _maxSpotNote)) {
      throw const FormatException('markSpots: `note` must be a string of at most $_maxSpotNote characters');
    }
    if (boost is! num || !boost.isFinite || boost < 0) throw const FormatException('markSpots: `boost` must be a number, 0 or more');
    if (hidden is! bool) throw const FormatException('markSpots: `hidden` must be true or false');
    final said = (note as String?)?.trim();
    try {
      _service.spotMarks.mark(source, ids, (
        icon: icon as String?,
        color: color as String?,
        note: said == null || said.isEmpty ? null : said,
        boost: boost.toDouble(),
        hidden: hidden,
      ));
    } on SpotsPushRefused catch (e) {
      throw ExtensionHostException('markSpots refused: ${e.message}');
    }
    return null;
  }

  Future<dynamic> _unmarkSpots(Map<String, dynamic> params) async {
    final source = _spotMarker('unmarkSpots', params);
    final ids = params['ids'] == null ? null : _spotIds('unmarkSpots', params['ids']);
    _service.spotMarks.unmark(source, ids);
    return null;
  }

  Future<dynamic> _getHistoryForCall(Map<String, dynamic> params) async {
    // Backs `call-history`'s `ctx.getHistoryForCall` — cross-operation,
    // unlike `getQsos`, so it reads `qsos` directly rather than through
    // an operation. `[]` (not null) when there's no log access, same as
    // `getSpotsForCall`'s empty-cache answer: there's no "unknown call"
    // this call needs to distinguish from "no history".
    //
    // The options and their limit are `HistoryFilter`'s, shared with the
    // CLI host; a malformed one throws, rejecting the call — parsed first,
    // so it rejects even where there is no log to answer from.
    final filter = HistoryFilter.fromParams(params);
    final historyCall = params['call'] as String?;
    final qsos = _service.qsos;
    if (historyCall == null || qsos == null) return const <Map<String, dynamic>>[];
    final call = historyCall.trim().toUpperCase();
    if (call.isEmpty) return const <Map<String, dynamic>>[];
    // Every lookup asks for its call's history, and the spot board runs its
    // lookups a batch at a time: the requests landing within
    // [historyCoalesceWindow] of one another with the same options are
    // answered by one query, not a queue of them that every other reader of
    // the database would wait behind — whichever extension asked, so the
    // caller's key is no part of them.
    final options = jsonEncode({for (final key in params.keys.where((key) => key != 'call' && key != 'extensionKey').toList()..sort()) key: params[key]});
    final waiting = _historyWaiting[options] ??= _answerHistorySoon(options, filter, qsos);
    return (waiting[call] ??= Completer()).future;
  }

  /// How long a `getHistoryForCall` waits for others to share its query.
  /// One lookup's history comes this much later; a batch of them comes in
  /// one read instead of one each.
  static const historyCoalesceWindow = Duration(milliseconds: 10);

  /// The `getHistoryForCall` requests not yet answered, by their options
  /// and then by call.
  final Map<String, Map<String, Completer<List<Map<String, dynamic>>>>> _historyWaiting = {};

  Map<String, Completer<List<Map<String, dynamic>>>> _answerHistorySoon(String options, HistoryFilter filter, QsosRepository qsos) {
    final waiting = <String, Completer<List<Map<String, dynamic>>>>{};
    Timer(historyCoalesceWindow, () async {
      _historyWaiting.remove(options);
      try {
        // Alone, a call keeps `historyForCall`'s own LIMIT, which stops at
        // its newest rows; the shared query reads every row of every call.
        final history = waiting.length == 1
            ? {waiting.keys.single: await qsos.historyForCall(waiting.keys.single, limit: filter.limit, filter: filter)}
            : await qsos.historyForCallsEach(waiting.keys, limit: filter.limit, filter: filter);
        for (final MapEntry(key: call, value: completer) in waiting.entries) {
          completer.complete([for (final qso in history[call] ?? const <Qso>[]) qso.data]);
        }
      } catch (e, st) {
        for (final completer in waiting.values) {
          completer.completeError(e, st);
        }
      }
    });
    return waiting;
  }

  /// Backs `ctx.findCalls`: the callsigns in the log the typed text could
  /// be, across every operation unless the options narrow it, as
  /// `getHistoryForCall`'s do. Parsed first, so a malformed option rejects
  /// even where there is no log to answer from.
  Future<dynamic> _findCalls(Map<String, dynamic> params) async {
    final match = CallMatch.fromParams(params, hostCall: 'findCalls');
    final filter = HistoryFilter.fromParams(params, hostCall: 'findCalls', alsoKnown: CallMatch.paramKeys);
    final qsos = _service.qsos;
    if (qsos == null) return const <Map<String, dynamic>>[];
    return [for (final found in await qsos.findCalls(match, filter: filter)) foundCallToJson(found)];
  }

  /// How many candidates one `scoreCandidates` call may ask about: a scorer
  /// folds the log once per call, and then judges each candidate against it
  /// inside the caller's own hook budget.
  static const maxScoredCandidates = 20;

  /// Backs `ctx.scoreCandidates`: what logging each candidate would be in
  /// the operation open in front — the verdicts the logging fields show for
  /// the contact being typed, from the same scorers. Null when no such
  /// operation is open to judge against.
  Future<dynamic> _scoreCandidates(Map<String, dynamic> params) async {
    final candidates = params['candidates'];
    if (candidates is! Map || candidates.values.any((candidate) => candidate is! Map)) {
      throw ExtensionHostException('scoreCandidates: `candidates` must be an object of QSOs by key');
    }
    if (candidates.length > maxScoredCandidates) {
      throw ExtensionHostException('scoreCandidates: at most $maxScoredCandidates candidates in one call, got ${candidates.length}');
    }
    final operationUuid = params['operationUuid'];
    if (operationUuid != null && operationUuid is! String) {
      throw ExtensionHostException('scoreCandidates: `operationUuid` must be a string, got $operationUuid');
    }
    final score = _service.onScoreCandidates;
    if (score == null) return null;
    if (candidates.isEmpty) return const <String, dynamic>{};
    final verdicts = await score({
      for (final MapEntry(:key, :value) in candidates.entries) '$key': (value as Map).cast<String, dynamic>(),
    }, operationUuid as String?);
    final caller = params['extensionKey'];
    final api = _service.availableExtensions.where((info) => info.key == caller).firstOrNull?.runtimeApi ?? kExtensionApiVersion;
    return api >= candidateValueApiVersion || verdicts == null ? verdicts : withoutCandidateValues(verdicts);
  }

  /// The first extension API whose `ctx.scoreCandidates` answers carry `value`.
  static const candidateValueApiVersion = 30;

  /// [verdicts] as `ctx.scoreCandidates` answered before API 30: no `value`,
  /// and no entry for a candidate a scorer only valued. An extension written
  /// against that answer reads a key as "a scorer had something to say".
  static Map<String, Map<String, dynamic>> withoutCandidateValues(Map<String, Map<String, dynamic>> verdicts) => {
    for (final MapEntry(:key, :value) in verdicts.entries)
      if (_saysSomething(value)) key: {...value}..remove('value'),
  };

  static bool _saysSomething(Map<String, dynamic> verdict) => ['notices', 'alerts', 'icons'].any((field) => (verdict[field] as List?)?.isNotEmpty ?? false);

  Future<dynamic> _getLocation(Map<String, dynamic> params) async {
    // One-shot device GPS fix (SDK's `host.getLocation()`) — e.g. WEATHER
    // falling back to device location when there's no operation grid.
    // May prompt for location permission; null on any denial/failure.
    // Gated by the manifest's `requiresLocation` capability,
    // same allowlist shape as host.fetch's `domains`.
    final extensionKey = params['extensionKey'] as String?;
    if (!_service._location.allows(extensionKey)) {
      throw ExtensionHostException("getLocation blocked: extension '${extensionKey ?? 'unknown'}' does not declare requiresLocation");
    }
    final fix = await _service.location?.getCurrentPosition();
    if (fix == null) return null;
    return {'latitude': fix.latitude, 'longitude': fix.longitude, if (fix.accuracy.isFinite && fix.accuracy > 0) 'accuracyMeters': fix.accuracy};
  }

  Future<dynamic> _getVersionInfo() async {
    // Read-only build identity — no capability gate, unlike getLocation:
    // none of this is sensitive, same reasoning as getSettings.
    //
    // buildNumber is null on Dev, where kBuildNumber is the LAST RELEASE's
    // number rather than the running build's — the same suppression
    // views/version_label.dart and services/flags_service.dart apply, for
    // the same reason. Naming a build that isn't running is worse than
    // naming none: on Dev the SHA is the only true identity.
    return {
      'platform': platformName(),
      'edition': kEdition.name,
      'version': kPublicVersion,
      'versionName': kEditionVersionName,
      'buildNumber': kEdition == Edition.dev ? null : kBuildNumber,
      'gitSha': kGitSha,
    };
  }

  /// Where a call that names no extension is filed — the public `host.showForm`
  /// a bundle built with an SDK before 1.12.6 reaches, and any bundle still
  /// may: one dialog budget and one footer key shared by all of them, since
  /// the key such a call could claim is nobody's to verify.
  static const unattributedNamespace = 'extensions';

  Future<dynamic> _showForm(Map<String, dynamic> params) async {
    final formId = params['formId'] as String;
    final formDef = (params['form'] as Map).cast<String, dynamic>();
    final state = (params['state'] as Map? ?? const {}).cast<String, dynamic>();

    // The context is read when the form opens, which may be after a wait for
    // another extension's dialogs, not when it was asked for.
    return _service.dialogs.run(params['ns'] as String? ?? unattributedNamespace, () {
      final context = navigatorKey.currentContext;
      if (context == null) {
        throw StateError('No active navigation context found');
      }
      return showFormDialog(
        context,
        formDefinition: formDef,
        initialState: state,
        markdownImages: extensionImagesFor(_service, params['ns'] as String?),
        validator: (fieldKey, value, currentState) async {
          try {
            final res = await _service.host?.invoke(
              Hooks.formValidateField,
              key: formId,
              args: {'formId': formId, 'fieldKey': fieldKey, 'value': value, 'state': currentState},
            );
            return res as String?;
          } catch (e) {
            return t.extensionService.validationError(error: e);
          }
        },
        transformer: (fieldKey, value, currentState) async {
          try {
            final res = await _service.host?.invoke(
              Hooks.formTransformField,
              key: formId,
              args: {'formId': formId, 'fieldKey': fieldKey, 'value': value, 'state': currentState},
            );
            return res;
          } catch (_) {
            return value;
          }
        },
        onChange: (fieldKey, value, currentState) async {
          try {
            final res = await _service.host?.invoke(
              Hooks.formOnChangeField,
              key: formId,
              args: {'formId': formId, 'fieldKey': fieldKey, 'value': value, 'state': currentState},
            );
            if (res is Map) {
              return res.cast<String, dynamic>();
            }
            return null;
          } catch (_) {
            return null;
          }
        },
        developerMode: _service.settings?.developerMode ?? false,
      );
    });
  }

  /// `host.showPanel`: one of the caller's own panels in a pane over the view
  /// in front. Only while its `panel.onEvent` answers a click
  /// (`duringPanelEvent`, the kernel's stamp), as the operator asks: from a
  /// timer, a socket, a render or a gesture it would open over what the
  /// operator is doing with nothing on screen asking for it. A command opens
  /// one with its `showPanel` action.
  Map<String, dynamic> _showPanel(Map<String, dynamic> params) {
    final extensionKey = params['extensionKey'] as String?;
    if (params['duringPanelEvent'] != true) {
      throw ExtensionHostException("showPanel blocked: extension '${extensionKey ?? 'unknown'}' called it outside its panel's onEvent");
    }
    final key = params['panel'], title = params['title'];
    if (key is! String || (title != null && title is! String)) return {'accepted': false, 'reason': 'invalid'};
    final reason = _service.showPanel(extensionKey, key, title: title as String?);
    return reason == null ? {'accepted': true} : {'accepted': false, 'reason': reason};
  }

  /// A dialog is refused where there is no navigator to show it on, and the
  /// call answers once it is admitted — the dialog opens when the surface is
  /// free, which a hook awaiting the call could not wait for — while a status
  /// message goes to the footer under the extension's one [resultMessageKey],
  /// held to the footer's budgets like any other write to it.
  Future<dynamic> _showMessage(Map<String, dynamic> params) async {
    final ns = params['ns'] as String? ?? unattributedNamespace;
    final message = readResultMessage(params);
    if (message.dialog) {
      _statusBarBounded(params, textChars: statusBarMaxNoticeChars);
      if (navigatorKey.currentContext == null) throw StateError('No active navigation context found');
      _service.dialogs.show(
        ns,
        () => showExtensionMarkdownDialog(
          title: message.title,
          text: message.text,
          actions: message.actions,
          onOpenAccount: _service.accountOpenerFor(ns),
          images: extensionImagesFor(_service, ns),
        ),
      );
    } else {
      _statusBarBounded(params, textChars: statusBarMaxTextChars);
      _statusBarAdmitKey(ns, resultMessageKey(ns));
      writeResultMessage(ns, icon: message.icon, title: message.title, text: message.text);
    }
    return null;
  }

  /// The footer line [ns]'s status result messages share — a hook result's
  /// or a `showMessage` call's — held to the coalescing like its other
  /// writes, so one held for the flush never lands over a newer one.
  void writeResultMessage(String ns, {String? icon, String? title, required String text}) {
    final key = resultMessageKey(ns);
    _statusBarWrites.write(ns, key, () => _service.statusBar?.setMessage(key: key, icon: icon, title: title, text: text));
  }

  /// What one extension may put in the footer: at most this many keys at
  /// once — its messages, progress bars and notices together — every string
  /// of a call at most [statusBarMaxTextChars] long, a notice's markdown
  /// [statusBarMaxNoticeChars], and at most [statusBarMaxNoticesPerMinute]
  /// notices a minute, each of which rewrites the persisted history. The
  /// footer's own caps are shared by everyone (status_bar_service.dart), so
  /// one extension past them evicts the others' items.
  static const statusBarMaxKeys = 8, statusBarMaxTextChars = 1024, statusBarMaxNoticeChars = 16384, statusBarMaxNoticesPerMinute = 10;

  /// How often one extension's messages and progress reach the footer: a
  /// write lands at once when none of its landed within this long, else the
  /// latest under each key lands when the span ends. Every landing rebuilds
  /// the footer, which a download posting each chunk would otherwise rebuild
  /// as fast as the chunks come.
  static const statusBarCoalesce = Duration(milliseconds: 100);

  final Map<String, RateWindow> _noticesBy = {};

  final _statusBarWrites = _HeldWrites(statusBarCoalesce);

  Future<dynamic> _statusBarSetMessage(Map<String, dynamic> params) async {
    final ns = params['ns'] as String, key = _namespacedKey(params);
    _statusBarBounded(params, textChars: statusBarMaxTextChars);
    _statusBarAdmitKey(ns, key);
    final icon = params['icon'] as String?, title = params['title'] as String?, text = params['text'] as String?;
    _statusBarWrites.write(ns, key, () => _service.statusBar?.setMessage(key: key, icon: icon, title: title, text: text));
    return null;
  }

  Future<dynamic> _statusBarSetProgress(Map<String, dynamic> params) async {
    final ns = params['ns'] as String, key = _namespacedKey(params);
    _statusBarBounded(params, textChars: statusBarMaxTextChars);
    _statusBarAdmitKey(ns, key);
    final icon = params['icon'] as String?, title = params['title'] as String?, text = params['text'] as String?, value = (params['value'] as num?)?.toDouble();
    _statusBarWrites.write(ns, key, () => _service.statusBar?.setProgress(key: key, icon: icon, title: title, text: text, value: value));
    return null;
  }

  Future<dynamic> _statusBarClear(Map<String, dynamic> params) async {
    final key = _namespacedKey(params);
    // A write held for the flush would bring the item back.
    _statusBarWrites.forget(params['ns'] as String, key);
    _service.statusBar?.clear(key);
    return null;
  }

  Future<dynamic> _statusBarShowNotice(Map<String, dynamic> params) async {
    final ns = params['ns'] as String, key = _namespacedKey(params);
    _statusBarBounded(params, textChars: statusBarMaxNoticeChars);
    _statusBarAdmitKey(ns, key);
    final notices = _noticesBy[ns] ??= RateWindow(statusBarMaxNoticesPerMinute, const Duration(minutes: 1));
    if (!notices.admit()) {
      throw ExtensionHostException("statusBar refused: extension '$ns' has posted $statusBarMaxNoticesPerMinute notices in the last minute");
    }
    _service.statusBar?.showNotice(
      key: key,
      icon: params['icon'] as String?,
      title: params['title'] as String?,
      text: params['text'] as String? ?? '',
      actions: noticeActionsFromJson(params['actions'], onOpenAccount: _service.accountOpenerFor(ns), images: extensionImagesFor(_service, ns)),
      extensionKey: ns,
    );
    return null;
  }

  Future<dynamic> _statusBarDismissNotice(Map<String, dynamic> params) async {
    _service.statusBar?.dismissNotice(_namespacedKey(params));
    return null;
  }

  /// Every string [params] carries, its actions' included, at most
  /// [statusBarMaxTextChars] long — `text` [textChars]: a notice's markdown,
  /// and its dialog actions', may run longer than a footer line, and an FYI
  /// message's must stay shorter than one. [surface] names the refuser.
  void _statusBarBounded(Map<String, dynamic> params, {required int textChars, String surface = 'statusBar'}) {
    void check(String field, Object? value) {
      final max = field == 'text' ? textChars : statusBarMaxTextChars;
      if (value is String && value.length > max) throw ExtensionHostException("$surface refused: '$field' is ${value.length} characters, more than $max");
      if (value is Map) {
        for (final MapEntry(:key, :value) in value.entries) {
          check('$key', value);
        }
      }
      if (value is List) {
        for (final item in value) {
          check(field, item);
        }
      }
    }

    params.forEach(check);
  }

  /// The keys [ns] holds in the footer — its items, its active notices and
  /// the writes held for its next flush — read from the footer itself, so
  /// what it dismisses on its own, or a restart's sweep, is counted gone.
  Set<String> _statusBarKeysOf(String ns) {
    final prefix = '$ns:', statusBar = _service.statusBar;
    return {
      if (statusBar != null) ...[
        for (final item in statusBar.items)
          if (item.key.startsWith(prefix)) item.key,
        for (final notice in statusBar.activeNotices)
          if (notice.key.startsWith(prefix)) notice.key,
      ],
      ..._statusBarWrites.heldKeys(ns),
    };
  }

  /// Refuses a key that would be [ns]'s ninth; one it holds is its to rewrite.
  void _statusBarAdmitKey(String ns, String key) {
    final held = _statusBarKeysOf(ns);
    if (!held.contains(key) && held.length >= statusBarMaxKeys) {
      throw ExtensionHostException("statusBar refused: extension '$ns' already holds $statusBarMaxKeys keys in the footer");
    }
  }

  /// Forgets the writes held for [namespaces], whose extensions are being
  /// replaced: landed after the restart's sweep, one would put the old
  /// generation's progress bar or message back with nobody to finish it.
  void dropHeld(Iterable<String> namespaces) {
    _statusBarWrites.drop(namespaces);
    _fyiWrites.drop(namespaces);
  }

  // --- The FYI line (docs/design/logging-fields.md § The FYI area) ---

  /// What one extension may put on the FYI line: at most [fyiMaxKeys]
  /// messages at once, `text` one line of at most [fyiMaxTextChars], every
  /// other string — the action's included — [statusBarMaxTextChars], an
  /// expiry of at most [fyiMaxExpiry]. The line is shared with the app's own
  /// posters and has room for a few words each; past these an extension
  /// would crowd the keyer line and the No Band pill out. Its posts reach the
  /// line as the footer's writes do, the latest under each key once a
  /// [fyiCoalesce]: a meter may post every reading, and the line, read under
  /// the call, changes no faster than once a second for any one extension.
  /// A clear lands at once — a message never outlives its poster taking it
  /// down.
  static const fyiMaxKeys = 4, fyiMaxTextChars = 256, fyiMaxExpiry = Duration(days: 1);
  static const fyiCoalesce = Duration(seconds: 1);

  /// What ends a line: a newline, a carriage return, or Unicode's line and
  /// paragraph separators, which a check for `\n` alone lets through.
  static final _lineBreak = RegExp(r'[\n\r\u2028\u2029]');

  final _fyiWrites = _HeldWrites(fyiCoalesce);

  Future<dynamic> _fyiPost(Map<String, dynamic> params) async {
    final ns = params['ns'] as String, key = FyiService.extensionKey(ns, params['key'] as String);
    _statusBarBounded({...params}..remove('action'), textChars: fyiMaxTextChars, surface: 'fyi');
    if (params['action'] case final Map<dynamic, dynamic> action) {
      _statusBarBounded(action.cast<String, dynamic>(), textChars: statusBarMaxTextChars, surface: 'fyi');
    }
    // Read whole before the budget is consulted: a malformed post from an
    // extension at its cap is refused for what is wrong with it, not for the cap.
    final message = _fyiMessage(key, params);
    final held = _fyiKeysOf(ns);
    if (!held.contains(key) && held.length >= fyiMaxKeys) {
      throw ExtensionHostException("fyi refused: extension '$ns' already holds $fyiMaxKeys messages on the FYI line");
    }
    _fyiWrites.write(ns, key, () => _service.fyi?.post(message));
    return null;
  }

  Future<dynamic> _fyiClear(Map<String, dynamic> params) async {
    final ns = params['ns'] as String, key = FyiService.extensionKey(ns, params['key'] as String);
    // A post held for the flush would bring the message back.
    _fyiWrites.forget(ns, key);
    _service.fyi?.clear(key);
    return null;
  }

  /// The keys [ns] holds on the line — its messages and the posts held for
  /// its next flush — read from the area itself, so one that expired, or
  /// that the operator dismissed, is counted gone.
  Set<String> _fyiKeysOf(String ns) {
    final prefix = FyiService.extensionPrefix(ns), fyi = _service.fyi;
    return {
      if (fyi != null)
        for (final message in fyi.messages)
          if (message.key.startsWith(prefix)) message.key,
      ..._fyiWrites.heldKeys(ns),
    };
  }

  /// The message a `fyiPost` call describes, every field read here, at the
  /// call. Dismissible whatever the call says: the operator has the last
  /// word over an extension's message, and the area's cooldown keeps a
  /// re-post from nagging.
  FyiMessage _fyiMessage(String key, Map<String, dynamic> params) {
    final category = FyiCategory.values.asNameMap()[params['category']];
    if (category == null) throw ExtensionHostException("fyi refused: 'category' must be alert, warning, operational or info");
    final priority = params['priority'] == null ? FyiPriority.normal : FyiPriority.values.asNameMap()[params['priority']];
    if (priority == null) throw ExtensionHostException("fyi refused: 'priority' must be high, normal or low");
    final text = params['text'] as String;
    if (text.contains(_lineBreak)) throw ExtensionHostException("fyi refused: 'text' is one line");
    final radio = params['radio'] as String?;
    if (radio != null && radio != 'A' && radio != 'B') throw ExtensionHostException("fyi refused: 'radio' must be A or B");
    final expiresInSeconds = params['expiresInSeconds'] as num?;
    if (expiresInSeconds != null && (expiresInSeconds < 1 || expiresInSeconds > fyiMaxExpiry.inSeconds)) {
      throw ExtensionHostException("fyi refused: 'expiresInSeconds' must be 1 to ${fyiMaxExpiry.inSeconds}");
    }
    final action = params['action'];
    final onTap = action == null
        ? null
        : declarativeActionHandler(
            (action as Map<dynamic, dynamic>).cast<String, dynamic>(),
            onOpenAccount: _service.accountOpenerFor(params['ns'] as String?),
            images: extensionImagesFor(_service, params['ns'] as String?),
          );
    if (action != null && onTap == null) throw ExtensionHostException("fyi refused: 'action' is not a link, dialog or account action");
    return FyiMessage(
      key: key,
      category: category,
      priority: priority,
      icon: resolveIconName(params['icon'] as String?),
      iconColor: _fyiColor(params, 'iconColor'),
      text: text,
      textColor: _fyiColor(params, 'textColor'),
      radio: radio,
      onTap: onTap,
      expiresIn: expiresInSeconds == null ? null : Duration(seconds: expiresInSeconds.toInt()),
    );
  }

  /// A colour as extensions write one ([parseExtensionColor]), kept as
  /// written for the line to read in its own theme, and judged against the
  /// built-in one: a name is a token in every theme or in none.
  String? _fyiColor(Map<String, dynamic> params, String field) {
    final raw = params[field];
    if (raw is String? && (raw == null || parseExtensionColor(raw, tokens: HaloTokens.light) != null)) return raw;
    throw ExtensionHostException("fyi refused: '$field' ('$raw') is not a #RRGGBB or #AARRGGBB colour, or a theme token's name");
  }

  /// Extension-supplied keys are prefixed with the calling extension's key so
  /// one extension's status bar items/notices can never collide with — or be
  /// cleared/dismissed by — another's. Same `ns` convention as `kvGet`/`kvSet`.
  String _namespacedKey(Map<String, dynamic> params) {
    final ns = params['ns'] as String;
    final key = params['key'] as String;
    return '$ns:$key';
  }
}

/// One extension's writes to a surface, coalesced: a write lands at once
/// when none of that extension's landed within [span], else the latest under
/// each key lands when the span ends. A write reads nothing of the call that
/// asked for it: a malformed call fails at the call, where its params are
/// read, not in a flush timer nobody awaits.
class _HeldWrites {
  _HeldWrites(this.span);

  final Duration span;

  /// Each extension's writes held for its next flush, by key — present, empty
  /// or not, while a flush is scheduled.
  final Map<String, Map<String, void Function()>> _held = {};
  final Map<String, Timer> _flush = {};

  /// The keys [ns] has writes held under.
  Iterable<String> heldKeys(String ns) => _held[ns]?.keys ?? const [];

  void write(String ns, String key, void Function() write) {
    final held = _held[ns];
    if (held != null) {
      held[key] = write;
      return;
    }
    write();
    _held[ns] = {};
    _flush[ns] = Timer(span, () => _flushHeld(ns));
  }

  /// Lands what [ns] held, and holds the span open after a flush that landed
  /// anything: a storm lands once a span, not twice at a span's edges.
  void _flushHeld(String ns) {
    final held = _held.remove(ns);
    _flush.remove(ns);
    if (held == null || held.isEmpty) return;
    for (final write in held.values) {
      write();
    }
    _held[ns] = {};
    _flush[ns] = Timer(span, () => _flushHeld(ns));
  }

  /// Forgets the write held under [key], which [ns] has just taken down.
  void forget(String ns, String key) => _held[ns]?.remove(key);

  /// Forgets everything held for [namespaces], whose extensions are gone.
  void drop(Iterable<String> namespaces) {
    for (final ns in namespaces) {
      _held.remove(ns);
      _flush.remove(ns)?.cancel();
    }
  }
}
