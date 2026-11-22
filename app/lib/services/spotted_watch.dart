// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The FYI area's word that another station spotted ours
// (docs/design/logging-fields.md § The FYI area): the pileup that follows a
// spot is worth knowing the cause of, and a spot on the wrong frequency is
// worth knowing of at all.

import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart' show MdiIcons;

import 'fyi_service.dart';
import 'radio_service.dart';
import 'spot_board.dart';
import 'spot_board_service.dart';
import 'spots_service.dart';

/// Posts to the FYI area each fresh spot of the operation's station that
/// another station made: by its spotter, on the set whose radio is on its
/// frequency, or on both where neither is.
class SpottedWatch {
  SpottedWatch({required this.spots, required this.operation, required this.radio, required this.fyi});

  final SpotsService spots;

  /// The operation in front ([SpotBoardService.operation]): whose calls a
  /// spot of us carries.
  final Operation? Function() operation;
  final RadioService radio;
  final FyiService fyi;

  static const key = 'spottedBy';

  /// A spot older than this when it arrives is history, not news: what the
  /// first fetch after opening the operation brings back.
  static const freshFor = Duration(minutes: 5);

  /// How long the line stays up.
  static const shownFor = Duration(minutes: 2);

  /// How near a radio's frequency a spot has to be to be that set's, in kHz.
  static const sameFrequencyKHz = 1.0;

  /// The spots already said, by source, spotter and time.
  final _said = <String>{};

  void start() {
    spots.addListener(_check);
    _check();
  }

  void dispose() => spots.removeListener(_check);

  void _check() {
    final operation = this.operation();
    if (operation == null) return;
    final ours = {
      for (final call in operation.stationCalls)
        if (baseCallOf(call) case final base when base.isNotEmpty) base,
    };
    if (ours.isEmpty) return;
    final now = nowMillis();
    ({String spotter, double? freq, int at})? newest;
    for (final MapEntry(key: source, value: list) in spots.spotsBySource.entries) {
      for (final spot in list) {
        if (!spotIsSelfOnly(spot, ourBaseCalls: ours)) continue;
        final info = asSpotMap(spot['spot']);
        final spotter = asSpotString(asSpotMap(info?['sourceInfo'])?['spotter'])?.trim().toUpperCase();
        // A self-spot is ours to know of already; one naming no spotter
        // cannot be told from one.
        if (spotter == null || spotter.isEmpty || ours.contains(baseCallOf(spotter))) continue;
        final at = asSpotNum(info?['timeInMillis'])?.toInt();
        if (at == null || now - at > freshFor.inMilliseconds) continue;
        if (!_said.add('$source|$spotter|$at')) continue;
        if (newest == null || at > newest.at) newest = (spotter: spotter, freq: asSpotNum(spot['freq'])?.toDouble(), at: at);
      }
    }
    if (newest == null) return;
    final freq = newest.freq;
    fyi.post(
      FyiMessage(
        key: key,
        category: FyiCategory.info,
        icon: MdiIcons.accountVoice,
        text: freq == null ? t.fyi.spottedBy(spotter: newest.spotter) : t.fyi.spottedByOn(spotter: newest.spotter, freq: fmtFreq(freq, minDecimals: 1)),
        radio: freq == null ? null : _setOn(freq),
        expiresIn: shownFor,
      ),
    );
  }

  /// The set whose radio is on [freqKHz], if one is.
  String? _setOn(double freqKHz) {
    for (final (vfo, set) in const [('vfoA', 'A'), ('vfoB', 'B')]) {
      final on = radio.vfo(vfo).freq;
      if (on != null && (on - freqKHz).abs() <= sameFrequencyKHz) return set;
    }
    return null;
  }
}
