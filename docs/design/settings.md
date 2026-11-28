# Settings — levels, and where a value lives

A setting's value can be stored at several **levels** at once: for one panel,
one layout, one profile, one device, or the whole account. The app reads it
through a fixed cascade, so a narrower level overrides a wider one, and
profiles, devices and the account reach every device signed into the account
through LoFi sync. Each setting declares which levels it may be stored at and
which one a plain edit lands on.

This page covers the levels, the cascade, how a setting declares its levels,
local storage, how LoFi carries the synced levels without conflicts, the
migration from today's flat store, and settings files (`.h2kcfg`).

Related: [data-model.md](data-model.md) (profiles), [layouts.md](layouts.md)
(named layouts and panel placements), [time.md](time.md) (which clock a sync
stamp reads), [shared-operations.md](shared-operations.md) (the other thing
that syncs between devices).

*Status: partly built, behind the `settings` experiment (`EXP SETTINGS`) —
[HALO-958](https://cabo.ham2k.com/halo/c/958). With it on, every field of the
settings groups is read and written through the layered store
(`app/lib/services/settings/`): profile, device and account levels, one local
store under `levels.<scopeId>` until sync brings the account into the key
(§4), migrated from the flat maps without changing them (§6), and declared
per §3.1 in `setting_levels.dart`. Loose keys, collections, the panel and
layout levels' callers, the UI and sync are not built. With it off, every
setting lives on the device, in `SettingsService`'s SharedPreferences, one
JSON map per group (`settings.general`, `settings.logging`, …) plus loose
keys.*

## 1. The levels

| Level | Scope id | Synced | Holds |
|---|---|---|---|
| **Panel** | `panel:<profile>:<placementId>` | with its profile | one placement's values |
| **Layout** | `layout:<profile>:<view>:<layoutId>` | with its profile | one named layout's values |
| **Profile** | `profile:<profileId>` | yes | the operator's choices: most settings |
| **Device** | `device:<deviceId>` | yes | this device's choices, kept in the account |
| **Account** | `account` | yes | choices for every device on the account |
| **Local** | — | **never** | sync, identity, developer tools |

The first five form the cascade (§2). **Local** is outside it: a setting that
lives there is pinned to it, read from it and nowhere else, and never leaves
the device, whatever account the device joins. That is where everything
about sync itself belongs — whether it is on, the device key, the account it
last reached — since a value that rode sync could switch off the sync that
carries it.

**Device** and **Local** are both "this device", told apart by whether the
account sees the value. A device-level value is synced under the device's id,
so it survives as part of the account and a reinstalled device can adopt it
(§5.3); a local one is gone with the install.

Accounts and profiles are both synced. A profile holds its layouts, and its
layouts hold their panel placements, so the panel and layout levels sync as
part of their profile. Until profile switching exists, every account has one
profile, `default` (§5.2).

## 2. The cascade

A setting's value is the first one found, narrowest first:

```
panel → layout → profile → device → account → built-in default
```

- **Every level can hold a value at the same time.** A profile can override a
  value this device holds; the same account setting can be overridden by a
  device value on one device and not on another. Nothing about writing one
  level clears the others, except where §2.2 says so.
- **Panel and layout apply only where there is one.** A read inside a panel's
  pane passes the panel and its layout, and starts the cascade there; a read
  with no such context (the Settings screen, a service) starts at profile.
- **Profile outranks device** deliberately. A profile is "how I operate", and
  outranks the hardware it happens to run on; a setting where the device
  should always win (font scale on a phone) simply does not allow the profile
  level (§3).
- **A local setting reads local, then its built-in default.** It never enters
  the cascade, and no other level can hold it.

### 2.1 What an edit writes

A plain edit — a toggle flipped in Settings, a value typed in a panel's
settings — writes to **the level the value currently comes from**, which is
the level its icon shows (§7). A value coming from the built-in default is
written at the setting's default level. This way an edit always changes what
the operator sees: a write to the setting's default level could land under a
narrower value and appear to do nothing.

### 2.2 Saving for another level, and resetting one

The level icon is also the control. Its menu lists every level the setting
allows, each with the value it holds there in the current context — this
panel, this layout, this profile, this device — so the operator sees what a
choice overrides before making it.

- **Save for _level_** writes the value there, and removes the values at the
  narrower levels of the current context that would hide it. For a simple
  value (a switch, a choice, a number, a line of text) that happens at once.
  A list or a collection (§3.3) — the band list, a level's message sets — is
  costly to lose, so removing a narrower one asks first. So does removing a
  value other devices see, whatever its kind: saving "for this device" or "for
  the account" removes the profile's value, on every device using the
  profile. Values in other contexts stay: saving "for the account" on one
  device leaves another device's own value in place.
- **Reset _level_**, for each level holding a value here: removes that one
  value, revealing the next level down.

## 3. Declaring a setting's levels

Each setting declares:

- **`levels`**: the levels it may be stored at. One level means it is pinned.
- **`defaultLevel`**: where a plain edit of a value still at its default lands
  (§2.1). Must be one of `levels`.
- **`defaultValue`**: the built-in default.
- **`hidden`**: the app keeps the value and syncs it like any setting, but
  shows no field or level icon for it: an attribute of its level, not a
  choice in Settings.

Without a declaration a setting allows **profile, device and account**, with
**profile** as its default; §3.1 writes that set plus a narrower level as
"+ layout" or "+ panel" (which takes layout too). Panel and layout are
opt-in: a setting allows
them only if every reader passes the context, so allowing them is a promise
about the code reading the value, not just a preference.

Today a setting's default lives in its getter's fallback, and nothing in a
declaration names where the value is stored: each group's `commit` routes the
field to a setter. The declaration gathers the key, its levels and its
default into one place, read by the store, the resolver, the Settings screen
and the extension bridge.

### 3.1 First classification

Where each of today's values starts. The stage that builds the store
confirms each row.

| Area | Levels | Default | Notes |
|---|---|---|---|
| Sync and identity: `syncEnabled`, `syncState`, sync device key, `peerDeviceId`/`Name`, `keychain.*`, `agentLink.grants`, `transferPulls` | local | local | §1 |
| Account attributes: `onboarding` status, `developerMode`, `experiments`, `lastSeenReleaseVersion`, `lastSeenTesterBuild` | account | account | Hidden; an account that has been onboarded, or turned developer mode or an experiment on, is so on every device. `onboarding` is keyed by flow (§3.3), and its Cloud Sync answer stays local: it is asked only of a device whose sync is off, which reads no account values. The `lastSeen*` pair records the newest release and tester notes dismissed on any device: a dismissal never lowers it, and an overlay shows only for a build newer than it, so devices running different builds do not show each other's notes again |
| Developer: `devMapInfo`, `extensionDevServer*`, `catTrafficLog*`, `showIdleMetrics`, `catalogSearchChannel` | local | local | |
| Updates: `automaticUpdateChecks`, `shorebirdTrack` | local | local | |
| Bookkeeping: `update:*`, `quit:*`, `data_file_*`, extension store records, `claims*`, `statusBarNoticeHistory`, `cat:*` guards, `radioVfoState` | — | — | Not settings (§3.2) |
| UI memory: `homeNavExpanded`, `settingsOpenCategory`, `settingsSectionFolds`, `setFoldersOpen`, `commandPalettePicks`, `activitiesAllOptionsHidden` | — | — | Not settings (§3.2) |
| Display: `fontScale`, `layoutDensity` | device, account | device | |
| `keepDeviceAwake`, `themeMode`, `locale` | device, account | device | No profile level, so they always follow the device |
| Station inventory: the devices in `stationEquipment`, wiring, tags, the owner's order, the operator's microphone and headphones | device | device | A collection (§3.3); §3.4 |
| Station configuration: positions, logging sets, the arrangement, the SO2R controller or mixer | profile on device | profile on device | §3.4 |
| Audio levels, MIDI `keyBindings`, CAT server, inbound UDP listeners, peer features | device | device | Ports, paths and addresses name this device's hardware |
| Units: `distanceUnits`, `gridPrecision` | profile, device, account | profile | |
| Logging behaviour: default reports, Leftie Mode, numbers row, auto-advance, op-style tracking, bands, modes | profile, device, account | profile | `bands` and `modes` are lists changed whole (§3.3) |
| Logging display: `showRSTFields`, `showStateField`, `showGridField`, `showQsoNumbers`, `showDeletedQSOs`, `secondaryControlsOrder`, `hiddenSecondaryControls` | + layout | profile | Replaces `chaseLogging` (§6) |
| Radio and keyer: PTT, smart VFO snap, zero beat, ESM, SO2R, repeat | profile, device, account | profile | |
| CW and voice message sets and their folders | profile, device, account | profile | Collections (§3.3); `voicePhrases`/`voicePacing` are keyed by call |
| Keyboard shortcut sets (`keyBindingSets`) | profile, device | profile | A collection (§3.3) |
| Spotting: respot, destinations, local spots; cluster node | profile, device, account | profile | `destinations` is keyed by hook (§3.3) |
| `spottingFilters` | + panel | profile | Each filter field its own setting (§3.3) |
| Map and postcard: `mapStyle`, overlays, `postcard*` | + panel (map style, overlays) | profile | A map pane's own config is panel-level already |
| Exports and station info | profile, device, account | profile | |
| Privacy consents | account, device | account | |
| Extension groups (`settings.extension_*`), Tier 1 panel fields, assistant switches and config, integration config | profile, device, account | profile | |
| Extension enable overrides (`extensionOverrides`) | profile, device, account | profile | Keyed by extension (§3.3). Bundles are installed per device: a switch for an extension this device lacks waits until it is installed |
| A placement's own config (`settingsPanel.<placementId>.*`) | panel | panel | |
| Profile identity: call, name, email, club, section | profile | profile | The profile's own data, not a setting |

### 3.2 Not every stored value is a setting

Bookkeeping (what an import last fetched, a crash guard, the status bar's notice history),
UI memory (which section was open, the view and the layout showing, the
dock's front tabs and collapsed panes, pane sizes) and what the app fetches
(spots) are state the app keeps, not choices the operator makes. They stay
plain local state: no levels, no icon, never synced. A value whose loss on a
new device would surprise nobody is state.

### 3.3 Collections

A value that is really several things stored together loses edits when two
devices change different things in it at once: the later write replaces the
whole value, and the other device's change with it. Collections come in three
shapes, each stored its own way:

- **A list changed as a whole** — the logging pills' order, the band list. One
  entry, and the later edit wins, which is right: every edit is the whole
  list.
- **A map keyed by a name** — the extension switches, spotting destinations
  by hook, voice phrases by call, the spot filters' fields. Each key is a
  setting of its own (`extensionOverrides/<extension>`) and cascades on its
  own, so a profile switching one extension on and this device switching
  another off both apply.
- **A collection the operator builds** — CW and voice message sets and their
  folders, keyboard shortcut sets, named layouts (§5.4), profiles (§5.2). One
  entry per member, keyed `<collection>/<memberId>`, holding the member's
  fields, its `pos` and, where the collection has folders, its `parent`. The
  collection is its live members; removing one writes its tombstone.

Two CW message sets, one filed in a folder, with the set in use:

```json
{
  "cwMessageSets/k3x9": {
    "v": { "name": "POTA", "pos": "a0", "parent": "f1",
           "messages": ["CQ POTA DE {{op.call}} K", "{{qso.call}} TU 5NN", "TU 73", "", "", "", "", ""],
           "labels":   ["CQ", "Exch", "TU", "", "", "", "", ""] },
    "t": 1764090000000, "w": "dev-7f2c" },
  "cwMessageSets/p2mq": {
    "v": { "name": "Contest", "pos": "a1",
           "messages": ["CQ TEST {{op.call}}", "{{qso.call}} 5NN", "TU {{op.call}}", "AGN?", "", "", "", ""],
           "labels":   ["CQ", "Exch", "TU", "Agn", "", "", "", ""] },
    "t": 1764093600000, "w": "dev-a91e" },
  "cwMessageSetFolders/f1": {
    "v": { "name": "Portable", "pos": "a0" },
    "t": 1764090000000, "w": "dev-7f2c" },
  "cwMessageSet": { "v": "k3x9", "t": 1764090000000, "w": "dev-7f2c" }
}
```

- **Different members merge; the same member does not.** Two devices adding,
  editing, renaming, moving or removing different members keep every change.
  Two changing the same member keep the later change, all of its fields.
- **`pos` is a fractional-index string.** There is always room between two
  neighbours, so placing a member rewrites no other, and two members given the
  same place are ordered by id.
- **A folder is a member of its own collection, and a member names its
  folder.** Moving a set rewrites that set's entry alone. Two moves made at
  once can leave a cycle of folders; a folder caught in one shows at the top
  level, as `SetTree` already does for a folder it cannot reach.
- **A collection cascades whole.** The narrowest level holding a live member
  supplies the entire collection, so a device's own message sets replace the
  profile's instead of interleaving with them. Saving for a level and
  resetting one act on the whole collection. A collection and its folders
  cascade together, as one: a member's `parent` always names a folder from
  its own level.
- **A wider save can stay hidden behind a narrower add.** One device saving
  a collection for a wider level while another adds a member at the narrower
  one leaves every device on the narrower level's members, the wider save
  hidden until that level is reset. Every device agrees, and that is accepted.
- **The member in use is a plain setting** beside its collection
  (`cwMessageSet`). One naming a removed member falls back to the first, as it
  does today.

### 3.4 Station inventory and configuration

The equipment blob ([station-model.md](station-model.md) §9) holds two
things that belong to different levels:

- **The inventory** — the devices, with their models, transports and
  addresses, the wiring between their ports, their tags and the owner's order,
  and the sound cards the operator hears and speaks through — describes this
  device's hardware. It is a device-level collection (§3.3), one entry per
  device. Device level syncs, so the inventory reaches the account: a backup,
  and what a reinstalled device takes over when it adopts its old id (§5.3).
  Its secrets stay in the keychain and never sync. This replaces the rule in
  [cat.md](cat.md) § Persistence and [station-model.md](station-model.md) §9
  that equipment is never synced.
- **The configuration** — positions, logging sets, the arrangement (single,
  SO2V, SO2R), the SO2R controller or mixer — is how the operator uses that
  hardware, and follows the profile. But a position's slots name devices by
  uuid, and the uuids are this device's: a position carried to another device
  would point at nothing ([station-model.md](station-model.md) §8.3).

So the configuration lives in a scope of its own, **profile on device**
(`profile:<profileId>/device:<deviceId>`), pinned: each device keeps one
configuration per profile, switching profiles switches the station, and no
other device is touched. It is not a level of the cascade; nothing else is
stored there. It syncs like the device level, so a device adopting its old id
(§5.3) gets its positions back with its inventory. While every account has
one profile, it behaves exactly as the device level would.

The layered store leaves the equipment blob as it is; the split into
inventory and configuration comes with the LoFi settings side, when the
inventory first has somewhere to sync to.

Once slots can name capabilities by role — a logical address such as
`rotator#1` or `tag:main` ([station-model.md](station-model.md) §8), which each
device resolves against its own inventory — a configuration that names only
roles means the same thing on every device, and can move to the profile level.

## 4. Storage on the device

One map per scope, in SharedPreferences, under `levels.<account>.<scopeId>`,
where `<account>` is the LoFi account the store belongs to, or `none` on a
device that has not reached one:

```json
{ "logging.showBearing": { "v": true, "t": 1764000000000, "w": "<writerId>" },
  "general.fontScale":   { "x": true, "t": 1764000100000, "w": "<writerId>" } }
```

- A key is the setting's qualified name, `<group>.<field>`: each field of a
  settings group (`general`, `logging`, `radio`, `privacy`, an extension's
  `extension_<key>`) is a setting of its own. The rest of this document names
  a setting by its field alone where the group is plain.

- `v` is the value, `t` the entry's stamp (§5.5), `w` the install that wrote
  it — its own writer id, unique even where two installs share a device id
  (§5.3), so a tie between them still has one winner (§8.1) — `x` a
  tombstone: the value was reset, and the reset must reach other devices. Tombstones are part of the scope's map; a read treats one as
  absent.
- An unsynced entry carries `"s": false`; sync clears it when the server has
  the stamp that was sent.
- Local settings stay where they are, as plain prefs.
- **Each account has its own store.** A device that switches accounts reads
  the new account's store and leaves the old one as it was, so it neither
  pushes the old account's values into the new one nor keeps values the new
  account never receives. Switching back finds the old store, with whatever
  it missed coming in the next pull.

**SharedPreferences, not the database:** settings are read before the
database opens — the first frame needs its font scale and the grid precision
— and every read is synchronous. The maps are small, decoded once at load,
and held in memory; a write updates memory and persists its scope's map.

**The resolver caches.** Typed getters (`settings.keepDeviceAwake`) keep
their API and read through the resolver with no context. A contextual read
names its panel and layout. Resolved values are cached per context and
dropped on every write, so a hot-path read costs a map lookup, not a walk of
five scopes and a `jsonDecode` (which today's getters pay on every call).

## 5. Identity of each scope

### 5.1 Account

The LoFi account the device syncs to. A device without sync keeps its
values in the `none` store (§4), account-level ones included; what happens to
them when it reaches an account is §6's.

### 5.2 Profile

`profile:default` while every account has one profile. The id is the same on
every device, so two devices' profile values meet in one scope instead of
creating two profiles; scopes are per account on the server, so `default`
cannot collide with another account's. Profiles created once switching exists
get UUIDs.

Profiles are a collection the operator builds (§3.3), and each holds its own
member entry: its name, identity fields and `pos` are entries in its own scope
under `_meta`. The account's profiles are the scopes with a live `_meta`;
today's `profiles` map, one value holding them all, goes.

### 5.3 Device

A **device id**, minted once per install and kept local — separate from the
sync device key, which is a bearer credential and must never appear in a
scope id. Designed in its own stage; the open choices:

- **Reinstall:** the new install mints a new id, and its old device's values
  are orphaned unless the operator says "this is my old device", picking it
  from the account's devices by name, platform and last sync. Adopting takes
  over the old id.
- **Editions:** whether Dev, Next and Regular on one machine are one device or
  three. They are separate installs with separate sync clients today.
- **Housekeeping:** a device scope nobody has written for a long time can be
  listed for the operator to forget.

### 5.4 Layout and panel

Today a named layout's id is unique within its view on one device, and a
multiple-placement panel's `#n` is a slot in one device's config store
([layouts.md](layouts.md)). Both are local ids. Once layouts sync inside
profiles they need ids unique across devices, and a single-placement panel
keeps one config shared by every layout showing it, which is why the panel
scope is not nested under a layout. Until layouts sync, the layout and panel
scopes are stored under today's ids and never pushed; the stage that syncs
layouts gives them new ids and renames those scopes to match.

*Proposed, under discussion:* what of a layout syncs, and as how many
entries.

- **A view's layouts are a collection** (§3.3): each layout's name and `pos`
  are its `_meta` entry, in its own scope, and the view's layouts are the
  scopes with a live `_meta`. Today's `<view>.layouts` list, one value naming
  them all, goes: two devices adding a layout at once would keep only one.
  Which one is showing is local state (§3.2).
- **A layout's arrangement** is one entry per part it stores today: the dock
  tree, the pane options and the view options, for each of the wide and narrow
  classes — six entries. Two devices editing different parts of one layout
  keep both edits; editing the same tree keeps the later one whole.
- **Dock state** (the front tab, collapsed panes) and pane sizes are local
  state (§3.2), outside the layout's entries.

### 5.5 Stamps

An entry's stamp is `max(realNowMillis(), the entry's current stamp + 1)`:
the real clock, so time travel never stamps a value that persists
([time.md](time.md) §1), and never below the value being replaced, so an edit
on a device whose clock runs behind still wins over the value it saw. Claims
already stamp their writes this way.

## 6. Migration

When the store is first built, each existing value moves to its setting's
default level, unsynced; local settings stay as they are. A collection's
members become entries of their own, their `pos` following today's order and
their `parent` taken from the folder tree's placement; a keyed map's keys
become settings of their own. `chaseLogging`, a
hand-built version of the layout level, becomes layout-level values on each of
the Chasing view's layouts: the Chasing view's effective value of every key in
`loggingScopedKeys` and of its pill order and hidden pills, written even where
it is today's built-in fallback, since a chase key left unset falls back to
its default, not to the operation's value, and the layout level would inherit
the profile's.

The old keys stay in place, unread, for one release, so that rolling back finds
the settings as they were, without the edits made since. A build that finds an
old key changed since it migrated it — a rolled-back build ran in between —
migrates that value again, as an edit made now.

**The first sync onto an account that already has values must not overwrite
the account's** with stamps that are newer only because the migration just
ran. A fresh install has no stored values, so it simply takes the account's.
A device with values of its own — the `none` store, or another account's —
settles them with the question it already asks about its QSOs when it
reaches an account that holds data: **replace** takes the account's settings
and leaves this device's behind; **combine** keeps the account's value
wherever both hold one and adds this device's values where the account has
none, stamped as edits made now.

## 7. In the UI

Each field shows the icon of the level its value comes from, and tapping it
opens §2.2's menu. A pinned setting shows its icon without a menu, and a value
still at its built-in default shows the default level's icon, dimmed.

- **Settings** reads with no panel or layout context, so it shows the
  profile, device, account and local levels.
- **A panel's settings** show its own fields (panel level) and the core
  settings its descriptor names, each with the levels it allows: the logging
  panel's names its display toggles (+ layout) beside how the operator logs
  (profile, device, account).

Proposed icons, from the app's Material Design Icons set: panel
`dockWindow`, layout `viewDashboardOutline`, profile `cardAccountDetailsOutline`,
device `cellphoneLink`, account `cloudOutline`, local `cellphoneLock`. The UI
stage picks the final set.

## 8. Sync with LoFi

Settings join `/v1/sync` as a fourth side, `settings`, next to operations, QSOs
and claims, and reuse its machinery: per-side windows and opaque cursors,
push batches, per-record errors, backfill then forward paging, and cooldown.
PoLo's per-device `client.data` blob (`/v1/client/settings`) stays as it is,
and HaLo does not use it: it is replaced as a whole on every write, which is
exactly the conflict this design avoids.

### 8.1 Records

One record per entry:

```json
{ "uuid": "<UUIDv5 of scope|key>", "scope": "profile:default", "key": "logging.showBearing",
  "value": true, "updatedAtMillis": 1764000000000, "updatedBy": "<writerId>", "deleted": false }
```

The uuid is derived from scope and key, so the two devices that write the same
entry write the same record, and everything in the sync path that is keyed
by uuid works unchanged.

**Conflicts are per entry, last writer wins.** Two devices collide only when
both change the same setting at the same level, and then the later change is
the right answer. Changing different settings, or one setting at different
levels, never collides. A collection's members are entries of their own
(§3.3), so two devices changing different members of one collection do not
collide either; a list changed as a whole, and a single member, win or lose
whole.

**Ties break the same way on both sides.** Today the server keeps the incoming
write on a tie and HaLo keeps its own, so two devices whose stamps tie keep
different values forever. A settings record compares `(updatedAtMillis,
updatedBy)` on the server and on every device, so a tie has one winner
everywhere.

**A losing write is dropped, and the winner arrives in the next pull.** The
server drops a stale write without an error, as it does for QSOs; the
winning record's `updated_at` is past the loser's last pull, so the pull
brings it, and its stamp wins locally too.

**A reset is a tombstone:** `deleted: true` with a fresh stamp, so it beats the
value it removes on every device. Tombstones are kept; they are a few bytes
per reset.

### 8.2 Server

A `setting_entries` table: `account_id`, `uuid`, `scope`, `key`, `data` (json:
value, stamp, writer), `data_updated_at`, `deleted`, `updated_at`,
`updated_by_id`, with a unique index on `(account_id, uuid)` and the feed's
`(account_id, updated_at, id)`. The server knows nothing about what a setting
means:

- it checks the scope's form and the key's length, and caps a value's size
  — 64 KB per value, and 10,000 entries per account, tombstones included,
  each refused past its cap as a per-record error; push batches are bounded
  by bytes (1 MB) as well as by count;
- it refuses a stamp more than a few minutes past its own clock, as a
  per-record error carrying the server's clock: the server has no skew guard
  today, and a device whose clock runs a day ahead would otherwise win every
  setting it writes for a day. The device restamps the refused entry to the
  server's clock and sends it again in the same round, so it neither keeps
  resending a refused stamp nor wins locally with one;
- a dropped write leaves the stored record untouched, `updated_by_id` and
  `updated_at` included: a forward pull skips records the pulling device
  last wrote, so a loser stamped as their writer would never receive the
  winner;
- it writes no `changes` audit row, as claims write none: an import or a
  migration writes hundreds of entries at once, and each record carries its
  own writer and stamp.

Operation guests (`/v1/operations/:id/sync`) get no settings: they belong to
the account.

### 8.3 Order within a round

Settings go first, and are small enough to pull whole: a new device has its
settings before the QSO backfill, which can take minutes. A device pulls every
scope on the account, including other devices' — that list is what device
adoption (§5.3) picks from — and the resolver reads only its own.

## 9. Exporting and importing

Settings leave the app as a **`.h2kcfg`** file: JSON, indented so a person can
read it. A file holds one or more levels, each as plain values:

```json
{
  "ham2k-settings": 1,
  "app": "Ham2K Logger 26.11.0",
  "exportedAt": "2026-11-25T18:00:00Z",
  "profiles": [
    { "name": "Contesting",
      "settings": { "logging.showBearing": true, "logging.defaultReportCW": "599" },
      "layouts": [
        { "view": "operation", "name": "Contest", "arrangement": { }, "settings": { } }
      ] }
  ],
  "account": { "settings": { } },
  "device": { "name": "Shack Mac", "settings": { } }
}
```

**What can be exported:** one profile, with its layouts and their panels'
values; the account; this device; one layout with its panels' values; or
everything — the account, every profile and this device. Never local
settings, never tombstones, never secrets: a `secret` field is left out
exactly as a layout file leaves it out.

**A file carries values, not stamps or scope ids.** Profile, device and scope
ids mean nothing on another device or another account, so the file names
levels, and the importer decides where each goes. `profiles` is a list: one
entry for a profile's export, every profile for "everything".

**Importing maps each section onto a target:** a profile's section onto any
profile — the one it came from, another one, or (once switching exists) a new
one — the device section onto this device, the account section onto the
account. A layout section adds its layouts to the target profile, with fresh
ids and fresh panel instance ids, as importing a layout file does. Each
section is **merged** (the file's values written over the target's) or
**replaced** (the target's other values at that level reset as well).

**Every value is checked against its declaration.** A value for a level its
setting does not allow is skipped and listed in the import's summary; a key
the app does not know — an extension not installed here — is kept, so the
extension finds its settings once installed. An import is an edit made now:
its values are stamped at import time and sync like any other.

A file whose `ham2k-settings` version is newer than the app reads is
refused, saying so.

**A collection is written the way a person reads it:** an ordered list, its
folders nested, each member with its member id, rather than the
`<collection>/<id>` entries and `pos` strings it is stored as. A member id is
the collection's own, not a scope's, so merging a file back updates the same
members instead of adding copies. The importer turns it back into entries,
with fresh `pos` values in the file's order.

The `arrangement` inside a layout section is the same structure a `.h2klyt`
layout file holds ([layouts.md](layouts.md) § Layout files), in JSON rather
than YAML, so both files go through one importer for arrangements. It carries
each pane's values the way a layout file does, naming panels rather than
placements, so a layout section has no separate list of panel values.

## 10. Extensions

An assistant reads and writes any level. `host.getSettings` adds, per setting,
the level its value comes from and the values at each level;
`host.updateSetting` takes an optional `level`, which must be one the setting
allows; and an extension's own group is leveled like any other setting.
Hidden and local settings are read-only: the ones `host.getSettings`
returns today (`syncEnabled`, and the account's `developerMode` and
`enabledExperiments`) stay readable, and no extension writes one. This is new SDK surface, so it lands in an open API level
with its pages under `docs/extensions/`.

## 11. Not here yet

- **Credentials.** Service accounts and their secrets stay where they are, in
  the keychain; moving them into profiles is later work.
- **Profile switching.** One profile per account until then (§5.2).
- **PoLo.** This is HaLo's own: PoLo neither reads nor writes these entries.

## 12. Open questions

1. **Layouts (§5.4):** what of a layout syncs, and as how many entries.
