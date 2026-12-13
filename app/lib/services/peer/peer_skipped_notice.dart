// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Contacts from a paired device that could never be saved here, skipped so
// the rest of its log could arrive (docs/design/peer-network.md §1).

import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart' show formatNumber;

import '../halo_services.dart';
import 'peer_service.dart' show PeerContactsSkipped;

/// One notice per device, its count the total skipped from it this run: a
/// later batch's few must not overwrite an earlier batch's many.
void listenForSkippedPeerContacts(HaLoServices services, [Stream<PeerContactsSkipped>? skipped]) {
  (skipped ?? services.peerService.contactsSkipped).listen((event) {
    services.statusBar.showNotice(
      key: 'peer:skipped:${event.deviceId}',
      icon: 'database-alert',
      text: t.settings.peers.contactsSkipped(count: event.contacts, device: event.deviceName, formatted: formatNumber(event.contacts)),
    );
  });
}
