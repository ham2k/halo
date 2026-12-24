// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Platform boundary for the JS engine. QuickJS (packages/halo_quickjs, via
// dart:ffi) backs native platforms; web has no dart:ffi, so it runs the same kernel +
// extension bundles in a real Web Worker instead, talking to it over
// postMessage. See engine_runtime_io.dart / engine_runtime_web.dart and
// js_engine.dart for the conditional-export wiring.

import 'dart:convert';
import 'dart:math';

import 'retired_built_ins.dart';

class ExtensionBundle {
  final String key;
  final String source;

  /// The extension API level its manifest declares — what the kernel keys a
  /// contract change on, such as handing the shared log's QSOs frozen
  /// (`extensions/sdk/src/logCopy.ts`). Null for an extension built with
  /// the app, which is always at the app's own level.
  final int? api;

  const ExtensionBundle({required this.key, required this.source, this.api});
}

/// A fresh token for the kernel's host bridge: 32 random bytes, hex. The
/// kernel claims the first one it is handed and refuses every host-only
/// entry without it, so a bundle — which shares the kernel's realm — cannot
/// call one. It never reaches a bundle: it lives in this host and in the
/// kernel's own scope.
String newBridgeToken() {
  final random = Random.secure();
  return [for (var i = 0; i < 32; i++) random.nextInt(256).toRadixString(16).padLeft(2, '0')].join();
}

/// The most bytes one `host.randomBytes` call may ask for; the SDK checks the
/// same bound (extensions/sdk/src/instance.ts).
const kMaxRandomBytes = 4096;

/// `host.randomBytes`: [length] bytes from [source], Base64 for the bridge.
/// Throws for a [length] that is not an int from 1 to [kMaxRandomBytes], and
/// where the platform has no secure source (`Random.secure()` throws
/// UnsupportedError): an extension asking for these is about to sign or key
/// something, and a predictable fallback would answer it with bytes that
/// look no different.
String secureRandomBase64(Object? length, {Random Function() source = _secureRandom}) {
  if (length is! int || length < 1 || length > kMaxRandomBytes) {
    throw ArgumentError('randomBytes length must be an integer from 1 to $kMaxRandomBytes');
  }
  final random = source();
  return base64Encode([for (var i = 0; i < length; i++) random.nextInt(256)]);
}

Random _secureRandom() => Random.secure();

/// JS source calling the kernel's host-only [entry] through its bridge, with
/// [args] as JSON literals.
String bridgeCall(String token, String entry, [List<Object?> args = const []]) =>
    '__halo.bridge(${jsonEncode(token)}, ${jsonEncode(entry)}${[for (final arg in args) ', ${jsonEncode(arg)}'].join()})';

/// Every key the kernel must know before any bundle evaluates: those the
/// [bundles] are loaded under, the [reserved] keys of extensions the app has
/// but is not loading (switched off, or behind an experiment), and the
/// retired built-ins' names, kept for nobody. A bundle may define
/// sub-extensions only under its own key, and never under a longer one of
/// these: a key that is an extension of its own, loaded or not, keeps its
/// grants and its stored credentials, and a bundle defining under it would be
/// handed both.
List<String> declaredBundleKeys(Iterable<ExtensionBundle> bundles, [Iterable<String> reserved = const []]) =>
    {for (final b in bundles) b.key, ...reserved, ...kRetiredBuiltIns.keys}.toList();

/// The kernel's `beginBundle` call for [bundle]: the host declares the key
/// the bundle may define, and the API level it was built for.
String beginBundleCall(String token, ExtensionBundle bundle) => bridgeCall(token, 'beginBundle', [bundle.key, bundle.api]);

class ExtensionHostException implements Exception {
  final String message;
  ExtensionHostException(this.message);

  @override
  String toString() => 'ExtensionHostException: $message';
}

/// A call the host stopped waiting for. Its own type because it is the one
/// failure with work worth salvaging behind it — hooks that already answered
/// — which `invokeHookAll`'s `partialOnTimeout` returns and every other
/// failure has no equivalent of. Callers that only care that something went
/// wrong still catch [ExtensionHostException].
class HookTimeoutException extends ExtensionHostException {
  HookTimeoutException(super.message);

  @override
  String toString() => 'HookTimeoutException: $message';
}

abstract class EngineRuntime {
  String get engineDescription;

  /// Registers the callback invoked for every message the JS side posts on
  /// the 'polo' channel: {type:'result'|'log'|'hostCall', ...}. Must be
  /// called before [load].
  void onMessage(void Function(Map<String, dynamic> message) callback);

  /// Registers the callback invoked when the engine dies outside of any
  /// single call (e.g. an uncaught exception crashing a Worker after it's
  /// already loaded). Backends that can't fail this way (QuickJS, in-process)
  /// simply never call it.
  void onFatalError(void Function(String message) callback);

  /// Registers the callback for busy spans the engine times ITSELF, in real
  /// microseconds since the epoch. Only a backend whose engine runs where
  /// Dart cannot time it (the web worker) calls this; on native the core
  /// times its own entries into the engine, and this is never called.
  void onBusySpan(void Function(int startMicros, int endMicros, String label) callback);

  /// Loads the kernel bundle, then every extension bundle in order, then
  /// activates all extensions. Throws if any step fails.
  /// [clock] is applied BEFORE any bundle evaluates, so extensions activate on
  /// the same clock the app is on (see [ClockTravelState]). [reservedKeys] are
  /// declared with the bundles' own ([declaredBundleKeys]).
  Future<void> load(
    String kernelSource,
    List<ExtensionBundle> bundles, {
    ClockTravelState clock = const ClockTravelState.real(),
    Iterable<String> reservedKeys = const [],
  });

  /// Replaces one already-loaded bundle in place: unloads whatever it
  /// contributed, evaluates [bundle]'s new source, and activates what that
  /// defines — reporting completion as a `reloadComplete` message carrying
  /// [token], since activation settles asynchronously.
  ///
  /// For the extension dev loop only (HALO-118). Throwing here means the new
  /// source failed to evaluate, and the bundle is then UNLOADED rather than
  /// reverted: nothing keeps the old source around to fall back to, and a dev
  /// server that just failed to build has nothing to serve either. The
  /// operator sees the build error and fixes it.
  void reloadBundle(ExtensionBundle bundle, int token);

  void invoke(int id, String category, String? key, String method, String argsJson);

  /// [wantsPartials] asks the kernel to narrate the fan-out — a roster and
  /// one message per hook as it settles — so a caller that stops waiting can
  /// still keep what arrived. Off by default because it doubles how much of
  /// each result crosses the bridge, and only a caller that will actually
  /// salvage them has anything to show for that.
  void invokeAll(int id, String category, String method, String argsJson, {bool wantsPartials = false});

  /// [callsJson] is a JSON list of `{category, key, method, args}`, each run
  /// as [invoke] would run it; [wantsPartials] as for [invokeAll], with the
  /// calls' indices as the roster.
  void invokeBatch(int id, String callsJson, {bool wantsPartials = false});
  void hostResponse(int callId, bool ok, String resultJson);

  /// Delivers one event on an extension's WebSocket (open, message, error,
  /// close) to the kernel, which hands it to the listener registered under
  /// [socketId]. Unlike [hostResponse] it answers no call: a socket's frames
  /// arrive whenever the peer sends them.
  void socketEvent(int socketId, String eventJson);

  /// Fires the extension timers now due — the host's answer to the kernel's
  /// `timerWake`, which says when to call this next.
  void runTimers();

  /// Tells the kernel the app was shown or hidden, which it passes on to each
  /// extension's `onShow`/`onHide`.
  void setAppVisible(bool visible);

  /// Drops the kernel's cached hook context (settings, account credentials)
  /// so the next hook call re-fetches — called after the host writes either.
  void invalidateContext();

  /// Points the sandbox's `Date` at the app clock (docs/design/time.md), as the
  /// anchor pair and speed the kernel needs to reproduce it. `anchorRealMillis`
  /// of 0 means real time.
  void setClockTravel(int anchorRealMillis, int anchorVirtualMillis, double speed);

  /// Asks for a `{type: 'pong'}` message on the [onMessage] channel as soon
  /// as the engine is free to run anything — after whatever it is busy with
  /// now. The heartbeat behind `EngineLoadFeed`'s stall reading.
  void ping();

  /// Pumps the engine's job queue, for backends (QuickJS) that don't have a
  /// real event loop and need manual pumping to process microtasks/promises.
  /// A no-op for backends (Worker) with a real event loop. Returns whether
  /// any job ran.
  bool pump();

  void dispose();
}

/// The app clock's travel state as the sandbox needs it: the anchor pair and
/// speed the kernel reproduces the clock from (docs/design/time.md §6).
///
/// Passed to [EngineRuntime.load] rather than only pushed afterwards, because
/// `load` evaluates every bundle AND calls `activateAll` — so a clock that
/// arrives after it returns has already missed activation, and an extension
/// that reads a date while activating bakes in the wrong one. This host has no
/// opinion on where the numbers come from: it never reads a clock itself, which
/// is what keeps it independent of the app's.
class ClockTravelState {
  final int anchorRealMillis;
  final int anchorVirtualMillis;
  final double speed;

  const ClockTravelState({required this.anchorRealMillis, required this.anchorVirtualMillis, required this.speed});

  /// Real time — no travel.
  const ClockTravelState.real() : anchorRealMillis = 0, anchorVirtualMillis = 0, speed = 1;

  bool get isReal => anchorRealMillis == 0 && speed == 1;
}
