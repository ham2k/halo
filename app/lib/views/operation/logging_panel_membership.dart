// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What this device may write in the panel's operation as a member of it
// (docs/design/shared-operations.md §6.2), kept current for the logging
// controls, which lock on it. Its own file for size alone; it is part of the
// panel's state.

part of 'logging_panel.dart';

mixin _LoggingPanelMembership on State<LoggingPanel> {
  StreamSubscription<void>? _membershipWatch;
  SharedOperationRow? _membership;
  RecordMaker? _maker;

  /// This device's standing in the operation as a member, null where it is
  /// none: from the stored membership and the maker the device would stamp.
  MemberAccess? get _member => memberAccessOf(_membership, _maker);

  @override
  void initState() {
    super.initState();
    _followMembership(null);
  }

  @override
  void didUpdateWidget(LoggingPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    _followMembership(oldWidget);
  }

  @override
  void dispose() {
    widget.services.settings.removeListener(_onMakerMaybeChanged);
    unawaited(_membershipWatch?.cancel());
    super.dispose();
  }

  /// Follows the membership of the panel's operation, again whenever the
  /// panel moves to another one. [oldWidget] is null at the first call.
  void _followMembership(LoggingPanel? oldWidget) {
    if (oldWidget == null) {
      _maker = widget.services.db.recordMaker?.call();
      widget.services.settings.addListener(_onMakerMaybeChanged);
    } else if (oldWidget.operation.uuid == widget.operation.uuid) {
      return;
    }
    unawaited(_membershipWatch?.cancel());
    _membership = null;
    final uuid = widget.operation.uuid;
    final shared = SharedOperationsRepository(widget.services.db);
    Future<void> read() async {
      final row = await shared.get(uuid);
      if (mounted && widget.operation.uuid == uuid) setState(() => _membership = row);
    }

    _membershipWatch = shared.changes.listen((_) => unawaited(read()));
    unawaited(read());
  }

  /// The maker follows the account data in settings (`followRecordMaker`),
  /// so signing out of sync, or in, changes what a member device may write.
  void _onMakerMaybeChanged() {
    final maker = widget.services.db.recordMaker?.call();
    if (maker != _maker && mounted) setState(() => _maker = maker);
  }
}
