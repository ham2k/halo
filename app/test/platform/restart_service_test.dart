// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The helper "Restart now" leaves behind starts the app again from wherever it
// sits. A folder is anyone's to name: `C:\Users\O'Brien` is an ordinary one,
// and a downloaded app keeps the name its sender gave it. Written into the
// script, such a name leaves the app closed for good, or runs as a command.

import 'dart:io';

import 'package:flutter/foundation.dart' show TargetPlatform;
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/restart_service.dart';

bool get _hasPowerShell {
  try {
    return Process.runSync('pwsh', ['-NoProfile', '-Command', 'exit']).exitCode == 0;
  } on ProcessException {
    return false;
  }
}

void main() {
  late Directory temp;
  late String app;

  setUp(() {
    temp = Directory.systemTemp.createTempSync('restart');
    addTearDown(() => temp.deleteSync(recursive: true));
    app = '${temp.path}/O\'Brien "x" `touch ran` \$(touch ran); touch ran [y/app';
  });

  /// A program at [path] that writes down what it was called as, and with what.
  void program(String path) {
    final started = '${temp.path}/started';
    File(path)
      ..parent.createSync(recursive: true)
      ..writeAsStringSync('#!/bin/sh\nprintf "%s\\n" "\$0" "\$@" > "$started.part"\nmv "$started.part" "$started"\n');
    Process.runSync('chmod', ['+x', path]);
  }

  /// What the helper for [platform] started, once a process that has already
  /// ended is gone. [shell] runs its script in place of the helper's own.
  Future<List<String>> startedBy(TargetPlatform platform, {String? shell}) async {
    final ended = await Process.start('true', const []);
    await ended.exitCode;
    final helper = RestartService.relauncher(platform, me: ended.pid, app: app);
    await Process.run(
      shell ?? helper.program,
      helper.arguments,
      environment: {...helper.environment, 'PATH': '${temp.path}/bin:${Platform.environment['PATH']}'},
      workingDirectory: temp.path,
    );
    // PowerShell does not wait for what it starts.
    final started = File('${temp.path}/started');
    for (var waited = 0; !started.existsSync() && waited < 100; waited++) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
    expect(File('${temp.path}/ran').existsSync(), isFalse, reason: "part of the folder's name ran as a command");
    return started.readAsLinesSync();
  }

  group('the app is started from exactly where it sits', () {
    test('on macOS, through open', () async {
      program('${temp.path}/bin/open');
      expect(await startedBy(TargetPlatform.macOS), ['${temp.path}/bin/open', '-n', app]);
    });

    test('on Linux', () async {
      program(app);
      expect(await startedBy(TargetPlatform.linux), [app]);
    });

    test('on Windows, by the script PowerShell is given', () async {
      program(app);
      expect(await startedBy(TargetPlatform.windows, shell: 'pwsh'), [app]);
    }, skip: _hasPowerShell ? null : 'needs PowerShell (pwsh)');
  }, skip: Platform.isWindows ? 'needs sh' : null);

  test('on Windows, where it sits is no part of what PowerShell reads as code', () {
    final helper = RestartService.relauncher(TargetPlatform.windows, me: 1, app: app);
    expect(helper.arguments.join(' '), isNot(contains('Brien')));
    expect(helper.environment.values, [app]);
  });
}
