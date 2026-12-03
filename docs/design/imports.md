# Imports: keeping what a file said

*Status: built on this device (HALO-841), behind the `vault` experiment; nothing syncs yet (§5).*

An import turns a log file into contacts, and the mapping is lossy by
design: `adif_to_qson.dart` maps universal ADIF, the `adifImport` hooks turn
program fields into refs, and every other field is dropped once the import
finishes. Re-importing the file is then the only way back to it.

Two things follow from keeping the file instead:

- **Nothing is lost.** The original bytes of every file, and of every row in
  it, stay in the account, unless the operator chooses not to keep them (§4). A later mapper, a new extension or a bug fix can
  read them again without the operator finding the file. The contact itself
  carries only the mapped QSON; what the mapper left out lives here, not on
  the contact.
- **A re-import does only the new work.** A QRZ "export all" is the whole
  logbook every time: tens of thousands of rows, of which a handful are new
  and a sprinkle in the middle have changed (a QSL arrived). Rows already
  imported are recognized by their bytes and skipped, without parsing,
  matching or writing them.

## 1. Two kinds of record

```
import_files               synced through LoFi (§5)
  uuid                random v4 — the same file imported twice is two imports
  filename            as the platform reported it (§8)
  format              'adif'
  sha256              of the whole file
  byte_size
  header_raw          the bytes before the first row, through <EOH> (§2, §4)
  trailer_raw         the bytes after the last <EOR> (§2, §4)
  headers             JSON: the header fields, names lowercased
  device              the importing client's uuid
  imported_at_millis  app clock — a date the operator reads (time.md §1)
  counts              JSON: rows, unchanged, changed, deleted, refusedBefore;
                      imported once the operator goes through with it
  deleted, synced, updated_at_millis

import_records             synced through LoFi (§5)
  uuid                sha256's first 128 bits, as a v8 uuid — one row is one
                      record on every device; a row's second and later
                      copies within one file are named by the hash of
                      `<sha256>#<copy>` instead (§4)
  sha256              of `raw`
  raw                 the row's bytes (§2), unless no copy was kept (§4)
  file                the import file that first carried this row
  position            its 1-based position in that file
  logger_key          the writing logger's own id for the contact (§3) (indexed)
  qso                 the contact it became                            (indexed)
  refused             why it is not a contact (no callsign, no date)
  deleted, synced, updated_at_millis
```

**No table links files to records.** A record names the file that *first*
carried it, and where. A later file is its header, its trailer and the rows
it was first to carry: which other rows it carried, and in what order, is
not kept. A link per inclusion would add a full set of rows on every
re-import of an export-all (40k links to record 30 changes), for a list
nothing reads.

**The contact belongs to the record, not to the file.** The same row in five
exports is one contact; naming it once means five copies cannot disagree.

Records never change after they are written, apart from `qso` (§7) and
`deleted`. A changed row is a new record with a new hash.

**Both are written once the operator goes through with the import** —
confirmed, or closed with nothing to write — after its contacts, so each
record names the contact it became. Sorting the rows (§3) only reads: a
cancelled import leaves nothing behind, and the next import of the file is
all new. A record names only a contact that was written. When a reference
hook failed, or there was no extension runtime to ask, or a reader was
missing, no row in that batch is named: the next import reads them all
again, and its merges bring in the references this one could not. Nor is
any row named when the stacking types could not be read and rows folded,
since the fold may have kept one reference of two. Only a
reader whose declaration cannot be read leaves its rows named, since it
answers the same on every import. The file's own row is written last, so a
save that stops partway leaves records but no file claiming to be whole.

## 2. What a row is

A row is every byte from the end of the previous row (or `<EOH>`) up to and
including its own `<EOR>`: the whitespace and stray text before the first
tag, every field, and anything between fields the tokenizer could not read.
An `<EOR>` closing no fields is not a row; its bytes open the row after it,
or close the header when no row comes before it. The file's header
(everything before its first row), its rows in order, and whatever trails
the last row concatenate back to the file exactly.

The tokenizer reports each segment's start and end byte offsets, and `raw` is
that slice of the input, stored as bytes: Windows loggers write Latin-1, and
decoding it with replacement characters is a lossy copy. How the sync payload
carries bytes that are not UTF-8 is for §5 to settle.

The hash covers exactly the stored bytes. A logger that rewrites whitespace
between exports makes an unchanged contact look changed; the row then goes
through §3 and its merge is a no-op that writes nothing. That costs time,
never correctness.

## 3. Importing

For each row of the file, in order:

1. **Unchanged:** its hash is already a record naming a contact. Nothing is
   matched or written; the row counts as unchanged, or as deleted (§7). A
   record that was **refused** is not tried again, and is reported as
   refused by an earlier import: the operator still needs to hear about it.
2. **Changed:** its hash is new, but a contact holds its `logger_key` as
   an external id (transfer.md §2). The new row merges into that contact, bypassing the
   contact matcher — unless that contact is another station's (§6) — and the new record names the same contact. If the
   operator deleted that contact, the row is skipped as in §7.
3. **New:** neither. It goes through `planAdifImport` as every row does
   today: matched by call, band, mode and time, then merged or added.

Every row is parsed, since the tokenizer is what finds its bytes; only steps
2 and 3 run the hooks and the matcher, so the cost of a re-import is the cost
of what changed, plus one parse and one hash per row.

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

## 4. The file's bytes

The import summary asks whether to keep a copy of the original records, on
by default and remembered from one import to the next. Without one, the file
and its records are written all the same, but neither carries bytes: `raw`,
`header_raw` and `trailer_raw` are null. What is dropped is only
what a later mapper would read again. The hash, the logger key and the
contact stay, since they are what lets a re-import skip a row or find its
contact (§3); dropped too, the next export-all would match every row again.

A file keeps only the bytes no row holds: its header and its trailer (§2).
A file no earlier import shares a row with comes back exactly: its header,
the records naming it in position order, its trailer. A re-import keeps
only the rows it was first to carry, so an export-all that
gained one contact stores one row and a header, not the logbook again; it
cannot be put back together, and nothing needs it to be, since every row it
carried is kept by whichever file carried it first.

A row carried twice by one file is two records, each at its own position,
so that file comes back with the repeat: the raw rows are kept as the file
had them, and only what they mean, the contact, is one. The second copy is
named by the hash of `<sha256>#2`, the third by `#3`, so every device and
every re-import of the file name each copy the same. A later file carrying
the row twice where an earlier one carried it once brings its second copy
in as new, and the matcher folds it into the same contact; if the operator
deleted that contact, the copy is skipped as deleted with it (§7).

Header and trailer are a few hundred bytes, so they travel in the sync
payload with the rest of `import_files`; the rows travel as records.

The Log Stash itself is not this store: it keeps a file seven days by default
and caps it at 1 MB.

## 5. Sync

Import files and records are LoFi's fourth and fifth kinds of record, beside
operations, contacts and claims, and follow claims' opt-in (claims.md §7): a
server says it takes them with `meta.flags.imports`, HaLo sends and asks for
them only after a reply carrying it, and marks them synced only on such a
reply. They are paged forward from the start and take no part in the
backfill's completion.

A record's uuid comes from its bytes, so two devices importing the same
export write the same records, and a row first seen on one device is
unchanged on the other once records have synced. Records are about a
kilobyte each (a QRZ row carries some forty fields); a first export-all of
40k contacts is about 40 MB of records, and each later import adds only its
new and changed rows.

## 6. One contact, one QSO

An account holds **one QSO for a given station call, their call, band, mode
and time window** (`qsosAreSameContact`), and a QSO belongs to exactly one
operation. An import never creates a second one: a row that matches a QSO
anywhere in the account merges into it, in the operation it is already in,
whichever operation the file was imported into. So "unchanged" (§3) is
account-wide too, and a row already imported is skipped wherever the file
goes next.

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

- **Deleted.** A row whose contact the operator deleted, or whose
  operation they deleted, is still skipped, and so is a changed row whose
  logger key names such a contact: re-importing does not undo a
  deletion the operator made. The import's summary counts these
  separately, so a file that "imported nothing" says why.
- **Gone.** A contact this device does not hold at all, not even as a
  tombstone — a log replaced by another account's, a purged Test Operation —
  leaves nothing to skip in favour of: its rows are new again, and their
  records name the contacts they become this time.
- **Merged away.** A record keeps naming the contact it became; if that
  contact is later folded into another, `qso` follows it (the writer of the
  fold updates the records naming the old contact).
- **Two devices, one row.** Both import the same row before either has
  synced: one record, two contacts, each device naming its own. This is the
  duplicate an unsynced import produces today; the record keeps whichever
  `qso` it was written with last. Resolving it is the next step after this
  design lands (§9).

## 8. Filenames

`filename` is what the platform reports. On Android that is the base name
with an extension invented from the provider's MIME type (`mylog.bin` for
`mylog.adi`), so it is a label for the operator, never evidence of the format.

## 9. Not yet decided

**Out of scope:** reprocessing — re-running stored records through a newer
mapper or a new extension. The records keep what that needs; nothing reads
them for it yet.

- **Two contacts for one record** (§7), next: two QSOs for one contact
  break §6's rule, so they merge into one; which survives, and in which
  operation, is open.
- **Operation-level data from a merged row** (§6): revisit the QSO's
  operation's refs, or keep the data on the QSO only.
- **Other formats.** `format` leaves room for Cabrillo and QSON imports; only
  ADIF is described here.
