// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The amplifier beside a Power field: what it makes of the radio's power, and
// its Operate key (docs/design/cat.md § Amplifiers, "Output is estimated").

import 'package:halo_i18n/halo_i18n.dart';
import 'package:material_ui/material_ui.dart';

import 'logging_controls_types.dart';
import 'spacing.dart';
import 'theme.dart';

/// [amplifier]'s name over the watts it makes of the ones in [power], as they are typed, then its
/// Operate switch, always to their right. While it is not connected or not answering it says so,
/// with no switch.
class AmplifierControls extends StatelessWidget {
  const AmplifierControls({super.key, required this.amplifier, required this.power, required this.band, this.color, this.fill, this.canRequestFocus = true});

  final AmplifierHookup amplifier;

  /// The Power field's text: the radio's own watts.
  final TextEditingController power;

  /// The band those watts go out on, null for one not known.
  final String? band;

  /// What is drawn on the row, and the row's own fill, where that is not the theme's surface.
  final Color? color;
  final Color? fill;

  /// Whether the switch is a stop for Tab.
  final bool canRequestFocus;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Flexible(
        child: ListenableBuilder(
          listenable: power,
          builder: (context, _) {
            final drive = num.tryParse(power.text.trim());
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  amplifier.name,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: TextStyle(fontSize: 10, height: tightFieldsOf(context) ? 1.2 : null, color: color),
                ),
                Text(
                  !amplifier.connected
                      ? t.loggingControls.amplifierNotConnected
                      : amplifier.operating == null
                      ? t.loggingControls.amplifierNotAnswering
                      : drive == null
                      ? '—'
                      : t.loggingControls.amplifierOutput(watts: amplifier.outputFor(drive, band)),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: TextStyle(color: color),
                ),
              ],
            );
          },
        ),
      ),
      if (amplifier.operating case final operating?) ...[
        const SizedBox(width: Space.md),
        _OperateSwitch(operating: operating, onPressed: amplifier.onOperate, color: color, fill: fill, canRequestFocus: canRequestFocus),
      ],
    ],
  );
}

/// The amplifier's Operate key as a switch: on in operate, off in standby. It moves when the
/// amplifier says it has, not when it is pressed.
class _OperateSwitch extends StatelessWidget {
  const _OperateSwitch({required this.operating, required this.onPressed, required this.color, required this.fill, required this.canRequestFocus});

  final bool operating;
  final VoidCallback onPressed;
  final Color? color;
  final Color? fill;
  final bool canRequestFocus;

  @override
  Widget build(BuildContext context) => ExcludeFocus(
    excluding: !canRequestFocus,
    child: MergeSemantics(
      child: Semantics(
        identifier: 'action.amplifierOperate',
        // Said, not drawn: the row has no room for it beside the watts.
        label: t.loggingControls.amplifierOperate,
        child: Switch(
          key: const ValueKey('amplifierOperateSwitch'),
          value: operating,
          onChanged: (_) => onPressed(),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          activeThumbColor: fill,
          activeTrackColor: color,
          inactiveThumbColor: color,
          inactiveTrackColor: fill,
          trackOutlineColor: color == null ? null : WidgetStatePropertyAll(color),
        ),
      ),
    ),
  );
}
