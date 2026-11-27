// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A whole-log file parsed in one task freezes the UI for seconds in a
// browser, with its progress bar stuck on whatever it showed before. The
// paced parse must pause, and must read the file exactly as the plain one.

import 'dart:async';
import 'dart:convert';

import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

String _row(int i) {
  final call = 'K${i % 10}A${String.fromCharCode(65 + i % 26)}${String.fromCharCode(65 + (i ~/ 26) % 26)}';
  final minute = (i % 60).toString().padLeft(2, '0');
  return '<call:${call.length}>$call <qso_date:8>20240101 <time_on:4>12$minute <band:3>20m <mode:3>SSB '
      '<name:9>Pat Smith <qth:13>Somewhere, TX <comment:26>Thanks for the contact, 73 <eor>\n';
}

List<int> _file(int rows) => utf8.encode('header <adif_ver:5>3.1.1 <eoh>\n${List.generate(rows, _row).join()}<band:3>40m <eor>\n');

void main() {
  final bytes = _file(5000);

  test('reads the file exactly as the plain parse does', () async {
    final plain = parseAdifLogBytes(bytes);
    final paced = await parseAdifLogBytesPaced(bytes);
    expect(paced.headers, plain.headers);
    expect(
      [
        for (final r in paced.qsos) [r.number, r.qso, r.start, r.end],
      ],
      [
        for (final r in plain.qsos) [r.number, r.qso, r.start, r.end],
      ],
    );
    expect([for (final r in paced.errors) r.number], [for (final r in plain.errors) r.number]);
    expect(paced.warnings.length, plain.warnings.length);
  });

  test('gives the event loop turns while it parses, and reports how far it got', () async {
    // A timer runs only when the parse yields a macrotask: a parse that never
    // pauses finishes with none of them run. The file has to take several
    // pause budgets to parse even on a fast machine, or there is no pause to
    // see.
    final bytes = _file(60000);
    var turns = 0;
    final timer = Timer.periodic(Duration.zero, (_) => turns++);
    final reported = <int>[];
    await parseAdifLogBytesPaced(bytes, onProgress: (done, total) => reported.add(done));
    timer.cancel();

    expect(turns, greaterThan(0));
    expect(reported.length, greaterThan(1));
    expect(reported.last, bytes.length);
  });
}
