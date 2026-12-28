// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What a device knows of the information its group's devices send round
// (docs/design/peer-network.md §5.1), and what of it is worth passing on.
// The rules only: which links it crosses is the app's `PeerService`.

import 'dart:math';

import 'peer_protocol.dart';

/// One piece of information on its way round a group: what [origin] said,
/// numbered [seq] within the [run] of its app that said it.
class PeerInformation {
  const PeerInformation({
    required this.origin,
    required this.run,
    required this.seq,
    required this.groups,
    required this.message,
    this.name = '',
    this.ageMillis = 0,
  });

  final String origin;

  /// What the origin calls itself, on every message: whichever of them a
  /// device hears first is where it learns the name.
  final String name;

  /// How long ago the sender last heard of the origin, for a message handed
  /// to a new link: taken for news of it, what is held of a device gone
  /// since would bring it back on every new link.
  final int ageMillis;

  /// When the origin's app started, in millis on its own clock, or past the
  /// last run anyone heard of when that clock was set back
  /// ([PeerNews.behind]). Compared only with other runs of the same origin.
  final int run;
  final int seq;

  /// The groups the origin is in: every device passing this on sends it only
  /// to devices in one of them. The origin says so because a device that
  /// never linked to it may not know its account.
  final Set<String> groups;
  final PeerMessage message;

  /// What this replaces: the latest of each key stands.
  String get key => keyOf(message)!;

  /// The key [message] is kept under, or null when it is not information and
  /// must never be relayed: a relayed tune or keying request would act on a
  /// radio in the name of a device that never sent it.
  static String? keyOf(PeerMessage message) => switch (message.type) {
    PeerMessageType.here ||
    PeerMessageType.gone ||
    PeerMessageType.position ||
    PeerMessageType.catOffer ||
    PeerMessageType.screenSources ||
    PeerMessageType.qsoDraft => message.type,
    PeerMessageType.catStatus => switch (message.fields['radioId']) {
      final String id => '${message.type}/$id',
      _ => null,
    },
    PeerMessageType.serialClaims => switch (message.serialClaimsOrNull) {
      PeerSerialClaimsPayload(ack: null, :final operationUuid) => '${message.type}/$operationUuid',
      _ => null,
    },
    _ => null,
  };

  /// Whether this may cross a Bluetooth link: a few hundred bytes per
  /// keystroke, or a list of windows, would hold every fix and tune request
  /// up behind it.
  bool get crossesBle => message.type != PeerMessageType.qsoDraft && message.type != PeerMessageType.screenSources;

  PeerMessage toMessage() => PeerMessage(PeerMessageType.information, {
    'from': origin,
    'run': run,
    'seq': seq,
    'groups': groups.toList(),
    if (name.isNotEmpty) 'name': name,
    if (ageMillis > 0) 'age': ageMillis,
    'msg': {'t': message.type, ...message.fields},
  });

  static PeerInformation? from(PeerMessage envelope) {
    if (envelope.type != PeerMessageType.information) return null;
    final (origin, run, seq, groups, raw) = (
      envelope.fields['from'],
      envelope.fields['run'],
      envelope.fields['seq'],
      envelope.fields['groups'],
      envelope.fields['msg'],
    );
    if (origin is! String || origin.isEmpty || run is! int || seq is! int || groups is! List || raw is! Map) return null;
    final fields = {
      for (final MapEntry(:key, :value) in raw.entries)
        if (key is String) key: value,
    };
    final type = fields.remove('t');
    if (type is! String) return null;
    final message = PeerMessage(type, fields);
    if (keyOf(message) == null) return null;
    return PeerInformation(
      origin: origin,
      run: run,
      seq: seq,
      groups: groups.whereType<String>().toSet(),
      message: message,
      name: switch (envelope.fields['name']) {
        final String name => name,
        _ => '',
      },
      ageMillis: switch (envelope.fields['age']) {
        final int age when age > 0 => age,
        _ => 0,
      },
    );
  }

  PeerInformation aged(int millis) => PeerInformation(origin: origin, run: run, seq: seq, groups: groups, message: message, name: name, ageMillis: millis);
}

/// What taking a [PeerInformation] did.
enum PeerNews {
  /// Already had, or older than what is held: nothing to deliver or pass on.
  stale,
  fresh,

  /// Fresh, and the first word of a new run of its origin's app: whatever
  /// the origin said before is void.
  restarted,

  /// The first word of its origin since it was out of reach: all that is
  /// held of it ([PeerRelay.heldOf]) stands again, this with it.
  back,

  /// From a run older than one already heard of, by the origin itself: its
  /// clock was set back between the two, and every device would drop all it
  /// says. Told of the later run ([PeerRelay.lastRunOf]), the origin takes
  /// this same answer and says its word again under one past it.
  behind,
}

class _Origin {
  _Origin(this.run);

  int run;

  /// Everything up to here is void: the origin said it was going.
  int floor = 0;

  /// The highest [PeerInformation.seq] taken per key. Per key, since two
  /// paths deliver different kinds in different orders: a draft kept off a
  /// Bluetooth link arrives by the other path after the fix sent behind it.
  final Map<String, int> seen = {};
  final Map<String, PeerInformation> held = {};
  Set<String> groups = const {};

  /// When a device other than the origin last passed on something recent of
  /// it, on the real clock.
  int? relayedMillis;

  /// When this device lost reach of it, until it is heard again. What it
  /// said is kept meanwhile: the devices between may never know it was lost
  /// here, and would not say it again.
  int? lostMillis;
}

class PeerRelay {
  PeerRelay({required this.localDeviceId, required this._run});

  final String localDeviceId;

  /// This run of the app, as [PeerInformation.run].
  int get run => _run;
  int _run;

  int _seq = 0;
  final Map<String, PeerInformation> _own = {};
  final Map<String, _Origin> _origins = {};

  /// Numbers [message] as this device's own, and holds it for links that
  /// come up later. A `gone` is not held: what stands is what this device
  /// says once it is back ([renewed]).
  PeerInformation publish(PeerMessage message, {required Set<String> groups, String name = ''}) {
    final info = PeerInformation(origin: localDeviceId, run: run, seq: ++_seq, groups: groups, message: message, name: name);
    if (message.type != PeerMessageType.gone) _own[info.key] = info;
    return info;
  }

  /// Stops handing on this device's own word on [type].
  void retract(String type) => _own.removeWhere((_, info) => info.message.type == type);

  /// This device's own word again, renumbered: for its groups or its run
  /// changing, and past its own `gone`.
  List<PeerInformation> renewed({required Set<String> groups, String name = ''}) {
    final own = _own.values.toList()..sort((a, b) => a.seq.compareTo(b.seq));
    return [for (final info in own) publish(info.message, groups: groups, name: name)];
  }

  /// Everything a new link is handed, each origin's in the order it said it:
  /// of one out of reach, its serial claims only.
  List<PeerInformation> get held => [
    ..._own.values,
    for (final origin in _origins.values)
      for (final info in origin.held.values)
        if (origin.lostMillis == null || info.message.type == PeerMessageType.serialClaims) info,
  ]..sort((a, b) => a.seq.compareTo(b.seq));

  /// What is held of [deviceId], in the order it said it.
  List<PeerInformation> heldOf(String deviceId) => [...?_origins[deviceId]?.held.values]..sort((a, b) => a.seq.compareTo(b.seq));

  /// What tells [deviceId] of the latest run heard of it ([PeerNews.behind]).
  PeerInformation lastRunOf(String deviceId) {
    final origin = _origins[deviceId]!;
    return PeerInformation(origin: deviceId, run: origin.run, seq: 0, groups: origin.groups, message: PeerMessage.here());
  }

  /// How long ago [deviceId] was last heard of through another device, zero
  /// when it never was.
  int silenceOf(String deviceId, int nowMillis) => switch (_origins[deviceId]?.relayedMillis) {
    final at? when at < nowMillis => nowMillis - at,
    _ => 0,
  };

  /// Takes [info], heard from the linked device [via].
  PeerNews take(PeerInformation info, {required String via, required int nowMillis}) {
    if (info.origin == localDeviceId) {
      if (info.run <= _run) return PeerNews.stale;
      _run = info.run + 1;
      return PeerNews.behind;
    }
    final known = _origins[info.origin];
    // By any other path it is a straggler of a run that is over.
    if (known != null && info.run < known.run) return via == info.origin ? PeerNews.behind : PeerNews.stale;
    final restarted = known != null && info.run > known.run;
    final origin = known == null || restarted ? _origins[info.origin] = _Origin(info.run) : known;
    final key = info.key;
    final last = origin.seen[key] ?? 0;
    if (info.seq <= origin.floor || info.seq < last) return PeerNews.stale;
    // Not a claim set: those are held for a device long out of reach, so one
    // says nothing of where it is now.
    var back = false;
    if (info.message.type != PeerMessageType.serialClaims && info.message.type != PeerMessageType.gone) {
      final heardMillis = nowMillis - info.ageMillis;
      // Handed on by a device that has not missed it yet, it is no newer
      // than what this one lost it over.
      final lost = origin.lostMillis;
      back = lost != null && heardMillis >= lost;
      if (back) origin.lostMillis = null;
      if (via != info.origin && origin.lostMillis == null) origin.relayedMillis = max(origin.relayedMillis ?? 0, heardMillis);
    }
    if (info.seq == last) return back ? PeerNews.back : PeerNews.stale;
    origin.groups = info.groups;
    if (info.message.type == PeerMessageType.gone) {
      origin
        ..floor = info.seq
        ..relayedMillis = null
        ..lostMillis = null;
      origin.held.clear();
      origin.seen.clear();
    } else {
      origin.seen[key] = info.seq;
      origin.held[key] = info;
    }
    if (back) return PeerNews.back;
    // Kept, for when the origin is back.
    if (origin.lostMillis != null && info.message.type != PeerMessageType.serialClaims) return PeerNews.stale;
    return restarted ? PeerNews.restarted : PeerNews.fresh;
  }

  /// Whether [deviceId] is heard through some other device.
  bool isRelayed(String deviceId) => _origins[deviceId]?.relayedMillis != null;

  Iterable<String> get relayed => [
    for (final MapEntry(key: id, value: origin) in _origins.entries)
      if (origin.relayedMillis != null) id,
  ];

  /// The link to [deviceId] closed with the device still here: it counts as
  /// heard until it has had time to be, through the others.
  void stillHere(String deviceId, int nowMillis) => (_origins[deviceId] ??= _Origin(0)).relayedMillis = nowMillis;

  /// This device itself was asleep, and could hear nobody: every device
  /// heard through others gets its whole time to be heard again.
  void wasAsleep(int nowMillis) => relayed.toList().forEach((id) => stillHere(id, nowMillis));

  /// The devices nothing was relayed of since [cutoffMillis], now out of
  /// reach through any other.
  List<String> expire(int cutoffMillis) {
    final silent = [
      for (final MapEntry(key: id, value: origin) in _origins.entries)
        if (origin.relayedMillis case final at? when at < cutoffMillis) id,
    ];
    for (final id in silent) {
      _origins[id]!.relayedMillis = null;
    }
    return silent;
  }

  /// [deviceId] is out of reach: nothing it said stands until it is heard
  /// again ([PeerNews.back]) but its serial claims, since its operator may be
  /// mid-contact with a number already read out (contests.md §5.8.1).
  void outOfReach(String deviceId, int nowMillis) {
    _origins[deviceId]
      ?..relayedMillis = null
      ..lostMillis = nowMillis;
  }

  /// Lets go of every origin [keep] says no longer shares a group with this
  /// device, and returns them.
  List<String> prune(bool Function(String deviceId, Set<String> groups) keep) {
    final gone = [
      for (final MapEntry(key: id, value: origin) in _origins.entries)
        // One known only by its link has said nothing to judge it by.
        if (origin.groups.isNotEmpty && !keep(id, origin.groups)) id,
    ];
    gone.forEach(_origins.remove);
    return gone;
  }

  /// Lets go of every other device, and returns them. This device's own
  /// word stays.
  List<String> clearOthers() {
    final gone = _origins.keys.toList();
    _origins.clear();
    return gone;
  }
}
