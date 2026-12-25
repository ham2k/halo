// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// This device's standing as a member of one shared operation
// (docs/design/shared-operations.md §6.2), kept current for the controls it
// decides, and its standing on its own account (imports.md §3), read when a
// control asks.

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart';

import '../../services/halo_services.dart';
import '../../services/shared_operations_service.dart' show SharedOperationsServices;
import '../../tools/sync_account_identity.dart';

/// [memberAccessOf] for operation [operationUuid], read again whenever a
/// membership row changes or this device signs in or out of sync: the maker
/// follows the account data in settings (`followRecordMaker`). Null where
/// the device is no member, and until the first read lands.
class MemberAccessWatch extends ValueNotifier<MemberAccess?> {
  MemberAccessWatch(this.services, this.operationUuid) : super(null) {
    _maker = services.db.recordMaker?.call();
    services.settings.addListener(_onMakerMaybeChanged);
    _changes = services.sharedOperations.changes.listen((_) => unawaited(_read()));
    unawaited(_read());
  }

  final HaLoServices services;
  final String operationUuid;

  late final StreamSubscription<void> _changes;
  SharedOperationRow? _membership;
  bool _otherAccounts = false;
  RecordMaker? _maker;
  bool _disposed = false;

  /// A member's level decides on a shared operation it holds, and on
  /// another account's held without a grant nothing does, as nothing of it
  /// is kept (shared-operations.md §6.3); anywhere else, the device's level
  /// on its own account, as the account data names it now.
  ///
  /// Neither for a kiosk's visitor, whatever the device may do.
  bool get imports => !services.kiosk.active && (value != null ? value.imports : _otherAccounts || accountImportsFiles(services));

  bool get exports => !services.kiosk.active && value.exports;

  /// This device's row in the operation's sharing, null when it holds none.
  SharedOperationRow? get membership => _membership;

  Future<void> _read() async {
    final row = await services.sharedOperations.get(operationUuid);
    final otherAccounts = (await services.operations.outsideAccountSync([operationUuid])).isNotEmpty;
    if (_disposed) return;
    final access = memberAccessOf(row, _maker);
    // The header reads [membership] too: a sharing started or ended changes
    // the row without changing the access it grants.
    final rowOnly = row != _membership && access == value;
    _membership = row;
    _otherAccounts = otherAccounts;
    value = access;
    if (rowOnly) notifyListeners();
  }

  void _onMakerMaybeChanged() {
    final maker = services.db.recordMaker?.call();
    if (maker == _maker) return;
    _maker = maker;
    value = memberAccessOf(_membership, maker);
    // Whose an operation is follows the account this device is signed in to.
    unawaited(_read());
  }

  @override
  void dispose() {
    _disposed = true;
    services.settings.removeListener(_onMakerMaybeChanged);
    unawaited(_changes.cancel());
    super.dispose();
  }
}

extension MemberImportsExports on MemberAccess? {
  /// Whether this device may bring a file's contacts into the operation:
  /// `manage` and up, and every operation it is no member of. Below it a
  /// member logs and edits contacts, and a whole log file is running the
  /// operation (shared-operations.md §6.2).
  bool get imports => this?.atLeast('manage') ?? true;

  /// Whether this device may move the operation's contacts out in bulk, by
  /// export: `edit` and up, and every operation it is no member of. A `log`
  /// member reaches only its own contacts, and an export holds everyone's.
  bool get exports => this?.atLeast('edit') ?? true;
}

/// Whether this device may import files to keep into its own account: at
/// `manage` and up on it (imports.md §3). Below it, a club station linked
/// at `log` say, it logs and edits contacts, and bringing in a whole log
/// file is running the account's log. True while signed in to no account,
/// while the account data is not the sync account's, and while it names no
/// level: a server that predates it, which the app's own linking asks for
/// as owner. A level this build does not know is below `manage`, as an
/// unknown member level writes nothing (`memberAccessOf`).
bool accountImportsFiles(HaLoServices services) {
  if (services.db.recordMaker?.call() == null) return true;
  final level = syncAccountLevel(services.settings.syncState['accountData']);
  return level == null || (accessLevels.contains(level) && accessLevels.indexOf(level) >= accessLevels.indexOf('manage'));
}

/// [accountImportsFiles], asked of the service again when the account data
/// this device holds would refuse: nothing else refreshes it on its own, and
/// a device raised to `manage` would stay refused until the Sync panel was
/// opened. A device lowered is not asked about; LoFi refuses what it keeps.
Future<bool> accountImportsFilesNow(HaLoServices services) async {
  if (accountImportsFiles(services)) return true;
  await services.extensions.syncAccountData(timeout: const Duration(seconds: 5));
  return accountImportsFiles(services);
}
