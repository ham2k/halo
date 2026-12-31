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
  /// write to the log or its operation, `requiresLogWrite`, but for an `addQso`
  /// that only adds a note ([_isNote]); the ones that spot in the operator's
  /// name, `requiresClusterSpot`; and [_openActions], which any command may
  /// carry. `setCallField` is one of those, though it changes the contact:
  /// extensions that turn what was typed into a call declare nothing, and the
  /// operator still has to log it. An action not listed here runs only for the
  /// app's own extensions: the developer's, the app's own upkeep (UPDATE,
  /// PURGETESTS), DIAGINFO's report, Wrapped, and JOIN, which sends the
  /// operator's call to whoever holds a code.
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
  static const _openActions = {'setCallField', 'findInLog', 'navigate', 'openSettings', 'syncAll', 'showPanel', 'showFullSize'};
  static const _listedActions = {..._settingsActions, ..._radioActions, ..._draftActions, ..._logActions, ..._spotActions, ..._openActions};

  /// The developer's actions and the app's own upkeep, for kiosk mode, which
  /// refuses them from the app's own extensions too.
  static const _developerActions = {
    'reloadDataFiles',
    'updateDataFiles',
    'updateApp',
    'updateExtensions',
    'joinSharedOperation',
    'devNotice',
    'devStatus',
    'devFyi',
    'devSuggest',
    'devProgress',
    'devHammer',
    'devSplash',
    'devOnboard',
    'devTester',
    'devTimeTravel',
    'devPopup',
    'devSentry',
    'devBench',
    'devLogCat',
    'devLatency',
    'devMapInfo',
    'devIdle',
    'devReview',
    'diagInfo',
    'wrapped',
  };

  /// What no command does in kiosk mode, whoever's it is (docs/design/
  /// kiosk.md): leave the operation, run it, or change the app. An opted-in
  /// hook vouches for its commands; this is for one that vouched too freely.
  static const _kioskRefusedActions = {'navigate', 'openSettings', 'toggleExperiment', 'markSegment', 'syncAll', 'purgeTests', ..._developerActions};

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
          if (command is Map)
            for (final MapEntry(:key, :value) in command.entries)
              if (key is String && !(key == 'addQso' && _isNote(value))) key,
    };
    String? refusal;
    if (inKioskMode && (actions.any(_kioskRefusedActions.contains) || _leavesKiosk(interpretation['commands']))) {
      refusal = t.kiosk.commandNotAvailable;
    } else if (actions.any(_settingsActions.contains) && !settingsGrant.allows(extensionKey)) {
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
      if (commands is List) 'commands': _stampedActions(commands, extensionKey),
    };
  }

  /// Whether the row an `addQso` adds is a note or a to-do on the timeline,
  /// which any command may leave: it is no contact, and unlike a `start` or a
  /// `break` it changes nothing about the operation.
  static bool _isNote(Object? row) {
    if (row is! Map || row['band'] != 'event') return false;
    final event = row['event'];
    return event is Map && eventKindIsNote(asQsonString(event['event']));
  }

  /// Whether [commands] move this device to another position of the
  /// operation, or turn developer mode on: fields of actions a kiosk allows.
  static bool _leavesKiosk(Object? commands) =>
      commands is List &&
      commands.whereType<Map<dynamic, dynamic>>().any((command) {
        final operation = command['updateOperation'];
        final settings = command['updateSettings'];
        return (operation is Map && operation.keys.any((key) => key != 'operatorCall')) || (settings is Map && settings.containsKey('developerMode'));
      });

  /// [commands] with each contact an `addQso` adds naming [extensionKey] as
  /// its origin (docs/design/data-model.md § A contact's history), in place
  /// of any history the action carried, and an `updateQso` carrying none:
  /// where a contact came from is the app's to say, never the extension's.
  /// `add` stamps it. Timeline markers keep no history. A `showPanel` or
  /// `showFullSize` names [extensionKey] as whose panel it is, in place of
  /// any it claims: an extension opens only its own.
  /// Each action is cleaned on its own: one map may name several.
  static List<dynamic> _stampedActions(List<dynamic> commands, String? extensionKey) => [
    for (final command in commands)
      if (command is Map)
        {
          for (final MapEntry(:key, :value) in command.entries)
            key: switch ((key, value)) {
              ('addQso', final Map<dynamic, dynamic> qso) => _originated(qso.cast<String, dynamic>(), extensionKey),
              ('updateQso', final Map<dynamic, dynamic> qso) => _withoutHistory(qso.cast<String, dynamic>()),
              ('showPanel' || 'showFullSize', final Map<dynamic, dynamic> panel) => {...panel.cast<String, dynamic>(), 'extensionKey': extensionKey},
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

  /// The bundle whose hooks are asked about the text of a command-dialog row
  /// that [extensionKey] offered, or null for the app's own rows, which any
  /// hook may answer as it may what is typed. The bundle and not the
  /// extension, because the grants an answer runs under are the bundle's. A
  /// missing key is an owner no hook has, never the app.
  String? _rowOwner(String? extensionKey) {
    final (info, _) = _commandSource(extensionKey);
    return (info?.core ?? false) ? null : info?.key ?? extensionKey ?? '';
  }

  /// [row] of the command dialog with [_rowOwner] as its `offeredBy`, and with
  /// none when it is the app's own. [extensionKey] is the kernel's record of
  /// whose hook listed it; the row's own word goes, as one that could leave
  /// this out would have its text run as the app's.
  @override
  Map<String, dynamic> _signed(Map<String, dynamic> row, String? extensionKey) => {
    for (final MapEntry(:key, :value) in row.entries)
      if (key != 'offeredBy') key: value,
    'offeredBy': ?_rowOwner(extensionKey),
  };

  /// [interpretCommand] for text that a row of [offeredBy]'s ([_signed]) put
  /// in the command dialog's field: asked of that bundle's own hooks and of no
  /// other's. An answer runs under the grants of whoever gave it, so a word of
  /// the app's in such a row would otherwise be the row's extension acting
  /// with the app's.
  Future<Map<String, dynamic>?> interpretOfferedCommand(String offeredBy, String input, {Map<String, dynamic>? operation, bool execute = false}) =>
      _interpret(input, operation, null, execute, offeredBy);

  /// The loaded extension behind [extensionKey] — the bundle, for a
  /// sub-extension it defines — and the name to show for it.
  (ExtensionInfo?, String) _commandSource(String? extensionKey) {
    final owner = CapabilityGrant.among(availableExtensions, (_) => false).ownerOf(extensionKey);
    final info = owner == null ? null : extensionInfo(owner);
    return (info, info?.nameFor(LocaleSettings.currentLocale.languageCode) ?? extensionKey ?? '?');
  }

  /// The line the app writes over a dialog or a notice of [extensionKey]'s,
  /// for the caller of a host call or the poster of a notice: never for a
  /// surface of the app's own, which names no extension at all.
  ///
  /// Null for an extension the app ships, whose words are the app's. One the
  /// app cannot name is still said to be an extension: a key no loaded bundle
  /// owns, or no key at all, and a silence there would be the way to put up a
  /// dialog that reads as the app's.
  ///
  /// The name in it is the extension's own text inside the app's line, so it
  /// is held to one line and [_originNameMaxChars]: a name that is a sentence
  /// would otherwise be the line.
  String? originLineFor(String? extensionKey) {
    final (info, name) = _commandSource(extensionKey);
    if (info == null) return t.extensionService.shownByUnnamed;
    if (info.core) return null;
    final words = name.replaceAll(_whitespace, ' ').trim();
    if (words.isEmpty) return t.extensionService.shownBy(name: info.key);
    return t.extensionService.shownBy(
      name: words.runes.length > _originNameMaxChars ? '${String.fromCharCodes(words.runes.take(_originNameMaxChars))}…' : words,
    );
  }

  static const _originNameMaxChars = 48;
  static final _whitespace = RegExp(r'\s+');

  /// Whether the extension behind [extensionKey] may read [input] as a
  /// command of its own. A hook chooses what it matches, and Enter runs a
  /// command in place of logging, so a callsign is only ever a contact or a
  /// command of the app's own. Text that a row of [offeredBy]'s typed is only
  /// ever a command of that bundle's.
  @override
  bool _mayInterpret(String input, String? extensionKey, String? offeredBy) =>
      (offeredBy == null || _rowOwner(extensionKey) == offeredBy) && (!_isForTheLog(input) || (_commandSource(extensionKey).$1?.core ?? false));

  /// [ExtensionHost.interpretationUpdates], less those for a callsign. The
  /// runtime does not say whose an update is, and none of the app's own
  /// commands reads a callsign and answers later.
  static bool _isCommandUpdate(Map<String, dynamic> update) => !_isForTheLog(update['input'] as String);

  static bool _isForTheLog(String input) => CallFieldText(input, cursor: -1, stacking: true).isForTheLog;

  String _describedBy(String describe, ExtensionInfo? info, String name) =>
      info != null && !info.core ? t.extensionService.commandDescribeBy(describe: describe, extension: name) : describe;
}
