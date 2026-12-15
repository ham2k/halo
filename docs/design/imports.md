# Imports: keeping what a file said

*Status: built on this device (HALO-841), behind the `vault` experiment; the file rows sync through LoFi (§5), and the account keeps a copy of each file (§2).*

An import turns a log file into contacts, and the mapping is lossy by
design: `adif_to_qson.dart` maps universal ADIF, the `adifImport` hooks turn
program fields into refs, and every other field is dropped once the import
finishes. Re-importing the file is then the only way back to it.

So the account keeps a row for each file it imported, and each contact
says which imports added or changed it. What a re-import of the same
export needs comes from elsewhere: the merge makes it idempotent, a
logger's own id finds a contact whose call or time changed (§3), and a
contact the operator deleted stays deleted (§7).

## 1. The file row, and the contacts that name it

```
import_files               synced through LoFi (§5)
  uuid                random v4 — the same file imported twice is two imports
  filename            as the platform reported it (§8)
  format              'adif'
  sha256              of the whole file                                 (indexed)
  byte_size
  headers             JSON: the header fields, names lowercased
  device              the importing device's peer id (`peerDeviceId`)
  imported_at_millis  app clock — a date the operator reads (time.md §1)
  counts              JSON: rows, deleted; imported, deleted and
                      changed once the operator goes through with it,
                      changed the contacts a logger key named that it
                      merged something new into, as planned
  deleted, synced, updated_at_millis
  operation           the operation it was imported into; null for the
                      Logs view's import
```

**The link is in the contact.** A contact an import adds or changes gets
an entry in its history ([data-model.md § A contact's history](data-model.md#a-contacts-history))
naming the import, `source: import:adif`, with the file's name in `file`
and the file row's uuid in `importFile`; a pull's entry names its file row
the same way. The history syncs with the contact, so the link needs no
table and no sync of its own. A contact the file matched without changing
it gets no entry: the file brought nothing to it. Two imports of one file
are two entries, never folded together, so each file row keeps its own
contacts.

The file row's uuid is chosen before anything is written, so the contacts
can name it; the row itself is written once the operator goes through with
the import — confirmed, or closed with nothing to write — after the
contacts. A cancelled import leaves nothing behind. A row that fails to
save leaves its contacts naming a file the account has no row for, and the
operator is told.

## 2. The file's bytes

The account's sync service keeps a copy of each file imported, gzipped,
once per hash: the same file imported twice, or on two devices, is two file
rows and one copy, which either row reaches.

- **Kept here until the service holds it.** A confirmed import keeps the
  file gzipped in `pending_import_copies`, by hash, never synced. After a
  sync round that leaves nothing to push, each one goes up through a synced
  live row of its hash: asked about first, since another device may have
  sent it, and dropped once the service holds it. A row the service does
  not hold yet leaves it for a later round. One that fails waits longer
  each time, a minute doubling to a day, and holds up none after it.
- **Dropped when it never will go up.** A copy the service refuses for
  good (too large, or not the file its row names) is dropped and reported,
  since the operator can do nothing about it. So are all of a device's when
  the service takes none from it, and every one after for the session,
  unreported: a device linked below MANAGE does not import files to keep
  (§3). The refusal counts only in the service's own answer, never a
  proxy's. A copy whose
  file has no live row left (its operation purged, the file deleted
  elsewhere) is dropped, and replacing the log drops them all.
- **Sent by the app, not the extension.** The sync transport answers only
  the request that reaches a copy (`syncTransport`'s
  `importFileCopyRequest`: the URL and the headers that let it in), held to
  its declared hosts; the app sends the file itself, abandoning a request
  that runs past a minute plus a second per 64 KB. A whole log is far more
  than a call into the extension sandbox carries.
- **Not for a pull.** A service writes its log anew for every pull, so
  each would be a copy of its own.
- **Not for another account's operation.** A file imported into an
  operation another account shares with this device has no copy, nor a row
  (§3).
- **Read back from the summary.** A file imported before offers what that
  import read, from the copy kept here or the service's, saved the way the
  platform saves an export.
- **Only where import history is kept**, behind the import experiment.
  Copies kept while it is off wait for it.

## 3. Importing

**Below `manage` on the account.** A device linked to its own account below
`manage`, a club station at `log` say, imports no file: below it a device
logs and edits contacts, and bringing in a whole log file is running the
log, whatever the file's format. An ADIF or QSON import is refused before
the file is read, from an operation's menu, a file dropped on it, on the
Logs view or on Home, or one the system opens with the app, and an ADIF one
again once the operator confirms or closes a summary with nothing to write;
Import ADIF shows disabled. The level is the one the account data names for
this device (`current_permission`, `GET /v1/accounts`). Nothing refreshes
that data on its own, so a level that would refuse is asked of the service
again first, and a device raised to `manage` is let in at once; one lowered
is not asked about, and LoFi refuses what it keeps. While the data names no
level, a server that predates it or a device signed in to no account, the
import goes ahead, as it does for the owner the app's own linking asks to
be; a level this build does not know refuses. A membership in a shared
operation decides there instead (below), and another account's operation
held without a grant keeps nothing of the file. Contacts another program
sends are no file import, and are unchanged. A pull merges into what the
level allows, as always, and below `manage` keeps no file row: LoFi refuses
the file rows of such a device (§5).

**Into a shared operation.** A device that is a member of a shared
operation below `manage` imports no file into it: refused before the file is
read, and again once the operator confirms. A file imported anywhere else
merges nothing into that operation's contacts (shared-operations.md §6.2).
An import into another account's operation, by a manager or by a device that
holds the log without a grant, records no file: the row would go up into the
device's own account, which holds none of the operation (shared-operations.md
§6.3). Its contacts name no import, and no later import finds this one. A file
imported anywhere else that merges into such an operation's contacts names no
file in them either, and neither does a pull.

1. **Whole file.** The file's hash is looked up among earlier imports. A
   match is reported, "This file was already imported on <date>", and the
   import goes ahead all the same, every row matched and merged again: that
   brings in what an import whose hooks failed could not, and has the costs
   below. Replacing the log with another account's forgets every earlier
   import, since the contacts they brought in are gone with it.
2. **Logger ids.** A row carrying its logger's own id for the contact
   (below) whose id a contact holds as an external id (transfer.md §2)
   merges into that contact, bypassing the contact matcher — unless that
   contact is another station's (§6). If the operator deleted that
   contact, or the operation holding it, the row is skipped (§7). An id no
   contact on this device holds is ignored.
3. **Everything else** goes through `planAdifImport`: matched by call,
   band, mode and time, then merged or added — or skipped, when the only
   contact it matches is one the operator deleted (§7).

**What a re-import costs.** Nothing remembers which row became which
contact, so a file imported again is matched afresh, row by row, and this
is accepted rather than fixed:

- A field the operator edited since (an RST, a grid, a comment) takes the
  file's value again: the file is the newer side of the merge, and the
  contact's history records the import as the change.
- A contact the operator corrected on a field the matcher compares (the
  call, the band, the mode, the station call, a time moved by more than the
  match window) no longer matches its row, which comes back as a new
  contact beside it. A row with a logger key (below) finds its contact by
  the key instead, and never does.

**Logger keys.** A logger that writes a stable id for each contact lets a
changed row find its contact even when the change touches the fields the
matcher compares (a corrected time, a fixed band). The key is the logger's
name and its id, `qrz:629033963`. The import writes it into the contact as
a transfer record for the station call's logbook (transfer.md §2), where
the external-id lookup finds it. It is read from:

| Field                     | Logger     | Status                              |
| ------------------------- | ---------- | ----------------------------------- |
| `APP_QRZLOG_LOGID`        | QRZ        | the first rule                      |
| `APP_N1MM_ID`             | N1MM       | to verify: stable across exports?   |
| `APP_LOGGER32_QSO_NUMBER` | Logger32   | to verify: unique per logbook?      |
| `CLOUD_ID`                | SMP        | to verify: meaning unknown          |

A field earns a row in this table only once it is known to stay the same
across exports of an edited contact. LoTW writes no per-contact id
(`APP_LOTW_QSO_TIMESTAMP` is when it was uploaded), so LoTW rows always take
step 3.

## 4. Rows repeated within a file

Two rows of one contact in the same file fold into one contact, the later
taking precedence. The Logs view's summary says so: "N records, M unique
QSOs".

## 5. Sync

Import files are LoFi's fourth kind of record (`importFiles`), beside
operations, contacts and claims, following claims' opt-in (claims.md §7): a
server says it takes them with `meta.flags.imports`, HaLo sends and asks for
them only after a reply carrying it, and marks them synced only on such a
reply. They are paged forward from the start and take no part in the
backfill's completion. The links need nothing more: they are in the
contacts (§1).

- **Only where import history is kept.** A device without the import
  experiment sends and asks for none: nothing there reads them.
- **Only from a device at `manage` and up** on the account (§3). LoFi
  refuses another's rows one by one, `forbidden`, and takes the rest of the
  round; the device keeps them unsent, as it does any refused record.
- **The row as kept**, its `headers` and `counts` as objects. A revision
  pulled from the server wins when its `updatedAtMillis` is later; it can
  change only the name, the counts and whether the file is deleted. What was
  read stays what was read.
- **A file another device imported** is found by its hash like one imported
  here, so importing it again reads as already imported (§3).
- **Purging an operation deletes the files imported into it.** An operation
  can be made a Test Operation after its import; kept, its files would read
  as already imported on every device, naming contacts that are gone. A
  deletion rather than a purge, so it reaches the other devices. Files
  imported before the operation was recorded (schema v25) name none, and no
  purge reaches them.
- **Starting over.** Replacing the log with another account's clears them
  (§3) and pulls the account's. Combining the log into an account, or
  starting sync over with the same one, keeps them and sends them all again:
  the ones never sent exist only on this device.

## 6. One contact, one QSO

An account holds **one QSO for a given station call, their call, band, mode
and time window** (`qsosAreSameContact`), and a QSO belongs to exactly one
operation. An import never creates a second one: a row that matches a QSO
anywhere in the account merges into it, in the operation it is already in,
whichever operation the file was imported into.

The station call compared is the one the row will carry. An operation
import with one station call gives it to every row (`qsoForStation`), and
matches on it: a QSO elsewhere in the account matches only if it carries that
call. A QSO already in the target operation matches whatever call it carries,
since it is that operation's station's by the same rule; the file's own
`STATION_CALLSIGN` is what gets replaced, so it cannot be what identifies the
contact either. An operation with several station calls imposes none, and
the row's own call is compared.

**A row with no station call is never imported without one.** Club Log
writes none, and other exports drop it. A row with `OPERATOR` but no
`STATION_CALLSIGN` already has one: the mapper takes the operator's call as
the station's. Only rows with neither need asking, and only if a file has
any does the import ask, before planning, which call they were made as and
give them that call; every other row is untouched. An operation import proposes the
operation's station call, the Logs view's import proposes the account's
calls, and the operator confirms or changes it. A row therefore always has a
station call by the time it is matched, and a station-call-less row no
longer matches any QSO as a wildcard. QSOs already in the log without a
station call still match any incoming one.

The operation import matches against the whole account, as the Logs view's
import does. Without the `vault` experiment it matches only against the
target operation's QSOs and asks for no station call, in either view. Its
1,000-record limit applies before any row is read, so an export-all is
re-imported through the Logs view.

A row merged into a QSO in another operation can bring data that belongs to
an operation rather than a contact, such as an activation reference the
importer would hoist (`hoistOperationRefs`). Whether that revisits the QSO's
operation's refs or stays on the QSO alone is open (§9).

## 7. When the contact changes

- **Deleted.** A row matching a contact the operator deleted, or one in an
  operation they deleted, is skipped, whether it found the contact by its
  logger id or by call, band, mode and time: re-importing does not undo a
  deletion. For a row found by call and time, a live contact it also
  matches wins, since a duplicate deleted beside the copy kept is the kept
  one's; a row whose logger id names the deleted contact is that contact.
  Which file the row comes from does not matter: a corrected log imported
  after deleting the operation that held the wrong one skips every row
  matching a contact still in that operation, until it is purged. The
  import's summary counts these in one line, so a file that "imported
  nothing" says why.
- **Gone.** A contact this device does not hold at all, or only as a purged
  tombstone — a log replaced by another account's, a purged Test
  Operation — holds nothing back: its rows are new again.
- **Two devices, one row.** Both import the same row before either has
  synced: two contacts, each naming its own import. Resolving it is the
  next step after this design lands (§9).

## 8. Filenames

`filename` is what the platform reports. On Android that is the base name
with an extension invented from the provider's MIME type (`mylog.bin` for
`mylog.adi`), so it is a label for the operator, never evidence of the format.

## 9. Not yet decided

**Out of scope:** reprocessing — re-running a kept file through a newer
mapper or a new extension. It waits for the files' bytes (§2).

- **Two contacts for one row** (§7), next: two QSOs for one contact
  break §6's rule, so they merge into one; which survives, and in which
  operation, is open.
- **Operation-level data from a merged row** (§6): revisit the QSO's
  operation's refs, or keep the data on the QSO only.
- **Other formats.** `format` leaves room for Cabrillo and QSON imports; only
  ADIF is described here.
