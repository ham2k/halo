// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A shared operation's join code and its members, on the owner's devices
// and an active manager's (docs/design/shared-operations.md §7.1, §7.2):
// the requests to decide, the members with their levels, and, for the owner,
// the devices removed. The Sharing panel takes its place.

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../services/error_reporting_service.dart';
import '../../services/halo_services.dart';
import '../../services/kiosk/kiosk_mode.dart';
import '../../services/shared_operations_service.dart';
import '../operation_dialogs.dart' show confirmSharingStep, editOneFieldDialog;

Future<void> showJoinCodeDialog(BuildContext context, HaLoServices services, String operationUuid) async {
  if (refusedInKiosk()) return;
  await showModalPane<void>(
    context,
    title: context.t.activitiesView.sharedOperation,
    closeLabel: context.t.common.close,
    // Edge to edge, as a list dialog is: the bands run to the pane's sides,
    // and the code, the switch and the member rows take the settings row
    // inset from the SettingsList instead. The pane's own scroll view would
    // pad them all into a gutter.
    scrollable: false,
    builder: (_) => SettingsList(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: Space.xl),
        child: JoinCodeDialog(services: services, operationUuid: operationUuid),
      ),
    ),
  );
}

/// The operation whose sharing dialog is open, if any: a request it shows
/// needs no notice as well.
String? joinCodeDialogOpenFor;

/// The code in large characters, grouped in threes as it is read aloud
/// (`K7Q 2XM`), and New Code. It follows the row live: LoFi may answer a
/// start with a code of its own (§5.1), another of the owner's devices may
/// rotate it, and the "not synced" mark goes once LoFi holds the change.
class JoinCodeDialog extends StatefulWidget {
  const JoinCodeDialog({super.key, required this.services, required this.operationUuid});

  final HaLoServices services;
  final String operationUuid;

  @override
  State<JoinCodeDialog> createState() => _JoinCodeDialogState();
}

class _JoinCodeDialogState extends State<JoinCodeDialog> {
  @override
  void initState() {
    super.initState();
    joinCodeDialogOpenFor = widget.operationUuid;
  }

  @override
  void dispose() {
    if (joinCodeDialogOpenFor == widget.operationUuid) joinCodeDialogOpenFor = null;
    super.dispose();
  }

  /// Opened once: a drift query stream made in `build` is cancelled and
  /// opened again on every rebuild of the route.
  late final Stream<List<SharedOperationRow>> _rows = widget.services.sharedOperations.watchShared();
  late final Stream<List<Map<String, dynamic>>> _members = widget.services.sharedOperations.watchMembers(widget.operationUuid);
  late final Stream<Operation?> _operation = widget.services.operations.watchOperation(widget.operationUuid);

  Future<void> _copy(String text, String copied) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(haloSnackBar(copied));
  }

  /// Ends the sharing once the owner confirms (§7.2); the dialog stays,
  /// showing the sharing ended. A failure is told: nothing else on screen
  /// would change.
  Future<void> _end() async {
    if (_ending) return;
    _ending = true;
    try {
      await _confirmAndEnd();
    } finally {
      _ending = false;
    }
  }

  var _ending = false;

  /// An end that arrived from another of the owner's devices while the
  /// confirmation was up has done what was asked: ending again would only
  /// fail.
  Future<void> _confirmAndEnd() async {
    final t = context.t.activitiesView;
    final confirmed = await confirmSharingStep(context, title: t.endSharingTitle, body: t.endSharingBody, action: t.endSharingConfirm);
    if (!confirmed) return;
    if ((await widget.services.sharedOperations.get(widget.operationUuid))?.state != 'shared') return;
    try {
      await widget.services.endSharing(widget.operationUuid);
    } catch (e, st) {
      ErrorReportingService.report(
        e,
        st,
        context: 'sharing:end',
        notice: ErrorNotice(widget.services.statusBar, key: 'sharing:end', title: t.endSharingFailed),
      );
    }
  }

  /// A decision the rules refused leaves the row as it was: the picker
  /// snaps back, or the request stays, and this says why.
  void _tellRefused(Map<String, String> refused) {
    if (refused.isEmpty || !mounted) return;
    final t = context.t.activitiesView;
    widget.services.statusBar.showNotice(
      key: 'sharing:refused',
      icon: 'alert-circle',
      title: t.sharingRefusedTitle,
      text: t.sharingRefusedText,
      persist: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.activitiesView;
    return StreamBuilder<List<SharedOperationRow>>(
      stream: _rows,
      builder: (context, snapshot) {
        final row = snapshot.data?.where((r) => r.uuid == widget.operationUuid).firstOrNull;
        final code = row?.code;
        // Text that is not a row takes the rows' inset, as CategoryBand's
        // title does, so the bands, the code and the rows line up.
        final inset = (ListTileTheme.of(context).contentPadding ?? EdgeInsets.zero).resolve(Directionality.of(context));
        Widget padded(Widget child) => Padding(
          padding: EdgeInsets.only(left: inset.left, right: inset.right),
          child: child,
        );
        final shared = row != null && row.state == 'shared';
        final decides = shared && (row.role == 'owner' || isActiveManager(row));
        final membersHeading = [CategoryBand(t.sharingMembers)];
        final autoAdmit = StreamBuilder<Operation?>(
          stream: _operation,
          builder: (context, operation) {
            final on = asQsonMap(operation.data?.data['sharing'])?['autoAdmit'] == 'watch';
            return SwitchListTile(
              secondary: const Icon(MdiIcons.accountCheckOutline),
              title: Text(t.sharingAutoAdmit),
              subtitle: Text(on ? t.sharingAutoAdmitOn : t.sharingAutoAdmitOff),
              value: on,
              onChanged: operation.data == null
                  ? null
                  : (on) => unawaited(
                      widget.services
                          .setAutoAdmit(widget.operationUuid, on: on)
                          .then((_) {}, onError: (Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'sharing:auto-admit')),
                    ),
            );
          },
        );
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CategoryBand(t.joinCode),
            if (code != null && shared)
              padded(
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Level with the QR, which sits inside its quiet zone.
                          const SizedBox(height: Space.sm),
                          InlineMarkdownText(
                            t.joinCodeHint,
                            style: const TextStyle(fontFamilyFallback: [emojiFontFamily]),
                            codeStyle: haloMonoStyle(context).copyWith(fontFamilyFallback: const [emojiFontFamily]),
                            overflow: TextOverflow.visible,
                          ),
                          const SizedBox(height: Space.sm),
                          Row(
                            children: [
                              // The gap between the halves is a space at half
                              // the size: a full monospaced space reads as two
                              // codes.
                              Flexible(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: InkWell(
                                    onTap: () => unawaited(_copy(code, t.copiedJoinCode)),
                                    child: Text.rich(
                                      TextSpan(
                                        children: code.length == 6
                                            ? [
                                                TextSpan(text: code.substring(0, 3)),
                                                const TextSpan(text: ' ', style: TextStyle(fontSize: 16.5)),
                                                TextSpan(text: code.substring(3)),
                                              ]
                                            : [TextSpan(text: code)],
                                      ),
                                      style: haloMonoStyle(context, fontSize: 33.5),
                                    ),
                                  ),
                                ),
                              ),
                              _NotSyncedMark(since: _pendingSince(row), label: t.joinCodeNotSynced),
                            ],
                          ),
                          const SizedBox(height: Space.sm),
                          Text(t.joinLinkHint),
                          Row(
                            children: [
                              Flexible(
                                child: Text(joinLinkFor(code), maxLines: 1, overflow: TextOverflow.ellipsis, style: haloMonoStyle(context, fontSize: 12)),
                              ),
                              IconButton(
                                icon: Icon(MdiIcons.contentCopy, semanticLabel: t.copyJoinLink),
                                onPressed: () => unawaited(_copy(joinLinkFor(code), t.copiedJoinLink)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: Space.md),
                    Column(
                      children: [
                        // For a phone's camera across the table (§5.2). White
                        // under any theme, quiet zone and all, so a camera
                        // reads it.
                        Container(
                          color: HaloTokens.of(context)['qr.background'],
                          padding: const EdgeInsets.all(Space.sm),
                          child: QrImageView(key: ValueKey(code), data: joinLinkFor(code), size: 128),
                        ),
                        if (row.role == 'owner')
                          TextButton.icon(
                            icon: const Icon(MdiIcons.refresh),
                            label: Text(t.newJoinCode),
                            onPressed: () => unawaited(
                              widget.services
                                  .rotateJoinCode(widget.operationUuid)
                                  .then((_) {}, onError: (Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'sharing:rotate')),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              )
            else if (shared)
              padded(Text(t.joinCodeWaiting))
            else if (row != null)
              padded(Text(t.sharingEnded)),
            const SizedBox(height: Space.md),
            if (decides)
              StreamBuilder<List<Map<String, dynamic>>>(
                stream: _members,
                builder: (context, members) => _MemberLists(
                  rows: members.data ?? const [],
                  owner: row.role == 'owner',
                  membersHeading: membersHeading,
                  decide: (deviceTag, fields) => unawaited(
                    widget.services
                        .decideMember(widget.operationUuid, deviceTag, fields)
                        .then(_tellRefused, onError: (Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'sharing:decide')),
                  ),
                ),
              ),
            if (shared) ...[
              CategoryBand(t.sharingOptions),
              if (row.role == 'owner') autoAdmit,
              SharingDeviceNameTile(services: widget.services),
              if (row.role == 'member') LeaveSharedOperationTile(services: widget.services, operationUuid: widget.operationUuid),
              if (row.role == 'owner')
                ListTile(
                  leading: Icon(MdiIcons.accountGroupOutline, color: Theme.of(context).colorScheme.error),
                  title: Text(
                    t.endSharing,
                    style: TextStyle(color: Theme.of(context).colorScheme.error, fontWeight: FontWeight.bold),
                  ),
                  onTap: () => unawaited(_end()),
                ),
            ],
          ],
        );
      },
    );
  }
}

/// The link a join QR code holds for [code] (§5.2), which
/// `DeepLinkService.joinCode` reads back.
String joinLinkFor(String code) => 'com.ham2k:///join?code=$code';

/// When the code change still waiting for LoFi was made, on the real clock;
/// null when there is none. An auto-admit switch alone leaves the code LoFi
/// hands out as it was.
int? _pendingSince(SharedOperationRow row) {
  final pending = pendingSharingOf(row);
  return pending == null || pending.call == 'autoAdmit' ? null : pending.at;
}

/// An offline mark beside the code once a change has waited [overdue] for
/// LoFi. LoFi takes one within a second or two when it can be reached, so a
/// mark from the first moment would flash on every New Code; past this, the
/// code shown is likely not the one LoFi hands out, and a JOIN through LoFi
/// elsewhere fails.
class _NotSyncedMark extends StatefulWidget {
  const _NotSyncedMark({required this.since, required this.label});

  static const overdue = Duration(seconds: 5);

  final int? since;
  final String label;

  @override
  State<_NotSyncedMark> createState() => _NotSyncedMarkState();
}

class _NotSyncedMarkState extends State<_NotSyncedMark> {
  Timer? _timer;
  var _shown = false;

  @override
  void initState() {
    super.initState();
    _watch();
  }

  @override
  void didUpdateWidget(_NotSyncedMark old) {
    super.didUpdateWidget(old);
    if (old.since != widget.since) _watch();
  }

  // The timer's firing is what shows the mark, not a second clock read: a
  // timer fires late but never early (docs/design/time.md §7).
  void _watch() {
    _timer?.cancel();
    final since = widget.since;
    final left = since == null ? null : _NotSyncedMark.overdue - Duration(milliseconds: realNowMillis() - since);
    _shown = left != null && left <= Duration.zero;
    _timer = left != null && left > Duration.zero ? Timer(left, () => setState(() => _shown = true)) : null;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _shown
      ? Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.sm),
          child: Icon(MdiIcons.cloudOffOutline, semanticLabel: widget.label, color: Theme.of(context).colorScheme.onSurfaceVariant),
        )
      : const SizedBox.shrink();
}

/// The requests, members and (for the owner) removed devices, each with the
/// controls this device may use on it: the owner every level, a manager the
/// levels below `manage` on rows below it (§2).
class _MemberLists extends StatelessWidget {
  const _MemberLists({required this.rows, required this.owner, required this.membersHeading, required this.decide});

  final List<Map<String, dynamic>> rows;
  final bool owner;

  /// The Members band and what sits under it before the rows, below the
  /// Requests band: requests come first, as what waits on the operator.
  final List<Widget> membersHeading;
  final void Function(String deviceTag, Map<String, Object?> fields) decide;

  static const _levels = ['watch', 'log', 'edit', 'manage'];

  @override
  Widget build(BuildContext context) {
    final t = context.t.activitiesView;
    final grantable = owner ? _levels : _levels.take(3).toList();
    String levelName(String level) => sharingLevelName(context, level);
    final requests = [
      for (final r in rows)
        if (r['status'] == 'pending' && r['removed'] != true) r,
    ];
    final members = [
      for (final r in rows)
        if (memberGrants(r)) r,
    ];
    final removed = [
      for (final r in rows)
        if (r['removed'] == true) r,
    ];

    final inset = (ListTileTheme.of(context).contentPadding ?? EdgeInsets.zero).resolve(Directionality.of(context));

    // A request's controls go on a line of their own under the label: five
    // buttons do not fit beside a callsign in a phone's dialog, and a
    // ListTile's trailing slot is too short to wrap into, so the ones past
    // its edge would paint over the next row and take no tap. A member's
    // two fit [beside] it, at the end of the row.
    Widget row(Map<String, dynamic> member, List<Widget> controls) => sharingDeviceTile(context, member, controls);

    String tag(Map<String, dynamic> member) => '${member['deviceTag']}';
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (requests.isNotEmpty) ...[
          CategoryBand(t.sharingRequests),
          for (final request in requests)
            _RequestRow(
              key: ValueKey(tag(request)),
              request: request,
              levels: grantable,
              levelName: levelName,
              decide: (fields) => decide(tag(request), fields),
            ),
        ],
        ...membersHeading,
        if (members.isEmpty)
          // Three member rows tall: the band reads as waiting for people,
          // not as an empty list squeezed shut.
          Padding(
            padding: EdgeInsets.fromLTRB(inset.left, Space.xxl + Space.md, inset.right, Space.xxl + Space.md),
            child: Text(
              t.sharingNoMembers,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
            ),
          ),
        for (final member in members)
          row(member, [
            // A manager's row is the owner's to change.
            if (owner || member['level'] != 'manage') ...[
              DropdownButton<String>(
                value: member['level'] as String?,
                underline: const SizedBox.shrink(),
                items: [for (final level in grantable) DropdownMenuItem(value: level, child: Text(levelName(level)))],
                onChanged: (level) {
                  if (level != null && level != member['level']) decide(tag(member), {'level': level});
                },
              ),
              IconButton(
                icon: Icon(MdiIcons.trashCanOutline, semanticLabel: t.sharingRemove),
                onPressed: () => decide(tag(member), {'removed': true}),
              ),
            ] else
              Text(levelName('manage')),
          ]),
        if (owner && removed.isNotEmpty) ...[
          SectionHeader(t.sharingRemoved),
          for (final gone in removed)
            row(gone, [
              PopupMenuButton<String>(
                onSelected: (level) => decide(tag(gone), {'removed': false, 'status': 'active', 'level': level}),
                itemBuilder: (_) => [for (final level in _levels) PopupMenuItem(value: level, child: Text(levelName(level)))],
                child: Padding(padding: const EdgeInsets.all(Space.sm), child: Text(t.sharingLetBackIn)),
              ),
            ]),
        ],
      ],
    );
  }
}

/// A device asking to join: its callsign, its tag and name beneath, and the
/// level it would be let in at, approved or declined in place (§7.2).
class _RequestRow extends StatefulWidget {
  const _RequestRow({super.key, required this.request, required this.levels, required this.levelName, required this.decide});

  final Map<String, dynamic> request;
  final List<String> levels;
  final String Function(String level) levelName;
  final void Function(Map<String, Object?> fields) decide;

  @override
  State<_RequestRow> createState() => _RequestRowState();
}

class _RequestRowState extends State<_RequestRow> {
  /// The least a request is let in at unless the decider picks more.
  var _level = 'watch';

  @override
  Widget build(BuildContext context) {
    final t = context.t.activitiesView;
    final theme = Theme.of(context);
    return sharingDeviceTile(context, widget.request, [
      DropdownButton<String>(
        value: _level,
        underline: const SizedBox.shrink(),
        items: [for (final level in widget.levels) DropdownMenuItem(value: level, child: Text(widget.levelName(level)))],
        onChanged: (level) => setState(() => _level = level ?? _level),
      ),
      IconButton(
        icon: Icon(MdiIcons.check, semanticLabel: t.sharingApprove, color: HaloTokens.of(context)['tone.good']),
        onPressed: () => widget.decide({'status': 'active', 'level': _level}),
      ),
      IconButton(
        icon: Icon(MdiIcons.close, semanticLabel: t.sharingDecline, color: theme.colorScheme.error),
        onPressed: () async {
          final confirmed = await confirmSharingStep(context, title: t.sharingDeclineTitle, body: t.sharingDeclineBody, action: t.sharingDecline);
          if (confirmed && mounted) widget.decide({'status': 'declined'});
        },
      ),
    ]);
  }
}

/// A device's row, a request's or a member's: its callsign in bold and its
/// tag beside it, its name and note beneath, and [controls] at the end.
ListTile sharingDeviceTile(BuildContext context, Map<String, dynamic> member, List<Widget> controls) {
  final call = member['call'] as String?;
  final name = member['deviceName'] as String?;
  final note = member['note'] as String?;
  final deviceTag = '${member['deviceTag']}';
  // The tag's first 8 characters tell apart two devices under one call and
  // one name, as two browsers of the same operator's are.
  final id = '#${deviceTag.substring(0, deviceTag.length < 8 ? deviceTag.length : 8)}';
  final size = Theme.of(context).textTheme.titleMedium?.fontSize;
  final label = call ?? name;
  final details = [if (call != null) ?name, ?note];
  return ListTile(
    title: Text.rich(
      TextSpan(
        children: [
          if (label != null)
            TextSpan(
              text: '$label  ',
              style: haloMonoStyle(context, fontSize: size, fontWeight: FontWeight.bold),
            ),
          TextSpan(
            text: id,
            style: haloMonoStyle(context, fontSize: size == null ? null : size * 0.8),
          ),
        ],
      ),
    ),
    subtitle: details.isEmpty ? null : Text(details.join(' · ')),
    trailing: controls.isEmpty ? null : Row(mainAxisSize: MainAxisSize.min, children: controls),
  );
}

/// Renames this device, as Settings' peer panel does: the name members and
/// requests show for it, carried with its next sync and beacon.
Future<void> editSharingDeviceName(BuildContext context, HaLoServices services) async {
  final settings = services.settings;
  final name = await editOneFieldDialog(
    context,
    title: context.t.activitiesView.sharingDeviceName,
    fieldLabel: context.t.settings.peers.deviceNameHint,
    fieldInitial: settings.peerDeviceName,
  );
  if (name == null || name.trim() == settings.peerDeviceName) return;
  await settings.setPeerDeviceName(name);
  services.updatePeerSharing();
}

/// This device's name, as the sharing's other devices see it, and the row
/// that changes it.
class SharingDeviceNameTile extends StatelessWidget {
  const SharingDeviceNameTile({super.key, required this.services});

  final HaLoServices services;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: services.settings,
    builder: (context, _) => ListTile(
      leading: const Icon(MdiIcons.cellphoneText),
      title: Text(context.t.activitiesView.sharingDeviceName),
      subtitle: Text(services.settings.peerDeviceName),
      onTap: () => unawaited(editSharingDeviceName(context, services)),
    ),
  );
}

/// Leave Shared Operation…, behind its confirmation (§7.6), on a member's
/// device. Closes the pane it sits in once the device has left.
class LeaveSharedOperationTile extends StatelessWidget {
  const LeaveSharedOperationTile({super.key, required this.services, required this.operationUuid});

  final HaLoServices services;
  final String operationUuid;

  @override
  Widget build(BuildContext context) {
    final error = Theme.of(context).colorScheme.error;
    return ListTile(
      leading: Icon(MdiIcons.exitRun, color: error),
      title: Text(
        context.t.activitiesView.leaveSharedOperation,
        style: TextStyle(color: error, fontWeight: FontWeight.bold),
      ),
      onTap: () => unawaited(_leave(context)),
    );
  }

  /// A failure is told. A refusal is a decision made meanwhile, and only
  /// said: one that removed the device leaves it anyway.
  Future<void> _leave(BuildContext context) async {
    final t = context.t.activitiesView;
    final navigator = Navigator.of(context);
    final confirmed = await confirmSharingStep(
      context,
      title: t.leaveSharedOperationTitle,
      body: t.leaveSharedOperationBody,
      action: t.leaveSharedOperationConfirm,
    );
    if (!confirmed) return;
    try {
      final refused = await services.leaveOperation(operationUuid);
      if (refused.isEmpty || refused.containsValue('removed')) {
        navigator.maybePop();
        return;
      }
      services.statusBar.showNotice(key: 'sharing:leave', icon: 'alert-circle', title: t.sharingRefusedTitle, text: t.sharingRefusedText, persist: false);
    } catch (e, st) {
      ErrorReportingService.report(
        e,
        st,
        context: 'sharing:leave',
        notice: ErrorNotice(services.statusBar, key: 'sharing:leave', title: t.leaveSharedOperationFailed),
      );
    }
  }
}

/// A level's name, as the Sharing pane shows it.
String sharingLevelName(BuildContext context, String level) {
  final t = context.t.activitiesView;
  return switch (level) {
    'watch' => t.sharingViewer,
    'log' => t.sharingLogger,
    'edit' => t.sharingEditor,
    _ => t.sharingManager,
  };
}
