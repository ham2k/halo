// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The outward hook calls: the per-category wrappers that turn a raw
// `invokeHook`/`invokeHookAll` into a domain-shaped answer, and the result
// types and readers those answers are built with. The `activity` hook's are
// their own part, extension_activity_calls.dart.

part of 'extension_service.dart';

/// What one `invokeHookAll` fan-out actually produced, split by outcome.
typedef HookPartition = ({List<Map<String, dynamic>> items, List<String> succeeded, List<String> unreachable, List<({String key, String? error})> failed});

/// The partition of a fan-out that never happened — no hooks ran, so nothing
/// succeeded and nothing is in trouble.
const HookPartition emptyHookPartition = (
  items: <Map<String, dynamic>>[],
  succeeded: <String>[],
  unreachable: <String>[],
  failed: <({String key, String? error})>[],
);

/// A spot destination as Settings › Spotting lists it
/// ([_ExtensionHookApi.getSpotDestinations]): the source's name, and the
/// manifest `icon` and `accentColor` of the extension that registers it,
/// and whether it posts self-spots ([postsSelfSpots]) or only spots of other
/// stations.
typedef SpotDestination = ({String name, String? icon, String? accentColor, bool postsSelfSpots});

/// A spot from [hookKey] whose `their`/`freq`/`refs`/`spot` field — or
/// `their.call`/a `refs` entry, one level inside an otherwise right-typed
/// container — is the wrong type for spots_panel.dart's and
/// spots_service.dart's readers. The hook bridge enforces nothing about a JS
/// extension's declared TypeScript types at runtime, so a numeric-string API
/// field that slips past an extension's own coercion arrives here as a
/// `String` where every reader expects a `num`. Classified `report` in
/// [ErrorPolicy]: worth fixing in the offending extension, not worth the
/// operator's other, unaffected spot sources going quiet or a notice
/// interrupting them over it.
class MalformedSpotDataException implements Exception {
  MalformedSpotDataException(this.hookKey, this.field, this.value);
  final String hookKey;
  final String field;
  final Object? value;

  @override
  String toString() => 'MalformedSpotDataException: hook "$hookKey" field "$field" is ${value.runtimeType}';
}

/// A `bandAnnotations` hook answered an annotation [bandAnnotationFrom]
/// refuses, dropped by [_ExtensionHookApi._heldBandAnnotation]. Classified
/// `report` in [ErrorPolicy], like [MalformedSpotDataException]: a defect in
/// that one extension, its other annotations and every other hook's drawn.
class MalformedBandAnnotationException implements Exception {
  MalformedBandAnnotationException(this.hookKey, this.problem);
  final String hookKey;
  final String problem;

  @override
  String toString() => 'MalformedBandAnnotationException: hook "$hookKey": $problem';
}

/// A `keyerSets` hook answered a set [OfferedKeyerSets.parse] refuses, left
/// out by [_ExtensionHookApi.refreshOfferedKeyerSets]. Classified `report` in
/// [ErrorPolicy], like [MalformedBandAnnotationException]: a defect in that
/// one extension, and its other sets are offered.
class MalformedKeyerSetException implements Exception {
  MalformedKeyerSetException(this.hookKey, this.problem);
  final String hookKey;
  final String problem;

  @override
  String toString() => 'MalformedKeyerSetException: hook "$hookKey": $problem';
}

/// A `themes` hook answered a document [OfferedThemes.parse] refuses, left
/// out by [_ExtensionHookApi.refreshOfferedThemes]. Classified `report` in
/// [ErrorPolicy], like [MalformedKeyerSetException]: a defect in that one
/// extension, and its other themes are offered.
class MalformedThemeException implements Exception {
  MalformedThemeException(this.hookKey, this.problem);
  final String hookKey;
  final String problem;

  @override
  String toString() => 'MalformedThemeException: hook "$hookKey": $problem';
}

/// A callsign lookup answered a field of the wrong type, dropped by
/// [normalizeLookupResult] on the way out of [ExtensionService.lookupCall].
/// The guess is the lookup pipeline's merged answer, so this names the field
/// and never the extension that wrote it; and the type, never the value,
/// since guesses carry names and notes. Classified `report` in [ErrorPolicy]:
/// the rest of the answer still reaches the operator.
class MalformedLookupDataException implements Exception {
  MalformedLookupDataException(this.violation);
  final QsonTypeViolation violation;

  @override
  String toString() => 'MalformedLookupDataException: $violation';
}

/// The first top-level field on [spot] whose type spots_panel.dart's/
/// spots_service.dart's readers don't tolerate, or null if every field
/// present is shaped as expected. `their.call` and each `refs` entry are
/// checked one level deep — the two places a reader dereferences INTO an
/// already-right-typed container rather than just reading it.
String? _malformedSpotField(Map<String, dynamic> spot) {
  final their = spot['their'];
  if (their != null && their is! Map) return 'their';
  if (their is Map && their['call'] != null && their['call'] is! String) return 'their';

  final freq = spot['freq'];
  if (freq != null && freq is! num) return 'freq';

  final refs = spot['refs'];
  if (refs != null && refs is! List) return 'refs';
  if (refs is List && refs.any((r) => r is! Map)) return 'refs';

  final inner = spot['spot'];
  if (inner != null && inner is! Map) return 'spot';
  if (inner is Map && inner['timeInMillis'] != null && inner['timeInMillis'] is! num) return 'spot';

  return null;
}

/// Drops any spot [_malformedSpotField] flags, reporting the first one per
/// [hookKey] to the crash backend — see [MalformedSpotDataException]. A spot
/// missing a field outright is untouched; that is an ordinary absence the
/// readers already handle, not a bridge-contract violation. Public for
/// `hook_partition_test.dart`.
List<Map<String, dynamic>> validSpots(List<Map<String, dynamic>> items) {
  final valid = <Map<String, dynamic>>[];
  for (final spot in items) {
    final badField = _malformedSpotField(spot);
    if (badField != null) {
      final hookKey = spot['hookKey'] as String? ?? 'unknown';
      ErrorReportingService.reportIfRepeated(
        'getSpots:malformed:$hookKey',
        MalformedSpotDataException(hookKey, badField, spot[badField]),
        null,
        context: 'getSpots:malformed:$hookKey',
        threshold: 1,
      );
      continue;
    }
    valid.add(spot);
  }
  return valid;
}

/// Whether a hook's failure was the network rather than the service.
///
/// The markers are the ones `ErrorPolicy._isFetchTransportTransient` already
/// classifies on, matched the same way — by PREFIX, because a hook that
/// legitimately throws its own message mentioning a timeout must not be
/// mistaken for the transport dropping under it. `host.fetch` rejections
/// cross the bridge stringified and unwrapped, so a dead network arrives here
/// as `ClientException: Failed host lookup: '<host>'` — or, from IOClient's
/// own socket-wrapping subclass, `ClientException with Failed host lookup:
/// '…', uri=…` — so both prefixes need matching, same as the
/// ErrorPolicy rule this mirrors.
bool isTransportFailure(String? error) {
  if (error == null) return false;
  return error.startsWith('ClientException:') ||
      error.startsWith('ClientException with ') ||
      error.startsWith('SocketException:') ||
      error.startsWith('TimeoutException');
}

/// Splits a fan-out's settled entries into the list items each hook
/// contributed and the keys of the hooks that contributed nothing, by why.
///
/// A hook is in at most one of [HookPartition.unreachable] and
/// [HookPartition.failed], and the split is by what the operator should do:
/// nothing came back over the network (wait) versus the service answered and
/// refused (stop expecting spots). An operator told the wrong one goes
/// looking in the wrong place.
///
/// A transport failure is [HookPartition.unreachable], not a service error —
/// otherwise a device with no signal reports every healthy feed it has as
/// broken, which is the commonest way this fan-out fails and the one where
/// the advice matters most. A hook that doesn't implement the method at all
/// produces no entry — the kernel filters the roster before calling anything.
///
/// Each entry is read under its own guard: one malformed payload must not
/// discard what has already been learned about the others, including which of
/// them went quiet, which is the one thing a caller cannot re-derive.
HookPartition partitionHookEntries(List<Map<String, dynamic>> entries) {
  final items = <Map<String, dynamic>>[];
  final succeeded = <String>[];
  final unreachable = <String>[];
  final failed = <({String key, String? error})>[];
  for (final entry in entries) {
    try {
      final hookKey = entry['key'] as String?;
      if (hookKey == null) continue;
      final error = entry['error']?.toString();
      if (entry['ok'] == true) {
        succeeded.add(hookKey);
        if (entry['value'] is! List) continue;
        for (final item in (entry['value'] as List)) {
          if (item is Map) items.add({...item.cast<String, dynamic>(), 'hookKey': hookKey});
        }
      } else if (entry['timedOut'] == true || isTransportFailure(error)) {
        unreachable.add(hookKey);
      } else {
        failed.add((key: hookKey, error: error));
      }
    } catch (e) {
      debugPrint('[extensions] unreadable hook entry "${entry['key']}": $e');
    }
  }
  return (items: items, succeeded: succeeded, unreachable: unreachable, failed: failed);
}

/// The station call a SELF-spot is posted under: the operation's own
/// `stationCall` carrying the two suffixes the app applies centrally, rather
/// than in each activity extension — every one of them builds its spotted
/// call straight from `operation.stationCall`, so a rule left to them is a
/// rule the next spot extension forgets.
///
///  * A Test Operation reports `/TEST` (`KI2D/TEST`) rather than whatever
///    shorter suffix the operation itself uses (`KI2D/T`), so the spot reads
///    unambiguously to hunters. Every comma-separated call takes it.
///  * A multi-station operation — several operators logging one operation
///    under one station call, a device each — appends this device's `/OP<n>`
///    so the devices' spots stay distinguishable (`KI2D/OP1`, `KI2D/OP2`).
///    `n` is `localData['multiIdentifier']`, reaching this payload as
///    `operation['local']` (app-polo's `operation.local`); absent or empty
///    means a plain single-station operation. Only the FIRST of a
///    comma-separated call takes it, as in app-polo, where the additional
///    calls (`stationCallPlusArray`) are spotted bare.
///  * Only the calls ON THE AIR are spotted (`onAirStationCalls`): a call the
///    Operator control has unchecked is not at the station, and a spot under
///    it sends hunters after a contact it cannot give them. The list is left
///    as typed when every call is on the air.
///
/// Other-spots post the spotted station's OWN call, so neither rule reaches
/// them — see [ExtensionService.sendSpot].
String spotCallForSelfSpot(Map<String, dynamic> operation) {
  // Probed, not cast, like the identifier below: this operation blob crossed
  // the extension bridge, and a cast that throws here takes the spot with it.
  final listed = Operation(uuid: '', data: operation);
  final onAir = onAirStationCalls(listed);
  final stationCall = onAir.length < listed.stationCalls.length ? onAir.join(', ') : listed.stationCall;
  final withTest = listed.isTestOperation ? _spotCallForTestOperation(stationCall) : stationCall;
  final local = operation['local'];
  // `toString()`, not a cast: this arrives across the extension bridge, where
  // a number would throw inside the spot path and surface as a generic
  // "something went wrong" with nothing to say a spot had failed.
  final identifier = normalizedMultiIdentifier(local is Map ? (local['multiIdentifier']?.toString() ?? '') : '');
  if (identifier.isEmpty) return withTest;
  final calls = withTest.split(',');
  if (calls.first.trim().isEmpty) return withTest;
  calls[0] = '${calls.first.trim()}/OP$identifier';
  return calls.join(',');
}

/// Rewrites every comma-separated call's trailing `/T` to `/TEST` — see
/// [spotCallForSelfSpot]. A call already ending `/TEST` is left alone.
String _spotCallForTestOperation(String stationCall) => stationCall
    .split(',')
    .map((call) {
      final trimmed = call.trim().toUpperCase();
      return trimmed.endsWith('/T') ? '${trimmed.substring(0, trimmed.length - 2)}/TEST' : trimmed;
    })
    .join(',');

/// One reference's answer from its `ref:<type>` handler — see
/// [ExtensionService.refHookAnswers]. Not [asked] when the ref carries no
/// type a handler could be found by; [ok] with the handler's [value] when it
/// answered; asked but not ok when it threw, ran out of time, or there was no
/// runtime to ask — and [noHandler] as well when no program registers its
/// type, which is an answer about the reference rather than a failure.
typedef RefHookAnswer = ({bool asked, bool ok, bool noHandler, Object? value});

/// A template the renderer refused — see [ExtensionService.renderTemplate].
/// The message is the renderer's own, written for the operator who typed
/// the template.
class TemplateError implements Exception {
  final String message;
  const TemplateError(this.message);
  @override
  String toString() => message;
}

mixin _ExtensionHookApi {
  /// Counts [refreshOfferedKeyerSets] calls, so only the latest one writes.
  int _keyerSetsRefreshes = 0;

  /// The same for [refreshOfferedThemes].
  int _themesRefreshes = 0;

  // Owned by the class or by another part of this library.
  ExtensionHost? get host;

  /// Hands [lines] to [extensionKey]'s `cluster.onLines` hook — the lines a
  /// node sent since the last batch, for an extension that subscribed.
  Future<void> deliverClusterLines(String extensionKey, List<Map<String, dynamic>> lines) async {
    await host?.invoke(Hooks.clusterOnLines, key: extensionKey, args: {'lines': lines}, timeout: const Duration(seconds: 5));
  }

  SettingsService? get settings;
  List<ExtensionInfo> get availableExtensions;
  bool _mayInterpret(String input, String? extensionKey, String? offeredBy);
  Map<String, dynamic> _attributedCommand(Map<String, dynamic> interpretation, String? extensionKey);
  String _describedByOwner(String describe, String? extensionKey);
  Map<String, dynamic> _signed(Map<String, dynamic> row, String? extensionKey);
  bool get activationIncomplete;
  Set<String> get _loadedExtensionKeys;
  SpotsService? get spots;
  ValueNotifier<int> get runtimeGeneration;
  void invalidateHookContext();
  Future<void> presentResultMessage(Map<String, dynamic> message, {String ns, String? accountsOf});

  /// Fans a call out to every hook in `category` via `invokeHookAll`,
  /// flattens each hook's returned list, and tags every item with
  /// `hookKey` — the hook's own registration key — so a later call can be
  /// routed back to the hook that offered it. Hooks that don't implement
  /// `method`, or whose call fails, are silently absent from the result
  /// (a failing source never poisons the others). Shared by `getExportOptions`
  /// and `getSpots`, which otherwise just differ by category/method/args.
  /// [partialOnTimeout] keeps the hooks that did answer when the shared
  /// budget expires, instead of discarding the lot — and names the ones that
  /// didn't in `unreachable`. Only worth setting where the hooks are
  /// independent contributors and some data beats none.
  ///
  /// `unreachable` and `failed` are separate buckets and a hook is in at most
  /// one — see [partitionHookEntries] for what divides them. Only `failed`
  /// feeds the failure streak: a call that never got out to the network says
  /// nothing about whether the code behind it is broken, so counting it would
  /// upload one report per source every time an operator drives out of range.
  ///
  /// `succeeded` names the hooks that answered at all. `ran` is false when
  /// the fan-out never happened — no host, or `invokeHookAll` itself
  /// throwing — which the lists alone cannot tell from no hook being
  /// registered. `owners` names the extension behind each hook that settled.
  Future<({List<Map<String, dynamic>> items, List<String> succeeded, List<String> unreachable, List<String> failed, bool ran, Map<String, String> owners})>
  _collectHookResults(
    HookRef hook, {
    required Object? args,
    required String debugLabel,
    bool partialOnTimeout = false,
    int failureThreshold = ErrorReportingService.repeatedFailureThreshold,
  }) async {
    final host = this.host;
    if (host == null) {
      return (
        items: const <Map<String, dynamic>>[],
        succeeded: const <String>[],
        unreachable: const <String>[],
        failed: const <String>[],
        ran: false,
        owners: const <String, String>{},
      );
    }
    var parts = emptyHookPartition;
    var ran = false;
    final owners = <String, String>{};
    try {
      final entries = await host.invokeAll(hook, args: args, timeout: const Duration(seconds: 10), partialOnTimeout: partialOnTimeout);
      for (final entry in entries) {
        if ((entry['key'], entry['extensionKey']) case (final String key, final String owner)) owners[key] = owner;
      }
      parts = partitionHookEntries(entries);
      ran = true;
    } catch (e) {
      debugPrint('[extensions] $debugLabel failed: $e');
    }
    // Keyed per call AND per hook: a broken `fetchSpots` must not be masked by
    // a healthy `suggestExportOptions`, nor one dead spot source by four live
    // ones. Paired with recordSuccess, per reportIfRepeated's own contract —
    // without it the streak only ever grows.
    for (final key in parts.succeeded) {
      ErrorReportingService.recordSuccess('$debugLabel:$key');
    }
    for (final failure in parts.failed) {
      // Said out loud, like the panel fan-out does. A hook throwing every
      // cycle — a spot API answering 503, say — otherwise loses its results
      // with nothing recorded anywhere on either side of the bridge, which
      // looks exactly like a source with nothing to offer.
      debugPrint('[extensions] $debugLabel hook "${failure.key}" failed: ${failure.error}');
      // The message is the hook's own, unprefixed: ErrorPolicy's transport
      // rules match on its FIRST characters (`ClientException:`), so a label
      // in front of it would silently opt every fetch failure out of the
      // classification written for it. The label belongs in `context`.
      ErrorReportingService.reportIfRepeated(
        '$debugLabel:${failure.key}',
        ExtensionHostException(failure.error ?? 'hook failed with no error'),
        null,
        context: '$debugLabel:${failure.key}',
        threshold: failureThreshold,
      );
    }
    return (
      items: parts.items,
      succeeded: parts.succeeded,
      unreachable: parts.unreachable,
      failed: [for (final f in parts.failed) f.key],
      ran: ran,
      owners: owners,
    );
  }

  /// Consecutive failures before a spot source is worth uploading, well above
  /// [ErrorReportingService.repeatedFailureThreshold].
  ///
  /// Sized for `getSpots`, the only fan-out here that repeats on a timer: at
  /// its two-minute cadence the default of 3 is six minutes, which an
  /// operator reaches by driving through a long tunnel. Ten cycles of a
  /// source erroring is a defect rather than the world being unreliable.
  ///
  /// Ten *cycles*, not twenty minutes: a hook that times out neither raises
  /// the count nor clears it, so a source that alternates errors with dead
  /// spots can take far longer than twenty minutes to get here. Deliberate —
  /// a timeout says nothing either way about whether the service is broken —
  /// but it means the count is not a clock.
  ///
  /// A hand-triggered fan-out keeps the default: ten consecutive Exports
  /// Panel opens is not a threshold anyone reaches, so borrowing this one
  /// would mean never reporting at all.
  static const _spotSourceFailureThreshold = 10;

  /// Every export option offered by every `export` hook (Exports Panel).
  /// Hooks that don't implement
  /// `suggestExportOptions` are silently absent from the list.
  Future<List<Map<String, dynamic>>> getExportOptions(Map<String, dynamic> args) async =>
      (await _collectHookResults(Hooks.exportSuggestExportOptions, args: args, debugLabel: 'getExportOptions')).items;

  /// The export options of the `export` hook registered as [key] alone, each
  /// tagged with it as [getExportOptions] tags them: for a pane that offers
  /// one hook's files, without asking every other hook about its contacts.
  Future<List<Map<String, dynamic>>> getExportOptionsFrom(String key, Map<String, dynamic> args) async {
    final host = this.host;
    if (host == null) return [];
    final result = await host.invoke(Hooks.exportSuggestExportOptions, key: key, args: args, timeout: const Duration(seconds: 10));
    return [
      for (final option in result is List ? result : const [])
        if (option is Map) {...option.cast<String, dynamic>(), 'hookKey': key},
    ];
  }

  /// A shared type is listed once, using the highest-priority registration.
  Future<List<Map<String, dynamic>>> getExportTypes() async {
    final host = this.host;
    return host == null ? [] : collectExportTypes(host);
  }

  Future<List<Map<String, dynamic>>> exportTypeSettings(Map<String, dynamic> global, Map<String, dynamic> Function(String type) overrides) async {
    if (host == null) return [];
    final definitions = await getExportTypes();
    final result = await host!.invoke(
      Hooks.templateExportSettings,
      key: 'templates',
      args: {
        'definitions': definitions,
        'global': global,
        'overrides': {for (final definition in definitions) definition['exportType'] as String: overrides(definition['exportType'] as String)},
      },
    );
    return (result as List? ?? []).map((value) => Map<String, dynamic>.from(value as Map)).toList();
  }

  Future<List<Map<String, dynamic>>> prepareExports(Map<String, dynamic> args) async {
    final result = await host!.invoke(Hooks.templatePrepareExports, key: 'templates', args: args);
    return (result as List).map((value) => Map<String, dynamic>.from(value as Map)).toList();
  }

  /// Every `spots` hook currently willing to post a spot (Spotting
  /// control), each tagged with `hookKey` so a later
  /// `sendSpot` call can be routed back to it. Calls `isSelfSpotEnabled`
  /// when `qso` is omitted, `isOtherSpotEnabled` otherwise; hooks that don't
  /// implement the relevant method, or report `enabled: false`, are
  /// silently absent — same convention as `getExportOptions`.
  Future<List<Map<String, dynamic>>> suggestSpotSources({required Map<String, dynamic> operation, Map<String, dynamic>? qso}) async {
    final host = this.host;
    if (host == null) return const [];
    // Every poster would send the call as typed, `?` and all, to a network
    // other operators chase from.
    if (qsonHasIncompleteCall(qso)) return const [];
    // No source is even asked to self-spot an operation that rules it out.
    if (qso == null && !Operation.dataAllows(operation, Operation.selfSpottingKey)) return const [];
    final hook = qso == null ? Hooks.spotsIsSelfSpotEnabled : Hooks.spotsIsOtherSpotEnabled;
    final args = qso == null ? {'operation': operation} : {'qso': qso};
    try {
      final entries = await host.invokeAll(hook, args: args, timeout: const Duration(seconds: 5));
      final sources = <Map<String, dynamic>>[];
      for (final entry in entries) {
        if (entry['ok'] != true || entry['value'] is! Map) continue;
        final value = (entry['value'] as Map).cast<String, dynamic>();
        if (value['enabled'] != true) continue;
        sources.add({...value, 'hookKey': entry['key'], 'extensionKey': entry['extensionKey']});
      }
      if (sources.isEmpty) return sources;
      // What the Spotting control names each source's icon with.
      final names = await getSpotSourceNames();
      return [
        for (final source in sources) {...source, 'name': ?names[source['hookKey']]},
      ];
    } catch (e) {
      debugPrint('[extensions] suggestSpotSources failed: $e');
      return const [];
    }
  }

  /// Every spot offered by every `spots` hook (Spots Panel),
  /// each tagged with `hookKey` so the panel can
  /// group/filter by source.
  ///
  /// Partial on timeout, unlike every other fan-out here: the sources are
  /// independent, so one unreachable feed must not cost the operator the
  /// spots the others already returned. `unreachable` and `failed` name the
  /// feeds nothing came back from and the ones that answered with an error,
  /// which is the difference between "nobody is activating" and "SOTAwatch
  /// didn't reply" — a distinction the spots alone cannot carry, since a
  /// feed that fails contributes no key to group by.
  ///
  /// `succeeded` names the feeds that answered at all, which is what tells a
  /// caller holding previous spots whether a source's silence is news. All
  /// three lists empty means the fan-out itself never ran — no extension
  /// host, or `invokeHookAll` throwing — and says nothing about any feed.
  Future<({List<Map<String, dynamic>> items, List<String> succeeded, List<String> unreachable, List<String> failed})> getSpots() async {
    final parts = await _collectHookResults(
      Hooks.spotsFetchSpots,
      args: const {},
      debugLabel: 'getSpots',
      partialOnTimeout: true,
      failureThreshold: _spotSourceFailureThreshold,
    );
    spots?.noteSourceOwners(parts.owners);
    return (items: validSpots(parts.items), succeeded: parts.succeeded, unreachable: parts.unreachable, failed: parts.failed);
  }

  /// Whether the extension under [key] is in the running set: enabled and
  /// loaded, whether or not it has finished activating.
  bool isExtensionLoaded(String key) => _loadedExtensionKeys.contains(key);

  /// Every annotation every `bandAnnotations` hook gives for [band], at
  /// [station]'s location where one is known, as held: on [band] whatever
  /// its frequencies, since that is what was asked, with the `source` that
  /// gave it. Partial on timeout, like the spots: one slow provider must not
  /// cost the band the others' annotations. Not [BandAnnotationsAnswer.complete]
  /// when a hook failed, missed its time or could not be asked at all: kept
  /// for good, that answer would leave the band without what it lacks until
  /// the runtime restarts. Null when no hook was there to ask — no runtime,
  /// none registered yet, or the fan-out failing whole: the band waits for
  /// the hooks to change (BandAnnotationsService.hooksSettled) rather than
  /// asking nobody again on a timer.
  Future<BandAnnotationsAnswer?> getBandAnnotations({required String band, String? station}) async {
    final parts = await _collectHookResults(
      Hooks.bandAnnotationsAnnotationsFor,
      args: {'band': band, 'station': ?station},
      debugLabel: 'getBandAnnotations',
      partialOnTimeout: true,
    );
    if (parts.succeeded.isEmpty && parts.failed.isEmpty && parts.unreachable.isEmpty) return null;
    return (items: [for (final item in parts.items) ?_heldBandAnnotation(item, band)], complete: parts.failed.isEmpty && parts.unreachable.isEmpty);
  }

  /// A hook's answer for [band] as held, or null for a malformed one: left
  /// out, the hook's other answers standing, and reported like a malformed
  /// spot ([MalformedBandAnnotationException]).
  static Map<String, dynamic>? _heldBandAnnotation(Map<String, dynamic> item, String band) {
    final source = item['hookKey'] as String? ?? 'unknown';
    try {
      return {
        ...bandAnnotationFrom({...item, 'band': band}..remove('hookKey'), context: "'$source' band annotation"),
        'source': source,
      };
    } on FormatException catch (e) {
      ErrorReportingService.reportIfRepeated(
        'getBandAnnotations:malformed:$source',
        MalformedBandAnnotationException(source, e.message),
        null,
        context: 'getBandAnnotations:malformed:$source',
        threshold: 1,
      );
      return null;
    }
  }

  /// Asks every `keyerSets` hook for its sets, and keeps what they answer as
  /// the sets offered (offered_keyer_sets.dart), each under the extension
  /// that registered its hook. A hook that failed, missed its time, or — while
  /// activation is still under way — has not answered yet keeps what it
  /// offered before: a set in use must not drop to the first set for a slow
  /// start. Nothing changes with no runtime to ask, nor when the asking
  /// itself fails, the runtime is replaced meanwhile, or a later refresh has
  /// begun: none of them says what is offered now.
  Future<void> refreshOfferedKeyerSets() async {
    final settings = this.settings;
    final host = this.host;
    if (settings == null || host == null) return;
    final refresh = ++_keyerSetsRefreshes;
    // As it was when the hooks were asked: one activated since was not.
    final incomplete = activationIncomplete;
    // Reported on the first failure: asked once per runtime, a threshold of
    // three would wait out three restarts.
    final parts = await _collectHookResults(
      Hooks.keyerSetsGetSets,
      args: const <String, dynamic>{},
      debugLabel: 'getKeyerSets',
      partialOnTimeout: true,
      failureThreshold: 1,
    );
    if (!parts.ran || refresh != _keyerSetsRefreshes || !identical(this.host, host)) return;
    final answered = parts.succeeded.toSet();
    final silent = {...parts.failed, ...parts.unreachable};
    // A hook key may hold a ':', a set's own id never does (parse).
    bool kept(String id, String owner) {
      final hookKey = id.substring(offeredSetIdPrefix.length, id.lastIndexOf(':'));
      // Not yet answered only counts for an extension in this runtime: one
      // disabled or removed will never answer.
      return silent.contains(hookKey) || (incomplete && !answered.contains(hookKey) && _loadedExtensionKeys.contains(owner));
    }

    final before = settings.offeredKeyerSets;
    final grants = CapabilityGrant.among(availableExtensions, (_) => false);
    final cw = [
      for (final offered in before.cw)
        if (kept(offered.set.id, offered.owner)) offered,
    ];
    final voice = [
      for (final offered in before.voice)
        if (kept(offered.set.id, offered.owner)) offered,
    ];
    // By kind: a CW set and a voice set may share an id, each picked in
    // its own list.
    final taken = {...cw.map((o) => 'cw:${o.set.id}'), ...voice.map((o) => 'voice:${o.set.id}')};
    for (final item in parts.items) {
      final hookKey = item['hookKey'] as String? ?? 'unknown';
      final owner = grants.ownerOf(hookKey) ?? hookKey;
      final ownerName = availableExtensions.where((info) => info.key == owner).firstOrNull?.nameFor(LocaleSettings.currentLocale.languageCode) ?? owner;
      try {
        final (cw: cwSet, voice: voiceSet) = OfferedKeyerSets.parse(item, hookKey: hookKey);
        final id = (cwSet?.id ?? voiceSet?.id)!;
        if (!taken.add('${cwSet != null ? 'cw' : 'voice'}:$id')) throw FormatException('two sets with the id "${id.split(':').last}"');
        if (cwSet != null) cw.add((set: cwSet, owner: owner, ownerName: ownerName));
        if (voiceSet != null) voice.add((set: voiceSet, owner: owner, ownerName: ownerName));
      } on FormatException catch (e) {
        ErrorReportingService.reportIfRepeated(
          'getKeyerSets:malformed:$hookKey',
          MalformedKeyerSetException(hookKey, e.message),
          null,
          context: 'getKeyerSets:malformed:$hookKey',
          threshold: 1,
        );
      }
    }
    await settings.setOfferedKeyerSets(OfferedKeyerSets(cw: cw, voice: voice));
  }

  /// Asks every `themes` hook for its themes, and keeps what they answer as
  /// the themes offered (offered_themes.dart), each under the extension that
  /// registered its hook. What stays offered, and when nothing changes, is as
  /// for [refreshOfferedKeyerSets]: a theme in use must not fall back to the
  /// built-in one for a slow start.
  Future<void> refreshOfferedThemes() async {
    final settings = this.settings;
    final host = this.host;
    if (settings == null || host == null) return;
    final refresh = ++_themesRefreshes;
    final incomplete = activationIncomplete;
    final parts = await _collectHookResults(
      Hooks.themesGetThemes,
      args: const <String, dynamic>{},
      debugLabel: 'getThemes',
      partialOnTimeout: true,
      failureThreshold: 1,
    );
    if (!parts.ran || refresh != _themesRefreshes || !identical(this.host, host)) return;
    final answered = parts.succeeded.toSet();
    final silent = {...parts.failed, ...parts.unreachable};
    final themes = [
      for (final offered in settings.offeredThemes.themes)
        // A hook key may hold a ':', a theme's own key never does.
        if (offered.id.substring(offeredSetIdPrefix.length, offered.id.lastIndexOf(':')) case final hookKey
            when silent.contains(hookKey) || (incomplete && !answered.contains(hookKey) && _loadedExtensionKeys.contains(offered.owner)))
          offered,
    ];
    final taken = {for (final offered in themes) offered.id};
    final grants = CapabilityGrant.among(availableExtensions, (_) => false);
    for (final item in parts.items) {
      final hookKey = item['hookKey'] as String? ?? 'unknown';
      final owner = grants.ownerOf(hookKey) ?? hookKey;
      final info = availableExtensions.where((info) => info.key == owner).firstOrNull;
      // A core extension has no name in the build index: it is the app's
      // own, and its themes list as the built-in one does.
      final ownerName = info == null
          ? owner
          : info.core
          ? null
          : info.nameFor(LocaleSettings.currentLocale.languageCode);
      try {
        final theme = OfferedThemes.parse(item, hookKey: hookKey, owner: owner, ownerName: ownerName);
        if (!taken.add(theme.id)) throw FormatException('two themes with the key "${theme.document['key']}"');
        themes.add(theme);
      } on FormatException catch (e) {
        debugPrint('[extensions] getThemes hook "$hookKey": ${e.message}');
        // Once a session for each thing wrong, so keyed by it and never
        // cleared: keyed by the hook alone, the first of two themes it
        // cannot read is the only one reported, and the second is still
        // unreported once the first is mended.
        ErrorReportingService.reportIfRepeated(
          'getThemes:malformed:$hookKey:${e.message}',
          MalformedThemeException(hookKey, e.message),
          null,
          context: 'getThemes:malformed:$hookKey',
          threshold: 1,
        );
      }
    }
    await settings.setOfferedThemes(OfferedThemes(themes));
  }

  /// `{hookKey: sourceName}` for every `spots` hook, for the Spots Panel's
  /// source filter labels (e.g. `pota` -> "POTA.app"). `sourceName` is a
  /// plain data member on each hook, not a method — `invokeHookAll` returns
  /// it directly without an args/ctx round-trip, same as any other field
  /// access through the hook-call bridge.
  Future<Map<String, String>> getSpotSourceNames() async {
    final host = this.host;
    if (host == null) return const {};
    try {
      final entries = await host.invokeAll(Hooks.spotsSourceName, timeout: const Duration(seconds: 5));
      return {
        for (final entry in entries)
          if (entry['ok'] == true && entry['value'] is String) entry['key'] as String: entry['value'] as String,
      };
    } catch (e) {
      debugPrint('[extensions] getSpotSourceNames failed: $e');
      return const {};
    }
  }

  /// Every `spots` hook that posts spots, by `hookKey`, with its source's
  /// name and the icon and accent of the extension it comes from — the
  /// destinations Settings › Spotting lists. Read from the runtime's own
  /// roster of registered methods, never by calling a posting method: one
  /// called to find out would post.
  ///
  /// Kept for the runtime's generation, as [spotSourceNames] are: Settings
  /// rebuilds the list on every change to any setting.
  Future<Map<String, SpotDestination>> getSpotDestinations() async {
    final kept = _spotDestinations;
    if (kept != null && _spotDestinationsGeneration == runtimeGeneration.value) return kept;
    final listed = await _listSpotDestinations();
    if (!activationIncomplete && listed.isNotEmpty) {
      _spotDestinations = listed;
      _spotDestinationsGeneration = runtimeGeneration.value;
    }
    return listed;
  }

  Map<String, SpotDestination>? _spotDestinations;
  int _spotDestinationsGeneration = -1;

  Future<Map<String, SpotDestination>> _listSpotDestinations() async {
    final host = this.host;
    if (host == null) return const {};
    try {
      final hooks = await host.invoke(Hooks.runtimeListHooks, key: 'kernel', timeout: const Duration(seconds: 5));
      final posting = <String, ({String? extensionKey, bool postsSelfSpots})>{
        if (hooks is List)
          for (final hook in hooks)
            if (hook is Map && hook['category'] == Hooks.spotsPostSelfSpot.category && hook['key'] is String && hook['methods'] is List)
              if ((hook['methods'] as List).contains(Hooks.spotsPostSelfSpot.method) || (hook['methods'] as List).contains(Hooks.spotsPostOtherSpot.method))
                hook['key'] as String: (
                  extensionKey: hook['extensionKey'] as String?,
                  postsSelfSpots: (hook['methods'] as List).contains(Hooks.spotsPostSelfSpot.method),
                ),
      };
      if (posting.isEmpty) return const {};
      final names = await spotSourceNames();
      final infos = {for (final info in availableExtensions) info.key: info};
      return {
        for (final MapEntry(key: hookKey, value: (:extensionKey, :postsSelfSpots)) in posting.entries)
          hookKey: (
            name: names[hookKey] ?? hookKey,
            icon: infos[extensionKey]?.icon,
            accentColor: infos[extensionKey]?.accentColor,
            postsSelfSpots: postsSelfSpots,
          ),
      };
    } catch (e) {
      debugPrint('[extensions] getSpotDestinations failed: $e');
      return const {};
    }
  }

  /// Posts a spot via every hook in `sources` (as returned by
  /// `suggestSpotSources`) concurrently — independent per-source calls, no
  /// ordering dependency between them. Returns `{hookKey: PostResult}` so
  /// the caller can color each source's status icon. `freq`/`mode` are only
  /// used for a self-spot (`qso == null`); spotting an existing QSO derives
  /// them from the QSO itself, JS-side.
  ///
  /// The mode that goes out is [displayMode]'s, not the stored sideband: a
  /// spot is read by other operators, so it is a display, and the sideband a
  /// band runs is what the frequency beside it already says. The one that
  /// contradicts the band is spelled out, because that is the fact a reader
  /// cannot derive. Both paths are normalized here rather than in every
  /// poster — the other-spot path never carries a `mode` argument at all, so
  /// it is the QSO copy sent JS-side that has to be corrected.
  Future<Map<String, Map<String, dynamic>>> sendSpot({
    required List<Map<String, dynamic>> sources,
    required Map<String, dynamic> operation,
    Map<String, dynamic>? qso,
    double? freq,
    String? mode,
    String? comment,
    String? spotterCall,
  }) async {
    final host = this.host;
    if (host == null) return const {};
    final hook = qso == null ? Hooks.spotsPostSelfSpot : Hooks.spotsPostOtherSpot;
    var spotOperation = operation;
    var spotQso = qso;
    if (qso == null) {
      final spotCall = spotCallForSelfSpot(operation);
      // Compared with the calls joined, and swapped in over them: beside
      // app-polo's other calls, a spot call that is the first one alone — the
      // others off the air — reads as all of them again.
      final joined = withJoinedStationCalls(operation);
      if (spotCall != joined['stationCall']) spotOperation = {...joined, 'stationCall': spotCall};
    } else {
      // Probed, not cast, like [spotCallForSelfSpot] above: this QSO blob
      // crossed the extension bridge, and a cast that throws here is outside
      // the per-source guard below, so it takes every source's spot with it.
      final spotMode = displayMode(asQsonString(qso['mode']), freqKHz: asQsonNum(qso['freq'])?.toDouble(), band: asQsonString(qso['band']));
      if (spotMode != qso['mode']) spotQso = {...qso, 'mode': spotMode};
    }
    final args = qso == null
        ? {
            'operation': spotOperation,
            // No band to fall back on, and none needed: both entry points
            // refuse a self-spot with no frequency, and every poster requires
            // one. Were that to loosen, a picked band with a deliberate far
            // sideband would fold to `SSB` — the one case that must not.
            'freq': freq,
            'mode': displayMode(mode, freqKHz: freq),
            'comment': comment,
          }
        : {'qso': spotQso, 'comment': comment, 'spotterCall': spotterCall};
    final entries = await Future.wait(
      sources.map((source) async {
        final hookKey = source['hookKey'] as String?;
        try {
          final result = await host.invoke(hook, key: hookKey, args: args, timeout: const Duration(seconds: 15)) as Map;
          return MapEntry(hookKey ?? '', result.cast<String, dynamic>());
        } catch (e) {
          return MapEntry(hookKey ?? '', <String, dynamic>{'ok': false, 'message': e.toString()});
        }
      }),
    );
    // Whose each source is, as [suggestSpotSources] recorded it from the
    // kernel: the account a result's action opens must be that extension's.
    final registeredBy = {for (final source in sources) source['hookKey']: source['extensionKey']};
    for (final entry in entries) {
      debugPrint('[spots] ${hook.method} via ${entry.key}: ${entry.value}');
      final userMessage = entry.value['userMessage'];
      if (userMessage is Map) {
        final owner = registeredBy[entry.key];
        // the result is the caller's at once; a dialog stays up on its own
        unawaited(presentResultMessage(userMessage.cast<String, dynamic>(), ns: entry.key, accountsOf: owner is String ? owner : null));
      }
    }
    return {for (final entry in entries) entry.key: entry.value};
  }

  /// [template] rendered by the core `templates` extension's `template` hook
  /// (docs/extensions/templates.md), against [operation] and [qso] in the
  /// same shape the panels get — so `{{ qso.call }}` in a CW message means
  /// what it means in a pane. Returns the text, or throws a [TemplateError]
  /// carrying the renderer's own words for a template that does not parse.
  /// Null with no runtime, which callers treat as "nothing to send".
  ///
  /// [keyer] is `{messages, current?}` — the keyer's messages for
  /// `keyer.msgN`, and which one this is, so it can't include itself.
  ///
  /// [next] is the contact up next, as `next`, for a [qso] already logged —
  /// Enter Sends Messages' thanks.
  Future<String?> renderTemplate(
    String template, {
    Map<String, dynamic>? operation,
    Map<String, dynamic>? qso,
    Map<String, dynamic>? next,
    int? qsoCount,
    Map<String, dynamic>? log,
    Map<String, dynamic>? keyer,
  }) async {
    final host = this.host;
    if (host == null) return null;
    final result = await host.invoke(
      Hooks.templateRender,
      key: 'templates',
      args: {'template': template, 'operation': ?operation, 'qso': ?qso, 'next': ?next, 'qsoCount': ?qsoCount, 'log': ?log, 'keyer': ?keyer},
      timeout: const Duration(seconds: 2),
    );
    if (result is! Map) return null;
    if (result['error'] case final String error) throw TemplateError(error);
    return result['text'] as String?;
  }

  /// [templates] rendered together against one context, in one crossing —
  /// `renderTemplate` for a list. One entry per template, in order: its
  /// text, or the renderer's own words for one that does not parse (the
  /// others still render). Null with no runtime.
  Future<List<({String? text, String? error})>?> renderTemplates(
    List<String> templates, {
    Map<String, dynamic>? operation,
    Map<String, dynamic>? qso,
    int? qsoCount,
    Map<String, dynamic>? keyer,
  }) async {
    final host = this.host;
    if (host == null) return null;
    final result = await host.invoke(
      Hooks.templateRenderMany,
      key: 'templates',
      args: {'templates': templates, 'operation': ?operation, 'qso': ?qso, 'qsoCount': ?qsoCount, 'keyer': ?keyer},
      timeout: const Duration(seconds: 2),
    );
    if (result is! Map || result['results'] is! List) return null;
    return [
      for (final entry in result['results'] as List)
        entry is Map ? (text: entry['text'] as String?, error: entry['error'] as String?) : (text: null, error: null),
    ];
  }

  /// Runs the full lookup pipeline for one callsign — the hardcoded
  /// callsign-annotation pre-step plus every registered `lookup` hook
  /// (QRZ, HamDB, POTA, SOTA…), merged with locationScope-aware rules —
  /// entirely inside the JS runtime via the single `lookupService/core`
  /// hook (mirrors `ScoringService`'s "one coarse call in, everything back
  /// out" shape). `online: false` asks every hook to skip network access
  /// (for a fast local-data-only preview pass); `qso`/`operation` give
  /// QSO-scoped hooks (e.g. POTA) access to refs already on the in-progress
  /// QSO. Returns `{lookups: [...], guess: {...}}`, or null if the runtime
  /// isn't up or nothing came back.
  ///
  /// `recentContext: true` additionally runs the `recentContextLookup` hooks
  /// (spot history, and whatever else comes to describe what a station is
  /// doing right now). Only the logging panel's compose path sets it: those
  /// hooks' answers are meaningless for a saved QSO being re-enriched, for
  /// the spots board's own per-call annotation, or for the quick lookup
  /// dialog — and each of those fans out over far more callsigns than the
  /// one being typed.
  Future<Map<String, dynamic>?> lookupCall(
    String call, {
    required Map<String, dynamic> qso,
    required Map<String, dynamic> operation,
    bool online = true,
    bool recentContext = false,
    String? streakKey,
  }) => _lookupCall(call, qso: qso, operation: operation, online: online, recentContext: recentContext, streakKey: streakKey, despiteAssistance: false);

  /// [lookupCall], going online even for an operation without assistance —
  /// only for a pass the operator confirmed after being warned (Lookup All
  /// QSOs; `confirmLookupDespiteAssistance`). Everything else still applies:
  /// [online], and the connectivity gate.
  Future<Map<String, dynamic>?> lookupCallDespiteAssistance(
    String call, {
    required Map<String, dynamic> qso,
    required Map<String, dynamic> operation,
    bool online = true,
    bool recentContext = false,
    String? streakKey,
  }) => _lookupCall(call, qso: qso, operation: operation, online: online, recentContext: recentContext, streakKey: streakKey, despiteAssistance: true);

  Future<Map<String, dynamic>?> _lookupCall(
    String call, {
    required Map<String, dynamic> qso,
    required Map<String, dynamic> operation,
    required bool online,
    required bool recentContext,
    required String? streakKey,
    required bool despiteAssistance,
  }) async {
    if (ExtensionService.stubLookups) return call.length < 3 ? null : stubbedLookupResult(call);
    final host = this.host;
    if (host == null || call.length < 3) return null;
    // One key for the whole pipeline, unlike _syncTransportCall's per-method
    // one: `lookupCallInfo` is a single coarse hook, so there is no
    // per-source failure to keep apart here. A caller that fans out over many
    // calls at once (the spot board) passes its own [streakKey], so a burst
    // it caused does not read as the operator's lookup failing.
    streakKey ??= 'extensions:lookup-call';

    // While we believe we have no internet the pipeline still runs, but every
    // hook is asked to stay local — call history, call notes, cached data
    // files. That is the whole suspension: the operator keeps getting the
    // answers we already hold, and we stop spending an 8-second timeout per
    // keystroke's worth of debounce to learn the network is still down.
    //
    // Nothing is queued for later. A lookup for a call typed ten minutes ago
    // is worthless by the time it would land — the background enrichment
    // queue (`LookupQueueService`) is where a deferred lookup belongs, and it
    // holds its own entries.
    //
    // An operation without assistance (`Operation.assistance`) is asked the
    // same way, for good: an online source is outside information, while the
    // local answers are the operator's own. The background enrichment of
    // logged contacts takes that local pass as its answer too.
    final reachable = online && !ConnectivityService.isOffline && (despiteAssistance || Operation.dataAllows(operation, Operation.assistanceKey));

    try {
      final result = await host.invoke(
        Hooks.lookupServiceLookupCallInfo,
        key: 'core',
        args: {
          'callInfo': {'call': call},
          'qso': qso,
          'operation': operation,
          'online': reachable,
          'recentContext': recentContext,
        },
        timeout: const Duration(seconds: 8),
      );
      ErrorReportingService.recordSuccess(streakKey);
      return _normalizedLookup(result);
    } on ExtensionHostException catch (e, st) {
      // The lookup runs on a debounced keystroke, so an upstream service
      // that is merely slow or briefly down would otherwise upload one
      // event per callsign typed for the length of the session. The streak
      // is what distinguishes that from a lookup pipeline that answers
      // nothing at all, which is a defect and whose only other trace would
      // be somebody writing in about empty callsign details.
      debugPrint('[extensions] lookup failed: $e');
      ErrorReportingService.reportIfRepeated(streakKey, e, st);
      return null;
    }
  }

  /// [lookupCall] for each of [requests], in ONE crossing under one budget:
  /// one answer per request, in order, null where that lookup did not answer.
  ///
  /// For a caller looking up many callsigns at once — the spot board. Called
  /// one by one, a board of a few hundred calls is a few hundred crossings
  /// arriving together, each running every lookup hook, and the database
  /// queries behind them (call history) queue up until everything else that
  /// reads the database waits seconds behind them — the activity search's
  /// nearby parks among them.
  ///
  /// A failure counts toward [streakKey] once per batch, and only when the
  /// batch answered nothing — `lookupCall`'s "the pipeline answers nothing at
  /// all". A batch with one straggler among answers is a busy engine, not a
  /// broken pipeline, and counting it would hold the streak past its one
  /// report so a real outage later reports nothing.
  ///
  /// No partials on a timeout: narrating a batch puts every answer on the
  /// bridge twice, on every batch, to salvage some answers only when one
  /// times out — and a batch that times out is asked again on the board's
  /// next refresh. It fails whole, as the [HookTimeoutException] ErrorPolicy
  /// tracks timeouts by.
  ///
  /// No one at the keyboard waits on it, so it goes in the host's background
  /// lane ([HookCalls.inBackground]), and its timeout runs from its turn.
  ///
  /// [purpose] reaches every lookup source (`LookupPurpose` in the SDK):
  /// `spots` lets a source that reads per call, such as call history, sit the
  /// board out.
  Future<List<Map<String, dynamic>?>> lookupCalls(
    List<({String call, Map<String, dynamic> qso})> requests, {
    required Map<String, dynamic> operation,
    bool online = true,
    String? purpose,
    required String streakKey,
  }) async {
    if (ExtensionService.stubLookups) return [for (final r in requests) r.call.length < 3 ? null : stubbedLookupResult(r.call)];
    final host = this.host;
    final asked = [
      for (final (i, request) in requests.indexed)
        if (request.call.length >= 3) i,
    ];
    final answers = List<Map<String, dynamic>?>.filled(requests.length, null);
    if (host == null || asked.isEmpty) return answers;
    final reachable = online && !ConnectivityService.isOffline;

    try {
      final entries = await host.inBackground(
        () => host.invokeHookBatch([
          for (final i in asked)
            Hooks.lookupServiceLookupCallInfo.withArgs({
              'callInfo': {'call': requests[i].call},
              'qso': requests[i].qso,
              'operation': operation,
              'online': reachable,
              'recentContext': false,
              'purpose': ?purpose,
            }, key: 'core'),
        ], timeout: const Duration(seconds: 8)),
      );
      final failed = [
        for (final entry in entries)
          if (entry['ok'] != true) entry,
      ];
      for (final (n, entry) in entries.indexed) {
        if (entry['ok'] == true) answers[asked[n]] = _normalizedLookup(entry['value']);
      }
      if (failed.length < entries.length) ErrorReportingService.recordSuccess(streakKey);
      if (failed.isNotEmpty) {
        final summary = '${failed.length} of ${entries.length} batched lookups failed: ${failed.first['error']}';
        debugPrint('[extensions] $summary');
        if (failed.length == entries.length) ErrorReportingService.reportIfRepeated(streakKey, ExtensionHostException(summary), null);
      }
    } on ExtensionHostException catch (e, st) {
      debugPrint('[extensions] batched lookup failed: $e');
      ErrorReportingService.reportIfRepeated(streakKey, e, st);
    }
    return answers;
  }

  /// A lookup hook's raw answer as callers read it, with each malformed field
  /// dropped and reported. Null for an answer that is not a map.
  Map<String, dynamic>? _normalizedLookup(Object? result) {
    if (result is! Map) return null;
    final violations = <QsonTypeViolation>[];
    final answer = normalizeLookupResult(result.cast<String, dynamic>(), violations: violations);
    for (final violation in violations) {
      ErrorReportingService.reportIfRepeated(
        'lookupCall:malformed:${violation.path}',
        MalformedLookupDataException(violation),
        null,
        context: 'lookupCall:malformed',
        threshold: 1,
      );
    }
    return answer;
  }

  /// `{hookKey: scope}` for every `scoring` hook. `scope` is a plain data
  /// member on each hook (same access pattern as `spots`' `sourceName`), either
  /// the string `'always'` or `{refTypes: [...]}`, so the core can decide which
  /// scorers an operation needs *before* invoking any of them — a user may have
  /// dozens of extensions enabled while an operation references a handful
  /// (docs/design/contests.md §5.1).
  Future<Map<String, dynamic>> getScoringScopes() async {
    final host = this.host;
    if (host == null) return const {};
    try {
      final entries = await host.invokeAll(Hooks.scoringScope, timeout: const Duration(seconds: 5));
      return {
        for (final entry in entries)
          if (entry['ok'] == true && entry['value'] != null) entry['key'] as String: entry['value'],
      };
    } catch (e) {
      debugPrint('[extensions] getScoringScopes failed: $e');
      return const {};
    }
  }

  /// Asks every registered `command` hook (priority order) to interpret the input command.
  /// Returns the first non-null interpretation result: `{describe, confirm, commands}`.
  /// Returns null when nothing matched, the input is empty, or the runtime isn't up.
  /// [execute] should be true only for the final call made right before
  /// actually running a complete interpretation — see CommandHook.interpret's
  /// `execute` doc (extensions/sdk/src/types.ts). Every other call (the
  /// typing-debounce describe preview) should leave it false.
  ///
  /// In kiosk mode only a hook registered for it answers ([_runsInKiosk]):
  /// what the others recognize comes back refused, rather than as text that is
  /// no command and so a callsign.
  Future<Map<String, dynamic>?> interpretCommand(String input, [Map<String, dynamic>? operation, Map<String, dynamic>? qso, bool execute = false]) =>
      _interpret(input, operation, qso, execute, null);

  /// [interpretCommand], of [offeredBy]'s hooks alone when it is not null.
  Future<Map<String, dynamic>?> _interpret(String input, Map<String, dynamic>? operation, Map<String, dynamic>? qso, bool execute, String? offeredBy) async {
    final host = this.host;
    if (host == null || input.isEmpty) return null;
    final kiosk = inKioskMode;
    final about = {'operation': ?operation, 'qso': ?qso, 'offeredBy': ?offeredBy};
    try {
      final entries = await host.invokeAll(
        Hooks.commandInterpret,
        // Never `execute` in a viewing kiosk: a hook that opted in does its
        // work there, before its answer is turned away, and the ones a viewer
        // may run do none.
        args: {'input': input, ...about, if (execute && !inViewingKiosk) 'execute': true, if (kiosk) 'kiosk': true},
        // The describe preview must stay snappy (it reruns on every
        // keystroke pause), but the one execute call is where hooks do
        // real work — SEED's log read + lookups, SOLAR/WEATHER's network
        // fetch — so it gets room to breathe instead of dying at 2s.
        timeout: execute ? const Duration(seconds: 30) : const Duration(seconds: 2),
      );
      var refused = false;
      for (final entry in entries) {
        final extensionKey = entry['extensionKey'] as String?;
        if (entry['ok'] == true && entry['value'] is Map && _mayInterpret(input, extensionKey, offeredBy)) {
          if (kiosk && !_runsInKiosk(entry)) {
            refused = true;
            continue;
          }
          return _attributedCommand(await _withSpotSources((entry['value'] as Map).cast<String, dynamic>()), extensionKey);
        }
      }
      if (refused) return {'error': t.kiosk.commandNotAvailable};
    } on ExtensionHostException catch (e) {
      debugPrint('[extensions] interpretCommand failed: $e');
      // At execute time the user pressed Enter on a recognized command —
      // returning null here would read as "no command matched" and the UI
      // would silently do nothing after a long wait (a hook exceeding its
      // timeout, e.g. a stalled SOLAR/WEATHER fetch, lands here). Surface
      // it through the same `error` channel a hook itself would use.
      if (execute) return {'error': t.extensionService.commandFailed};
    }
    return null;
  }

  /// The commands a kiosk to look at only runs, by hook and the extension it
  /// is of: those that look, or change how this screen looks. Kept here and
  /// not asked of the extension, whose `kiosk: true` says a stranger may run
  /// it, not that it leaves the log and the radio alone.
  static const _viewerCommands = {'operation-commands-find': 'operation-commands', 'settings-commands-theme': 'settings-commands'};

  /// Whether the kiosk that is on runs the commands of the hook that answered
  /// [entry] (docs/design/kiosk.md § Commands).
  static bool _runsInKiosk(Map<dynamic, dynamic> entry) =>
      entry['kiosk'] == true && (!inViewingKiosk || _viewerCommands[entry['key']] == entry['extensionKey']);

  /// [interpretation] previewed as the app runs it when it names a spot
  /// source ([describeSpotSources]): the hook has only the word typed. The
  /// runtime is asked for the sources' names only then — the preview reruns
  /// on every pause in typing.
  Future<Map<String, dynamic>> _withSpotSources(Map<String, dynamic> interpretation) async {
    if (sendSpotsNamingSource(interpretation) == null) return interpretation;
    return describeSpotSources(interpretation, await spotSourceNames());
  }

  /// [getSpotSourceNames]'s answer, kept for the runtime's generation: the
  /// preview asks on every pause in typing, for names that change only with
  /// the set of extensions loaded. Not kept while activation is still under
  /// way, when the set is partial, nor when the fan-out answered nothing.
  Future<Map<String, String>> spotSourceNames() async {
    final kept = _spotSourceNames;
    if (kept != null && _spotSourceNamesGeneration == runtimeGeneration.value) return kept;
    final names = await getSpotSourceNames();
    if (!activationIncomplete && names.isNotEmpty) {
      _spotSourceNames = names;
      _spotSourceNamesGeneration = runtimeGeneration.value;
    }
    return names;
  }

  Map<String, String>? _spotSourceNames;
  int _spotSourceNamesGeneration = -1;

  /// Every command advertised by a `command` hook's optional `catalog()`, for
  /// the command dialog's browsable list — `{command, describe, params?,
  /// category?, needsOperation?, expectsParams?, suggest?}` per entry (see
  /// `CommandCatalogEntry`, extensions/sdk/src/types.ts), and `offeredBy` ([_signed]).
  ///
  /// Cached, deliberately: unlike [interpretCommand] this is NOT per
  /// keystroke — the palette matches the typed text against these entries
  /// host-side, on plain strings. The cache is dropped whenever the runtime is
  /// replaced (extension enable/disable) or the hook context is invalidated
  /// (locale change), which are the only things that change the answer.
  ///
  /// Entries keep hook priority order, so a higher-priority extension's
  /// commands list first, matching which one would actually win `interpret`.
  Future<List<Map<String, dynamic>>> getCommandCatalog() async {
    // Developer mode and the experiments decide which entries exist (GO DEV,
    // THEME), and nothing that flips them drops this cache — so a list kept
    // from before is stale, and so is the hook context it was built from.
    final gates = (developerMode: settings?.developerMode ?? false, experiments: (settings?.enabledExperiments ?? const []).join(' '));
    if (_commandCatalog != null && _commandCatalogGates != gates) invalidateHookContext();
    // Kiosk mode decides the same way, and asks nothing new of the hooks.
    final kiosk = inKioskMode;
    final kioskAccess = (kiosk, viewing: inViewingKiosk);
    if (_commandCatalogKiosk != kioskAccess) _commandCatalog = null;
    final cached = _commandCatalog;
    if (cached != null) return cached;

    final host = this.host;
    if (host == null) return const [];
    try {
      // A runtime is published before its extensions finish activating — at
      // boot, and again whenever it is replaced, which the preloaded-extension
      // catch-up does seconds after launch. A hook not registered yet is
      // simply not asked, so a read then comes back partial or empty, and
      // caching it leaves the palette without those commands for the session.
      // Not waited on again once boot has given up on it: every open would
      // otherwise stall for the full wait.
      var whole = true;
      if (activationIncomplete) {
        whole = false;
      } else {
        await host.activated.timeout(
          const Duration(seconds: 5),
          onTimeout: () {
            debugPrint('[extensions] getCommandCatalog: activation did not settle within 5s — serving what answers, uncached');
            whole = false;
          },
        );
      }
      final entries = await host.invokeAll(Hooks.commandCatalog, timeout: const Duration(seconds: 2));
      final catalog = <Map<String, dynamic>>[];
      for (final entry in entries) {
        // Only hooks that implement `catalog` are asked at all, so a not-ok
        // entry is one that threw — its commands are missing from this list.
        if (entry['ok'] != true) {
          debugPrint('[extensions] command catalog ${entry['key']} failed: ${entry['error']}');
          whole = false;
          continue;
        }
        if (entry['value'] is! List) continue;
        if (kiosk && !_runsInKiosk(entry)) continue;
        for (final item in entry['value'] as List) {
          if (item is! Map) continue;
          final map = {...item.cast<String, dynamic>()};
          // A malformed entry would render as a blank, unselectable row.
          if (map['command'] is! String || (map['command'] as String).isEmpty) continue;
          // The palette shows this text beside the app's own: a third-party
          // command's says whose it is.
          if (map['describe'] case final String describe when describe.isNotEmpty) {
            map['describe'] = _describedByOwner(describe, entry['extensionKey'] as String?);
          }
          // The palette matches every keystroke against these: one extension
          // sending a bare string here would break search for all of them.
          if (map['keywords'] case final List<dynamic> keywords) {
            map['keywords'] = keywords.whereType<String>().toList();
          } else {
            map.remove('keywords');
          }
          catalog.add(_signed(map, entry['extensionKey'] as String?));
        }
      }
      final answer = List<Map<String, dynamic>>.unmodifiable(catalog);
      // Served but not kept when it may not be the current runtime's whole
      // list — activation unsettled, a hook that threw, or the runtime
      // replaced during the read — so the next open asks again.
      if (whole && identical(host, this.host)) {
        _commandCatalog = answer;
        _commandCatalogGates = gates;
        _commandCatalogKiosk = kioskAccess;
      }
      return answer;
    } catch (e) {
      debugPrint('[extensions] getCommandCatalog failed: $e');
      // Not cached — a transient runtime failure shouldn't leave the palette
      // permanently empty for the rest of the session.
      return const [];
    }
  }

  /// [getCommandCatalog]'s cache. Null means "not read yet"; an empty list is
  /// a real answer (no hook advertises anything).
  List<Map<String, dynamic>>? _commandCatalog;

  /// The developer mode and experiments [_commandCatalog] was read under.
  ({bool developerMode, String experiments})? _commandCatalogGates;

  /// Whether [_commandCatalog] is a kiosk's, and a viewing one's.
  (bool, {bool viewing}) _commandCatalogKiosk = (false, viewing: false);

  /// Decorates a ref (park name, location…) via its `ref:<type>` handler.
  /// Returns the input unchanged if no handler answers.
  Future<Map<String, dynamic>> decorateRef(Map<String, dynamic> ref) async => (await decorateRefs([ref])).single;

  /// [decorateRef] for every ref in [refs], in ONE crossing: one answer per
  /// ref, in order, each the ref as it came in when its handler did not answer.
  Future<List<Map<String, dynamic>>> decorateRefs(List<Map<String, dynamic>> refs) async {
    final answers = await refHookAnswers(refs, RefMethod.decorateRef);
    return [
      for (final (i, answer) in answers.indexed)
        if (answer.ok && answer.value is Map) (answer.value! as Map).cast<String, dynamic>() else refs[i],
    ];
  }

  /// Where each ref in [refs] can be read about on the web, via its
  /// `ref:<type>` handler — the program's own page for it, or a contest's
  /// rules — in ONE crossing, in order.
  ///
  /// Resolved for display and thrown away: nothing here is ever written back
  /// onto the operation's ref, so a program that changes its URLs takes effect
  /// with the extension rather than needing every saved operation rewritten.
  Future<List<RefLink?>> linkForRefs(List<Map<String, dynamic>> refs) async {
    final answers = await refHookAnswers(refs, RefMethod.linkForRef);
    return [for (final (i, answer) in answers.indexed) answer.ok ? refLinkFromHookResult(answer.value, type: '${refs[i]['type']}') : null];
  }

  /// Where each ref's own outline can be fetched as GeoJSON, via its
  /// `ref:<type>` handler — a summit's SOTA activation zone, a park's boundary
  /// — in ONE crossing, in order. Each says whether its program answered at
  /// all, because "no outline" is a fact worth remembering and "could not ask"
  /// is one worth asking again; a type no program registers has no outline.
  ///
  /// The hook only builds a URL; fetching and caching are the app's
  /// (GeoshapeService). Same disposable resolution as [linkForRefs]: nothing
  /// is written back onto the ref, so a program that moves its files takes
  /// effect with the extension.
  Future<List<RefGeojsonAnswer>> geojsonUrlsForRefs(List<Map<String, dynamic>> refs) async {
    final answers = await refHookAnswers(refs, RefMethod.geojsonUrlForRef);
    return [
      for (final (i, answer) in answers.indexed)
        (
          source: switch (answer.ok ? _refTypeOwner(refs[i]['type']) : null) {
            final owner? => refGeojsonFromHookResult(answer.value, type: '${refs[i]['type']}', extensionKey: owner),
            null => null,
          },
          answered: answer.ok || !answer.asked || answer.noHandler,
        ),
    ];
  }

  /// The running extension whose manifest declares the `ref:<type>` hook
  /// [type] is handled by: the one whose answers are its own. One installed
  /// but not running answers nothing, and its grant is not the answer's.
  String? _refTypeOwner(Object? type) => _refTypeOwnerInfo(type)?.key;

  ExtensionInfo? _refTypeOwnerInfo(Object? type) =>
      refTypeOwner(availableExtensions.where((info) => _loadedExtensionKeys.contains(info.key)), (info) => info.hooks, type);

  ({Set<String> loaded, List<ExtensionInfo> available, Map<String, bool> byType})? _contestRefTypes;

  /// Whether the running extension handling ref [type] is a `contest` one.
  /// Every hook call asks it of every ref, so it is answered once per type
  /// for as long as the running set and the catalog are the same objects:
  /// both are replaced, never changed in place.
  bool _isContestRefType(Object? type) {
    if (type is! String) return false;
    var memo = _contestRefTypes;
    if (memo == null || !identical(memo.loaded, _loadedExtensionKeys) || !identical(memo.available, availableExtensions)) {
      memo = _contestRefTypes = (loaded: _loadedExtensionKeys, available: availableExtensions, byType: {});
    }
    return memo.byType[type] ??= _refTypeOwnerInfo(type)?.category == 'contest';
  }

  /// [operation] as an extension is handed it ([operationForExtensions]),
  /// with the contest refs of the extensions running here.
  Map<String, dynamic> extensionOperation(Map<String, dynamic> operation) => operationForExtensions(operation, _isContestRefType);

  /// A hook call's [args] with their operations as an extension is handed
  /// them ([operationArgsForExtensions]) — the [ExtensionHost.argsFilter]
  /// every hook call passes through.
  Object? extensionOperationArgs(Object? args) {
    if (args is! Map<String, dynamic>) return args;
    // An operation that cannot be prepared reaches the hook as stored — its
    // contest refs unmarked and app-polo's other calls unjoined — and never
    // costs the call.
    try {
      return operationArgsForExtensions(args, _isContestRefType);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'extensions:operation-args');
      return args;
    }
  }

  /// [method] on every ref's `ref:<type>` handler in one [ExtensionHost.invokeHookBatch],
  /// with [extraArgs] beside each call's `ref`: one [RefHookAnswer] per ref,
  /// in order.
  ///
  /// One budget for the whole batch, and partial: a handler that has not
  /// answered when it runs out — or that threw, or that nothing registers, or
  /// that has no runtime to answer in — costs its own ref the answer and no
  /// other. A budget per ref would make a caller looping over N refs wait up to
  /// N budgets, one after another.
  Future<List<RefHookAnswer>> refHookAnswers(List<Map<String, dynamic>> refs, RefMethod method, {Map<String, dynamic> extraArgs = const {}}) async {
    // Checked per ref, not cast: a malformed ref costs its own answer, never
    // the rest of the list's.
    final asked = <int>[];
    for (final (i, ref) in refs.indexed) {
      if (ref['type'] is String) {
        asked.add(i);
      } else if (ref['type'] != null) {
        debugPrint('[extensions] ${method.name}: ref ${ref['ref']} has a ${ref['type'].runtimeType} type, not a String — not asked');
      }
    }
    final answers = <RefHookAnswer>[for (final ref in refs) (asked: ref['type'] is String, ok: false, noHandler: false, value: null)];
    final host = this.host;
    if (host == null || asked.isEmpty) return answers;
    try {
      final entries = await host.invokeHookBatch([
        for (final i in asked) Hooks.ref(refs[i]['type'] as String, method).withArgs({...extraArgs, 'ref': refs[i]}),
      ], partialOnTimeout: true);
      for (final (j, i) in asked.indexed) {
        final entry = entries[j];
        if (entry['ok'] == true) {
          answers[i] = (asked: true, ok: true, noHandler: false, value: entry['value']);
        } else if (entry['noHandler'] == true) {
          answers[i] = (asked: true, ok: false, noHandler: true, value: null);
        } else {
          debugPrint('[extensions] ${method.name}(ref:${refs[i]['type']}) failed: ${entry['error']}');
        }
      }
    } on ExtensionHostException catch (e) {
      debugPrint('[extensions] ${method.name} failed: $e');
    }
    return answers;
  }
}
