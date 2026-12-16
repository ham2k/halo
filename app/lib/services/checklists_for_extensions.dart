// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The app half of `ctx.getChecklist`: a chasing program's checklist as the
// claims table keeps it (docs/design/claims.md §5), so an extension showing
// progress reads the slots the app already holds instead of asking every
// contact in the log what it claims, render after render.
//
// It answers only for a checklist the app vouches for: claims kept, and the
// program built from the whole log at its current version (claims_service.dart's
// built versions). Short of that the table is empty, partial or a version
// behind, and a reader trusting it would show the operator less than they
// worked; null tells the extension to read the log instead.

import 'package:halo_core/halo_core.dart' show ClaimsRepository;
import 'package:halo_extension_host/halo_extension_host.dart' show checklistEdition, checklistParams;

import 'chase_service.dart';

class ExtensionChecklistReader {
  ExtensionChecklistReader({required this.chase, required this.claims, required this.builtVersions});

  final ChaseService chase;
  final ClaimsRepository claims;

  /// The program versions the claims table was built from the whole log at
  /// (ClaimsService.builtVersions).
  final Map<String, int> Function() builtVersions;

  /// Answers a `getChecklist` host call: each filled slot, the best claim on
  /// it, with its holder; one holder's with `holder`.
  Future<List<Map<String, dynamic>>?> read(Map<String, dynamic> params) async {
    final (:program, :holder, :edition) = checklistParams(params);
    if (!chase.enabled) return null;
    // The programs ChaseService already holds: asking the engine here would
    // queue behind the very hook waiting on this answer.
    final known = chase.programs[program];
    if (known == null || builtVersions()[program] != known.version) return null;
    final at = checklistEdition(program, known.editions, edition, current: ChaseService.currentEdition(known));
    final byHolder = holder != null ? {holder: await claims.checklist(program, holder, edition: at)} : await claims.checklists(program, edition: at);
    return [
      for (final MapEntry(key: holder, value: slots) in byHolder.entries)
        for (final slot in slots) {'holder': holder, 'ref': slot.ref, 'band': slot.band, 'mode': slot.mode, 'level': slot.level.name, 'label': ?slot.label},
    ];
  }
}
