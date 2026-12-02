# Peer network

> Status: **proposal.** §1 describes what is built. §2–§6 are the next
> stages, in build order. §7–§9 are deferred until those land.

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
  (`peer_beacon_io.dart`). A peer not heard from for 15 s is forgotten,
  unless a link to it is up. Broadcast rather than multicast because iOS
  grants the multicast entitlement case by case.
- **Links** are WebSocket over TCP, on a port the OS picks, published in the
  beacon (`peer_link_io.dart`). BLE is a second transport with its own
  discovery (`peer_ble_transport.dart`).
- **Every device links to every other**, and the one with the lower device id
  dials.
- **The log travels** from each device's outbox (`PeerOutbox`), pulled by
  each peer from its own cursor.

What that costs:

- **Broadcast is unreliable on Wi-Fi.** It is sent unacknowledged at the
  lowest rate; access points filter it, Android drops it in power-save
  without a multicast lock, and it never crosses a subnet or a VPN. A pair in
  which the dialling side cannot hear the other never connects, even when the
  other can hear it.
- **A link that dies without a FIN stays up.** Only media links ping.
- **A full mesh grows as N²:** 190 links and up to 380 deliveries of every
  change at 20 devices, and more concurrent BLE connections than a phone
  supports.

## 2. The outbox stamp

The outbox scan finds what changed by a **local stamp**, written when a
record is stored on this device, from any source, rather than by the
`updatedAtMillis` the record carries. A record merged from a peer carries
that peer's stamp, which can sit below the scan's watermark, so today it may
never enter this device's outbox. Every later stage relays through the
outbox, and a relay that can skip a record loses it.

## 3. Liveness

Control links ping, like media links, every 15 s. A link whose peer roamed,
slept or left the network closes, and the peer is redialled when it is heard
again.

## 4. Discovery

### 4.1 Addresses

An **address** is a host (an IP address or a hostname) and a port, with a
kind:

| Kind | What it is |
|---|---|
| `lan` | A private address on a local interface |
| `vpn` | Tailscale (`100.64.0.0/10`, `fd7a:115c:a1e0::/48`), or an interface named like WireGuard (`wg*`) |
| `pop` | A relay room (§8) |
| `other` | Anything else, including a typed hostname |

A device dials a peer's addresses in that order: `lan`, `vpn`, `other`,
`pop`.

The **link port** is TCP 7373 when it is free and one the OS picks
otherwise. A fixed port is what lets an address be typed, and what VPN access
rules (tailnet ACLs) can name. `hello` carries the link port, so a peer met
over BLE or over a link it did not dial can dial back.

### 4.2 Beacons

The broadcast beacon stays as it is. A device that hears a beacon also
**answers it** with its own beacon, sent to that sender only. A packet sent
to one address is acknowledged and retried on Wi-Fi; a broadcast is not. A
device that can be heard but cannot hear is then still found.

### 4.3 A typed address

The operator can type an address or a hostname (`10.0.0.5`,
`shack-laptop.tailnet.ts.net`). The device sends a beacon to that host's UDP
7373. The reply is a beacon, with the link port in it, and the device dials
as for any beacon. A host that does not reply is dialled at TCP 7373 anyway,
for networks that pass TCP and not UDP.

### 4.4 The address book

Once a session is past `hello`, each side sends a `peers` message, and sends
it again whenever its contents change. It lists every device this one knows:

- its id and name, and the operation it is sharing, as in its beacon;
- its addresses (§4.1);
- how many seconds ago it was last heard. An age, not a time, so clock skew
  between devices does not matter.

What goes in:

- **Its own addresses,** read from its network interfaces. A device met over
  BLE has no IP address until it says what they are.
- **Addresses it has reached:** the far end of a live link, or a beacon's
  sender. Never one it was only told about. A stale address passed along
  that way would travel round the group forever.

What a device does with one:

- **An entry is a lead, not a peer.** It joins the list of known devices
  marked as hearsay, and admission happens on the link as for any other
  peer. A lead that fails three dials is dropped, and leads expire as
  beacons do.
- **It crosses before device confirmation.** LAN addresses are already on the
  air in every beacon, and are of no use to a device that is not on that
  network.

### 4.5 Who dials

**Either side may dial.** A pair that ends up with two links keeps the one
the lower device id opened and closes the other. A device learns of some
peers only from the address book, and either side must be able to reach the
other.

## 5. The ring

Each device keeps links to about four others, not to every device.

- **Who to link to:** the devices admitted to the operation this device has
  open, sorted by device id into a ring. For a shared operation that is the
  owner's devices and the `active` member rows (shared-operations.md §4.3),
  which every device holds, so every device computes the same ring. For an
  unshared one it is the operator's own confirmed devices. A device asking
  to join gets a direct link to the device whose code it holds, outside the
  ring. Each device dials the next two ids after
  its own, and is dialled by the two before it. Any one device can fail
  without splitting the group. With five devices or fewer, this is every
  device.
- **A neighbour that cannot be reached is skipped** for the next id in the
  ring, so a pair that cannot connect costs nothing.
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
  (shared-operations.md §8). Relaying and that rule land in one peer
  protocol version.
- **Ephemeral messages split in two.** What goes to every peer (a GPS fix,
  where each radio is) is relayed: each carries its origin and a sequence
  number, and a device passes on only what is newer than what it last
  passed on from that origin. What goes to one peer (a tune request, radio
  control, screen sharing, drafts) gets its own direct link to that peer,
  opened when needed, as media links are today.
- **Delay.** Each hop adds up to the outbox's debounce, and 20 devices is
  about three hops. A version merged from a peer is relayed without the
  debounce.

## 6. VPNs

Tailscale and WireGuard carry traffic between two addresses only, so no
beacon crosses them. A device across a VPN is found by a typed address or
hostname (§4.3), or through the address book (§4.4), which carries its `vpn`
addresses. Nothing else is needed: on every platform, traffic to a VPN
address goes through the system's VPN.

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
  members, in the sharing record. The operation uuid cannot be the key,
  since it is in every beacon. A Ham2K-run POP also takes a LoFi token.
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

- **Contest serial numbers** ([contests.md](contests.md) §5.8.1,
  `serial_claims.dart`) send each claim to every peer and wait for every
  peer's ack. In a ring, claims need relaying with acks routed back to the
  claimant, or a direct link to every logging position, or numbers reserved
  in blocks per position.
- **Devices that share nothing.** Today every discovered device is dialled,
  which is also how a pairing prompt reaches a new device. In the ring, a
  device sharing no operation with this one is dialled only when something
  needs it: pairing, or a peer the operator picks.
- **Device confirmation per pair.** Membership admits a device to the log
  without a prompt, but every ephemeral channel still needs both devices to
  confirm each other. In a ring, only pairs with a direct link (§5.1) need
  it.
