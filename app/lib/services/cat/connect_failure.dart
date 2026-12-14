// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What a failed connect is called: the bounded class that telemetry and a
// DEVLOGCAT recording carry, and the words the equipment row shows for it —
// and, for the recording, what it says when a live connection ends.

import 'dart:async';

import 'package:halo_i18n/halo_i18n.dart';

import 'os_error_detail.dart';
import 'transport.dart';

/// A bounded classification, never the exception's text: `'$e'` routinely
/// carries the port path or host that failed. Matched on the type NAME for
/// SocketException because dart:io does not exist on web, where CatService
/// runs over Web Serial.
String connectFailureReason(Object error) {
  if (error is TimeoutException) return 'timeout';
  if (error.runtimeType.toString() == 'SocketException') return 'network';
  // A real type test, not a name match: SerialPortProblem lives in
  // transport.dart precisely so the two serial transports — which never
  // compile into the same binary — can both be recognized here. Its own
  // classification is carried from the throw site, which is the only place
  // that knows whether the port was absent, held or refused.
  if (error is SerialPortProblem) return 'serial:${error.failure.name}';
  if (error is SerialTcpBridgeClosed) return 'bridge_closed';
  return 'other';
}

/// The USB ids of the adapter a serial failure was on, where the transport
/// read them: a chip model, which identifies nobody, and the only way an
/// adapter no driver claims can say which one it is.
String? connectFailureUsbId(Object error) => error is SerialPortProblem ? error.usbId : null;

/// What the equipment row shows for a failed connect. [reason] is
/// [connectFailureReason]'s classification, reused rather than re-derived so
/// there's one place deciding what counts as a network or timeout error.
/// `'other'` keeps the exception's own words — `error.toString()` — since
/// guessing at an unfamiliar cause would be more likely to mislead an
/// operator than a raw Dart message already is.
String friendlyConnectError(String reason, Object error) {
  switch (reason) {
    case 'timeout':
      return t.settings.station.connectFailedTimeout;
    case 'network':
      return t.settings.station.connectFailedNetwork;
    // "Could not open /dev/cu.usbserial-FTB6SPL3: No such file or directory"
    // names a path the operator never typed and a POSIX errno they cannot
    // act on. Each of these says what to do about it instead — and they are
    // three different things to do, which is why one message for all of
    // them would send an operator to check a cable that is fine.
    case 'serial:missing':
      return t.settings.station.connectFailedDevice;
    case 'serial:busy':
      return t.settings.station.connectFailedBusy;
    case 'serial:denied':
      return t.settings.station.connectFailedDenied;
    case 'serial:lines':
      return t.settings.station.connectFailedLines;
    case 'serial:unsupported':
      return t.settings.station.connectFailedUnsupported;
    case 'serial:stuck':
      return t.settings.station.connectFailedStuck;
    case 'bridge_closed' when error is SerialTcpBridgeClosed:
      final said = error.said;
      return said == null ? t.settings.station.connectFailedBridgeClosed : t.settings.station.connectFailedBridgeSaid(said: said);
    default:
      // 'serial:other' included: a cause the transport could not place
      // keeps its own words rather than being translated into a guess.
      return '$error';
  }
}

/// The DEVLOGCAT line for a failed connect: [reason] (see
/// [connectFailureReason]) and the exception's type, never its text — a serial
/// open failure names the port, and the port carries the adapter's serial
/// number. The OS's own words are kept: they are what tell a network that is
/// gone ("Network is unreachable") from a radio that refused. So are the
/// adapter's USB ids ([connectFailureUsbId]), and how a Serial over TCP
/// bridge's connection closed: a clean hang-up or a reset in the path.
String connectFailedNote(String reason, Object error) {
  final os = osErrorDetail(error) ?? (error is SerialTcpBridgeClosed ? error.how : null);
  final usb = connectFailureUsbId(error);
  return 'connect failed: $reason (${error.runtimeType}${os == null ? '' : ': $os'})${usb == null ? '' : ' usb $usb'}';
}

/// The DEVLOGCAT line for a connection that closed on its own, with the
/// transport's reason when it has one — see [ExplainsClose].
String transportClosedNote(EquipmentConnection connection) => switch (connection) {
  ExplainsClose(closeReason: final why?) => 'connection closed by the transport: $why',
  _ => 'connection closed by the transport',
};
