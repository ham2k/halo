# Shared operations

> Status: **contract; LoFi serves steps 1–4 of §9, HaLo nothing yet** —
> [HALO-711](https://cabo.ham2k.com/halo/c/711). §4 marks what LoFi already
> serves (LOFI-69, LOFI-70, LOFI-71, LOFI-88, LOFI-72) and what is still to come. §7 is what the
> operator sees.

An operator shares one of their operations with other operators' devices.
Those devices see it, log into it, or help run it, each at the level the
owner gave it, and every copy of it stays the owner's log: it syncs through
the owner's account, on the owner's plan, and over peer links between the
devices in the room. It never lands in a guest's own account. The single
exception is the end: when the owner declares it over, a guest whose
callsign is one of the operation's station calls may keep a copy in their own
account.

Three things come first, in this order:

1. **No contact is ever lost.** Not to a device that dies, a refused write,
   a removal or the end of a sharing (§6.4).
2. **Everything works with no internet**, and with any one device gone. The
   owner shares, devices join, and the owner or a manager admits them, all
   over peer links; LoFi catches up when any of them gets online (§5.3).
3. **It holds up against carelessness and the occasional annoyed ham**
   using the app as shipped: nobody can do more than their level allows.
   It does not defend against a modified app. The data is an amateur radio
   log, with no money in it, and the cost of that defense is out of all
   proportion (§8).

This document is the contract between LoFi and HaLo, and §7 says what each
screen does with it. Nothing in §1–§6 depends on how the screens look.

## 1. Who is who

| | Is | Carries |
|---|---|---|
| **Owner** | the account the operation belongs to, and every device signed in to it | every right, always |
| **Member** | one device of another account, admitted to the operation by its join code: at once with auto-admit, otherwise by the owner or a manager | one level: `watch`, `log`, `edit` or `manage`, and a status (§4.1) |
| **Device** | one install of an app, signed in to one account | its own LoFi client and token |
| **Account tag** | `sha256("ham2k-peer-account:" + account uuid)`, first 32 hex characters | the only form in which a device ever holds another operator's account identity |
| **Device tag** | `sha256("ham2k-device:" + the device's own LoFi client uuid)`, first 32 hex characters | the identity a member, and a contact's creator, are recorded under |

**Access belongs to the device, not the account.** Each device asks to join
on its own, is admitted at its own level, and is removed on its own.
Admitting KI2D's phone does not admit KI2D's tablet. That is how LoFi grants
it (LOFI-69): an operation-scoped permission on the device's own client.

A member is shown by the **callsign of the device's current profile**, with
the device's name beneath it. The device reports both whenever it asks to
join, syncs, or says `hello` (§5.3, §6.6), so the label follows the operator
who is using it now.

The account tag is the value `peerAccountTag` already puts in a peer `hello`.
It names the owner: `sharing.ownerTag` (§4.2) is the owner account's tag, so
no member holds the owner's account uuid. LoFi computes both tags
server-side, so that its lists can be compared against peers without anyone
holding a raw uuid that is not their own.

## 2. Levels

What each level may do. LoFi enforces all of it; HaLo enforces it locally as
well, so a device never makes a write it knows the server will refuse.

| | watch<br>viewer | log<br>logger | edit<br>editor | manage<br>manager | owner |
|---|---|---|---|---|---|
| See the operation and its log | ✓ | ✓ | ✓ | ✓ | ✓ |
| Add contacts; edit and delete the ones **this device** created | | ✓ | ✓ | ✓ | ✓ |
| Edit and delete **any** contact | | | ✓ | ✓ | ✓ |
| Change the operation's attributes and refs; add or remove **break** events | | | | ✓ | ✓ |
| Add or remove **start**, **pause** and **restart** events, and the `active` and `paused` statuses they lead to | | | | ✓ | ✓ |
| Approve join requests at `watch`, `log` or `edit`; change a member between those levels; decline a request; remove a member below `manage` | | | | ✓ | ✓ |
| Grant, change or remove the `manage` level; lift a removal | | | | | ✓ |
| Add or remove **end** events, and the `completed`, `processed` and `archived` statuses | | | | | ✓ |
| Start or end sharing, rotate the join code, turn auto-admit on or off, delete the operation | | | | | ✓ |

LoFi holds every change to a record it already holds to this table, one
record at a time (LOFI-71); the member and sharing rows are §4.3's and
§4.2's (LOFI-70). The events the table names are start, pause, restart,
break and end. Any other kind, a `todo` or an imported chasing `claim`
(claims.md §9), is a contact for these rules: a logger adds its own and
edits what its device created.

**Managers are the owner's to manage.** A manager runs requests and members
below `manage`; who else manages is the owner's call alone.

**The lifecycle is split at the end.** A manager runs the operation: they
may start it, pause it and restart a paused one, and the `active` and
`paused` statuses those events lead to are theirs to write. Reopening a
finished log is the owner's, since it rewrites the end event and the
`completed` status. Declaring the log done is the
owner's. That means the end event and the three statuses on the far side of
it: `completed`, `processed` and `archived` (data-model.md §The Log Data). An
export or QSL upload from a manager's device goes out, but it does not
promote the operation to `processed`.

**Manager and up** is every other attribute on the operation record: title,
refs, callsigns, location, dates, anything an extension keeps there.
Bookkeeping the apps and LoFi stamp themselves — revision stamps, counts —
is not an attribute, and changes on any write. `sharing` is the owner's
alone (§4.2). A logger or editor
never writes the operation record at all.

**Events** are contacts with `band: "event"`. The kinds the table names
follow its rows rather than the contact rows. A **break** opens a segment and restates its
refs and callsign (contests.md §5.1.3), which makes it an attribute change.

Both kinds of row that open a segment, start and break, are a manager's to
write. So the restamp that follows a manager's change to the refs or the
callsign (contests.md §5.1.3) is theirs too.

**These rules hold changes back, never contacts.** A new contact is never
refused for its sender's level once it exists (§6.4): what the levels stop
is a device changing or deleting what it may not.

### Which device created a contact

A logger's own contacts are the ones **this device** created. Nothing records
that today:
- LoFi keeps the **last** client to write a contact (`updated_by_id`), not
  the first. An editor's fix would take the contact away from the logger who
  made it.
- A contact relayed over a peer link reaches LoFi as the relaying device's
  write.
- HaLo stamps no creator at all.

So every contact names its creator in **`data.createdBy`**: the device tag
(§1) of the device that created it. It never changes afterwards.

- A HaLo device stamps its own device tag on every contact it creates,
  shared or not. A device signed in to no account stamps nothing.
- A contact with no `createdBy` belongs to the owner. That covers everything
  logged before an operation was shared.
- On a contact it has never held, LoFi, like every peer, keeps the
  `createdBy` it arrives with, whoever carries it up (§6.4), and never
  stamps one itself: HaLo stamps every contact it creates, so a contact
  without one is the owner's, and stays so.
- Changing `createdBy` on an existing contact is refused at every level below
  owner.
- A peer names its device tag in its `hello` (`dev`, beside `acct`), so a
  receiving device can hold a logger's edits to the same rule offline.

A reinstall or a new sign-in is a new LoFi client, so it is a new device: it
joins again, and a logger cannot edit what they logged before reinstalling.
The tag is not the operator either. `our.operatorCall` says who was at the
key; `createdBy` says which device entered the row.

### Which device changed a record

A change can reach a device through others: peer links pass along what they
receive ([peer-network.md](peer-network.md) §5.1). So every version of a
contact, and of the operation record, names its maker in
**`data.changedBy`**, and a receiving device holds the change to the
maker's level, not to the level of the device it arrived from (§6.6):

```json
"changedBy": { "dev": "9c1e…", "acct": "3f9a…", "level": "edit", "at": 1764518400000 }
```

- `dev` and `acct` are the maker's device tag and account tag (§1).
- `level` is the maker's level in the operation when it made the change, as
  its own member row gave it, or `owner` on the owner's devices. Like a
  member row's `by` (§4.3), the change is judged against that level alone,
  not against what the receiver holds about the maker when it arrives, so
  every receiver judges it alike, whatever order changes and rows reach it
  in. `owner` counts only when `acct` is the operation's `ownerTag`.
- `at` is the `updatedAtMillis` of the version it made. A `changedBy` whose
  `at` is not the version's own stamp was left there by a client that does
  not stamp one, such as PoLo, which saves and resends the whole contact.
  Those clients write only on the owner's account, so the version is the
  owner's. A HaLo device that meets such a version logs the mismatch, so a
  HaLo bug that restamps without it shows up.
- A HaLo device stamps `changedBy` on every change it makes, the creation
  included, shared or not. A device passing a record along keeps the
  `changedBy` it received.
- A version with no `changedBy` is the owner's, as with `createdBy`.
- A change its maker made before it heard it was demoted counts, as for
  member rows (§8).
- LoFi reads only its `dev`, to settle a tie between two versions at one
  stamp (§6.4). It judges a change by the client that uploads it, and only
  the device that made a change, or one of the owner's devices, uploads it
  (§6.4).

Member rows name their writers in `by` instead (§4.3), and `sharing` is
written only on the owner's devices.

## 3. The life of a sharing

```
private ──share──▶ shared ──end──▶ ended
                     │
                     └─ rotate code (stays shared)
```

- **private** is every operation that has never been shared, and needs
  nothing new.
- **shared** is the only state that admits anyone: the join code is taken,
  requests are decided, members sync.
- **ended** is terminal. Members' access turns read-only at once, and their
  devices remove the operation once LoFi holds everything on them (§6.7).
  The owner keeps it as an ordinary operation of their own. An ended
  operation cannot be shared again.

Ending sharing is **not** the operation lifecycle's END. `completed` can be
reopened with RESTART; ending sharing cannot, and a log the owner has only
paused or completed stays shared.

Only the owner's devices start or end a sharing. A manager's device holds an
operation-scoped permission and cannot. An end takes effect on the device
that made it at once, and reaches the owner's other devices in the
record's `sharing`, which ends theirs as it arrives. One LoFi answers
`not_shared`, a sharing it never heard of, goes up again with each
membership refresh for 7 days: a member admitted in the room may still
carry the sharing up as live (§4.4), and LoFi would take it with no end to
follow.

**Deleting** a shared operation ends its sharing first, with the same effect
on members. Its tombstone on LoFi counts as holding everything: LoFi answers
contacts and records carried up for it as `deleted` (a 410 with that
`code`, §4.4), which the carrying device takes as handed over, so its copy purges (§6.7) and the deleted log
does not come back.

**Every step works offline.** The owner's device shares, rotates the code,
sets auto-admit and ends the sharing on its own. The owner's or a manager's
device admits members. Each step takes effect at once on the devices in the
room, over peer links (§6.6), and reaches LoFi later, from the first device
holding it that syncs (§6.3).

## 4. LoFi

### 4.1 What a request is made as

**What LOFI-69 serves.** Every device, the owner's and members' alike, talks
to LoFi through its own client, with its own token:

- **The owner's devices** hold the account-level permission on the owner's
  account they always have.
- **A member's device** holds an **operation grant**: an operation-scoped
  permission on its own client, on the owner's account, at its level. It
  reaches the operation by uuid alone (`/v1/operations/:uuid/…`) and is never
  told the owner's account uuid. Because the grant is on the owner's
  account, every plan-derived limit it meets — cutoff, cooldown, retention —
  is the owner's, by construction. Its operation-sync cursor lives on the
  grant (LOFI-18), so each device keeps its own.
- If the device's own account also holds an operation of that uuid, LoFi
  answers 409 (`own_and_shared`) until the device says which it means with
  `prefer=own` or `prefer=shared`. HaLo never makes such a copy (§6.3), so
  the app answers `prefer=shared` and reports the copy.

A grant's status is LoFi's permission status as the wire shows it, plus a
**`removed`** flag:

| Status | Means | May ask again |
|---|---|---|
| `pending` | a join request waiting on a decision | — |
| `active` | a member, at its level | — |
| `revoked` | the request was declined, or the device left | yes |
| `revoked`, `removed: true` | removed by the owner or a manager | only once the owner lets it back |

LoFi stores a removal as `banned`, which it already keeps terminal unless an
owner lifts it, and reports it as `revoked` everywhere on the wire. That
stays so for account-level permissions. The shared-operation endpoints
(§4.4) add `removed: true` to a removed grant, the separate field LoFi's
`Permission` already says a removal wants, because a device has to tell a
removal from a decline: it stops asking, and its peers refuse it (§5.3).

The screens call a `revoked` grant "declined" or "left", and a removed one
"removed".

### 4.2 The operation record

Every read of an operation (REST, sync, push) carries a `sharing` object,
null while private:

```json
"sharing": {
  "state": "shared",
  "since": "2026-09-25T14:00:00Z",
  "endedAt": null,
  "ownerCall": "KI2D",
  "ownerTag": "3f9a…",
  "autoAdmit": null
}
```

`autoAdmit` is `"watch"` when a device holding the join code is let in as a
viewer without asking, and `null` when every join waits for the owner or a
manager (§5).

Only the owner's devices write it, through the sharing endpoints (§4.4) or,
offline, over peer links (§6.6). A member's write to it is refused, and a
client echoing it back inside `data` changes nothing. The join code is not
in it: the operation record goes to every member and down every push
channel, and the code is for the owner and managers to hand out.

The operation push carries the owner's account uuid today; `ownerTag`
replaces it, so no member is told it.

### 4.3 Member rows

Who is in a shared operation is a list of **member rows**, one per device,
kept and synced the way contacts are: through LoFi, and over peer links
between the devices in the room. Each row carries:

| Field | |
|---|---|
| `deviceTag` | the device (§1) |
| `call`, `deviceName`, `note` | what the device says about itself, written only by that device |
| `status` | `pending`, `active`, `declined` or `left` |
| `level` | `watch`, `log`, `edit` or `manage`, while `active` |
| `removed` | true once the owner or a manager removed it |
| `requestedAt`, `lastSeenAt` | for showing |

A row is sent with its real status, `declined` and `left` included. The
grant it writes reports both as `revoked` (§4.1).

**On the wire** a row carries, beside its values, a stamp per field and a
writer per decision:

```json
{
  "deviceTag": "2743…", "status": "active", "level": "log", "removed": false,
  "call": "N0CALL", "deviceName": "Galaxy", "note": null,
  "requestedAt": "…", "lastSeenAt": "…",
  "at": { "status": 1764518400000, "level": 1764518400000,
          "call": 1764518100000 },
  "by": { "status": { "dev": "9c1e…", "level": "manage", "saw": "watch" },
          "level":  { "dev": "9c1e…", "level": "manage", "saw": "watch" } }
}
```

- `at` is when the field was written, in millis on the writing device's
  clock. A field without one is not being changed.
- `by` is the writer of `status`, `level` and `removed`: its device tag, its
  level, and the level it saw on the row. A device relaying a row sends the
  writers it received, never itself.
- `call`, `deviceName` and `note` carry no writer, since only the device
  itself writes them.
- A decision LoFi makes on the owner's word, auto-admit, has `dev: "lofi"` at
  `owner`.
- `at.closed` is when the row last became `declined` or `left`. Every
  receiver keeps the later of its own and the one it is sent, whatever else
  it takes from the row.
- A `pending` row's level is `watch`, whatever it held before, and that is
  the level a writer saw on it. So a former manager asking back in is
  approved at `watch` unless someone names a level, and only the owner names
  `manage` (§2).
- A value the receiver does not know, such as a status a newer build added,
  is refused as `invalid_value`, from any writer, the owner's included. It
  costs that field and nothing else.

A stamp later than the receiver's own clock counts as the moment it
arrived, so a device whose clock runs ahead cannot pin a value. LoFi applies
the same rule to the `at` of a sharing change (§4.4).

**Who writes what** is §2's table, checked by LoFi and by every device that
receives a change, exactly as for contacts:

- **the device itself** files its request (`pending`, from no row,
  `declined` or `left`), leaves (`left`), and keeps its own `call`,
  `deviceName` and `note` current;
- **a manager** approves, declines, changes levels between `watch`, `log`
  and `edit`, and removes, for rows below `manage`;
- **the owner's devices** do all of that at every level, and are the only
  ones that clear `removed`.

**Each change carries the level its writer saw** on the row, and its
writer's own level, and is judged against those alone, not against whatever
the receiver holds when it arrives, nor what it has heard since about the
writer. So every receiver judges a change alike, whatever order changes
reach it in. A
manager who removed a logger the owner had meanwhile promoted removed it
everywhere, and the owner lets it back in.

**Changes merge field by field, last write wins**, on the same revision
stamps contacts use. One exception: **a removal sticks**. Once `removed` is
true it stays true, whatever arrives later, until one of the owner's devices
clears it with a later write. And **an `active` status beats a `pending`
the device filed itself**, whatever their stamps, so a device asking again
never loses an approval it had not heard of yet. Only an approval stamped
after the row's `at.closed`, though: one made before the device last left
or was declined it had heard of, and a copy relayed late must not let it
back in. A removed device's own writes to its row change nothing but its
`call`, `deviceName` and `note`. **`removed` overrides `status`**
everywhere — grants, peer admission and the write gate — so a row that is
`active` and `removed` is removed.

**Auto-admit** is written straight into the row. A request that reaches one
of the owner's devices or a manager's, with the current code, while that
device sees auto-admit on, becomes `active` at `watch` there. LoFi does the
same for a request it takes through `join` (§4.4).

### 4.4 Endpoints

Paths are under `/v1`. `:uuid` is the operation's. **Owner** means a client
with an account-level owner permission on the operation's account; **manage**
a member device with an active grant at `manage`; **any** any signed-in
client. Each row says whether LoFi served it before this work (**exists**)
or this work adds it (**new**), and which card serves it; a **new** row with
no card is still to come (§9).

**Sharing — owner**

| | |
|---|---|
| `POST operations/:uuid/sharing` | **New**, served (LOFI-70). private → shared. `{code, autoAdmit, at}`. The owner's device minted `code` (§5.1). LoFi keeps it, unless another live sharing holds it, in which case it mints another and returns it. Once shared, a second start from another of the owner's devices is a rotation: the later `at` decides the code and `autoAdmit`, and the caller gets the current state back. |
| `PATCH operations/:uuid/sharing` | **New**, served (LOFI-70). `{autoAdmit: "watch" \| null, at}`. Turning it on admits every pending request as a viewer, so nobody who asked before the switch waits behind someone who arrived after it. The owner's device that turns it on admits the waiting requests it holds the same way, so the switch takes effect with no internet. |
| `GET operations/:uuid/sharing` | **New**, served (LOFI-70). `{ sharing, code }`. Also open to `manage`, which needs the code to show a QR. |
| `POST operations/:uuid/sharing/code` | **New**, served (LOFI-70). `{code, at}`. A new join code from the owner's device, with the same collision rule. The old one stops admitting and taking requests at once and is free to be minted again. Members and pending requests stand. |
| `POST operations/:uuid/sharing/end` | **New**, served (LOFI-72). `{at}`. shared → ended. Terminal: a second end, from another of the owner's devices, changes nothing, and a private operation answers 409 `not_shared`. Frees the join code. Every member device hears it on its own client's channel (§4.5). |

`at` is when the owner's device made the change, which may be hours before
it reaches LoFi (§3). LoFi keeps the later of two changes to the same
setting, by `at`, and reads an `at` later than its own clock as the moment
the change arrived. An end is the exception: it is terminal over any change
that reaches LoFi after it, whatever its `at`, and `PATCH sharing` or
`sharing/code` on an ended sharing answers 409 with `code: "ended"`, which
the owner's device takes as the end.

**Members**

| | |
|---|---|
| `GET operations/:uuid/members` | **New**, served (LOFI-70). Owner, and any member. `{ owner: {call, accountTag}, members: [ {deviceTag, call, deviceName, note, level, status, removed, requestedAt, lastSeenAt} ] }`. Every row goes to everyone, so a member's device hears of a removal; `call`, `deviceName` and `note` of rows that are not `active` go only to owner and `manage`. Supersedes `participants`. |
| `PUT operations/:uuid/members/:deviceTag` | **New**, served (LOFI-70). A change to one row, made on the writing device or relayed from another, checked as §4.3 says. Rows also ride operation sync (below), so a device offline sends its changes with everything else. |

LoFi writes each device's grant to match its row, once the device's tag
names a client. A tag that names no client LoFi knows is refused as
`unknown_device`, and the device sends the row again later: every device
tag is a LoFi client's, so LoFi has usually just not heard of it yet. `PUT`
answers `{member, refused}`, where `refused` names each field LoFi did not
take, with its reason (`not_allowed`, `owner_only`, `not_owner`,
`removed`, `invalid_value`), and `member` is LoFi's row, which the device
takes in their place.

**Joining and leaving — any**

| | |
|---|---|
| `GET shared_operations` | **Exists**, with changes. This client's operation grants: `[ {operation, permission: {level, status, removed}, copy} ]`, where `operation` is a summary (uuid, title, stationCall, `pushChannel` while the grant is active, `sharing`) and `copy` is `null`, `"eligible"` or `{operation: <uuid>}` (§4.6), served (LOFI-72): only an `active` grant that is not removed, of a sharing that ended on an operation not deleted, is offered one. Before this work it listed `pending` and `active` grants. **New**, served (LOFI-70): `revoked` ones, removed or not, and grants of ended sharings, each until its device says it has purged the operation (§6.7); `removed`; the device's own member row; and `?uuids=`, which asks about particular operations and answers `none` for one this client holds no grant on, saying nothing about whether it exists. |
| `POST shared_operations/join` | **New**, served (LOFI-70). `{code, call, deviceName, note?}`. The code alone names the operation. A device whose row is already `active` gets that row back unchanged. Otherwise, with auto-admit on, its row is `active` at `watch` at once; without it, `pending`. A declined or departed device asks again; a removed one is refused. Returns the entry `shared_operations` lists. Refused when no live sharing holds the code, when the caller is past the rate limit (§5.1), when the caller is one of the owner's clients, or when it is signed in to no account (§5.2). A sharing started offline has no code on LoFi yet, which is why the app tries nearby devices first (§5.3). |
| `DELETE shared_operations/:uuid` | **Exists**, with changes. Leave: the row becomes `left`, and the device may ask again. A removed device stays removed. **New**, served (LOFI-70): `{purged: true}` tells LoFi the device has purged the operation (§6.7), and LoFi stops listing the grant. |
| `POST shared_operations/:uuid/copy` | **New**, served (LOFI-72). §4.6. Returns the entry `shared_operations` lists, its `copy` naming the copy. Refused with 403 and a `code`: `not_ended` before the sharing ends, `deleted` for a log its owner deleted, `no_account` to a device signed in to none, and `not_eligible` to any other the listing offers none. |

There are no invites. Every way in is the join code, and every level above
viewer is given by a person after the device is in.

**Inside the operation — member devices, with their own token**

| | |
|---|---|
| `POST operations/:uuid/sync` | **Exists** (LOFI-18), with these changes. Member rows ride it beside the operation and its contacts, as `members: [row]` each naming its `deviceTag`, in both directions: a pull returns every row, and any other round returns the rows it carried, so a device whose change was refused, lost to a newer one or had its stamp clamped takes LoFi's row at once. A refusal also comes back under `errors.members[deviceTag]`. Once the sharing has ended, every row is refused there as `ended` (LOFI-72), and so is a `PUT members` (409): no row changes after an end, and the device stops carrying them. **`watch` pulls** (LOFI-72): a viewer syncs as any member does, and each change it sends to the operation or a contact LoFi holds is refused, one record at a time; its own member row it keeps current as any device does (§4.3). A **contact LoFi has never held** is taken from any device holding a live grant (LOFI-71, LOFI-72), and from any signed-in client, whatever its grant, level or status (LOFI-88), with the `createdBy` it carries (§6.4): a device that signed in again as a new client still hands over what it held. When a device that wrote the sharing or a member row, the owner's or a manager's, was lost before syncing it (§6.4), a member's device carries it up after a 404, and LoFi keeps it from any signed-in client too (LOFI-88): an **operation LoFi has never held**, a **`sharing`** for an operation whose own is null, and **member rows LoFi has never held**. It keeps them as **proposed**, filed under the account whose tag is `sharing.ownerTag`, and acts on nothing in them until one of that account's own devices confirms them by uploading the operation in account sync, which it does once its operator accepts them (below) or when it held the operation all along: no grant is written, and nothing is attached to an operation LoFi already holds. A tag travels in the clear, so it may only ever route data to an owner, never grant anyone access to the owner's account. Every contact carried up for a proposed operation is kept with it, so none is lost while the owner is away; once confirmed, it is an operation like any other, and the member rows' grants are written. A `sharing` carried up this way has no join code, since members never hold it: `join` through LoFi refuses until one of the owner's devices syncs its code, and joins in the room go on as before. One of the owner's devices that holds a shared operation with no code, because none survived, mints one, as a rotation. Every **change** to a record LoFi holds is held to §2 for the device's current level, one record at a time (LOFI-71), except member rows, judged by the levels they carry (§4.3). A contact the device carries up as never held that LoFi already holds is a no-op, with nothing to refuse. A `sharing` carried up for an operation that already has one changes nothing: the owner's devices make that change themselves, through the sharing endpoints, once they hold it (§6.6). **The intake** runs for a device with no live grant on the operation (LOFI-88): a device whose row is pending, declined, left or removed, or a new client with no grant at all. Its records go to the account its own grant on the operation is on, whatever the grant's status, and failing that to the account `sharing.ownerTag` names, so a device with no grant sends the operation, with its `sharing`, beside its contacts. The answer is the 404 such a device always gets, carrying `taken: {qsos: [uuid], members: [deviceTag]}` and `proposed: {operation, sharing, qsos: [uuid], members: [deviceTag]}`. The device treats both as records LoFi holds: a proposed contact is kept, and is not carried up again. `taken.qsos` lists every contact LoFi holds once it answers, stored by this request or before. A contact LoFi would refuse comes back under `errors.qsos[uuid]` instead, and a contact in neither list stays with the device, which carries it up again: none is dropped on a guess. The payload carries the device's current `call` and `deviceName`, as `device: {call, deviceName}`, which update its row. For a shared operation its owner deleted (§3), any device but the owner's is answered 410 with `code: "deleted"`, grant or not (LOFI-72). The contacts it carries that LoFi never held are stored under the deleted log first, hidden with it, so an owner who restores the log loses none, and `taken.qsos` lists every contact LoFi holds. Nothing else it carries is wanted any more (§6.7). A deleted operation whose sharing is still live, as one shared before its own upload arrived, is not answered this way. |
| `GET`/`PUT operations/:uuid`, `…/qsos` | **Exist.** The same rules, with two differences: they never answer 410 `deleted`, so a change to a deleted log's records is refused as `ended`; and a viewer's new contact is a bare 403, as `qsos` create and batch need `log`. HaLo uses operation sync, which has neither. |

**What waits on the owner — the owner's devices**

| | |
|---|---|
| `POST sync` (account sync) | **Exists**, with this change, served (LOFI-88): every answer to one of the owner's own devices carries `proposed_operations: [ {uuid, title, stationCall, held, sharing, qsos, members} ]` while members' devices have carried up records for an operation of that account that are waiting to be confirmed. `held` says whether LoFi holds the operation itself; `qsos` and `members` count what waits. Uploading the operation confirms them, whether LoFi takes the upload or finds it no newer than its own: the newest copy of each contact LoFi never held is added to it, or an older copy should LoFi refuse the newest, the carried `sharing` with the latest `since` is adopted if the operation has none, and the member rows are judged by the levels they carry (§4.3) and their grants written. What LoFi cannot take yet stays waiting for the next upload. |
| `GET proposed_operations/:uuid` | **New**, served (LOFI-88). The owner's own devices only. `{uuid, operation, sharing, members, qsos}`: the newest copy of the operation and of each contact, the `sharing` a confirmation would adopt, and every carrier's copy of each member row, since rows merge field by field. What the app shows its operator before uploading the operation. |

A device with no grant on the operation gets 404 there, as LOFI-69 answers
today, so it learns nothing about whether the operation exists.

**A refused change** names its reason (`not_allowed`, `owner_only` for
what only the owner may do, or `ended` for any change from a member once
the sharing has ended, §4.6) and carries LoFi's version of the record. In
sync, and in a batch route's per-row error, that is `current`, beside the
reason under `errors.qsos[uuid]` or `errors.operations[uuid]`; the single
REST routes answer 403 with it under the key they answer with on success,
`operation` or `qso`. An upload at the revision LoFi holds but with other
data is two edits in one millisecond: when LoFi's copy wins the tie (§6.4),
sync answers it the same way, with `same_revision`. The device takes
LoFi's version whatever the stamps, since its own refused copy is always
the later one or the tie's loser, and marks it synced; for a refusal it says so to the operator with
`ErrorReportingService.report(notice:)`, since an edit they made did not
stand. `ended` refusals are told once per operation, not once per record:
the operation turning read-only already says why. Nothing stays dirty forever, and nothing refused is ever a contact
LoFi did not have.

Two refusals carry no record. `outside_grant` names a contact LoFi holds
under another of the owner's operations: the owner moved it, and the
device drops its copy from this operation. `unusable_payload` is a record
LoFi could not read at all; the device reports it to `ErrorReportingService`
and stops sending it until it is edited again. `not_owner` (§4.7) refuses
another owner's shared operation, or a contact of one, in account sync: the
device keeps the contact, which belongs in operation sync, marks it settled
for account sync, so it is not sent there again, and reports the refusal
once to `ErrorReportingService`, since HaLo never sends one there. A
write refused for the level as a whole, before any record is read (a
viewer's REST `qsos` create or batch), is a bare 403, which the write gate
(§6.2) keeps a device from sending.

### 4.5 Push

Channels stay public-by-name. A removed member who kept a channel name keeps
receiving it, which was accepted with LOFI-7. An operation's channel is keyed
on its account and its uuid (LOFI-69).

| Channel | Event | When |
|---|---|---|
| the member device's **own client** | `shared_operation` (the `shared_operations` entry) | its grant is created, approved, re-leveled, declined or removed; the sharing ends; a copy is ready, on every device of the account that holds a grant |
| **operation** | `operation` (with `sharing`) | as today, and on every sharing change |
| **operation** | `member` (the row, without `call`, `deviceName` and `note` unless it is active) | any row changes |
| owner's **account**, and each manager device's **own client** | `member` (the whole row) | the same, so the owner's and managers' devices hear a request, with who it is, when the operation is not open |

### 4.6 Ending and the copy

`sharing/end` makes every grant read-only for changes: each is refused as
`ended`, from every member, managers included, and pulls go on. LoFi still takes
contacts it has never held from member devices (§6.4), and
`shared_operations` keeps listing the ended grant, with its `copy` state,
until its device says it has purged the operation (§6.7).

A member device is **eligible** for a copy when its account's callsign,
reduced to its base call, is one of the operation's station calls, each
reduced the same way, so a portable suffix or a location prefix on either
side matches. Those are the calls the operation lists — `data.stationCall`
and `data.stationCallPlusArray`, where the apps keep several calls; a
`stationCall` written before that may itself be a comma-separated list —
together with the distinct `our.call` of its live contacts. The second half is how LoFi sees a
per-segment callsign (HALO-510): the restamp rewrites a segment's contacts,
and LoFi knows nothing of segments otherwise.

`POST shared_operations/:uuid/copy` from an eligible device clones the
operation and all of its live contacts into **its own account** under new
uuids. No device is its writer, so every device of the account pulls it,
the asking one included. `createdBy` and `changedBy` are cleared on every
record of it: they name the original's devices and owner, and on the copy
every record is its new owner's.
`sharing` is cleared on the copy, and `data.copiedFrom` names the original
operation and its owner's call. The copy reaches every device on that
account through ordinary account sync. Asking again, from that device or
another device of the same account that held a grant, returns the same
copy, unless the account has since deleted it. A log its owner deleted is
offered no copy.

The copy is the whole log, not one call's share. Several calls in one segment
each owe a complete submission (HALO-507), and HaLo's export fan-out already
takes each call's part.

### 4.7 A guard on the other side

`POST /v1/sync` refuses an operation, and any contact of one, whose `sharing`
names an owner other than the caller's account, as `not_owner` with no
record. HaLo never sends one (§6.3).
The guard exists so that an older build, or a bug, cannot make a second copy
of somebody else's log inside a member's account. It goes by the operation's
`sharing`, not by the caller's grant, so it also stops a member's other
device, which holds no grant, from uploading a log it got from a peer. The
`sharing` is the one the payload carries, or else, for an operation or
contact whose operation the payload sends with no `sharing` or not at all,
the one LoFi holds for that uuid under another account, unless the
caller's account holds an operation of that uuid itself. An operation LoFi
holds only as proposed (§4.4) is not looked up: that needs a lost owner and
a build that breaks §6.3 at once.

## 5. Discovery

Discovery hands out one thing: the **join code**. Holding it lets a device
ask to join, or, with auto-admit on, join as a viewer straight away. It never
grants more than `watch` by itself; `log`, `edit` and `manage` are always a
person's decision, made after the device is in.

### 5.1 The code

The code is **six characters**, short enough to read aloud across a field
day table and type as `JOIN K7Q2XM`. Its alphabet is Crockford's base32: the
digits and the capital letters except I, L, O and U. Typing it ignores case,
spaces and hyphens, and reads O as 0 and I or L as 1, so a code copied by
hand, or typed the way the Sharing panel groups it (`K7Q 2XM`), still
matches. That gives about a billion codes.

The owner's device mints the code at random when the sharing starts, or when
the owner rotates it, whether it has internet or not (§3). LoFi adopts it
once that device syncs. If another live sharing holds it, LoFi mints a
replacement, and the owner's devices show the new one from then on. Members
already admitted are unaffected, since admission does not depend on the code.
A code is freed when the sharing ends or the code is rotated. The code alone
names the operation, so every carrier below holds the same six characters
and nothing else is needed to join.

A short code is a guessing target, so **`join` is rate-limited**. LoFi counts
wrong codes, never right ones. Past 10 in an hour from one account, `join`
refuses that account every code, right or wrong, for the rest of the hour,
or the limit would only slow a guesser down. Past 30 in an hour from one IP
address, it refuses every code from accounts at that address that have
themselves sent three or more wrong ones in the hour, and lets the others
through, so a crowd behind one venue's or carrier's address still joins, a
typo or two included. A code for a sharing LoFi has not heard of yet, one
started offline, reads to LoFi as wrong; the app tries nearby devices first
for exactly that reason (§5.3). A refusal is 429
with `Retry-After`, and the app says when to try again.

What a guess wins depends on auto-admit. With it off, a guessed code only
files a request the owner sees under the guesser's callsign and can decline.
With it on, it admits a viewer (§8).

A peer link has nothing to guess: the code is already on the air in every
beacon and `sharing` message that carries `share`. A device answering joins
over a peer link takes at most 10 an hour from one device.

### 5.2 Carriers

| Carrier | Holds |
|---|---|
| Typed in the command bar | `JOIN K7Q2XM` |
| QR shown by the owner or a manager | `com.ham2k:///join?code=K7Q2XM` |
| A link sent by message | the same |
| LAN beacon | `share: {op, code, title, call}` |
| A peer's `hello` and `sharing` messages, over LAN or BLE | the same `share` |

A device puts `share` on these only while the open operation is shared
**and** the device is the owner's or a manager's.

BLE needs the session messages because a BLE advertisement cannot carry it:
iOS lets an app advertise its service uuid and nothing else, so every BLE
device dials every advertiser it sees and identifies itself after connecting
(`peer_ble_transport.dart`). A session hears its peer's `hello` once, so
`share` also rides the `sharing` message a device sends whenever what it has
open changes; a share started, rotated or ended mid-session reaches a BLE-only
peer that way. Both cross before the device confirmation (§6.6), which is
what lets a stranger's device read `share` at all. They hold nothing the
beacon doesn't already put on the air. `op`, `title` and `call` are for the
list a joining device shows (§7.3); joining uses only `code`.

**Auto-admit and the beacon together** let anyone nearby with a Ham2K account
watch the log. That is the point of it for a public event, and the setting's
wording has to say so. Auto-admit is off unless the owner turns it on, and
only the owner can.

A join code needs a device signed in to an account: a member is a LoFi
client, and shows in the member list by its callsign. Watching with no
account at all is a different idea, LOFI-31's spectator link.

HaLo has no QR scanner. A code is read by the phone's camera and arrives as a
deep link, as `link_client` does today.

### 5.3 Without the internet

A join works when neither device can reach LoFi, as long as the joining
device and an owner's or manager's device share a peer link, LAN or BLE.

1. The joining device holds a code, typed or scanned. If a `share` it hears
   nearby carries that code, it joins through that device, which works with
   or without internet. Otherwise it asks LoFi (§4.4). With neither, the
   command says so (§7.3).
2. It sends `join {code, call, deviceName, note}` to the device that put the
   code on the air. Its device tag is the `dev` in its `hello`. Its call and
   name are its own word (§8). The receiving device takes the request only
   for the operation it advertises, and only while the code is its current
   one, and writes the device's row as `pending`.
3. With auto-admit on, the receiving device admits it at once (§4.3).
   Otherwise the request shows in the Sharing panel (§7.2) of every owner's
   and manager's device in the room, and any of them decides. A removed
   device is refused; one that was declined or left may ask again.
4. **The receiving device answers** at once with `joined {op, sharing,
   row}`, the row as it stands, waiting or let in. A request still waiting
   is the joining device's own change, which it keeps to carry up to LoFi
   too: until LoFi has it, LoFi's word on the row, a decline of an earlier
   request perhaps, does not replace it there (§6.6). A decision made later,
   on whichever device, reaches the joining device in the room's member
   rows (§6.6) the next time it meets one of the owner's devices or a
   manager's carrying it (peer-network.md §5);
   a removal too, which counts on its own, since a removed row takes no
   request after it. A refusal before any
   decision (code no longer current, own operation, removed) says so
   instead, and so does a failure on the receiving device (`unexpected`):
   a joining device that hears nothing waits out its time and asks LoFi,
   which may not know a code made offline. A joining device that LoFi
   tells it has the wrong code, after a device nearby with that code on the
   air did not respond, says the device did not respond. A manager's answer
   carries the manager's own row, which the joining device takes on the
   answering device's word, as it takes its membership: it holds no member
   row yet, takes the room's rows only from the owner's devices and members
   it knows as active, and could not judge the row by its writer, since
   LoFi keeps no account for the owner who made the device a manager. A link dialled only for the join, refused or
   unanswered, is closed rather than left waiting to pair. Filing a request
   and admitting it under auto-admit are one change, so the room never
   sees as waiting a request already let in. The joining device takes
   `joined` from the device it sent `join` to, for that operation, and
   takes its own row from any peer,
   judged by the writer the row carries (§4.3), so a join does not stall
   when the device it asked leaves the room, and a row passed along by a
   device of any level still counts. The answer only lets the device in, or
   leaves it waiting: one that says the sharing ended or the device was
   removed, or that names another owner than the one the device knows, is
   dropped, and a device already in keeps its status and level, which only its
   own row changes. One for an operation shared from the device's own
   account is refused there as `own_operation`, whatever the answer says of
   its owner, since the answering device chose which operation it put on the
   air. A copy held under no sharing does not stand in the way of a join. An admitted device gets a `SharedOperations` row from it
   and is served the operation at its level (§6.6).
5. The row travels to the owner's and managers' other devices over peer
   links (§6.6), and up to LoFi from the first of them to sync (§6.3). From
   then on the member's device syncs with LoFi on its own token whenever it
   reaches the internet.

A site with no internet at all still takes new members, and every contact
reaches LoFi through the first device holding it that gets online (§6.4).
What waits for the internet is a member's own sync with LoFi, and the copy.

## 6. HaLo

### 6.1 What a device keeps

The operation itself and its contacts live in the ordinary `Operations` and
`Qsos` tables, whatever their origin, so every view, export and scorer works
on a shared operation unchanged.

A new device-local table, **`SharedOperations`**, never synced, holds one row
per operation this device holds a sharing role in:

| Column | |
|---|---|
| `uuid` | the operation |
| `role` | `owner` or `member` |
| `level`, `status`, `removed` | this device's own row (§4.3); null for the owner |
| `state` | `shared` or `ended` |
| `ownerTag`, `ownerCall` | from `sharing` |
| `code` | on the owner's and managers' devices only |
| `pendingSharing` | on the owner's devices, the start, rotation or auto-admit switch made here that LoFi has not taken yet, and its `at`; a switch beside a start or rotation keeps its own `at`, and goes up after it |
| `learnedFrom` | `lofi` or `peer`, and for `peer`, since when LoFi has not known the operation (§6.3) |
| `copy` | `null`, `eligible`, `taken`, `declined` |

Member rows (§4.3) live in a table of their own, **`SharedMembers`**, with
the same synced and dirty bookkeeping contacts have, so they go up to LoFi
and across peer links the way contacts do.

A `pending` row with no operation behind it yet is a request waiting on an
answer. The operation list's **Shared** group (§7.4) holds every operation
with a `SharedOperations` row: the owner's own while shared, and every
member's, whatever its status, until it is purged. The ordinary list
excludes them all. Once a sharing ends, the owner's operation returns to the
ordinary list; a member's stays in the group, read-only, until it leaves the
device (§6.7).

### 6.2 The write gate

`WritePolicy` is already the single place a write is refused, and a shared
operation is the reason it was built for. For an operation with a `member`
row it refuses:

- everything but what §4.3 gives a device on its own row, when the sharing
  has `ended`, the row is not `active`, or the level is `watch`;
- at `log`, a change to a contact whose `createdBy` is not this device's;
- below `manage`, any write to the operation record, and any write to a
  start, pause, restart or break event, adding, changing or removing it;
- below owner, any write to an end event, and the `completed`, `processed`
  and `archived` statuses;
- below owner, a change to an existing contact's `createdBy`;
- any change to a member row that §4.3 does not give this device.

The owner's own devices meet no new refusal.

**Writes the app makes on its own** are skipped on a member's device, not
refused. The revert to `active` when a contact arrives, the revert from
`processed` to `completed` when a contact in an uploaded log is edited (the
uploaders' sign that an upload went stale), and the promotion to `processed`
after an export, are the owner's device's job (data-model.md §The Log Data). It
runs both reverts for contacts and edits it **receives**, as well as those made
on it. The owner's device runs the revert for contacts it **receives**, from
peers or sync, as well as those entered on it, but only for a contact whose time
is later than the moment the operation's current status was written: a contact
logged before a pause or an end, arriving late, reopens nothing. Today only
contacts entered on the device reach that revert. The rest of HALO-460's sweep,
deriving the status and archiving a processed log, still runs on the owner's
devices. Its silence rule, which pauses a log nobody has logged into, does not
run on a shared operation: twelve hours with nothing logged on one device says
nothing about the others, and a sweep-paused log would lock out loggers who
cannot reopen it. A shared operation pauses only when the owner or a manager
pauses it, and a member below `manage` then sees the lifecycle read without the
reopen-by-typing (§7.5). `WriteRefused` exists to reach an operator who asked
for something. Raising it from a background pass would surface an error nobody
caused. The same goes for the app's other writes of its own on a member's device:
following GPS moves the operation only where the device may change its record,
a serial another position reports as taken is marked only on a contact the
device may change, and a manager's save restates the operation on every segment
row but the end of the log. The owner's devices restate that one when the
manager's revision reaches them.

The logging panel locks where the gate would refuse: on a member's device that
may write nothing, and, at `log`, on a contact another device created. It says
why in place of the contact's details, as it does for a travelled clock.
Uploads to a confirmation service are refused before anything is sent below
`manage`: the upload writes its record to the operation, and a member's copy of
the log may lack what the others logged. An upload of a callsign's whole log
leaves those operations out. A lifecycle command is judged before its first row,
since each writes several, and so is the operation details dialog, which writes
the contacts before the operation. A file import is refused below `manage`
before the file is read, from the operation's menu or a file dropped on it,
and again once the operator confirms it: below `manage` a member logs and
edits contacts, and bringing in a whole log file is running the operation. An
import, or a pull from a service, that matches a contact the device may not
change counts it as already logged and merges nothing into it, rather than
have the whole file refused. For a file, from either view, that includes
every contact in a shared operation the device is a member of below
`manage`; a pull merges into what the level allows. A contact
another program sends into an operation the device may not log into stays
waiting, with the reason as a notice.

A member's own operator call is the one write to the operation a member below
`manage` still makes, since naming who is at its own key is any logger's to
do. Written to its seat in the record, LoFi would refuse it, so it stays on
the device (`localData.ownOperatorCall`), where it outranks the seat. The other
devices learn it from the contacts it logs, which carry `our.operatorCall`. A
device that may write the record writes the seat and drops its own word.

The operation's header follows the same lines. Tapping it opens the setup
sheet on a manager's device and the owner's; a logger or editor gets an
**Operator** dialog holding that call alone, and a viewer gets nothing. A
shared operation never opens the sheet by itself, not even as the first
operation a device ever opens: what its operator would fill in there is the
owner's. The operation's exports move everyone's contacts at once, so they
are offered from `edit` up; below it they show disabled. Its ADIF import is
offered from `manage` up, as the import itself is refused below it. A
dropped ADIF file is offered to the operation at every level, so a member's
file meets that refusal rather than going elsewhere unexplained.

### 6.3 Sync

- **Account sync** never selects an operation whose `sharing.ownerTag` is
  not this account's, or a contact of one. That filter, in `unsyncedBatch` on
  both tables, is what keeps the log out of a member's own account. It goes
  by the operation's `sharing`, not by the `SharedOperations` row, so it also
  holds on a device that got the log without holding a grant. It is not a
  check at the push. By the same test, a file imported into such an operation
  is recorded nowhere, and a merge from any import into one of its contacts
  names no file (imports.md §3).
- **Operation sync** runs a round per `SharedOperations` row with role
  `member`, whether or not LoFi knows the grant yet,
  through a new transport call, on the device's own token, with its own
  cursor kept per operation. It pushes what §6.4 says this device uploads,
  member rows included, and pulls at every level. The changes this device
  made go up whatever its level, and after a demotion, a removal or an end
  too, so what it logged reaches LoFi however the membership went; a change
  LoFi refuses comes back as LoFi's copy, which the device takes. Inbound
  records go through `mergeFromSync`, as account sync's do. A log cleared
  under its cursor, as a full resync clears every log, is pulled from the
  start again. A 404 means LoFi does not know this
  device's grant yet (below), not that the operation is gone, and starts the
  recovery §6.4 gives for a lost owner's or manager's device. A 410
  `deleted` means the owner deleted it: the device ends the membership as
  for an ended sharing, with no copy, and purges (§6.7).
- **Membership refresh** reads `shared_operations` at each loop while the
  device holds a membership, and whenever a `shared_operation` or `member`
  event arrives. A device holding none reads it at start and every 15
  minutes, for a grant whose push it missed while offline, rather than
  adding a request to every device's every loop. The owner's devices read
  the member rows of each operation they share at the same moments.
- **A membership learned over a peer link** stands while LoFi has not heard of
  it: LoFi not knowing it usually means only that no device holding the row has
  synced yet. It ends when a row says the device was removed or the sharing
  ended, or when LoFi answers 404 once 7 days have passed on the real clock
  since the device learned it, whether or not the app ran every day of them.
  Ended that way, it comes back if LoFi lists it later. Even then the device
  keeps what LoFi lacks (§6.7).

### 6.4 Never losing a contact

Every rule here is for one thing: a contact entered on any device reaches
LoFi, as long as some device holding it ever gets online.

- **Every device carries up every contact LoFi has never held**, whatever its
  level or status, the owner's devices and members' alike, keeping the contact's
  `createdBy`. LoFi takes it from any signed-in client (§4.4). So when the
  device that logged a contact dies, any device it reached over a peer link
  still gets it to LoFi. A record sent over a peer link says whether the sender
  knows LoFi holds it (`held`, from the sender's own synced state). One that
  arrives without it is marked to be carried up as never held, until LoFi
  confirms it; if LoFi already had it, that upload is a no-op (§4.4).
- **Changes are carried up by the device that made them**, and by the
  owner's devices, which carry up everything they received from peers,
  exactly as the owner's own devices relay for each other today. That is why
  the owner's device holds every change to its maker's level on the way in
  (§6.6). A member's device does not carry up others' changes to contacts:
  LoFi judges a contact change by the device that sends it, and would
  refuse a logger relaying an editor's fix.
- **Member rows and sharing changes are carried up by every device that
  holds them** and knows LoFi lacks them, whoever made them. Rows carry
  their own judgment (§4.3, §4.4), so the carrier does not matter: a
  manager's approval in the room reaches LoFi through any device that saw
  it, even if the device that made it dies first. A sharing LoFi has never
  held waits for one of the owner's devices to confirm it (§4.4); a change
  to one it holds, such as the owner's end of the sharing, reaches LoFi
  from the owner's devices, any of which can take it from the room
  (§6.6).
- **A change LoFi refuses** costs only that change (§4.4). A logger demoted
  to viewer while offline loses the edits it made to contacts, never the
  contacts it logged.
- **The owner's device may be the one that dies.** When it held the only
  copy of the sharing and the member rows, LoFi answers a member's sync with
  404. On a 404, the member's device carries up the operation, its
  `sharing` and its member rows, as records LoFi may never have held
  (§4.4), and its contacts after them. The record rides with every round,
  across launches, until LoFi answers one, whatever the device's level: a
  device with no grant is placed by the record's `sharing.ownerTag` alone,
  and without it LoFi takes nothing from it. It never makes a round of its
  own, since LoFi answers a device with no live grant 404 for good, and a
  refusal of it leaves the version this device holds. A manager's device that admitted
  members and died before syncing is covered the same way, by the rows the
  admitted devices hold. And any device the owner
  signs in to that does not hold the operation can take every record it has never held of an operation whose
  `sharing.ownerTag` is its own account's, from any peer that holds it,
  member row or not, once its operator confirms the recovery (§6.6), so a
  replacement device gets the whole log back from the room.
- **The owner's devices confirm what members kept.** Account sync tells each
  of the owner's devices which operations wait as proposed (§4.4). One that
  holds the operation uploads it again, once a launch, which confirms
  everything waiting; one LoFi holds is confirmed the same way once the pull
  brings it. One it holds deleted is left alone, since LoFi confirms nothing
  into a deleted log. Otherwise the operator is asked, once a launch: a
  notice names the operation, and Review reads what members kept
  (`GET proposed_operations/:uuid`), showing its title, station, contacts
  and the members who kept it. Accept takes the operation record, to go up
  as one from a peer would; its contacts, sharing and member rows come back
  from LoFi once that upload confirms them. A proposal with no operation
  record has nothing to accept, and waits for one.
- **No purge before LoFi holds everything** this device has to carry up
  (§6.7).

So a contact normally reaches LoFi more than once: from the device that made
it, and from each device it reached before that one synced. LoFi treats an
upload equal to the revision it holds as a no-op, not a rewrite, so the
extra copies cost a request and nothing else. Without that, every duplicate
would re-stamp the row, send a push, and make every other device pull it
again. An upload at that revision with other data is a second edit made in
the same millisecond. **Every device and LoFi settle such a tie the same
way:** a deleted version wins first, since LoFi deletes a record at the
revision it holds, and its tombstone would otherwise lose to the live copy
it replaced; then the version whose `changedBy.dev` sorts higher, a missing
`changedBy` sorting lowest; and between two from the same device the one
whose data sorts higher as canonical JSON. Keeping whichever arrived first
instead would leave the room split for good once versions are relayed
([peer-network.md](peer-network.md) §5.1). When LoFi's copy wins, it
answers the upload with its own, `same_revision` (§4.4), since the device
holding the other would otherwise skip LoFi's copy on every pull as no
newer than its own; when the upload wins, LoFi takes it as a change,
held to the writer's level like any other.

**Canonical JSON** is the record as synced, before any repair a device
makes on reading it, written as JSON with no whitespace and the keys of
every object sorted by their UTF-8 bytes, and compared as UTF-8 bytes. A
whole-valued number is written as an integer (`7074`, never `7074.0`), any
other in plain decimals, the shortest that reads back as the same double,
never with an exponent (`0.00001`). Strings are escaped as JSON requires
and no further, with control characters as `\u001f`-style lowercase hex
where JSON has no short escape. LoFi's test `canonical_json_test.rb` pins
a vector. It leaves out what LoFi
adds to a record it serves, so a device holding LoFi's copy and LoFi
holding its own compare alike: `syncedAtMillis`, `qsoCount`,
`startAtMillisMin`, `startAtMillisMax`, `sharing`, `push_channel` and
`account`. Deletion is said one way: `deleted` is `true` or absent. A
`status` of `active` or `deleted` is left out too: LoFi serves `active`
for a document with none, and `deleted` is its report of a deletion.

### 6.5 Push

Today only the Sync panel listens to the account channel, and nothing listens
to an operation's. Sharing needs both at the service level:

- the device's **own client** channel for `shared_operation` and, on a
  manager's device, `member`; on the owner's devices the **account** channel
  for `member`;
- the **operation** channel of every operation with a `SharedOperations` row
  in `shared` state, for `operation`, `qso`/`qsos` and `member`.

An event starts a sync round for its target at once. It is never applied
as data: sync stays the only thing that writes.

### 6.6 Peer links

A peer says `hello` with its account tag (`acct`), its device tag (`dev`)
and its current profile callsign (`call`), all its own word. For a shared
operation X, a peer is a member when its `dev` names an `active` row in X's
member list, and **one of the owner's devices**:

- on one of the owner's own devices, when it is on the same account
  ([peer-network.md](peer-network.md) §5.2);
- on a member's device, when its `acct` is X's `ownerTag`.

| This device takes from the peer | This device serves X to the peer when |
|---|---|
| records it has never held, when the peer has a row in X at any status, or is one of the owner's devices; changes, when the peer is one of the owner's devices or an active member | the peer is one of the owner's devices, or an active member |

On a member's device, both columns also need its own row in X to be active.
One that is not, removed, departed or ended, still sends the contacts LoFi
has never held (§6.7), and nothing else, and takes nothing. After an end, the
**owner's devices** serve X to no member, but still take contacts they have
never held from a peer that has a row in X and says it carries X; they take
no edit, no deletion, no contact marked `held`, no operation record and no member row, since any
of those would go up through the owner's account and override the end. Such a
row alone admits nobody, or every past member would be let in for good. On **any device the owner is signed in to**, a
peer holding records of an operation whose `sharing.ownerTag` is this
account's is taken from, with no row needed, for records this device has
never held; changes are still held to their maker's level. That is how a
replacement for a lost owner's device gets the log back (§6.4). Since any
peer can name an account tag, the device asks its operator once per
operation ("Recover <title> from <device>?") before it takes any of it.
It learns the operation is its account's from the `members` message, which
names the account the operation is shared from and its title. Only a device
that does not hold the operation is asked: one that holds it, its record or
its sharing, lost nothing, and takes what it lacks from LoFi. One of the
account's own devices trusts it by the account instead.
The question is a status-bar notice, **Recover** or **Not now**, asked once
a meeting, and an Add or a Join from the peer that raised it is not put
to the operator, since a group would hand it the radios. Recover is kept for the operation, so the meeting under
way brings the log and the member rows, each row judged by its writer, and
any later peer that carries the operation is taken from with no question,
for records this device has never held. A recovery takes records and
member rows from no other peer, since any peer can claim the owner as a
row's writer. Not now keeps nothing: the next meeting asks again. Any device
can make offers, so one meeting holds five at most that are not recovered
yet, with 1 MiB of rows between them, and no more than three questions wait
on the operator at once; an offer past any of these is left to the next
meeting.
A device that holds no row of the operation cannot tell that its sharing
has ended, so it recovers an ended operation's log too: the log is the
owner's own.
A device recovering asks for the log whole (`whole` on its `catchUp`), and
gets it, the operation included, even from a device that is out of X.
Once the log has arrived, the device holds the operation as its owner, as
it does any shared operation of the account's that reaches it, and carries
it up. That ends the recovery: from then on a peer counts for the operation
by membership alone, or every stranger nearby would be let in without
joining a group.

- **Membership is the confirmation for X** ([peer-network.md](peer-network.md)
  §5.2). A member device approved by the owner or a manager, on LoFi or in
  the room, is served X with no Add or Join, and a member's device
  takes X from the owner's devices with none. The request was the
  device's consent, and the approval the room's decision, so every active
  member and every one of the owner's devices trusts every other for X: its
  log, and its ephemeral information (GPS fixes, radio state, drafts,
  serial-number claims). Control of a device's radio or screen follows §6.9.
  The v4 session carries the log alone; the ephemeral information comes
  with §6.9's resource rows.
  Everything else stays with the account: the owner's devices recognizing
  each other, and account sync between them.
- **A member's other devices are strangers to X.** A member device never
  serves X to a peer on its own account unless that peer is itself a member:
  access belongs to the device (§1).
- **An operation this device has never seen** arrives from another account
  only when `SharedOperations` already says this device is an active member
  of it, or, on the owner's devices, when its `sharing.ownerTag` is this
  account's. LoFi, or an owner's or manager's device (§5.3), admitted it; the
  peer link only carries the data. A member approved while the owner's
  device sits on a slow link gets the log from the room rather than from the
  server.
- **An unshared operation** does not flow between accounts at all, not
  even one both devices already hold: membership is the consent step
  between accounts. Two devices in a group together where either is
  signed in to no account carry only the operations both hold: a device
  signed in to nothing can neither show it is the same operator's nor
  claim another account ([peer-network.md](peer-network.md) §5.2).
- **A record the receiver has never held is always taken**, from any peer with a
  row in X, whatever its status, with the `createdBy` it carries. That is how a
  new member is seeded, and how a contact outlives the device that logged it
  (§6.4).
- **A change to a record the receiver holds is held to the level of the
  device that made it** (§2), the level its `changedBy` carries. The peer it
  arrived from
  only passed it along, and may sit at a lower level than its maker. This
  matters most on the owner's device: what it takes from a peer goes up
  through the owner's own account, and LoFi accepts anything from there
  (§6.4). A logger's edit to someone else's contact is dropped where it
  first lands, and every later device would drop it too, so no hop
  launders it.
- **What a member's device receives** over a peer is merged clean, except a
  contact LoFi has never held, which it carries up too (§6.4). On the
  owner's device everything is merged dirty, as today, and goes up through
  the owner's account.

**Member rows and the sharing** travel like any record, in the same sync
messages, and their changes are held to §4.3. Every device gets every row,
so a member's device hears of a removal, its own or another member's, with
no internet. `code`, and the `call`, `deviceName` and `note` of rows that
are not `active`, go only to the owner's and managers' devices, which keep
direct links to each other for them ([peer-network.md](peer-network.md)
§5); a device below `manage` passes the rest of the row on without them.

**What crosses before the device confirmation**: `hello`; the `sharing` message
with its `share`; `join` and `joined` (§5.3); and member rows and `sharing` for
an operation both devices hold, whatever either one's status, so a removal, an
end or a departure reaches a device that is no longer admitted to the log
itself; records the receiver has never held, from a peer with a row in that
operation at any status; and, on any device the owner is signed in to, every
record it has never held of an operation whose `ownerTag` is its own account's
(§6.4); the `peers` address book, holding only what
[peer-network.md](peer-network.md) §4.5 lets it carry to that peer; and the
messages that let a device join a group, and the group's guest list, which
goes to its guests too (peer-network.md §5.2). Every other message from an
unconfirmed peer is dropped, as today, and counted where the Peers panel
shows it. A peer on another protocol version is refused at `hello`, and the
Peers panel names it and says which of the two needs updating.

**What the session needs for this.** v4 has the admitted state for the
log, asked again whenever the member list changes, and no prompt for a peer
that is only a member: one appears only when the far operator asks, by
tapping Link on a row admitted by membership. Before confirmation it
carries `share` on the `hello` and the `sharing` message, and the open
operation's member rows in a `members` message, to a peer with a part in it,
and `join` and `joined` (§5.3); `sharing` itself comes with the end (§6.7),
and the ephemeral information and control with §6.9's resource rows.

- a session state between "untrusted" and "established": admitted for a set
  of operations by membership, carrying those operations' durable sync and
  ephemeral information, and control only as §6.9 allows;
- the routes above that come before confirmation, in `_dispatch`;
- no group prompt for a peer that is only a member, or only exchanging
  `share`, `join` and rows before it is one, on either side. Joining a
  group grants full device trust, CAT control of the station included
  ([peer-network.md](peer-network.md) §5.2); a joining stranger must never
  be offered it by mistake;
- `share` in the `sharing` message, since a second `hello` changes nothing.

**This bumps the peer protocol to v4.** An older build on the owner's
account, meeting a foreign trusted peer, takes its records for any operation
both hold with no per-record check, merges them dirty and uploads them
through the owner's account. That is the laundering the rule above exists to
stop, and an older peer's fallback being wider than the new behavior is what
`peerProtocolVersion` says forces a bump.

Holding a change to its maker's level is only sound where every device does
it, so v4 does it on today's full mesh, where every change still comes
straight from its maker or from a device that holds it to the same rule.
Carrying every shared operation a device holds, and relaying what it merged
([peer-network.md](peer-network.md) §5, §5.1), is protocol v5: a device
counts on its neighbours to pass changes on, which a v4 device does not, and
the ring is built on it. The ring itself is v6: a device closes a link it
dialled that the ring no longer wants with a `bye` that says so, which a v5
device takes for the device leaving. An account's devices trusting each
other with no pairing is v7 (peer-network.md §5.2), where a v6 device would
still ask its operator. Guests and groups of devices with no account, with
`groupOffer`, `groupAsk` and the guest list in place of per-pair pairing,
are v8. Information relayed round a group (peer-network.md §5.1), and a ring
per group in place of a link to each of its devices, is v9: a v8 device
passes nothing on. A device refuses a peer on any other
version, as today, so devices of two versions never link.

### 6.7 Ending, removal and the copy

On a **member's** device, when it learns that it was removed, or that the
sharing has `ended`:

1. The operation turns read-only at once (§6.2). The device stops taking X
   from peers, and keeps sending what LoFi lacks (§6.6).
2. If the sharing ended and LoFi says `copy: "eligible"`, the operator is
   offered the copy, once a sync round leaves this device nothing to carry
   up, so the copy holds its contacts too. Taking it calls `copy`; the new
   operation arrives through account sync like any other.
3. Once the operation is not open, any copy offer has been answered, and **LoFi
   holds everything this device has to carry up** (§6.4): its own changes,
   every contact LoFi had never held, and, after a 404, the operation, its
   `sharing` and its member rows, the device **purges** it, and tells LoFi
   so (§4.4). What it merged clean from peers only has to exist on LoFi, not at
   the revision this device holds, and a record that arrived marked `held`
   (§6.4) counts as on LoFi. The purge takes the operation, its contacts,
   its peer cursors and events, its member rows and the `SharedOperations` row.
   This is a local removal, not a tombstone. Nothing about it syncs anywhere,
   since the log is still the owner's. Until LoFi holds everything, the device
   keeps the operation read-only, and the Shared group says it is waiting to
   hand its contacts over. The device keeps the uuid of every operation it
   purged until LoFi stops listing the grant, and never brings one back from
   `shared_operations` meanwhile, so a `{purged: true}` that has not reached
   LoFi yet cannot make the log reappear.

After a 410 `deleted` (§4.4), LoFi holds everything for this rule's sake
once `taken.qsos` lists every contact LoFi had never held: the device's
own changes, its member rows and the rest died with the log. It sends
operation sync again until then, and purges. A contact LoFi refuses there
as unreadable (`errors.qsos`) could never be stored anywhere, and goes
with the purge, reported to `ErrorReportingService`.

The same follows leaving, and a peer-learned membership LoFi never
confirmed (§6.3). A device that leaves writes its own row `left`, which
goes to LoFi and to the peers it meets like any change. A removed device is
offered no copy. A device whose request was still pending, or was
declined, when the sharing ended never held the log: its row goes with
nothing said. The owner's devices purge nothing: when the sharing ends,
the operation goes back to being an ordinary one of theirs (§3).

### 6.8 Transport calls

New `syncTransport` calls, all optional so older transports keep compiling:

| Any device | Owner's devices, and `manage` | Owner's devices only |
|---|---|---|
| `listSharedOperations`, `joinSharedOperation`, `leaveSharedOperation`, `copySharedOperation`, `syncSharedOperation(uuid, payload)`, `listMembers`, `putMember` | `getSharing` | `startSharing`, `setAutoAdmit`, `rotateJoinCode`, `endSharing`, `getProposedOperation` |

The core names an operation, and the transport works out the route and the
`prefer=` it needs.

### 6.9 Resources

A **resource** is something on one device that another device can operate:
a radio (tune requests, radio control) or the screen (screen sharing). In a
shared operation, membership lets devices see each other's radios and
positions (§6.6), never operate them. Operating one takes two decisions:

- **Its device offers it.** When a device with a resource becomes active in
  X, or is one of the owner's devices sharing X, its operator is asked once:
  "Offer this device's radios and screen to <title>?" The answer can be
  changed on the Sharing panel at any time (§7.2). Only the device itself
  writes its offers.
- **The owner and managers say who may use it**, per device and per
  resource: a manager may let any member below `manage` use it, and the
  owner any member or any of the owner's devices. The level that counts is
  the user's, on its own member row; the owner's devices have none and
  rank above every member.

The devices of the resource's own account keep using it whatever managers
decide: membership adds access, never takes it away
([peer-network.md](peer-network.md) §5.2).

**Resource rows** hold both, one per offered resource:

| Field | Written by |
|---|---|
| `dev`, `id`, `kind` (`radio`, `screen`), `name` | the offering device |
| `offered` | the offering device |
| `users`: the device tags that may use it | the owner and managers |

They travel over peer links only, between X's devices, merged and judged
like member rows (§4.3): a stamp per field, last write wins, and for
`users` a writer with its level (`by: {dev, level}`), judged against that
level alone. LoFi never sees them, since a resource can only be used over a
peer link. Withdrawing an offer ends every use of it at once. A device
removed from X, or leaving it, is dropped from every `users` list, so
letting it back in does not give it back a radio.

**A use that is not allowed is answered**, never dropped: the device with
the resource refuses a tune request or a control message it may not take,
saying why (not offered, not allowed), and the device that sent it tells
its operator (error-reporting.md, `told:`). A grant or a withdrawn offer
that has not reached one side yet then shows as a refusal, not as a button
that does nothing.

## 7. Screens

What the operator sees. Every action is a write on this device, which takes
effect at once over peer links (§6.6) and goes up to LoFi when it can
(§6.3). Every list is fed by LoFi's sync and push and by peers (§6.3, §6.5,
§6.6).

### 7.1 Sharing an operation

The operation's **Tools** menu has **Share Operation…** on the owner's
devices, while the operation is private and the device is signed in to an
account, with internet or without. Choosing it starts the sharing on this
device (§3) and opens the Sharing panel. Until the panel exists, the
**Shared Operation** pane stands in for it: an **Invite Others** band with
the code (tapping it copies it), the deep link with a copy button, and the
QR to their right with **Reset**, which rotates the code, beneath it, on the
owner's devices; a **Requests** band while any wait; a **Members** band,
saying "Nobody has joined yet" while empty; and an **Options** band with
**Auto-accept new members** (auto-admit, owner only), the device's name
(§7.6), and **Stop Sharing…** on the owner's devices or **Leave Shared
Operation…** on a manager's. Request and member rows read alike: the call in
bold and the device's short id on the first line, the device's name and note
beneath, and the level picker and its buttons on the right. **Decline** asks
first. While the operation is shared, the same item reads **Sharing
Operation…** and opens the panel, on the owner's devices, and **Shared
Operation…** on a manager's. Every item carries the `accountGroup` icon. A
viewer, logger or editor gets **Shared Operation…** too, opening the pane
§7.6 describes. An operation whose sharing ended shows none, since it cannot
be shared again.

The operation's header carries a **Sharing** button for a shared operation
that is not deleted, opening what the Tools item opens. It is an icon alone on a narrow header.
On a wide one, the header keeps two buttons beside Tools, the first that
apply of Sharing, **Integrations** and **Exports**, and the third too where
the title leaves room; each left out keeps its row in Tools. Exports is the
owner's and the managers' in the header: the rest of the members reach it
only in Tools, where their level allows (§6.2).

### 7.2 The Sharing panel

From the top:

- **The code**, in large characters grouped in threes (`K7Q 2XM`), and a
  **QR** of its deep link (§5.2) beside it, for a phone camera across the
  table.
- **Requests**: one row per device, labeled with its current callsign and,
  beneath it, the device's name, its note and when it asked. Each has one
  control per level the deciding device may grant (**Viewer**, **Logger**,
  **Editor**, and **Manager** for the owner), which approves at that level,
  and **Decline**, after which the device may ask again. The list updates
  live, from push `member` events and from requests heard over peer links.
  Both kinds show alike.
- **Members**: one row per device, labeled the same way, with its level and
  when it was last seen. The level is a picker; **Remove** takes the device
  out, and it cannot ask again until the owner lets it back. A manager's
  controls skip rows at `manage`. The owner is listed first, without
  controls.
- **Removed**, owner only: the devices removed so far, each with **Let back
  in**, which approves it again at a level the owner picks.
- **Resources** (§6.9): this device's own, each with an **Offer** switch;
  and, for the owner and managers, every resource offered in X, each with
  the member devices that may use it, picked from the members.
- **Owner only**: the **Auto-accept new members** switch, which is
  auto-admit at `watch`; **Reset**, which rotates the code; and **Stop
  Sharing…**, behind a confirmation that says it cannot be undone, that the
  operation stays in the owner's logs, and that members lose it once their
  contacts are synced.

A change not yet on LoFi carries a small **not synced** mark until LoFi has
it (§6.3).

A request that arrives while the panel is closed reaches the owner's
devices, and every active manager's, as a status-bar notice naming the
callsign and the operation. Tapping it opens the panel.

### 7.3 Joining

**`JOIN K7Q2XM`** in the command bar, on Home or inside an operation, joins
through the nearby device that carries that code if there is one, and
through LoFi if not (§5.3). The command answers in the status bar:

- admitted as a viewer: the operation arrives, over the peer link or by
  operation sync, and opens;
- a request filed: "Asked to join <title>. Waiting for <owner call>.";
  once it is decided, in the room or by LoFi, a notice says so: "You've been
  accepted as <level> on operation <call> at <title>", with **Open**, once the log has arrived, or that the request
  was declined, which takes down the waiting notice. A decision this device
  already knew when the app started, and a removal, ring nothing, and a
  removal or a new request takes down the notice of a decision;
- refused: no live sharing has that code; the code is no longer the current
  one; too many tries, with when to try again; this device was removed from
  it; or it is this account's own operation;
- no device nearby has the code and LoFi can't be reached: it says both,
  and with peer sync off, only that LoFi can't be reached;
- a device nearby has the code but does not respond in time: it says so,
  and to try again, whatever LoFi said, since LoFi may not know a code made
  offline yet;
- not signed in to an account: joining needs one, and the notice says where
  to sign in.

**A scanned QR or an opened link** runs the same command, after the same
"Link from …" approval every other `com.ham2k://` link asks for
(`deep_link_approval.dart`), since any page or app can open one and a join
sends this device's callsign to whoever holds the code. HaLo has no QR
scanner: the phone's camera reads the code and hands the app the deep link,
as `link_client` does.

**Nearby**: while peer sync is on, every `share` heard on a beacon or a peer
link (§5.2) shows in the Shared group (§7.4) as the operation's title and
owner call with **Join**, which runs the same command. An entry leaves once
this device is a member, or when its source goes quiet: a beacon not heard
for the beacon timeout, or a peer link that closed.

### 7.4 The operation list

Shared operations are a group of their own at the **top** of the operation
list, under a **Shared Operations** band, with the rest under **Your
Operations**. Both bands are absent while the group is empty: with nothing
shared, a band over every row says nothing. Each row carries the `accountGroup` icon in front,
and its subtitle leads with what this device is to the sharing. The group
holds:

- the owner's own operations while shared, reading **Owner**, on the
  owner's other devices too: there the record's own `sharing` places it
  before sync brings the device a row, as it does for Tools' row (§7.1);
- operations this device is an active member of, each showing the owner's
  call and this device's level;
- pending requests, showing the owner's call and **Waiting for approval**,
  which do not open; a long-press offers **Cancel request**, behind a
  confirmation, which writes this device's row `left`. A request the
  owner decided first is not cancelled, and the status bar says so;
- operations this device was removed from or left, or whose sharing ended,
  while they wait to hand their contacts over (§6.7), read-only, reading
  **Handing over contacts…**;
- nearby shares (§7.3), reading **Nearby**, each with **Join**.

A declined request has no row: the notice that it was declined says all
there is to say.

### 7.5 The logging panel

The entry row follows logging-fields.md's read-only rule ("When the form is
read-only"): where `WritePolicy` would refuse what the row is about to write,
the row locks whole, fields, save and shortcuts alike, and no field takes
focus. That covers:

- a viewer, and any member device once the sharing ended or it was removed,
  composing a new contact;
- a logger with a contact open that another device created;
- a logger or editor with a start, pause, restart or break event open, and
  anyone but the owner with an end event open, since those are a manager's
  and the owner's to write (§2). Any other event locks as a contact does.

In place of **Send** the row shows a **lock**, and the reason appears where
the call-info area normally sits: "Viewer access: you can watch this log but
not add to it", "Logged from another device; your access lets you edit only
your own contacts", or that the sharing ended.

A member below `manage` never gets the half-hour quiet read
(logging-fields.md): nothing it could type there would be its to write, and
the log is still `active`. A log the owner or a manager paused, or the owner
finished, shows the lifecycle read to every member. Below `manage` it is
not focusable and names who did it. A manager reopens a paused log by
typing, as anyone does; a finished one is the owner's to reopen (§2).

### 7.6 Leaving, and the copy

A member's device has **Shared Operation…** in the operation's **Tools**
menu. Below `manage` it opens a pane of its own: the operation with this
device's access level, or that its request waits for approval; the owner's
call; the managers; and **Options**, with the name other devices see this
one by, and **Leave Shared Operation…**. That item, here and on a manager's
Options, sits behind a confirmation that says the log leaves this device
once its contacts are safely on LoFi. Leaving writes the device's row `left`
(§4.3) and then purges the operation as §6.7 says. The device may join again
later with a current code.

When a sharing ends and LoFi says this device is eligible for a copy
(§4.6), the device asks once a launch, in a status-bar notice, until it is
answered: "<title> has ended. Keep a copy in your logs?" **Keep a copy**
calls `copy`; **No thanks** lets the purge go ahead. A copy that cannot be
asked for, or one LoFi refuses for now, asks again in the same notice. One
refused for good (`not_eligible`, `deleted`) says why, and counts as No
thanks. One refused for want of an account (`no_account`) says so and asks
again, since signing in still gets it.

**Leave Shared Operation…** is not offered to the owner, who ends the
sharing instead, nor once the device is leaving already: removed, left,
declined, or the sharing ended.

Once the operation has left the device, a notice says so, and why: its
sharing ended, the device was removed, or it left. When the purge took
contacts LoFi never had (§6.7), the notice says how many instead, and stays
until it is dismissed.

## 8. Accepted limits

- **A modified app is not defended against.** Tags, callsigns and the owner
  claim in a `hello` are each device's own word, and peer links are not
  encrypted. Someone who changes the app can pose as another device or as
  the owner's, name another device as a change's maker, feed a joiner a log
  that isn't the owner's, read the log off the LAN, or carry made-up
  contacts up as anyone's. The stock app does
  none of it, and there is nothing in an amateur radio log worth the cost
  of stopping it (the introduction).
- **An offline join takes the joiner's word** for its callsign and name
  (§5.3). The owner approves a person they can see.
- **A member admitted offline loses the log** if LoFi refuses the row it
  carries up after a 404 (§6.4), or never hears of the membership within 7
  days of the member learning it (§6.3). It joins again to get it back.
  The contacts it logged stay on it, read-only, until LoFi takes them
  (§6.7).
- **After the owner's device is lost, members wait for the owner.** What a
  member carries up after a 404 is kept on LoFi, contacts included, but
  only proposed until one of the owner's devices confirms it (§4.4). Until
  then those members sync with each other in the room, not with LoFi.
- **A manager demoted or removed while offline** keeps admitting and
  removing on its own device until it hears of it, and those changes count
  everywhere, LoFi included, since they carry the level the manager held.
  The owner reverses them. An editor demoted while offline is the same for
  contacts: its edits carry its old level and count on every peer, and reach
  LoFi through the owner's devices even where LoFi refused them from the
  editor's own.
- **Changes made apart meet late.** Until two devices have exchanged rows,
  directly or through LoFi, they can show a device differently. After that,
  last write wins field by field, except that a removal sticks (§4.3), and
  clock skew between devices decides close cases, as it does for contacts.
- **A device carries up others' contacts.** Any device that holds a contact
  LoFi lacks uploads it with its `createdBy` (§6.4). A removed logger can
  still add contacts the owner did not want, by the same route that keeps
  everyone's contacts safe; an editor or the owner deletes them.
- **A removed or departed device keeps a read-only copy** until LoFi holds
  every contact on it (§6.7). One that never gets online keeps it.
- **The copy is a snapshot.** It holds what LoFi held when it was taken,
  after this device's own contacts went up (§6.7). Contacts other devices
  carry up later reach the owner's log, not the copy.
- **A removed member keeps any push feed they subscribed to.** Every read and
  every change refuses them; contacts LoFi has never held are still taken
  from them (§6.4).
- **With auto-admit on, whoever holds the code can watch**, including
  someone who guessed it inside the rate limit (§5.1). A code that travels
  further than meant admits viewers until the owner rotates it or turns
  auto-admit off. Rotating removes nobody already in.
- **Any device of an account vouches for a guest** (peer-network.md §5.2),
  and every device in the group then trusts it, radios included. Every
  device lists the group, any of them can remove a guest, and a removal
  sticks.
- **A device's account tag admits it to the account's group** with no
  prompt. The tag is in every `hello`, before any trust, so a modified app
  could replay it and gain that trust, the account's radios and unshared
  logs included. The stock app shows only its own.
- **Last write wins**, as between any two devices today. On the operation
  record that is between the owner and managers; on a contact, between its
  author, editors, managers and the owner.

## 9. Build order

LoFi first, since HaLo has nothing to call until it exists.

1. **LoFi — per-device access.** Done (LOFI-69, `eae22cd`): operation grants
   on each device's own client, resolution by uuid alone, the `edit` level,
   the invite flow retired, operation channels keyed on account and uuid.
2. **LoFi — sharing and joining.** Done (LOFI-70): sharing state with
   `at` stamps and `ownerTag` in place of the account uuid in the push; the
   device-minted six-character code and its collision rule; `join` and its
   rate limits; auto-admit; member rows (§4.3) with their write rules, the
   sticky removal, and grants written to match; the device's `call` and
   `deviceName` on its row; `revoked` grants, the `removed` flag and
   `?uuids=` in `shared_operations`; push on the device's own client
   channel.
3. **LoFi — the per-record rules.** Done for devices holding a live grant
   at `log` or above (LOFI-71): every change held to §2 for the device's
   level, a refused change answered with its reason and LoFi's record, an
   upload equal to the stored revision a no-op, and one with other data
   answered with LoFi's (§6.4). This replaced LOFI-19's
   `OWNER_ONLY_DATA_FIELDS` with the end-of-lifecycle statuses as
   owner-only and a manager floor for everything else.

   The intake from every other device is done too (LOFI-88): a contact
   LoFi has never held taken from any signed-in client, a viewer's or one
   with no live grant, with its `createdBy`; and the intake after a 404,
   which keeps an operation, its `sharing` and member rows LoFi never held
   as proposed under the owner's account tag until one of the owner's
   devices confirms them by uploading the operation (§4.4).
4. **LoFi — watch pull, end, copy, the §4.7 guard, and settling an
   equal-stamp tie by `changedBy` (§6.4).** Done (LOFI-72): a viewer
   syncs as a member and pulls; an end refuses every member's change as
   `ended`, and deleting answers 410 `deleted`; the copy for a member
   whose call is a station call; the guard on account sync; and the tie
   rule on every route that compares revisions.
5. **HaLo — the transport calls, `SharedOperations` and `SharedMembers`,
   `createdBy` on every new contact and `changedBy` on every change, the
   write gate.**
6. **HaLo — sync routing, push subscriptions, membership refresh, carrying
   up every contact LoFi lacks, refused changes, the 7-day rule, the
   owner's devices confirming what members kept (§6.4), and the owner's
   device running the contact-driven lifecycle for contacts it receives.**
7. **HaLo — peers: protocol v4; `dev` and `call` in the `hello`; `share` on
   the beacon, the `hello` and the `sharing` message; `join`/`joined`; member
   rows and `sharing` before confirmation; the session state that admits a
   peer by membership; taking every new record, and holding changes to the
   maker's level; clean merges on a member's device; then, in v5, carrying
   every shared operation a device holds and relaying through the outbox;
   in v6, the ring; in v7, an account's group; in v8, guests and groups of
   devices with no account in place of per-pair pairing; then a device out
   of the operation handing over the contacts LoFi lacks; and
   resource rows (§6.9); the same tie rule as LoFi (§6.4)
   ([peer-network.md](peer-network.md) §5).**
8. **HaLo — end, removal, and the purge that waits for LoFi.**

Then the screens (§7).

## 10. Open

- **Owner identity for every operation.** HALO-460 wants an owner recorded on
  all operations, not only shared ones. `sharing.ownerTag` answers it for
  shared operations. Whether unshared ones should carry the same tag is
  HALO-460's call.
