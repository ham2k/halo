// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What a push row says after a push that did not finish. The row's own
// status counts only what is still due, so beside "1 failed" a push that
// sent four of five reads as if nothing went: the failure text carries the
// count that did, taken from that push alone, never from the row's totals,
// which an edit to a sent contact puts back among the due.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart' show reviewSetUuid;
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/config/experiments.dart';
import 'package:ham2k_logger/services/transfer_service.dart';
import 'package:ham2k_logger/views/operation/operation_push_section.dart';

import '../support/halo_test_support.dart';

void main() {
  final push = t.operation.export.push;

  PushOutcome outcome({int sent = 0, Map<String, String> failures = const {}}) => PushOutcome()
    ..sent = sent
    ..failures.addAll(failures);

  test('a push refused in part says what went beside what was refused', () {
    expect(pushFailureText(push, (outcome: outcome(sent: 4, failures: {'q5': 'Bad callsign'}), error: null)), '4 QSOs sent · 1 failed: Bad callsign');
  });

  test('a push that stopped after some went says so before what stopped it', () {
    expect(pushFailureText(push, (outcome: outcome(sent: 1), error: const PushTimedOut())), '1 QSO sent · ${push.timedOut}');
  });

  test('a push that sent nothing names no count', () {
    expect(pushFailureText(push, (outcome: outcome(failures: {'q1': 'Bad callsign'}), error: null)), '1 failed: Bad callsign');
  });

  // The Review action goes to the Logs view, which only EXP LOGS puts on the
  // rail: offered without it, it leads to a destination that is not there,
  // and a push keeps no set for it to open (TransferService).
  test('a refused push offers its Review Set only where the Logs view can open it', () async {
    final h = await makeHaLoServices();
    await h.settings.setExperimentEnabled(kPushExperiment, true);
    final model = PushServicesModel(h.services, () async => null);
    addTearDown(model.dispose);
    const row = PushServiceStatus(
      hookKey: 'echo',
      service: 'echo',
      label: 'Echo',
      due: [],
      sent: 0,
      destination: TransferDestination(id: 'n0dev', label: 'N0DEV'),
    );
    final setUuid = reviewSetUuid(TransferService.reviewSource('echo:n0dev'));

    expect(model.reviewSetFor(row), isNull, reason: 'no push has failed');
    model.failures[row.key] = (outcome: outcome(failures: {'q1': 'Bad callsign'}), error: null);
    expect(model.reviewSetFor(row), isNull, reason: 'with EXP LOGS off there is no Logs view to open it in');
    await h.settings.setExperimentEnabled('logs', true) /* stored key, see experiments.yaml */;
    expect(model.reviewSetFor(row), setUuid);

    model.failures[row.key] = (outcome: outcome(failures: {'q1': 'Bad callsign'})..reviewNotWritten = true, error: null);
    expect(model.reviewSetFor(row), isNull, reason: 'the set holds none of what this push refused');
  });
}
