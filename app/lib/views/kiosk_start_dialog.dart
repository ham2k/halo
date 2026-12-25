// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The way into kiosk mode (docs/design/kiosk.md § Starting), opened by the
// KIOSK command: which operation to lock this device to, what whoever finds
// it there may do, and the PIN that ends it.

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../services/error_reporting_service.dart';
import '../services/halo_services.dart';
import '../services/kiosk/kiosk_mode.dart' show kioskPinIsValid;
import '../services/shared_operations_service.dart' show SharedOperationsServices;
import '../services/window_chrome_service.dart';
import '../tools/operation_title.dart';
import 'operation_dialogs.dart' show formatShortDate;

/// An operation a kiosk can open: [sinceMillis] is when it got here, created
/// on this device's account or shared with it, and [canLog] whether this
/// device may log into it.
typedef KioskChoice = ({Operation operation, int sinceMillis, bool canLog});

/// The operations a kiosk can open, the last one created or shared first.
Future<List<KioskChoice>> kioskChoices(HaLoServices services) async {
  final maker = services.db.recordMaker?.call();
  final memberships = {for (final row in await services.sharedOperations.all()) row.uuid: row};
  final choices = <KioskChoice>[];
  for (final operation in await services.operations.watchAll().first) {
    final access = memberAccessOf(memberships[operation.uuid], maker);
    // Its own member row is the only trace of when a device joined.
    final joined = access == null || maker == null ? null : (await services.sharedOperations.member(operation.uuid, maker.deviceTag))?['requestedAt'];
    choices.add((
      operation: operation,
      sinceMillis: math.max(operation.createdAtMillis ?? 0, joined is String ? DateTime.tryParse(joined)?.millisecondsSinceEpoch ?? 0 : 0),
      canLog: access == null || access.atLeast('log'),
    ));
  }
  return choices..sort((a, b) => b.sinceMillis.compareTo(a.sinceMillis));
}

/// Asks how the kiosk is to be, and starts it. The log is read first, so the
/// dialog opens at the height it keeps.
Future<void> showKioskStart(BuildContext context, HaLoServices services) async {
  final choices = await kioskChoices(services);
  if (!context.mounted) return;
  await showHaloDialog<void>(
    context: context,
    builder: (_) => KioskStartDialog(services: services, choices: choices),
  );
}

class KioskStartDialog extends StatefulWidget {
  const KioskStartDialog({super.key, required this.services, required this.choices});

  final HaLoServices services;
  final List<KioskChoice> choices;

  @override
  State<KioskStartDialog> createState() => _KioskStartDialogState();
}

class _KioskStartDialogState extends State<KioskStartDialog> {
  late KioskChoice? _chosen = widget.choices.firstOrNull;

  /// What was picked, which a shared operation may not grant: see [_canLog].
  bool _wantsLog = true;

  bool _keepOnScreen = WindowChromeService.canKeepOnScreen;

  final _pin = TextEditingController();
  final _pinAgain = TextEditingController();
  bool _starting = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    for (final pin in [_pin, _pinAgain]) {
      pin.addListener(() => setState(() {}));
    }
  }

  @override
  void dispose() {
    _pin.dispose();
    _pinAgain.dispose();
    super.dispose();
  }

  bool get _canLog => _wantsLog && (_chosen?.canLog ?? false);

  bool get _ready => !_starting && _chosen != null && kioskPinIsValid(_pin.text) && _pin.text == _pinAgain.text;

  Future<void> _choose() async {
    final chosen = await showHaloDialog<KioskChoice>(
      context: context,
      builder: (_) => _OperationPicker(choices: widget.choices, chosen: _chosen?.operation.uuid),
    );
    if (chosen != null && mounted) setState(() => _chosen = chosen);
  }

  /// Never closes itself: starting takes down everything over the first
  /// route, this dialog with it (`KioskHome`), and only a failure comes back
  /// to it.
  Future<void> _start() async {
    final chosen = _chosen;
    if (!_ready || chosen == null) return;
    setState(() {
      _starting = true;
      _failed = false;
    });
    try {
      await widget.services.kiosk.start(pin: _pin.text, operationUuid: chosen.operation.uuid, canLog: _canLog, keepOnScreen: _keepOnScreen);
    } catch (error, stack) {
      ErrorReportingService.report(error, stack, context: 'kiosk:start', told: true);
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _starting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.kiosk;
    final theme = Theme.of(context);
    final chosen = _chosen;

    final list = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Inset(child: Text(t.intro)),
        SectionHeader(t.operation),
        if (chosen == null)
          ListTile(title: Text(t.noOperation))
        else ...[
          ListTile(
            title: _operationTitle(context, chosen.operation),
            subtitle: _operationSubtitle(chosen.operation),
            trailing: Icon(MdiIcons.chevronDown),
            onTap: () => unawaited(_choose()),
          ),
          SectionHeader(t.access),
          RadioGroup<bool>(
            groupValue: _canLog,
            onChanged: (value) => setState(() => _wantsLog = value ?? false),
            child: Column(
              children: [
                RadioListTile<bool>(value: false, title: Text(t.viewer), subtitle: Text(t.viewerDescription)),
                RadioListTile<bool>(
                  value: true,
                  enabled: chosen.canLog,
                  title: Text(t.logger),
                  subtitle: Text(chosen.canLog ? t.loggerDescription : t.viewerOnly),
                ),
              ],
            ),
          ),
          ?_keepOnScreenRow(),
          SectionHeader(t.pin),
          _Inset(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Space.lg,
              children: [
                _pinField(_pin, label: t.pin, help: t.pinHelp),
                _pinField(
                  _pinAgain,
                  label: t.pinAgain,
                  // Not while the second is still a beginning of the first.
                  error: _pin.text.startsWith(_pinAgain.text) ? null : t.pinMismatch,
                  onSubmitted: _start,
                ),
                Row(
                  spacing: Space.md,
                  children: [
                    Icon(MdiIcons.alertCircleOutline, color: theme.colorScheme.error),
                    Expanded(child: Text(t.closingEnds)),
                  ],
                ),
                if (_failed) Text(t.startFailed, style: TextStyle(color: theme.colorScheme.error)),
              ],
            ),
          ),
        ],
      ],
    );

    return HaloDialog(
      wide: true,
      list: true,
      title: Text(t.title),
      content: list,
      cancel: TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.t.common.cancel)),
      actions: [FilledButton.icon(icon: Icon(MdiIcons.lock), label: Text(t.start), onPressed: _ready ? () => unawaited(_start()) : null)],
    );
  }

  /// What this platform can do about the app being left or closed; on iOS, how
  /// the owner does it, since only a person can start Guided Access.
  Widget? _keepOnScreenRow() {
    final t = context.t.kiosk;
    if (isWebPlatform) return null;
    if (!WindowChromeService.canKeepOnScreen) return ListTile(title: Text(t.keepOnScreen), subtitle: Text(t.keepOnScreenIos));
    return SwitchListTile(
      title: Text(t.keepOnScreen),
      subtitle: Text(switch (defaultTargetPlatform) {
        TargetPlatform.macOS => t.keepOnScreenMacos,
        TargetPlatform.android => t.keepOnScreenAndroid,
        _ => t.keepOnScreenDesktop,
      }),
      value: _keepOnScreen,
      onChanged: (value) => setState(() => _keepOnScreen = value),
    );
  }

  Widget _pinField(TextEditingController controller, {required String label, String? help, String? error, Future<void> Function()? onSubmitted}) =>
      SecretTextField(
        controller: controller,
        keyboardType: TextInputType.number,
        // Never offered to a password manager: it would keep the PIN on the
        // very device the PIN protects.
        autofillHints: null,
        tabToEye: false,
        decoration: InputDecoration(labelText: label, helperText: help, errorText: error, border: const OutlineInputBorder()),
        onSubmitted: onSubmitted == null ? null : (_) => unawaited(onSubmitted()),
      );
}

/// [child] where the rows beside it start. A widget of its own, to read the
/// inset from inside the dialog's list, which is what sets it.
class _Inset extends StatelessWidget {
  const _Inset({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: (ListTileTheme.of(context).contentPadding ?? EdgeInsets.zero).add(const EdgeInsets.symmetric(vertical: Space.md)),
    child: child,
  );
}

/// Pops with the operation picked, or null.
class _OperationPicker extends StatelessWidget {
  const _OperationPicker({required this.choices, required this.chosen});

  final List<KioskChoice> choices;
  final String? chosen;

  @override
  Widget build(BuildContext context) => HaloDialog(
    wide: true,
    contentPadding: EdgeInsets.zero,
    title: Text(context.t.kiosk.operation),
    content: SizedBox(
      width: double.infinity,
      height: 420,
      child: ListView.builder(
        itemCount: choices.length,
        itemBuilder: (context, index) {
          final choice = choices[index];
          return ListTile(
            title: _operationTitle(context, choice.operation),
            subtitle: _operationSubtitle(choice.operation),
            selected: choice.operation.uuid == chosen,
            onTap: () => Navigator.of(context).pop(choice),
          );
        },
      ),
    ),
    cancel: TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.t.common.cancel)),
  );
}

Widget _operationTitle(BuildContext context, Operation operation) => Text.rich(
  TextSpan(
    children: [
      TextSpan(
        text: operation.stationCall,
        style: const TextStyle(fontWeight: FontWeight.w800, fontFamily: 'RobotoMono'),
      ),
      TextSpan(text: ' ${displayTitleFor(context, operation)}'),
    ],
  ),
  maxLines: 1,
  overflow: TextOverflow.ellipsis,
);

Widget? _operationSubtitle(Operation operation) {
  final created = operation.createdAtMillis;
  final when = operation.startAtMax ?? (created == null ? null : DateTime.fromMillisecondsSinceEpoch(created, isUtc: true));
  final parts = [if (when != null) formatShortDate(when), if (displaySubtitleFor(operation) case final refs when refs.isNotEmpty) refs];
  return parts.isEmpty ? null : Text(parts.join(' • '), maxLines: 1, overflow: TextOverflow.ellipsis);
}
