// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

/// Lets a long loop on the UI isolate give the UI its frames.
///
/// A loop checks [due] per item and, when it is, reports progress and awaits
/// [pause]. Without the pause, a whole-log file's parse or hash pass runs as
/// one task: the browser paints nothing, and a progress bar set along the way
/// shows only its last value.
///
/// A monotonic stopwatch rather than the app clock: developer time travel
/// must not change how often the loop pauses.
class FrameYield {
  FrameYield({this.budget = const Duration(milliseconds: 60)});

  /// How long the loop may run between pauses. Long enough that the pauses
  /// cost the loop little — a browser waits at least 4 ms before a nested
  /// zero-delay timer, and a debug build's frame takes far longer — while a
  /// progress bar still moves several times a second.
  final Duration budget;

  final Stopwatch _since = Stopwatch()..start();

  /// Whether the loop has run for [budget] since the last pause.
  bool get due => _since.elapsed >= budget;

  /// Yields to the event loop — a macrotask, so the browser can paint — and
  /// restarts the budget.
  Future<void> pause() async {
    await Future<void>.delayed(Duration.zero);
    _since.reset();
  }
}
