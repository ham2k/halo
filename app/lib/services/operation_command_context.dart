// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:halo_widgets/halo_widgets.dart' show CommandActionsDispatcher;

import '../settings/settings_registry.dart' show SettingsGroup;
import 'chase_station.dart' show chasingStandInUuid;

/// One open Operation View's contribution to the ⌘K dialog's context — see
/// `HaLoServices.openOperationContext` — or the Chasing view's, which stands
/// in for an operation while it is on screen (`HaLoServices.showChasingContext`).
class OperationCommandContext {
  OperationCommandContext(this.uuid) : chasing = false;

  OperationCommandContext.forChasing() : uuid = chasingStandInUuid, chasing = true;

  final String uuid;

  /// The Chasing view's entry: [uuid] is its stand-in's, which no operation
  /// has, so nothing that needs a real operation — sync, peer sharing, the
  /// list of open operations — counts it.
  final bool chasing;

  /// The operation QSON with `uuid` folded in, once it has loaded.
  Map<String, dynamic>? operation;

  /// Who is operating it from this device (`operatorCallFor`), which the
  /// QSON alone cannot say: a multi-op position lives in `localData`.
  String? operatorCall;

  /// This operation's logging panel dispatcher, while one is mounted.
  CommandActionsDispatcher? dispatch;

  /// The SO2R set, `A` or `B`, the keyboard was last in on this view's
  /// logging panel: the operator's radio while this view is in front
  /// (HaLoServices.noteOperatorSetFor).
  String operatorSet = 'A';

  /// Puts a QSON-shaped suggestion into this operation's logging fields — the
  /// same prefill a tapped spot performs (`OperationView`'s `_suggestQso`).
  ///
  /// Here rather than as a [CommandActionsDispatcher] action because a
  /// suggestion is not a command: it arrives from outside the operation
  /// entirely (a `/qso` deep link), carries refs and radio state together, and
  /// must reach the view even when no logging panel is mounted to dispatch
  /// through — which is exactly when [dispatch] is null.
  void Function(Map<String, dynamic> qso)? suggestQso;

  /// The same prefill as a spot tapped in the Spots Panel, for a spot shown
  /// elsewhere — an extension's band map (`host.suggestQso`). Unlike
  /// [suggestQso] its frequency is where the station was spotted, not where
  /// the radio is, so the zero-beat offset applies as it does to a tap.
  void Function(Map<String, dynamic> qso)? suggestSpot;

  /// An extension's change to the QSO being composed (`host.updateDraft`):
  /// laid over it, or with [replace] in place of it, as a new contact; in
  /// the logging set `set` names, or the one the keyboard is in. False when
  /// there is no draft to change — an existing QSO is open for editing in
  /// its place, or the panel has no such set.
  bool Function(Map<String, dynamic> patch, {required bool replace, String? set})? updateDraft;

  /// Logs a contact an extension made (`host.logQso`): through the logging
  /// fields while they hold it — `set`'s only, when named — so what the
  /// operator added goes in too, and on its own otherwise. Whether a
  /// contact was written.
  Future<bool> Function(Map<String, dynamic> qso, {String? set})? logQso;

  /// A logging set's new contact (`host.getDraft`): `set`'s, or the one the
  /// keyboard is in. Null while an existing QSO is open for editing, or when
  /// the panel has no such set.
  ({String set, Map<String, dynamic>? qso})? Function(String? set)? readDraft;

  /// An extension's candidate contacts, by key, judged against this
  /// operation's log as the logging fields judge the one being typed
  /// (`ctx.scoreCandidates`): each key's notices, alerts and icons, absent
  /// where no scorer had anything to say. Null when nothing ran — always in
  /// Chasing, whose spots are judged by its goals rather than by scorers.
  Future<Map<String, Map<String, dynamic>>?> Function(Map<String, Map<String, dynamic>> candidates)? scoreCandidates;

  /// The exchange fields this operation's logging row draws for `qso`
  /// (`ctx.getExchangeFields`): the `text`, `options` and `serial` controls
  /// of the activities it runs, in the order they are sent. Null when the
  /// operation has not loaded.
  Future<List<Map<String, dynamic>>?> Function(Map<String, dynamic> qso)? exchangeFields;

  /// Whether this operation is the route the operator is actually looking at.
  /// False with Settings, or a nested operation, pushed over it — where a
  /// suggestion still lands correctly but nothing on screen shows it.
  bool Function()? isVisible;

  /// The settings groups this operation stands in for the registered ones,
  /// by key — its Logging group knows which of the operation's fields exist,
  /// and so which toggles apply. What SET/SHOW/HIDE and the command catalog
  /// read while it is the front-most operation (`scanSettings`).
  Map<String, SettingsGroup> Function()? settingsGroups;
}
