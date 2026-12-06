// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Hook calls by [HookRef], so lib code names a hook through halo_core's
// catalog ([Hooks]) instead of spelling its category and method at the call.
// Extension methods rather than a change to [ExtensionHost] itself: every
// stand-in for the host keeps the one surface it already implements.

import 'dart:async';

import 'package:halo_core/halo_core.dart' show HookRef;

import '../halo_extension_host.dart' show ExtensionHost;

extension HookCalls on ExtensionHost {
  /// [ExtensionHost.invokeHook] for [hook].
  Future<dynamic> invoke(HookRef hook, {String? key, Object? args, Duration timeout = const Duration(seconds: 10)}) =>
      invokeHook(hook.category, key: key, method: hook.method, args: args, timeout: timeout);

  /// [ExtensionHost.invokeHookAll] for [hook].
  Future<List<Map<String, dynamic>>> invokeAll(HookRef hook, {Object? args, Duration timeout = const Duration(seconds: 10), bool partialOnTimeout = false}) =>
      invokeHookAll(hook.category, method: hook.method, args: args, timeout: timeout, partialOnTimeout: partialOnTimeout);

  /// Runs [call], a call into the engine no one at the keyboard is waiting
  /// on, once every such call started before it on this host has settled.
  ///
  /// The engine runs one call at a time, in the order the calls reach it,
  /// and a call that has begun runs to its end. Sent as they arise, a pass's
  /// chunks and the spots board's scoring queue up in the engine, and a
  /// keystroke's call reaches it behind all of them; held here, one at a
  /// time, the keystroke waits for the one running. [call] makes one engine
  /// call and waits on no other background call: one that did would wait
  /// for its own turn, and hold up the lane for [kBackgroundLaneWait].
  Future<T> inBackground<T>(Future<T> Function() call) => (_lanes[this] ??= _BackgroundLane()).run(call);
}

/// The longest a background call holds the lane once it has begun. Past it
/// the next call goes regardless: a lane that never moves costs every
/// background call after it. Longer than any background call's own timeout
/// (a rescore's first chunk, reading the whole log, has a minute), so it is
/// only ever reached by a call that never settles; one merely slow keeps the
/// lane, as a second call in the engine beside it would put a keystroke
/// behind both.
const kBackgroundLaneWait = Duration(seconds: 90);

final _lanes = Expando<_BackgroundLane>('background lane');

class _BackgroundLane {
  Future<void> _tail = Future<void>.value();

  Future<T> run<T>(Future<T> Function() call) {
    final ahead = _tail;
    final result = ahead.then((_) => call());
    // Settled either way: the caller hears of its own failure, and the next
    // call goes once it is over. The wait counts from when this call begins,
    // not from when it was queued: counted from the queue, every call behind
    // one that runs long would reach the engine together.
    _tail = ahead.then((_) => result.then<void>((_) {}, onError: (Object _) {}).timeout(kBackgroundLaneWait, onTimeout: () {}));
    return result;
  }
}
