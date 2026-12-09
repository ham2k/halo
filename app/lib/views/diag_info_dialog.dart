// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// DIAGINFO's pane: the report as it will be sent, with Copy, and Send to
// server, which uploads it as a diagnostic.

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../services/connectivity_service.dart';
import '../services/diag_info.dart';
import '../services/error_reporting_service.dart';
import '../services/halo_services.dart';

/// A pane rather than a dialog: the report runs long, and its footer stays
/// pinned under it. The footer's Done is the way out, so the header carries
/// no X.
Future<void> showDiagInfoDialog(BuildContext context, HaLoServices services) => showModalPane<void>(
  context,
  title: context.t.diagInfo.title,
  scrollable: false,
  closeButton: false,
  fillHeight: true,
  builder: (context) => DiagInfoDialog(services: services),
);

class DiagInfoDialog extends StatefulWidget {
  const DiagInfoDialog({super.key, required this.services});

  final HaLoServices services;

  @override
  State<DiagInfoDialog> createState() => _DiagInfoDialogState();
}

class _DiagInfoDialogState extends State<DiagInfoDialog> {
  /// Gathered once, when the pane opens. The route rebuilds this widget on
  /// every size change; gathering in its builder would run the log's counts
  /// again on each frame of a window resize, and could change the text
  /// between Copy and Send.
  late final Future<String> _report = gatherDiagInfo(widget.services).catchError((Object error, StackTrace stackTrace) {
    ErrorReportingService.report(error, stackTrace, context: 'diaginfo', told: true);
    // By type only: the message can carry a file path, and the OS user's name.
    return 'Could not gather diagnostic information: ${error.runtimeType}';
  });

  /// Once sent, Send stays off: a second tap uploads a duplicate support
  /// has to recognize as one.
  bool _sent = false;

  void _say(String text) => ScaffoldMessenger.of(context).showSnackBar(haloSnackBar(text));

  Future<void> _copy(String report) async {
    try {
      await Clipboard.setData(ClipboardData(text: report));
    } catch (error, stackTrace) {
      ErrorReportingService.report(error, stackTrace, context: 'diaginfo:copy', told: true);
      if (mounted) _say(context.t.diagInfo.copyFailed);
      return;
    }
    if (mounted) _say(context.t.diagInfo.copied);
  }

  /// Says "sent" only when a real backend took it, while online. Offline, the
  /// Sentry transport on Windows, Linux and web drops the event rather than
  /// queueing it, and `diagnostic` is true for the no-op backend of a build
  /// that has none: either way the operator would wait on support for a
  /// report that never left the device.
  void _send(String report) {
    final t = context.t.diagInfo;
    if (ConnectivityService.isOffline) return _say(t.offline);
    if (!ErrorReportingService.reportingEnabled) return _say(t.notSent);
    if (!ErrorReportingService.diagnostic(title: 'DIAGINFO', body: report)) return _say(t.sendFailed);
    setState(() => _sent = true);
    _say(t.sent);
  }

  @override
  Widget build(BuildContext context) {
    final side = haloDialogSideInset(context);
    return FutureBuilder<String>(
      future: _report,
      builder: (context, snapshot) {
        final report = snapshot.data;
        return Column(
          children: [
            Expanded(
              child: report == null
                  ? Center(child: Text(context.t.diagInfo.gathering))
                  : SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(side, Space.md, side, Space.xl),
                      child: HaloMarkdown(data: report, selectable: true),
                    ),
            ),
            haloDialogFooterBand(
              context,
              // The tools slot is Expanded; the bar keeps both at its leading
              // edge, and stacks them where the row is too narrow for both.
              tools: OverflowBar(
                alignment: MainAxisAlignment.start,
                spacing: Space.md,
                children: [
                  TextButton(onPressed: report == null ? null : () => unawaited(_copy(report)), child: Text(context.t.diagInfo.copy)),
                  TextButton(onPressed: report == null || _sent ? null : () => _send(report), child: Text(context.t.diagInfo.send)),
                ],
              ),
              cancel: TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.t.common.done)),
            ),
          ],
        );
      },
    );
  }
}
