// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What a kiosk keeps in the preferences while it runs, so that the launch
// after the app is closed gives the owner their settings back
// (docs/design/kiosk.md § Closing the app).

import 'dart:convert';

import 'package:halo_core/halo_core.dart' show Operation, asQsonString, ownOperatorCallKey;
import 'package:shared_preferences/shared_preferences.dart';

import '../error_reporting_service.dart';
import '../manual_time_settings.dart' show manualTimeKey;
import '../settings_service.dart';
import 'kiosk_settings_snapshot.dart';

/// What this device alone keeps of an operation and a kiosk's visitor can
/// change, as the owner had it.
class OwnLocalData {
  const OwnLocalData({required this._operatorCall, required this._manualTimeMillis});

  factory OwnLocalData.of(Operation operation) =>
      OwnLocalData(operatorCall: asQsonString(operation.localData[ownOperatorCallKey]), manualTimeMillis: _millis(operation.localData[manualTimeKey]));

  factory OwnLocalData.fromJson(Map<String, dynamic> json) =>
      OwnLocalData(operatorCall: asQsonString(json[_operatorCallKey]), manualTimeMillis: _millis(json[_manualTimeKey]));

  static const _operatorCallKey = 'ownOperatorCall';
  static const _manualTimeKey = 'ownManualTimeMillis';

  final String? _operatorCall;
  final int? _manualTimeMillis;

  /// This device's word on who is at its key, as the operation holds it.
  Map<String, dynamic> get operatorCall => {ownOperatorCallKey: _operatorCall};

  /// The time new contacts are logged at while it is set by hand.
  Map<String, dynamic> get time => {manualTimeKey: _manualTimeMillis};

  Map<String, dynamic> toJson() => {_operatorCallKey: ?_operatorCall, _manualTimeKey: ?_manualTimeMillis};

  static int? _millis(Object? value) => value is int ? value : null;
}

/// What is left to do for a kiosk the app was closed in: what this device
/// alone keeps of [operationUuid], which needs the log open, and whether the
/// settings did go back. [operationUuid] is null when what was kept cannot be
/// read.
typedef ClosedKiosk = ({String? operationUuid, OwnLocalData own, bool settingsBack});

abstract final class StoredKiosk {
  static const prefsKey = 'kioskMode';

  static const _operation = 'operation';
  static const _settings = 'settings';
  static const _settingsBack = 'settingsBack';

  /// Throws when the device would not keep it.
  static Future<void> write(
    SharedPreferences prefs, {
    required String operationUuid,
    required OwnLocalData own,
    required KioskSettingsSnapshot snapshot,
  }) async {
    final json = jsonEncode({_operation: operationUuid, ...own.toJson(), _settings: snapshot.toJson()});
    if (!await prefs.setString(prefsKey, json)) throw StateError('the kiosk could not be stored');
  }

  /// Throws when the device would not forget it.
  static Future<void> remove(SharedPreferences prefs) async {
    if (!await prefs.remove(prefsKey)) throw StateError('the stored kiosk was not removed');
  }

  /// Null when the app was not closed in a kiosk.
  static ClosedKiosk? read(SettingsService settings) {
    if (!settings.prefs.containsKey(prefsKey)) return null;
    final json = settings.jsonMapPref(prefsKey);
    return (operationUuid: asQsonString(json[_operation]), own: OwnLocalData.fromJson(json), settingsBack: json[_settingsBack] == true);
  }

  /// Puts the owner's settings back if the app was closed in a kiosk. Part of
  /// loading them, so nothing in this launch reads a visitor's. Never throws:
  /// a start does not wait on it going well, and [read] says how it went.
  static Future<void> restoreSettings(SettingsService settings) async {
    if (!settings.prefs.containsKey(prefsKey)) return;
    final json = settings.jsonMapPref(prefsKey);
    // Done by a launch that did not get as far as the log, and the copy gone
    // with it: tried again, it would read as settings that did not go back.
    if (json.containsKey(_settingsBack)) return;
    try {
      var back = false;
      try {
        // An empty copy would take every setting away.
        if (json[_settings] is! Map) throw StateError('the settings from before the kiosk could not be read');
        await restore(settings, KioskSettingsSnapshot.fromJson(json[_settings]), ago: Duration.zero);
        back = true;
      } finally {
        await settings.prefs.setString(prefsKey, jsonEncode({...json, _settingsBack: back}..remove(_settings)));
      }
    } catch (error, stack) {
      ErrorReportingService.report(error, stack, context: 'kiosk:restore');
    }
  }

  /// Writes [snapshot] back and has [settings] read it. [ago] is how long the
  /// app has run since it was taken: zero after the app was closed, when
  /// nothing says how long it was.
  static Future<void> restore(SettingsService settings, KioskSettingsSnapshot snapshot, {required Duration ago}) async {
    final adding = settings.inboundAdding;
    try {
      await snapshot.restore(settings.prefs);
    } finally {
      // Whatever did go back is read again, whether or not all of it did.
      await settings.reload();
      await settings.catchUpInboundAdding(adding, ago: ago);
    }
  }
}
