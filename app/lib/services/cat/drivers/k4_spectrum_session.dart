// Copyright ©️ 2026 Robert Jackson <me@rwjblue.com>
// SPDX-License-Identifier: MPL-2.0

part of 'kenwood_driver.dart';

/// K4 Ethernet supplies spectrum; USB serial stays a CAT-only session.
class K4SpectrumSession extends KenwoodSession implements SpectrumSession {
  K4SpectrumSession(
    super._sink, {
    required this._spectrum,
    super.declaredModeOffset,
    super.cwDialect,
    super.voiceDialect,
    super.voiceMemories,
    super.voiceMemoryCeiling,
    super.config,
  }) : super(isK4: true, passbandDialect: KenwoodPassbandDialect.elecraft);

  final K4Spectrum _spectrum;

  /// A reference reply this session cannot read is reported once: the scope
  /// keeps its estimated floor, and a repeat every read would flood the log.
  bool _referenceRejected = false;

  @override
  String? get spectrumUnavailable => null;
  @override
  SpectrumCapabilities get spectrumCapabilities => _spectrum.capabilities;
  @override
  void startSpectrum() => _spectrum.start(readReference: () => _send('#REF;'), diagnose: _sink.reportDiagnostic);
  @override
  void stopSpectrum() => _spectrum.stop();
  @override
  bool setSpectrum(SpectrumRequest request) => _spectrum.set(request, writeHardwareSpan: (spanHz) => _send('#SPN$spanHz;'));

  @override
  // A scope read does not supply the frequency and mode the poller needs.
  bool _defersStatePoll(List<AsciiCatCommand> commands) => commands.any((command) => command.command != '#REF');

  @override
  void _handle(AsciiCatCommand command) {
    if (command.command == '#REF') {
      // Sub's reference: this pairing displays Main only.
      if (command.params.startsWith(r'$')) return;
      if (parseK4SpectrumReference(command.params) case final reference?) {
        _spectrum.heardReference(reference);
      } else if (!_referenceRejected) {
        _referenceRejected = true;
        _sink.reportDiagnostic('K4 #REF reply not understood: "${command.params}"');
      }
      return;
    }
    super._handle(command);
  }

  // Scope demand belongs to CatService; stopping CAT updates must not stop
  // a spectrum that the service still considers active.

  @override
  void teardown() {
    _spectrum.teardown();
    super.teardown();
  }
}
