// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The entry being typed, as the panel reports it for the app to keep through
// a crash (LoggingSession.onEntryChanged), and as it takes one back
// (LoggingControlsController.restoreEntry). The traps: an entry that
// survives being logged comes back to be logged twice; one restored over
// what the operator already typed replaces their work; one that tunes the
// radio moves a rig the operator has since moved on.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';

import 'support/logging_controls_harness.dart';

void main() {
  installLoggingHarness();

  late List<Map<String, dynamic>?> reported;
  late LoggingControlsController controller;

  setUp(() {
    reported = [];
    controller = LoggingControlsController();
  });

  Finder callField() => find.widgetWithText(TextField, 'Their call');
  String call(WidgetTester t) => t.widget<TextField>(callField()).controller!.text;

  Widget panel({Qso? editing}) => host(
    session: LoggingSession(controller: controller, editingQso: editing, onEntryChanged: reported.add),
    lookups: LookupHooks(
      lookup: (call, {required qso, required operation, required online, recentContext = false}) async => {
        'guess': <String, dynamic>{'name': 'Hiram', 'grid': 'FN31'},
      },
    ),
  );

  testWidgets('typing reports the entry, once per change, and a wipe reports it gone', (t) async {
    await t.pumpWidget(panel());
    await t.enterText(callField(), 'W1AW');
    await t.pumpAndSettle();

    Map<String, dynamic> qso(Map<String, dynamic>? entry) => asQsonMap(entry!['qso'])!;
    expect([for (final entry in reported.nonNulls) (qso(entry)['their'] as Map)['call']], ['W1AW']);
    final their = qso(reported.last)['their'] as Map;
    expect(their.containsKey('guess'), isFalse, reason: 'a lookup is taken fresh on restore');
    expect(their['sent'], isNull, reason: 'an untouched report is the placeholder of whatever mode the restore finds');

    controller.wipe();
    await t.pump();
    await t.pump();
    expect(reported.last, isNull, reason: 'what is wiped, or logged, must not come back');
    await t.pump(const Duration(seconds: 6));
  });

  testWidgets('a logged contact open for editing is not reported as the entry', (t) async {
    final existing = (await t.runAsync(
      () => qsos.add(operation.uuid, {
        'their': {'call': 'K1ABC'},
        'startAtMillis': 1000000,
        'freq': 7100,
        'mode': 'SSB',
      }, origin: const QsoChangeSource('n1mm')),
    ))!;
    await t.pumpWidget(panel(editing: existing));
    await t.enterText(callField(), 'K1ABD');
    await t.pump();
    await t.pump();
    expect(reported, isEmpty);
    await t.pump(const Duration(seconds: 6));
  });

  testWidgets('a restored entry fills an empty panel and leaves the radio where it is', (t) async {
    await t.pumpWidget(panel());
    final before = tunedRadio.vfoA;

    controller.restoreEntry({
      'qso': {
        'their': {'call': 'W1AW'},
        'notes': 'pileup',
        'freq': 7025.0,
        'band': '40m',
        'mode': 'CW',
      },
    });
    await t.pump();
    await t.pump();

    expect(call(t), 'W1AW');
    // Past the panel's push of a frequency it reads as typed.
    await t.pump(const Duration(seconds: 6));
    expect(tunedRadio.vfoA, before, reason: 'the rig has moved on since the entry was started');
    expect(reported, isEmpty, reason: 'already kept as it stands; saved again, its age would start over');

    // Logged where the rig is: a restore that left the frequency empty is
    // refused with "band or frequency required".
    await controller.submit();
    final logged = await waitForQsos(t, 1);
    expect((logged.single.data['freq'], logged.single.data['band']), (before.freq, before.band));
  });

  testWidgets('a restore never replaces what the operator already typed', (t) async {
    await t.pumpWidget(panel());
    await t.enterText(callField(), 'K1ABC');
    await t.pump();

    controller.restoreEntry({
      'qso': {
        'their': {'call': 'W1AW'},
      },
    });
    await t.pump();
    expect(call(t), 'K1ABC');
    await t.pump(const Duration(seconds: 6));
  });

  testWidgets("a typed exchange comes back even when the activity's controls arrive after the restore", (t) async {
    // After a restart the controls come from the extension runtime some
    // frames after the operation opens; the restore lands first.
    const serial = {
      'key': 'c/theirSerial',
      'label': 'Rcvd #',
      'input': {'kind': 'text', 'refType': 'c', 'field': 'theirSerial'},
    };
    Widget withControls(List<Map<String, dynamic>> controls) => host(
      log: LogHooks(operation: running(['c']), qsosRepository: qsos),
      session: LoggingSession(controller: controller, onEntryChanged: reported.add),
      activities: ActivityHooks(activityControls: controls),
    );
    await t.pumpWidget(withControls(const []));
    controller.restoreEntry({
      'qso': {
        'their': {'call': 'K1ABC'},
      },
      'exchange': {'c/theirSerial': '123'},
    });
    await t.pump();
    await t.pumpWidget(withControls(const [serial]));
    await t.pump();
    await t.pump();

    expect(t.widget<TextField>(find.widgetWithText(TextField, 'Rcvd #')).controller!.text, '123');
    // The next change keeps it as typed, not dropped as an emptied field.
    await t.enterText(callField(), 'K1ABD');
    await t.pump();
    await t.pump();
    expect((reported.last!['exchange'] as Map)['c/theirSerial'], '123');
    await t.pump(const Duration(seconds: 6));
  });

  testWidgets("a spot's fill the operator has not touched is not kept as theirs", (t) async {
    // Restored, it would come back as typed work: guarding itself against
    // the next spot, and surviving the CQ wipe meant for it.
    await t.pumpWidget(
      host(
        session: LoggingSession(
          controller: controller,
          onEntryChanged: reported.add,
          suggestedQso: const {
            'their': {'call': 'W1AW'},
          },
        ),
      ),
    );
    await t.pump();
    await t.pump();
    expect(call(t), 'W1AW', reason: 'sanity: the spot filled the panel');
    expect(reported.nonNulls, isEmpty);
    await t.pump(const Duration(seconds: 6));
  });
}
