// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The app's side of shared operations (docs/design/shared-operations.md §6):
// the calls a device makes to take part in one, and what it records about
// each in `shared_operations`.

import 'package:drift/drift.dart' show Value;
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart' show ham2kAppName;

import '../config/device_identity.dart';
import '../config/version.dart' show withEdition;
import 'extensions/extension_service.dart';
import 'halo_services.dart';
import 'settings_service.dart';

final _sharedOps = Expando<SharedOperationsService>('sharedOps');

extension SharedOperationsServices on HaLoServices {
  /// The service, built on first use.
  SharedOperationsService get sharedOps =>
      _sharedOps[this] ??= SharedOperationsService(extensions: extensions, repository: SharedOperationsRepository(db), settings: settings);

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

  OwnerSharing get _ownerSharing => OwnerSharing(operations: operations, shared: sharedOperations);
}

/// How a join request ended (§7.3): [JoinState.joined] at once, as
/// auto-admit lets a viewer in; [JoinState.asked], waiting on the owner or a
/// manager; [JoinState.refused] by LoFi, with its [code] (`unknown_code`,
/// `removed`, `rate_limited`, `own_operation`, `no_account`, or `unexpected`
/// for an answer this app cannot read) and [error] text; or
/// [JoinState.unavailable], when the sync server could not be asked.
/// [retryAfter] is how long LoFi asks a rate-limited device to wait;
/// [title] and [ownerCall] name the operation asked for.
typedef JoinOutcome = ({JoinState state, String? code, String? error, Duration? retryAfter, String? title, String? ownerCall});

enum JoinState { joined, asked, refused, unavailable }

class SharedOperationsService {
  SharedOperationsService({required this.extensions, required this.repository, required this.settings});

  final ExtensionService extensions;
  final SharedOperationsRepository repository;
  final SettingsService settings;

  /// Asks to join the operation [code] names, as this device, under the
  /// operator's call and the device's name (§1), and records the membership
  /// LoFi answers with. With no operator call, LoFi files the request under
  /// the account's.
  Future<JoinOutcome> join(String code) async {
    final device = await deviceIdentity();
    final call = settings.operatorCall;
    // A runtime still booting, or being replaced, answers nothing: a join
    // link that cold-launches the app arrives before it is up.
    final result = await extensions.whenSettled(
      () => extensions.joinSharedOperation(
        code: code,
        call: call.isEmpty ? null : call,
        deviceName: device.name.isNotEmpty ? device.name : withEdition(ham2kAppName),
      ),
    );
    if (result == null) return _outcome(JoinState.unavailable);
    final error = result['error'];
    if (error != null) {
      final retryAfter = result['retryAfter'];
      return _outcome(
        JoinState.refused,
        code: result['code'] as String?,
        error: '$error',
        retryAfter: retryAfter is int && retryAfter > 0 ? Duration(seconds: retryAfter) : null,
      );
    }

    final entry = result['shared_operation'];
    final row = entry is Map ? membershipFromEntry(entry.cast<String, dynamic>()) : null;
    final state = switch (row?.status.value) {
      'active' => JoinState.joined,
      'pending' => JoinState.asked,
      _ => null,
    };
    if (row == null || state == null) return _outcome(JoinState.refused, code: 'unexpected');
    await repository.put(row);
    final operation = (entry as Map)['operation'] as Map;
    final title = operation['title'];
    return _outcome(state, title: title is String && title.isNotEmpty ? title : null, ownerCall: row.ownerCall.value);
  }
}

JoinOutcome _outcome(JoinState state, {String? code, String? error, Duration? retryAfter, String? title, String? ownerCall}) =>
    (state: state, code: code, error: error, retryAfter: retryAfter, title: title, ownerCall: ownerCall);

/// What a `shared_operations` entry (§4.4) says this device is to its
/// operation, as a member, or null when it names no operation. The level,
/// status and removal are the device's own member row's; `copy` is
/// `eligible`, or `taken` once LoFi names the copy. LoFi's answer is the
/// membership's confirmation, so it clears [SharedOperationRow.unknownToLofiSinceMillis].
SharedOperationsCompanion? membershipFromEntry(Map<String, dynamic> entry, {String learnedFrom = 'lofi'}) {
  final operation = entry['operation'];
  if (operation is! Map) return null;
  final uuid = operation['uuid'];
  if (uuid is! String || uuid.isEmpty) return null;
  final sharing = operation['sharing'] is Map ? operation['sharing'] as Map : const <String, dynamic>{};
  final member = entry['member'] is Map ? entry['member'] as Map : const <String, dynamic>{};
  final copy = entry['copy'];
  return SharedOperationsCompanion.insert(
    uuid: uuid,
    role: 'member',
    level: Value(member['level'] as String?),
    status: Value(member['status'] as String?),
    removed: Value(member['removed'] == true),
    state: (sharing['state'] as String?) ?? 'shared',
    ownerTag: Value(sharing['ownerTag'] as String?),
    ownerCall: Value(sharing['ownerCall'] as String?),
    learnedFrom: learnedFrom,
    unknownToLofiSinceMillis: const Value(null),
    copy: Value(copy == 'eligible' ? 'eligible' : (copy is Map ? 'taken' : null)),
  );
}
