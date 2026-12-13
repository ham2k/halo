// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A batch from a peer that will not apply. The session drops on a failure
// so the reconnect retries the batch from the same cursor, which is what
// gets a transient lock past it. A record that can never apply fails the
// same way every time, and without a count of the attempts the pair loops
// connect, fail, reconnect for good while the rest of the operation never
// arrives.

/// Failed attempts at each batch, across the sessions a reconnect makes —
/// so one per [PeerService], like [PeerJoinLimit]. In memory only: a restart
/// gives a stuck batch its retries again, which costs three reconnects.
class PeerApplyFailures {
  PeerApplyFailures({this.skipAfter = 3});

  /// Attempts at one batch before its records are applied one at a time and
  /// those that still fail are skipped.
  final int skipAfter;

  /// Per device and operation: where the failing batch starts, and how many
  /// times it has failed. Keyed on the start, not the end: a sender still
  /// logging serves the batch longer on every reconnect, and a count keyed
  /// on its end would start over each time and never reach [skipAfter].
  final Map<String, (int, int)> _attempts = {};

  /// Counts a failed attempt at the batch from [deviceId] for [operationUuid]
  /// served after [cursor]; true once it has failed [skipAfter] times.
  bool failed(String deviceId, String operationUuid, int cursor) {
    final key = '$deviceId|$operationUuid';
    final (start, attempts) = _attempts[key] ?? (cursor, 0);
    final counted = start == cursor ? attempts + 1 : 1;
    _attempts[key] = (cursor, counted);
    return counted >= skipAfter;
  }

  /// The batch is past: applied, or its bad records skipped.
  void cleared(String deviceId, String operationUuid) => _attempts.remove('$deviceId|$operationUuid');
}

/// A record from a peer that failed on its own, and was skipped so the rest
/// could arrive. It comes again if the peer changes it.
class PeerSkippedRecord {
  const PeerSkippedRecord({required this.isQso, required this.uuid, required this.error, required this.stackTrace});

  final bool isQso;
  final String? uuid;
  final Object error;
  final StackTrace stackTrace;
}
