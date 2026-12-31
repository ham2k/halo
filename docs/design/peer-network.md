# Peer network

> Status: **proposal.** §1–§5 describe what is built. Of §5.1's
> information, only what travels in a group two devices trust each other in
> is relayed; between members of a shared operation it is not sent yet
> (shared-operations.md §6.9). §6 is the next stage. §7–§9 are deferred
> until it lands.

How HaLo devices find each other and which links they keep. What travels
over a link once it is up, and who may receive it, is
[shared-operations.md](shared-operations.md) §6.6 and the `PeerSession`
header; this document covers only the network underneath.

The same three priorities as shared operations, in the same order: no
contact is ever lost, everything works with no internet and with any one
device gone, and the design holds up against carelessness, not a modified
app.

## 1. What is built

- **Discovery** is a UDP broadcast beacon on port 7373, every 3 s
  (`peer_beacon_io.dart`), answered by a beacon sent to its sender alone
  (§4.2), and a beacon sent to each address the operator typed (§4.3). A
  peer not heard from for 15 s is forgotten, unless a link to it is up.
  Past that, each device tells its peers the devices it knows and where it
  reached them, and dials the ones it is told of (§4.5).
  Broadcast rather than multicast because iOS grants the multicast
  entitlement case by case.
- **Links** are WebSocket over TCP, on TCP 7373 when it is free and on a
  port the OS picks otherwise, published in the beacon and in `hello`
  (`peer_link_io.dart`). BLE is a second transport with its own discovery
  (`peer_ble_transport.dart`).
- **Each device links to its neighbours** in the ring of each operation it
  carries and of each group it is in, two each way, and to a device whose
  radio or screen it uses or whose serial numbers it competes with (§5); a
  device no ring speaks for yet is linked as before, which is how an
  Add, a Join or an operation join starts. Of a pair, the lower device id
  dials. The higher id dials too: at once a device its operator taps Add
  or Join on (§5.2), asks to join an operation with, or heard from at an
  address the operator typed, and
  a neighbour or a device it trusts once it has heard it for 30 s with no
  link from it. A pair left with two links keeps the one the lower id
  opened, at both ends (§4.6); a link the ring stops wanting is closed by
  the end that dialled it (peer protocol v6).
- **The log travels** from each device's outbox (`PeerOutbox`), pulled by
  each peer from its own cursor. A device carries every shared operation it
  holds, open or not, and the one open on it, and passes on what it merged
  from its peers at once (§5, §5.1; peer protocol v5).
- **A batch that will not apply** drops the session, and the reconnect
  retries it from the same cursor, which gets a locked database past it.
  After three failed attempts the batch goes in a record at a time: a
  record that still fails is skipped, reported, and told of on the
  receiving device, so the rest of the log arrives; it comes again if the
  sender changes it. The attempts count from where the batch starts, so a
  sender still logging does not restart them; and when the database itself
  refuses a write, the fault is not the records, and nothing is skipped
  (`PeerApplyFailures`, `PeerCursorStore.writable`).

What that costs:

- **Broadcast is unreliable on Wi-Fi.** It is sent unacknowledged at the
  lowest rate; access points filter it, Android drops it in power-save
  without a multicast lock, and it never crosses a subnet or a VPN. The
  answer to a beacon gets past the first two (§4.2); a device on another
  subnet or across a VPN is found by a typed address (§4.3), or through a
  device both reach (§4.5).
- **A change takes several hops** across a large room: up to five at 20
  devices (§5.1), each a pull round trip.

## 2. The outbox stamp

The outbox scan finds what changed by a **local stamp**, `local_seq`, written
whenever a record is stored on this device, from any source, rather than by
the `updatedAtMillis` the record carries. A record merged from a peer or from
LoFi keeps its writer's stamp, which can sit below what the scan last read;
found by that, it would never enter this device's outbox. Every later stage
relays through the outbox, and a relay that can skip a record loses it.

- **A counter, not a clock.** One counter for `operations` and `qsos`,
  bumped on every store and never reused, so a travelled or skewed clock
  cannot hide a write, and a hard delete cannot hand its stamp on.
- **Written by triggers** (`kLocalSeqTriggers`), so no write path can forget
  it: on insert, and on an update of a column a peer is sent. A flag only
  this device reads, such as `synced`, leaves it alone.
- **The scan's mark is the counter** as read with the rows, so a log stored
  before the stamp existed is read once per share, not on every scan.
- **What was already sent is not sent again.** A record stored again with
  the `updatedAtMillis` the outbox already holds for it is skipped, so a
  change that comes back from a peer does not go round for ever.

## 3. Liveness

A control link sends a heartbeat every 10 s, a `ping` message the receiving
link takes off before any session sees it, and closes once nothing at all
has been heard from the peer for 45 s. The peer is redialled when it is
heard again.

- **Several missed beats, not one.** dart:io's own WebSocket ping closes on
  a single late pong, and a pong is answered on the far side's main isolate:
  a keychain prompt, a slow plugin call or a long batch on weak Wi-Fi would
  drop every link that device holds. BLE links keep the same kind of cutoff
  on their own framing.
- **Any message counts**, not only a heartbeat.
- **Only a peer that beats is judged.** A build that predates the heartbeat
  reads `ping` as an unknown type and ignores it, sends none of its own, and
  its link is never closed for its silence.
- **This side's own stall is not the peer's.** A heartbeat that runs far
  later than its interval gives the peer a fresh cutoff, since its messages
  may be waiting unread behind the stall.
- **Media links** keep dart:io's 10 s ping: a frozen picture is the failure
  that matters there, and a viewer reopens the link at once.

A phone the OS suspends in the background loses its links within about a
minute, and redials when it comes back; the catch-up resumes from each
peer's cursor, so nothing is sent twice.

## 4. Discovery

### 4.1 Addresses

An **address** is a host (an IP address or a hostname) and a port, with a
kind:

| Kind | What it is |
|---|---|
| `lan` | A private address on a local interface |
| `vpn` | An address on a VPN interface: on Android and Linux `tun*`, `wg*` or `tailscale*`; on Apple platforms `utun*`; on Windows one whose adapter names Tailscale or WireGuard |
| `pop` | A relay room (§8) |
| `other` | Anything else, including a typed hostname |

A device dials a peer's addresses in that order: `lan`, `vpn`, `other`,
`pop`. A `lan` address outside every subnet of this device's own interfaces
goes after the `vpn` ones: it is the peer's home network, and dialling it
from elsewhere only waits out a timeout. A subnet is read as the /24 around
each of this device's own `lan` addresses, since the system reports no
netmask; a wider home network has its far half dialled a little late.

The kind comes from the interface, never from the address alone. Tailscale's
`100.64.0.0/10` is also the range carriers give phones on a cellular network,
where an address in it reaches nothing. Every platform's VPN names are
matched on every platform, since none names anything else that way.
Addresses are IPv4 only, since both sockets bind IPv4, and loopback and
link-local ones are left out.

An address reached rather than read off an interface takes the kind the
peer's own entry gives it. Failing that, it is `lan` when private and
`other` otherwise, which travels no further than `vpn` would.

The **link port** is TCP 7373 when it is free and one the OS picks
otherwise. A fixed port is what lets an address be typed, and what VPN access
rules (tailnet ACLs) can name. `hello` carries the link port, so a peer met
over BLE or over a link it did not dial can dial back.

### 4.2 Beacons

The broadcast beacon stays as it is, and also carries the device tag
(`dev`, shared-operations.md §1) of a signed-in device. A device that hears
a beacon also **answers it** with its own beacon, sent to that sender only.
A packet sent to one address is acknowledged and retried on Wi-Fi; a
broadcast is not. A device that can be heard but cannot hear is then still
found.

- **An answer is marked as one** (`reply: true`), and is never answered, so
  two devices do not answer each other's answers forever. A received packet
  does not say whether it was broadcast, so the mark is the only way to tell.
- **Each sender is answered at most once per beacon interval.**
- **An answer goes back to the port the beacon left from,** from the beacon
  port: the return half of the sender's own flow, which a stateful filter
  between the two (a VPN's access rules) passes where a new flow is
  dropped. A beacon to a typed address leaves from a port of its own, so a
  send with no route to it cannot close the beacon socket, and its answer
  comes back to that port.
- **The join code and device tag go only to a sender on a private
  network** (RFC 1918, link-local, loopback) or at an address the operator
  typed. A LAN beacon puts them on the air to the whole segment already;
  any other host that can reach UDP 7373 is not on it. The same goes for
  `hello` and `sharing` on a link from such an address.

### 4.3 A typed address

The operator can type an address or a hostname (`10.0.0.5`,
`shack-laptop.tailnet.ts.net`). The device sends a beacon to that host's UDP
7373. The reply is a beacon, with the link port in it, and the device dials
as for any beacon. A host that does not reply is dialled at TCP 7373 anyway,
for networks that pass TCP and not UDP.

- **Kept until removed.** Typed addresses are listed on the Peers panel,
  kept on the device, and sent a beacon every beacon interval while peer
  sync is on, so the device is found again after a restart or a drop.
- **Two beacon intervals unanswered** and the host is dialled at TCP 7373,
  each dial backing off as any redial does, until a link to it comes up. A
  host that turns out to be this device (its own hello comes back) is never
  dialled again, and the panel says so.
- **Dialled from this side,** whichever id is lower: the far side may know
  this device only by the beacon it was sent.

### 4.4 Several instances on one machine

Two HaLo instances on one machine, such as the Dev and Release editions,
share UDP 7373, and a packet sent to one address reaches only one of them;
the second one's link port is not TCP 7373 either. So a typed address or an
answering beacon finds one instance, the one the system picks. The rest are
found through it: each instance hears the others' broadcast beacons on its
own machine, and lists them in its address book (§4.5).

### 4.5 The address book

Once a session is past `hello`, each side sends a `peers` message, and sends
it again whenever a device or an address is added to it or dropped from it.
It lists every device this one knows:

- its id, name and device tag, as in its beacon, and its account tag;
- the shared operations it carries (§5);
- its addresses (§4.1);
- how many seconds ago it was last heard, as of sending. An age, not a time,
  so clock skew between devices does not matter.

What goes in:

- **Its own addresses,** read from its network interfaces. A device met over
  BLE has no IP address until it says what they are.
- **Addresses it has reached:** the far end of a live link, or a beacon's
  sender. Never one it was only told about. A stale address passed along
  that way would travel round the group forever.
- **The shared operations it carries,** only those of the operations the
  receiver counts for as well.

It is rebuilt each beacon interval when anything it is built from moved,
and every 30 s regardless, which is how a change in a member list reaches
it. A peer is sent it again only when an entry differs from what it was
last sent, ages aside. A message is read to 64 entries of 8 addresses each,
and anything malformed in it costs only that entry or address; a device's
own entry lists its `vpn` addresses first so the cut never drops them, and
entries go freshest first. A host is an IPv4 address or a hostname, never
loopback: a book is dialled with nobody looking at it, and a host carrying
a port or a path would send a request wherever a stranger pointed it.

A book that arrives on a session not yet filed under its peer is held until
it is: a session this side trusted on its `hello` is filed only once it
establishes, and the far side sends its book once. A BLE link carries only
the sender's own entry, which is what a device in radio range needs to
reach it over the LAN; its frames queue behind a small window.

What a device does with one:

- **An entry is a lead, not a peer.** It joins the list of known devices
  marked as hearsay, and admission happens on the link as for any other
  peer. A lead lasts as long as a link to a device that listed it is up and
  that device's last `peers` still lists it, or the ring closed that link
  and the device is still heard (§4.6). A lead that fails three dials
  in a row is tried again after a minute, doubling to fifteen. Leads do not
  expire as beacons do: one dial can take longer than a beacon's 15 s. A
  lead that is dialled becomes a peer, and outlives the device that listed
  it.
- **Either side dials a lead,** whichever id is lower: a lead is often
  reachable one way only, across a VPN. A dial tries its addresses in
  §4.1's order until one answers, and all failing counts one failed dial.
  One that connects pushes the next dial back as a failure would, a minute
  and doubling, since the session may still be refused; an address another
  device answers at is struck off for that lead. A lead's backoff starts
  over when its addresses change. At most 64 leads are kept and 4 dialled
  at once, whatever a peer lists.
- **A lead the operator declined or forgot** is not dialled again while
  peer sync runs, until a Link or an Allow for it.
- **A lead already linked over the LAN is left alone, and so is one heard
  by its beacons,** which is dialled as any other peer, except by the
  higher id once that has had 30 s to work: a network can pass the dial
  one way only. One linked over BLE only is dialled, since a LAN link
  replaces that one (§4.6). Nor is a lead dialled while another dial of
  this side's to it waits for its `hello`. That is how a
  device met over BLE is reached on the LAN: its own entry lists its
  addresses.
- **The Peers panel lists leads** under their own heading, each with the
  device that listed it, until a link to one comes up. A linked device is
  not listed there again: its own row shows it.

**What goes to whom.** `vpn` and `other` addresses work from anywhere, so
they go only where the device would be dialled anyway:

| The peer is | It is sent |
|---|---|
| in a group with this device (§5.2; for now, its account's) | every entry, every address |
| otherwise, an active member or one of the owner's devices, of a shared operation both carry | the entries of that operation's devices, every address |
| on this network, over BLE, or at an address this device's operator typed | `lan` addresses only, and no account tags |
| anything else | nothing: a host elsewhere that reaches the link port has no claim to what a beacon puts on the LAN (§4.2) |

`lan` addresses are already on the air in every beacon, and are of no use to
a device that is not on that network, so the address book crosses before
any trust (shared-operations.md §6.6).

### 4.6 Who dials

**Either side may dial.** A pair that ends up with two links keeps the one
the lower device id opened and closes the other. Each end sees only how
its own end of a link came to be, so the rule reads nothing else:

- **A LAN link and a BLE one:** the LAN link. A BLE link does not say which
  end connected.
- **Two links opened by the same side, or two BLE links:** the one filed
  first. Neither end can tell them apart, so a device never opens a second
  link to a place while its first there waits for a hello.
- **A peer known only by its link** (no beacon heard) is kept listed while a
  redial to it is pending, for a few minutes of backoff, so the dial back
  that `hello`'s port is for still finds it.

A device learns of some peers only from the address book, and either side
must be able to reach the other.

**The ring decides which pairs link at all** (§5). A device dials a peer
only when one of its rings wants the link, or when no ring here speaks for
the peer: a device never met, whose first link is what an Add or a Join,
an admission by the member list, or a recovery offer starts from. The
operator's own asks (Add, Join, an operation join, a typed address) are dialled whatever
the ring says. A link this device dialled that its rings have not wanted
for 30 s is closed with a `bye` that says so: nothing is reported on
either end, the far side redials only if its own rings want the link, and
the Peers panel shows the device as linked indirectly. A LAN link the far
side dialled is left to it, so the two ends never each close one; a BLE
link does not say which end opened it, and either may close it, and no
BLE link is opened to a device the ring does not want. A link carrying an
offer or an ask is left until it is answered, and a device that refused
this one is not dialled by the ring again until it is heard at a new
address. What the closed link's device last listed in its address book is
kept while it is heard (§4.5): dropped, the devices that made the link
unwanted would leave with it, and every close would bring a redial. A room comes up a device at a time, and while a ring has five
devices or fewer it links everyone: without the close, those first links
would leave it a full mesh.

## 5. The ring

Each device keeps links to about four others per operation, not to every
device (`peer_ring.dart`, `peer_ring_links.dart`).

- **A device carries every shared operation it holds,** open or not: as the
  owner, or with its own row `active`. Its outbox holds each one, and its
  sessions pull and serve each one. A member who switches to their own log
  keeps passing the shared one on, and one link carries every operation
  both ends carry. An unshared operation is carried while it is open, as
  today.
- **Who to link to, for a shared operation X:** the devices that carry X,
  sorted by device tag into a ring. They are the `active` member rows
  (shared-operations.md §4.3), which every device holds, and the owner's
  devices: those whose `hello` or address-book entry carries X's
  `ownerTag` as its account tag and says it carries X. Two
  devices that know of different owner's devices order the ring
  differently until the address book reaches both; the skip rule below
  covers the gap. Each device links to the next two tags after its own and
  the two before it; which end of each pair dials is §4.6's rule. Any one
  device can fail without splitting the group. With five devices or
  fewer, this is every device. A member row whose device nobody here has
  heard of holds its place in the ring empty.
- **For an unshared operation,** the ring is the devices of this device's
  own account that have it open, as their `sharing` message says, or, for
  a device with no account, the devices of its group (§5.2); never a guest
  from another account, since an unshared operation does not cross
  accounts (shared-operations.md §6.6). A device with no account has no
  device tag, so this ring is sorted by device id. The others among those
  devices receive the operation too, but pass it to nobody: each links to
  the devices that would be its neighbours were it in that ring.
- **Each group this device is in (§5.2) has a ring** of its own: the
  account's devices and its guests, or the devices of a group with no
  account. It carries the group's information (§5.1), whatever operations
  its devices have open. Sorted by device id, since a device with no
  account has no device tag. A group of five or fewer is linked throughout,
  as an operation's is.
- **Besides the ring:**
  - a device keeps a direct link to each device it needs one with (§5.1):
    the one whose radio it follows, those whose screens it shows or wants
    stills of, and those claiming serial numbers on a label it claims on.
    It dials such a device at once, whichever id is lower;
  - a device asking to join gets a direct link to the device whose code it
    holds;
  - the owner's and managers' devices of X keep direct links to each other,
    since the join code and the details of rows that are not `active` go
    only to them (shared-operations.md §6.6). There are seldom more than a
    few;
  - a device that holds what LoFi lacks for X and no longer carries it
    (removed, departed, or the sharing ended) dials X's devices in ring
    order until one takes it, and sends what LoFi lacks. It takes nothing.
    No ring includes it, and its contacts must not wait for it to reach the
    internet (shared-operations.md §6.4). X's devices are its active members
    and the owner's devices; once the sharing ended, only the owner's, since
    a member's takes nothing after an end. One that has taken nothing for
    30 seconds since it was first linked, however often its link dropped, is
    passed over for the next, and when all have been, it starts again. Only
    what such a device acked counts as handed over. A hand-off's batches say
    so (`handOff`), and so do their acks: they move no cursor, since they
    leave out most of the log, and the rest is owed if the device is let
    back in. An owner's device is known by its account, which a beacon does
    not carry, so one this device has not linked to since the app started,
    nor seen in an address book, is met only as any device never met is;
  - a device on X's owner's account that does not carry X yet, such as a
    replacement for a lost one, is offered X over its first link, and its
    operator is asked to recover it (shared-operations.md §6.6). No ring
    speaks for it, so the devices that hear it dial it as any device never
    met, the lower id of each pair; the first device of X's ring, alone,
    would need to know who else hears it.
- **A neighbour that cannot be reached is skipped** for the next tag in the
  ring, so a pair that cannot connect costs nothing.
- **Neither end closes a link the other wants.** Each tells the other
  whether it wants the link (`hold`), for its rings or for control, when it
  comes up and whenever that changes. The two ends' rings may differ: a
  device that reaches only one other wants that link, though to the other
  it is a link to spare. Until one it wants is up, a device wants every link
  it has: which neighbours it can reach it learns only by dialling them.
- **BLE links count** toward the four. A BLE-only device links to whoever it
  can reach.

### 5.1 Relaying

- **A device's outbox holds every version it has accepted,** written on this
  device or merged from a peer (§2). Its neighbours pull it as today, so what
  reaches one device reaches the group. A version is recorded only when it
  is accepted as newer, so each version leaves each device once, and crosses
  each link at most twice.
- **A change is held to the level of the device that made it,** not of the
  device it arrived from: each version names its maker in `changedBy`
  (shared-operations.md §2, §6.6). Held to the sending peer's level
  instead, an editor's change passed along by a logger would be dropped. A
  relaying device could misstate who made a change only with a modified app
  (shared-operations.md §8). Two versions with the same stamp are settled
  the same way on every device and on LoFi (shared-operations.md §6.4), or
  each device would keep whichever reached it first and the room would stay
  split. Those rules are peer protocol v4; relaying is v5
  (shared-operations.md §6.6).
- **Ephemeral messages split in two.** Information (a GPS fix, the radios
  on offer and where each is, the screens on offer, a draft, a
  serial-number claim) is relayed within the group it belongs to (§5.2),
  since every device in it trusts every other. Control (a tune request,
  radio control, screen sharing, the acks of a serial-number claim) goes
  from the device using a resource straight to the device that has it, over
  a link kept for it (§5), and only where the resource's rules allow
  (§5.2). What a radio is keying goes to the linked devices alone: only the
  one controlling it shows it.
- **Each piece of information names its origin, the origin's run and a
  sequence number** (`information`, peer protocol v9; the rules are
  `PeerRelay`). The run is the time the origin's app started, in millis: a
  later one makes everything of the earlier void, so an origin that
  restarts is never taken for an old one. One whose clock was set back
  between the two is told of the later run by the first device it links to,
  and says its word again under a run past it. A device takes and passes on only
  what is newer than what it has of the same **kind** from that origin: a
  kind is the message's type, with the radio or the operation it speaks of.
  Judged by origin alone, a draft kept off a Bluetooth link would come by
  the longer way behind the fix sent after it, and be dropped as old.
- **What a device's guest lists refuse is held aside,** and judged again
  when they change: a device's word can overtake the list that puts it in
  the group, and is not sent twice.
- **The latest of each kind is held,** and a new link is handed all of it,
  with how long ago its origin was last heard of: what is held of a device
  just gone must not bring it back on every new link.
  Drafts and screen lists never cross BLE, where a few hundred bytes per
  keystroke would hold everything else up.
- **Presence.** Each device says `here` round its groups every 9 s, with
  the account it is signed in to. Its name is on everything it says, so the
  first thing heard of a device names it. A device is present while a link to it is up, or for 30 s after
  another device last passed on something of it; a serial-number claim does
  not count, since those are held for devices long gone. The status bar's
  connected and disconnected notices, and its count, follow presence: a
  link the ring opens or closes says nothing. Of a device out of reach,
  nothing it said stands but its serial-number claims
  (contests.md §5.8.1). The rest is kept, and stands again once the device
  is heard from: it may never have known it was lost, and says nothing
  twice. A device that was itself asleep gives the others 30 s from when it
  woke. One switched off or closed says `gone`, which drops everything, its
  claims too, as does a restart, or the device leaving the group.
- **The ack round for serial-number claims** runs over direct links between
  the positions claiming on the same label, not through the ring
  ([contests.md](contests.md) §5.8.1).
- **Delay.** A version written on a device waits for the outbox's debounce;
  one merged from a peer is passed on without it. Each hop then adds a pull
  round trip. With two neighbours each way, 20 devices is up to five hops.

### 5.2 Groups

**Trust belongs to a group, not to a pair.** Today each device confirms
each other device, both ways, so 20 devices take up to 380 prompts. Instead,
devices in the same group trust each other, and a device joins a group
once:

- **An account's group** is every device signed in to the account, with no
  prompt. A stock app shows an account's tag only once signed in to it, and
  a device signed in already gets the whole log from LoFi. Nothing is
  stored: each `hello` says the account, so signing a device out, or in to
  another, takes it out, and its links are closed and redialled under the
  new one. The Peers panel lists the account's devices with the linked ones,
  gone or not, with no Forget. The tag is in every `hello`, before any
  trust, so a modified app that replays it gets all an account's devices
  share, radios and unshared logs included, and may name guests as they
  do: out of scope, as a crafted client is (shared-operations.md §8). So
  is one that says the id of a device in the group, which may approve as
  that device could. Closing either takes approvals signed with a key each
  device proves it holds. An account data copy that is not the sync
  account's claims no account at all, so a device whose sync moved trusts
  by neither.
- **Guests.** Any other device, signed in to another account or to none,
  joins an account's group when one of the account's own devices approves
  it and its own operator agrees to join. Either side may start: the
  account's device offers it a place, or the new device asks; the other
  side's operator confirms. Every other device in the group then trusts it
  with no prompt of its own, once the list has reached it through a device
  it already trusts. A guest never approves another: it would pass
  the account's radios to a device the account never saw.
- **Devices signed in to no account** form a group the same way, where any
  device in it approves, one signed in since included. The first approval
  makes a group of the two, under an id the approving device mints. A
  device with no account is a guest in at most one group; joining another
  leaves the first.
- **The guest list** (each guest's device id, name, who approved it and
  when, and `removed`) travels over peer links between the group's devices,
  merged like member rows (shared-operations.md §4.3): a stamp per field,
  last write wins, each write stamped past the entry it replaces, so a
  device whose clock runs behind still overrides what it has seen. A
  removal sticks until a device that may approve guests approves it again,
  with a later write. Any device in the group removes a guest. A device
  removed while away is out of the group wherever its removal has reached,
  whatever its own copy says, and a guest it approved after its removal is
  not taken there. **A list is taken only from a device this one already
  holds in the group**, by its own lists or by the account in the hello,
  and never for what it says of the sender or of this device joining:
  anyone who can open a link can send one. The list also goes to the
  guests themselves; a device out of a group is sent only its own entry,
  so a removed guest learns it is out and nothing of who joined after. A
  guest that leaves, or joins another group, writes its own entry `left`,
  which reaches the group it left the same way. It never goes through
  LoFi.
- **A shared operation's members are a group for that operation only**
  (shared-operations.md §6.6). The join request is the device's consent, and
  the owner's or a manager's approval the group's. Its members trust each
  other with the operation's log and its information, not with anything
  else.

Within an account's group, guests included, every device may use every
other's radios and screen, as a pairing allows today. Between members of a
shared operation, a resource is used only where its device offered it and
the owner or a manager allowed the user (shared-operations.md §6.9); the
devices of its own account keep using it regardless.

**Confirmed**, in shared-operations.md, means being in a group together
other than a shared operation's: an account's group, guests included, or a
group of devices with no account.

**Adding and joining.** Two devices in no group together meet on a link
quietly: neither operator is asked anything until one of them acts. In the
Peers panel, a device that may approve guests shows **Add** on a device it
meets, which offers that device a place (`groupOffer`); any device shows
**Join**, which asks for one (`groupAsk`). The other side's operator is
asked once ("Add Phone to your devices?" or "Join Laptop's devices?"), and
a yes lists the guest and sends the list. An ask answering an offer is
approved with no second prompt. When both sides offer at once, the lower
device id's offer stands. A device that may approve nobody answers an ask
with a refusal, so the asking side hears no one there can say yes.

**Approved while the other was away.** A guest may meet a device of its
group that has not had the list yet. The guest trusts that device, which has
only the guest's word, so the two are not linked until one of these:

- A device both trust passes the list on. Nobody is asked.
- The operator of the device that has not heard taps **Add**. Where it may
  approve into the group the guest names, that is the approval, with no
  answer to wait for. **Join** there asks its operator to add the guest
  instead: a yes to joining another's devices is not one to letting it in.
- Between two guests of one account neither may approve the other. An
  **Add** (from a guest with an account of its own) or a **Join** (to one)
  is put to the other operator as a stranger's is, and joins the two in that
  account's group. A **Join** to a guest with no account is refused at once.
  Neither guest keeps or passes on the other's word.

A list that names a device in a group it is not in, its approval cut off
with the link, is an offer of the place: its operator is asked to join.

Pairings from before groups (`PeerTrust`) are dropped on upgrade, not
carried into a group: each was one device's own decision, and a group would
widen it to every device in it. Devices on one account need nothing; any
other is added again with one Add or Join.

## 6. VPNs

Tailscale and WireGuard carry traffic between two addresses only, so no
beacon crosses them. A device across a VPN is found by a typed address or
hostname (§4.3), or through the address book (§4.5), which carries its `vpn`
addresses to a device in its group or a fellow member. Nothing else is
needed: on every platform, traffic to a VPN address goes through the
system's VPN.

## 7. A hub on the LAN (deferred)

The operator can mark one device as the room's hub, typically a laptop on
Ethernet. Every other device then keeps one link, to the hub, and the hub
relays as any device does (§5.1). It holds the whole log, like any device.

- On a wired hub, each frame crosses Wi-Fi once, instead of twice from one
  phone to another through the access point.
- When the hub's link drops (§3), devices go back to the ring. The hub is a
  shortcut, never the only path, so it is not the single host
  shared-operations.md rules out.

## 8. Points of presence (deferred)

A **POP** is a relay on the internet that holds nothing.

- Each device opens one `wss` socket to the POP and joins a room. The POP
  forwards frames by device id and does not read them.
- The links §5 chooses ride that socket as virtual links, so the POP carries
  about four copies of each version per device, not one per pair. Frames
  addressed to everyone go up once and the POP sends them on to the room.
- The contacts live on the devices and in LoFi, so a POP failing loses
  nothing.
- A device on the LAN that also has a POP link joins the room's two halves
  with no extra rule: relaying (§5.1) carries everything across.
- **The room key** is generated by the owner and travels only to active
  members, in each one's grant (`shared_operations`), never in `sharing`,
  which every read of the operation carries. The operation uuid cannot be
  the key, since it is in every beacon. A Ham2K-run POP also takes a LoFi
  token.
- **The web build** cannot open raw sockets, so a POP is its only way into a
  peer group.
- **Screen sharing** stays off POP links unless the operator turns it on.

What a POP adds over LoFi: live channels (radios, GPS, serial numbers,
drafts), contacts within a second instead of a sync round, and the web
build. One POP room per operation fits a Cloudflare Durable Object.

## 9. Tailcat (deferred)

[Tailcat](https://tailscale.com/blog/tailcat) is Tailscale's data plane
without its control plane: WireGuard keys, NAT traversal, and relays (DERP)
as a fallback, with the connection set up from a ~140-byte address exchanged
any way the application likes. The address book is such a channel. A tailcat
address would be one more address kind, making a direct link between two
remote devices and leaving the POP only the links that cannot punch through.

It waits because:

- it promises no stability of API, CLI or wire format;
- it is Go, with a C API and a Swift package for macOS 14+ and iOS 17+, no
  Android binding, and a browser build that only relays;
- the address carries a pre-shared key and is a secret, so unlike a LAN
  address it may go only to admitted peers;
- Tailscale's free relays are rate-limited and may be withdrawn, so HaLo
  would run its own, which is a POP again;
- its license is not yet checked.

## 10. Open

- **Devices that share nothing.** Today every discovered device is dialled,
  which is also how an Add or a Join reaches a new device. In the ring, a
  device sharing no group or operation with this one is dialled only when
  something needs it: joining a group (§5.2), or a peer the operator picks.
- **BLE identity.** A device learns who a BLE advertiser is only by
  connecting to it, so the ring does not lower how many BLE connections a
  device opens while looking. An advertisement carrying the device tag
  would.
