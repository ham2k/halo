// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What this device may write in the panel's operation as a member of it
// (docs/design/shared-operations.md §6.2), kept current for the logging
// controls, which lock on it. Its own file for size alone; it is part of the
// panel's state.

part of 'logging_panel.dart';

mixin _LoggingPanelMembership on State<LoggingPanel> {
  MemberAccessWatch? _memberWatch;

  /// This device's standing in the operation as a member, null where it is
  /// none.
  MemberAccess? get _member => _memberWatch?.value;

  @override
  void initState() {
    super.initState();
    _followMembership();
  }

  @override
  void didUpdateWidget(LoggingPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.operation.uuid != widget.operation.uuid) _followMembership();
  }

  @override
  void dispose() {
    _memberWatch?.dispose();
    super.dispose();
  }

  /// Follows the membership of the panel's operation, again whenever the
  /// panel moves to another one.
  void _followMembership() {
    _memberWatch?.dispose();
    _memberWatch = MemberAccessWatch(widget.services, widget.operation.uuid)..addListener(_onMemberChanged);
  }

  void _onMemberChanged() {
    if (mounted) setState(() {});
  }
}
