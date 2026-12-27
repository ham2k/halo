// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What a command's actions need of the extension whose hook answered — the
// operator's consent, as the host call that does the same needs it, or the
// app's own authorship — and whose name a command from an extension that is
// not the app's own is shown under.

part of 'extension_service.dart';

/// On the hook API, whose `interpretCommand` and command catalog hand it
/// every answer a `command` hook gives.
mixin _ExtensionCommandGate on _ExtensionHookApi {
  // Owned by the class or by another part of this library.
  ExtensionInfo? extensionInfo(String key);
  RadioHostCalls get radioCalls;

  /// The actions that write a setting, which need `requiresSettingsWrite`;
  /// the ones that drive the radio, which need `requiresRadioWrite`; the ones
  /// that change the contact being logged, `requiresDraftWrite`; the ones that
  /// write to the log or its operation, `requiresLogWrite`; the ones that spot
  /// in the operator's name, `requiresClusterSpot`; and [_openActions], which
  /// any command may carry. `setCallField` is one of those, though it changes
  /// the contact: extensions that turn what was typed into a call declare
  /// nothing, and the operator still has to log it. An action not listed here
  /// runs only for the app's own extensions: the developer's, the app's own
  /// upkeep (UPDATE, PURGETESTS), DIAGINFO's report, Wrapped, and JOIN, which
  /// sends the operator's call to whoever holds a code.
  static const _settingsActions = {
    'updateSetting',
    'updateSettings',
    'toggleExperiment',
    'setEnterSends',
    'setOpStyle',
    'setKeyerSpeed',
    'showKeyer',
    'setAudioMuted',
  };
  static const _radioActions = {'setVfo', 'setPower', 'swapRadios', 'setAntenna'};
  static const _draftActions = {'updateQso', 'setTime'};
  static const _logActions = {'addQso', 'updateOperation', 'markSegment'};
  static const _spotActions = {'sendSpots', 'autoRespot'};
  static const _openActions = {'setCallField', 'findInLog', 'navigate', 'openSettings', 'syncAll'};
  static const _listedActions = {..._settingsActions, ..._radioActions, ..._draftActions, ..._logActions, ..._spotActions, ..._openActions};

  /// [interpretation] as the app runs it: stamped with the extension the
  /// kernel says answered, refused outright when it carries an action that
  /// extension may not run (an error in place of the hook's own preview and
  /// confirmation, so nothing reads as done), and, for an extension that is
  /// not the app's own, described under its name. A missing key is no
  /// extension at all, and is refused the same way. A grant belongs to the
  /// bundle and to the sub-extensions it defines under its own key, resolved
  /// the way every other grant is.
  @override
  Map<String, dynamic> _attributedCommand(Map<String, dynamic> interpretation, String? extensionKey) {
    final settingsGrant = CapabilityGrant.among(availableExtensions, (info) => info.requiresSettingsWrite);
    final (info, name) = _commandSource(extensionKey);
    // The app's own need not declare the three below: `requiresClusterSpot`
    // alone would put the cluster's section in everyone's Settings.
    final own = info?.core ?? false;
    bool granted(bool Function(ExtensionInfo info) declares) => own || CapabilityGrant.among(availableExtensions, declares).allows(extensionKey);
    final actions = <String>{
      if (interpretation['commands'] case final List<dynamic> commands)
        for (final command in commands)
          if (command is Map) ...command.keys.whereType<String>(),
    };
    String? refusal;
    if (actions.any(_settingsActions.contains) && !settingsGrant.allows(extensionKey)) {
      refusal = t.extensionService.commandMayNotChangeSettings(name: name);
    } else if (actions.any(_radioActions.contains) && !radioCalls.canWrite(extensionKey)) {
      refusal = t.extensionService.commandMayNotControlRadio(name: name);
    } else if (actions.any(_draftActions.contains) && !granted((info) => info.requiresDraftWrite)) {
      refusal = t.extensionService.commandMayNotChangeDraft(name: name);
    } else if (actions.any(_logActions.contains) && !granted((info) => info.requiresLogWrite)) {
      refusal = t.extensionService.commandMayNotWriteLog(name: name);
    } else if (actions.any(_spotActions.contains) && !granted((info) => info.requiresClusterSpot || info.requiresClusterCommand)) {
      refusal = t.extensionService.commandMayNotSpot(name: name);
    } else if (!own && !_listedActions.containsAll(actions)) {
      refusal = t.extensionService.commandDeveloperOnly(name: name);
    }
    if (refusal != null) {
      debugPrint('[extensions] command from $name refused: $refusal');
      return {'error': refusal, 'extensionKey': ?extensionKey};
    }
    final describe = interpretation['describe'];
    final commands = interpretation['commands'];
    return {
      ...interpretation,
      'extensionKey': ?extensionKey,
      if (describe is String && describe.isNotEmpty) 'describe': _describedBy(describe, info, name),
      if (commands is List) 'commands': _withAddedQsoOrigins(commands, extensionKey),
    };
  }

  /// [commands] with each contact an `addQso` adds naming [extensionKey] as
  /// its origin (docs/design/data-model.md § A contact's history), in place
  /// of any history the action carried, and an `updateQso` carrying none:
  /// where a contact came from is the app's to say, never the extension's.
  /// `add` stamps it. Timeline markers keep no history.
  /// Each action is cleaned on its own: one map may name several.
  static List<dynamic> _withAddedQsoOrigins(List<dynamic> commands, String? extensionKey) => [
    for (final command in commands)
      if (command is Map)
        {
          for (final MapEntry(:key, :value) in command.entries)
            key: switch ((key, value)) {
              ('addQso', final Map<dynamic, dynamic> qso) => _originated(qso.cast<String, dynamic>(), extensionKey),
              ('updateQso', final Map<dynamic, dynamic> qso) => _withoutHistory(qso.cast<String, dynamic>()),
              _ => value,
            },
        }
      else
        command,
  ];

  static Map<String, dynamic> _originated(Map<String, dynamic> qso, String? extensionKey) => {
    ..._withoutHistory(qso),
    if (qso['band'] != 'event') qsoHistoryKey: [QsoChangeSource.extension(extensionKey).pendingOrigin()],
  };

  static Map<String, dynamic> _withoutHistory(Map<String, dynamic> qso) => {
    for (final entry in qso.entries)
      if (entry.key != qsoHistoryKey) entry.key: entry.value,
  };

  /// [describe] under the name of the extension behind [extensionKey] when
  /// that is not the app's own; the app's own words stay as they are.
  @override
  String _describedByOwner(String describe, String? extensionKey) {
    final (info, name) = _commandSource(extensionKey);
    return _describedBy(describe, info, name);
  }

  /// The loaded extension behind [extensionKey] — the bundle, for a
  /// sub-extension it defines — and the name to show for it.
  (ExtensionInfo?, String) _commandSource(String? extensionKey) {
    final owner = CapabilityGrant.among(availableExtensions, (_) => false).ownerOf(extensionKey);
    final info = owner == null ? null : extensionInfo(owner);
    return (info, info?.nameFor(LocaleSettings.currentLocale.languageCode) ?? extensionKey ?? '?');
  }

  String _describedBy(String describe, ExtensionInfo? info, String name) =>
      info != null && !info.core ? t.extensionService.commandDescribeBy(describe: describe, extension: name) : describe;
}
