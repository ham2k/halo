// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The radio's transmit source switched to the computer for each message the computer plays
// (cat.md § The computer's voice keyer): DATA OFF MOD to LAN while the recording goes over the
// network, and to USB while it plays into the radio's own USB codec. Put back after the unkey.

part of 'icom_civ_driver.dart';

/// Pinned by a USB entry whose radio has a USB audio codec: DATA OFF MOD's item as its two BCD
/// bytes after `0x1A 0x05`, and its USB value — `[0x00, 0x66, 3]` on the IC-7300. A fourth byte
/// names the CI-V address the item is for, where a sibling numbers it differently and could be
/// connected through this entry. Unpinned, a message played into the codec keys plainly, and the
/// operator sets the source on the radio. Never a field: the numbering is each model's own.
const civUsbModConfigKey = 'civUsbMod';

mixin _CivComputerAudio implements NetworkTransmitAudioSession, SoundCardTransmitSession {
  Map<String, dynamic> get _config;
  int get radioAddress;
  int get controllerAddress;
  EquipmentSink get _sink;
  Queue<List<int>> get _outbox;
  void _send(List<int> frame);
  void _setPtt(bool on, {List<List<int>> ahead = const []});

  /// See [civLanModConfigKey]; null where the entry pins none, so no LAN
  /// audio is offered.
  late final IcomLanModSwitch? _lanMod = IcomLanModSwitch.fromConfig(
    _config[civLanModConfigKey],
    to: radioAddress,
    from: controllerAddress,
    send: _send,
    diagnose: _sink.reportDiagnostic,
    refused: _lanRefused,
    host: _config['host'] as String?,
  );

  /// The LAN set did not take on this connection: the radio is no longer
  /// offered as the voice keyer's output, which then asks for a sound device.
  bool _lanUnavailable = false;

  /// The message stops with its output, and the keyer's unkey puts the
  /// source back.
  void _lanRefused(int? source) {
    _lanUnavailable = true;
    final what = source == null ? 'refused DATA OFF MOD' : 'read DATA OFF MOD as $source after the LAN set';
    _sink.reportDiagnostic('the radio $what: network audio is not offered again on this connection');
    // The Phone Keyer pane says the radio is not taking the audio.
    ErrorReportingService.report(IcomLanModRefused(source), StackTrace.current, context: 'icom:lan-mod-refused', told: true);
    _lanOutput?.lost();
  }

  TransmitAudioConnection? get _audioConnection => switch (_sink) {
    final TransmitAudioSink sink => sink.transmitAudio,
    _ => null,
  };

  /// The output [openTransmitAudio] last opened.
  IcomLanAudioOutput? _lanOutput;

  /// Over the network, on a model whose LAN source is known: a serial port
  /// carries no audio, and a radio whose source cannot be switched would
  /// transmit its mic over the recording.
  @override
  bool get sendsTransmitAudio => _lanMod != null && !_lanUnavailable && _audioConnection != null;

  @override
  AudioOutput? openTransmitAudio(PcmDecoder decode) {
    final connection = _audioConnection;
    if (_lanMod == null || _lanUnavailable || connection == null) return null;
    _lanOutput?.close();
    // Read now, so the key that follows needs no question first.
    _lanMod.read();
    return _lanOutput = IcomLanAudioOutput(
      link: connection.openTransmitAudio(),
      decode: decode,
      diagnose: (what) => _sink.reportDiagnostic('Icom LAN audio: $what'),
    );
  }

  /// See [civUsbModConfigKey]; null where the entry pins none, or pins it for another address.
  late final IcomLanModSwitch? _usbMod = switch (_config[civUsbModConfigKey]) {
    [_, _, _, final int address] when address != radioAddress => null,
    [final int hi, final int lo, final int usb, ...] => IcomLanModSwitch.fromConfig(
      [hi, lo, usb],
      to: radioAddress,
      from: controllerAddress,
      send: _send,
      diagnose: _sink.reportDiagnostic,
      refused: _usbRefused,
      host: _config['port'] is String ? _config['port'] as String : null,
      source: 'USB',
    ),
    _ => null,
  };

  /// The USB set did not take on this connection: later messages key plainly.
  bool _usbUnavailable = false;

  /// What the message being keyed stops with when the radio will not switch.
  void Function()? _onUsbRefused;

  /// The message unkeys rather than sending the operator's mic under it, and stops.
  void _usbRefused(int? source) {
    _usbUnavailable = true;
    final what = source == null ? 'refused DATA OFF MOD' : 'read DATA OFF MOD as $source after the USB set';
    _sink.reportDiagnostic('the radio $what: messages into its codec key without switching on this connection');
    // The keyer tells the operator the source was refused; the report says which item a model's
    // entry pins wrong.
    ErrorReportingService.report(IcomLanModRefused(source, 'USB'), StackTrace.current, context: 'icom:usb-mod-refused', told: true);
    setPtt(false);
    _onUsbRefused?.call();
    _onUsbRefused = null;
  }

  /// Whether the computer's voice keyer plays the next message into the radio's own codec.
  bool _intoCodec = false;

  /// A codec that is not this radio's — no pick names it, and others share its name — would
  /// transmit the USB source's silence: the message keys plainly.
  @override
  set computerAudioDevice(({String name, bool radiosOwn})? device) {
    final codec = device?.name.contains(icomUsbCodecName) ?? false;
    _intoCodec = codec && device!.radiosOwn;
    if (codec && !_intoCodec && _usbMod != null) {
      _sink.reportDiagnostic(
        '"${device!.name}" may not be this radio\'s codec: pick it as its Transmit Audio to have messages into it switch DATA OFF MOD to USB',
      );
    }
  }

  bool get _playsToCodec => !_playsToLan && !_usbUnavailable && _intoCodec;

  /// While the recording goes over the network or into the radio's codec — played into another
  /// sound device, either source would take the radio's audio from nothing — and while a restore
  /// is owed, so the unkey after an output that died mid-message still puts the source back.
  @override
  bool get switchesToComputerAudio => (_lanMod != null && (_playsToLan || _lanMod.owesRestore)) || (_usbMod != null && (_playsToCodec || _usbMod.owesRestore));

  bool get _playsToLan => _lanOutput?.isAlive ?? false;

  @override
  void setPttWithComputerAudio(bool on, {void Function()? refused}) {
    if (on) {
      final mod = _playsToLan ? _lanMod : (_playsToCodec ? _usbMod : null);
      if (mod == null) return setPtt(true);
      _onUsbRefused = identical(mod, _usbMod) ? refused : null;
      // A restore still queued from the last message would put the source
      // back under this one.
      _outbox.removeWhere(mod.owns);
      final ahead = mod.beforeKey();
      _setPtt(true, ahead: ahead);
      // CI-V's ACK and NAK name no command, so whether the set took is read:
      // refused, the radio's mic is on the air under the recording.
      if (ahead.isNotEmpty) _send(mod.verifyFrame());
    } else {
      _onUsbRefused = null;
      setPtt(false);
      _lanMod?.afterUnkey();
      _usbMod?.afterUnkey();
    }
  }
}
