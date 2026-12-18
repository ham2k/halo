// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The host calls on the contact the operator is composing: changing it,
// logging it, reading it — each in a logging set an extension may name, `A`
// or SO2R's `B`, or the set the keyboard is in.

part of 'extension_service.dart';

extension _DraftHostCalls on _ExtensionHostCalls {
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
    if (replace) _ExtensionHostCalls._needsCall('updateDraft', patch, 'a replacement');
    final set = _setOf('updateDraft', params);
    final operationUuid = params['operationUuid'] is String ? params['operationUuid'] as String : null;
    return {'accepted': _service.onUpdateDraft?.call(_ExtensionHostCalls._gridClearsCoordinate(patch), operationUuid, replace: replace, set: set) ?? false};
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
    _ExtensionHostCalls._needsCall('logQso', qso, 'a contact');
    if (qso['startAtMillis'] == null) qso = {...qso, 'startAtMillis': nowMillis()};
    // Logged on its own, it is the extension's (docs/design/data-model.md);
    // one the logging fields log is the operator's, as their Log button's.
    qso = {
      ...qso,
      qsoHistoryKey: [QsoChangeSource.extension(extensionKey).pendingOrigin()],
    };
    final set = _setOf('logQso', params);
    final operationUuid = params['operationUuid'] is String ? params['operationUuid'] as String : null;
    final log = _service.onLogQso;
    return {'logged': log != null && await log(_ExtensionHostCalls._gridClearsCoordinate(qso), operationUuid, set: set)};
  }

  /// Backs `host.getDraft`: a logging set's new contact as it stands, for
  /// an extension to read what the operator has typed. Null with no such
  /// operation in front, a logged contact open for editing, or no such set.
  Future<dynamic> _getDraft(Map<String, dynamic> params) async {
    final set = _setOf('getDraft', params);
    final operationUuid = params['operationUuid'] is String ? params['operationUuid'] as String : null;
    final draft = _service.onReadDraft?.call(operationUuid, set);
    return draft == null ? null : {'set': draft.set, 'qso': draft.qso};
  }

  /// The logging set [call]'s `set` names: null for the one the keyboard is
  /// in, else `A` or `B`. Anything else is a mistake to name at the call,
  /// not a set that is missing.
  String? _setOf(String call, Map<String, dynamic> params) => switch (params['set']) {
    null => null,
    final String set when set == 'A' || set == 'B' => set,
    final other => throw FormatException('$call: `set` must be "A" or "B", got $other'),
  };
}
