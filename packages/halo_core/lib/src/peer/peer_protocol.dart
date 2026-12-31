// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The wire format every peer transport carries (HALO-310) — LAN today, BLE
// and a server relay later. Exactly one [PeerMessage] per link message: the
// link owns framing (see [PeerLink]), so nothing here deals in byte
// boundaries or length prefixes.
//
// SECURITY, STATED PLAINLY. This protocol authenticates nothing. A peer is
// admitted on the strength of the [PeerHello.deviceId] it claims plus that
// id being in a group with this device (trust-on-first-use, `PeerGroupStore`),
// and anything on the same network segment can claim any id it has seen —
// the `PeerBeacon` broadcasts that id in the clear, so observing one to replay is
// trivial. The stakes are physical, not only data: a trusted peer can tune
// the addressee's rig ([catSet]) and key it ([keySet]), so a device that
// spoofs a confirmed id on the segment can move a real transmitter's VFO and
// put it on the air. That is an accepted v1 limit
// for a LAN of trusted devices — the operator's own, or a multi-op team's —
// NOT a design to extend to the server relay or to an untrusted network. Binding trust to a key the peer
// must prove it holds is what [peerProtocolVersion] exists to be bumped for.

import 'dart:convert';
import 'dart:typed_data';

import 'peer_book.dart';
import 'peer_screen.dart';

/// Bumped whenever a change would make a peer running an older version
/// MISREAD something this one sends. Adding a new message type does not
/// qualify — unknown types are ignored (see [PeerMessage.decode]) — but
/// changing the meaning of an existing field does.
///
/// The handshake refuses a peer whose version differs at all, rather than
/// attempting a compatibility range: the population is one operator's own
/// devices, and "refuse and say so" is a better failure than two devices
/// silently disagreeing about what a field means.
///
/// Adding a FIELD does not qualify either, for the same reason: a peer that
/// does not know `acct` reads a hello without it, which is exactly what an
/// account-less device sends, and falls back to the narrower behaviour.
///
/// v2: sessions bind to the paired DEVICE, not to one operation.
/// `hello.operationUuid` became optional, [sharing] moves an established
/// session between operations in place, and the sync messages name their
/// operation explicitly. A v1 peer would read an omitted `operationUuid` as
/// a malformed hello and an `events` batch without knowing which cursor it
/// belongs to — both are misreads of existing fields, which is exactly what
/// this constant exists to be bumped for.
///
/// v3: a remote radio is CHOSEN. [catOffer] lists what a device is willing
/// to have driven and [catStatus]/[catSet] name which radio they are about,
/// where before the pair worked it out from who happened to have a radio
/// designated. The added field is what forces the bump, against the rule
/// stated above: a v2 controller is any radio-less older build, and it
/// broadcasts `catSet` on its operator's every tune with no selection
/// behind it at all. A v3 owner reading that as a request for its `radio1`
/// would hand a transmitter to a device nobody pointed at it — the fallback
/// is wider than the new behaviour, not narrower.
///
/// v4: a shared operation crosses accounts, admitted by its member list, and
/// every change a peer passes along is held to its maker's level
/// (docs/design/shared-operations.md §6.6). An older build on the owner's
/// account takes a foreign trusted peer's records for any operation both
/// hold with no per-record check, merges them dirty and carries them up
/// through the owner's account: wider again. The same version puts a
/// shared operation's join code on the air ([PeerShare]), carries its
/// member rows ([PeerMessageType.members]), and takes a join over the link
/// ([PeerMessageType.join]).
///
/// v5: a device carries every shared operation it holds, open or not, and
/// passes on what it merged from its peers (peer-network.md §5, §5.1).
/// [sharing] lists what it carries, as much as the peer is served; a
/// session serves and takes each. A v4 device holds a change to the level of the peer that sent it,
/// not of its maker, so it would drop an editor's change a logger passed
/// on: narrower, but the room would stay split, which no fallback may do.
///
/// v6: a device links to its neighbours in each operation's ring, not to
/// every device it hears, and closes a link it dialled that the ring no
/// longer wants with a [PeerMessageType.bye] that says so ([byeRing]). A v5
/// device takes that for the device going away, and then redials it as soon
/// as it is heard again, since it dials every device: the link would never
/// stay closed.
///
/// v7: devices signed in to the same account trust each other with no
/// pairing (peer-network.md §5.2). A v6 device would still ask its operator
/// to pair with one that already trusts it, and hold back its radios and
/// unshared logs until they did.
///
/// v8: trust belongs to a group, not to a pair (peer-network.md §5.2). A
/// device is approved into a group once, through [PeerMessageType.groupOffer]
/// and [PeerMessageType.groupAsk], and the group's devices learn of it
/// through [PeerMessageType.guests]. A v7 device trusts only its pairings,
/// which v8 no longer keeps, and would ask to pair with every one.
///
/// v9: information is relayed within a group (peer-network.md §5.1), in
/// [PeerMessageType.information], and a group's devices link in a ring. A v8
/// device neither reads the envelope nor passes it on, and holds a link to
/// every other: a claim it does not see is a serial number sent twice.
const int peerProtocolVersion = 9;

/// Message types. `t` on every envelope.
abstract final class PeerMessageType {
  /// Opens the session, both directions, unprompted: version, who I am, and
  /// which operation I am sharing right now, if any.
  static const hello = 'hello';

  /// A control link's heartbeat (peer-network.md §3), taken off the link
  /// before any session sees it. Carries nothing.
  static const ping = 'ping';

  /// "I have decided you may send me data." Sent once this side finds the
  /// two devices in a group together (peer-network.md §5.2). Data only
  /// flows once BOTH sides have sent this — see `PeerSession`.
  static const trusted = 'trusted';

  /// "Join my group": the sender may approve guests into group `group`, and
  /// its operator offers the receiver a place. The receiver's operator is
  /// asked; a yes is a [groupAsk] for that group.
  static const groupOffer = 'groupOffer';

  /// "Let me join your group": the receiver's operator is asked to approve
  /// the sender, unless it offered the place itself (`group` names the
  /// group offered; absent, whichever the receiver approves into). A yes is
  /// a [guests] list naming the sender active.
  static const groupAsk = 'groupAsk';

  /// Guest list rows (`PeerGuests`) of the groups the receiver is in or on
  /// the list of. Crosses before any trust: it is how a guest learns it was
  /// approved, or removed. So it proves nothing by itself: what it says is
  /// taken as `PeerGroupStore.merge` allows, or put to the operator.
  static const guests = 'guests';

  /// Terminal: this side will not proceed, with a machine-readable reason.
  static const refuse = 'refuse';

  /// Terminal: the sender is going away on purpose — the app quitting, or
  /// peer sync switched off. Its last message on the link, so the far side
  /// can tell a departure from a lost link: nothing to report as lost, and
  /// nothing to redial until the device is heard announcing again. A build
  /// that predates it reads it as an unknown type and sees only the link
  /// close, which is what it saw before.
  ///
  /// With `reason` [PeerMessage.byeRing], the sender is staying: it closes a
  /// link it dialled that the ring no longer wants (peer-network.md §5).
  /// Nothing is reported, and the far side redials only if its own ring
  /// wants the link.
  static const bye = 'bye';

  /// "Send me your outbox after `sinceSeq`."
  static const catchUp = 'catchUp';

  /// A batch of the sender's own outbox rows.
  static const events = 'events';

  /// "I durably applied everything through `seq`."
  static const ack = 'ack';

  /// The sender's shared operation changed — to another operation, or to
  /// none — or its [PeerShare] did. What moves an ESTABLISHED session between
  /// operations without tearing it down: the pair stays connected for
  /// ephemeral traffic, and the durable sync engages only while both sides
  /// share the same one.
  static const sharing = 'sharing';

  /// A shared operation's member rows, as the wire carries them (§4.3),
  /// between devices that both have a part in it. Crosses before any
  /// confirmation (shared-operations.md §6.6), so a removal reaches a
  /// device no longer admitted to the log itself.
  static const members = 'members';

  /// A device asking to join the shared operation the receiver puts on the
  /// air, by its join code (shared-operations.md §5.3), with the call,
  /// device name and note it files the request under. Crosses before any
  /// confirmation: it is how a stranger's device asks in.
  static const join = 'join';

  /// The answer to a [join], to the device that sent it: what it is to the
  /// operation now, as LoFi's `shared_operations` entry carries it, or why
  /// the request was refused before anyone decided on it.
  static const joined = 'joined';

  /// The address book (peer-network.md §4.5): every device the sender
  /// knows, with where it reached each, as much as this receiver is told.
  /// Sent once each side has the other's hello, and again whenever it
  /// changes. Crosses before any confirmation, so what it holds for a
  /// stranger is only what a beacon puts on the air anyway.
  static const peers = 'peers';

  /// One of the ephemeral messages below, passed round a group by its
  /// devices (`PeerInformation`): which device said it, and its place among
  /// all it has said. The types that inform go only this way; those that
  /// control a device, and the ack of a [serialClaims], go bare over a
  /// direct link.
  static const information = 'info';

  /// "I am here", every few seconds, as [information]: how a device knows of
  /// one it reaches only through others. Carries the `account` the sender is
  /// signed in to, if any: its groups name the ones it is a guest of too.
  static const here = 'here';

  /// "I am going, on purpose", as [information]: what [bye] is to a linked
  /// device, for the rest of the group.
  static const gone = 'gone';

  /// Whether the sender wants its direct link to the receiver (`on`), for a
  /// radio, a screen or a claim round, or as its own ring's neighbour: while
  /// it does, the receiver keeps a link its own ring would let go.
  static const hold = 'hold';

  /// Ephemeral, latest-value-wins, never persisted (HALO-310's data-class
  /// model): the sender's current GPS fix. A missed one costs nothing — the
  /// next fix supersedes it, and a newly established session is sent a
  /// snapshot.
  static const position = 'position';

  /// Ephemeral, latest-value-wins: every radio this device is willing to
  /// have driven from elsewhere, as [PeerRadioOffer]s. Broadcast when the
  /// set changes and snapshotted to a session as it establishes, the same
  /// shape as [position] and [screenSources].
  ///
  /// An empty list is a real state and the one that MUST arrive: it is how
  /// a device says its last radio went away, and a controller that treats
  /// it as "nothing to update" keeps a departed rig in its picker.
  ///
  /// This is what an operator picks from. The `cat` capability in [hello]
  /// crosses once per session and names no radio, so it stays a hint for
  /// the Peers panel and is not what the picker reads.
  static const catOffer = 'catOffer';

  /// Ephemeral: where one of the sender's radios is sitting — frequency and
  /// mode only. Power and rig staleness do NOT cross yet, so a controller
  /// holds the last value it heard when the far rig goes away, exactly as
  /// the owner's own panel does.
  static const catStatus = 'catStatus';

  /// A request to tune one of the addressee's radios. Honored only from a
  /// trusted, established peer, and only for a radio that peer is currently
  /// offering — this is the message that makes the no-authentication
  /// posture (header above) load-bearing, and why it must never ride a
  /// transport that admits anyone but the operator's own paired devices.
  static const catSet = 'catSet';

  /// Ephemeral, latest-value-wins: what one of the sender's radios is keying
  /// right now — the keyer speed, the CW message going out, the voice memory
  /// playing or recording, and what that device calls its memories.
  ///
  /// A WHOLE snapshot every time, absences included: no message and no
  /// activity is the state a controller must be able to reach, since that is
  /// what a message ending looks like, and a reader that treated an absent
  /// field as "nothing new" would leave a finished message on the strip
  /// forever.
  static const keyStatus = 'keyStatus';

  /// A request to key one of the addressee's radios — a message, a memory, a
  /// speed, or a stop. Gated exactly as [catSet] is: trusted, established,
  /// and a radio the addressee currently offers. It puts RF on the air from
  /// somebody else's transmitter, which is the same standing the header's
  /// security note gives a tune, and for the same reason must never ride a
  /// transport admitting anything but the operator's own paired devices.
  static const keySet = 'keySet';

  /// Ephemeral, latest-value-wins: every screen, application and window this
  /// device is currently willing to show (HALO-369). Broadcast when the set
  /// changes and snapshotted to a session as it establishes, the same shape
  /// as [position] — a viewer that missed one is corrected by the next.
  ///
  /// An empty list is a real state and the one that MUST arrive: it is how
  /// a device says it has stopped sharing, and a viewer that treats it as
  /// "nothing to update" keeps offering sources that are gone.
  static const screenSources = 'screenSources';

  /// A viewer asking for one source, at a size and rate of its choosing.
  static const screenSubscribe = 'screenSubscribe';

  /// A viewer letting go of one source. Not required for correctness — the
  /// media link closing says the same thing — but it lets the producer stop
  /// capturing on the pane being closed rather than on a socket timeout.
  static const screenUnsubscribe = 'screenUnsubscribe';

  /// The producer accepting a [screenSubscribe]: where to collect the
  /// frames, and the one-time ticket that admits the media link.
  static const screenGrant = 'screenGrant';

  /// The producer declining, with a reason the viewer can show. A pane that
  /// says why it is empty is the whole point of sending this rather than
  /// letting the request go unanswered.
  static const screenRefuse = 'screenRefuse';

  /// "Send me one still of this source, so I can show the operator what
  /// they would be picking." Answered with [screenThumb].
  ///
  /// On demand and one at a time rather than carried on the offer: a picture
  /// per source would put tens of kilobytes each into a message that is
  /// broadcast whenever anything changes, for sources nobody is looking at.
  static const screenThumbRequest = 'screenThumbRequest';

  /// One still, base64 in JSON — the picker shows a handful on demand, which
  /// is not the traffic the binary media link exists for. An answer with no
  /// image is a real answer: the source has gone, or is not offered.
  static const screenThumb = 'screenThumb';

  /// Ephemeral, latest-value-wins: the contact the sender is composing right
  /// now, so every operating position sharing an operation can be seen at
  /// once. Never persisted and never logged — this is the QSO BEFORE it is a
  /// QSO, and the durable path for a logged one is the outbox, not this.
  ///
  /// A draft with no callsign is a real state and must arrive: it is how a
  /// position says it has just logged or wiped, and a viewer that treats it
  /// as "nothing to update" leaves the last contact on screen indefinitely.
  static const qsoDraft = 'qsoDraft';

  /// Ephemeral, latest-value-wins: the contest serial numbers the sender is
  /// holding for the contact it is composing, one per sequence label, so no
  /// other position hands out the same number (docs/design/contests.md
  /// §5.8.1). Carries the sender's WHOLE current claim set every time, so a
  /// missed message costs nothing. With `ack` set it also acknowledges the
  /// peer's claim round of that sequence number — the only reply a claimant
  /// waits for before showing the operator a number.
  static const serialClaims = 'serialClaims';
}

/// Why a session was refused. On the wire so the far side can SAY why to its
/// own operator — a peer that silently disappears is indistinguishable from
/// one that was never there.
abstract final class PeerRefusal {
  static const protocolVersion = 'protocolVersion';
  static const sameDevice = 'sameDevice';
  static const notTrusted = 'notTrusted';
}

/// One decoded envelope. Deliberately a thin typed view over a JSON map
/// rather than a sealed hierarchy, matching how the rest of the core treats
/// QSON and sync payloads: the map IS the record, the class just gives
/// callers a safe way in.
class PeerMessage {
  final String type;
  final Map<String, dynamic> fields;

  const PeerMessage(this.type, [this.fields = const {}]);

  List<int> encode() => utf8.encode(jsonEncode({'t': type, ...fields}));

  /// Returns null for anything this build cannot act on — malformed bytes,
  /// non-JSON, a JSON value that isn't an object, or a missing/blank type.
  /// A null is always ignorable: the caller drops the message rather than
  /// tearing the session down, so one corrupt frame (or a newer peer's
  /// unknown message type) never costs a working link.
  static PeerMessage? decode(List<int> bytes) {
    final Object? decoded;
    try {
      decoded = jsonDecode(utf8.decode(bytes));
    } catch (_) {
      return null;
    }
    if (decoded is! Map) return null;
    final fields = decoded.cast<String, dynamic>();
    final type = fields.remove('t');
    if (type is! String || type.isEmpty) return null;
    return PeerMessage(type, fields);
  }

  static PeerMessage hello({
    required String deviceId,
    required String deviceName,
    String? operationUuid,
    String? accountTag,
    String? deviceTag,
    String? call,
    PeerShare? share,
    List<String> capabilities = const [],
    int? linkPort,
  }) => PeerMessage(PeerMessageType.hello, {
    'v': peerProtocolVersion,
    'deviceId': deviceId,
    'deviceName': deviceName,
    'port': ?linkPort,
    'operationUuid': ?operationUuid,
    'acct': ?accountTag,
    'dev': ?deviceTag,
    'call': ?call,
    'share': ?share?.toJson(),
    if (capabilities.isNotEmpty) 'caps': capabilities,
  });

  static PeerMessage peers(List<PeerBookEntry> entries) => PeerMessage(PeerMessageType.peers, {
    'devices': [for (final entry in entries) entry.toJson()],
  });

  /// [operationUuid] is the operation open now, null for none — a real
  /// state, not an error. [carries] is every operation the device carries
  /// that it serves this peer (peer-network.md §5). Never in the `hello`,
  /// which crosses before anything says what the peer may be told.
  static PeerMessage sharing(String? operationUuid, {PeerShare? share, Set<String> carries = const {}}) =>
      PeerMessage(PeerMessageType.sharing, {'operationUuid': ?operationUuid, if (carries.isNotEmpty) 'carries': carries.toList(), 'share': ?share?.toJson()});

  /// The member rows of operation [operationUuid], with the account it is
  /// shared from and its title: how a replacement for the owner's lost
  /// device, holding neither, knows the operation is its own to recover
  /// (shared-operations.md §6.6).
  static PeerMessage members(String operationUuid, List<Map<String, dynamic>> rows, {String? ownerTag, String? title}) =>
      PeerMessage(PeerMessageType.members, {'operationUuid': operationUuid, 'rows': rows, 'ownerTag': ?ownerTag, 'title': ?title});

  static PeerMessage join({required String code, String? call, required String deviceName, String? note}) =>
      PeerMessage(PeerMessageType.join, {'code': code, 'call': ?call, 'deviceName': deviceName, 'note': ?note});

  /// An admitted or filed request: [entry] is `{operation, member}`, the
  /// shape LoFi's `join` answers with (§4.4), and [rows] the member rows
  /// the joining device needs to know the answering device by, read as a
  /// [members] message's ([memberRows]).
  static PeerMessage joinedAs(Map<String, dynamic> entry, {List<Map<String, dynamic>> rows = const []}) =>
      PeerMessage(PeerMessageType.joined, {'shared_operation': entry, if (rows.isNotEmpty) 'rows': rows});

  /// A request refused before any decision, with LoFi's refusal codes
  /// (`unknown_code`, `removed`, `rate_limited`, `own_operation`,
  /// `no_account`) and, when rate-limited, how many seconds to wait.
  static PeerMessage joinRefused(String code, {int? retryAfter}) => PeerMessage(PeerMessageType.joined, {'code': code, 'retryAfter': ?retryAfter});

  /// The member rows a `members` message carries; unreadable entries left out.
  List<Map<String, dynamic>> get memberRows => [
    for (final row in (fields['rows'] is List ? fields['rows'] as List : const []))
      if (row is Map) row.cast<String, dynamic>(),
  ];

  /// The account a `members` message says its operation is shared from.
  String? get membersOwnerTag => fields['ownerTag'] is String && (fields['ownerTag'] as String).isNotEmpty ? fields['ownerTag'] as String : null;

  /// The title a `members` message gives its operation.
  String? get membersTitle => fields['title'] is String && (fields['title'] as String).isNotEmpty ? fields['title'] as String : null;

  /// The [PeerShare] a `hello` or `sharing` message carries, or null.
  PeerShare? get share => PeerShare.fromJson(fields['share']);

  static PeerMessage trusted() => const PeerMessage(PeerMessageType.trusted);

  static PeerMessage groupOffer(String groupId) => PeerMessage(PeerMessageType.groupOffer, {'group': groupId});

  static PeerMessage groupAsk({String? groupId}) => PeerMessage(PeerMessageType.groupAsk, {'group': ?groupId});

  static PeerMessage guests(List<Map<String, dynamic>> rows) => PeerMessage(PeerMessageType.guests, {'rows': rows});

  /// The group a [groupOffer] or [groupAsk] names, or null.
  String? get groupId => fields['group'] is String && (fields['group'] as String).isNotEmpty ? fields['group'] as String : null;

  static PeerMessage refuse(String reason) => PeerMessage(PeerMessageType.refuse, {'reason': reason});

  static PeerMessage bye({String? reason}) => PeerMessage(PeerMessageType.bye, {'reason': ?reason});

  /// The `bye` reason of a link closed because the ring no longer wants it.
  static const byeRing = 'ring';

  /// The sync messages each name their operation. A session outlives any one
  /// operation now, so "the shared operation" is a moving target: a batch
  /// still in flight when [sharing] moves the session must land against the
  /// cursor it was requested for, never whichever operation is current by
  /// the time it arrives.
  static PeerMessage catchUp(String operationUuid, int sinceSeq, {bool whole = false}) =>
      PeerMessage(PeerMessageType.catchUp, {'operationUuid': operationUuid, 'sinceSeq': sinceSeq, if (whole) 'whole': true});

  /// [events] entries are `{seq, kind, data}` — `kind` naming which
  /// repository's `mergeFromPeer` applies `data`, exactly as `PeerEvents`
  /// stores them.
  static PeerMessage eventsBatch(String operationUuid, List<Map<String, dynamic>> events, {required bool hasMore, bool handOff = false}) =>
      PeerMessage(PeerMessageType.events, {'operationUuid': operationUuid, 'events': events, 'hasMore': hasMore, if (handOff) 'handOff': true});

  static PeerMessage ack(String operationUuid, int seq, {bool handOff = false}) =>
      PeerMessage(PeerMessageType.ack, {'operationUuid': operationUuid, 'seq': seq, if (handOff) 'handOff': true});

  static PeerMessage here({String? accountTag}) => PeerMessage(PeerMessageType.here, {'account': ?accountTag});

  static PeerMessage gone() => const PeerMessage(PeerMessageType.gone);

  static PeerMessage hold({required bool on}) => PeerMessage(PeerMessageType.hold, {'on': on});

  /// The `account` of a [PeerMessageType.here], null when it names none.
  String? get hereAccount => switch (fields['account']) {
    final String tag when tag.isNotEmpty => tag,
    _ => null,
  };

  /// The `on` of a [PeerMessageType.hold].
  bool get holds => fields['on'] == true;

  static PeerMessage position({required double latitude, required double longitude, double? accuracyMeters, required int atMillis}) =>
      PeerMessage(PeerMessageType.position, {'lat': latitude, 'lon': longitude, 'acc': ?accuracyMeters, 'at': atMillis});

  /// Null unless this is a well-formed [PeerMessageType.position].
  PeerPositionPayload? get positionOrNull {
    if (type != PeerMessageType.position) return null;
    final lat = (fields['lat'] as num?)?.toDouble();
    final lon = (fields['lon'] as num?)?.toDouble();
    final at = (fields['at'] as num?)?.toInt();
    if (lat == null || lon == null || at == null) return null;
    if (lat < -90 || lat > 90 || lon < -180 || lon > 180) return null;
    return PeerPositionPayload(latitude: lat, longitude: lon, accuracyMeters: (fields['acc'] as num?)?.toDouble(), atMillis: at);
  }

  /// The contact this device is composing. [qso] is sent as-is apart from
  /// `lookups`, which is dropped: it is the bulky raw evidence behind
  /// `their.guess`, nothing on the receiving end reads it, and it would ride
  /// the wire on every keystroke that changed anything.
  /// [left] says this device has stopped being a position in [operationUuid]
  /// — the operator closed it. Distinct from a draft with an empty callsign,
  /// which means they just logged or wiped and are still sitting there: one
  /// removes the block, the other keeps it and empties it.
  static PeerMessage qsoDraft({
    required Map<String, dynamic> qso,
    required String operationUuid,
    List<PeerDraftFieldPayload> fields = const [],
    String position = '',
    String operatorCall = '',
    bool left = false,
  }) {
    final their = qso['their'];
    return PeerMessage(PeerMessageType.qsoDraft, {
      'qso': {
        ...qso,
        if (their is Map) 'their': {...their}..remove('lookups'),
      },
      'opUuid': operationUuid,
      if (left) 'left': true,
      'fields': [for (final field in fields) field.toJson()],
      if (position.isNotEmpty) 'pos': position,
      if (operatorCall.isNotEmpty) 'oper': operatorCall,
    });
  }

  /// Null unless this is a well-formed [PeerMessageType.qsoDraft].
  ///
  /// A draft carrying no callsign is well-formed — that is how a position
  /// says it just logged or wiped (see [PeerMessageType.qsoDraft]) — so the
  /// only thing rejected here is a `qso` that is not an object at all.
  PeerQsoDraftPayload? get qsoDraftOrNull {
    if (type != PeerMessageType.qsoDraft) return null;
    final qso = fields['qso'];
    final operationUuid = fields['opUuid'];
    // A draft that names no operation is refused rather than shown against
    // whatever the reader happens to have open: the two devices may well be
    // in different operations, and a contact attributed to the wrong one is
    // worse than a block that never appears.
    if (qso is! Map || operationUuid is! String || operationUuid.isEmpty) return null;
    final row = fields['fields'];
    return PeerQsoDraftPayload(
      qso: qso.cast<String, dynamic>(),
      operationUuid: operationUuid,
      // Malformed entries are dropped one at a time rather than costing the
      // draft: this list crossed a network from a build whose row may hold
      // controls this one has never heard of, and a block missing one field
      // still says what the position is working.
      fields: row is List ? [for (final raw in row) ?PeerDraftFieldPayload.from(raw)] : const [],
      position: fields['pos'] is String ? fields['pos'] as String : '',
      operatorCall: fields['oper'] is String ? fields['oper'] as String : '',
      left: fields['left'] == true,
    );
  }

  /// See [PeerMessageType.serialClaims]. [seq] numbers the sender's claim
  /// rounds; [ack] names the receiver's round being acknowledged, if any.
  static PeerMessage serialClaims({
    required String operationUuid,
    required int seq,
    required List<PeerSerialClaim> claims,
    Iterable<String> labels = const [],
    int? ack,
  }) => PeerMessage(PeerMessageType.serialClaims, {
    'opUuid': operationUuid,
    'seq': seq,
    'claims': [for (final claim in claims) claim.toJson()],
    if (labels.isNotEmpty) 'labels': labels.toList(),
    'ack': ?ack,
  });

  /// Null unless this is a well-formed [PeerMessageType.serialClaims]. An
  /// empty claim set is well-formed — it is how a position says it holds
  /// nothing any more.
  PeerSerialClaimsPayload? get serialClaimsOrNull {
    if (type != PeerMessageType.serialClaims) return null;
    final operationUuid = fields['opUuid'];
    final seq = fields['seq'];
    if (operationUuid is! String || operationUuid.isEmpty || seq is! int) return null;
    final raw = fields['claims'];
    final ack = fields['ack'];
    final labels = fields['labels'];
    return PeerSerialClaimsPayload(
      operationUuid: operationUuid,
      seq: seq,
      claims: raw is List ? [for (final entry in raw) ?PeerSerialClaim.from(entry)] : const [],
      labels: labels is List ? labels.whereType<String>().toSet() : const {},
      ack: ack is int ? ack : null,
    );
  }

  static PeerMessage catOffer(List<PeerRadioOffer> radios) => PeerMessage(PeerMessageType.catOffer, {
    'radios': [for (final r in radios) r.toJson()],
  });

  /// Null unless this is a [PeerMessageType.catOffer]. An EMPTY list is a
  /// valid answer and must be distinguishable from "not that message" —
  /// see [PeerMessageType.catOffer].
  List<PeerRadioOffer>? get catOffersOrNull {
    if (type != PeerMessageType.catOffer) return null;
    final raw = fields['radios'];
    if (raw is! List) return const [];
    return [for (final entry in raw) ?PeerRadioOffer.from(entry)];
  }

  static PeerMessage catStatus({required String radioId, double? freqKHz, String? mode}) =>
      PeerMessage(PeerMessageType.catStatus, {'radioId': radioId, 'freqKHz': ?freqKHz, 'mode': ?mode});

  static PeerMessage catSet({required String radioId, double? freqKHz, String? mode}) =>
      PeerMessage(PeerMessageType.catSet, {'radioId': radioId, 'freqKHz': ?freqKHz, 'mode': ?mode});

  /// Null unless this is a well-formed [PeerMessageType.catStatus] or
  /// [PeerMessageType.catSet] — one reader for both, since they carry the
  /// same VFO shape and differ only in direction.
  ///
  /// A message naming no radio is malformed, not a message about "the"
  /// radio. Both sides of a v3 pair always name one, so the only sender
  /// that omits it is one this build must not act for at all.
  PeerVfoPayload? get vfoOrNull {
    if (type != PeerMessageType.catStatus && type != PeerMessageType.catSet) return null;
    final radioId = fields['radioId'];
    if (radioId is! String || radioId.isEmpty) return null;
    final freqKHz = (fields['freqKHz'] as num?)?.toDouble();
    final mode = fields['mode'];
    if (freqKHz == null && mode is! String) return null;
    if (freqKHz != null && (freqKHz <= 0 || !freqKHz.isFinite)) return null;
    return PeerVfoPayload(radioId: radioId, freqKHz: freqKHz, mode: mode is String && mode.isNotEmpty ? mode : null);
  }

  static PeerMessage keyStatus(PeerKeyStatusPayload status) => PeerMessage(PeerMessageType.keyStatus, status.toJson());

  /// Null unless this is a well-formed [PeerMessageType.keyStatus]. An
  /// otherwise EMPTY status — no speed, no message, no memory — is the one
  /// that matters most: it is how a radio says it has stopped keying.
  PeerKeyStatusPayload? get keyStatusOrNull {
    if (type != PeerMessageType.keyStatus) return null;
    return PeerKeyStatusPayload.from(fields);
  }

  static PeerMessage keySet(PeerKeyRequestPayload request) => PeerMessage(PeerMessageType.keySet, request.toJson());

  /// Null unless this is a [PeerMessageType.keySet] naming a radio and an
  /// operation this build knows, with what that operation needs. A request
  /// this side cannot read is dropped rather than guessed at: every guess
  /// here ends with a transmitter doing something nobody asked for.
  PeerKeyRequestPayload? get keyRequestOrNull {
    if (type != PeerMessageType.keySet) return null;
    return PeerKeyRequestPayload.from(fields);
  }

  static PeerMessage screenSources(List<PeerScreenSource> sources) => PeerMessage(PeerMessageType.screenSources, {
    'sources': [for (final s in sources) s.toJson()],
  });

  static PeerMessage screenSubscribe(PeerScreenSubscription request) => PeerMessage(PeerMessageType.screenSubscribe, request.toJson());

  static PeerMessage screenUnsubscribe(String sourceId) => PeerMessage(PeerMessageType.screenUnsubscribe, {'id': sourceId});

  static PeerMessage screenGrant(PeerScreenGrant grant) => PeerMessage(PeerMessageType.screenGrant, grant.toJson());

  static PeerMessage screenRefuse(String sourceId, String reason) => PeerMessage(PeerMessageType.screenRefuse, {'id': sourceId, 'reason': reason});

  static PeerMessage screenThumbRequest(String sourceId) => PeerMessage(PeerMessageType.screenThumbRequest, {'id': sourceId});

  /// [image] null means "nothing to show" — see [PeerMessageType.screenThumb].
  static PeerMessage screenThumb(String sourceId, List<int>? image) =>
      PeerMessage(PeerMessageType.screenThumb, {'id': sourceId, if (image != null && image.isNotEmpty) 'jpeg': base64Encode(image)});

  /// The still a [PeerMessageType.screenThumb] carries, or null when it
  /// carries none — which is a real answer, not a malformed message.
  Uint8List? get screenThumbOrNull {
    if (type != PeerMessageType.screenThumb) return null;
    final encoded = fields['jpeg'];
    if (encoded is! String || encoded.isEmpty) return null;
    try {
      return base64Decode(encoded);
    } catch (_) {
      return null;
    }
  }

  /// Null unless this is a [PeerMessageType.screenSources]. An EMPTY list is
  /// a valid answer and must be distinguishable from "not that message" —
  /// which is why this returns null rather than a bare list for the latter.
  List<PeerScreenSource>? get screenSourcesOrNull {
    if (type != PeerMessageType.screenSources) return null;
    final raw = fields['sources'];
    if (raw is! List) return const [];
    return [for (final entry in raw) ?PeerScreenSource.from(entry)];
  }

  /// Null unless this is a well-formed [PeerMessageType.screenSubscribe].
  PeerScreenSubscription? get screenSubscriptionOrNull => type == PeerMessageType.screenSubscribe ? PeerScreenSubscription.from(fields) : null;

  /// Null unless this is a well-formed [PeerMessageType.screenGrant].
  PeerScreenGrant? get screenGrantOrNull => type == PeerMessageType.screenGrant ? PeerScreenGrant.from(fields) : null;

  /// The source a [PeerMessageType.screenUnsubscribe] or
  /// [PeerMessageType.screenRefuse] names.
  String? get screenSourceId {
    final value = fields['id'];
    return value is String && value.isNotEmpty ? value : null;
  }

  int? get intSeq => (fields['seq'] as num?)?.toInt();
  int? get intSinceSeq => (fields['sinceSeq'] as num?)?.toInt();
  bool get hasMore => fields['hasMore'] == true;

  /// A `catchUp` asks for the whole log even of a device that is out of the
  /// operation, to recover it.
  bool get whole => fields['whole'] == true;

  /// An `events` batch holds only the contacts LoFi lacks, from a device out
  /// of the operation, and moves no cursor. Its `ack` says so back.
  bool get handOff => fields['handOff'] == true;
  String? get reason => fields['reason'] as String?;

  /// Null both when absent and when blank: an empty operation uuid means
  /// nothing anywhere else in the app, so it must not mean something here.
  String? get operationUuid {
    final value = fields['operationUuid'];
    return value is String && value.isNotEmpty ? value : null;
  }

  /// The operations a `sharing` names as carried, blanks and
  /// anything not a string dropped, cut at [maxCarried].
  Set<String> get carries {
    final raw = fields['carries'];
    if (raw is! List) return const {};
    return raw.whereType<String>().where((uuid) => uuid.isNotEmpty).take(maxCarried).toSet();
  }

  /// More operations than one device carries in the field, by far: what
  /// bounds the work a peer's declaration costs.
  static const maxCarried = 256;

  /// The `events` payload, with anything malformed dropped rather than
  /// throwing — a peer that sends one unreadable entry should cost that
  /// entry, not the batch.
  List<PeerEventPayload> get events {
    final raw = fields['events'];
    if (raw is! List) return const [];
    return [for (final entry in raw) ?PeerEventPayload.from(entry)];
  }

  /// The entries of a [PeerMessageType.peers], with anything malformed
  /// dropped and the list cut at [PeerBookEntry.maxEntries].
  List<PeerBookEntry> get bookEntries {
    final raw = fields['devices'];
    if (raw is! List) return const [];
    return raw.map(PeerBookEntry.fromJson).nonNulls.take(PeerBookEntry.maxEntries).toList();
  }

  /// Null unless this is a well-formed [PeerMessageType.hello].
  PeerHello? get helloOrNull {
    if (type != PeerMessageType.hello) return null;
    final version = (fields['v'] as num?)?.toInt();
    final deviceId = fields['deviceId'];
    if (version == null || deviceId is! String || deviceId.isEmpty) return null;
    final caps = fields['caps'];
    final accountTag = fields['acct'];
    final deviceTag = fields['dev'];
    final call = fields['call'];
    final port = fields['port'];
    return PeerHello(
      protocolVersion: version,
      deviceId: deviceId,
      deviceName: (fields['deviceName'] as String?) ?? '',
      operationUuid: operationUuid,
      // Blank is absent: an empty tag must never compare equal to another
      // empty one, or two account-less devices would read as one account.
      accountTag: accountTag is String && accountTag.isNotEmpty ? accountTag : null,
      deviceTag: deviceTag is String && deviceTag.isNotEmpty ? deviceTag : null,
      call: call is String && call.isNotEmpty ? call : null,
      share: share,
      capabilities: caps is List ? caps.whereType<String>().toList() : const [],
      linkPort: port is int && port > 0 && port <= 65535 ? port : null,
    );
  }
}

/// A shared operation's join code on the air (docs/design/shared-operations.md
/// §5.2): what a nearby device needs to ask to join it. Sent only by the
/// owner's or a manager's device, and only for the operation it has open.
/// [operationUuid], [title] and [call] are for the list a joining device
/// shows; joining uses only [code].
///
/// It holds nothing a LAN beacon does not already put on the air, which is
/// why it crosses before any device confirmation.
class PeerShare {
  const PeerShare({required this.operationUuid, required this.code, this.title, this.call});

  final String operationUuid;
  final String code;
  final String? title;

  /// The owner's call.
  final String? call;

  Map<String, dynamic> toJson() => {'op': operationUuid, 'code': code, 'title': ?title, 'call': ?call};

  /// Null for anything that does not name an operation and a code.
  static PeerShare? fromJson(Object? json) {
    if (json is! Map) return null;
    final (op, code, title, call) = (json['op'], json['code'], json['title'], json['call']);
    if (op is! String || op.isEmpty || code is! String || code.isEmpty) return null;
    return PeerShare(
      operationUuid: op,
      code: code,
      title: title is String && title.isNotEmpty ? title : null,
      call: call is String && call.isNotEmpty ? call : null,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is PeerShare && other.operationUuid == operationUuid && other.code == code && other.title == title && other.call == call;

  @override
  int get hashCode => Object.hash(operationUuid, code, title, call);
}

class PeerHello {
  final int protocolVersion;
  final String deviceId;

  /// Self-asserted, for display only — never key anything off this.
  final String deviceName;

  /// What the peer was sharing when it said hello — its CURRENT sharing
  /// arrives via [PeerMessageType.sharing] and lives on the session, so
  /// nothing but the session's own bookkeeping should read this. Null when
  /// it had nothing open.
  final String? operationUuid;

  /// An opaque, stable stand-in for the cloud account this device is signed
  /// in to, or null when it is signed in to none. Only ever COMPARED, never
  /// resolved back to an account: the app layer decides what it is derived
  /// from, and the hello crosses before trust, so it must not carry anything
  /// worth reading off the wire.
  ///
  /// Null never matches null. Two devices with no account cannot show they
  /// belong to one operator, and treating them as if they had would let any
  /// account-less pair share everything.
  final String? accountTag;

  /// The device tag of the account client this device is (shared-operations.md
  /// §1), or null when signed in to none: what a shared operation's member
  /// list names it by. Its own word, like [accountTag].
  final String? deviceTag;

  /// The callsign of the device's current profile, its own word, for
  /// showing.
  final String? call;

  /// The join code of the operation it had open when it said hello, if it
  /// put one on the air. Its current one arrives with `sharing` and lives
  /// on the session (`PeerSession.peerShare`).
  final PeerShare? share;

  /// Self-declared feature offers (`gps`, `cat`) — what the Peers panel
  /// shows and the CAT picker keys off. Advisory: honoring a capability is
  /// still gated on trust, never on this list.
  final List<String> capabilities;

  /// The port the device's link server listens on, or null when it has
  /// none: what lets a device met over BLE, or over a link it did not dial,
  /// dial back (peer-network.md §4.1). A build that predates the field
  /// sends none.
  final int? linkPort;

  const PeerHello({
    required this.protocolVersion,
    required this.deviceId,
    required this.deviceName,
    this.operationUuid,
    this.accountTag,
    this.deviceTag,
    this.call,
    this.share,
    this.capabilities = const [],
    this.linkPort,
  });

  /// Whether [other] is signed in to the same account as this device. False
  /// whenever either side has none — see [accountTag].
  bool sameAccountAs(String? localAccountTag) => localAccountTag != null && localAccountTag.isNotEmpty && localAccountTag == accountTag;
}

/// A peer's GPS fix. [atMillis] is the SENDER's real wall clock at the fix —
/// display it as an age with the usual cross-device-skew salt, never compare
/// it against the local clock for anything load-bearing.
class PeerPositionPayload {
  final double latitude;
  final double longitude;
  final double? accuracyMeters;
  final int atMillis;

  const PeerPositionPayload({required this.latitude, required this.longitude, this.accuracyMeters, required this.atMillis});
}

/// What one operating position is composing, as its peers see it.
///
/// [qso] is the draft in the app's usual QSON shape, so a reader pulls
/// `their.call`, `our.sent` and the rest out of it exactly as it would from a
/// logged contact — and reads a lookup's answer from `their.guess` by the
/// same `AnnotatedCallInfo` convention the logging panel itself follows.
///
/// [fields] is the sender's main logging row, in the order THEIR operator
/// sees it — labels included, so a contest exchange this reader's own build
/// would not know how to name still renders under the name its extension gave
/// it. It also carries the one distinction the draft cannot: a report the
/// operator left alone arrives with an empty value and its placeholder as the
/// hint, where the draft has already folded the placeholder in and a default
/// `59` is indistinguishable from a typed one.
///
/// [position] is the sender's multi-station number (`localData
/// ['multiIdentifier']`), empty when it has none, and [operatorCall] is who is
/// at that device's key. Both are device-local, which is precisely why they
/// travel: no amount of reading the shared operation would recover them.
///
/// [operationUuid] is the operation the draft belongs to, and the reason a
/// reader can trust what it shows. A session outlives an operation change on
/// either side, so without it a peer that switched operations would leave its
/// last contact sitting in a panel that means something else entirely.
class PeerQsoDraftPayload {
  final Map<String, dynamic> qso;
  final String operationUuid;
  final List<PeerDraftFieldPayload> fields;
  final String position;
  final String operatorCall;

  /// The sender has left this operation and is no longer a position in it —
  /// its block goes, rather than going blank. See [PeerMessage.qsoDraft].
  final bool left;

  const PeerQsoDraftPayload({
    required this.qso,
    required this.operationUuid,
    this.fields = const [],
    this.position = '',
    this.operatorCall = '',
    this.left = false,
  });
}

/// One serial number a position is holding (docs/design/contests.md §5.8.1).
///
/// [label] is the sequence's resolved label — the binding key plus any
/// band/mode scope, exactly as `SequenceRequest.label` spells it — so two
/// devices agree on which numbers compete without either knowing the
/// contest. [conflicted] says the holder KEPT this number after losing a
/// tie-break, because the operator may already have sent it; the winner
/// marks its own QSO on seeing it, so both records carry the alert.
/// [committed] says the number is already in the holder's log — it stands
/// against any claimant, whatever the tie-break would have said.
class PeerSerialClaim {
  final String label;
  final int number;
  final bool conflicted;
  final bool committed;

  const PeerSerialClaim({required this.label, required this.number, this.conflicted = false, this.committed = false});

  Map<String, dynamic> toJson() => {'l': label, 'n': number, if (conflicted) 'c': true, if (committed) 'k': true};

  static PeerSerialClaim? from(Object? raw) {
    if (raw is! Map) return null;
    final label = raw['l'];
    final number = raw['n'];
    if (label is! String || label.isEmpty || number is! int) return null;
    return PeerSerialClaim(label: label, number: number, conflicted: raw['c'] == true, committed: raw['k'] == true);
  }

  @override
  bool operator ==(Object other) =>
      other is PeerSerialClaim && other.label == label && other.number == number && other.conflicted == conflicted && other.committed == committed;

  @override
  int get hashCode => Object.hash(label, number, conflicted, committed);

  @override
  String toString() => 'PeerSerialClaim($label #$number${conflicted ? ' conflicted' : ''}${committed ? ' committed' : ''})';
}

/// See [PeerMessageType.serialClaims].
class PeerSerialClaimsPayload {
  final String operationUuid;
  final int seq;
  final List<PeerSerialClaim> claims;

  /// The labels the sender competes on in this operation, held numbers or
  /// not (docs/design/contests.md §5.8.1).
  final Set<String> labels;
  final int? ack;

  const PeerSerialClaimsPayload({required this.operationUuid, required this.seq, required this.claims, this.labels = const {}, this.ack});
}

/// One control from the sender's main logging row.
///
/// [value] is what the operator typed, [hint] the suggestion standing in while
/// they have not — a lookup's answer for a grid or state, an extension's
/// placeholder for an exchange, the report the app would send. A reader draws
/// a value as the operator's own and a hint as the app's, which is the whole
/// reason both travel rather than one resolved string.
class PeerDraftFieldPayload {
  final String key;
  final String label;
  final String value;
  final String? hint;

  const PeerDraftFieldPayload({required this.key, this.label = '', this.value = '', this.hint});

  Map<String, dynamic> toJson() => {
    'k': key,
    if (label.isNotEmpty) 'l': label,
    if (value.isNotEmpty) 'v': value,
    if (hint != null && hint!.isNotEmpty) 'h': hint,
  };

  /// Null for anything without a key — a control nothing can be said about,
  /// which is not worth a slot in somebody's row.
  static PeerDraftFieldPayload? from(Object? raw) {
    if (raw is! Map) return null;
    final key = raw['k'];
    if (key is! String || key.isEmpty) return null;
    return PeerDraftFieldPayload(
      key: key,
      label: raw['l'] is String ? raw['l'] as String : '',
      value: raw['v'] is String ? raw['v'] as String : '',
      hint: raw['h'] is String ? raw['h'] as String : null,
    );
  }
}

/// A VFO on the wire — a radio owner's report (`catStatus`) or a
/// controller's request (`catSet`). Frequencies are kHz with decimals, the
/// app-wide convention past the driver boundary (docs/design/cat.md), and
/// [mode] is already concrete: SSB is resolved to USB/LSB before anything
/// reaches a radio, so nothing here re-litigates it.
class PeerVfoPayload {
  /// Which of the sender's (for a report) or the addressee's (for a request)
  /// radios this is about — a [PeerRadioOffer.id].
  final String radioId;
  final double? freqKHz;
  final String? mode;

  const PeerVfoPayload({required this.radioId, this.freqKHz, this.mode});
}

/// One radio a peer is willing to have driven.
///
/// [id] is the offering device's own node uuid, and a controller stores it
/// alongside that device's id. Its stability across the owner restarting is
/// what makes a remembered selection re-engage by itself; an id that no
/// longer appears in the current offer is "that radio went away", never an
/// error.
class PeerRadioOffer {
  final String id;
  final String name;

  /// Whether asking this device to key a message on that radio reaches a
  /// keyer at all — the offerer's key in use answering for it, not a fact
  /// about the radio's own CAT: a station keying through a WinKeyer offers
  /// its radio as keyable, and one whose key in use is None does not.
  final bool keysCw;

  /// How many voice memories that radio has, zero for a rig with none.
  /// Unlike [keysCw] this IS a fact about the radio: the audio is in it.
  final int voiceMemories;

  /// Whether a memory can be recorded over the link — the far radio's CAT
  /// answering, since most of these lines record from the front panel only.
  final bool recordsVoice;

  const PeerRadioOffer({required this.id, required this.name, this.keysCw = false, this.voiceMemories = 0, this.recordsVoice = false});

  /// Every keying field is omitted when it says no, so an offer from a
  /// station that keys nothing is byte-for-byte what a build without any of
  /// this sends — and reads the same on both.
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    if (keysCw) 'cw': true,
    if (voiceMemories > 0) 'voice': voiceMemories,
    if (recordsVoice) 'rec': true,
  };

  /// Null for anything malformed, so one bad entry costs that entry rather
  /// than the peer's whole offer. The keying fields absent read as "keys
  /// nothing", which is exactly what an older peer's offer means.
  static PeerRadioOffer? from(Object? raw) {
    if (raw is! Map) return null;
    final id = raw['id'];
    if (id is! String || id.isEmpty) return null;
    final name = raw['name'];
    final memories = (raw['voice'] as num?)?.toInt() ?? 0;
    return PeerRadioOffer(
      id: id,
      name: name is String && name.isNotEmpty ? name : id,
      keysCw: raw['cw'] == true,
      voiceMemories: memories > 0 ? memories : 0,
      recordsVoice: raw['rec'] == true,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is PeerRadioOffer &&
      other.id == id &&
      other.name == name &&
      other.keysCw == keysCw &&
      other.voiceMemories == voiceMemories &&
      other.recordsVoice == recordsVoice;

  @override
  int get hashCode => Object.hash(id, name, keysCw, voiceMemories, recordsVoice);
}

/// What one of a peer's radios is keying right now (`keyStatus`), whole.
///
/// Every field is optional and each absence is a STATE: no [cw] is no message
/// going out, no [voice] is nothing playing or recording. A reader applies
/// all of it or none of it — treating an absent field as "unchanged" leaves a
/// message that ended on the far strip until the next one starts.
class PeerKeyStatusPayload {
  /// Which of the sender's radios this is about — a [PeerRadioOffer.id].
  final String radioId;

  /// The speed that radio's keyer is on, as the radio last answered.
  final int? keyerSpeedWpm;

  /// The speeds that keyer accepts, so a controller's picker offers exactly
  /// those — the range is the far keyer's, and a WPM this side invented
  /// would be one the radio clamps without saying so.
  final int? keyerSpeedMin;
  final int? keyerSpeedMax;

  final PeerCwProgressPayload? cw;
  final PeerVoiceActivityPayload? voice;

  /// Whether the radio is keyed, as its CAT last said — null for one that
  /// cannot say. The radio keyed while a controller's repeat waits is the
  /// operator at it, which ends that chain as it would at the radio.
  final bool? transmitting;

  /// The paddle at the radio cut off the last message, which ended
  /// ([cw] null). Only ever set with [cw] null, and standing until the next
  /// message starts. A peer that never sends it ends no chain this way: its
  /// message's end starts the wait.
  final bool cwBrokenIn;

  /// What the OFFERER calls its memories, and how long each one runs — the
  /// labels name that radio's actual audio and the durations were measured
  /// against it, so both belong to the device the memories are in rather
  /// than to whoever is pressing the buttons. Indexed from memory 1; a
  /// shorter list means the rest are unnamed or unmeasured.
  final List<String> voiceLabels;
  final List<int> voiceDurationsMs;

  const PeerKeyStatusPayload({
    required this.radioId,
    this.keyerSpeedWpm,
    this.keyerSpeedMin,
    this.keyerSpeedMax,
    this.cw,
    this.voice,
    this.transmitting,
    this.cwBrokenIn = false,
    this.voiceLabels = const [],
    this.voiceDurationsMs = const [],
  });

  Map<String, dynamic> toJson() => {
    'radioId': radioId,
    'wpm': ?keyerSpeedWpm,
    'wpmMin': ?keyerSpeedMin,
    'wpmMax': ?keyerSpeedMax,
    'cw': ?cw?.toJson(),
    'voice': ?voice?.toJson(),
    'tx': ?transmitting,
    if (cwBrokenIn) 'brk': true,
    if (voiceLabels.isNotEmpty) 'labels': voiceLabels,
    if (voiceDurationsMs.isNotEmpty) 'durations': voiceDurationsMs,
  };

  /// Null for a status naming no radio — not a status about "the" radio.
  static PeerKeyStatusPayload? from(Map<String, dynamic> fields) {
    final radioId = fields['radioId'];
    if (radioId is! String || radioId.isEmpty) return null;
    final wpm = (fields['wpm'] as num?)?.toInt();
    final min = (fields['wpmMin'] as num?)?.toInt();
    final max = (fields['wpmMax'] as num?)?.toInt();
    final labels = fields['labels'];
    final durations = fields['durations'];
    return PeerKeyStatusPayload(
      radioId: radioId,
      keyerSpeedWpm: wpm != null && wpm > 0 ? wpm : null,
      // Both halves or neither, and nothing wider than a keyer could be: a
      // picker builds ONE ITEM PER WPM from this, so a garbled or hostile
      // `wpmMax` is a menu that takes the app down while it materializes.
      // Every real keyer here sits inside 4-99.
      keyerSpeedMin: _speedRangeOrNull(min, max) == null ? null : min,
      keyerSpeedMax: _speedRangeOrNull(min, max) == null ? null : max,
      cw: PeerCwProgressPayload.from(fields['cw']),
      voice: PeerVoiceActivityPayload.from(fields['voice']),
      transmitting: switch (fields['tx']) {
        final bool keyed => keyed,
        _ => null,
      },
      cwBrokenIn: fields['brk'] == true,
      voiceLabels: labels is List ? [for (final entry in labels) entry is String ? entry : ''] : const [],
      voiceDurationsMs: durations is List ? [for (final entry in durations) entry is num ? entry.toInt() : 0] : const [],
    );
  }
}

/// The widest speed range worth believing — see [PeerKeyStatusPayload].
const _maxKeyerSpeedWpm = 200;

/// The range [min]..[max] when it is one a keyer could have, else null.
({int min, int max})? _speedRangeOrNull(int? min, int? max) {
  if (min == null || max == null) return null;
  if (min <= 0 || max < min || max > _maxKeyerSpeedWpm) return null;
  return (min: min, max: max);
}

/// A CW message on its way out of the far radio.
///
/// [characterEndsMs] is the offerer's own pacing arithmetic, relayed rather
/// than recomputed: it is what that station's queue is actually waiting on,
/// and on a keyer that reports its progress (a WinKeyer's echo, [sentCount])
/// there is nothing to recompute it from anyway.
class PeerCwProgressPayload {
  /// The sender's own id for this message, kept across the reports one
  /// message gets as the queue behind it changes — so a controller animating
  /// through it knows a re-report is not a fresh start, exactly as the
  /// owner's own strip does.
  final int id;
  final String text;
  final List<int> characterEndsMs;
  final List<String> pending;

  /// [pending]'s ids in the same order, so a controller can drop one of the
  /// far queue's messages by name ([PeerKeyOp.dropCw]) — the tap on a
  /// waiting message is the same tap wherever the queue is.
  final List<int> pendingIds;
  final int? sentCount;

  const PeerCwProgressPayload({
    required this.id,
    required this.text,
    this.characterEndsMs = const [],
    this.pending = const [],
    this.pendingIds = const [],
    this.sentCount,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'text': text,
    if (characterEndsMs.isNotEmpty) 'ends': characterEndsMs,
    if (pending.isNotEmpty) 'pending': pending,
    if (pendingIds.isNotEmpty) 'pendingIds': pendingIds,
    'sent': ?sentCount,
  };

  /// Null for absent or malformed — and absent is the common case, meaning
  /// nothing is keying.
  static PeerCwProgressPayload? from(Object? raw) {
    if (raw is! Map) return null;
    final id = (raw['id'] as num?)?.toInt();
    final text = raw['text'];
    if (id == null || text is! String) return null;
    final ends = raw['ends'];
    final pending = raw['pending'];
    final pendingIds = raw['pendingIds'];
    // Never past the message: the strip takes `text.substring(0, sentCount)`,
    // and the invariant a local keyer maintains is not re-established by the
    // wire. A count beyond the text throws inside build on the controller.
    final sent = (raw['sent'] as num?)?.toInt().clamp(0, text.length);
    final texts = pending is List
        ? [
            for (final entry in pending)
              if (entry is String) entry,
          ]
        : const <String>[];
    final ids = pendingIds is List ? [for (final entry in pendingIds) entry is num ? entry.toInt() : 0] : const <int>[];
    return PeerCwProgressPayload(
      id: id,
      text: text,
      characterEndsMs: ends is List ? [for (final entry in ends) entry is num ? entry.toInt() : 0] : const [],
      // One fact in two lists, so a mis-pair drops BOTH: a surface walks the
      // texts and indexes the ids by the same position, so keeping the texts
      // alone is a tap that throws rather than a tap that drops nothing.
      pending: ids.length == texts.length ? texts : const [],
      pendingIds: ids.length == texts.length ? ids : const [],
      sentCount: sent != null && sent >= 0 ? sent : null,
    );
  }
}

/// A voice memory playing or recording on the far radio. [doubtful] is the
/// far side's own doubt about a play it cannot confirm, carried as doubt
/// rather than resolved: the controller shows the same question mark the
/// owner's strip does.
class PeerVoiceActivityPayload {
  final int memory;
  final bool recording;
  final bool doubtful;

  /// How long a message made as it plays runs, in milliseconds — absent for
  /// one whose length the status's durations already carry. A peer without
  /// it shows such a message's bar as indeterminate.
  final int? lengthMs;

  const PeerVoiceActivityPayload({required this.memory, this.recording = false, this.doubtful = false, this.lengthMs});

  Map<String, dynamic> toJson() => {'n': memory, if (recording) 'rec': true, if (doubtful) 'doubt': true, if (lengthMs != null) 'ms': lengthMs};

  static PeerVoiceActivityPayload? from(Object? raw) {
    if (raw is! Map) return null;
    final memory = (raw['n'] as num?)?.toInt();
    if (memory == null || memory <= 0) return null;
    final ms = (raw['ms'] as num?)?.toInt();
    return PeerVoiceActivityPayload(memory: memory, recording: raw['rec'] == true, doubtful: raw['doubt'] == true, lengthMs: ms != null && ms > 0 ? ms : null);
  }
}

/// What a controller can ask a peer's radio to do (`keySet`).
abstract final class PeerKeyOp {
  /// Key [PeerKeyRequestPayload.text] — already rendered, since a template
  /// is rendered against the ASKER's draft contact and means nothing on the
  /// far side. Sanitizing it is still the far queue's job, as it is for a
  /// message typed at that device.
  static const cw = 'cw';

  /// Stop what is keying and drop what is queued behind it, the far side's
  /// own `stopCw` — which on some radios empties the queue and lets the
  /// piece already going play out.
  static const stopCw = 'stopCw';

  /// Drop the message waiting in the far queue under
  /// [PeerKeyRequestPayload.queuedId] — never the one already keying, which
  /// is [stopCw]'s business.
  static const dropCw = 'dropCw';

  /// Put the far keyer on [PeerKeyRequestPayload.wpm].
  static const wpm = 'wpm';

  /// Play voice memory [PeerKeyRequestPayload.memory].
  static const voice = 'voice';

  /// Record into voice memory [PeerKeyRequestPayload.memory].
  static const record = 'record';

  /// Stop whatever memory is playing or recording.
  static const stopVoice = 'stopVoice';
}

/// One keying request, naming the addressee's radio and one [PeerKeyOp].
class PeerKeyRequestPayload {
  final String radioId;
  final String op;
  final String text;
  final int? wpm;
  final int? memory;

  /// The far queue's own id for a message waiting behind the one keying —
  /// [PeerCwProgressPayload.pendingIds] handed back.
  final int? queuedId;

  const PeerKeyRequestPayload({required this.radioId, required this.op, this.text = '', this.wpm, this.memory, this.queuedId});

  Map<String, dynamic> toJson() => {'radioId': radioId, 'op': op, if (text.isNotEmpty) 'text': text, 'wpm': ?wpm, 'n': ?memory, 'queued': ?queuedId};

  /// Null unless the request names a radio, an operation this build knows,
  /// and whatever that operation needs to mean anything — an empty message,
  /// a speed of nothing, a memory zero. A request read as far as "some sort
  /// of keying" and no further is one this side must not act on: the thing
  /// on the other end of every guess here is a transmitter.
  static PeerKeyRequestPayload? from(Map<String, dynamic> fields) {
    final radioId = fields['radioId'];
    final op = fields['op'];
    if (radioId is! String || radioId.isEmpty) return null;
    if (op is! String || op.isEmpty) return null;
    final text = fields['text'] is String ? fields['text'] as String : '';
    final wpm = (fields['wpm'] as num?)?.toInt();
    final memory = (fields['n'] as num?)?.toInt();
    final queuedId = (fields['queued'] as num?)?.toInt();
    switch (op) {
      case PeerKeyOp.cw:
        if (text.trim().isEmpty) return null;
      case PeerKeyOp.dropCw:
        if (queuedId == null) return null;
      case PeerKeyOp.wpm:
        if (wpm == null || wpm <= 0) return null;
      case PeerKeyOp.voice:
      case PeerKeyOp.record:
        if (memory == null || memory <= 0) return null;
      case PeerKeyOp.stopCw:
      case PeerKeyOp.stopVoice:
        break;
      default:
        return null;
    }
    return PeerKeyRequestPayload(radioId: radioId, op: op, text: text, wpm: wpm, memory: memory, queuedId: queuedId);
  }
}

/// One outbox row in flight.
class PeerEventPayload {
  final int seq;
  final String kind;
  final Map<String, dynamic> data;

  /// The sender knows LoFi holds the record (shared-operations.md §6.4). A
  /// member's device stores such a record clean, and carries up the rest.
  final bool held;

  const PeerEventPayload({required this.seq, required this.kind, required this.data, this.held = false});

  Map<String, dynamic> toJson() => {'seq': seq, 'kind': kind, 'data': data, if (held) 'held': true};

  static PeerEventPayload? from(Object? raw) {
    if (raw is! Map) return null;
    final seq = (raw['seq'] as num?)?.toInt();
    final kind = raw['kind'];
    final data = raw['data'];
    if (seq == null || kind is! String || data is! Map) return null;
    return PeerEventPayload(seq: seq, kind: kind, data: data.cast<String, dynamic>(), held: raw['held'] == true);
  }
}

/// Values of `PeerEvents.kind` / [PeerEventPayload.kind].
abstract final class PeerEventKind {
  static const operation = 'operation';
  static const qso = 'qso';
}
