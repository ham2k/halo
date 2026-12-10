// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Split, a position transmitting elsewhere than it listens, between the app's
// VFO and the radio; and the second receiver a position keeps in step with it
// (docs/design/station-model.md § 5.2 and § 5.3).

part of 'cat_service.dart';

/// What [vfo] asks of its radio, split included; with [sideband], a generic SSB resolved for its
/// band.
VfoReading _readingOf(Vfo vfo, {bool sideband = false}) => VfoReading(
  freqKHz: vfo.freq,
  mode: sideband ? resolveSideband(vfo.mode, vfo.freq, band: vfo.band) : vfo.mode,
  split: vfo.isSplit,
  txFreqKHz: vfo.txFreq,
);

/// [requested] as a radio is told it: in the radio's modes, and with a
/// transmit frequency only while split.
VfoReading _wantedReading(VfoReading requested) => VfoReading(
  freqKHz: requested.freqKHz,
  mode: radioModeForAppMode(requested.mode, requested.freqKHz),
  split: requested.split,
  txFreqKHz: requested.split == true ? requested.txFreqKHz : null,
);

/// Tells [session] the split in [wanted] where it differs from [previous],
/// after the receive side: a radio placing its split from where it listens
/// finds it there. Turned off only where the radio said it was on, so a
/// radio that has not said yet keeps a split it was left in.
///
/// The mode goes with it, where the split has one of its own: on going split, and as the mode
/// changes while split.
void _sendSplit(SplitSession session, VfoReading wanted, VfoReading? previous) {
  final goingSplit = wanted.split == true && previous?.split != true;
  if (wanted.split == true && (goingSplit || previous?.txFreqKHz != wanted.txFreqKHz)) {
    session.setSplit(wanted.txFreqKHz);
  } else if (wanted.split == false && previous?.split == true) {
    session.setSplit(null);
  }
  final mode = wanted.mode;
  if (wanted.split == true && mode != null && isModeName(mode) && (goingSplit || mode != previous?.mode)) session.setSplitMode(mode);
}

extension _SecondReceiver on CatService {
  /// Set A's or set B's VFO moved: its second receiver follows, and its style changes with going
  /// split or leaving it ([OperatingStyle.split]).
  void _setVfoMoved(RadioService radio, String vfoKey) {
    _followSecondReceiver(radio, vfoKey);
    if (vfoKey != 'vfoA' && vfoKey != 'vfoB') return;
    final split = radio.vfo(vfoKey).isSplit;
    if ((_splitSets[this]?.contains(vfoKey) ?? false) == split) return;
    (_splitSets[this] ??= {}).toggle(vfoKey, split);
    _styleChanges.notify();
  }

  /// [vfoKey], set A's or set B's VFO, moved: its position's second receiver follows it where it
  /// is set to ([kSlotSecondReceiverFollows]). The app keeps the link: a radio keeping it itself
  /// (a K4 in diversity) is told nothing it does not already do.
  void _followSecondReceiver(RadioService radio, String vfoKey) {
    if (!_settings.experimentEnabled('rx2') /* stored key, see experiments.yaml */ ) return;
    final String? owner;
    if (vfoKey == 'vfoA') {
      owner = null;
    } else if (vfoKey == 'vfoB' && radio2 != null) {
      owner = radio2;
    } else {
      return;
    }
    final rx2 = designatedFor(kSlotSecondReceiver, radio: owner);
    final follows = designatedFor(kSlotSecondReceiverFollows, radio: owner);
    if (rx2 == null || !_runtimes.containsKey(rx2) || rx2 == (owner ?? _localRadio1)) return;
    final vfo = radio.vfo(vfoKey);
    final freq = switch (follows) {
      kFollowsRx => vfo.freq,
      kFollowsTx => vfo.txFreq ?? vfo.freq,
      _ => null,
    };
    if (freq == null) return;
    tuneNode(rx2, VfoReading(freqKHz: freq, mode: resolveSideband(vfo.mode, freq)));
  }
}

/// What a view asks about split ([SplitSession]).
extension CatSplit on CatService {
  /// Whether [uuid]'s radio is connected through a driver that reads and sets split ([splitsNow]).
  bool canSplit(String uuid) => splitsNow(_runtimes[uuid]?.session);

  /// The station's VFOs beside [uuid]'s dial, as its scope marks them: its own split's transmit
  /// frequency, under SO2R the other set's dial and split, and its set's second receiver. [own] is
  /// the dial's own mark, null while there is nothing beside it to tell it from. Tags are the radio's
  /// own VFOs, `A` where it listens and `B` where a split transmits unless it listens on B, or under
  /// SO2R the sets' letters with `S` for a split; `2` is a second receiver;
  /// `tx` marks where the station transmits — a split's side, or under SO2R the set with the
  /// keyboard.
  ({VfoMark? own, List<VfoMark> others}) vfosBeside(String uuid) {
    final radio = _radio;
    if (radio == null) return (own: null, others: const []);
    final set = setOfRadio(uuid);
    final so2r = set != null && radio2 != null;
    final keys = so2r ? operatorRadio : set;
    final others = <VfoMark>[];
    final ownKey = vfoKeyFor(uuid), ownSplit = radio.vfo(ownKey).txFreq;
    final onB = radio.vfo(ownKey).listensOnB;
    if (ownSplit != null) others.add((key: 'split', khz: ownSplit, tag: so2r ? 'S' : (onB ? 'A' : 'B'), series: so2r ? set : null, tx: !so2r || keys == set));
    if (so2r) {
      final other = set == kSetA ? kSetB : kSetA, vfo = radio.vfo(set == kSetA ? 'vfoB' : 'vfoA');
      if (vfo.freq case final dial?) others.add((key: 'other', khz: dial, tag: other, series: other, tx: keys == other && vfo.txFreq == null));
      if (vfo.txFreq case final tx?) others.add((key: 'otherSplit', khz: tx, tag: 'S', series: other, tx: keys == other));
    }
    final rx2 = _secondReceiverBeside(uuid, set);
    final heard = rx2 == null ? null : vfoFreqKHzFor(rx2);
    if (heard != null && heard != ownSplit && heard != vfoFreqKHzFor(uuid)) {
      others.add((key: 'rx2', khz: heard, tag: '2', series: so2r ? set : null, tx: false));
    }
    if (others.isEmpty) return (own: null, others: const []);
    final dial = vfoFreqKHzFor(uuid) ?? 0;
    return (
      own: (key: 'dial', khz: dial, tag: so2r ? set : (onB ? 'B' : 'A'), series: so2r ? set : null, tx: ownSplit == null && (!so2r || keys == set)),
      others: others,
    );
  }

  /// [uuid]'s set's second receiver, while the experiment is on and it is another radio.
  String? _secondReceiverBeside(String uuid, String? set) {
    if (set == null || !_settings.experimentEnabled('rx2') /* stored key, see experiments.yaml */ ) return null;
    final rx2 = designatedFor(kSlotSecondReceiver, radio: set == kSetB ? radio2 : null);
    return rx2 == uuid ? null : rx2;
  }

  /// Moves the mark [key] names beside [uuid]'s dial ([vfosBeside]) to [khz]: a split's transmit
  /// frequency, the other set's dial keeping its split, or the second receiver. False for a key
  /// that names nothing there now.
  bool tuneBeside(String uuid, String key, double khz) {
    final radio = _radio, set = setOfRadio(uuid);
    if (radio == null) return false;
    final otherKey = set == kSetA ? 'vfoB' : 'vfoA';
    switch (key) {
      case 'split' when radio.vfo(vfoKeyFor(uuid)).txFreq != null:
        radio.setVfo(vfoKeyFor(uuid), txFreq: khz);
      case 'other' when set != null && radio2 != null:
        radio.setVfo(otherKey, freq: khz, txFreq: splitKept(otherKey, khz));
      case 'otherSplit' when set != null && radio2 != null && radio.vfo(otherKey).txFreq != null:
        radio.setVfo(otherKey, txFreq: khz);
      case 'rx2':
        final rx2 = _secondReceiverBeside(uuid, set);
        if (rx2 == null) return false;
        radio.setVfo(vfoKeyFor(rx2), freq: khz);
      default:
        return false;
    }
    return true;
  }

  /// The transmit frequency a tune of VFO [key] to [khz] keeps, for a write that moves where the
  /// operator listens rather than where they transmit: the split it has, within the band; null
  /// with none, or on another band, where the write is taken as it comes ([RadioService.setVfo]).
  double? splitKept(String key, double khz) => switch (_radio?.vfo(key).txFreq) {
    final tx? when bandForFrequency(tx) == bandForFrequency(khz) => tx,
    _ => null,
  };
}

/// One of the station's VFOs as a scope marks it ([CatSplit.vfosBeside]): [key] names it to
/// [CatSplit.tuneBeside], [tag] is its pill's letter, [series] the logging set whose colors the pill
/// takes (null for the dial line's own), and [tx] whether the station transmits there.
typedef VfoMark = ({String key, double khz, String tag, String? series, bool tx});

/// The sets whose VFO was split when last seen, by service.
final _splitSets = Expando<Set<String>>();

extension on Set<String> {
  void toggle(String key, bool present) => present ? add(key) : remove(key);
}
