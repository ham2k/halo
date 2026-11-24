// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The QSO row's frequency is a kHz reading, like the spots panel and the
// radio controls: `7.200.5` for 7200.5 kHz, `7.200` for a whole 7.2 MHz —
// periods between every part, whatever the device's number conventions.
//
// It is drawn as adjacent Text widgets so the MHz group can be bold and the
// Hz digits smaller, which is exactly what makes it easy to get wrong: each
// mark is its own Text, and wiring one of them to the device's separators
// instead of the frequency mark turns `7.200.5` into `7.200,5` on a Spanish
// phone and `7,200.5` on an American one — two readings of one QSO.
//
// So these assemble the parts back into the string a person actually sees,
// rather than asserting on any one of them.

import 'package:drift/native.dart';
import 'package:flutter/material.dart'; // ignore: deprecated_member_use -- HALO-952 material_ui migration
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';

void main() {
  late HaLoDatabase db;
  late OperationsRepository operations;
  late QsosRepository qsos;

  setUp(() async {
    db = HaLoDatabase(NativeDatabase.memory());
    operations = OperationsRepository(db);
    qsos = QsosRepository(db);
  });

  tearDown(() async {
    await db.close();
    // Process-wide — a leak retunes every later suite in this isolate.
    NumberFormatting.instance.reset();
  });

  /// The frequency as one string, reassembled from the Texts the row draws.
  ///
  /// Identified by shape rather than by key: the frequency is the only Row
  /// built entirely of Texts whose joined content is digits and separators.
  String freqAsShown(WidgetTester tester) {
    for (final row in tester.widgetList<Row>(find.byType(Row))) {
      final children = row.children;
      if (children.isEmpty || children.any((c) => c is! Text)) continue;
      final joined = children.cast<Text>().map((t) => t.data ?? '').join();
      if (joined.length >= 4 && RegExp(r'^[0-9.,  ]+$').hasMatch(joined)) return joined;
    }
    fail('no frequency row found');
  }

  Future<void> pumpWithFreq(WidgetTester tester, double freqKHz) async {
    final operation = await operations.create(stationCall: 'KI2D');
    final qso = await qsos.add(operation.uuid, {
      'their': {'call': 'W1AW'},
      'freq': freqKHz,
      'mode': 'SSB',
      'startAtMillis': 1000,
    });
    await tester.pumpWidget(
      MaterialApp(
        theme: buildHaLoTheme(Brightness.light),
        home: Scaffold(
          body: QsoList(qsos: [qso], onSelect: (_) {}),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  group('on US conventions, the default', () {
    testWidgets('a fractional kHz reads as thousands-then-decimal', (tester) async {
      await pumpWithFreq(tester, 7200.5);
      expect(freqAsShown(tester), '7.200.5');
    });

    testWidgets('a whole kHz shows no decimal at all', (tester) async {
      // 7,200,000 Hz. The Hz segment is dropped when no QSO in the operation
      // needs it, so this must not render a trailing separator either.
      await pumpWithFreq(tester, 7200.0);
      expect(freqAsShown(tester), '7.200');
    });

    testWidgets('below a MHz there is no thousands group to show', (tester) async {
      // 630m. `0.472` is not a reading anyone writes, and the kHz part is
      // zero-filled to three digits precisely because it normally follows a
      // thousands mark.
      await pumpWithFreq(tester, 472.5);
      expect(freqAsShown(tester), '472.5');
    });

    testWidgets('past a GHz, the MHz part takes no mark of its own', (tester) async {
      // `1296.000`, as fmtFreq writes it — a row grouping it as `1.296.000`
      // would show one frequency two ways across the app.
      await pumpWithFreq(tester, 1296000.0);
      expect(freqAsShown(tester), '1296.000');
    });
  });

  group('in the column', () {
    testWidgets('a shorter reading ends where a longer one does', (tester) async {
      // The column is reserved at the widest frequency's width; a narrower
      // reading left-aligned inside it puts its kHz digits under the wider
      // row's MHz digits, and a band-only row's label off on its own.
      final operation = await operations.create(stationCall: 'KI2D');
      final list = <Qso>[];
      for (final (i, fields) in [
        {'freq': 7200.0},
        {'freq': 14285.0},
        {'band': '20m'},
      ].indexed) {
        list.add(
          await qsos.add(operation.uuid, {
            'their': {'call': 'W1AW'},
            'mode': 'SSB',
            'startAtMillis': 1000 * (i + 1),
            ...fields,
          }),
        );
      }
      await tester.pumpWidget(
        MaterialApp(
          theme: buildHaLoTheme(Brightness.light),
          home: Scaffold(
            body: QsoList(qsos: list, onSelect: (_) {}),
          ),
        ),
      );
      await tester.pumpAndSettle();

      double rightEdgeOf(String text) => tester.getBottomRight(find.text(text)).dx;
      // The frequency's last Text is its kHz part; the band label is one Text.
      expect(rightEdgeOf('200'), rightEdgeOf('285'));
      expect(tester.getBottomRight(find.text('20m')).dx, rightEdgeOf('285'));
    });
  });

  group('on a device with comma conventions', () {
    testWidgets('the frequency reads exactly as it does anywhere else', (tester) async {
      NumberFormatting.instance.configure(decimal: ',', grouping: '.', locale: 'es_ES');
      await pumpWithFreq(tester, 7200.5);
      expect(freqAsShown(tester), '7.200.5');
    });

    testWidgets('and so does one on a space-grouping device', (tester) async {
      NumberFormatting.instance.configure(decimal: ',', grouping: '\u202f', locale: 'fr_FR');
      await pumpWithFreq(tester, 14285.5);
      expect(freqAsShown(tester), '14.285.5');
    });
  });
}
