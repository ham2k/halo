# Porting app-polo's activity extensions

Status: **every activity is ported** (A0–A5). Tracking issue:
ham2k/halo-dist#148.

Companion to [contests.md](contests.md), which owns the twelve contest
extensions and, per the decision in §5 below, also owns `fd`, `wfd` and
`colonies`.

---

## 1. Summary

app-polo ships 21 activity extensions. HaLo has ported two — `pota` and
`sota` — and they exercised every hook the rest need except two, both of which
every activity depends on and neither of which existed: **nothing scored an
activation**, and **nothing produced a submittable per-reference log**.
Seventeen of the nineteen remaining activities implement `scoringForQSO`, and
so do the two already ported.

So the port is a little shared infrastructure — built in A0, §3.1 and §3.2 —
plus a long tail of small, near-identical extensions. The shared work came
first because it was also a retrofit for `pota` and `sota`.

---

## 2. Current state (verified)

Read against POTA's `src/index.ts` — the built-in then, the catalog's
`ham2k-pota` in [ham2k/extensions](https://github.com/ham2k/extensions) now — and app-polo at
`/Users/sd/Work/ham2k/app-polo/src/extensions/activities`.

**Hooks that already carry an activity.** `activity` (logging/operation
controls, `suggest`), `ref:<type>` (validate/decorate/title), `adifFields`,
`spots` (fetch, self-spot, other-spot), `lookup`, `dataFile`, `account`.
POTA uses all but `account`; SOTA adds it. No new hook *category* is needed
for the reference-based activities.

**Data files map almost 1:1.** `DataFileDefinition` already has
`fetchType: 'csv' | 'json' | 'raw'` with `csvToLookupEntry` /
`jsonToLookupEntry`, and the host owns batching, progress and the `lookups`
table. app-polo hand-writes that loop per activity (`WCADataFile.js` is 180
lines); the HaLo equivalent is roughly 25.

**Cross-extension sharing works.** The contests thread already shares by
relative import — `rsgb-vhf-tests` reaches into `r1-vhf-tests` for the EDI
writer (`import { qsonToReg1test } from "../../r1-vhf-tests/src/reg1test.ts"`)
— so one activity can host a module the others import. A module that outgrows
that goes the way the Cabrillo writer did, into a shared package the kernel
holds.

**The scoring seam is the right shape.** `contestScorer` in
`extensions/sdk/src/scoring.ts` already does the checkpointing, day
sectioning, live-candidate and segment resolution an activity scorer needs,
and `scope: {refTypes: [...]}` already keeps a scorer away from operations
that aren't running it. `app/lib/tools/scoring_summaries.dart` renders any
scorer's tallies with no per-scorer code.

---

## 3. The gap

Five things stood between the ported pair and a mechanical port of the rest.
The two shared ones are built; three remain, and each blocks only itself.

### 3.1 Activation scoring (blocking, shared) — **BUILT (A0)**

Shipped as `extensions/sdk/src/activityScoring.ts`; `pota` and `sota` are
retrofitted onto it. What follows is the gap it closed; §4 is the design as
built.

No HaLo equivalent of app-polo's `generateActivityScorer` /
`generateActivityOperationAccumulator` / `generateActivitySumarizer`
(`src/extensions/shared/activityScoring.js`). It supplies:

- `value` per QSO, and duplicate detection relaxed by `uniquePer`
  (`band`, `mode`, `day`, `ref`) with the `newDay`/`newBand`/`newMode`/
  `newRef`/`maybeDupe` notices;
- per-reference activation counts (`activatedRefs`), hunted-reference counts,
  and the `N/qsosToActivate` → `N ✓✓` summary;
- the multi-reference operation totals block.

Design in §4.

### 3.2 Per-reference exports — **BUILT (A0)**

Every app-polo OTA activity offers one ADIF per activated reference
(`suggestExportOptions` returning `exportData: {refs: [ref]}`), because
activating two parks at once means owing the program two logs, one claiming
each. HaLo's `pota` and `sota` registered **no `export` hook at all**.

The shared `extensions/sdk/src/activityExports.ts` helper,
`activityExportHook(rules)`, offers a stable `exportType` (`potaActivation-adif`) and a
per-reference `exportKey` (`pota-adif:US-0001`). Both round-trip into
`generateExport`; the Exports panel keys selections by station callsign,
hook key, and export key, so each park's file is independently selectable.
An omitted export key defaults to the export type for hooks offering one
option of each type. `generateExport` reads the reference from the key,
narrows the operation to that one activation ref, and delegates to the
`adif` extension in the runtime, so each file is byte-identical to a normal
export of that narrowed operation.

This is the multiplicity ham2k/halo-dist#389 left unbuilt for want of a
producer; it consumes #389 rather than changing it, declaring `refType` so the
core slices to the segments where the activity was actually running.

A program whose uploader refuses a file spanning two UTC days — PPOTA's —
sets `splitByUtcDay`, and an operation across 00:00 UTC is offered one file per
reference AND day (`ppota-adif@2026-07-01:PPAR-0004`), each counted and dated
by its own contacts. The days are listed from the same per-reference segment
slice the core hands `generateExport` (`ExportOptionsRequest.segments`), so a
day spent only hunting, or at another park, after a break is not offered as an
empty file.
A log of one UTC day is offered what it always was.

**POTA is the exception: one file for every park.** Its uploader reads
`MY_POTA_REF` and `POTA_REF` as comma-separated lists, so an n-fer owes POTA
ONE file claiming all its parks, and offering a file per park would have the
operator upload the same contacts several times. `ham2k-pota` registers its own
`export` hook rather than this helper: one option (`ham2k-pota-adif`, the same
`potaActivation-adif` type, so the operator's settings for it carry over), named
for every park, with no `ref` and the comma-joined list as `templateData.ref`.
That joined value matches no single park, so the core slices to every segment
where ANY park was activated, and the operation reaching `generateExport`
carries them all. Each record's `MY_POTA_REF` still comes from its own
contact's segment, so a log that moved parks at a break is one file whose
contacts each claim only the parks they were made at.

Not to be confused with the *other* multiplicity, which **is** built (A0):
**one QSO can owe several ADIF records.** §4's per-reference rule says a
park-to-park contact with a two-park station counts twice, and a program that
takes one reference per record has it submitted as two records — so
`adifFields` gained `fieldCombinationsForOneQSO`, returning one field set per
record, and the exporter writes that many, shifting each successive record's
`QSO_DATE`/`TIME_ON` by a second (as app-polo's `qsonToADIF.js:144` does).
The reference-activity factory's split programs implement it (§4b). That is
per HUNTED reference, WITHIN one file; §3.2's is per ACTIVATED reference,
ACROSS files. The two compose: activate two references, work a station
standing in two others, and you get two files of two records each. POTA's
own files split neither way: its `POTA_REF` names every hunted park
comma-joined, so the same contact is one record in one file. A state-park
file that includes POTA's fields still gets a record per hunted park, each
naming its park in `SIG_INFO`, because those sponsors count records. The
full ADIF export splits neither way: it is one record per contact, as app-polo's is.

Each file also carries only its OWN program's fields. `generateExport` names
the activity as the delegated request's `mainHandler` — app-polo's main handler
— and the `adif` extension asks that one `adifFields` hook rather than the
whole category. Activate a park that is also a lighthouse and you owe two
files, and neither claims the other's reference, where asking every hook writes
two `MY_SIG`/`MY_SIG_INFO` pairs into every record and leaves the receiving
program to pick. Nobody else's fields reach the file either — the other
program's hunted `SIG` pair, a contest's exchange, the satellite's `SAT_NAME` —
because a submitted file is one program's log. The full ADIF export, which
claims nothing, names no main handler and gets the hooks of every program the
contact carries a reference for (polo's `includeOtherRefs`;
docs/extensions/import-export.md, `adifFields`). Contest exports name themselves the
same way.

What a program says it ALSO reads is a list on the rules, `includeFieldsFrom`:
POTA names `satellites`, since a park worked through a bird is still a park
activation and `PROP_MODE`/`SAT_NAME` describe the contact rather than claiming
it. That is the whole difference — a rival program's `MY_SIG` claims the log,
a satellite's fields describe the QSO — and only the program itself can say
which of the two another extension's fields are.

POTA writes `MY_POTA_REF` comma-joined over every activated park, where
app-polo names a single one and writes a file per park; `MY_SIG_INFO`, which
takes one reference, names the first.

### 3.3 The GMA spot-posting API (shared) — **BUILT (A1)**

`GMAPostSpotAPI` / `GMACommonPostSelfSpot` / `GMACommonPostOtherSpot` are
shared by seven activities: `bca`, `blha`, `eca`, `ela`, `gma`, `mota`, `wca`.
Ported once into `extensions/shared/gmaSpots.ts` and imported by relative path.
It lives outside any extension directory because no single one of them owns it;
`build.mjs` lists its bundles explicitly, so nothing there is mistaken for an
extension. `postOtherSpot` is not ported yet — none of A1's programs use it.

### 3.4 Build-time API keys — **BUILT** (the secrets store, #411)

Three of app-polo's activities sit behind a key, and not only for their lists:
`tota` puts one in its data-file URL as a query parameter, while `wwff` and
`llota` send one as an `X-API-Key` header on their spot feeds and spot posting.
So `wwff` and `llota` can be ported without a key and simply lose spotting;
`tota` cannot be ported at all without one.

HaLo had `fieldType: 'secret'` for *user-entered* credentials but no way to
thread a build-time app secret into an extension. It does now:

- `app/lib/config/secret_policy.dart` decides which extension may read which
  secret — by default its own `KEY_*` prefix (see `docs/extensions/README.md`);
- `host.secret(name)` returns it, and the kernel stamps the caller's identity
  onto the call — `'secret'` is in `IDENTITY_HOST_METHODS` — so an extension can
  only ever receive secrets that policy grants it;
- values come from the environment into a gitignored
  `app/lib/config/secrets.dart`, generated from `secrets.dart.example`.

Every consumer must expect null and degrade: a fresh checkout, a fork and any
build without the secret all have none.

A flat key map plus one accessor is a **stopgap**. A proper secrets service, and
flags to gate the external calls that use these keys, are planned — written up
under "Planned: a secrets service, and flags to gate external calls" in
`docs/extensions/README.md`.

### 3.5 Satellites (bespoke)

HaLo has no satellite support of any kind. app-polo's extension is small — 256
lines across five files — but almost none of it is award logic: it is a picker,
a radio action, and three ADIF fields.

**This section's earlier assessment was wrong and is corrected here.** It
claimed satellites needed "a transponder picker no existing `input.kind`
covers". That was true when it was written; the contest work has since shipped
`kind: 'options'` (a searchable set with a code and a name, for QSO-party
counties and park abbreviations), and a transponder list is exactly that shape.
Re-checking what the core can already do turned four assumed gaps into two.

#### What app-polo does

| | |
|---|---|
| Reference | `{type: 'satellite', ref: 'SO-50/145.85/fm'}` — name, uplink MHz and uplink mode joined by `/` |
| Data | `polo.ham2k.com/data/satellites.json`: per bird a `name`, `aliases`, and parallel `uplinks`/`downlinks` arrays of `{lowerMHz, upperMHz, mode}` |
| Picker | one dropdown row per satellite × uplink, labelled `SO-50 • Fm: 145.850 → 436.795` |
| On select | writes the QSO ref, **tunes the radio** to the uplink, and stores `operation.satellite` |
| New QSO | `prepareNewQSO` copies `operation.satellite` onto each new QSO |
| Exchange | forces the `grid` field on — a grid is the normal satellite exchange |
| ADIF | `PROP_MODE: SAT`, `SAT_NAME`, `BAND_RX` from the matching DOWNLINK |
| QSO list | shows the other station's 4-character grid |

#### What HaLo already covers

- **The compound reference.** Refs are opaque strings; `custom` already ships one
  built from two fields (§3.6). Nothing needed.
- **The data file.** `dataFile` + `jsonToLookupEntry`, one row per bird with the
  transponder arrays in `data`. Note `queryLookups` caps at **100 rows** — fine
  for ~40 active birds, but it is a silent cap, so store per BIRD, not per
  transponder.
- **The picker.** `kind: 'options'` on `loggingControls`. The option list is
  data, not a closure, and `loggingControls` is a hook call — so it can read the
  data file and expand each bird's uplinks per call.
- **The per-operation default.** `OptionsInputDescriptor.suggestedValue`,
  computed from the operation's own satellite ref. No `prepareNewQSO` equivalent
  is needed, and no new operation field: the operation carries a ref like every
  other activity.
- **The ADIF fields.** `adifFields.fieldsForOneQSO`, and `bandForFrequency` is
  already in the SDK.

#### The two real gaps

1. **Tuning the radio from a control.** `CommandAction.setVfo` exists and does
   exactly the right thing — but only the `command` hook can emit actions. A
   `loggingControls` selection writes its value through the core and cannot ask
   for anything else to happen.
2. **An exchange field that is a QSO field, not a ref field.** Every input
   descriptor targets a `refType`; `their.grid` is neither. There is no way for
   an extension to say "show the grid field on this QSO".

A third, minor: no equivalent of `relevantInfoForQSOItem`, so the QSO list would
not show the worked station's grid.

#### Options for gap 1 — **C was chosen and built**

| | Cost | Gives up |
|---|---|---|
| **A. Command only** (`SAT SO-50`) | none — `setVfo` + `updateQso` already work end to end | the picker; the operator types a name |
| **B. Picker only** | none | tuning; the operator sets frequency themselves |
| **C. Both** ✅ | none | nothing, but two ways to do one thing |
| **D. Let controls emit `CommandAction`s** | a core change to the control result path | nothing |

C ships the picker AND the command, and needed no core change at all. D remains
the honest fix and is reusable — any control that should have a side effect
wants it — so if a second extension needs one, build D and let the picker tune
directly.

What that means in practice:

- `operationControls` is a **`form`** with one `select` of every transponder,
  because `operationControls` renders only `refList` and `form` (an `options`
  control there would silently never appear). It sets the operation's bird.
- `loggingControls` is **`options`**, whose `suggestedValue` is that same bird —
  so a pass is one choice rather than one per contact, which is what app-polo's
  `operation.satellite` buys, without a second place to store it.
- `SAT SO-50` tunes and names in one move. It merges `refs` rather than writing
  them, because `updateQso` writes whole fields and a bare list would drop the
  park the contact is also for.

Gap 2 is smaller than it looks: a grid can be typed into the exchange the same
way any other field is, and forcing it on is a convenience. **Deferred.**

#### Two things the data settled

The feed was read before any of this was written, which is the rule this port
learned the hard way.

- **`aliases` does not exist.** app-polo's picker label appends `sat.aliases`;
  no bird in the feed has the field. Dead code, not ported.
- **AO-7 is why the reference names a TRANSPONDER.** Of 38 birds only two have
  more than one uplink, and only AO-7's differ in downlink band — 2m up → 10m
  down, 70cm up → 2m down. A reference naming just the bird would put the wrong
  `BAND_RX` on half its contacts and tune 300 MHz away.

`fmtFreq` is not used for these labels: it reads its argument as kHz, so
QO-100's 10489.5 MHz renders as "10.489.500" (as it does in app-polo).


### 3.6 Custom: one activation reference

`custom` is the only activity with nothing to search — the operator names the
program, the reference and an optional name, so there is no list, no lookup and
no validation beyond "not empty". HaLo's closest existing surface is the
`kind: 'form'` operation control the contest work added, which reads and writes
**one** ref of a type.

app-polo lets an operation carry SEVERAL custom references, added one at a time
through a bespoke three-field composer with its own add/remove list. HaLo ships
**one**, deliberately: a repeating add/remove group is a core addition to
`FormDefinition` and its renderer, and nothing in the submitted log depends on
it — `MY_SIG_INFO` carries a single reference in either app. Hunting is
unaffected; a QSO records as many of the other station's references as it is
given, and its own export writes one record each; the full ADIF names the
first in its one record, as app-polo's does.

If someone actually needs to activate two unsupported programs at once, the
repeating group is the fix, and it is worth doing properly rather than
approximating with a delimiter convention.
---

## 4. Design — the activity scorer

`activityScorer(...)` is a **`ContestScorer` factory**, not a new harness: it
returns the three pure functions `contestScorer` already wraps, so
checkpointing, day sections, the live path and segment resolution are
inherited unchanged.

```ts
// extensions/sdk/src/activityScoring.ts
export interface ActivityScoringRules {
  key: string                 // 'pota'
  label: string               // 'POTA'
  icon?: string
  activationType: string      // 'potaActivation'
  huntingType: string         // 'pota'
  qsosToActivate?: number     // default 10
  allowsMultipleReferences?: boolean
  uniquePer?: ('band' | 'mode' | 'day' | 'ref')[]
}
export function activityScorer(rules: ActivityScoringRules): ContestScorer<ActivityScoresheet>
```

Registered the same way a contest is:

```ts
registerHook('scoring', {
  hook: contestScorer(activityScorer(POTA_RULES), {
    scope: { refTypes: [ACTIVATION_TYPE, HUNTING_TYPE] },
  }),
  key: 'pota',
})
```

Two things do **not** carry over from app-polo and are worth stating, because
both are easy to get wrong:

**The scorer must read the operation's activation refs itself, not the
harness's `ref`.** `contestScorer` resolves a single ref (`refs.find(...)`) —
correct for a contest, which has one. A POTA n-fer activates several parks at
once and app-polo scores each, keying them apart inside one shared score
object via `activatedRefs[ref.ref]` (`src/extensions/scoring/index.js:139`
pushes one handler entry per operation ref, all sharing the key `ref.type`).
`scoreQso` receives `operation`, so the scorer filters
`operation.refs` for `activationType` itself. No harness change; just don't
trust the singular `ref` for the activation side.

**Duplicate detection is scoresheet state, not a log re-scan.**
`generateActivityScorer` calls `filterNearDupes({qso, qsos, ...})` — an O(N)
scan of the whole log per QSO, i.e. O(N²) per operation. HaLo's harness folds
a running scoresheet forward instead, so the rules become a lookup into a
`workedByCall`-style map, exactly as `core/scoring`'s `scoring.ts` already
does for its own dupe rule. Port the *rules*, not the scan.

**Each activated reference keeps its own history.** app-polo runs one handler
per operation ref and hands `filterNearDupes` that ref as `withSectionRefs`,
so a contact is compared only with the ones made in sections naming it. The
port's records carry the references a contact was made FROM beside the ones
it hunted, and `scoreQso` rules once per activated reference against the
records naming it: a station worked before a `break` is a first contact at
the park after it, a reference that carries across the break (the trail both
parks sit on) still sees the repeat and is not credited twice, and coming
back to a reference brings its history back with it. The row shows one
verdict, so the contact is a duplicate only when every reference calls it
one; otherwise it says `dupe: false`, which is what stops core's
call+band+mode rule from striking it. `distinctCallsPerDay` counts stations
per reference the same way. An operation activating nothing has one history,
the whole log's.

**A first contact from a reference is cleared with no prior contact in
hand.** Everywhere else the scorer says `dupe: false` only about a station it
has a record of, because it folds only the segments it runs for and core
holds the whole log. Here the absence is the evidence: a segment the scorer
skipped activated none of its references, so nothing worked in it was worked
from this one, and core's duplicate (a station worked on the drive between
two parks, or from a summit before the park) is struck. A chaser's operation
has no reference to be first from, and stays silent about a station it has
no record of.

**A contact that states its time is judged where that time falls.** The live
pass is handed the current segment, which is right for a contact being made
now. One being edited, or entered late with a manual time, belongs to the
segment its time falls in, and the harness scores it there: the repeat of a
station worked at the earlier park is a duplicate while its row is open, not
only once the save rescores it. Selection still follows the current segment,
so an activity that is no longer running rules on nothing until the batch
pass.

**A park-to-park contact counts once per reference, not once.** app-polo's
`value` on the activation side is `refCount || 1`, and that is the programs'
rule rather than an arithmetic slip: a single on-air contact with a station
declaring two references is submitted as two records, one per reference, so it
advances the activation by two. POTA takes both references in one record and
credits each, which is the same count. A station at one reference, or at none, is one
contact. Only `allowsMultipleReferences` programs (`pota`, `llota`, `tota`) can
reach a count above one — elsewhere the hunted refs are sliced to at most one
first. Ported as-is.

Retrofitting `pota` and `sota` onto this was the acceptance test: their
`scoring: {...}` blocks in app-polo (`qsosToActivate: 10 / 4`,
`uniquePer: ['band','mode','day','ref'] / ['day','ref']`) became the rules
literal. Covered by 22 rule tests under `node --test` plus six integration
tests driving the real bundle through QuickJS
(`packages/halo_extension_host/test/activity_scoring_test.dart`).

**Two things it needed from the core, and one it still does.** `newDay` and
`newRef` joined `scoring_labels.dart` (an unlabelled notice reaches the operator
as raw camelCase). The Information panel's per-scorer heading looked up a ref
whose `type` equals the scorer key — true of a contest, false of an activity,
whose ref type is the key plus a suffix — so it now falls back to a prefix
match and an activation is headed "POTA US-0001" rather than "pota".

**Hunting selects a scorer too.** `scorersFor` reads the OPERATION's refs,
which name what it ACTIVATES — a chaser activates nothing, so an operation that
only hunts once selected no activity scorer at all. That left the core
call/band/mode dupe rule as the only one applying to the most common way HaLo is
used: a station worked at one park read as a duplicate when spotted at another,
in the spot list and in the call-info pills alike.

`scorersFor` now also takes the ref types found in the LOG and in whatever is
being scored, and selects a matching scorer with a **null ref** — an activity
reads the references it is activating off the operation rather than off that ref
(`activationRefsOf`), so a hunt-only selection needs no synthetic ref and
correctly earns no activation credit.

Not app-polo's `generalHuntingType`, which adds every activity's handler to
every operation. That is free in-process and is not here — each scorer is a
bridge crossing carrying the log, and it does not scale to nineteen activities.
Matching on types actually present adds at most one scorer per program hunted.
`ScoringService` caches the log's types in `local_data.huntedRefTypes` so the
live paths select from a short list instead of rescanning the log per keystroke;
they add the refs of the work in hand as well, so the first contact with a new
program selects its scorer before any rescore has recorded it.

**A scorer with no stake rules on nothing.** The spots pass selects from the ref
types of every spot on the board, so one park spot brings POTA in on a QSO Party
operation — and POTA's per-day rule would call a party station worked yesterday
`newDay`, un-striking a spot the party scorer calls a duplicate (a park hunted
earlier in the log does the same to the entry row's pills). Two guards, either
sufficient. The host consults a hunt-only scorer only about contacts hunting
its references (`judgesCandidate`): `scoreCandidates` and `scoreQso` don't ask
it about the rest, and the full rescore drops its verdicts on them. And
`activityScorer` gives no worked-before verdict — no notice, no `duplicate` —
on a contact it could award nothing (no activation on the operation, none of
its references on the contact). The second is the rule; the first saves the
bridge call and covers bundles built before it.

**A multi-op activation shows each operator's own progress.** POTA credits
each operator of a multi-op activation separately, so a park at 12 ✓ can
still leave one operator short. The scorer keeps each reference's credit
split by the contact's `our.operatorCall`, and the activation detail adds a
row under each reference with every operator's count, or a tick at the
threshold. The row appears once a credited contact was logged by an
operator other than the station call in effect for it — decided per
contact, so a segment's station call is the one that counts, and compared
by base call, so a solo DL1ABC/P activation is no guest. Deliberately
narrow:

- The reference's own line, `summary` and `activated` still count the
  station as a whole.
- Duplicates stay the station's: a hunter who worked N0A and then N0B on the
  same band, mode and day credits N0A only.
- A contact with no operator recorded counts for the reference and for no
  operator — attributing it to the station call would credit someone who
  may never have been at the key.
- On for every program; one whose award credits only the station sets
  `tracksOperators: false`.

---

## 4b. Design — the reference-activity factory (A1)

A dozen of app-polo's activities are the same file copied: a program that is a
list of places with codes, activated by working people from one, with no API
beyond a downloadable list. `referenceActivity(config)`
(`extensions/sdk/src/referenceActivity.ts`) builds their `ref:<type>`,
`activity` and `adifFields` hooks from that config; each extension supplies the
config plus its own `dataFile`, which is the one genuinely per-program part —
every list has its own shape.

Scoring and exports stay separate factories the extension composes itself, so a
program can have neither: `pga` scores nothing in app-polo and registers no
`scoring` hook here.

`pota` and `sota` deliberately do NOT use it. They have live APIs, spot feeds,
accounts and n-fers; hand-written is the honest way to say so.

Two details worth knowing before adding the seventh program:

- The config takes the extension's own `tFor`, and the factory looks up a fixed
  vocabulary — `invalidReference`, `unknownReference`, `activationControl`. A
  program that omits one gets the raw key in its UI.
- `wca:` scoping — and the softer `wca <ref>`, which merely puts that
  extension's hits first — reaches the extension in the activity search through
  its manifest: the scope WORD comes from each `ref:` type it declares
  (`ref:wcaActivation` -> `wca`) and from its own key, and the hook asked is
  the extension that returned the control, never the control key's prefix
  ([activities.md](../extensions/activities.md)). A program that leaves its type out of
  `hooks` is still scoped by the type its control lists, but is not offered
  from the search while switched off.

`huntingType` became optional on `activityScorer` for these: several of the
castle and lighthouse awards only recognise activations, and app-polo says so by
leaving it off its Info. Their scorers then credit one per contact and report no
hunting tally.

**A2 added the hunting side** — `huntingType` on the factory brings a per-QSO
control, SIG/SIG_INFO on export, and other-spotting — plus three rules that
batch's awards need and A1's never did. Each is configuration because the
programs genuinely disagree, not because the shape was unclear:

| Rule | Who needs it |
|---|---|
| `splitRecordsPerHuntedRef` — one ADIF record per hunted reference, or one naming them all | split: `mota`; join: `gma`, `siota`, `wwbota`, `zlota` (`pota`, outside the factory, joins in its own files and splits in the state-park files that include its fields) |
| `qsosToActivate` as a function of the activated references | `wwbota` (10 in S5/Z3, else 25), `zlota` (1–4 by kind of place) |
| `freshRefRescuesActivation` — does a fresh hunted reference rescue the activation credit on a repeat contact? | false for `mota`, `siota`; true elsewhere |
| `tracksActivation` — does the award have a threshold at all? | false for `mota`, which counts nothing |

A joining program must declare NO `fieldCombinationsForOneQSO`, not one that
returns a single set — the exporter would otherwise ask twice for one answer.
POTA declares it for the files that include its fields, and answers its own
with an empty list, which leaves them to `fieldsForOneQSO`.

HOTA and PPOTA, which only the catalog carries, brought two more:

| Rule | Who needs it |
|---|---|
| `distinctCallsPerDay` — does the activation count different callsigns in a UTC day, rather than contacts? | `hota`, `ppota`: five different stations, so a two-park station is one, and so is a station worked again that day at no reference |
| `splitByUtcDay` (on `activityExportHook`) — one file per reference and UTC day? | `ppota`, whose uploader refuses a log spanning two |

---

## 5. Scope

**In:** the sixteen reference-based activities, `custom`, `satellites`, and
the shared infrastructure in §3.

**Out — moved to [contests.md](contests.md):** `fd`, `wfd` and `colonies`.
They are contests wearing activity clothes — Cabrillo headers,
`qsoToCabrilloParts`, typed exchange fields, ARRL/RAC section tables — and
they need that thread's `cabrillo.ts`, form inputs and exchange handling. Two
of the three are already acknowledged there (§5's exchange survey is "all 12
contests plus Field Day"). Add all three to that porting sequence.

---

## 6. Porting sequence

| Step | Content | Why here |
|---|---|---|
| **A0** ✅ | `activityScorer` and `activityExportHook` in the SDK; per-record ADIF combinations; retrofit `pota` + `sota` | §3.1/§3.2. Unblocks everything; fixes the two shipped activities |
| **A1** ✅ | `bca` `blha` `eca` `ela` `wca` `pga` + the GMA spot API and the `referenceActivity` factory | Six activation-only extensions over one data-file shape and one spot API — widest validation for the least code |
| **A2** ✅ | `gma` `mota` `siota` `wwbota` `zlota` | Adds hunting refs and a second reference type per extension |
| **A3** ✅ | `wwff` `llota` `tota` | The three behind API keys; `tota`'s LIST needs one |
| **A4** ✅ | `custom` | Free-form SIG/SIG_INFO; no data file, no scoring, no network — a three-field `kind: 'form'` control, §3.6 |
| **A5** ✅ | `satellites` | §3.5. The only non-award activity: a picker, a `SAT` command, and three ADIF fields |

A1 is one PR, not six: the six differ only in reference regex, data-file URL
and strings, and splitting them would review six copies of the same diff.

---

## 7. Appendix — per-activity readiness

`Refs`: A = activation-only, H+A = hunting and activation.
`Spots`: F = fetches a spot feed, S = posts self-spots, O = posts spots for
others. `Score` = implements `scoringForQSO` in app-polo.

| Activity | Refs | Data file | Spots | Score | Step | Notes |
|---|---|---|---|---|---|---|
| `bca` | A | Google Drive CSV | S | ✓ | A1 | shared scorer |
| `blha` | A | Google Drive CSV | S | ✓ | A1 | shared scorer |
| `eca` | A | JSON | S | ✓ | A1 | own scorer |
| `ela` | A | JSON | S | ✓ | A1 | own scorer |
| `wca` | A | CSV | S | ✓ | A1 | also handles `ecaActivation`/`bcaActivation` |
| `pga` | A | CSV | – | – | A1 | no spotting, no scoring |
| `gma` | H+A | CSV | S O | – | A2 | hosts the shared spot API |
| `mota` | H+A | CSV | S O | ✓ | A2 | |
| `siota` | H+A | CSV | – | ✓ | A2 | |
| `wwbota` | H+A | CSV | F S O | ✓ | A2 | |
| `zlota` | H+A | JSON | F S O | ✓ | A2 | app-polo also registers `setting` |
| `wwff` | H+A | CSV | F S O | ✓ | A3 | shared scorer, `qsosToActivate: 44` |
| `llota` | H+A | JSON | F S O | ✓ | A3 | shared scorer |
| `tota` | H+A | API + key | F S O | ✓ | A3 | **blocked** on §3.4 |
| `custom` | H+A | – | – | – | A4 | user-supplied SIG/SIG_INFO; §3.6 |
| `satellites` | one type | JSON | – | – | A5 | **blocked** on §3.5 |
| `fd` | one type | – | – | ✓ | — | → contests.md §5.9 |
| `wfd` | one type | – | – | ✓ | — | → contests.md §5.9 |
| `colonies` | one type | – | – | ✓ | — | → contests.md §5.9 |

Rows describe **app-polo's** structure. "own scorer" means the extension
hand-writes `scoringForQSO` rather than calling
`generateActivityScorer`; whether those genuinely differ from the shared
rules, or merely predate them, is checked per extension during its step.
