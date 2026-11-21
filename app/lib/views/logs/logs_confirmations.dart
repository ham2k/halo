// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A contact's confirmations (`qso.qsl.<medium>`, docs/design/transfer.md §1)
// in the Logs view: a mark in the QSL column, colored by the most trusted
// medium that confirmed it, and the list of them beside the selected
// contact's operation.

part of '../logs_view.dart';

/// One medium that confirmed a contact.
typedef _QslConfirmation = ({String medium, int? receivedOn, int? sentOn});

/// How far a medium's confirmation is trusted, lower first: LoTW is signed by
/// both stations, a paper card is held in hand, QRZ.com and eQSL are a
/// service's word, and anything else (Club Log's match) comes after.
int _qslTrustRank(String medium) => switch (medium) {
  'lotw' => 0,
  'qsl' => 1,
  'qrz' || 'eqsl' => 2,
  _ => 3,
};

/// What confirmed [qso], most trusted first. A medium recorded without
/// `received` (sent, not yet answered) confirms nothing.
List<_QslConfirmation> _qslConfirmationsOf(Qso qso) {
  final qsl = asQsonMap(qso.data['qsl']);
  if (qsl == null) return const [];
  final confirmations = <_QslConfirmation>[
    for (final MapEntry(key: medium, value: value) in qsl.entries)
      if (asQsonMap(value) case final details? when details['received'] == true)
        (medium: medium, receivedOn: asQsonNum(details['receivedOn'])?.toInt(), sentOn: asQsonNum(details['sentOn'])?.toInt()),
  ];
  confirmations.sort((a, b) {
    final byRank = _qslTrustRank(a.medium).compareTo(_qslTrustRank(b.medium));
    return byRank != 0 ? byRank : a.medium.compareTo(b.medium);
  });
  return confirmations;
}

/// The most trusted medium that confirmed [qso], or null: what the QSL
/// column shows and sorts by. One pass, no list: a sort asks it of every
/// contact in the log.
String? _bestQslMedium(Qso qso) {
  final qsl = asQsonMap(qso.data['qsl']);
  if (qsl == null) return null;
  String? best;
  for (final MapEntry(key: medium, value: value) in qsl.entries) {
    if (asQsonMap(value)?['received'] != true) continue;
    if (best == null) {
      best = medium;
      continue;
    }
    final byRank = _qslTrustRank(medium).compareTo(_qslTrustRank(best));
    if (byRank < 0 || (byRank == 0 && medium.compareTo(best) < 0)) best = medium;
  }
  return best;
}

/// Each trust rank's color, from the theme's own roles so both brightnesses
/// read: green for LoTW, the app's teal for a paper card, tertiary for a
/// service's word, muted for the rest.
Color _qslColor(BuildContext context, String medium) => switch (_qslTrustRank(medium)) {
  0 => HaLoColors.of(context).important,
  1 => HaLoColors.of(context).onSurfaceAccent,
  2 => Theme.of(context).colorScheme.tertiary,
  _ => Theme.of(context).colorScheme.onSurfaceVariant,
};

String _qslMediumLabel(BuildContext context, String medium) {
  final t = context.t.home.logs.qsl;
  return switch (medium) {
    'lotw' => t.lotw,
    'qsl' => t.card,
    'qrz' => t.qrz,
    'eqsl' => t.eqsl,
    'clublog' => t.clublog,
    _ => medium,
  };
}

/// The QSL column's cell: a checked box in the most trusted medium's color,
/// nothing for a contact nothing confirmed.
Widget? _qslMark(BuildContext context, Qso qso) {
  final best = _bestQslMedium(qso);
  if (best == null) return null;
  return Semantics(
    label: _qslMediumLabel(context, best),
    child: Icon(MdiIcons.checkboxMarked, size: _logsQslMarkSize, color: _qslColor(context, best)),
  );
}

const double _logsQslMarkSize = 18;

/// The selected contact's confirmations, one per medium, most trusted first:
/// its mark, its name, and when it arrived.
class _QslDetails extends StatelessWidget {
  const _QslDetails({required this.qso, required this.color});

  final Qso qso;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final confirmations = _qslConfirmationsOf(qso);
    if (confirmations.isEmpty) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final style = theme.textTheme.bodyMedium?.copyWith(color: color);
    String? day(int? millis) => millis == null ? null : _dateFormat.format(DateTime.fromMillisecondsSinceEpoch(millis, isUtc: true));
    return Wrap(
      spacing: Space.md,
      runSpacing: Space.xs,
      children: [
        for (final confirmation in confirmations)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(MdiIcons.checkboxMarked, size: _logsQslMarkSize, color: _qslColor(context, confirmation.medium)),
              const SizedBox(width: Space.xs),
              Text([_qslMediumLabel(context, confirmation.medium), ?day(confirmation.receivedOn)].join(' '), style: style),
            ],
          ),
      ],
    );
  }
}
