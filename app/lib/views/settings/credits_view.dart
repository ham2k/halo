// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// About › Credits: who made the app. The lists follow PoLo's Credits screen,
// which the two apps share.

import 'package:flutter/material.dart'; // ignore: deprecated_member_use -- HALO-952 material_ui migration
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';

import '../../services/halo_services.dart';
import '../../services/link_opener.dart' show openExternalUrl;
import '../operation/call_info_panel.dart';

const _sourceUrl = 'https://github.com/ham2k/halo';

Future<void> showCredits(BuildContext context, HaLoServices services) => showModalPane<void>(
  context,
  title: context.t.settings.credits.title,
  closeLabel: context.t.common.close,
  // A modal pane publishes no row inset of its own; without this the section
  // headings and the rows under them land apart.
  builder: (context) => SettingsList(child: CreditsView(services: services)),
);

class CreditsView extends StatelessWidget {
  final HaLoServices services;

  const CreditsView({super.key, required this.services});

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.credits;
    String code(String contributions) => t.codeContributor(contributions: contributions);

    Widget person(String name, String call, String role) => ListTile(
      leading: const Icon(MdiIcons.account),
      title: Text('$name • $call'),
      subtitle: Text(role),
      onTap: () => _showCallInfo(context, call.split('/').first),
      mouseCursor: SystemMouseCursors.click,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ListTile(
          leading: const Icon(MdiIcons.account),
          title: Text(t.createdBy(callsign: 'KI2D')),
          onTap: () => _showCallInfo(context, 'KI2D'),
          mouseCursor: SystemMouseCursors.click,
        ),
        ListTile(
          leading: const Icon(MdiIcons.github),
          title: Text(t.openSource(app: ham2kAppName)),
          subtitle: Text(t.checkOutCode),
          onTap: () => openExternalUrl(_sourceUrl),
          mouseCursor: SystemMouseCursors.click,
        ),
        SectionHeader(t.teamPoLo),
        person('Sebastián Delmont', 'KI2D', t.creator),
        person('Steve Hiscocks', 'M1SDH', t.developer),
        person('Robert Jackson', 'N1RWJ', t.developer),
        person('Alan McDonald', 'VK1AO', t.leadSupport),
        SectionHeader(t.moreContributors),
        // Sorted by callsign.
        person('Phil Kessels', 'DL9PK', code('spotting others')),
        person('Ciemon Dunville', 'G0TRT', t.documentation),
        person('Emma', 'K0UWU/VA2EMZ', code('Wavelog')),
        person('Woody', 'KC1VOP', t.documentation),
        person('Jeff', 'KC6X', code('Deep-linking')),
        person('Forrest Filler', 'KD2MZH', code('Linux window title bar')),
        person('John', 'KQ4URU', code('QSO Party data and rules')),
        person('Ian Renton', 'M0TRT', code('assorted bug fixes')),
        person('Aldo Mendoza', 'NA7DO', code('power controls, confirm QSOs from spots, lots of small fixes')),
        person('Ronald', 'PA4R', code('QRZCALL.EU data lookup')),
        person('Stan', 'W1BOY', code('QSO Party data and rules')),
        person('Marion', 'W1GRL', code('QSO Party data and rules')),
        person('Bryan', 'W1WC', code('QSO Party data and rules')),
        person('Jay Vana', 'W6JSV', code('reorder notes, other small fixes')),
        person('Kevin', 'W8NI', code('QSO Party data and rules')),
      ],
    );
  }

  Future<void> _showCallInfo(BuildContext context, String call) => showModalPane<void>(
    context,
    title: call,
    closeLabel: context.t.common.close,
    // The panel is a ListView and scrolls itself; wrapped in the pane's own
    // scroll view it would sit in unbounded height and lay out blank.
    scrollable: false,
    builder: (context) => _LookedUpCallInfo(services: services, call: call),
  );
}

/// The Call Info panel for a callsign nobody has typed: it runs the lookup
/// itself, offline first so local data answers while the online sources are
/// still in flight.
class _LookedUpCallInfo extends StatefulWidget {
  final HaLoServices services;
  final String call;

  const _LookedUpCallInfo({required this.services, required this.call});

  @override
  State<_LookedUpCallInfo> createState() => _LookedUpCallInfoState();
}

class _LookedUpCallInfoState extends State<_LookedUpCallInfo> {
  late final Operation _operation = operationForCallInfo(widget.services);
  late final Stream<Map<String, dynamic>?> _lookups = _lookUp();

  Stream<Map<String, dynamic>?> _lookUp() async* {
    final extensions = widget.services.extensions;
    yield await extensions.lookupCall(widget.call, qso: const {}, operation: _operation.data, online: false);
    // A null online answer (no sources configured, or offline) must not wipe
    // out what the offline pass already found.
    final online = await extensions.lookupCall(widget.call, qso: const {}, operation: _operation.data);
    if (online != null) yield online;
  }

  @override
  Widget build(BuildContext context) => StreamBuilder<Map<String, dynamic>?>(
    stream: _lookups,
    builder: (context, snapshot) {
      final result = snapshot.data;
      final records = result?['lookups'];
      return CallInfoPanel(
        operation: _operation,
        services: widget.services,
        call: widget.call,
        guess: asQsonMap(result?['guess']),
        lookups: records is List ? records.whereType<Map<dynamic, dynamic>>().map((m) => m.cast<String, dynamic>()).toList() : const [],
      );
    },
  );
}
