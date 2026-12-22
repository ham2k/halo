// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A membership's end, as the operator hears of it
// (docs/design/shared-operations.md §6.7): the copy offer, which holds the
// operation on this device until it is answered, and word that the
// operation has left it.

import 'dart:async';

import 'package:flutter/foundation.dart' show visibleForTesting;

import 'package:halo_core/halo_core.dart' show SharedOperationEnd, SharedOperationEnding;
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart' show formatNumber;

import '../config/experiments.dart' show kSharedOperationsExperiment;
import 'error_reporting_service.dart';
import 'halo_services.dart';
import 'status_bar_service.dart';

/// Offers the copy of each ended operation this device may keep, and says
/// when one has been removed from this device.
void listenForSharedOperationEndings(HaLoServices services, {Stream<SharedOperationEnding>? offers, Stream<SharedOperationEnding>? purges}) {
  (offers ?? services.sharedOperationCopyOffers).listen((ending) {
    if (services.settings.experimentEnabled(kSharedOperationsExperiment)) _offerCopy(services, ending);
  }, onError: (Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'sharing:copy'));

  (purges ?? services.sharedOperationPurges).listen((ending) {
    if (!services.settings.experimentEnabled(kSharedOperationsExperiment)) return;
    final strings = t.sharedOperations.ended;
    final title = ending.title == null || ending.title!.isEmpty ? strings.untitled : ending.title!;
    // An offer still up has nothing left to answer for.
    services.statusBar.dismissNotice(_copyKey(ending));
    final key = '$_purgedKeyPrefix${ending.uuid}';
    final lost = ending.lost;
    if (lost.isNotEmpty) {
      ErrorReportingService.report(
        StateError('purged ${lost.length} contact(s) of ${ending.uuid} LoFi never took: ${lost.join(', ')}'),
        StackTrace.current,
        context: 'sync:shared purge',
        notice: ErrorNotice(
          services.statusBar,
          key: key,
          text: strings.purgedLost(count: lost.length, n: formatNumber(lost.length), title: title),
        ),
      );
      return;
    }
    services.statusBar.showNotice(
      key: key,
      icon: 'account-group',
      persist: false,
      text: switch (ending.why) {
        'removed' => strings.purgedRemoved(title: title),
        'left' => strings.purgedLeft(title: title),
        _ => strings.purgedEnded(title: title),
      },
    );
  }, onError: (Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'sharing:purge'));
}

/// The copy offer for [ending]; [failed] when an attempt to take it just
/// failed, which asks again, saying so in LoFi's words when [refused] is a
/// refusal the operator can act on.
void _offerCopy(HaLoServices services, SharedOperationEnding ending, {bool failed = false, String? refused}) {
  final strings = t.sharedOperations.ended;
  final key = _copyKey(ending);
  final title = ending.title;
  services.statusBar.showNotice(
    key: key,
    icon: failed ? 'alert-circle' : 'account-group',
    // The offer comes again at the next launch while it stands unanswered.
    persist: false,
    text: failed
        ? (refused == 'no_account' ? strings.noAccount : strings.notKept)(title: title == null || title.isEmpty ? strings.untitled : title)
        : title == null || title.isEmpty
        ? strings.offerAny
        : strings.offer(title: title),
    actions: [
      StatusBarAction(
        label: strings.keep,
        primary: true,
        onTap: () {
          services.statusBar.dismissNotice(key);
          unawaited(_takeCopy(services, ending));
        },
      ),
      StatusBarAction(
        label: strings.noThanks,
        onTap: () {
          services.statusBar.dismissNotice(key);
          unawaited(
            services.sharedSync.declineCopy(ending.uuid).catchError((Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'sharing:copy')),
          );
        },
      ),
    ],
  );
}

Future<void> _takeCopy(HaLoServices services, SharedOperationEnding ending) async {
  try {
    final refused = await services.sharedSync.takeCopy(ending.uuid);
    if (refused == null) return;
    if (SharedOperationEnd.lastingCopyRefusals.contains(refused)) {
      tellCopyRefused(services, ending, refused);
      return;
    }
    _offerCopy(services, ending, failed: true, refused: refused);
  } catch (e, st) {
    // Told by the offer asked again, which carries its answers, as an
    // `ErrorNotice` cannot.
    _offerCopy(services, ending, failed: true);
    ErrorReportingService.report(e, st, context: 'sharing:copy', told: services.statusBar.activeNotices.any((n) => n.key == _copyKey(ending)));
  }
}

/// Says why LoFi will never give [ending]'s copy ([code], one of
/// [SharedOperationEnd.lastingCopyRefusals]). Under a key of its own: the
/// refusal counts as No thanks, so the purge follows within a second and
/// takes down the offer, which would take this with it unread.
@visibleForTesting
void tellCopyRefused(HaLoServices services, SharedOperationEnding ending, String code) {
  final strings = t.sharedOperations.ended;
  final title = ending.title == null || ending.title!.isEmpty ? strings.untitled : ending.title!;
  services.statusBar.dismissNotice(_copyKey(ending));
  services.statusBar.showNotice(
    key: '$_refusedKeyPrefix${ending.uuid}',
    icon: 'alert-circle',
    persist: false,
    text: switch (code) {
      'deleted' => strings.deleted(title: title),
      _ => strings.notEligible(title: title),
    },
  );
}

String _copyKey(SharedOperationEnding ending) => '$_copyKeyPrefix${ending.uuid}';

const _copyKeyPrefix = 'sharing:copy:';
const _purgedKeyPrefix = 'sharing:purged:';
const _refusedKeyPrefix = 'sharing:copy-refused:';
