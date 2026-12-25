// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A set working split under SO2R (docs/design/cat.md § Radio B, for SO2R).

import 'package:flutter/foundation.dart';
import 'package:halo_i18n/halo_i18n.dart';

import '../radio_service.dart';
import '../status_bar_service.dart';
import 'cat_service.dart';

/// Puts up a status-bar notice, with an action that ends it, while a set
/// works split under SO2R, which does not support split.
///
/// SO2R here means a Radio B ([CatService.radio2]), not the experiment
/// alone: without one there is a single radio, where split is supported
/// (the logging panel's SWAP trades its sides), and `vfoB` keeps whatever an
/// earlier Radio B left in it.
///
/// The notice goes up when a split starts, not on every VFO change: one the
/// operator dismissed stays down until that split ends and another begins.
class So2rSplitWatch {
  So2rSplitWatch({required this.cat, required this.radio, required this.statusBar});

  final CatService cat;
  final RadioService radio;
  final StatusBarService statusBar;

  static const _sets = {'A': 'vfoA', 'B': 'vfoB'};

  late final Listenable _changes = Listenable.merge([radio, cat]);
  final Set<String> _split = {};

  void start() {
    _changes.addListener(_check);
    _check();
  }

  void dispose() => _changes.removeListener(_check);

  static String keyFor(String set) => 'so2r:split:$set';

  void _check() {
    final so2r = cat.radio2 != null;
    for (final MapEntry(key: set, value: vfoKey) in _sets.entries) {
      final split = so2r && radio.vfo(vfoKey).txFreq != null;
      if (split == _split.contains(set)) continue;
      if (!split) {
        _split.remove(set);
        statusBar.dismissNotice(keyFor(set));
        continue;
      }
      _split.add(set);
      statusBar.showNotice(
        key: keyFor(set),
        icon: 'call-split',
        // Its action is the point of it, and the split it names may be over
        // by the next launch.
        persist: false,
        inKiosk: true,
        text: t.notices.so2rSplit(radio: set),
        actions: [StatusBarAction(label: t.notices.so2rSplitEnd, primary: true, onTap: () => radio.setVfo(vfoKey, clearTxFreq: true))],
      );
    }
  }
}
