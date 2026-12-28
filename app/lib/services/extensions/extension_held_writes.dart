// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The pacing of an extension's writes to the app's own surfaces, which
// extension_host_calls.dart puts its status bar and FYI line writes through.

part of 'extension_service.dart';

/// One extension's writes to a surface, coalesced: a write lands at once
/// when none of that extension's landed within [span], else the latest under
/// each key lands when the span ends. A write reads nothing of the call that
/// asked for it: a malformed call fails at the call, where its params are
/// read, not in a flush timer nobody awaits.
class _HeldWrites {
  _HeldWrites(this.span);

  final Duration span;

  /// Each extension's writes held for its next flush, by key — present, empty
  /// or not, while a flush is scheduled.
  final Map<String, Map<String, void Function()>> _held = {};
  final Map<String, Timer> _flush = {};

  /// The keys [ns] has writes held under.
  Iterable<String> heldKeys(String ns) => _held[ns]?.keys ?? const [];

  void write(String ns, String key, void Function() write) {
    final held = _held[ns];
    if (held != null) {
      held[key] = write;
      return;
    }
    write();
    _held[ns] = {};
    _flush[ns] = Timer(span, () => _flushHeld(ns));
  }

  /// Lands what [ns] held, and holds the span open after a flush that landed
  /// anything: a storm lands once a span, not twice at a span's edges.
  void _flushHeld(String ns) {
    final held = _held.remove(ns);
    _flush.remove(ns);
    if (held == null || held.isEmpty) return;
    for (final write in held.values) {
      write();
    }
    _held[ns] = {};
    _flush[ns] = Timer(span, () => _flushHeld(ns));
  }

  /// Forgets the write held under [key], which [ns] has just taken down.
  void forget(String ns, String key) => _held[ns]?.remove(key);

  /// Forgets everything held for [namespaces], whose extensions are gone.
  void drop(Iterable<String> namespaces) {
    for (final ns in namespaces) {
      _held.remove(ns);
      _flush.remove(ns)?.cancel();
    }
  }
}
