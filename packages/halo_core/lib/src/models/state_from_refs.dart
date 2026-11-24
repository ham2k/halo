// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A reference across several states asks which one the station is in
// (`Ref.locationChoices`), and the answer is the operation's state too —
// see docs/extensions/activities.md, "A reference's shape on the map".

import 'qson_values.dart';

/// The states a reference lies across, for one whose program asks the
/// operator which of them they are in (`Ref.locationChoices`). Empty for a
/// reference in one state or none, a single choice being no question, and
/// for a field that is not a list of codes: it comes from extensions and
/// synced data that nothing else checks.
List<String> refLocationChoices(Map<String, dynamic> ref) {
  final raw = ref['locationChoices'];
  final choices = raw is List ? raw.whereType<String>().where((s) => s.isNotEmpty).toList() : const <String>[];
  return choices.length > 1 ? choices : const [];
}

/// Whether [ref] still waits for the operator to say which of its states they
/// are in. A `state` that is not among the choices is no answer: it is left
/// over from a reference the program has since redrawn.
bool refNeedsState(Map<String, dynamic> ref) {
  final choices = refLocationChoices(ref);
  return choices.isNotEmpty && !choices.contains(ref['state']);
}

/// The one of [ref]'s choices that names [state], whatever the case of
/// either; null when none does.
String? refChoiceFor(Map<String, dynamic> ref, String? state) {
  final wanted = state?.trim().toUpperCase();
  if (wanted == null || wanted.isEmpty) return null;
  return refLocationChoices(ref).where((c) => c.toUpperCase() == wanted).firstOrNull;
}

/// Keeps [after]'s refs telling the same story as its own `state`, in place.
/// Returns whether any ref changed. [before] is the record as it was (null
/// for a new one).
///
///  - A ref still waiting for a state takes the operation's when it is one
///    of its choices: the operation already says where the station is, and
///    asking again would be asking twice.
///  - When the operation's state moves, a ref that answered with the old one
///    moves with it where it can. Two parks of a two-fer, or a park and a
///    state typed on the Location screen, would otherwise name different
///    states for one station, and the export would credit a park's
///    activation to a state the station was not in.
///  - If a GPS-inferred state is withdrawn, refs that followed it ask again
///    unless the replacement names a choice.
///
/// An answer that differs from the operation's own, from before this write,
/// is left alone: it was the operator's, and nothing here knows better.
bool refsFollowOperationState(Map<String, dynamic>? before, Map<String, dynamic> after) {
  final refs = after['refs'];
  if (refs is! List) return false;
  final state = asQsonString(after['state']);
  final previous = asQsonString(before?['state']);
  final previousWasGps = previous != null && previous == before?['gpsState'];
  final moved = previous != null && previous.toUpperCase() != state?.toUpperCase();
  var changed = false;
  final updated = [...refs];
  for (var i = 0; i < updated.length; i++) {
    final ref = updated[i];
    if (ref is! Map<String, dynamic>) continue;
    final choice = refChoiceFor(ref, state);
    if (ref['state'] == choice) continue;
    final answeredWithOld = moved && ref['state'] != null && refChoiceFor(ref, previous) == ref['state'];
    if (choice == null && !(previousWasGps && answeredWithOld)) continue;
    if (!refNeedsState(ref) && !answeredWithOld) continue;
    updated[i] = {...ref, 'state': choice};
    changed = true;
  }
  if (changed) after['refs'] = updated;
  return changed;
}
