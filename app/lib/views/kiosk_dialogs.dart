// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The two questions a kiosk's header asks (docs/design/kiosk.md § The
// header): the PIN that ends kiosk mode, and whether to put the settings
// back.

import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../services/error_reporting_service.dart';
import '../services/kiosk/kiosk_mode.dart';
import 'header_action_button.dart';

/// The way out of kiosk mode: a lock, asking for the PIN.
Widget kioskLockButton(BuildContext context, KioskMode kiosk) => headerActionButton(
  context,
  icon: MdiIcons.lock,
  label: context.t.kiosk.leave,
  labeled: false,
  onPressed: () => unawaited(
    showHaloDialog<void>(
      context: context,
      builder: (_) => _KioskPinDialog(kiosk: kiosk),
    ),
  ),
);

/// Asks, then puts the settings back as they were when kiosk mode started.
Future<void> confirmKioskReset(BuildContext context, KioskMode kiosk) async {
  final confirmed = await showHaloDialog<bool>(
    context: context,
    builder: (context) => HaloDialog(
      title: Text(context.t.kiosk.reset),
      content: Text(context.t.kiosk.resetBody),
      cancel: TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(context.t.common.cancel)),
      actions: [FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(context.t.kiosk.resetAction))],
    ),
  );
  if (confirmed == true) await kiosk.resetSettings();
}

/// Never closes itself on the right PIN: leaving kiosk mode takes down
/// everything over the first route, this dialog with it (`KioskHome`), and a
/// pop of its own would then close what is under it.
class _KioskPinDialog extends StatefulWidget {
  const _KioskPinDialog({required this.kiosk});

  final KioskMode kiosk;

  @override
  State<_KioskPinDialog> createState() => _KioskPinDialogState();
}

class _KioskPinDialogState extends State<_KioskPinDialog> {
  final _pin = TextEditingController();
  final _focus = FocusNode();
  Timer? _ticking;
  bool _checking = false;
  bool _wrong = false;

  @override
  void initState() {
    super.initState();
    _countDown();
  }

  @override
  void dispose() {
    _ticking?.cancel();
    _pin.dispose();
    _focus.dispose();
    super.dispose();
  }

  /// Redraws every second while a try has to wait, so the wait is seen to
  /// pass and the button comes back by itself.
  void _countDown() {
    _ticking?.cancel();
    if (widget.kiosk.waitBeforeTry == Duration.zero) return;
    _ticking = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (widget.kiosk.waitBeforeTry == Duration.zero) timer.cancel();
      setState(() {});
    });
  }

  Future<void> _unlock() async {
    if (_checking || _pin.text.isEmpty || widget.kiosk.waitBeforeTry > Duration.zero) return;
    setState(() => _checking = true);
    try {
      final (:unlocked, wait: _) = await widget.kiosk.unlock(_pin.text);
      if (unlocked || !mounted) return;
      _wrong = true;
      _pin.clear();
      // With accessibility on, a browser's Enter leaves the field drawn as
      // focused and typing going nowhere, until it is let go and taken again.
      if (kIsWeb) _focus.unfocus();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focus.requestFocus();
      });
      _countDown();
    } catch (error, stack) {
      ErrorReportingService.report(error, stack, context: 'kiosk:unlock');
    } finally {
      if (mounted) setState(() => _checking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.kiosk;
    final wait = widget.kiosk.waitBeforeTry;
    final waiting = wait > Duration.zero;
    final problem = waiting ? t.waitSeconds(seconds: '${(wait.inMilliseconds / 1000).ceil()}') : (_wrong ? t.wrongPin : null);
    return HaloDialog(
      title: Text(t.leave),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Space.lg,
        children: [
          Text(t.leaveBody),
          ListenableBuilder(
            listenable: _pin,
            builder: (context, _) => SecretTextField(
              controller: _pin,
              focusNode: _focus,
              autofocus: true,
              keyboardType: TextInputType.number,
              // Never offered to a password manager: it would keep the PIN
              // on the very device the PIN protects.
              autofillHints: null,
              tabToEye: false,
              // What is wrong goes as the next try is typed, except a wait,
              // which typing does not end.
              decoration: InputDecoration(labelText: t.pin, errorText: waiting || _pin.text.isEmpty ? problem : null),
              onSubmitted: (_) => unawaited(_unlock()),
              // Kept in the field: a wrong PIN's Enter otherwise drops focus,
              // and what is typed next goes nowhere.
              onEditingComplete: () {},
            ),
          ),
        ],
      ),
      cancel: TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.t.common.cancel)),
      actions: [
        ListenableBuilder(
          listenable: _pin,
          builder: (context, _) =>
              FilledButton(onPressed: _checking || waiting || _pin.text.isEmpty ? null : () => unawaited(_unlock()), child: Text(t.leaveAction)),
        ),
      ],
    );
  }
}
