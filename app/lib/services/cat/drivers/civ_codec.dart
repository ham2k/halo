// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// CI-V is Icom's command protocol, shared across their transceiver line and
// officially documented per radio (the IC-705 CI-V Reference Guide). Pure:
// it builds and parses byte frames and knows nothing about serial ports,
// sockets or timers.
//
// Frame: FE FE <to> <from> <command> [<sub>] [<data>…] FD
//
// PROVENANCE: derived from Icom's own published CI-V documentation and from
// app-polo's CivProtocol.js (same author, MPL-2.0). Nothing here comes from
// wfview, which is GPLv3 and cannot be transcribed into this codebase.
//
// Four things app-polo's version did not do, each of which cost it
// something on the bench:
//   - it ignored FB/FA (ACK/NG), so a rejected command looked like silence;
//   - it did not check the destination address, so it could not tell its own
//     echo from a real reply — CI-V is a bus, and the radio echoes;
//   - its residual buffer was unbounded, so a stream that never produced a
//     terminator grew without limit;
//   - it hardcoded the controller address and always sent filter `01` on a
//     mode change, silently overriding the operator's filter selection.

/// Frame delimiters.
const civPreamble = 0xFE;
const civTerminator = 0xFD;

/// Frames addressed here are broadcast — what a radio sends when
/// "transceive" is on and it is announcing a change rather than answering.
const civBroadcastAddress = 0x00;

/// The controller (us). 0xE0 is the conventional default for a PC.
const civDefaultControllerAddress = 0xE0;

/// Default CI-V addresses, per radio. The IC-705 ships as 0xA4; the others
/// are here because the codec is model-agnostic and the driver takes the
/// address as configuration.
const civRadioAddresses = <String, int>{'IC-705': 0xA4, 'IC-7300': 0x94, 'IC-9700': 0xA2, 'IC-7610': 0x98, 'IC-905': 0xAC};

class CivCommand {
  /// Unsolicited frequency announcement (transceive).
  static const transceiveFrequency = 0x00;

  /// Unsolicited mode announcement (transceive).
  static const transceiveMode = 0x01;
  static const readFrequency = 0x03;
  static const readMode = 0x04;
  static const setFrequency = 0x05;
  static const setMode = 0x06;

  /// Read/set level data — a sub-command byte (see [civLevelRfPower])
  /// selects which level. Same command number for both directions: a
  /// request carries only the sub-command, a set also carries the value.
  static const readSetLevel = 0x14;

  /// Read meter data — read-only, unlike [readSetLevel]: a sub-command
  /// byte (see [civMeterDcInputVoltage]) selects which meter, and there is
  /// no matching "set".
  static const readMeter = 0x15;

  /// Reads or sets a function's switch — a sub-command byte (see
  /// [civFunctionMonitor]) selects which, and one data byte, 0x00 off or
  /// 0x01 on, sets it or answers the read.
  static const functionSwitch = 0x16;

  /// Keys the ASCII text that follows through the radio's keyer — up to 30
  /// characters, and a lone 0xFF instead of text aborts what is keying.
  /// The radio NAKs a second message while the first is still going out,
  /// which is why a session paces them (cw_send_queue.dart).
  static const sendCw = 0x17;

  /// Selects or reads which of the radio's own antenna ports is in use —
  /// see [buildReadAntennaFrame].
  static const antenna = 0x12;

  /// Sub-command 0x00 with one data byte: reads or sets whether the radio
  /// is transmitting. Read here only, to learn when a voice memory has
  /// finished — 0x28 says nothing about its own progress. Sub-command 0x01
  /// is the antenna tuner — see [civTunerStatus].
  static const transmitStatus = 0x1C;

  /// "Various settings" — a sub-command byte selects which: the menu
  /// ([civSettingMenu]), the DATA submode ([civSettingDataMode]) and the
  /// filter width ([civSettingFilterWidth]).
  static const settings = 0x1A;

  /// Sub-command 0x00 with one data byte: 0x01-0x08 transmits voice memory
  /// T1-T8, 0x00 stops the one playing. Documented on the IC-7300MK2 and
  /// IC-7610; the same command is reported working on the IC-7300 and
  /// IC-705, whose guides omit it. Nothing in CI-V records one.
  static const voiceMemory = 0x28;

  /// The radio accepted the command.
  static const ack = 0xFB;

  /// The radio rejected it. polo ignored this, so a command the radio
  /// refused was indistinguishable from one it never received.
  static const nak = 0xFA;
}

const civModeCodes = <String, int>{
  'LSB': 0x00,
  'USB': 0x01,
  'AM': 0x02,
  'CW': 0x03,
  'RTTY': 0x04,
  'FM': 0x05,
  'WFM': 0x06,
  'CW-R': 0x07,
  'RTTY-R': 0x08,
  // IC-705 (and other D-STAR radios).
  'DV': 0x17,
};

final Map<int, String> _modeNamesByCode = {for (final entry in civModeCodes.entries) entry.value: entry.key};

String? civModeNameForCode(int code) => _modeNamesByCode[code];

int? civCodeForModeName(String? name) => name == null ? null : civModeCodes[name.toUpperCase()];

/// Where a CI-V frequency takes a sixth byte, because ten digits run out:
/// the IC-905's CI-V guide (A7711-9EX-2) gives its 10 GHz band twelve
/// digits and every band below it ten. Without the sixth byte, 10.368 GHz
/// goes out as 368 MHz.
const civSixByteFrequencyHz = 10000000000;

/// Frequency is five BCD bytes, **least-significant pair first**: byte 0
/// holds the 1 Hz/10 Hz digits, byte 4 the 100 MHz/1 GHz digits. Each byte
/// packs two decimal digits, more significant in the upper nibble.
///
/// The byte order is the part that catches people — it is the reverse of
/// how the number reads.
///
/// Six bytes from [civSixByteFrequencyHz] up — see there.
List<int> encodeBcdFrequency(int freqHz) {
  final width = freqHz.abs() >= civSixByteFrequencyHz ? 12 : 10;
  final digits = freqHz.abs().toString().padLeft(width, '0');
  final trimmed = digits.substring(digits.length - width);
  return [for (var i = width - 2; i >= 0; i -= 2) (int.parse(trimmed[i]) << 4) | int.parse(trimmed[i + 1])];
}

/// Null for anything that isn't valid BCD — a nibble above 9 means the
/// bytes are not a frequency, and reading them as one would tune the radio
/// somewhere arbitrary.
int? decodeBcdFrequency(List<int> bytes) {
  final buffer = StringBuffer();
  for (var i = bytes.length - 1; i >= 0; i--) {
    final tens = (bytes[i] >> 4) & 0x0F;
    final ones = bytes[i] & 0x0F;
    if (tens > 9 || ones > 9) return null;
    buffer.write(tens);
    buffer.write(ones);
  }
  return int.tryParse(buffer.toString());
}

/// The sub-command selecting RF power within a 0x14 read/set-level frame.
/// Same sub-id across the line this driver targets (IC-705/7300/9700/7610).
const civLevelRfPower = 0x0A;

/// The AF and RF gain sub-commands of [CivCommand.readSetLevel], each
/// 0-255 — the same across the line this driver targets.
const civLevelAfGain = 0x01, civLevelRfGain = 0x02;

List<int> buildSetLevelFrame({required int to, int from = civDefaultControllerAddress, required int level, required int value}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.readSetLevel, data: [level, ...encodeCivLevel(value)]);

/// The keyer speed sub-command of [CivCommand.readSetLevel]: 0-255 standing
/// for 6-48 WPM, the range every current Icom keyer shares.
const civLevelKeyerSpeed = 0x0C;

/// The keyer's own limits, from the IC-7300/IC-705 CI-V guides.
const civKeyerSpeedMin = 6;
const civKeyerSpeedMax = 48;

/// The 0x14 0x0C level for [wpm]: linear over the keyer's range, which is
/// within one step of the radio's own table at every speed (hamlib's
/// `cw_lookup` for the same command lists 84 for 20 WPM against 85 here).
int civLevelForKeyerSpeed(int wpm) =>
    ((wpm.clamp(civKeyerSpeedMin, civKeyerSpeedMax) - civKeyerSpeedMin) * 255 / (civKeyerSpeedMax - civKeyerSpeedMin)).round();

/// The inverse of [civLevelForKeyerSpeed], rounded to a whole WPM.
int civKeyerSpeedForLevel(int level) => civKeyerSpeedMin + (level.clamp(0, 255) * (civKeyerSpeedMax - civKeyerSpeedMin) / 255).round();

/// A 0x14-family level: two BCD bytes, MOST-significant pair first (the
/// opposite byte order from [encodeBcdFrequency]) — 0000-0255 standing for
/// 0-100% of whatever the level in question maxes out at.
List<int> encodeCivLevel(int value) {
  final digits = value.clamp(0, 255).toString().padLeft(4, '0');
  return [(int.parse(digits[0]) << 4) | int.parse(digits[1]), (int.parse(digits[2]) << 4) | int.parse(digits[3])];
}

/// Null for anything that isn't exactly two valid-BCD bytes.
int? decodeCivLevel(List<int> bytes) {
  if (bytes.length != 2) return null;
  final buffer = StringBuffer();
  for (final byte in bytes) {
    final tens = (byte >> 4) & 0x0F;
    final ones = byte & 0x0F;
    if (tens > 9 || ones > 9) return null;
    buffer.write(tens);
    buffer.write(ones);
  }
  return int.tryParse(buffer.toString());
}

/// One complete CI-V frame.
class CivFrame {
  final int to;
  final int from;
  final int command;

  /// Everything between the command and the terminator.
  final List<int> data;

  const CivFrame({required this.to, required this.from, required this.command, this.data = const []});

  bool get isAck => command == CivCommand.ack;
  bool get isNak => command == CivCommand.nak;

  /// Sent by us and reflected back. CI-V is a bus and the radio echoes what
  /// it receives, so this is normal traffic to be skipped, not an error.
  bool isEchoOf(int controllerAddress) => from == controllerAddress;

  /// Addressed to us, or broadcast (a transceive announcement).
  bool isFor(int controllerAddress) => to == controllerAddress || to == civBroadcastAddress;

  @override
  bool operator ==(Object other) => other is CivFrame && other.to == to && other.from == from && other.command == command && _sameBytes(other.data, data);

  @override
  int get hashCode => Object.hash(to, from, command, Object.hashAll(data));

  @override
  String toString() =>
      'CivFrame(to: 0x${to.toRadixString(16)}, from: 0x${from.toRadixString(16)}, '
      'cmd: 0x${command.toRadixString(16)}, data: ${data.map((b) => b.toRadixString(16).padLeft(2, '0')).join(' ')})';
}

bool _sameBytes(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

List<int> buildCivFrame({required int to, int from = civDefaultControllerAddress, required int command, List<int> data = const []}) => [
  civPreamble,
  civPreamble,
  to,
  from,
  command,
  ...data,
  civTerminator,
];

/// [CivCommand.settings] sub-command: the radio's menu, an item named by two
/// BCD bytes whose numbering is each model's own. A read is `05 <hi> <lo>`
/// and answers with its value after them; a set carries the value.
const civSettingMenu = 0x05;

/// [CivCommand.settings] sub-command: the DATA submode (USB-D and the like).
/// A read answers `06 <data> <filter>`, data 0x00 off and 0x01-0x03 D1-D3; a
/// set carries the same two bytes, the filter 0x00 when data is off.
const civSettingDataMode = 0x06;

/// The IC-7200's [civSettingDataMode]: the same bytes on 0x04, per hamlib
/// (`RIG_IS_IC7200 ? 0x04 : S_MEM_DATA_MODE`). Its 0x06 is something else.
const civSettingDataModeIc7200 = 0x04;

/// Pinned by an entry whose radio keeps its DATA submode on another
/// sub-command than [civSettingDataMode] — the IC-7200's
/// [civSettingDataModeIc7200]. Never a field: it is a fact about the model.
const civDataModeSubConfigKey = 'civDataModeSub';

/// `0x1A 0x06` and the like, for a diagnostic naming the read a radio lacks.
String civSettingName(int sub) => '0x1A 0x${sub.toRadixString(16).padLeft(2, '0').toUpperCase()}';

/// [sub] is the radio's DATA sub-command — [civSettingDataMode] but on an
/// IC-7200 — here and in the set and parse below.
List<int> buildReadDataModeFrame({required int to, int from = civDefaultControllerAddress, int sub = civSettingDataMode}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.settings, data: [sub]);

/// D1 when [on], with [filter] (FIL1-FIL3); off sends the filter byte as 0x00.
List<int> buildSetDataModeFrame({required int to, int from = civDefaultControllerAddress, required bool on, int filter = 0x01, int sub = civSettingDataMode}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.settings, data: [sub, on ? 0x01 : 0x00, on ? filter : 0x00]);

/// `frame.data` of a 0x1A reply: whether the DATA submode is on, or null for
/// a reply to another sub-command.
bool? parseDataModeData(List<int> data, {int sub = civSettingDataMode}) => data.length < 2 || data[0] != sub ? null : data[1] != 0x00;

List<int> buildReadFrequencyFrame({required int to, int from = civDefaultControllerAddress}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.readFrequency);

List<int> buildReadModeFrame({required int to, int from = civDefaultControllerAddress}) => buildCivFrame(to: to, from: from, command: CivCommand.readMode);

List<int> buildSetFrequencyFrame({required int to, int from = civDefaultControllerAddress, required int freqHz}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.setFrequency, data: encodeBcdFrequency(freqHz));

/// [filter] is deliberately optional and omitted by default. polo always
/// sent `01`, which silently forced the operator's filter to FIL1 every
/// time the mode changed. Sending the mode alone leaves it alone.
List<int>? buildSetModeFrame({required int to, int from = civDefaultControllerAddress, required String? mode, int? filter}) {
  final code = civCodeForModeName(mode);
  if (code == null) return null;
  return buildCivFrame(to: to, from: from, command: CivCommand.setMode, data: [code, ?filter]);
}

List<int> buildReadPowerLevelFrame({required int to, int from = civDefaultControllerAddress}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.readSetLevel, data: [civLevelRfPower]);

List<int> buildSetPowerLevelFrame({required int to, int from = civDefaultControllerAddress, required int level}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.readSetLevel, data: [civLevelRfPower, ...encodeCivLevel(level)]);

/// `frame.data` from a 0x14 reply, once it's been confirmed to be the RF
/// power sub-command — null for a reply too short to hold the 2-byte level,
/// or one that fails BCD decoding.
int? parsePowerLevelData(List<int> data) => data.length < 3 ? null : decodeCivLevel(data.sublist(1, 3));

List<int> buildReadKeyerSpeedFrame({required int to, int from = civDefaultControllerAddress}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.readSetLevel, data: [civLevelKeyerSpeed]);

List<int> buildSetKeyerSpeedFrame({required int to, int from = civDefaultControllerAddress, required int level}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.readSetLevel, data: [civLevelKeyerSpeed, ...encodeCivLevel(level)]);

/// `frame.data` from a 0x14 reply already confirmed to be the keyer-speed
/// sub-command — the same two BCD bytes as [parsePowerLevelData].
int? parseKeyerSpeedLevelData(List<int> data) => parsePowerLevelData(data);

/// The transmit monitor's level, a sub-command of [CivCommand.readSetLevel]
/// set with [buildSetLevelFrame], 0-255 — the voice monitor's alone: "You can
/// hear the CW sidetone regardless of the Monitor function setting" (the
/// IC-7300's CI-V reference). Icom's IC-7300, IC-7300MK2, IC-9700 and IC-905
/// CI-V references.
const civLevelMonitor = 0x15;

/// [CivCommand.functionSwitch]'s monitor switch — the voice monitor that
/// [civLevelMonitor] sets the level of. The same references.
const civFunctionMonitor = 0x45;

List<int> buildReadMonitorLevelFrame({required int to, int from = civDefaultControllerAddress}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.readSetLevel, data: const [civLevelMonitor]);

List<int> buildReadMonitorSwitchFrame({required int to, int from = civDefaultControllerAddress}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.functionSwitch, data: const [civFunctionMonitor]);

List<int> buildSetMonitorSwitchFrame({required int to, int from = civDefaultControllerAddress, required bool on}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.functionSwitch, data: [civFunctionMonitor, on ? 0x01 : 0x00]);

/// `frame.data` of a 0x16 reply: whether the monitor is on, or null for
/// another function, a short reply, or a state byte other than 00/01.
bool? parseMonitorSwitchData(List<int> data) {
  if (data.length != 2 || data[0] != civFunctionMonitor) return null;
  return switch (data[1]) {
    0x00 => false,
    0x01 => true,
    _ => null,
  };
}

/// A [civSettingMenu] item whose value is a 0x14-family level, 0000-0255 —
/// [item] is its two BCD bytes, `[0x01, 0x58]` for item 0158.
List<int> buildReadMenuFrame({required int to, int from = civDefaultControllerAddress, required List<int> item}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.settings, data: [civSettingMenu, ...item]);

List<int> buildSetMenuLevelFrame({required int to, int from = civDefaultControllerAddress, required List<int> item, required int value}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.settings, data: [civSettingMenu, ...item, ...encodeCivLevel(value)]);

/// `frame.data` of a 0x1A reply: the level [item] holds, or null for another
/// sub-command or item, or a value that is not two BCD bytes.
int? parseMenuLevelData(List<int> data, List<int> item) {
  if (data.length != 5 || data[0] != civSettingMenu || data[1] != item[0] || data[2] != item[1]) return null;
  return decodeCivLevel(data.sublist(3));
}

/// [text] must already be sanitized (cw_send_queue.dart) and at most
/// [civCwMaxChars] long — the codec sends what it is given.
List<int> buildSendCwFrame({required int to, int from = civDefaultControllerAddress, required String text}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.sendCw, data: text.codeUnits);

/// Aborts the message being keyed.
List<int> buildStopCwFrame({required int to, int from = civDefaultControllerAddress}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.sendCw, data: const [0xFF]);

/// What one [CivCommand.sendCw] may carry, per the CI-V guides.
const civCwMaxChars = 30;

/// T1-T8 on every Icom with a voice keyer.
const civVoiceMemoryCount = 8;

/// Transmits voice memory [n], 1-based up to [civVoiceMemoryCount].
List<int> buildPlayVoiceMemoryFrame({required int to, int from = civDefaultControllerAddress, required int n}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.voiceMemory, data: [0x00, n.clamp(1, civVoiceMemoryCount)]);

/// Stops the voice memory being transmitted.
List<int> buildStopVoiceMemoryFrame({required int to, int from = civDefaultControllerAddress}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.voiceMemory, data: const [0x00, 0x00]);

List<int> buildReadTransmitStatusFrame({required int to, int from = civDefaultControllerAddress}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.transmitStatus, data: const [0x00]);

/// Keys ([on]) or unkeys the transmitter: the same sub-command the read
/// asks, with the state as its data byte.
List<int> buildSetTransmitFrame({required int to, int from = civDefaultControllerAddress, required bool on}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.transmitStatus, data: [0x00, on ? 0x01 : 0x00]);

/// `frame.data` of a 0x1C reply: sub-command 0x00 then 0x00 (receiving) or
/// 0x01 (transmitting). Null for any other sub-command or a short reply.
bool? parseTransmitStatusData(List<int> data) {
  if (data.length < 2 || data[0] != 0x00) return null;
  return switch (data[1]) {
    0x00 => false,
    0x01 => true,
    _ => null,
  };
}

/// [CivCommand.transmitStatus] sub-command: the antenna tuner. One data
/// byte, read and set alike — [civTunerThrough], [civTunerInline], or
/// [civTunerTuning] while a tune is on the air. A radio with no internal
/// tuner (the IC-705, the IC-9700) answers the read with an NG.
const civTunerStatus = 0x01;
const civTunerThrough = 0x00;
const civTunerInline = 0x01;

/// A tune under way — transmits. Sent only by [buildStartTuneFrame], on the
/// operator's explicit request (cat.md § Tuner).
const civTunerTuning = 0x02;

List<int> buildReadTunerFrame({required int to, int from = civDefaultControllerAddress}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.transmitStatus, data: const [civTunerStatus]);

/// In line ([inline]) or through — never [civTunerTuning], which transmits
/// and is [buildStartTuneFrame]'s.
List<int> buildSetTunerFrame({required int to, int from = civDefaultControllerAddress, required bool inline}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.transmitStatus, data: [civTunerStatus, inline ? civTunerInline : civTunerThrough]);

/// Starts a tune — a carrier on the air.
List<int> buildStartTuneFrame({required int to, int from = civDefaultControllerAddress}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.transmitStatus, data: const [civTunerStatus, civTunerTuning]);

/// `frame.data` of a 0x1C reply: the tuner's state byte, or null for any
/// other sub-command, a short reply, or a state this codec does not know.
int? parseTunerData(List<int> data) {
  if (data.length < 2 || data[0] != civTunerStatus) return null;
  final state = data[1];
  return state == civTunerThrough || state == civTunerInline || state == civTunerTuning ? state : null;
}

/// [CivCommand.settings] sub-command: the IF filter width — of the filter in
/// use (FIL1-FIL3), which it never changes. One BCD byte, read and set
/// alike, indexing a table that depends on the mode: [civFilterWidthsSsbCw],
/// [civFilterWidthsAm]. The IC-7200 puts this on sub-command 0x02 instead
/// ([civSettingFilterWidthIc7200]), and hamlib never asks it of the Xiegu
/// G90, X108G or X5105.
const civSettingFilterWidth = 0x03;

/// The IC-7200's [civSettingFilterWidth], on 0x02 with the same tables, per
/// hamlib (`RIG_IS_IC7200 ? 0x02 : S_MEM_FILT_WDTH`). Its 0x03 is its menu
/// (hamlib reads VOX delay as `1A 03 55`), so the line's width read there
/// would be refused at best — and with it the passband given up.
const civSettingFilterWidthIc7200 = 0x02;

/// Pinned by an entry whose radio keeps its filter width on another
/// sub-command than [civSettingFilterWidth] — the IC-7200's
/// [civSettingFilterWidthIc7200]. Never a field: it is a fact about the model.
const civFilterWidthSubConfigKey = 'civFilterWidthSub';

/// Hz for each [civSettingFilterWidth] index in SSB and CW, from Icom's
/// IC-7300MK2 CI-V reference guide: 50 Hz steps from 50 Hz to 500 Hz (00-09),
/// then 100 Hz steps from 600 Hz to 3.6 kHz (10-40). RTTY shares the table
/// but stops at 2.7 kHz (31).
final List<int> civFilterWidthsSsbCw = List.unmodifiable([for (var i = 0; i <= 40; i++) i < 10 ? (i + 1) * 50 : (i - 4) * 100]);

/// The same for AM: 200 Hz steps from 200 Hz to 10 kHz (00-49).
final List<int> civFilterWidthsAm = List.unmodifiable([for (var i = 0; i <= 49; i++) (i + 1) * 200]);

/// The index in [widths] nearest [widthHz] — the narrower of two equally
/// near.
int civFilterWidthIndex(List<int> widths, int widthHz) {
  var best = 0;
  for (var i = 1; i < widths.length; i++) {
    if ((widths[i] - widthHz).abs() < (widths[best] - widthHz).abs()) best = i;
  }
  return best;
}

/// [sub] is the radio's width sub-command — [civSettingFilterWidth] but on
/// an IC-7200 — here and in the set and parse below.
List<int> buildReadFilterWidthFrame({required int to, int from = civDefaultControllerAddress, int sub = civSettingFilterWidth}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.settings, data: [sub]);

List<int> buildSetFilterWidthFrame({required int to, int from = civDefaultControllerAddress, required int index, int sub = civSettingFilterWidth}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.settings, data: [sub, ((index ~/ 10) << 4) | (index % 10)]);

/// `frame.data` of a 0x1A reply: the filter width index, or null for another
/// sub-command, a short reply, or a byte that is not BCD.
int? parseFilterWidthData(List<int> data, {int sub = civSettingFilterWidth}) {
  if (data.length < 2 || data[0] != sub) return null;
  final tens = data[1] >> 4, ones = data[1] & 0x0F;
  return tens > 9 || ones > 9 ? null : tens * 10 + ones;
}

/// [CivCommand.antenna], from Icom's IC-7610, IC-7760 and IC-7300MK2 CI-V
/// reference guides: the reply, and a set, carry the port as the
/// sub-command byte — 00=ANT1 to 03=ANT4 — and, on a radio with receive
/// antenna connectors, one data byte: whether receive goes through them (01)
/// or the selected port (00). The read is the bare command, as hamlib asks
/// it. An IC-7300MK2 lists only 00, its one "ANT". On a radio whose antenna
/// type is set to "RX-I/O" the guides call 01 invalid, and 00 is always
/// answered.
List<int> buildReadAntennaFrame({required int to, int from = civDefaultControllerAddress}) => buildCivFrame(to: to, from: from, command: CivCommand.antenna);

/// [rxAntenna] null sends the port alone, for a radio whose reply carries no
/// receive antenna byte.
List<int> buildSetAntennaFrame({required int to, int from = civDefaultControllerAddress, required int port, bool? rxAntenna}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.antenna, data: [port, if (rxAntenna != null) rxAntenna ? 0x01 : 0x00]);

/// `frame.data` of a 0x12 reply: the port index, and whether the receive
/// antenna connectors are in use — null where the reply carries no such
/// byte. Null altogether for an empty or over-long reply, a port past ANT4,
/// or a receive byte other than 00/01.
({int port, bool? rxAntenna})? parseAntennaData(List<int> data) {
  if (data.isEmpty || data.length > 2 || data[0] > 0x03) return null;
  if (data.length == 1) return (port: data[0], rxAntenna: null);
  return switch (data[1]) {
    0x00 => (port: data[0], rxAntenna: false),
    0x01 => (port: data[0], rxAntenna: true),
    _ => null,
  };
}

/// The DC input meter — a 0-255 reading like every other meter, NOT a
/// voltage.
///
/// Icom's own guide gives the scale as a two-segment curve (00 00=0 V,
/// 00 13=10 V, 02 41=16 V on an IC-7300MK2), which is nothing like the
/// tenths-of-a-volt this was once read as. It is also a 13.8 V radio's
/// curve, and this codec serves the whole line, so no voltage is reported
/// from it at all until a per-model table says what it means — see
/// info/icom/civ-generic.json.
///
/// What it IS used for needs no scale: an IC-705 running on its own battery
/// reads far lower here than one on external DC (raw ~115 against ~195,
/// measured on the bench), and the RF-power SET level does not move either
/// way while actual output is quietly capped. The threshold is a raw
/// number compared against raw numbers, which is why that check survived
/// the scale being wrong.
const civMeterDcInputVoltage = 0x15;

/// RF power actually leaving the radio, as a 0-255 meter reading — NOT the
/// SET level (0x14 0x0A), which is what the radio was ASKED for and does not
/// move when an ATU folds back or a battery derates the PA.
///
/// Reads 0 at rest: CI-V has no command for output power outside a live
/// transmission, which is the whole reason meters are polled only while the
/// radio is keyed.
const civMeterRfPower = 0x11;

/// SWR, as a 0-255 meter reading. See [swrForCivMeterLevel] for the scale.
const civMeterSwr = 0x12;

/// ALC, as a 0-255 meter reading, where 120 is the top of the radio's ALC
/// zone.
const civMeterAlc = 0x13;

/// What each 0-255 meter reading MEANS is not here, and not anywhere in
/// this file: Icom's published breakpoints live in
/// `info/icom/civ-generic.json` and are read through
/// meter_calibration.dart, like every other radio's. A codec builds and
/// parses frames; what a number in one stands for is data, and data that
/// gets edited far more often than this.

List<int> buildReadMeterFrame({required int to, int from = civDefaultControllerAddress, required int meterId}) =>
    buildCivFrame(to: to, from: from, command: CivCommand.readMeter, data: [meterId]);

/// `frame.data` from a 0x15 reply, once it's been confirmed to be the
/// meter asked for — same shape as a 0x14 reply, so this is just
/// [parsePowerLevelData] under a name that doesn't say "power" for a
/// family of readings that isn't.
int? parseMeterData(List<int> data) => parsePowerLevelData(data);

/// Splits a byte stream into complete `FE FE … FD` frames, keeping any
/// trailing partial frame for the next call.
class CivFramer {
  /// Bytes seen since the last terminator.
  final _residual = <int>[];

  /// A cap, because the residual is fed by whatever arrives on the wire. A
  /// stream that never produces a terminator — a wrong baud rate, a
  /// half-open socket dribbling noise — must not grow the buffer without
  /// limit. polo's had no cap.
  ///
  /// Well above the largest CI-V frame anything here sends or expects.
  static const maxResidual = 1024;

  List<CivFrame> add(List<int> incoming) {
    _residual.addAll(incoming);

    final frames = <CivFrame>[];
    var start = 0;

    while (start < _residual.length) {
      if (_residual[start] != civPreamble) {
        start++;
        continue;
      }
      // A frame opens with exactly TWO preambles.
      if (start + 1 >= _residual.length) break;
      if (_residual[start + 1] != civPreamble) {
        start++;
        continue;
      }

      // Collapse a run of them down to the last two. A noisy line (or a
      // radio still coming up) can repeat FE, and the frame that follows
      // begins at the final pair — without this, a run of preambles gets
      // swallowed into one bogus frame along with the real one behind it,
      // whose command byte then reads as 0xFE.
      var payload = start + 2;
      while (payload < _residual.length && _residual[payload] == civPreamble) {
        payload++;
      }
      final frameStart = payload - 2;

      final end = _residual.indexOf(civTerminator, payload);
      if (end == -1) {
        // Keep the pair and whatever follows it; the earlier run is junk.
        start = frameStart;
        break;
      }
      final frame = parseCivFrame(_residual.sublist(frameStart, end + 1));
      if (frame != null) frames.add(frame);
      start = end + 1;
    }

    _residual.removeRange(0, start);
    if (_residual.length > maxResidual) {
      // Nothing in here has been framed; keeping the tail rather than
      // everything means a stream that recovers still frames its next real
      // frame.
      _residual.removeRange(0, _residual.length - maxResidual);
    }
    return frames;
  }

  /// Drops any partial frame — for a fresh connection, so a truncated tail
  /// from the previous one cannot prefix the first real frame.
  void reset() => _residual.clear();
}

/// Parses one complete frame, or null if it isn't well-formed.
CivFrame? parseCivFrame(List<int> frame) {
  // FE FE to from cmd FD is the shortest legal frame.
  if (frame.length < 6) return null;
  if (frame[0] != civPreamble || frame[1] != civPreamble) return null;
  if (frame.last != civTerminator) return null;

  return CivFrame(to: frame[2], from: frame[3], command: frame[4], data: frame.sublist(5, frame.length - 1));
}
