// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:convert';
import 'dart:io' show Platform;

import 'package:halo_quickjs/halo_quickjs.dart';
import 'package:meta/meta.dart' show visibleForTesting;

import 'engine_runtime.dart';

/// Flutter's `kIsWeb` under another name, resolved by the same conditional
/// export that picks the engine backend (js_engine.dart). This package must
/// stay importable from a plain Dart VM — the halo-ext CLI boots the very
/// same host — and `package:flutter/foundation.dart` pulls in `dart:ui`,
/// which does not exist there.
const bool runningOnWeb = false;

class _IoEngineRuntime implements EngineRuntime {
  // Deliberately nullable rather than `late final`: if construction fails
  // (e.g. the library search cannot find the host build), the host's error
  // path calls dispose(), and a `late` field would throw
  // LateInitializationError there and BURY the real cause.
  HaloQuickJs? _js;
  void Function(Map<String, dynamic>)? _onMessage;
  bool _disposed = false;
  bool _kernelLoaded = false;
  final String _bridgeToken = newBridgeToken();

  /// The engine's heap limit, off only while [_closeWindow] runs.
  final int _memoryCeiling = debugMemoryLimitOverride ?? memoryCeilingBytes(mobile: Platform.isAndroid || Platform.isIOS);

  /// Wall-clock ceiling for one pump() call. Well under the host's 10s hook
  /// timeout so the isolate stays able to answer while jobs are still running.
  static const int _maxDrainMs = 500;

  @override
  String get engineDescription => 'halo_quickjs (${HaloQuickJs.version})';

  @override
  void onMessage(void Function(Map<String, dynamic> message) callback) {
    _onMessage = callback;
  }

  @override
  void onFatalError(void Function(String message) callback) {
    // Every failure surfaces synchronously from the call that caused it (see
    // _evaluate) — there is no separate async crash mode for an in-process
    // engine to report.
  }

  @override
  void onBusySpan(void Function(int startMicros, int endMicros, String label) callback) {
    // The engine runs on the core's own thread, which times its entries.
  }

  /// QuickJS-NG on every native platform, compiled into the app by
  /// packages/halo_quickjs (see docs/design/js-engine.md).
  HaloQuickJs _createRuntime() {
    final js = HaloQuickJs();

    // The guard must sit BELOW the host thread's real native stack. If it is
    // larger, QuickJS never trips its own check, the OS stack overflows first,
    // and the process dies with an uncatchable fault — no Dart error, nothing
    // on Sentry.
    //
    // 512KB on EVERY platform, deliberately. Do not raise it per platform:
    // "Linux threads default to 8MB" is the pthread default, not the stack a
    // Dart isolate thread gets, which the VM sizes itself. Measured on a
    // spawned isolate, recursing until the guard fires:
    //
    //     512KB -> caught,  527 frames
    //    1024KB -> caught, 1056 frames
    //    1536KB -> process killed, SIGBUS
    //    2048KB -> process killed, SIGBUS
    //
    // So a "generous" value is the dangerous one. 512KB is the shim's own
    // default and is safely inside the smallest plausible isolate stack; the
    // only thing a larger guard buys is ~1000 extra frames, and extension
    // hooks are shallow. A legitimately deeper call raises a catchable
    // RangeError that _evaluate turns into an ExtensionHostException.
    //
    // Measured on macOS. The isolate thread stack on Linux, Windows and
    // Android has NOT been measured — which is the reason to stay at the value
    // that is safe everywhere rather than tune per platform.
    js.maxStackSize = 512 * 1024;

    // A ceiling on every platform: an extension that allocates without end
    // fails inside the engine, with an error the host reports, instead of
    // taking the app down — on a phone the OS kills the whole process first.
    // 256 MB on mobile, where the app's own footprint is tightest, holds the
    // largest data-file import (~181k SOTA summits, mapped a chunk at a time)
    // on Android today; desktop gets 512 MB.
    js.memoryLimit = _memoryCeiling;

    // Without an interrupt handler a runaway hook wedges the extension-host
    // isolate permanently: the host's own 10s timeout reports the failed
    // hook, but the JS keeps spinning forever and every later hook queues
    // behind it. 15s sits above that timeout on
    // purpose — the host still reports first, and this only exists to make the
    // isolate usable again afterwards. The budget covers one outermost call
    // including anything nested, so a hook cannot extend it by calling out.
    js.evalBudgetMs = extensionEvalBudget.inMilliseconds;

    return js;
  }

  @override
  Future<void> load(
    String kernelSource,
    List<ExtensionBundle> bundles, {
    ClockTravelState clock = const ClockTravelState.real(),
    Iterable<String> reservedKeys = const [],
  }) async {
    final js = _createRuntime();
    _js = js;
    js.onSend((channel, message) {
      // The shim reports unhandled promise rejections on their own channel.
      // Without this they are utterly silent — nothing throws, no eval returns
      // non-zero, the reaction just never runs. Shaped as a log message so it
      // lands wherever every other extension diagnostic already does.
      if (channel == 'polo:unhandledRejection') {
        _onMessage?.call({'type': 'log', 'message': 'ERROR unhandled promise rejection: $message'});
        return;
      }
      if (channel != 'polo') return;
      final decoded = jsonDecode(message);
      if (decoded is Map) _onMessage?.call(decoded.cast<String, dynamic>());
    });

    _evaluate(kernelSource, name: 'kernel');
    // Before any bundle: the first claim is the only one the kernel accepts.
    _evaluate('__halo.claimBridge(${jsonEncode(_bridgeToken)})', name: 'claimBridge');
    _kernelLoaded = true;
    // Between the kernel and the bundles: the kernel installs the sandbox's
    // Date, and every bundle (and the activateAll below) must already see the
    // app's clock through it.
    if (!clock.isReal) setClockTravel(clock.anchorRealMillis, clock.anchorVirtualMillis, clock.speed);
    _evaluate(_bridge('declareBundles', [declaredBundleKeys(bundles, reservedKeys)]), name: 'declareBundles');
    for (final bundle in bundles) {
      _evaluateBundle(bundle);
    }
    // Activation is deferred until every bundle is evaluated, so extensions
    // never depend on declaration order within their own bundle.
    _evaluate(_bridge('activateAll'), name: 'activateAll');
  }

  @override
  void reloadBundle(ExtensionBundle bundle, int token) {
    _evaluate(_bridge('unloadBundle', [bundle.key]), name: 'unloadBundle');
    _evaluateBundle(bundle);
    _evaluate(_bridge('activateReloaded', [bundle.key, token]), name: 'activateReloaded');
  }

  /// Evaluates [bundle] inside its window. The begin/end bracket is what makes
  /// extension identity host-declared: the kernel only accepts defineExtension
  /// keys matching the manifest key this bundle was loaded under.
  ///
  /// The kernel takes whatever defines an extension while the window is open
  /// for the bundle's own code, and every bundle's jobs wait in one queue: a
  /// job another bundle left there, run inside the window, defines an
  /// extension under this bundle's key and is handed its host calls. So jobs
  /// run inside the window only when it opened on an empty queue, which leaves
  /// none but this bundle's own, one that defines it included
  /// (docs/design/js-engine.md, "Bundle windows").
  void _evaluateBundle(ExtensionBundle bundle) {
    pump();
    // pump() also stops at its bound: only a turn that finds nothing to run
    // says the queue is empty.
    final queueEmpty = _js?.pump() == 0;
    try {
      _evaluate(beginBundleCall(_bridgeToken, bundle), name: 'beginBundle', drain: false);
      _evaluate(bundle.source, name: bundle.key, drain: queueEmpty);
    } catch (_) {
      // The window must close even when the source throws part-way through, or
      // what any bundle defines next is taken for this one's own.
      try {
        _closeWindow();
      } catch (_) {
        // The source's error is the one to report: the bundle it names is the
        // one the app leaves out of its next start.
      }
      rethrow;
    }
    _closeWindow();
  }

  /// Closes the window [_evaluateBundle] opened, then runs the jobs that had
  /// to wait for it.
  void _closeWindow() {
    final js = _js!;
    // No ceiling: a source that used up the heap leaves too little of it to
    // evaluate even this, and the window would stay open.
    js.memoryLimit = 0;
    try {
      _evaluate(_bridge('endBundle'), name: 'endBundle', drain: false);
    } catch (_) {
      // Whatever this engine ran next would run inside the window.
      dispose();
      rethrow;
    }
    js.memoryLimit = _memoryCeiling;
    pump();
  }

  @override
  void invoke(int id, String category, String? key, String method, String argsJson) {
    _evaluate(_bridge('invokeHook', [id, category, key, method, argsJson]), name: 'invokeHook');
  }

  @override
  void invokeAll(int id, String category, String method, String argsJson, {bool wantsPartials = false}) {
    _evaluate(_bridge('invokeHookAll', [id, category, method, argsJson, wantsPartials]), name: 'invokeHookAll');
  }

  @override
  void invokeBatch(int id, String callsJson, {bool wantsPartials = false}) {
    _evaluate(_bridge('invokeHookBatch', [id, callsJson, wantsPartials]), name: 'invokeHookBatch');
  }

  @override
  void hostResponse(int callId, bool ok, String resultJson) {
    _evaluate(_bridge('hostResponse', [callId, ok, resultJson]), name: 'hostResponse');
  }

  @override
  void socketEvent(int socketId, String eventJson) {
    _evaluate(_bridge('socketEvent', [socketId, eventJson]), name: 'socketEvent');
  }

  @override
  void runTimers() {
    _evaluate(_bridge('runTimers'), name: 'runTimers');
  }

  /// Answered at once: the engine runs on this thread, so if this runs, it is
  /// free.
  @override
  void ping() => _onMessage?.call(const {'type': 'pong'});

  @override
  void setAppVisible(bool visible) {
    _evaluate(_bridge('setAppVisible', [visible]), name: 'setAppVisible');
  }

  @override
  void invalidateContext() {
    _evaluate(_bridge('invalidateContext'), name: 'invalidateContext');
  }

  @override
  void setClockTravel(int anchorRealMillis, int anchorVirtualMillis, double speed) {
    _evaluate(_bridge('setClockTravel', [anchorRealMillis, anchorVirtualMillis, speed]), name: 'setClockTravel');
  }

  String _bridge(String entry, [List<Object?> args = const []]) => bridgeCall(_bridgeToken, entry, args);

  /// [drain] false leaves the jobs [code] queued for the next evaluation's
  /// pump, or the host's.
  void _evaluate(String code, {required String name, bool drain = true}) {
    final js = _js;
    if (js == null) throw ExtensionHostException('evaluating $name: engine not loaded');
    _stampTimerClock(js);
    final result = js.eval(code, filename: name);
    if (!result.ok) {
      throw ExtensionHostException('evaluating $name: ${result.text}');
    }
    if (drain) pump();
  }

  /// Drains the queue rather than running a single job.
  ///
  /// halo_qjs_execute_pending_job runs exactly ONE job. A hook that awaits
  /// N times needs N turns, and pump()
  /// is otherwise only driven again by the host's periodic timer — so running
  /// one job per call would add a timer interval of latency per await, and a
  /// chain long enough would not settle before the host's hook timeout.
  ///
  /// The bound is a runaway guard, not a queue limit: a job that schedules
  /// another job unconditionally would spin here forever. Anything legitimate
  /// settles in a handful of turns.
  @override
  bool pump() {
    final js = _js;
    if (js == null || _disposed) return false;
    final elapsed = Stopwatch()..start();
    for (var i = 0; i < 1000; i++) {
      // 0 means the queue is empty; NEGATIVE means the job threw, and there
      // may still be more queued behind it. Treating <0 as "done" would defer
      // the rest of the queue to the host's next 5ms tick.
      if (js.pump() == 0) return i > 0;

      // A COUNT bound is not enough. The eval budget is per outermost call and
      // every pump() is one, so each job gets a fresh 15s — 1000 of them is
      // hours of one synchronous drain, during which this isolate dispatches
      // nothing at all, including 'dispose' and 'abandon'. Cutting the drain
      // short loses nothing; the host's 5ms timer comes straight back for
      // whatever is left.
      if (elapsed.elapsedMilliseconds >= _maxDrainMs) return true;
    }
    return true;
  }

  /// Hands the kernel's timer queue [extensionTimerClock]'s time ahead of every
  /// evaluation, which is what sets and fires timers. The jobs an evaluation
  /// queues run in its own drain, on the time it was stamped with.
  void _stampTimerClock(HaloQuickJs js) {
    final now = extensionTimerClock;
    if (now == null || !_kernelLoaded) return;
    final result = js.eval(_bridge('setMonotonicNow', [now()]), filename: 'setMonotonicNow');
    if (!result.ok) throw ExtensionHostException('stamping the timer clock: ${result.text}');
  }

  /// Frees the engine's native heap (10-12MB for the kernel bundle alone) and
  /// closes the NativeCallable behind onSend, which would otherwise keep its
  /// isolate alive forever (docs/design/js-engine.md §3).
  @override
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _js?.dispose();
  }
}

/// The engine's per-evaluation time limit (see `_createRuntime`). Lowered only
/// by a test that has to see a runaway interrupted without waiting out the
/// real one, and only for an in-process host: an isolate starts with its own.
@visibleForTesting
Duration extensionEvalBudget = const Duration(seconds: 15);

/// The clock extension timers run on, in milliseconds, when not the engine's
/// own. Set only by a test that drives them on a fake clock — under
/// `fakeAsync`, `() => async.elapsed.inMicroseconds / 1000` — and only for an
/// in-process host: an isolate cannot share a Dart function. Within one
/// evaluation the time stands still, so a callback measures as free and only
/// the per-fire charge reaches its budget.
@visibleForTesting
double Function()? extensionTimerClock;

EngineRuntime createEngineRuntime() => _IoEngineRuntime();

/// The engine's heap ceiling: 256 MB on a phone, 512 MB on a desktop.
int memoryCeilingBytes({required bool mobile}) => (mobile ? 256 : 512) * 1024 * 1024;

/// A ceiling for a test to set in place of the platform's, read by a runtime
/// created in this isolate afterwards.
@visibleForTesting
int? debugMemoryLimitOverride;
