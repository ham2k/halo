// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A replacement for the owner's lost device getting a shared log back from
// the room (docs/design/shared-operations.md §6.4, §6.6). Any peer can name
// an account, so nothing is taken until the operator says to recover it,
// once per operation.

import 'dart:async';

import 'package:halo_i18n/halo_i18n.dart';

import '../config/experiments.dart' show kSharedOperationsExperiment;
import 'error_reporting_service.dart';
import 'halo_services.dart';
import 'peer/peer_service.dart' show PeerRecoveryOffer;
import 'shared_operations_service.dart';
import 'status_bar_service.dart';

/// Asks the operator whether to recover each time a device
/// nearby offers one of this account's shared operations. Recover is kept
/// for the operation, and the meeting under way brings the log; Not now
/// leaves the question for the next meeting.
void listenForRecoveryOffers(HaLoServices services, [Stream<PeerRecoveryOffer>? offers]) {
  (offers ?? services.peerService.recoveryOffers).listen((offer) {
    final account = offer.accountTag;
    if (account == null || !services.settings.experimentEnabled(kSharedOperationsExperiment)) return;
    final strings = t.sharedOperations;
    final key = '$_keyPrefix${offer.operation}';
    final title = offer.title;
    services.statusBar.showNotice(
      key: key,
      icon: 'account-group',
      // Its actions are the point of it, and none survives a restart; the
      // question comes again at the next meeting.
      persist: false,
      text: title == null ? strings.recoverAnyFrom(device: offer.deviceName) : strings.recoverFrom(title: title, device: offer.deviceName),
      actions: [
        StatusBarAction(
          label: strings.recover,
          primary: true,
          onTap: () {
            services.statusBar.dismissNotice(key);
            unawaited(
              services.sharedOperations
                  .confirmRecovery(offer.operation, account)
                  .catchError((Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'sharing:recover')),
            );
          },
        ),
        StatusBarAction(label: strings.recoverLater, onTap: () => services.statusBar.dismissNotice(key)),
      ],
    );
  }, onError: (Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'sharing:recover'));
}

const _keyPrefix = 'sharing:recover:';
