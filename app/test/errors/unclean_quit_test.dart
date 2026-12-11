// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The mark a quit leaves while its database close runs is the ONLY evidence
// that survives a close which failed or timed out — the engine tears the app
// down as soon as the exit hook returns, so nothing reported in the moment
// gets anywhere. Which makes two mutations invisible everywhere else: a boot
// that never looks at the mark (a lost write nobody ever hears about), and a
// boot that reports without clearing it (every later boot reporting the same
// long-gone quit, and the rate that decides whether the quit path is sound
// becoming meaningless).

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart' show realNowMillis;
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ham2k_logger/services/error_policy.dart';
import 'package:ham2k_logger/services/error_reporting_service.dart';
import 'package:ham2k_logger/services/status_bar_service.dart';
import 'package:ham2k_logger/services/unclean_quit.dart';

import '../support/error_reporting_fakes.dart';

Future<List<String>> capturedPrints(Future<void> Function() body) async {
  final lines = <String>[];
  final previous = debugPrint;
  debugPrint = (message, {wrapWidth}) => lines.add(message ?? '');
  try {
    await body();
  } finally {
    debugPrint = previous;
  }
  return lines;
}

Future<SharedPreferences> _prefs([Map<String, Object> initial = const {}]) async {
  SharedPreferences.setMockInitialValues(initial);
  return SharedPreferences.getInstance();
}

int hoursAgo(int hours) => realNowMillis() - Duration(hours: hours).inMilliseconds;

void main() {
  setUp(ErrorReportingService.resetForTesting);

  test('a mark left by the previous run is reported, once', () async {
    final prefs = await _prefs({quitStageKey: QuitStage.databaseClose.name});

    final lines = await capturedPrints(() => reportUncleanQuit(prefs));

    expect(lines.join('\n'), contains('db:unclean-quit'));
    expect(lastQuitStage(prefs), isNull, reason: 'a second boot must not report it again');
  });

  test('the report names the step that was running, not just "a quit"', () async {
    // The whole point of the stage: a quit wedged in the radio shutdown and a
    // quit that lost a database write are different bugs with different
    // fixes, and a single message for both groups them into one issue where
    // the rarer of the two is never seen.
    final prefs = await _prefs({quitStageKey: QuitStage.cat.name});

    final lines = await capturedPrints(() => reportUncleanQuit(prefs));

    expect(lines.join('\n'), contains('radios'));
    expect(lines.join('\n'), contains('db:unclean-quit:cat'));
  });

  test("an older build's bare mark still reports, as the close it meant", () async {
    // The bool was only ever written in front of the close. An operator
    // upgrading into this build carries one from their last quit, and a boot
    // that only understood the new key would drop it silently.
    final prefs = await _prefs({uncleanQuitKey: true});

    final lines = await capturedPrints(() => reportUncleanQuit(prefs));

    expect(lines.join('\n'), contains('closing the database'));
    expect(prefs.getBool(uncleanQuitKey), isNull, reason: 'and must not report on every boot after');
  });

  test('a stage name from a newer build reports rather than vanishing', () async {
    // Downgrades happen, and a stage this build does not know is still an
    // unclean quit. Dropping it would make the quit path look healthier the
    // older the build is.
    final prefs = await _prefs({quitStageKey: 'somethingThisBuildNeverHeardOf'});

    final lines = await capturedPrints(() => reportUncleanQuit(prefs));

    expect(lines.join('\n'), contains('db:unclean-quit'));
  });

  test('an ordinary boot reports nothing', () async {
    final prefs = await _prefs();
    final lines = await capturedPrints(() => reportUncleanQuit(prefs));
    expect(lines, isEmpty);
  });

  group('one upload per stage per day', () {
    // A quit that dies at the radios dies there on every quit, so a device
    // with a wedging rig would upload once per launch and drown out every
    // other install. The window has to mute the REPEAT without muting a
    // different step, a stale stamp, or the mark's own clearing.
    Future<List<String?>> uploadedContexts(SharedPreferences prefs) async {
      final backend = FakeErrorReportingBackend();
      await withErrorHooks(backend: backend, () => reportUncleanQuit(prefs));
      return [for (final e in backend.exceptions) e.context];
    }

    test('a second quit dying at the same step within the day is not uploaded, and is still consumed', () async {
      final prefs = await _prefs({quitStageKey: QuitStage.cat.name});
      expect(await uploadedContexts(prefs), ['db:unclean-quit:cat']);

      await markQuitStage(prefs, QuitStage.cat);
      expect(await uploadedContexts(prefs), isEmpty);
      expect(lastQuitStage(prefs), isNull, reason: 'a muted report must not leave the mark for the next boot to find');
    });

    test('a quit dying at a different step still uploads inside the window', () async {
      // The stages are different bugs; a wedged radio must not hide a lost
      // database write on the same device.
      final prefs = await _prefs({quitStageKey: QuitStage.databaseClose.name, quitReportedAtKey(QuitStage.cat.name): hoursAgo(1)});
      expect(await uploadedContexts(prefs), ['db:unclean-quit:databaseClose']);
    });

    test('the same step uploads again once the day is over', () async {
      final prefs = await _prefs({quitStageKey: QuitStage.cat.name, quitReportedAtKey(QuitStage.cat.name): hoursAgo(25)});
      expect(await uploadedContexts(prefs), ['db:unclean-quit:cat']);
    });

    test('a stamp from the future does not mute the report', () async {
      // Written while the device clock was wrong; trusting it would mute this
      // step for as long as the stamp stays ahead of real time.
      final prefs = await _prefs({quitStageKey: QuitStage.cat.name, quitReportedAtKey(QuitStage.cat.name): hoursAgo(-48)});
      expect(await uploadedContexts(prefs), ['db:unclean-quit:cat']);
    });
  });

  group('whether the operator is told', () {
    // Only a drain that did not finish can have lost a write: a quit that
    // dies at the radios has not reached the database, and a close after a
    // finished drain has nothing left in flight. Telling the operator about
    // those would cry wolf on every quit of a device with a slow close or a
    // wedging radio, until the one that matters is ignored.
    Future<bool> told(Map<String, Object> marks) async {
      final prefs = await _prefs(marks);
      late bool answer;
      await withErrorHooks(backend: FakeErrorReportingBackend(), () async => answer = await reportUncleanQuit(prefs));
      return answer;
    }

    test('a quit that died inside the drain is told', () async {
      expect(await told({quitStageKey: QuitStage.databaseDrain.name}), isTrue);
    });

    test('a drain that gave up is told even though the close then finished', () async {
      expect(await told({drainUnfinishedKey: true}), isTrue);
      expect(await told({drainUnfinishedKey: true, quitStageKey: QuitStage.databaseCloseFailed.name}), isTrue, reason: 'nor when it then failed');
    });

    test('a quit at the radios or in the close after a finished drain is not', () async {
      for (final stage in [QuitStage.cat, QuitStage.databaseClose, QuitStage.databaseCloseFailed]) {
        expect(await told({quitStageKey: stage.name}), isFalse, reason: stage.name);
      }
      expect(await told({quitStageKey: 'aStepFromANewerBuild'}), isFalse, reason: 'nothing says it touched the database');
    });

    test('a repeat inside the upload window is still told', () async {
      // The window spares the backend one device's same fact; each quit is
      // still its own possible loss to the operator.
      expect(await told({quitStageKey: QuitStage.databaseDrain.name, quitReportedAtKey(QuitStage.databaseDrain.name): hoursAgo(1)}), isTrue);
    });

    test('the drain mark is consumed, so the next boot is quiet', () async {
      final prefs = await _prefs({drainUnfinishedKey: true});
      await reportUncleanQuit(prefs);
      expect(await reportUncleanQuit(prefs), isFalse);
    });

    test('the notice does not outlive this launch', () async {
      // A copy restored on a later launch would say "last time" about a
      // session that closed cleanly.
      final statusBar = StatusBarService(await _prefs());
      showUncleanQuitNotice(statusBar);
      expect(statusBar.activeNotices.single.persist, isFalse);
    });
  });

  test('the policy uploads it but never shows the generic notice', () {
    // The operator's notice is worded by the boot that finds the mark; the
    // tier decides only the upload. `notify` would stack "Something went
    // wrong" on top of it, and `logOnly` would mean nobody ever learns the
    // quit path is failing in the field.
    final decision = ErrorPolicy.decide(const UncleanDatabaseQuit(QuitStage.cat));
    expect(decision.disposition, ErrorDisposition.report);
    expect(decision.disposition.uploads, isTrue);
    expect(decision.disposition.notifies, isFalse);
  });
}
