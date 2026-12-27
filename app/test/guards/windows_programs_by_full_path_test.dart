// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A program this app starts on Windows is named by its full path
// (`windowsProgram`). A bare name runs whatever program of that name sits in
// the folder the app was started in, which after a double click is the folder
// of the log or extension that was opened. It works on every developer's
// machine and nothing at the call site looks wrong, so this reads the source:
// each file that starts a program, for a name it gives a call, and for one of
// Windows' own that it picks on the way there. A name picked in another file
// is not seen.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/windows_programs.dart';

import 'source_scan.dart';

/// Started by name on macOS and Linux, which look in the `PATH` and nowhere else.
const _programsElsewhere = {'sh', 'open', 'xdg-open'};

final _call = RegExp(r'\bProcess\.(?:start|run|runSync)\(');

/// What a call is given first, when that is a bare name.
final _started = RegExp(r'''\s*r?['"]([\w.-]+)['"]''');

final _picked = RegExp(r'''(?<!windowsProgram\()['"](?:[\w-]+\.exe|cmd|explorer|netsh|powershell|pwsh|reg)['"]''', caseSensitive: false);

void main() {
  test('no program is started on Windows by its bare name', () {
    final root = Directory('lib');
    if (!root.existsSync()) fail('expected ${root.path} to exist — run this suite from the app package (cwd: ${Directory.current.path})');
    final offenders = <String>{};
    for (final file in root.listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.dart'))) {
      final source = file.readAsStringSync();
      final calls = _call.allMatches(blankNonCode(source));
      if (calls.isEmpty) continue;
      final lines = source.split('\n');
      void offends(int line) => offenders.add('${file.path}:${line + 1}: ${lines[line].trim()}');
      for (final call in calls) {
        final name = _started.matchAsPrefix(source, call.end);
        if (name != null && !_programsElsewhere.contains(name[1])) offends('\n'.allMatches(source.substring(0, name.end)).length);
      }
      for (final (index, line) in lines.indexed) {
        if (!line.trimLeft().startsWith('//') && _picked.hasMatch(line)) offends(index);
      }
    }
    expect(offenders, isEmpty, reason: 'name the program with windowsProgram(…).\nFound:\n${offenders.join('\n')}');
  });

  test("the path is in Windows' own folder, wherever that is", () {
    expect(windowsProgram(r'System32\reg.exe', environment: {'SystemRoot': r'D:\WinNT'}), r'D:\WinNT\System32\reg.exe');
    expect(windowsProgram('explorer.exe', environment: const {}), r'C:\Windows\explorer.exe');
  });
}
