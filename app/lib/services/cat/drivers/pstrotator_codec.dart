// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// PstRotator's UDP Control wire format, from its User's Manual (Rev 7.5,
// "UDP Control"). Pure — strings in, records out.
//
// Every message is one `<PST>…</PST>` envelope, and may carry several
// commands. Set commands are elements; queries are bare text:
//
//   <PST><AZIMUTH>85</AZIMUTH></PST>     turn to azimuth 85
//   <PST><ELEVATION>23</ELEVATION></PST> turn to elevation 23
//   <PST><STOP>1</STOP></PST>            stop
//   <PST>AZ?</PST>  →  AZ:xxx.x<CR>      to the UDP port + 1
//   <PST>EL?</PST>  →  EL:yy.y<CR>
//
// Set commands are answered by nothing the manual names, and a handful of
// others (ACQ, HOME, the satellite ones) by `OK:…` — none of which this
// layer sends.

/// Asks for the azimuth.
const pstAzimuthQuery = '<PST>AZ?</PST>';

/// Asks for the elevation.
const pstElevationQuery = '<PST>EL?</PST>';

/// Stops the rotator.
const pstStopCommand = '<PST><STOP>1</STOP></PST>';

/// Turns to [azimuth], and to [elevation] when there is one, in one message
/// — the manual's "many commands in one message" — so an az/el turn is never
/// half sent.
///
/// Whole degrees, as every example in the manual is. An azimuth is held to
/// 0–360: past either end it is a heading on no rotator.
String pstTurnCommand(num azimuth, {num? elevation}) =>
    pstCommand((azimuth: azimuth.round(), elevation: elevation?.round(), stop: false, askAzimuth: false, askElevation: false));

/// What one `<PST>…</PST>` envelope asks: where to turn, whether to stop,
/// which axes to report. Extensions read and write these through
/// `host.protocols`; the driver above sends only the fixed commands.
typedef PstCommand = ({int? azimuth, int? elevation, bool stop, bool askAzimuth, bool askElevation});

final _envelopePattern = RegExp(r'^<PST>(.*)</PST>$', dotAll: true, caseSensitive: false);
final _azimuthElement = RegExp(r'<AZIMUTH>\s*(-?\d+(?:\.\d+)?)\s*</AZIMUTH>', caseSensitive: false);
final _elevationElement = RegExp(r'<ELEVATION>\s*(-?\d+(?:\.\d+)?)\s*</ELEVATION>', caseSensitive: false);
final _stopElement = RegExp(r'<STOP>\s*1\s*</STOP>', caseSensitive: false);

/// The envelope [text] carries, or null for text that is not one.
PstCommand? parsePstCommand(String text) {
  final inner = _envelopePattern.firstMatch(text.trim())?.group(1);
  if (inner == null) return null;
  int? degrees(RegExp element) {
    final match = element.firstMatch(inner);
    return match == null ? null : double.parse(match.group(1)!).round();
  }

  final bare = inner.replaceAll(RegExp(r'<[^>]*>[^<]*</[^>]*>'), '').toUpperCase();
  return (
    azimuth: degrees(_azimuthElement),
    elevation: degrees(_elevationElement),
    stop: _stopElement.hasMatch(inner),
    askAzimuth: bare.contains('AZ?'),
    askElevation: bare.contains('EL?'),
  );
}

/// One envelope carrying every part of [command] that is set, the turn
/// first, as [pstTurnCommand] holds it.
String pstCommand(PstCommand command) {
  final out = StringBuffer('<PST>');
  if (command.azimuth != null) out.write('<AZIMUTH>${command.azimuth!.clamp(0, 360)}</AZIMUTH>');
  if (command.elevation != null) out.write('<ELEVATION>${command.elevation}</ELEVATION>');
  if (command.stop) out.write('<STOP>1</STOP>');
  if (command.askAzimuth) out.write('AZ?');
  if (command.askElevation) out.write('EL?');
  out.write('</PST>');
  return out.toString();
}

/// One answer as PstRotator sends it, to the port after the one it
/// listens on: `AZ:85.0` and a carriage return.
String pstReading(PstReading reading) => '${reading.elevation ? 'EL' : 'AZ'}:${reading.degrees.toStringAsFixed(1)}\r';

/// One answer: which axis, and where it points, in whole degrees.
typedef PstReading = ({bool elevation, int degrees});

final _readingPattern = RegExp(r'^(AZ|EL):\s*(-?\d+(?:\.\d+)?)');

/// An `AZ:` or `EL:` answer, or null for anything else — an `OK:` echo, a
/// `MODE:`, or something only a later PstRotator says.
PstReading? parsePstReading(String line) {
  final match = _readingPattern.firstMatch(line.trim());
  if (match == null) return null;
  return (elevation: match.group(1) == 'EL', degrees: double.parse(match.group(2)!).round());
}
