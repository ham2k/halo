// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A radio's RIT and XIT under its frequency: each switched by a tap, the offset beside it, nudged
// by the arrows and cleared. Shown only for a radio whose driver reads them (docs/design/cat.md).

import 'package:material_ui/material_ui.dart';
import 'package:halo_widgets/halo_widgets.dart';

import 'package:halo_i18n/halo_i18n.dart';
import '../../../services/cat/equipment.dart';
import '../../../services/cat/rit_xit_keys.dart' show ritXitStepHz;
import 'radio_faces.dart';

/// An offset as the row shows it: signed, in kHz to the hertz, as a rig's own clarifier reads.
String ritXitOffsetText(int hz) => '${hz < 0 ? '−' : '+'}${(hz.abs() / 1000).toStringAsFixed(3)}';

class RadioRitXitRow extends StatelessWidget {
  final RitXit ritXit;
  final String? mode;
  final RadioPalette palette;
  final double height;

  /// Asks for a change from what the radio last reported; null shows the row without controls.
  final void Function(RitXit Function(RitXit now) change)? onChange;

  const RadioRitXitRow({super.key, required this.ritXit, required this.mode, required this.palette, required this.height, this.onChange});

  @override
  Widget build(BuildContext context) {
    final l = t.operation.layout.panels;
    final step = ritXitStepHz(mode);
    final text = Theme.of(context).textTheme.labelMedium?.copyWith(color: palette.label, fontFeatures: const [FontFeature.tabularFigures()]);
    return SizedBox(
      height: height,
      child: Row(
        children: [
          // The switches give way to the buttons in a narrow pane: a Flex's two offsets beside them
          // run wider than the annunciators above.
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _toggle(
                      context,
                      l.radioRit,
                      on: ritXit.rit,
                      offset: ritXit.shared ? null : ritXit.ritHz,
                      change: ritXit.ritSwitches ? (now) => now.copyWith(rit: !now.rit) : null,
                    ),
                    const SizedBox(width: Space.xs),
                    _toggle(
                      context,
                      l.radioXit,
                      on: ritXit.xit,
                      offset: ritXit.shared ? null : ritXit.xitHz,
                      change: ritXit.xitSwitches ? (now) => now.copyWith(xit: !now.xit) : null,
                    ),
                    if (ritXit.shared) ...[const SizedBox(width: Space.sm), Text(ritXitOffsetText(ritXit.ritHz), style: text)],
                  ],
                ),
              ),
            ),
          ),
          _button(context, MdiIcons.minus, l.radioRitXitDown(hz: step), (now) => now.nudged(-step)),
          _button(context, MdiIcons.plus, l.radioRitXitUp(hz: step), (now) => now.nudged(step)),
          _button(context, MdiIcons.close, l.radioRitXitClear, (now) => now.cleared()),
        ],
      ),
    );
  }

  /// A null [change]: a switch the radio's CAT cannot throw, shown as the radio reports it.
  Widget _toggle(BuildContext context, String name, {required bool on, required int? offset, required RitXit Function(RitXit)? change}) {
    final onTap = onChange == null || change == null ? null : () => onChange!(change);
    final scheme = Theme.of(context).colorScheme;
    final label = offset == null ? name : '$name ${ritXitOffsetText(offset)}';
    return Semantics(
      button: onTap != null,
      toggled: on,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(height / 2),
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: Space.sm),
          decoration: BoxDecoration(
            // Lit as the rig's own RIT lamp is; off, an outline that still says the control is there.
            color: on ? scheme.secondaryContainer : null,
            border: on ? null : Border.all(color: palette.label.withValues(alpha: 0.5)),
            borderRadius: BorderRadius.circular(height / 2),
          ),
          child: ExcludeSemantics(
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: on ? scheme.onSecondaryContainer : palette.label,
                fontWeight: on ? FontWeight.w700 : null,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _button(BuildContext context, IconData icon, String label, RitXit Function(RitXit) change) {
    final onPressed = onChange == null ? null : () => onChange!(change);
    return Semantics(
      label: label,
      button: true,
      onTap: onPressed,
      excludeSemantics: true,
      child: IconButton(
        icon: Icon(icon, size: height * 0.8, color: palette.label),
        padding: EdgeInsets.zero,
        constraints: BoxConstraints.tightFor(width: height + Space.xs, height: height),
        onPressed: onPressed,
        style: IconButton.styleFrom(tapTargetSize: MaterialTapTargetSize.shrinkWrap),
      ),
    );
  }
}
