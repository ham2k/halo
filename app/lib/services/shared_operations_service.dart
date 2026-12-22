// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The app's side of shared operations (docs/design/shared-operations.md §6):
// the calls a device makes to take part in one, and what it records about
// each in `shared_operations`.

import 'package:drift/drift.dart' show Value;
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart' show ham2kAppName;

import '../config/device_identity.dart';
import '../config/version.dart' show withEdition;
import 'extensions/extension_service.dart';
import 'halo_services.dart';
import 'settings_service.dart';

final _sharedOps = Expando<SharedOperationsService>('sharedOps');

extension SharedOperationsServices on HaLoServices {
  /// The service, built on first use.
  SharedOperationsService get sharedOps => _sharedOps[this] ??= SharedOperationsService(
    extensions: extensions,
    repository: SharedOperationsRepository(db),
    settings: settings,
    // Built only when peer sync is on: with it off, no device nearby is
    // asked.
    nearby: (code, {call, required deviceName}) async => await peerServiceIfBuilt?.joinNearby(code, call: call, deviceName: deviceName),
  );

  /// What this device records about the shared operations it holds.
  SharedOperationsRepository get sharedOperations => sharedOps.repository;

  /// Whether this device can start a sharing: only one signed in to an
  /// account, whose tag becomes the operation's `ownerTag` (§7.1).
  bool get canShareOperations => db.recordMaker?.call()?.accountTag != null;

  /// Starts sharing operation [uuid] from this device, the owner's, with or
  /// without internet, and returns its join code (§3, §7.1), null for one
  /// shared from another of the owner's devices until LoFi gives this one
  /// the code. LoFi hears of it from the next shared-operation sync pass.
  Future<String?> shareOperation(String uuid) async {
    final ownerTag = db.recordMaker?.call()?.accountTag;
    if (ownerTag == null) throw StateError('sharing an operation needs an account');
    final call = settings.operatorCall;
    final code = await _ownerSharing.start(uuid, ownerTag: ownerTag, ownerCall: call.isEmpty ? null : call);
    sharedSync.notifyChanged();
    return code;
  }

  /// A new join code for operation [uuid]; the old one stops admitting at
  /// once (§5.1).
  Future<String> rotateJoinCode(String uuid) async {
    final code = await _ownerSharing.rotate(uuid);
    sharedSync.notifyChanged();
    return code;
  }

  /// Turns auto-admit on or off for operation [uuid] (§4.2): while on, a
  /// device holding the join code is let in as a viewer without asking.
  Future<void> setAutoAdmit(String uuid, {required bool on}) async {
    await _ownerSharing.setAutoAdmit(uuid, on: on);
    sharedSync.notifyChanged();
  }

  /// Ends the sharing of operation [uuid] (§3): terminal. Members lose the
  /// log once LoFi holds what each of them owes it (§6.7).
  Future<void> endSharing(String uuid) async {
    await _ownerSharing.end(uuid);
    sharedSync.notifyChanged();
  }

  /// This device's decision on member [deviceTag] of operation [uuid]
  /// (§4.3): [fields] among `status`, `level` and `removed`, written as the
  /// owner's when this device holds the owner row, as its own level
  /// otherwise. Returns the fields refused; the controls offer only what
  /// this device may decide, so a refusal is a row that moved meanwhile.
  Future<Map<String, String>> decideMember(String uuid, String deviceTag, Map<String, Object?> fields) async {
    final maker = db.recordMaker?.call();
    final row = await sharedOperations.get(uuid);
    if (maker == null || row == null) return {for (final field in fields.keys) field: 'not_allowed'};
    final refused = await sharedOperations.decideMember(
      uuid,
      deviceTag,
      fields,
      writer: {'dev': maker.deviceTag, 'level': row.role == 'owner' ? 'owner' : row.level ?? 'watch', 'acct': maker.accountTag},
    );
    sharedSync.notifyChanged();
    return refused;
  }

  /// This device steps out of operation [uuid] (§6.7): its own row goes
  /// `left`, and the operation leaves this device once LoFi holds what this
  /// device owes it, with no copy offered. Returns the fields refused, as
  /// [decideMember] does.
  Future<Map<String, String>> leaveOperation(String uuid) async {
    final deviceTag = db.recordMaker?.call()?.deviceTag;
    if (deviceTag == null) return const {'status': 'not_allowed'};
    final refused = await decideMember(uuid, deviceTag, {'status': 'left'});
    if (refused.isEmpty) await sharedOperations.patch(uuid, const SharedOperationsCompanion(status: Value('left')));
    return refused;
  }

  OwnerSharing get _ownerSharing => OwnerSharing(operations: operations, shared: sharedOperations);
}

/// How a join request ended (§7.3): [JoinState.joined] at once, as
/// auto-admit lets a viewer in; [JoinState.asked], waiting on the owner or a
/// manager; [JoinState.refused] by LoFi or the device nearby, with its [code] (`unknown_code`,
/// `removed`, `rate_limited`, `own_operation`, `no_account`, or `unexpected`
/// for an answer this app cannot read) and [error] text; or
/// [JoinState.unavailable], when no device nearby admitted or filed the
/// request and the sync server could not be asked either, with [code]
/// `no_nearby` when no device nearby has the code on the air, and
/// `no_answer` when one has but did not respond in time, whatever LoFi
/// said: LoFi may not know a code the device nearby has just made.
/// [retryAfter] is how long a rate-limited device is asked to wait;
/// [stationCall], [title] and [ownerCall] name the operation asked for.
typedef JoinOutcome = ({JoinState state, String? code, String? error, Duration? retryAfter, String? title, String? stationCall, String? ownerCall});

enum JoinState { joined, asked, refused, unavailable }

/// Asks a device nearby to join by join code [code] (`PeerService.joinNearby`);
/// null when this device does not look for devices nearby.
typedef NearbyJoin = Future<({bool nearby, PeerMessage? answer})?> Function(String code, {String? call, required String deviceName});

class SharedOperationsService {
  SharedOperationsService({required this.extensions, required this.repository, required this.settings, this.nearby});

  final ExtensionService extensions;
  final SharedOperationsRepository repository;
  final SettingsService settings;

  /// Joins through a device nearby, tried before LoFi (§5.3).
  final NearbyJoin? nearby;

  /// Asks to join the operation [code] names, as this device, under the
  /// operator's call and the device's name (§1): through the device nearby
  /// that has the code on the air, which works with no internet, and
  /// through LoFi when none does or it gives no answer (§5.3). Records the
  /// membership the answer carries. With no operator call, LoFi files the
  /// request under the account's.
  Future<JoinOutcome> join(String code) async {
    final device = await deviceIdentity();
    final operatorCall = settings.operatorCall;
    final call = operatorCall.isEmpty ? null : operatorCall;
    final deviceName = device.name.isNotEmpty ? device.name : withEdition(ham2kAppName);
    final asked = await nearby?.call(code, call: call, deviceName: deviceName);
    // The session kept the membership before answering: the room's rows
    // for it follow at once.
    if (asked?.answer case final answer?) return _read(answer.fields).outcome;
    // A runtime still booting, or being replaced, answers nothing: a join
    // link that cold-launches the app arrives before it is up.
    final result = await extensions.whenSettled(() => extensions.joinSharedOperation(code: code, call: call, deviceName: deviceName));
    final unanswered = asked?.nearby == true;
    if (result == null) return _outcome(JoinState.unavailable, code: asked == null ? null : (unanswered ? 'no_answer' : 'no_nearby'));
    final (:outcome, :membership) = _read(result);
    if (unanswered && outcome.code == 'unknown_code') return _outcome(JoinState.unavailable, code: 'no_answer');
    if (membership != null) await repository.put(membership);
    return outcome;
  }
}

/// What a join's answer says, LoFi's or a nearby device's: the same shape
/// from both (§4.4, §5.3), with the membership it carries.
({JoinOutcome outcome, SharedOperationsCompanion? membership}) _read(Map<String, dynamic> result) {
  final code = result['code'];
  if (result['error'] != null || (result['shared_operation'] == null && code is String)) {
    final retryAfter = result['retryAfter'];
    return (
      outcome: _outcome(
        JoinState.refused,
        code: code is String ? code : null,
        error: '${result['error'] ?? code}',
        retryAfter: retryAfter is int && retryAfter > 0 ? Duration(seconds: retryAfter) : null,
      ),
      membership: null,
    );
  }
  final entry = result['shared_operation'];
  final membership = entry is Map ? membershipFromEntry(entry.cast<String, dynamic>()) : null;
  final state = switch (membership?.status.value) {
    'active' => JoinState.joined,
    'pending' => JoinState.asked,
    _ => null,
  };
  if (membership == null || state == null) return (outcome: _outcome(JoinState.refused, code: 'unexpected'), membership: null);
  final operation = (entry as Map)['operation'] as Map;
  final (title, stationCall) = (operation['title'], operation['stationCall']);
  return (
    outcome: _outcome(
      state,
      title: title is String && title.isNotEmpty ? title : null,
      stationCall: stationCall is String && stationCall.isNotEmpty ? stationCall : null,
      ownerCall: membership.ownerCall.value,
    ),
    membership: membership,
  );
}

/// The status-bar notice a join from a link answers with. A request that
/// waits leaves it saying so, and the notice of the decision takes it down.
const joinOutcomeNoticeKey = 'shared-operations:join';

/// What [outcome] tells the operator, from the join link or JOIN (§7.3).
String joinOutcomeText(JoinOutcome outcome) {
  final strings = t.sharedOperations;
  final (owner, retryAfter) = (outcome.ownerCall, outcome.retryAfter);
  // Named as the operation list names it: the station first, then the
  // title. A device nearby puts the station call on the air as the title of
  // an operation that has none.
  final station = outcome.stationCall;
  final name = [?station, if (outcome.title != station) ?outcome.title].join(' ');
  return switch (outcome.state) {
    JoinState.joined => owner == null ? strings.joined : strings.joinedFor(owner: owner),
    JoinState.asked => name.isEmpty || owner == null ? strings.asked : strings.askedTo(title: name, owner: owner),
    JoinState.unavailable => switch (outcome.code) {
      'no_answer' => strings.noAnswer,
      'no_nearby' => strings.noNearby,
      _ => strings.unavailable,
    },
    JoinState.refused => switch (outcome.code) {
      'unknown_code' => strings.unknownCode,
      'removed' => strings.removed,
      'rate_limited' when retryAfter != null => strings.rateLimitedFor(count: (retryAfter.inSeconds / 60).ceil()),
      'rate_limited' => strings.rateLimited,
      'own_operation' => strings.ownOperation,
      'no_account' => strings.noAccount,
      'unexpected' => strings.unexpected,
      _ => strings.failed(error: outcome.error ?? ''),
    },
  };
}

JoinOutcome _outcome(JoinState state, {String? code, String? error, Duration? retryAfter, String? title, String? stationCall, String? ownerCall}) =>
    (state: state, code: code, error: error, retryAfter: retryAfter, title: title, stationCall: stationCall, ownerCall: ownerCall);
