// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A replacement for the owner's lost device getting a shared log back from
// the room (docs/design/shared-operations.md §6.4, §6.6), or from what
// members' devices carried up to LoFi (§4.4). Any member can name an
// account, so nothing is taken until the operator says to recover it.

import 'dart:async';

import 'package:halo_core/halo_core.dart' show ProposedOperation;
import 'package:halo_i18n/halo_i18n.dart';

import '../config/experiments.dart' show kSharedOperationsExperiment;
import '../config/navigation.dart' show navigatorKey;
import '../views/operation/proposed_operation_dialog.dart';
import 'error_reporting_service.dart';
import 'halo_services.dart';
import 'peer/peer_service.dart' show PeerRecoveryOffer;
import 'shared_operations_service.dart';
import 'status_bar_service.dart';

/// Asks the operator whether to recover each time a device
/// nearby offers one of this account's shared operations. Recover is kept
/// for the operation, and the meeting under way brings the log; Not now
/// leaves the question for the next meeting. So does an offer that finds
/// [_maxAsked] others waiting: any device on the network can make them, and
/// each would push the notices the operator needs out of the way.
void listenForRecoveryOffers(HaLoServices services, [Stream<PeerRecoveryOffer>? offers]) {
  (offers ?? services.peerService.recoveryOffers).listen((offer) {
    final account = offer.accountTag;
    if (account == null || !services.settings.experimentEnabled(kSharedOperationsExperiment)) return;
    final strings = t.sharedOperations;
    final key = '$_keyPrefix${offer.operation}';
    if (services.statusBar.activeNotices.where((n) => n.key.startsWith(_keyPrefix) && n.key != key).length >= _maxAsked) return;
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
const _maxAsked = 3;

/// Asks the operator to review each operation of this account that
/// members' devices kept while its devices were away and this one does not
/// hold, once per launch ([ProposedOperations]). Review shows what they
/// kept; Accept takes the log, and account sync's upload confirms it.
void listenForProposedOperations(HaLoServices services, [Stream<ProposedOperation>? asks]) {
  (asks ?? services.proposedOperationAsks).listen((proposed) {
    final strings = t.sharedOperations.proposed;
    final key = '$_proposedKeyPrefix${proposed.uuid}';
    final title = proposed.title;
    services.statusBar.showNotice(
      key: key,
      icon: 'account-group',
      // Its Review is the point of it, and the question comes again at the
      // next launch while LoFi still lists the operation.
      persist: false,
      text: title == null || title.isEmpty ? strings.keptAny : strings.kept(title: title),
      actions: [
        StatusBarAction(
          label: strings.review,
          primary: true,
          onTap: () {
            final context = navigatorKey.currentContext;
            if (context == null) return;
            services.statusBar.dismissNotice(key);
            showProposedOperationDialog(
              context,
              load: () => services.extensions.getProposedOperation(proposed.uuid),
              accept: services.proposedOperations.accept,
              unreadable: () => services.proposedOperations.askAgain(proposed.uuid),
            ).catchError((Object e, StackTrace st) {
              ErrorReportingService.report(e, st, context: 'sharing:proposed');
              return null;
            });
          },
        ),
      ],
    );
  }, onError: (Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'sharing:proposed'));
}

const _proposedKeyPrefix = 'sharing:proposed:';
