// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Asking the operator before a replacement for the owner's lost device takes
// a shared log from the room (docs/design/shared-operations.md §6.6). The
// traps: a Recover that keeps nothing, so the log never comes; a Not now
// that recovers anyway; and a recovery kept for an account other than the
// one the offer was made under.

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/config/experiments.dart';
import 'package:ham2k_logger/services/halo_services.dart';
import 'package:ham2k_logger/services/peer/peer_service.dart';
import 'package:ham2k_logger/services/recovery_notices.dart';
import 'package:ham2k_logger/services/shared_operations_service.dart';
import 'package:ham2k_logger/services/status_bar_service.dart';

import '../support/halo_harness.dart';

const _op = '7f3c2a10-0000-4000-8000-000000000002';
const _account = 'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa';

void main() {
  late StreamController<PeerRecoveryOffer> offers;

  Future<HaLoServices> listening({bool experiment = true}) async {
    final services = (await makeHaLoServices()).services;
    await services.settings.setExperimentEnabled(kSharedOperationsExperiment, experiment);
    offers = StreamController<PeerRecoveryOffer>();
    addTearDown(offers.close);
    listenForRecoveryOffers(services, offers.stream);
    return services;
  }

  Future<StatusBarNotice?> offered(HaLoServices services, {String? title = 'Field Day', String? accountTag = _account}) async {
    offers.add((operation: _op, title: title, deviceName: 'Member Phone', accountTag: accountTag));
    await pumpEventQueue();
    return services.statusBar.activeNotices.where((n) => n.key.endsWith(_op)).firstOrNull;
  }

  test('it asks, naming the operation and the device, and Recover is kept for the account offered under', () async {
    final services = await listening();
    final notice = (await offered(services))!;
    expect(notice.text, t.sharedOperations.recoverFrom(title: 'Field Day', device: 'Member Phone'));
    expect(notice.actions.map((a) => a.label), [t.sharedOperations.recover, t.sharedOperations.recoverLater]);

    notice.actions.first.onTap();
    await pumpEventQueue();
    expect(await services.sharedOperations.recovering(_op, _account), isTrue);
    expect(services.statusBar.activeNotices.where((n) => n.key.endsWith(_op)), isEmpty);
  });

  test('Not now keeps nothing, so the next meeting asks again', () async {
    final services = await listening();
    (await offered(services))!.actions.last.onTap();
    await pumpEventQueue();
    expect(await services.sharedOperations.recovering(_op, _account), isFalse);
    expect(services.statusBar.activeNotices.where((n) => n.key.endsWith(_op)), isEmpty);
    expect(await offered(services), isNotNull);
  });

  test('an untitled operation is asked about all the same', () async {
    final services = await listening();
    expect((await offered(services, title: null))!.text, t.sharedOperations.recoverAnyFrom(device: 'Member Phone'));
  });

  test('offers of one operation after another leave three questions, and the notices already up', () async {
    final services = await listening();
    services.statusBar.showNotice(key: 'other', text: 'Radio disconnected');
    for (var i = 0; i < 200; i++) {
      offers.add((operation: 'made-up-$i', title: 'Field Day', deviceName: 'Member Phone', accountTag: _account));
    }
    await pumpEventQueue();
    expect(services.statusBar.activeNotices.map((n) => n.key), ['other', for (var i = 0; i < 3; i++) 'sharing:recover:made-up-$i']);

    // Answered, a question makes room for the next offer.
    services.statusBar.activeNotices.last.actions.last.onTap();
    expect(await offered(services), isNotNull);
  });

  test('nothing while the experiment is off, or with no account to recover for', () async {
    expect(await offered(await listening(experiment: false)), isNull);
    expect(await offered(await listening(), accountTag: null), isNull);
  });
}
