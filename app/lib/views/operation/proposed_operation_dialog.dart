// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What members' devices kept of one of this account's shared operations
// while its devices were away (docs/design/shared-operations.md §4.4),
// shown to the owner's operator before the log is taken. Accepting uploads
// it, which is what confirms it: a member names the account it goes to, so
// nothing reaches the operator's logs until they say so.

import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../services/error_reporting_service.dart';

/// [load] reads `GET proposed_operations/:uuid`, null when the server could
/// not be reached; [accept] takes what it read; [unreadable] is called when
/// nothing could be read, so the operator is asked again. Returns true once
/// accepted.
Future<bool?> showProposedOperationDialog(
  BuildContext context, {
  required Future<Map<String, dynamic>?> Function() load,
  required Future<bool> Function(Map<String, dynamic> proposal) accept,
  VoidCallback? unreadable,
}) => showModalPane<bool>(
  context,
  title: context.t.sharedOperations.proposed.title,
  closeLabel: context.t.common.close,
  builder: (context) => ProposedOperationPane(load: load, accept: accept, unreadable: unreadable),
);

class ProposedOperationPane extends StatefulWidget {
  final Future<Map<String, dynamic>?> Function() load;
  final Future<bool> Function(Map<String, dynamic> proposal) accept;
  final VoidCallback? unreadable;

  const ProposedOperationPane({super.key, required this.load, required this.accept, this.unreadable});

  @override
  State<ProposedOperationPane> createState() => _ProposedOperationPaneState();
}

class _ProposedOperationPaneState extends State<ProposedOperationPane> {
  Map<String, dynamic>? _proposal;
  bool _busy = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    Map<String, dynamic>? result;
    try {
      result = await widget.load();
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'sharing:proposed', told: true);
    }
    // LoFi holds nothing for it any more: another of the account's devices
    // confirmed it, so there is nothing to ask about again.
    final gone = result?['error_status'] == 404;
    if (result == null || (result['error'] != null && !gone)) widget.unreadable?.call();
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (gone) {
        _error = t.sharedOperations.proposed.gone;
      } else if (result == null || result['error'] != null) {
        _error = t.sharedOperations.proposed.unreadable;
      } else {
        _proposal = result;
      }
    });
  }

  Future<void> _accept() async {
    final proposal = _proposal;
    if (proposal == null) return;
    setState(() => _busy = true);
    final bool accepted;
    try {
      accepted = await widget.accept(proposal);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'sharing:proposed', told: true);
      if (mounted) {
        setState(() {
          _busy = false;
          _error = t.sharedOperations.proposed.notTaken;
        });
      }
      return;
    }
    if (!mounted) return;
    if (accepted) {
      Navigator.of(context).pop(true);
      return;
    }
    setState(() {
      _busy = false;
      _error = t.sharedOperations.proposed.noRecord;
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.t.sharedOperations.proposed;
    final proposal = _proposal;
    final theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (proposal != null) ..._summary(context, proposal),
        if (_error != null) ...[const SizedBox(height: Space.lg), Text(_error!, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.error))],
        if (_busy) ...[const SizedBox(height: Space.lg), const Center(child: CircularProgressIndicator())],
        const SizedBox(height: Space.xxl),
        haloDialogFooterRow(
          cancel: TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(context.t.sharedOperations.recoverLater)),
          actions: [FilledButton(onPressed: _busy || proposal == null ? null : _accept, child: Text(strings.accept))],
        ),
      ],
    );
  }

  List<Widget> _summary(BuildContext context, Map<String, dynamic> proposal) {
    final strings = context.t.sharedOperations.proposed;
    final record = asQsonMap(proposal['operation']);
    final title = record == null ? null : asQsonString(record['title']);
    final call = record == null ? null : asQsonString(record['stationCall']);
    final qsos = proposal['qsos'] is List ? (proposal['qsos'] as List).length : 0;
    // Every carrier's copy of each row: one name per device.
    final kept = <String, String>{};
    for (final row in (proposal['members'] is List ? proposal['members'] as List : const <Object?>[]).whereType<Map<dynamic, dynamic>>()) {
      final name = asQsonString(row['call']) ?? asQsonString(row['deviceName']);
      final tag = asQsonString(row['deviceTag']);
      if (name != null && tag != null) kept[tag] = name;
    }
    return [
      if (title != null && title.isNotEmpty) Text(title, style: Theme.of(context).textTheme.titleMedium),
      if (call != null && call.isNotEmpty) Text(strings.station(call: call)),
      Text(strings.qsos(count: qsos)),
      if (kept.isNotEmpty) Text(strings.members(calls: (kept.values.toSet().toList()..sort()).join(', '))),
      const SizedBox(height: Space.lg),
      Text(strings.body),
    ];
  }
}
