// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// This device's standing as a member of one shared operation
// (docs/design/shared-operations.md §6.2), kept current for the controls it
// decides.

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart';

import '../../services/halo_services.dart';
import '../../services/shared_operations_service.dart' show SharedOperationsServices;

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
  RecordMaker? _maker;
  bool _disposed = false;

  bool get imports => value.imports;

  bool get exports => value.exports;

  Future<void> _read() async {
    final row = await services.sharedOperations.get(operationUuid);
    if (_disposed) return;
    _membership = row;
    value = memberAccessOf(row, _maker);
  }

  void _onMakerMaybeChanged() {
    final maker = services.db.recordMaker?.call();
    if (maker == _maker) return;
    _maker = maker;
    value = memberAccessOf(_membership, maker);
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
