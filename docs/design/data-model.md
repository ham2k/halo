# The Ham2K Logger Ideal Data Model

This document is not conclusive or perfect, but it sets a general direction to how we want to represent the world in

Where a section describes something not yet built, a *Status* line under it
says so; everything else is what the code does today.
the Ham2K Logger code and databases.

## The Context

Our app is based around the idea of views (windows or screens, generally) that present some interface components to the user. Each view operates within a specific context,
which defines the scope of data and actions available to that view.

A view's context consists of:
- a user profile
- user preferences (tied to the profile)
- the station configuration and current state
- the operating position within that station
- the operator's callsign, which can change through the operation
- the current operation (if any)
- the current QSO, either new being entered, or existing being edited

## The global data

The app provides global data that is accessible from any view, including:

- the current date and time
- the database of all the QSOs and Operations
- a list of profiles and their settings, including the last selected or default profile
- a list of station configurations, including the last selected or default station
- a lookup database, for use by extensions
- a data file store and service, for use by extensions

## The user profile

Each user profile consists of a callsign (might be the same over multiple profiles), a name (which defaults to the callsign, and does have to be unique) and a UUID.

Along these identifiers it includes a set of data values for the user preferences, which is combined with the data values in the default profile and the preference definition defaults to provide the full picture of user settings. When the app wants to update a preference value, it is stored in the current profile unless explicitly requested to be stored in the default profile.

*Status: partial. A profile is a callsign with personal details
(`SettingsService.activeProfile`); preferences are not yet layered per
profile over the defaults. [settings.md](settings.md) designs the levels, and
its cascade (profile, then device, then account) replaces the default
profile described above.*

A profile also includes a selected station configuration, along with the attributes that define the state of that station configuration.

## The Log Data

The core purpose of the app is to register QSOs (amateur radio contacts) between two parties. This information is divided into `our`, `their`, `refs` and common qso data (like, band, mode, frequency and timestamps). The `our` and `their` components contain the details specific to each party and have similar shapes, while `refs` is an array of "references", or information specific to different activities, contests, events, etc, managed by different extensions. Each QSO has its own UUID, and also can reference the UUID of the operation it belongs to. A contact logged from a set records the set's operating style as `opStyle`, `run` or `normal` ([logging-fields.md](logging-fields.md) § Operating style).

QSOs are often grouped in Operations, which have their own `refs` and attributes that apply to the entire operation. And they can be broken down into segments, each with their own refs and attributes.

An operation also moves through a lifecycle, recorded as an attribute of the operation itself: new, ready, active, paused, completed, processed and archived. Most of the transitions are explicit — the operator starts, pauses, ends or restarts. Two are inferred by the app, after a long silence (never on a shared operation, [shared-operations.md](shared-operations.md) §6.2) or after an operation has been sitting processed for a while, and one, `processed`, is written whenever a log leaves the app through an export or an upload to a confirmation service — each time, so `processedAtMillis` says when it last did. From `paused` onwards the new-QSO entry row is locked and nothing else is; existing contacts stay editable, and reopening an operation returns it to `active`.

On a shared operation, who may change the state follows the member's level ([shared-operations.md](shared-operations.md) §2): a manager starts, pauses and restarts it, and only the owner ends the log or writes a state past that. A member's device leaves the transitions an export or a new contact causes to the owner's devices, which run them for contacts they receive too, a late one never reopening a log paused or ended after it, and the idle sweep that pauses a quiet log does not run on a shared operation at all ([shared-operations.md](shared-operations.md) §6.2).

*Status: built — [HALO-460](https://cabo.ham2k.com/halo/c/460). The states
and their rules are `packages/halo_core/lib/src/models/operation_lifecycle.dart`,
the timed transitions `operation_lifecycle_sweep.dart`, and the status is
mirrored to the `operations.status` column. What the sweep infers is written
on each device and not synced — every device infers the same from the same
log, and a synced write would carry a stale copy out as the newest — and it
leaves with the operation's next save. The logging panel's controls are
behind the `cycle` experiment (`EXP CYCLE`); the status is written either way.
The shared-operation levels are not: until they are, any device may write the
state of any operation it holds, last-writer-wins like every other field.*

### A contact's history

A contact keeps in `history` where it came from, when that was not the operator logging it as it happened, and what each later change replaced:

```json
"history": [
  { "atMillis": 1764000000000, "source": "n1mm" },
  { "atMillis": 1764003600000, "source": "halo:ab34f098:KI2D", "previous": { "notes": null, "their": { "name": "John Dee" } } },
  { "atMillis": 1764090000000, "source": "lookup", "previous": { "their": { "guess": { "grid": "FN20" } } } },
  { "atMillis": 1764100000000, "source": "pull:qrz:ki2d", "previous": { "their": { "state": null } } }
]
```

- **No history means the operator logged it.** A contact entered in a Ham2K app as it happened has no origin entry. One that arrived any other way starts with an entry without `previous`: a contact another program logged, under the source its capture was taken from (`n1mm` and `wsjtx` for the app's own listeners, `integration:<hookKey>:<key>` for an extension's), a file import (`import:adif` or `import:qson`, with the file's name in `file`, and in `importFile` the uuid of the row the account keeps for the file, when it keeps one: [imports.md](imports.md) §1), a pull (`pull:` and the destination's record key, `pull:qrz:ki2d`, with its `importFile` the same way), a contact an extension's command added (`extension:<key>`, the extension the kernel says answered, in place of any history the action carried), or a contact another app proposed through a `/qso` link (`link`, or `link:<scheme>://<host>` from the `returnpath` that names the calling app). An entry's `atMillis` is the revision that wrote it, its `updatedAtMillis`. A linked contact is still logged by the operator, from the fields the link filled: its origin rides those fields without a time, naming the calls the link proposed, and the write that logs it stamps it on a contact with one of those calls and drops it from any other.
- **Each change records what it replaced**, under `previous`, shaped like the contact: `our` and `their` field by field, `their.guess` field by field, and every other key, `refs` included, whole. `null` means the field had no value, which is how an import that only fills gaps can still be undone.
- **Deleting is a change.** Deleting a contact records `previous: { "deleted": false }` and restoring it `{ "deleted": true }`, named and folded like an edit (below), so a delete taken back within ten minutes leaves nothing. Contacts restored along with their operation, and purged ones, record nothing: that is the operation's doing, not theirs.
- **The source names who changed it.** The operator's edit is `halo:<device>:<operator>`: the first eight characters of the device's id, and the operator's call, which tells members of a shared operation apart — `halo:<device>` when the operation names no operator apart from its station. A background lookup replacing a guess is `lookup`; a merge from an import or a pull is that import's or pull's source, and another program's edit or delete of a contact it sent is the source the contact was captured under.
- **Bookkeeping is not a change.** `updatedAtMillis`, `syncedAtMillis` and the other stamps, `createdBy` and `changedBy` ([shared-operations.md](shared-operations.md) §2), `their.lookups`, the transfer records and `history` itself never appear in `previous`, and a write that changes only those adds no entry. Nor is a lookup settling the guess a contact was logged with: a lookup records nothing within twelve hours of the contact being logged, nor when it fills a guess that was empty. Logged is when the contact was first written here, its `createdAtMillis` (stamped as PoLo stamps it, unless a copy of a log brings its own), or when it last arrived from elsewhere, its latest origin entry, whichever is later: a paper log typed in today and an old log imported today were both logged today. Otherwise nearly every contact would carry an entry from the moment it was logged; what is worth keeping is a guess that changes days or months later.
- **Edits close together are one entry.** A change folds into the latest entry when that is a change from the same source (and file, and import file) less than ten minutes older, keeping the oldest value of each field and dropping a field that is back where it started; an entry left with nothing goes. Without this, fixing a typo three times leaves three entries. Only the latest entry folds: reaching past another source's entry would put the values out of order, and an origin entry never folds, or it would read as a change.
- **Entries combine, they do not replace.** An entry is identified by its `atMillis`, `source`, `file` and `importFile`. Merging two copies of a contact, whether an edit saved over a sync that landed meanwhile or an import merging into a stored contact, keeps the entries of both, with `previous` merged field by field. Between devices, sync stays last-writer-wins on the whole record, so a losing edit loses its entry with it.
- **History stays with the contact.** A QSON copy of a log keeps it and adds its own import entry. ADIF never carries it.
- **Timeline markers keep none.** A start, break or stop row is not a contact.

No extension writes history: neither a command's `updateQso` nor a `processQsoBeforeSave` patch can touch it. The repository writes it, never the caller: `update` and `writeBatch` compare the stored row with what they are about to write, inside the same transaction, and take the source from the write — `add` and `writeBatch` an origin for what they insert. An operator's edit is named by the app, which knows the device and who is at it; a background write without a source (an operation edit restamping its contacts' calls, a transfer record, a serial-conflict mark) records nothing.

*Status: recording built — `packages/halo_core/lib/src/models/qso_change_history.dart`. Nothing shows it yet, and nothing reverts an entry. PoLo saves a contact as the whole object it read, so it keeps `history` but adds no entries: a change made in PoLo shows only as its `updatedOnDeviceId`, the same eight characters of a device id.*

## Stations

A station is a collection of equipment (radios, antennas, switches, etc) used by one or more operators to make radio contacts.

*Status: built — `app/lib/services/cat/equipment.dart`,
`equipment_registry.dart` with the `equipment_models_*.dart` it lists, and
the Station Configuration dialog. The
configuration and its state persist as one settings blob, not a table.*

Each piece of equipment has
- uuid
- category: defines its general characteristics ("transceiver", "antenna", "antenna switch", "rotator", etc)
- type: defines the specific model (i.e. "a yaesu ftDX-10", or a "Generic Kenwood Transceiver")
- transport: defines how the equipment connects or communicates (i.e. "USB", "Ethernet")
- transport configuration: details relevant to the transport
- user-defined name (i.e. "Left Radio")

Some equipment is reached only through other equipment. A Green Heron Everyware server's rotators and switches are each a piece of equipment of their own, whose configuration names the server they hang off; they are made and removed from the server's own configuration, and follow its connection ([cat.md](cat.md) § Green Heron Everyware).

Based on the category and characteristics, each equipment provides a set of ports, providing inputs, outputs and/or controls, such as "antA", "antB", "ptt", "audio", "mic", "key"

A station definition the includes which equipment is active, and how one equipment's ports connect to other equipments.

Some equipment represents mere placeholders, like "headset" and "20m dipole" with no state, but other components can include complex state and behavior, such as a rotator with its current azimuth and elevation, or a transceiver with its current frequency and mode.

Finally, some of these ports connect to specific "operating positions", each with controls for VFO, audio, mic, ptt and key

*Status: not built. A contact records the operator and position it was
logged from (`our.operatorCall`, `our.multiIdentifier`); nothing models a
position's controls. [station-model.md](station-model.md) is the proposal
for ports, positions and what links them.*

The app has a global list of known equipment that has been configured, or automatically detected. There's also a global list of Station Configurations, which is where the user can define which equipment is active, and how each piece connects with each other.

A station configuration requires at least one transceiver (labeled as radio1) providing at least one vfo port, and a vfo control node (labeled vfoA) connected with each other.

Each user profile has a current Station Configuration, and a current (or last-known) state for that configuration.

A vfo control node has at least a frequency and mode and might have other characteristics such as bandwidth, filtering, notches, etc.

The global context provides access to the nodes in the station configuration and its current state, and the control nodes
can receive update commands from the user interface or automated scripts.

So for example, the "radio" controls in the operation view can be connected to vfoA and thus update the radio's VFO when the user enters a frequency, or when they select a station from the spots. And if the user changes the frequency on the radio, it's updated in the operation view.

