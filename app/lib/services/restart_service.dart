// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Relaunches the desktop app so a downloaded Shorebird patch (docs/releases.md
// §4) takes effect — a patch only loads at process start, so an in-process hot
// restart won't pick it up. Only desktop is supported: iOS can't relaunch itself
// at all, and Android can only via a fragile intent, so on mobile the update
// notice is informational ("restart to apply") with no button.
//
// The quit half of that — [quitThroughFramework] — is shared: the Windows
// self-updater also has to put this process down, and for the same reason it
// must go through the framework rather than exit(0).

import 'dart:io';
import 'dart:ui' show AppExitType;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show ServicesBinding;

import 'error_reporting_service.dart';
import 'kiosk/kiosk_mode.dart' show refusedInKiosk;
import 'windows_programs.dart';

class RestartService {
  const RestartService();

  /// True only where a full relaunch is possible: native desktop.
  bool get isSupported {
    if (kIsWeb) return false;
    switch (defaultTargetPlatform) {
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
      case TargetPlatform.linux:
        return true;
      default:
        return false;
    }
  }

  /// Quits this process and relaunches the app. We can't just spawn-and-exit:
  /// the app holds the SQLite/drift database, so a second instance starting
  /// before this one has released it would race for the lock. Instead we spawn a
  /// DETACHED helper that waits for THIS pid to exit and only then launches the
  /// app, then we exit — so the two never overlap. Best-effort: on any failure
  /// we just return and leave the app running (the patch still applies on the
  /// user's own next launch).
  ///
  /// Refused in a kiosk, which ends with the app.
  Future<void> restart() async {
    if (!isSupported || refusedInKiosk()) return;
    try {
      final exe = Platform.resolvedExecutable;
      // On macOS that is <App>.app/Contents/MacOS/<bin>, and what is opened is
      // the bundle, three directories up.
      final app = defaultTargetPlatform == TargetPlatform.macOS ? File(exe).parent.parent.parent.path : exe;
      final helper = relauncher(defaultTargetPlatform, me: pid, app: app);
      await Process.start(helper.program, helper.arguments, environment: helper.environment, mode: ProcessStartMode.detached);
    } catch (e) {
      debugPrint('[restart] could not spawn the relauncher: $e');
      return;
    }
    await quitThroughFramework('restart');
  }

  /// The helper [restart] leaves behind: it waits for process [me] to be gone,
  /// then starts [app].
  ///
  /// [app] is handed over beside the script and never written into it. Whoever
  /// named its folders chose the text, and a quote there would end the string
  /// it sat in, or a `$(…)` run as a command. PowerShell gets it as a literal
  /// path, or a `[` in it would read as the start of a wildcard.
  @visibleForTesting
  static ({String program, List<String> arguments, Map<String, String> environment}) relauncher(
    TargetPlatform platform, {
    required int me,
    required String app,
  }) => switch (platform) {
    // `open -n` forces a fresh instance.
    TargetPlatform.macOS => (
      program: 'sh',
      arguments: ['-c', 'while kill -0 $me 2>/dev/null; do sleep 0.1; done; exec open -n "\$1"', 'sh', app],
      environment: const {},
    ),
    TargetPlatform.linux => (
      program: 'sh',
      arguments: ['-c', 'while kill -0 $me 2>/dev/null; do sleep 0.1; done; exec "\$1"', 'sh', app],
      environment: const {},
    ),
    TargetPlatform.windows => (
      program: windowsProgram(r'System32\WindowsPowerShell\v1.0\powershell.exe'),
      arguments: [
        '-NoProfile',
        '-Command',
        'while (Get-Process -Id $me -ErrorAction SilentlyContinue) '
            '{ Start-Sleep -Milliseconds 100 }; Invoke-Item -LiteralPath \$env:HAM2K_RELAUNCH',
      ],
      environment: {'HAM2K_RELAUNCH': app},
    ),
    _ => throw UnsupportedError('no restart on ${platform.name}'),
  };
}

/// The app's exit teardown (services/app_exit.dart's shutdownOnExit), which
/// [quitThroughFramework] runs and awaits itself. Once-only, like every other
/// way in: the framework's own request that follows finds it finished.
Future<void> Function()? quitTeardown;

/// Quits this process through the framework, forcing the exit if the framework
/// will not do it — for a caller that has already committed to this app going
/// away.
///
/// The teardown runs FIRST, awaited here: it says goodbye to the radios and
/// CLOSES THE DATABASE. Killing the process with SQLite still open leaves the
/// closing to the VM's own teardown, where it aborts — a crash report from an
/// app that was quitting perfectly well — and drops whatever the write queue
/// still held, which no fixed delay here could do better than guess at.
///
/// Awaiting the framework is not enough on its own. Windows answers a
/// cancelable exit with `cancel` at once and only then asks the app
/// (the engine's `PlatformHandler::SystemExitApplication`), so the forced exit
/// below would end the process a moment into the goodbyes: the radios keep
/// the sessions they hold, and the next launch reports an unclean quit.
///
/// Reaching the forced exit means the framework declined — an observer
/// cancelled, the embedder has no exit channel (the platform method returns
/// null, which reads as a cancel), it answered before deciding, or the call
/// threw. Force it anyway: every caller here has already set something in
/// motion that a still-running app would turn into a surprise (a relauncher
/// polling for this pid, an installer waiting on the files this process
/// holds). The `finally` is what guarantees that — a throwing platform channel
/// would otherwise escape into an `unawaited` caller and leave the app up.
///
/// Console-only, and deliberately: a forced exit is worth seeing while
/// developing and unactionable to an operator whose app is already gone.
/// [logTag] names the caller in that line.
Future<void> quitThroughFramework(String logTag, {@visibleForTesting void Function(int code) exitProcess = exit}) async {
  try {
    await quitTeardown?.call();
  } catch (e, st) {
    // Its own guard: a teardown that throws is a defect in the quit, not a
    // failure to ask for one, and still has to be asked for. Reported rather
    // than printed, through ErrorPolicy like any other — guarded too, since
    // nothing here may stand between this point and the exit.
    try {
      ErrorReportingService.report(e, st, context: '$logTag:teardown');
    } catch (_) {
      debugPrint('[$logTag] the teardown failed ($e)');
    }
  }
  try {
    final response = await ServicesBinding.instance.exitApplication(AppExitType.cancelable);
    debugPrint('[$logTag] the framework answered ${response.name} and this process is still running; forcing the exit');
  } catch (e) {
    debugPrint('[$logTag] the exit could not be asked for ($e); forcing it');
  } finally {
    exitProcess(0);
  }
}
