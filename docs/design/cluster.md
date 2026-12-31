# DX cluster connection

The app holds one telnet connection to a DX cluster node, and extensions post
spots and read lines through it. The code is in
[`app/lib/services/cluster/`](../../app/lib/services/cluster/), and the host
calls are in
[`cluster_host_calls.dart`](../../app/lib/services/extensions/cluster_host_calls.dart).

## The network

DXSpider, AR-Cluster and CC Cluster nodes are linked into one worldwide
network. A spot entered at any well-linked node reaches all of them, and the
web aggregators too (DX Summit, HamQTH and others). One spot posted at K1TTT
showed up at W3LPL (DXSpider), VE7CC-1 (CC Cluster), NC7J (AR-Cluster) and
DX Summit in under half a second.

Every node drops a duplicate before passing it on. A duplicate is the same
call and frequency within about a minute, or the same call and comment
within five minutes. So **a spot is posted once, to one node**:

- A second node adds no reach.
- Repeats count against the node's flood control.
- A flood block outlives the session and costs the operator their spotting on
  that node.

## Why the app holds it, not each extension

**One session per call.** A node logs a call in once: a second session under
the same call knocks the first off. Two extensions each holding their own
connection would take turns disconnecting each other. The operator's own
cluster client (N1MM, a band map) is a third party to the same fight, which is
why the session is held only while something needs it.

**Extensions have no TCP.** They have `host.fetch` and `host.webSocket` only,
and a cluster node speaks neither.

## Lifecycle

The connection opens on demand, at the first `clusterPostSpot`, `clusterSend`
or `clusterSubscribe`.

- **Idle close.** With nothing subscribed, the session closes after five idle
  minutes.
- **Subscribed.** A subscribed session stays up. If it drops, it reconnects
  after 5 s, then 15 s, then 1 min, then every 5 min.
- **Unconfirmed commands.** A command or spot whose connection drops under
  it, that gets no reply, or that cannot reconnect is sent again on a fresh
  session, as long as its deadline (see Timing) leaves room. A node that
  stops answering is treated as dropped: a connection the network lost
  without a reset reads as open until the OS gives up on it, minutes later.
  A node that answered before it hung up took the command (`bye` is answered
  that way), so that one is not sent again; a spot or announcement from the
  network arriving meanwhile is no answer.
  A spot the node took just before the drop goes out twice; the node drops
  the duplicate, and a spot that silently never went out is the worse harm.
  Any other command can go out twice the same way, and nothing drops that
  duplicate: an `ANNOUNCE` can repeat. That is accepted, for one rule
  covering every command.
- **Runtime restart.** A restart of the extension runtime drops every
  subscription, because the old runtime's hooks are gone.

**Login call.** The session logs in as the operator of the operation in front
(`operatorCallFor`), or as the profile's operator when no operation is open.
It uses the plain call with no SSID, so a spot reads `DX de KI2D` exactly as
the operator would post it by hand. A different operator at the next command
means a new login before the command is sent.

**Login prompt.** The call goes out at the node's prompt, never at a banner
line. Every node probed ends the prompt on the word and a colon (`login: `,
`Please enter your call: `); most leave it unterminated, K3LR ends it with a
newline. Banners name the callsign too ("At the login prompt please enter
your amateur radio callsign.", NC7J's "Enter your callsign"), and the network
splits them anywhere. So:
- the text must END on `call`, `callsign`, `login` or `password` and a
  colon, whether it is the unterminated tail or the last complete line;
- and the node must then go quiet for 300 ms. A real prompt waits for its
  answer; a banner or welcome text that only ends like one at a read
  boundary ("…use set/password:") is followed by more, which cancels it.
Answered wrongly, a call goes out before the node listens, or the stored
password goes out as a command that every reading extension then sees.

**Login.** The login succeeds at the node's first `<call> de <node> … >`
prompt and at nothing else. A node that takes the call and never shows one
fails the login: it may still be asking something, and the next command would
be the answer. An operator who turned prompts off on a node turns them back on
there (`SET/PROMPT`).

**Timing.** A command has 14 seconds from when it is asked for, under the 15
a spots hook has: past that the hook reports a timeout while the spot may
still go out. The wait behind other commands and every attempt fit inside
it. The connect, the login and the reply get five seconds each, or what is
left when that is less, and no attempt starts with under two seconds left:
the command would go out with no time to be answered. A wait the deadline
cut short is a `timeout`, never a refused login, and leaves the session
open. A session closed while a login or a command waits on it — the server
changed, the app closed it — ends them at once, and a superseded login
never reports the service as connected. A node that hangs up during the
login refuses the call, and is not logged in to again for that command:
repeated logins are how a node comes to ban a call.

**Password.** A node that asks for a password gets the one stored for it (per
`host:port`, in secure storage). With none stored, the login fails as
`needsPassword` instead of hanging.

## Lines and replies

Every line carries a `seq` that increases for the app's whole session, across
reconnects. `clusterLines({ after })` therefore never misses or repeats a
line. The scrollback keeps 500 to 5,000 lines (Settings; default 1,000).

**Subscribers.** A subscriber gets new lines through its `cluster` hook's
`onLines`, at most once a second, whatever the node's rate. A failed delivery
is not retried; the lines stay readable through `clusterLines`. A subscriber
that names patterns (`match`) is handed only the lines they match, filtered
here rather than in the runtime, so the skimmers' thousands of lines an hour
never cross to an extension that wants a few; a batch with none of them is
passed over without a call.

**Replies.** Commands go out one at a time. A command's reply is whatever the
node sent between the command and its next `<call> de <node> … >` prompt,
which includes any spots it interleaved meanwhile.

**Spots.** A spot is refused when the reply holds a refusal (`Sorry…`,
`… not in band`). That holds even when the node also echoed the spot:
**an echo never proves a spot went anywhere.** DXSpider builds from late 2021
to early 2025 keep an HF self-spot on the local node only and still echo it.
Sysop `badspotter` and bad-IP lists do the same.

**Spacing.** The host spaces spots at least five seconds apart, so an
extension in a loop cannot trip the node's flood block.

**Comments.** The host sends at most 60 characters of a comment. A node shows
30 in an 80-column `DX de` line but forwards the rest, and the aggregators
show all of it, so what matters most goes first.

## Node filters

A node filters what it sends a call, by band, spotter and the skimmers' spots,
and that cuts the lines a busy weekend sends from thousands an hour to a
few hundred. The filter belongs to the call on that node, and outlasts the
session. Code in
[`cluster_node_filter.dart`](../../app/lib/services/cluster/cluster_node_filter.dart).

**A hint, never the last word.** A subscriber names the spots it wants
(`clusterSubscribe({ filter })`). One session serves every subscriber, so the
node is set to all of them together: per field the union, and a field one of
them leaves open stays open. **A node filter must never be narrower than
what any subscriber asked for**; one that lets a few extra spots through is
fine. Subscribers narrow what they show themselves, and the app does not
narrow their lines by the filter.

- A subscriber with no `filter` has no opinion: it takes what the node sends,
  which another subscriber's filter may narrow.
- With no subscriber asking for one, the node is left as it is.
- Mode is not a field. Each program sorts a spot's mode by its own band plan,
  so a CW spot in the phone segment would be dropped. Most of the volume is
  the skimmers', and their switches cover it.
- Skimmer spots are opt-in, as on every node.

**When.** At every login, though the node keeps it, since the operator's other
client may have changed it. Again when the union changes, after the command
that is out. Each program's commands start by clearing what the call had set
there, which would otherwise narrow it further. A filter command counts as
answered only at the node's next prompt, since lines before that can be spots
from the network. A node that never answers is taken for a dead line, as for
any command, and the next session's login sets the filter again.

**Off switch.** *Set filters on the cluster* (on by default) keeps the app
from sending any filter command, since a node filter narrows what the
operator's other clients see too. Subscribers then get what the node's own
filters let through.

**Per program.** As each node answered (K3LR, W3LPL, VE7CC-1). A program
the prompt does not name gets no filter commands:

| | AR-Cluster 6.6 | DXSpider 1.57 | CC Cluster 3.397 |
|---|---|---|---|
| Prompt ends | `arc6>` | `dxspider >` | `CCC >` |
| Clear | `SET DX FILTER` | `clear/spots all` | `SET/NOFILTER`, then `SET/FILTER DXBM/OFF`: the reset puts back the sysop's band-mode filter |
| Bands | `Freq>=7000 And Freq<=7300`, the app's own band edges | `on 7000/7300,14000/14350` | only a REJECT list of band-mode pairs (`160-CW`), and only the pairs it knows per band; `PASS` is taken without an error and does nothing |
| Spotter continent | `SpotterCont=[NA]` | no continent keyword: the CQ zones with any of its stations (`by_zone 1,…,8,40`) | none (country prefixes only), so left open |
| Skimmers | in the expression: `Not Skimmer`, `Skimmer And Mode=[CW]`, `FtSkimmer` (FT spots are left out unless named) | `set/skimmer cw beacon rtty psk ft`, `unset/skimmer` | `SET/SKIMMER` or `SET/NOSKIMMER`, `SET/CW` or `SET/NOCW`, `SET/FT8`/`SET/NOFT8`, `SET/FT4`/`SET/NOFT4` |

**What extensions read.** `clusterStatus()` reports the node's `program`,
its `version` when the banner states one, and its `callsign`, kept from the
last login to it. Its `filters` hold the caller's own filter (`mine`) and,
once every command was answered, what the node was set to let through
(`node`). That is wider than `mine` where the program cannot filter on a
field. It is what the app set, not what the node holds: a filter the
operator's other client sets mid-session goes unseen until the next login
sets it again.

## Grants

Each level includes the ones before it, and the consent screen names the
strongest one declared:

| Manifest | Calls | Why it is separate |
|---|---|---|
| `requiresClusterRead` | `clusterStatus`, `clusterLines`, `clusterSubscribe`, `clusterUnsubscribe`, the `cluster` hook | logs the operator in |
| `requiresClusterSpot` | `clusterPostSpot` | a spot read worldwide as the operator's |
| `requiresClusterCommand` | `clusterSend` | any command: `ANNOUNCE/FULL` reaches every node, and `SET/PASSWORD` changes the operator's account on this one |

`clusterPostSpot` builds the command itself:
- It drops control characters, so a comment cannot carry a second command
  past the newline. Every line sent doubles a 0xFF byte, as telnet
  requires, so a `ÿ` cannot start a telnet command either.
- It refuses a call no node would take.

## Choosing a node

Settings offers the nodes below, North America first and then by region, so
an operator anywhere finds one nearby. K3LR, K1TTT, W3LPL, NC7J and VE7CC-1
were each seen to forward a spot to the whole network. The rest are listed as linked and
reachable in the [dxcluster.info](https://www.dxcluster.info/telnet/index.php)
directory, answered with a login prompt the app recognises, and ask no
registration before a spot. A node that tells callers to go elsewhere (JA2YYF)
or that requires registration (VK5GR-2) is left out.

| Node | Address | Software |
|---|---|---|
| K3LR | `dx.k3lr.com:23` | AR-Cluster 6.6, linked to W3LPL |
| K1TTT | `k1ttt.net:7373` | AR-Cluster 6.6 |
| W3LPL | `dxc.w3lpl.net:7373` | DXSpider 1.57, a current build |
| VA3MW-7 | `va3mw.dxcluster.net:41112` | DXSpider 1.57, Contest Club Ontario, Toronto |
| K5DX | `dxc.tdxs.net:7373` | AR-Cluster 4.4, Texas DX Society |
| K0XM-5 | `dxc.k0xm.net:7300` | CC Cluster, Missouri |
| NC7J | `dxc.nc7j.com:7373` | AR-Cluster 6.6 |
| N6WS-6 | `n6ws.ddns.net:7300` | DXSpider 1.57, California |
| K7AR | `k7ar.net:7374` | AR-Cluster 6.0, Willamette Valley DX Club, Washington |
| VE7CC-1 | `ve7cc.net:23` | CC Cluster |
| PY1TSP-1 | `cluster.riodxgroup.com:7000` | DXSpider 1.57, Brazil |
| PY3NZ-8 | `dxc.baependi.com.br:8000` | DXSpider 1.54, Brazil |
| CX2SA-8 | `cx2sa.net:7300` | DXSpider 1.57, Uruguay |
| GB7DJK | `gb7djk.dxcluster.net:7300` | DXSpider 1.57, its reference site, England |
| DA0BCC-7 | `dx.da0bcc.de:7300` | DXSpider 1.57, Germany |
| S50CLX | `s50clx.si:41112` | DXSpider 1.57, Slovenia |
| OK2CQR-1 | `hamqth.com:7300` | DXSpider 1.55, HamQTH's node, Czechia |
| R5ACQ-1 | `dxc.r5acq.ru:7373` | DXSpider 1.57, European Russia |
| UA0APV-1 | `ua0apv.i234.me:7300` | DXSpider 1.57, Asiatic Russia |
| ZS2EZ-3 | `cluster.zs2ez.co.za:7373` | CC Cluster, South Africa |
| JG1VGX-9 | `5925.jp:7300` | DXSpider 1.57, Japan |
| JH1RFM-9 | `jh1rfm.ddo.jp:7300` | DXSpider 1.55, Japan |
| 6L0NJ | `dxc.dx.or.kr:23` | AR-Cluster 4.4, South Korea |
| 9M2PJU-2 | `9m2pju.hamradio.my:7300` | DXSpider 1.57, Malaysia |
| VK2AZ-2 | `dx.vkspotter.com:7300` | DXSpider 1.55, Australia |
| VK4SE-1 | `vk4se.radio:7300` | DXSpider 1.57, Australia |
| ZL2ARN-10 | `zl2arn.ddns.net:7300` | DXSpider 1.57, New Zealand |

K3LR is the default. Settings shows the choice as a Cluster Server row, and
the Console as the node's name in its top row (Console, below); both open the
same Select Server dialog. It lists each node as its call in bold with where it
is across from it, and its program below in a smaller face, then Other, with
a check left of the one in use; picking
Other adds a server and port row to the same dialog. Other with no server typed
keeps the previous choice.

That server and port are the operator's to type in a settings form, since the
app connects to whatever they name, the local network included. `SET` finds
them and opens the form without the value typed after them, and neither a
command's `updateSetting` nor `host.updateSetting` writes them (`formOnly`,
[`settings_registry.dart`](../../app/lib/settings/settings_registry.dart)).

**Sort by**, at the right of the dialog's title, orders the rows by name,
distance or ping time. The rows move only when that choice is made, or when
the answer it waits for arrives, so none moves from under a click.

- **Distance** orders the rows, and each row shows how far its node is. A
  node's position is its locator from the node directory. The operator's is
  the first of: the operation in front, Chasing's location, the device's last
  fix. The dialog holds its rows back until those have answered, and opens by
  distance when one did. When none did, it opens by name and looks the
  operator's call up — its grid or coordinates, else its state's centre (US,
  Canada, Australia), else its country's centre unless the country is too big
  for that to mean anything. That can take seconds, so its answer only fills
  the distances in and lets Distance be picked; no row moves for it. The
  distance is rounded, since the location may be no finer than a state.
- **Ping time** opens a connection to every node at once and closes each the
  moment it opens, before any login; nothing is sent. Each row shows how long
  its node took, name lookup included, or No answer after three seconds; the
  rows take that order once every node has answered or timed out, with No
  answer last; until then the rows keep the order they had, and picking it
  again during a run is that same run. It is greyed out with Connect to
  cluster off, which keeps the app off every node.

A session that something wants — a subscriber, or the open Console — moves
to a newly picked node at once, without waiting out the reconnect delay.

A node that requires registration refuses an unregistered call's spot.
Registration is per node and is the operator's to arrange with its sysop.

These settings are the DX Cluster section of Settings' Spotting category. It
appears only when a loaded extension declares a cluster grant: a node nothing
posts to is a setting with nothing behind it.

**Connect to cluster** (on by default) is the operator's way to keep the app
off every node. Turned off, an open session closes at once, a connect under
way never logs in, reconnecting stops, and every send, spot and subscription answers `off`. Turned back on,
the session comes back if anything is subscribed.

## Console

The Cluster Console — Settings' Show Console row, or the `CLUSTER` command
(`spot-commands`), where the DX Cluster section shows — shows the session as it happens: every line the node
sends, every line sent (the login call, commands typed there, extensions'
commands and spots; never the password), each change of state, and each
command sent again or given up on, with why. It keeps as many entries as the
scrollback keeps lines. A command typed there goes out like an extension's,
retries included.

Its top row names the node, the setting Settings' Cluster Server row
changes, and opens the same Select Server dialog. Beside Connect it says
nothing while the session is connected or connecting, since the transcript
shows it; that an extension's need brings it up while it is idle; and why it
failed once it has.

Opening it connects nothing. **Connect** logs in and keeps the session up —
reconnecting it if it drops — while the console is open; closing the console
returns the session to the usual rules. **Disconnect** closes the session
now — or drops a connect under way — and it stays closed, even with
subscribers, until something next asks for it: only a drop the node or the
network causes reconnects on its own. A command waiting to go out again
gives up instead.

## Platforms

Desktop and mobile only. A browser cannot open a telnet connection, so on
web every call answers `unsupported`.
