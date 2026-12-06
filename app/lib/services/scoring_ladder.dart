// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The checkpoints a rescore keeps for an operation: the end of the log, and a
// few earlier points of it that an edit or a late contact refolds from.
//
// A checkpoint cannot un-fold a contact, so a change to one it has folded
// rules it out. With only the end of the log kept, the lookup landing on the
// contact just logged — or a peer's contact synced in a moment before the
// newest here — would fold the whole log again: seconds on a long operation,
// once per contact. With earlier rungs kept, the pass replays from the newest
// one before the change. Each rung is a scoresheet the size of the log up to it,
// so how many are kept is a memory budget, not a history.

import 'package:halo_core/halo_core.dart';

import 'extensions/extension_scoring.dart';
import 'scoring_service.dart';

/// One checkpoint of an operation's log: where it is ([position], contacts
/// folded), the stamp that proves which log it folded ([stamp], see
/// [resolveScoringResume]), and per scorer what a pass resuming from it needs
/// — the sheet when the app has one (a harness that holds the app's
/// checkpoints by name leaves it out), the day it ends on, and the day
/// sections up to it, which a resumed pass's own sections are merged onto.
class ScoringRung {
  ScoringRung({required this.position, required this.stamp, required this.scorers});

  final int position;
  final Map<String, dynamic> stamp;
  final Map<String, Map<String, dynamic>> scorers;

  late final String key = checkpointKeyOf(stamp);

  /// Shaped as [resolveScoringResume] reads it.
  Map<String, dynamic> get scoring => {
    for (final entry in scorers.entries) entry.key: {...entry.value, 'checkpoint': stamp},
  };
}

/// The newest of [rungs] (oldest first) that [qsos] can resume from, with what
/// to replay onto it — see [resolveScoringResume], whose rule each is held to.
/// Walking a rung's proof costs the rows after it, and an older rung is tried
/// only when every newer one is ruled out.
({int index, ScoringResume resume})? resolveLadderResume({
  required List<ScoringRung> rungs,
  required int? operationUpdatedAtMillis,
  required List<Qso> qsos,
  String? excludeUuid,
  bool Function(String scorerKey, String key)? canName,
}) {
  for (var i = rungs.length - 1; i >= 0; i--) {
    final resume = resolveScoringResume(
      scoring: rungs[i].scoring,
      operationUpdatedAtMillis: operationUpdatedAtMillis,
      qsos: qsos,
      excludeUuid: excludeUuid,
      canName: canName,
    );
    if (resume != null) return (index: i, resume: resume);
  }
  return null;
}

/// The spacings of the rungs near the end of the log: for each, the first
/// rung in each of the two newest stretches of that many contacts. Near the
/// end every rung costs about a whole end sheet, so these are few: the last
/// ten or twenty contacts, where nearly every change lands, and the last
/// thousand or two.
const kLadderSpacings = [10, 1000];

/// The spacing of the rungs far back: the first rung in every stretch of this
/// many contacts, so a long log keeps a rung every so far back to its start.
/// A full pass in chunks seeds them; logging alone grows them one stretch at
/// a time.
const kLadderFarSpacing = 40000;

/// How many end-of-log sheets' worth of contacts the far rungs may add up
/// to. A rung's sheet grows with the contacts before it, so this bounds the
/// memory they cost whatever the log's length; the near spacings keep at most
/// four rungs, so the ladder never holds more than about six sheets beside
/// the end.
const kLadderFarBudget = 2;

/// The positions of [positions] to keep as rungs, with the end of the log at
/// [end].
///
/// A rung is kept while it is the first in its stretch of a spacing that is
/// still near the end. A rung the first in its stretch of a coarse spacing is
/// also the first in its stretch of every finer one, so a rung ages from one
/// spacing into the next without a gap opening behind the newest. The end a
/// pass resumes from is kept only when it opens a stretch — about one pass in
/// ten — because keeping it costs the runtime a copy of the whole sheet.
///
/// The far rungs have a budget of their own, and past it the newest goes
/// first: it is the one nearly the size of the end sheet, a few thousand
/// contacts back at most, where the near rungs still reach, while an old one
/// costs little and is all an edit far back has. A rung once let go never
/// comes back before the next full pass, so the long-lived ones are the ones
/// to keep.
Set<int> ladderKeep(Iterable<int> positions, int end) {
  final sorted = {
    for (final position in positions)
      if (position > 0 && position < end) position,
  }.toList()..sort();
  final near = <int>{};
  final far = <int>{};
  void firstIn(Set<int> into, int spacing, int stretch) {
    for (final position in sorted) {
      if (position ~/ spacing == stretch) {
        into.add(position);
        return;
      }
      if (position ~/ spacing > stretch) return;
    }
  }

  for (final spacing in kLadderSpacings) {
    firstIn(near, spacing, end ~/ spacing - 1);
    firstIn(near, spacing, end ~/ spacing);
  }
  for (var stretch = 0; stretch <= end ~/ kLadderFarSpacing; stretch++) {
    firstIn(far, kLadderFarSpacing, stretch);
  }
  far.removeAll(near);
  final byAge = far.toList()..sort();
  while (byAge.isNotEmpty && byAge.fold(0, (sum, position) => sum + position) > kLadderFarBudget * end) {
    byAge.removeLast();
  }
  return {...near, ...byAge};
}
