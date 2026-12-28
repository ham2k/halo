# Logging fields

The logging controls are the area of the Logging Panel for adding or editing
QSOs — the hottest path in the app, and the one place where keyboard
ergonomics are a contract rather than a nicety (see [DESIGN.md](../../DESIGN.md)
§7). They have three parts: the main logging controls, the information area,
and the secondary logging controls.

Implemented in `packages/halo_widgets/lib/src/logging_controls.dart`. The app wires it up through
the nine groups in `logging_controls_types.dart` — the log, the session, the radio, lookups,
activities, commands, the strip, spotting, and the operator's preferences — which also holds its
callback types. The panel owns a model per concern beside it: the Radio control
(`logging_controls_radio.dart`), the callsign lookup and scoring
(`logging_controls_lookup.dart`), the command being typed (`logging_controls_command.dart`), the Time
and Spotting controls (`logging_controls_time.dart`, `logging_controls_spotting.dart`; Power's field sits
beside the Radio control, whose VFO holds its value), the contest
exchange fields with their options menu and serial previews (`logging_controls_exchange.dart`), the
activity refs and the controls they belong to (`logging_controls_refs.dart`), the draft itself —
what the record carries beyond the fields, and the one bracket for a programmatic write
(`logging_controls_draft.dart`) — the focus ladder, every keyboard move between the rungs
(`logging_controls_ladder.dart`), and the default-focus backstop (`logging_controls_focus.dart`); the
call field's reading rules are `call_field_text.dart`, the row's sizing arithmetic
`logging_controls_metrics.dart`, the entry row itself — the callsign, its trailing fields and the log
button laid out against the width the panel has — `logging_controls_entry_row.dart`, the event row
that takes the fields' place while an annotation is edited `logging_controls_event_row.dart`, the
strip's catalog — which controls exist, their order and visibility, and the settings dialog —
`logging_controls_catalog.dart`, the information area `logging_info_area.dart`, and the frame
that seats it and the panel's second action button `logging_controls_info_frame.dart`.

The panel's own behaviour is split across part files of the `logging_controls.dart` library, each
an extension on its state, which stays in the main file with every callback it hands out for later
comparison: the entry row's fields as the panel reads them (`logging_controls_fields.dart`), Enter and
the log (`logging_controls_submit.dart`), what a widget update brings — an edit, a suggestion, a log
request (`logging_controls_updates.dart`), Escape, the chords, wipe, undo and the second button
(`logging_controls_wipe.dart`), Space and the numbers row (`logging_controls_keys.dart`), the strip
and the More pane (`logging_controls_strip.dart`), the call-info and what the host hears
(`logging_controls_call_info.dart`), a command's actions (`logging_controls_dispatch.dart`), and
the local spot the entry makes (`logging_controls_draft_spot.dart`).

## The three parts

**Main controls.** Always start with the callsign input (also used for
commands), followed by two groups, each kept together: ours — the Sent report
and our serial — and theirs — the Rcvd report, the user-enabled State and
Grid, and the rest of the exchange the active extensions and operation
references define. Ours come first unless *Swap logging fields*
([Moving between the main fields](#moving-between-the-main-fields)) puts
theirs there. This list is deliberately short,
focused on information exchanged over the air on every contact; most other
details belong in the secondary controls.

These — and only these — are the **main logging fields** the focus rules
below apply to. Everything else in the app, including the fields inside an
expanded secondary control, keeps whatever behavior its widget defaults to.

**Secondary controls.** Pills that show the current state of QSO attributes
— built-ins like time and radio, plus extension-defined ones. Selecting a
pill opens its editable controls in a strip above the pill row; the pills
act as mutually exclusive tabs. The strip scrolls horizontally, and can be
expanded to show all controls in multiple rows or collapsed back to a single
scrolling row to save screen space.

Time and Radio can't be hidden; the rest the operator turns on and off in
the row's own settings dialog. A control may also ship **off** — Power and
Notes both do, since most operators state neither per QSO — and stays out
until the operator has been asked. Their saved order is what records that they were:
the dialog writes every key it offered, so a default-hidden key missing from
the order means "never decided", not "decided against", and no second stored
set is needed to tell those apart. Power in particular changes what is
logged: showing it is the operator asking for each QSO to carry the power it
was worked at, and Station Configuration's "Track Station Info" asks for the
same thing a different way (`trackingPower`). Either one puts a Power field
in the More pane after Mode — as does a record that already carries a power,
whether or not anything is tracking one now, because a value nothing
displays is a value nothing can correct.

Notes is a single free-prose field for the contact's own `notes` — the same
value the More pane's Notes field edits, so the two are two views of one
string rather than two places to write it, and its chip carries the ✓ the
reference controls use to say a field is filled in.

**Operator** says who is at the key, and on an operation run under several
station calls, which of them are on the air. It is in the row by default only
where there is something to say: an operation with several calls, or an
operator other than its one call; a station logging under its own holder's call
doesn't see it. Its default is the operation's, unlike every other control's,
so the strip's settings dialog lists it everywhere, checked as that default
says, and records a decision only when the operator ticks or unticks it — off
in the hidden set, on as a `+operator` entry in the saved order — which then
holds for every operation. Saved untouched, the dialog leaves it following
each operation. With one call it holds the Operator field alone; with several,
a checkbox per call (the last one checked stays checked) on the logging
controls' own ground, scrolling sideways when they outgrow the strip, and an Edit list button
beside them. While a contact is being
composed it speaks for the operation: the operator is written when the field is
left, not per keystroke (opening a saved contact leaves it too) — a contact
logged before that write reaches the panel carries the typed operator, and the
calls a tap just changed, itself — and a call unchecked is marked off in
`stationCallsOff` — and left out of self-spots, which go out under the calls
on the air. Taps write one after another, each changing its one call in
`stationCallsOff` over the operation as stored — never `stationCall`, which
rewritten would read as a changed segment — so neither a second tap before the
first write lands nor another device's tap is undone; a tap the stored state
refuses (the last call on the air) goes back to what the operation says. An open contact that lists no calls shows the
calls of the segment it was made in. While a saved contact is open it speaks for that contact
alone, and the operation is left as it was — that is how one contact's calls are
corrected without moving the next ones. Edit list changes the operation's calls
from the next contact on, applying what its dialog added and removed to the
list as stored: the contacts that don't yet list their calls are
stamped with the ones they were made under before the new list is written, or
an added call would claim them. Each contact made under several calls carries
the ones on the air as `our.stationCalls`, and each call's export takes exactly
the contacts that list it (`operation_station_calls.dart`). A contact that
already names one of the operation's calls — what WSJT-X or N1MM reported —
keeps it first and listed even when it is unchecked here, since the checkboxes
do not govern the other program. A contact timed in a stretch run under other
calls — back-dated past a `break` — is not stamped, and follows that stretch. A
call no contact lists gets no export files. The control's failed writes say so
in their own words, and are reported as `loggingControls:operator`.

**Information area.** Presents information to the user: details for the
current callsign, or a summary of operation statistics when no callsign is
entered. Content usually comes from extensions as markdown and can link to
external resources or internal navigation. The whole area is one tap
target, the way the QSO list's day headers are: while it shows a callsign's
details a press opens that station's detail; while it shows anything else,
a command's message over a typed call included, it opens the operation's own
info, exactly what a day header opens. Either way the Info
pane is revealed in place when the layout holds one, and a modal opens
otherwise.

**The main fields never move.** The information area is as tall as what it
shows — a callsign's details take more lines than the statistics, and scoring
pills that name their scorers wrap onto lines of their own — and it grows
away from the fields: up into the QSO list when the panel sits below the log,
down into it when the panel sits above it (the Chasing view). The panel is
anchored at the fields' edge and the list gives up the height, so a pill
arriving or leaving mid-typing never shifts a field under the operator's
hands (`logging_controls_info_growth_test.dart`).

**It grows at once and shrinks late.** Growing away from the fields moves
whatever is on the far side — the controls above it, or the list — and a
frame that followed its content straight back would move them again with
every FYI message, every call's details, that came and went. So when the
content gets shorter the frame keeps its height for five seconds — the
content at the top, the FYI area still at the bottom against the fields,
the spare room between them — then comes down to the content's height
over ten, in whole device pixels at the UI scale (`PixelGrid`): one a step,
or a few for a tall drop, never more than twenty steps a second, each step
drawn whole rather than animated. Any change in the content's height while
it holds starts the five seconds over; growing past it ends the hold
(`LoggingInfoFrame`, `logging_info_frame_test.dart`).

At the bottom of the area, under whatever it shows and outside its
cross-fade, sits the FYI area (next section).

## The FYI area

One line between the information area's content and the entry row, exactly
as wide as the main fields, where the app's components leave a glance's
worth of news for the operator — the keyer's message going out, an SWR the
antenna should not be giving, a thunderstorm nearby (`FyiService`,
`FyiArea`, hosted through `ControlStripSettings.infoAreaFooter`). It takes
no room while there is nothing to say, rises out of the fields' edge with
the first message and sinks back after the last, and the fields never move
while it does: like the rest of the area, it grows away from them. It sits
at the bottom of the room the area reserves beside its action button, so
under a line of stats it rises into the slack below them and fills it
exactly, moving nothing. Up, it has **one height** whatever it shows — the
text and a pixel above and below it, the keyer's bar running just under
that in the gap before the fields — and every message's text sits on the
same baseline, the pill's, so a message replacing another never moves the
fields or the content above.

**A message** is an icon in a colour, one line of inline markdown in an
optional colour of its own, and perhaps an action for the tap that puts it
away. Each is posted under a key, which the poster rewrites or clears; a
message may also carry an expiry, after which it takes itself down. Each
belongs to **one radio's set or to both**: an SWR is radio A's or radio
B's and shows in that set's area alone, a storm is the station's and shows
in each. Outside SO2R there is one set, radio A's. Messages come in four
**categories**, which decide where on the line they go: the high-priority
**alerts** first, then the **operational** messages — things under way,
the keyer line first of all but for the high-priority ones (the operating
style), and the suggestions line after it (§ Draft suggestions) — then the
other alerts, then the
**warnings**, and the **info** messages last.

Every message shows its icon and its text, left to right in that order —
within a group by **priority**, high, normal, low, and then the order the
keys were first posted, so a message rewritten under its key holds its
place — and the room goes to them in the same order: the first takes what
its text needs, the next what is left, and the last is ellipsized to what
remains, or runs off the end of the line when nothing does. Nothing folds
to its icon and nothing sits against the trailing edge; a lone info message
reads from the left as an alert would. A high-priority alert is drawn as a
filled pill, the alert colour behind its text, so it is told apart from a
reading at a glance; priority changes nothing else. A message may also ask
for a pill of its own kind (`pill`: Run's, S&P's), whatever its priority; the
area draws each in its theme token.

**Resizes animate.** A message arriving grows into its room from nothing
and one leaving shrinks out of it, the rest of the line following, over
200 ms (`fyi_area_test.dart`). The first message comes up with the line's
slide at its full width, and the last sinks away with it as it was.

**Taps.** A tap on a message cut short — ellipsized for want of room —
opens it: it takes the whole line, the other messages and the keyer line
shrinking out of its way, for five seconds or until the next tap, and then
they come back. A tap on a message shown in full, opened or never cut, runs
its action, if it has one, and dismisses it. A message posted with
`dismissible: false` — `No Band` and `No Mode`, conditions only the radio
state answers — is never dismissed: the tap runs its action, or folds it
back. A dismissal is the operator's, and is remembered for **three minutes**: a re-post under the same key inside
that window is dropped, unless it comes back more severe — a warning turned
alert shows, a warning restated does not (`fyi_service_test.dart`). The
poster clearing its own message is not a dismissal — the same key posts
again at once — nor the end of one: a dismissal outlasts the poster taking
the message down and putting it back inside its three minutes.

**The keyer line is the special case.** It is not posted: the area hosts
it as its radio's operational item whenever that radio's keyer has
something going out ([cat.md](cat.md) § CW keying), drawn by the keyer's
own views with its own taps — the message stops, the countdown ends the
repeat — and never dismissed by the area. It alone hides while a logged QSO
is edited (messages are for the contact in progress); an alert about the
antenna stays.

**The first posters.** The logging controls report what the contact in
hand lacks of the radio state every QSO needs (`onMissingRadioState`), and
the panel posts it for that set's radio: `No Band` and `No Mode`, each a
high-priority alert — a pill — under one key per radio, taken down the
moment the set reports it answered (see "And said out loud"
under the band requirement, below). CAT posts each local radio's SWR
(`SwrWatch`), on the average it keeps per transmission rather than the
meter's instant reading — the one under way, else the last one — a warning
from 1.6 and an alert from 2.0 (`swrWarnsFrom`, `swrAlertsFrom`), under one
key per radio so the two levels never show side by side, taken down once a
transmission reads under the warning. A tune — a transmission the radio's
tuner reports tuning through, or a FlexRadio reports as its TUNE carrier —
reads the mismatch being fixed, so it raises nothing and takes down what an
earlier transmission raised; the next ordinary one says whether the fix
held. Each running set says `Run` (`StyleWatch`, § Operating style): a
high-priority operational message, ahead of the keyer line, with a run
icon, on a greyish-green pill rather than the alert colour — a state, not a problem — under one key per set. The
normal style says nothing, or `S&P` on a grey pill with **Always show
Run/S&P indicator** (Logging settings, off by default, and hidden while
styles are never tracked); an untracked style says nothing. A tap switches the
style rather than dismissing the pill, so with the setting off a tap on
`Run` takes it down. A set auto-respotting counts down to it
(`RespotCountdown`): `Respotting in 15 s` fifteen seconds ahead, then each of
the last five, an operational message under one key per set, in time to stop
it, and taken down as the respot goes out, stops, or the set goes away.
Another station's spot of ours is said once (`SpottedWatch`): `Spotted by
W1AW on 14.025.0`, an info message for five seconds, on the set whose radio
is within 1 kHz of it, else station-wide. A spot already five minutes old
when it arrives (the first fetch's history), a self-spot, and one naming no
spotter say nothing.
Extensions post through `host.fyi`
(extension API 14, docs/extensions/host.md), bounded on the bridge beside
the footer's calls (`extension_host_calls.dart`): four messages each, a
`text` of one line, every one of them dismissible — the operator has the
last word over an extension's message. Their keys go under
`ext:<extension>:`, a prefix the app's own posters never use, so no
extension, whatever its name, reaches the app's pills.
`DEVFYIALERT`, `DEVFYIWARN` and `DEVFYIINFO`, each with an optional text,
post a station-wide message of that category from the call field, to see
the line fill with real messages; a `!` on the command posts it at high
priority.

Default colours by category: alerts in the app's alert red
(`HaLoColors.alert` — the light theme's error red in both modes, where
Material's dark error is a pale pink; an alerting logging-control pill fills
with it and the Radio control's on-the-air dot shares it), warnings in an amber apart from the
theme's tertiary, operational items in the tertiary (the keyer's colour),
info in a muted `onSurface`. A message may name its own icon and text
colours instead.

## Draft suggestions

An extension that reads the call being typed — a super check partial, a
call-history matcher — can offer the contacts it thinks the call is: a short
list of **draft suggestions**, each a draft QSO with what the scorers say
logging it would be (`host.draftSuggestions`, extension API 25,
docs/extensions/host.md). The FYI area hosts them as the set's **suggestions
line**, an operational item like the keyer line: not posted, never
dismissed, with taps of its own (`DraftSuggestions`, `fyi_area.dart`).

**What it shows.** An icon, then each suggestion's call, left to right in
the extension's order, at most ten. Each call carries its verdict: a
duplicate in the error red and struck through, a new multiplier or any other
alert in the important green and bold — bold as well as coloured, since
colour alone is no signal
([user-interface.md](user-interface.md)). A call this operation's log
already holds is bold: on another band or mode it is no duplicate, and it is
the likeliest station to be back. The call the field reads, typed in full or
picked, is in the important green and bold — a duplicate in its red, struck
through and bold, the one duplicate drawn bold, since every duplicate is in
the log. Within each call, a letter that differs from the text the list was
made for says how: one the call adds in a bright green that stands apart
from the letters typed (the letter a typed `?` stands for among them) and
one it changes in the error red, both bold, and where the call leaves out a
letter typed, a bar in the error red between its neighbors, so a call one
letter off reads as that letter at a glance.
The calls are in the callsign font (`haloMonoStyle`), as the call field, the
log and the spots draw them. It sits after the
operating style and the keyer line — what is under way is read first — and
before the other operational messages, taking the room the items before it
leave, and shows as many calls as fit there whole, from the first — the
extension's most likely — and the first cut short when not even it fits.
Each is measured bold, its bars included, as the call the field reads is
drawn, so the count
holds still while Alt-Y moves the mark.

**When it shows.** A list is made for one text: the call field as it read
when the extension was asked (`forCall`). It shows in a set's area only
while that set's call field reads that text — trimmed and uppercased, as the
field reads calls — or a call picked from the list. A key typed into the call
field leaves the list behind: it stays for up to a second, dimmed and out of
reach of taps, and the list the extension posts for the new text fades in
over it, the line resizing to its calls in 150 ms; with none by then, it
goes. While the suggestions are all the area shows, the area grows and fades
in and out over those 150 ms rather than sliding, since a list comes with
every pause in typing. It hides while a logged contact is open for editing, as the
keyer line does, and goes with a wipe or a log: a list posted before the
field was last emptied never shows again, since its verdicts describe the
log before the contact just logged. Each extension keeps one list per
operation, and an empty one takes its list down; with two posting, a set
shows the newest made for what its own field reads, so one extension's list
for text already typed past never hides another's for the text in the
field.

**Picking one.** A tap on a call, or Alt-Y reaching it, picks that
suggestion: its draft is laid over the contact as `host.updateDraft` lays a
patch — a map merges key by key, so a suggestion carrying a name or a state
from call history fills those and leaves a report as it was. A draft carries
the station (`their`, text values), the references worked and a note, and
nothing else — the host refuses one that does, at the post, so a draft that
would break the contact never reaches a keypress — and a pick keeps the
contact's own frequency, band, mode and time: the radio and the clock do not
move for a suggestion. While a pick stands the line keeps the list it was
picked from: the picked call is new text to an extension, which may post a
list for it, and that list waits until the operator types, or the walk would
lose the calls it has not reached. The call picked is marked on the line. Focus stays
where it was, the caret at the end of the call field when it was there.

**Alt-Y cycles** (`logging.nextSuggestion`; Shift-Alt-Y,
`logging.previousSuggestion`). From the text typed, Alt-Y picks the first
suggestion, then each next one the line shows — never one it has no room
for, which the operator cannot see; after the last it puts the contact back as
it was before the first pick — the typed text and every field a pick filled —
with nothing marked. Shift-Alt-Y walks the other way. A tap picks out of
turn, and Alt-Y carries on from there. The keys are claimed in the logging
panel whether or not a list shows, as ⌥W is: unclaimed, macOS types ⌥Y into
the field as "¥". They do nothing while no list shows — except that **Alt-Y
with the call field empty takes the call spotted where the entry is tuned**
(`LoggingSession.spotAtDial`): the nearest spot on the Spots panel's board,
its filters applied and none an assistant hid, in the entry's family of
modes, within 150 Hz in CW or 600 Hz otherwise, the newest of two as near. A
spot of no stated mode counts as the entry's. It goes in as a pick
does, with the references the spot names, and the frequency, band and mode
stay the entry's: the radio does not move.

**An edit ends the cycle.** Anything the operator types in a field — the
call, a report, the notes, or a grid, state or exchange field they type
into — makes the contact as it then stands the text the next cycle starts
from and returns to; the fields a pick filled stay filled. What a pick's
lookup fills in after it, and the radio moving, are not edits: the next
Alt-Y goes on walking from the text typed. Logging a pick logs what the fields read, as for a call typed.

`DEVSUGGEST` turns on a stand-in for the extension, for a developer to see
the line work before one offers it: on each pause in typing it offers the
log's own matches for the call (`findCalls`), scored as an extension's would
be (`scoreCandidates`). `DEVSUGGEST OFF` turns it off.

## How wide each main field is

Every main field states its width **in characters** of its own monospace
value — a **min**, an **ideal** and a **max** — and the row turns them into
pixels from one measured character, so every width follows the OS text size
together (`FieldChars`, `logging_controls_metrics.dart`):

| Field | min | ideal | max |
| --- | --- | --- | --- |
| Callsign | 6 (`W1AW/4`) | 10 | none |
| RST | 3 | 4 | 6 |
| State | 3 | 3 | 3 |
| Grid | 4 | 6 | 6 |
| An extension's `text`, `options` or `serial` | 3 | 6 | its `maxLength`, else 6 |

A `maxLength` under those numbers lowers them to it.

An extension sets its own with `input.chars: { min, ideal, max }`
([activities.md](../extensions/activities.md)); a missing `min` is 3, a
missing `ideal` is the min, a missing `max` is the `maxLength`, else the ideal.
None goes past 20 (`maxFieldChars`): an author who wrote pixels would
otherwise take a phone's whole row, and see nothing wrong on a desktop.

**A field declaring `min: 0` is optional** (`isOptionalLoggingControl`). It
asks for its ideal as its min, and stays on the row only while every field
still has its min — laid out with focus set aside, so moving focus never
decides it. Past that it leaves the row altogether, gap and padding included,
rather than sending the row into the gaps-and-padding concession below for a
field the operator never types into. Once on the row it is like any other:
a focused field taking its ideal squeezes it with the rest. Removing it
instead would reflow the row under the operator's next keystroke. *Show
optional logging fields* (Logging settings, offered only on an operation
whose controls have one) takes them off the row outright.

**Consecutive controls sharing a `group` are one pill** (`joinsGroup`): a
1px gap between them (`segmentDividerWidth`, the panel showing through as
the divider) and square corners where they join. Each segment is still a
field of its own in everything else — its own `chars`, label and
`shortLabel`, validation tint, and focus stop — so a narrow row squeezes one
segment rather than the pill as a block.

The row fills its width in this order, and never moves to the next step until
the last is spent:

1. **Every field at its min.**
2. **The callsign to its ideal.** It is the field every contact starts in.
3. **The other fields to their ideals**, the room shared in proportion to what
   each still needs, so they all arrive together.
4. **Every field toward its max**, the callsign included, the room shared in
   proportion to the width each already has — the wider field gets more of it.
   A field at its max drops out; the callsign has none, so past every other
   max the rest of the row is its.

When even the mins don't fit — a min is what a field asks for, not a
guarantee:

1. **The gaps between the fields and the padding inside them go**, both
   together and *gradually* — a single fraction of each, falling with the width
   rather than snapping off at a breakpoint, and all the way to nothing. This
   shrinks the fields with them: three characters without padding is narrower
   than three with.
2. **The fields go under their mins**, down to two characters, each in
   proportion to what it has above two so they all reach it together.
3. **The callsign gives up its min.** It is the last thing left, and a narrow
   callsign field reads better than a row of overflow stripes.

**The focused field is exempt from all of it.** It renders at its ideal width
for as long as it has focus — the field the operator is typing in is the one
worth reading — and that ideal counts as its min in everything above: the
others wait short of their ideals for it, and on a row short even of that the
gaps and padding give way before the callsign's min does. This is the one place
in the panel where moving focus changes the layout, so the change is
**animated**, briefly (100ms). A change in the space *available* is not: the
callsign is `Expanded` and never animates, so animating the others through a
window drag would leave it absorbing their lag for the whole gesture.

Two consequences worth knowing before changing any of this:

- **A field's label must never wrap.** It is laid out above the value, so a
  label on two lines makes the whole field taller — and through the row's
  `IntrinsicHeight` that widens the log button, taking back more room than the
  squeeze just found. `poloFieldDecoration`'s `labelMaxLines` is what pins it;
  Material's own `labelText` has no line limit.

  A clipped label still names the field badly, so an extension control may
  declare a `shortLabel` beside its `label` — `QP Loc` for `QP Location`. The
  core measures the full label against the width the field was resolved to
  (`mainFieldLabel`) and swaps in the short one where it no longer fits;
  the ellipsis stays the last resort for a field too narrow for either. The
  measurement and the paint share one style (`poloFieldLabelStyle`), because a
  measurement taken in a different style is a measurement of nothing.
- **A field's real inset is more than its `contentPadding`.** Material adds 4pt
  a side to every `filled` field of its own accord (`_kInputExtraPadding`),
  which no `InputDecoration` field exposes. The padding that goes when the
  mins don't fit counts it as part of what there is to give and cancels it with a *negative* content padding, which is
  the only way to get it back; the arithmetic would otherwise be 8pt per field
  short of what the row actually spends.
- **What never compresses**: the panel's own 12pt edge inset (shared with the
  pill strip and the info area above, so the fields row can't give it up
  alone), the log button's diameter, and the fields' vertical padding.
- All of it is written in plain logical pixels and characters and scales with
  the interface ([ui-scaling.md](ui-scaling.md)); the character-derived widths
  are measured against the fields' own font, so OS text scaling widens them
  rather than eating into them.

## When the form is read-only

Everything below assumes the form accepts input. It does not always: the entry
row locks whole, fields and save and keyboard shortcuts alike, and the reason
appears where the call-info area normally sits. Four things lock it —

- a **staged delete**, where Delete has been tapped and not yet saved;
- an **already-deleted QSO** loaded for restore;
- an **operation this device may not write to** — a travelled clock over a
  non-test operation today (`WritePolicy`, [time.md §4](time.md)), and,
  once shared operations exist, one this device only watches, one whose
  sharing ended or that removed this device, or a contact in one that its
  level does not let it edit ([shared-operations.md](shared-operations.md)
  §7.5);
- an **operation no longer being logged into** — one the operator paused or
  ended, one whose log has been sent, or one that has simply had nothing
  logged for half an hour ([data-model.md](data-model.md) §The Log Data).
  Only behind the `cycle` experiment; without it, the lifecycle locks
  nothing.

Locked means locked *before* the focus rules apply, not instead of them: no
field takes focus, so none of the movement below has anywhere to go. That is
deliberate for the third case in particular — a refusal raised when the
operator presses Enter would tell them a contact they had already typed did
not land, which is the thing this prevents.

The **lifecycle case is the one exception**, and it is deliberate on both
counts. It replaces the entry row outright with a two-line read of the
operation's state rather than dimming the fields — a disabled row reads as
"you may type here in a moment", which is what a finished log does not mean —
and that read *is* focusable. A printable character typed at it reopens the
operation and lands in the callsign field the reopening brings back, so an
operator who just starts typing a call never has to find a button first.
On a shared operation, a member below `manage` never gets the half-hour
quiet read, since nothing it could type there would be its to write; it sees
the read only for a log the owner or a manager paused or finished, and there
the read is not focusable and names who did it. A manager reopens a paused
log by typing as anyone does; a finished one is the owner's to reopen
([shared-operations.md](shared-operations.md) §7.5).
Nothing else about the lock is relaxed: Enter, the shortcuts and the
secondary controls stay inert until the operation is live again.

The lifecycle lock applies **only while composing a new contact, and only
before anything is composed**. An existing QSO stays editable and deletable in
a finished operation: locking says "you are not sitting at the radio any
more", not "this log is frozen". A half-typed contact keeps the row live
through a pause, a finish or an export, for the same reason: locked, it would
take what the operator typed out of reach.

## Which field has focus

The callsign field is the default: if no other field is focused, focus
belongs there.

That is an invariant, not a starting condition. The field's `autofocus`
takes it at mount and a handful of paths assert it on purpose (a spot tap,
the Spotting control's button, the wipe after a log), but focus can fall to
*nothing* in ways no caller is part of — a dialog or sheet closing over a
panel that had nothing focused, a menu closing, a field in another pane
being disposed, a stray `unfocus()` — and each one would leave the operator typing into nothing. So the panel
listens to the `FocusManager` and, whenever primary focus lands on nothing,
gives it back to the callsign field at the end of the frame. "Nothing" is a null primary focus, one of the
callsign field's own ancestor scopes — the root, the route's, the panel's —
holding it for want of a child, or a **button** holding it: web hands a
clicked button the focus, and a dialog closing over it hands the focus
straight back to the button, so a button is not a claim. What is: anything
under the panel's own scope (its pills, its Band dropdown), a text field
anywhere, a `DropdownButton` anywhere, and a node that handles keys — the
mark of a surface the operator steers from. A scope
that is not on the panel's ancestry is a dialog's, sheet's, menu's or
overlay's own and is never robbed, whatever is in it, and neither is a route
pushed over the panel (`ModalRoute.isCurrent`). A locked form (above)
reclaims nothing, since its fields cannot take focus.

**Except on mobile with no physical keyboard attached**, where having no
field focused is fine — the view always starts that way, so the operator
isn't met with a virtual keyboard covering half the screen. On mobile the
backstop reclaims only if the operator's last claim on focus was in this
panel — they were typing here, and whatever took the focus was not them
asking for it to go — and a claim taken elsewhere on the route (a text
field in another pane) ends that. And **a panel field that loses focus to
nothing while the route stays current is the operator closing the
keyboard**: Done or Back in a secondary field (those keep Flutter's default,
which blurs), or tapping the focused, still-empty callsign field a second
time, which blurs it as a way to dismiss the keyboard — a field you focused
but haven't typed into is the one case where there's nothing to lose by
closing it (`TapToDismissEmptyField` in `keyboard_dismiss.dart`). Only the
fields focus comes to rest in, emptied, do this — this one and the home
screen's Quick Lookup, after a log, a wipe or a command, and the operation
setup sheet's activity search, after its clear button.
On iOS, where a touch outside a field does not unfocus it, that is the way
to put the keyboard away; the panel's other main fields, which keep focus
after Enter too, have none, and the keyboard stays up from them until the
QSO is logged or wiped. In any other field a second tap places the caret,
and an operator filling in a form — account credentials, a settings dialog
— who loses the keyboard to it reads that as the app misbehaving. That blur
is exactly the "nothing focused" the operator asked for: it is left alone,
and it ends the panel's claim, so a dialog opened and closed after it leaves
the keyboard down. The one blur that is not that is a sheet's on its way in
(`operation_view` unfocuses before it pushes), and it tells itself apart by
the route it pushes in the same turn — not current at the end of the frame,
so the claim is kept and the field is reclaimed when the sheet pops. Hence:
a dialog opened from the callsign field returns to it when dismissed,
keyboard and all; one opened after the operator closed the keyboard leaves
it down; one opened over an idle phone never pops a keyboard nobody asked
for. Keyboard state can draw none of these lines — it is down at every pop,
and still up at the instant of either kind of blur — which is why the panel
remembers instead. Nor does the hardware-keyboard flag override a
dismissal, though it governs the autofocus, the spot tap and the Spotting
control's button: a device can report a hardware keyboard and still show the on-screen one (the simulator
always does; an iPad in a keyboard case can), and then the dismissal the
operator just made is the only thing worth believing.

**Nor while the app is away.** On desktop and web the `FocusManager` parks
focus on the root scope when the app goes inactive and restores it on
resume — but only if nothing took focus meanwhile. A reclaim there would be
that something, and an operator who switched apps from the QSO list would
come back to the callsign field; so the backstop ignores focus changes
while the app is not resumed, and looks again on resume for what it missed
(a parked field disposed while the app was away, a dialog that closed on
its own), since then the manager restores nothing and says nothing.

**A request already in flight wins.** The reclaim runs at the end of the
frame and first applies any focus request made earlier in that same phase —
the web view-focus guard putting a parked field back, a menu item handing
focus on — so that it reads as the claim it is rather than as "still
nothing".

**Editing an event row**, the panel has no callsign field; the event text
field stands in for it as the default.

Implemented by `DefaultFocusBackstop` in `logging_controls_focus.dart`,
which also owns the panel's Tab-trapping scope.

Whether a physical keyboard is attached comes from the native side over the
`ham2k/hardware_keyboard` channel — GCKeyboard on iOS, InputDevice
enumeration on Android — into halo_widgets' `hardwareKeyboardAttached`
notifier, fed by the app's `HardwareKeyboardService`. Flutter itself cannot
answer this: its HardwareKeyboard API only reports keys while they are
pressed, and the `viewInsets` heuristic in `keyboard_dismiss.dart` only
answers while a field is already focused — strictly after the moment the
answer is needed. The value is read at each focus decision, not watched: a
keyboard attached mid-session applies from the next decision on. (One
harmless corner: `autofocus` re-evaluates per build, so with nothing focused
a late attach can hand focus to the callsign field — with hardware attached
there is no virtual keyboard to pop, so that is the default-focus rule, not
a violation.) The default while the channel's first answer is in flight is
"none attached", so a race costs a keyboard user one tap rather than popping
an uninvited virtual keyboard.

**Tapping a spot focuses the callsign field.** The suggestion it hands over
means "work THIS station", so Enter must be able to log it immediately — but
the tap itself lands in the Spots pane, outside the logging fields, leaving
nothing focused for Enter to reach. The suggestedQso-change path asserts the
focus itself (a deeplinked cold start gets it from the field's autofocus).
Not on mobile without a physical keyboard, per the carve-out above: there
the suggestion fills the fields without popping a keyboard over the call
info the tap just surfaced.

**Pressing the Spotting control's button focuses the callsign field.** The
next thing to type is a callsign, and the comment keeps its text for the
next spot — focus left in the comment would have the call typed onto it. The control
stays open, its source icons showing how the spot went. On mobile without a
physical keyboard it does so only if the comment had the keyboard up: a
press with nothing focused leaves it that way. Enter in the comment is the
ladder's instead (see "Focus and the secondary controls"): it sends, closes
the control, and returns to the main field the operator was last in.

**Showing a hidden panel again returns the keyboard to it.** A host that
keeps its panel mounted while another view is up — the Chasing view, behind
the other home destinations — bumps `LoggingPanel.focusRequest` when it comes
back, and the keyboard returns to the main field the operator was last in
(Call, if none): the call field's autofocus fired once, and the field the
operator left went out of the focus tree with the view. Not on mobile without
a physical keyboard either, for the same reason as the autofocus — a phone
returning to the view would otherwise meet the operator with the on-screen
keyboard on every visit.

## Moving between the main fields

**Space** moves focus to the next main field in order, wrapping back to the
callsign field after the last one.

**Except in a field that allows entering spaces**, where a space is a
literal character. There, focus only advances when the cursor was at the end
of the value and there is already a space there — and both spaces are then
removed before focus moves on. This is what keeps such a field escapable
from the keyboard without stealing the character it legitimately needs.

Today the only field that enters this mode is the callsign field, and it
does so dynamically rather than by static declaration: an extension's
`command` hook returns `expectsParams` (a recognized prefix still awaiting
its parameters) or `mixedCase` (a parameter that is free prose), and either
switches the field to free-text entry. See
[extensions/commands.md](../extensions/commands.md) § `command` for the hook
contract.

One consequence on iOS: the system's "double space inserts a period"
shortcut fires on exactly this gesture, and never arrives as a space at all.
It comes as two edits — the trailing space is first replaced by a period,
then the space is re-added — and the first of those is read as the exit. So
the shortcut is not available in a space-accepting field: type a period if
you want one. Nowhere else in the app is affected, because every other field
consumes the first space before it can reach the text. This is recognized on
iOS only; no other platform's smart punctuation has been traced.

**Two settings bend this order, on every surface that shows the fields as the operator types them.**

*Swap logging fields* puts the other station's fields before ours: always,
never, or by style — theirs first while a set searches and pounces, when the
operator copies what they hear before sending their own, and ours first while
it runs or its style is untracked ([Operating style](#operating-style)). With
tracking off there is no style to follow, so the setting offers by style only
alongside it, and a stored by style reads as ours first until tracking is back
on. Ours
are Sent and an activity's `serial` control — the one field of ours an
activity puts in the row, so a contest gets the swap without asking for it.
Everything else is theirs: Rcvd, State, Grid, then their exchange in the order
the activity gave it. Each side stays together, so the setting moves whole
groups, never a field into the other side's. It is stored as
`swapLoggingFields`; an operator who never set it gets *Theirs first* if
they had turned on `switchSentRcvd`, the reports-only setting it
replaced, which keeps its own key because a build reading it as a bool must
not meet a string there.

The row's order and the keyboard's path through it are the same list —
reordering one without the other leaves Space walking through fields in an
order the operator is not reading them — so both build the same two groups,
split by one test (`isOurLoggingControl`), and put them in the order the
setting gives (`_primaryFields` for the keyboard, `_trailingMainFields` for the
row). Each SO2R set resolves its own, by its own style. The More pane shows
the reports as a pair and swaps the pair. The QSO list's report
cell carries no labels, so it follows the setting too, but by style it keeps
ours first: its rows mix contacts made running and pouncing, and a cell that
swapped row by row, or all at once with the style, could not be read down the
column. Which controller is Sent and which is Rcvd never changes; only where
each is drawn does.

*Auto-advance Fields* advances focus the moment a value is complete, so a
full exchange costs no Spaces. It covers the reports and every exchange field
declaring `autoadvanceWhen` or `autoadvanceBefore` (below) — off, no field
moves by itself — and while it is on each of those fields
shows an `*` after its label — the mark the setting's description points to.
Off, nothing is marked: a mark would promise a move that never comes. It is
stored as `autoAdvanceFields`; an operator who never set it gets whatever
they chose for `jumpAfterRST`, the reports-only setting it replaced.

For a report, "complete" is the **full** report
— two characters on phone, three on CW and the data modes (`rstLengthFor`) —
not the significant part the completion rule above expands from: a `44` on CW
still owes its `A` or its tone, and jumping at two characters would put `44A`
and `5NN` out of reach entirely. **The FT modes have no complete length**, and
so no jump: `-9`, `+05` and `-12` are equally real reports, and any threshold
would either never fire or fire halfway through one — the same reason the
completion rule leaves them alone.

Phone pays a smaller version of that price knowingly: with the setting on,
`59+` can't be typed, because the jump has already fired at `59` and the `+`
lands in the next field. `59` and `59+` cannot both be "complete", the plain
one is overwhelmingly the common case, and the setting is off by default — an
operator who gives `59+` leaves it off. The alternative, exempting phone the
way the FT modes are exempt, would remove the setting from the modes most
people want it in.

The report's rule is the same `autoadvanceWhen` an exchange field declares —
`\S{2}` on phone, `\S{3}` elsewhere, none on the FT modes (`_rstAdvanceWhen`)
— and it fires on **an edit that changes the value to one that matches**
(`AdvanceWhenFormatter`). Arriving in a complete report is no edit: gaining
focus is a value change (it collapses the selection) but leaves the text as
it was, and a rule read off the value alone would walk an operator who taps
a loaded `599` straight past Rcvd. Typing on past a complete report (`5991`)
doesn't match, so it stays put too. **A deletion never moves on**, even to a
value that matches: Backspace is a correction under way, and a phone `599`
shortened to a complete `59` would otherwise throw the operator out of the
field mid-edit.

**USB and LSB count as phone here**, not as data. No CAT protocol has an "SSB"
mode, so a connected rig reports the concrete sideband and nothing maps it
back; treating them as anything else would give an operator with a radio
attached a three-digit report while one who picked SSB by hand gets two.

What the operator *sees* in the Mode field is the other half of that: the
sideband that place runs is shown as plain `SSB`, and only the one it does not
run is spelled out, in the error color. Picking `SSB` sets the sideband the
frequency calls for. Both rules are the same ones the QSO list and the spot
rows follow — see [cat.md](cat.md)'s "Showing it back: `SSB` unless it
contradicts".

**Tab** rotates through the same fields in the same order, and stops there:
from the last main field it returns to the callsign field, and Shift-Tab
from the callsign field goes to the last main field. This deliberately
breaks the platform default of continuing on through the rest of the
screen's focusable elements — the entry row is a loop, not a waypoint.

**Shift-Space** is Shift-Tab's move: the previous main field, wrapping from
the callsign field to the last. Where Space types a space — the callsign
field in free-text entry, Notes, a spot's comment — so does Shift-Space: a
shifted word break is still one.

**Right arrow** at the last position of a field's value moves to the first
position of the next field; **left arrow** at the first position moves to
the last position of the previous field. Both wrap between the first and
last main fields.

**Backspace in an empty field** moves to the end of the previous field — as
if deleting the space that Space typed to get there. It passes over the
`skipFocus` fields as Shift-Tab does, and stops at the callsign field rather
than wrapping. Only a press does this, never a key repeat: holding Backspace
to empty a field must not walk on and empty the ones before it. It is a key
event, not an edit — an empty field has nothing to delete — so it reaches
only from a keyboard that sends one, which every hardware keyboard does.

**A field can sit out the Space and Tab cycle** — `skipFocus: true` on its
control. Space, Tab, Shift-Tab and Auto-advance all pass over it; only the
arrow keys (and a tap) land on it, so it stays reachable from the keyboard.
It is for a field the operator visits to correct rather than to fill in:
every shipped contest marks its Our Serial, which the sequence fills and the
operator only overrides. Tab is therefore always the panel's own move rather
than Flutter's traversal, which knows nothing of the flag.

**A display-only field is never a stop.** A `text` control declaring
`editable: false` shows its `value` disabled and attaches no focus node, so
it is not in the main fields at all: Space, Tab, the arrows and ESM pass over
it without a rule of their own.

**A field can move focus on by itself**, by its control's
`autoadvanceWhen` and `autoadvanceBefore`, while the operator has
*Auto-advance Fields* on. An edit that changes the value to one matching
`autoadvanceWhen` moves focus on, wherever the caret was
(`AdvanceWhenFormatter`, installed last so it reads the filtered value). A
keystroke at the end of the value that would make it match
`autoadvanceBefore` moves focus on first and lands in the next field
(`AutoadvanceFormatter`, installed after the Space formatter and before every
filter, since a numeric filter would otherwise swallow the letter meant for
the next field). A character a field refuses with no `autoadvanceBefore` to
carry it is dropped, as in any field: a typo in the check landing in the
section would hide it there. "Next" is the Space order without the
`skipFocus` and display-only fields, and without any field declaring
`editable: false` — a read-only serial placed into would log a number the
operator never sent. Neither rule applies to a field that
takes spaces — an `options` list whose values a space separates has no point
at which it is complete.

`ExchangeFieldsModel.typeAcross` does the placing, character by character,
so a paste without spaces is the same path as typing it. **A paste with
spaces is placed by its spaces alone**, the rules sitting out: text that
already says where each value ends — `12 B 33 CT` from a log or a spot —
would otherwise move twice after the `B`, once for the precedence completing
and again for the space. A run of spaces is one separator, and spaces
ahead of the text are none, so column-aligned text lands where it reads.
Text left at the last field is dropped. A field the
operator has not typed into holds only a suggestion or a preview, so a
character that lands in it replaces it — `2` after a guessed check of `79` is
a new check, not `792` — and one it refuses leaves it standing. Only an
insertion at the end of a value flows on; one inside it is a correction.

**Space after an automatic move is a move of its own.** Nothing absorbs it:
Space always means "next field", so an operator who spaces between the parts
of an exchange with the setting on skips a field each time a value
completed itself. One rule they can learn beats a Space whose meaning
depends on what happened just before it.

**On focus, the cursor goes to the end of the value.** The existing text is
never selected, not even when focus arrived via Tab — several desktop
platforms select-all by default, and an operator who tabbed into a field to
check it shouldn't be one keystroke away from destroying it. This applies to
the main logging fields only.

**A field's `suffix` is gone while it has focus.** It is drawn after the
value, in the placeholder's color, by the field's controller
(`SuffixedTextEditingController`) and never enters the text, so the operator
edits the bare value and nothing saves, scores or exports the suffix. A tap
on the suffix lands past the end of the real text for one frame; the focus
rule above puts the cursor back at the end.

**Our own exchange is the operator's to include.** A field declaring
`ourExchange` — SS's serial, carrying "A KI2D 79 ENY" — shows it after its
suffix and its placeholder while *Include our exchange in logging fields* is
on (`includeOurExchange`, on by default), and the row widens the field by
that many characters, up to the 20 any field may ask for
(`withOurExchange`). Off, the field narrows to its value and the room goes to
the fields still to be copied. The host does this rather than the extension:
an extension's controls are fetched again when the operation changes, not
when a setting does. The toggle is offered beside the other "what the row
shows" toggles, and only while a field declares an exchange — anywhere else
it would change nothing.

## Enter and focus

**Enter never blurs.** It means "log", not "done editing", so the field that
submitted keeps focus and the operator can keep typing — whether the Enter
logged a contact, ran a command, saved an edit, or was rejected as none of
those. Only something downstream deliberately moves focus after it: `_wipe`
sends it back to the callsign field once a contact is logged, so a QSO
submitted from an exchange field still leaves the operator on callsign, ready
for the next one.

**Unless the operator is not here.** A contact can be logged by a gesture made
on another surface — sliding a spot row past its commit point
([user-interface.md](user-interface.md) § Row gestures) — and there the return
to callsign is a keyboard thrown up over the list being worked, for an entry
nobody is about to type. So a log that did not come from this panel leaves the
focus where it is (`_log(focusCall: false)`), and that covers every way the
route can end: the wipe after a successful log, the wipe that clears the way at
an overwrite prompt, and the refusal to log at all — which reaches for the
callsign field to point at what needs fixing, and so points at a field the
operator cannot see. So that refusal, like every other way such a log ends
with no contact, is said in the status bar instead, in its warning colour and
naming the station (`LoggingSession.onLogRequestRefused`): the panel's own
reason when it gave one, a plain "not logged" when it did not. The one
exception is the operator declining an overwrite prompt, which was their own
answer.

The line this draws is the one [HALO-93](https://cabo.ham2k.com/halo/c/93)
drew for cold start, and the one the default-focus backstop above follows:
focus returns to callsign when the operator is standing in front of the
panel, and not otherwise. With a keyboard, focus was never anywhere but a
claim to begin with — the list the row was slid in is one — so the backstop
has nothing to say. On a phone the dismissal that took them to the list is
what clears the panel's memory of being their place, and `focusCall: false`
keeps the log itself from re-asserting it.

This has to be asserted, not assumed. A single-line `TextField` unfocuses
itself *before* calling `onSubmitted` — Flutter's default end-of-editing
behavior — so every main logging field supplies `onEditingComplete` to
suppress that (`finishEditingWithoutBlur`). Without it the entry row only
*looks* intact, because the two commonest paths happen to re-focus afterwards
and the rest silently leave nothing focused at all.

Two consequences worth knowing:

- **On mobile the on-screen keyboard stays up** after Enter, including on the
  paths that keep the typed input (a rejected command). The only dismissal
  gesture, tap-to-dismiss, needs the callsign field to be *empty* — see the mobile
  carve-out above.
- **A test that drives Enter with `sendKeyEvent` is not testing this.** That
  route reaches the logging code through the panel's shortcut bindings without
  ever finalizing the editing session, so it never blurs and passes against
  broken code. Use `receiveAction(TextInputAction.done)`, which is what the
  engine actually sends.

## A contact needs a band or a frequency

**Enter logs — except when the contact would carry neither a band nor a
frequency.** Then it asks instead: the message takes the information area,
the same place a command's error appears, and the Radio control opens on its
frequency field, so the answer is one number away. Nothing is written until
one of the two is set.

Either value satisfies it. A band picked by hand — or by a `40M` command,
which deliberately clears the frequency — is a complete answer.

**The frequency field itself takes a band**, which matters because it is the
field this refusal opens on: `40`, `40m` and `70cm` all set the band and clear
the field, exactly as the dropdown beside it does. It resolves when the
operator leaves the field, not per keystroke, so a frequency typed digit by
digit never passes through a band on its way; a number that names a real
frequency is never re-read as one. The bare form exists because this field's
iOS keyboard carries no letters, and it is unambiguous only because no band's
wavelength in meters is also a frequency inside a band — `parseBandInput` in
`halo_core` holds that reasoning, and a test pins the property against future
edits to the band table.

Every band the app knows is reachable by name, millimeter bands included, but
those need their unit: the bare form falls back from meters to centimeters
("70" is 70cm because there is no 70m band) and stops there, since "1" means
1mm to nobody and a bare number that named the wrong band is worse than one
that names none. `75m` and `2200m` resolve as the names operators say for 80m
and 2190m. The `40M` command reads the same vocabulary, from its own copy in
the radio-commands extension.

That vocabulary is deliberately wider than the Band dropdown beside the field,
which offers only the bands enabled in Settings: naming a band is how an
operator reaches one they work too rarely to have enabled, and the dropdown
appends whatever band is current, so the one they named still displays.

This exists because on a fresh install nothing has ever set either one: the
stored VFO is empty, and every other gate looks only at the callsign. The
resulting record is not merely incomplete — the ADIF exporter emits `BAND`
only when there is one and `FREQ` only when it's non-zero, so the contact
leaves carrying neither, and LoTW, QRZ and POTA all reject it. The operator
finds out long after the station is gone.

It applies while editing an existing contact too, since an edit is the moment
to repair one of those records. It does **not** block deleting one: the check
sits below the delete branch, so a contact you want gone doesn't have to be
fixed first.

**Nor with a mode nobody chose.** The Mode field always shows a value, but on
a station that never stated one it is a hardcoded `SSB`, and the record would
claim a mode the operator was never asked about. So a new contact is refused
the same way, with its own message, until a mode has reached the stored VFO.
A push of the radio state carries the mode the panel holds, so most answers
to the band answer it too, the default included: a typed frequency (with the
mode the band plan guesses for it, or the default where it guesses none), a
`40M` command, clearing Frequency, a tapped or slid-to-log spot. So do a mode
picked in the Mode field or kept there from the keyboard (Enter in it, or
Tab past it), a mode command, and a rig's reading. A band picked from the
Band dropdown writes the band alone, and does not. A push still on its way
counts: a frequency waiting out its debounce, or a spot's push waiting for
the end of the frame. An edit is not refused for it, because the contact
carries its own recorded mode.

### A time that names nothing

**Nor over a time that names nothing.** The Time field takes `08:02`, `8:02`,
`0802` and `802`; anything else (`082`, `12:5`, `2400`) names no time, and the
clock keeps the last time that read. Logging then would stamp the contact with
that one while the operator believes the typed one took, so Enter is refused,
the information area says how to type it, and the Time control opens with the
text still in it. Shift+Enter is refused too: the operator's word is the text,
and the text names no time. Editing a contact or an event is covered the same
way. Once the keyboard has left the field, it shows only a red outline, and the
information area says why, in place of call info, for as long as the text
stands: the 120px field has no room for the reason, and a line under it would
grow the panel. A wipe or a loaded contact rewrites such a
text even with the control closed, since it belonged to the contact that left.

The Date field beside it follows the same rule. It takes `2026-12-12` and
`20261212`; a day the calendar does not have (`2026-02-30`) is refused, never
rolled over into the next month. The fields show no seconds, so a time still
at the hour and minute shown keeps its seconds, even under a new date, and a
new minute starts at :00. The Logs editor and the More pane refuse to save
over such a date and say why, as they do for a time.

**Asked up front, not only at log time.** When the stored VFO holds nothing —
no band *and* no frequency, or no mode — the Radio control opens by itself
once, on mount, so the operator is looking at the fields that need answering
instead of discovering the problem on their first Enter. Mode counts even
though the mode field always shows a value: it falls back to a hardcoded
`SSB` nobody chose, and a null `vfoA.mode` is what tells "defaulted" from
"confirmed". The VFO is persisted device-wide, so this happens once per
install, not once per operation.

It opens without taking the keyboard, which stays in the callsign field per
§ Which field has focus; the operator reaches it with a tap on one of its
fields, or Up and across the strip like any other control (Up lands on the
pill the keyboard was last on, not on the one that opened by itself).
Moving focus to Frequency here would also move it from the call field in the
very frame that builds Frequency, and on web the browser hands it straight
back to the call field's input, leaving a caret there that ignores every
keystroke.

Only while composing, and only once per mount — an operator who closes the
control isn't fought by the next rebuild. It's also skipped when a
`suggestedQso` supplied the radio state (tapping a spot, or a deeplinked cold
start): the condition is evaluated in a post-frame callback, after the
suggestion's own push to the VFO, so the control doesn't pop open over a
frequency the operator was just handed.

The log-time refusals above are what answers an Enter from the callsign
field while the control stands open unanswered: with the keyboard in Call,
Enter logs, or is refused, exactly as it would with the control closed. Enter
closes the control instead only from inside it, per the ladder below.

**And said out loud for as long as it's true.** A red `No Band` pill stands
in the set's FYI area (§ The FYI area) whenever the contact in hand would be
logged with neither, and a `No Mode` pill whenever it would carry no mode,
or a new contact a mode nobody chose —
the controls report the condition (`LookupHooks.onMissingRadioState`), the
panel posts it for that set's radio, so under SO2R each radio is nagged
about its own band alone. Unlike the auto-open, which fires once per
install, and the refusal, which speaks only after a station has been worked,
the alert is on screen the whole time the condition holds — before a
callsign is typed, beside the call-info line once one is, and over a
grid-with-no-call. No tap puts it away (it is not `dismissible`): the answer
does, a band for one and a mode for the other, and a tap on the pill opens
the Radio control the answer is in. It reads the conditions the refusals
read, so it never misses what they would refuse; it also stands for a mode
a command emptied, which no refusal checks.

It outlives a command's message, refusal included. That message is the
information area's and only a call-field keystroke clears it, not the band
pick that answers it; the alert follows the radio, so it goes down the
moment the operator does what the refusal asked, and stays up about anything
still missing.

Two states report nothing missing. An event row (a NOTE or TODO) is not a
contact and needs no band. And whenever the fields are locked — a staged
delete, an already-deleted contact, or an operation that cannot be written
to — the information area is replaced by that warning outright. Nothing in
either state can log a contact, so nothing is lost by staying quiet there.

A tap on the pill opens the set's Radio control
(`LoggingControlsController.openControl`),
where the band and mode picks are, and leaves the pill standing until one
of them answers it: a dismissed pill would stay down for three minutes
while the condition it names still stands, with only the log-time refusal
left to say so. A pill that ignored the press would read as a dead
patch on an area where every other message answers one
(`logging_panel_missing_radio_test.dart`).

The mode pill is the narrower of the two: nothing the operator can do in the
panel empties the mode, since it starts on the hardcoded `SSB` above and every
path that moves it writes a real emission. An extension command that sets an
empty mode is what it catches.

The QSO list's empty state carries the same reminder — "Please make sure your
band and mode are correct" — but only while the VFO actually needs it, using
the same condition as the auto-open above. A band picked by hand (no
frequency) or a frequency with no band already satisfies HALO-24, so once the
operator has answered, an empty log goes back to the ordinary "No QSOs yet —
work someone!" text. `LoggingPanel` recomputes this on every VFO change (a
listener on `RadioService`, diffed like the numbers-row settings) so the
warning clears the moment the Radio control is answered, not on the next
unrelated rebuild.

Seeding a default band at onboarding was considered and rejected — a guessed
band means contacts logged on the *wrong* band, which is worse than being
asked once.

## Enter Sends Messages

**With ESM on, Enter keys the exchange as well as logging it** — N1MM's
Enter Sends Messages, so a contest can be run from the call field without
reaching for a function key. It is an operator's switch (the keyer control's
`ESM` pill, the `ESM`/`ESM OFF` commands, the Enter Sends Messages switch in
the CW Keyer and Phone Keyer dialogs) and a side of the pileup, which is the
set's operating style (§ Operating style), device-wide like the keyer control, and exists only
behind its own `esm` experiment (`EXP ESM`) — gated apart from keying
because it changes what Enter does. The panel asks for it at every Enter
(`LoggingSession.enterSends`) and gets nothing back while no key could send
for the draft's mode — an unplugged rig makes Enter log again, rather than
swallow calls it neither keys nor logs.

This is the one place Enter does not always log. **What an Enter does
depends on where the contact stands**, decided by `esmStep`:

| | Call empty | Call, first Enter | Second Enter |
|---|---|---|---|
| **Run**, reports only | CQ (F1) | their call, exchange (F5 F2); focus to Rcvd | thanks (F3), logs |
| **Run**, exchange fields | CQ (F1) | their call, exchange (F5 F2); focus to their exchange | anything copied: thanks (F3), logs · nothing: again (F8) — or, from the call field, their call and exchange again (F5 F2) |
| **S&P** | plain Enter | my call (F4); focus to their exchange (reports only: Rcvd) | anything copied: exchange (F2), logs · nothing: nothing |

- **"Exchange fields" means the contest's own received fields** — the
  `text` and `options` controls a running activity puts on the row. The
  reports carry defaults and our serial is allocated, so neither is anything
  to ask again for; the State and Grid fields are the operator's layout, not the
  contest's exchange.
- **Copied means anything, not everything.** An exchange can legitimately
  come back short — a DX station's NAQP location, an optional pick — and
  asking again for a part that will never come would leave the contact
  unloggable from the keyboard. What to ask again for is the operator's
  judgement; ESM only asks when nothing was copied at all.
- **Reports only is still two Enters, running or S&P.** Running — a POTA
  activation — the caller's report (often with their state) comes back after
  their exchange, and a thanks keyed in the same Enter talks over it. In S&P,
  before the station has been called there is no report of theirs to log.
  The second Enter never asks again: the report they send has a default.
  The first step's focus goes to Rcvd; with the reports hidden, to State or
  Grid, never to the serial we send; with neither, the call field keeps it.
- **The first step is remembered against the CALL, not the focus** — the
  one call Enter would log, so in a `//` stack it is the stacked call the
  cursor picks, not the field. A second Enter from the call field — no
  exchange field to go to, or the operator went back — still completes the
  contact once anything is copied; with nothing copied it answers again
  (F5 F2) rather than asking again, since going back to the call is
  correcting it, and AGN? would not say which station is meant. A call
  corrected after the first step, or the cursor moved to another stacked
  call, is a different station, and starts over. The wipe after a log
  forgets it, so the same call worked again starts over too — and so does
  an emptied call field: a station that faded and came back after a CQ is a
  new exchange, and with reports only, remembering the old one would thank
  and log it without its call or report ever going out.
- **It runs last in the ladder** — after commands, note expansion and
  stacking, and after the band-or-frequency refusal — so a thanks is never
  keyed for a contact that then refuses to log. Editing a logged contact is
  never ESM's: an edit is a correction, not an exchange.
- **The keyboard's Enter only.** The submit button logs, whatever ESM says:
  it is a deliberate "log this", not the rhythm of an exchange. That is also
  the only way to log an incomplete call with ESM on: Enter on one keys
  their call as typed, `?` and all (F5), and stays in the call field, since
  mid-pileup it is a partial being asked back.
- **The messages are the active set's F-keys by position**
  (`CwMessageSet.esmKeys`) — N1MM's, which the **ESM Messages** set
  added with the experiment follows ([cat.md](cat.md) § CW keying); an
  empty one is skipped, so a set with no thanks still completes the
  contact. In CW the step's messages are
  rendered against the draft *as it was at the Enter* — the log that
  follows wipes it — and keyed as ONE message. In a Phone mode they are the
  radio's voice memories, played one after another, minus their call: no
  memory can hold it, so the operator says it.
- **The thanks closes the contact as logged, and speaks to what comes
  next.** In CW, on a step that logs, the thanks waits for the log and
  renders `qso` as the contact was SAVED — after `decorateQsoBeforeSave`'s
  extensions and the serial its commit took, the first call of a comma
  list — and `next` as the entry the log left: wiped, with the rest of a
  `//` stack back in the field. A log that fails thanks nobody. Only the
  thanks waits: S&P's exchange, the other step that logs, keys at the
  Enter. A stack's thanks can then answer the next caller in the same
  breath
  (`TU {% if next.fullCall != blank %}{{ next.call }} {{ keyer.msg2 }}{% elsif next.partial != blank %}{{ next.partial }}?{% endif %}`,
  [templates.md](../extensions/templates.md)) — though a message it
  includes renders against the same `qso`, so an F2 carrying
  `{{ qso.serial }}` sends the logged contact's number. Voice keeps one
  sequence at the Enter: a memory renders nothing, and a second sequence
  would cut the first off.
- **The keyer control shows what the next Enter keys.** Its buttons for that
  step's messages get a faint wash of the accent and a heavier outline. On
  a step that also logs, the last of those buttons carries the submit
  button's upload icon. The panel publishes the facts `esmStep` reads
  (`LoggingSession.onEsmFacts`) each time one changes, read once the
  change has settled, since a populate writes the call before the exchange.
  The keyer control combines them with the ESM pill's side of the pileup. Enter
  reads the same getter, so the tint and the keying cannot disagree.
  Nothing is tinted when the Enter would stop before ESM (a locked form,
  an edit, a command in the call field, the band-or-frequency refusal) or
  would key nothing. In a Phone mode their call is never tinted, because
  no memory plays it.
- **An Enter never queues what is already going out.** A step's message
  whose text is keying or waiting in the queue — whoever sent it — is not
  queued again, so a double Enter keys one CQ, not two, and a repeating CQ
  keeps its repeat; a different message still queues behind it. The thanks
  is the exception: every one reads `TU`, and the one still waiting belongs
  to the last contact, so each contact gets its own.

## Operating style

**Each set works its radio in a style: Run, calling CQ on a frequency of
its own, or the normal style, labeled S&P — searching and pouncing on
other stations', or anything else that is not a run — or Split, while its VFO
is split (§ Split).** Normal is the
default, Radio A's as Radio B's. It is the side of the pileup ESM plays,
kept whether or not ESM is on — one Run/S&P per set, Radio A's and under
SO2R Radio B's (`CatService.styleOf`), remembered across launches in the
settings ESM always kept it in. Switching ESM off leaves it where it is.

**Whether it is tracked at all is the operator's setting**, Track run /
S&P operating styles in Logging (`SettingsService.opStyleTracking`):

- **When using a Keyer**, the default: tracked in an operation once, this
  session, the operator has keyed a CW message or a voice memory there (an
  audition in the memory editor is not keying), or picked a style by hand —
  ⌥U, `RUN`/`SNP`, the ESM pill, SO2R's Run / S&P line. A self-spot alone
  is neither: an activator who only spots and never keys would otherwise
  record Run on every contact after the first spot, by a style nothing on
  their screen shows. A radio dropping later leaves it tracked; SWAP and an
  operation already tracked coming back to the front start nothing.
  Chasing counts as an operation of its own while it is on screen with none
  open over it (`chasingStandInUuid`): keying there tracks Chasing, and an
  operation opened over it is tracked apart.
  Tracking that starts — here, or by the setting — starts in S&P with no
  run frequency, so a Run kept from an earlier session or operation is not
  recorded on the next contacts; message 1 keyed makes it Run at once. ESM
  on keeps its side, which its pill shows.
- **Always**: tracked from the start, a self-spot included.
- **Never**: not tracked. ⌥U and `RUN`/`SNP` say so rather than change a
  style nothing shows; the ESM pill still picks the side of the pileup ESM
  plays. Under When using a Keyer, `RUN`/`SNP` with no operation open and
  Chasing out of sight say to open one, for the same reason.

Untracked (`CatService.tracksStyle`), nothing below moves the style, a new
contact records no `opStyle`, no pill shows it, and extensions read none.
A change of the tracking is a change of style to whatever listens for one.

- **A new contact records it as `opStyle`**, `run` or `normal`, from the set it
  is logged from, while it is tracked. An edit never stamps it: today's style is not how an older
  contact was made, and a contact logged before styles existed stays
  without one.
- **The operator sets it** with the ESM pill, which steps Off → Run → S&P →
  Off: switching ESM on there sets Run, so the cycle reaches all three from
  either style, and switching it off leaves the set in S&P. A tap through
  Run is a real Run: it takes the frequency it is on as the run frequency
  (below), so an operator who steps on to ESM S&P and then tunes away and
  back within the return window is Running there. The `RUN` and `SNP`
  commands (also `SP` and `S&P`; outside any experiment, and never switching
  ESM on) set it too; the keyer dialogs' Enter Sends Messages switch, only
  on or off, never does. **⌥U** switches it, as in N1MM, and says nothing
  ([keyboard-shortcuts.md](keyboard-shortcuts.md)). SWAP trades the two
  sets' styles with their frequencies.
- **Run shows** in the set's FYI area, as `Run` (§ The FYI area); the
  normal style, the default, shows nothing unless **Always show Run/S&P
  indicator** is on. A tap on the pill switches the style.
- **It moves with what the operator does**, as a contester's hands would
  move it (`OperatingStyleTracker`):
  - **Message 1 keyed is Run**: a CQ, from F1, ESM, a repeat or a voice
    memory 1, CW or Phone. Where it is keyed becomes the *run frequency*,
    taken again on every CQ so a run nudged off QRM keeps up.
  - **Leaving the run frequency is S&P** — the same move that wipes an
    entry (`Vfo.movedOffOf`, FM channels above 6 m included, which an entry
    follows: another mode or band, or more than 200 Hz in CW and
    digital and 1 kHz in phone), measured from the run frequency so a run
    walked off in steps adds up to one turn of the knob. A radio's readings
    while it transmits are not read: working split, a rig reports where it
    sends.
  - **A self-spot is Run**, with any comment or none, auto re-spots
    included: a station spotting itself is calling CQ where it is, and its
    frequency becomes the run frequency as message 1's does. A VFO already
    off the spotted frequency (`Vfo.movedOffOf`) leaves the style alone: an
    auto re-spot follows the dial within 500 Hz, wider than a CW QSY. One
    whose comment starts with QRT is S&P instead, and forgets the run
    frequency: the run is over, and tuning back across it is no return.
  - **Picking a spot is S&P** — a tapped row, or an extension's
    `host.suggestQso`; a slid-open row is only a look. A `/qso` link is not
    a pick: it says where the radio already is.
  - **Coming back is Run.** Within three minutes of leaving, a VFO back on
    the run frequency is Run again — but only after it has been off it, so a
    spot picked on the run frequency stays S&P.
- **Extensions read it** as the hook context's `opStyle`, radio or none
  ([host.md](../extensions/host.md#the-hook-context)), as `readRadio`'s
  `opStyle` beside the radio's `set` ([radio.md](../extensions/radio.md)),
  and in CW and phone messages as `keyer.opStyle`
  ([templates.md](../extensions/templates.md)); a panel's `radio` trigger
  fires when it changes. The run frequency and the three minutes are the
  session's alone.

## An incomplete call

A `?` anywhere in a call — `K1A?C`, `W1AW?`, a lone `?` — is the operator
saying they did not copy all of it, and such a call logs as typed, as in
app-polo (`isIncompleteCall`). Wherever "a callsign" decides something below,
an incomplete call counts as one for logging and for nothing else:

- **It is never looked up** — not live, not by the background queue — since a
  callbook would answer for whatever its search makes of the letters. An
  edit that makes a logged call incomplete clears the guess it carried, which
  belonged to the call it replaced.
- **It scores nothing until completed.** The host keeps it out of every
  scorer's fold (`ScoringService`), and the SDK's scoring harness skips it in
  the log a live score reads for itself, so no contest or activity counts it,
  takes a multiplier or an entity from it, or calls it a dupe. The info area
  says so with an `incompleteCall` pill rather than leaving it bare.
- **It is never spotted to a network.** No spot source is offered for it.
  It does go on this device's own Spots list (§ Local spots): someone is on
  that frequency.
- **With Enter Sends Messages on, Enter asks for it again** — keys their
  call, `?` and all, and logs nothing (§ Enter Sends Messages).

It still counts as a contact everywhere else — numbering, the QSO count,
exports, which write the call as typed — and the QSO list paints its call in
the theme's orange, so the operator can find and fix it.

## An incomplete exchange

**A scorer can hold a contact back until it has what the rules need.** Its
live verdict names the entry-row fields still missing (`incomplete`, by
field key: a contest control's, or `state`, `grid`, `sent`, `rcvd` —
[extensions/scoring.md](../extensions/scoring.md)), and while any scorer
names one, Enter does not log. It says which fields, in the information area
where the band-or-frequency refusal speaks (§ A contact needs a band or a
frequency), and moves to the first of them on screen. A scorer says what is
missing this way rather than with a `missingExchange` alert: a pill says it
only after the contact is in the log, where nobody is still on frequency to
ask.

**The operator always has the last word**, two ways:

- **A `?` in any field logs the contact as typed** — the same "did not copy
  this" an incomplete call says (§ An incomplete call), and the one way past
  on a phone. Only the exchange fields are read for it: a `?` in the call
  already keeps the scorers from judging it, and a `?` in another call of a
  stack says nothing about this one.
- **Shift+Enter, or Shift on the log button, logs it as it stands.** The
  refusal names it on every platform but a phone's.

Only a fresh verdict refuses. The live score is debounced (§ When the info
area's pills appear), and some edits schedule none (the reports), so a held
verdict naming a field may predate the value now in it: Enter scores again
before refusing on one. With no verdict yet for the call (a slid spot, an
Enter before the first pass lands) it scores too. A held verdict naming
nothing is taken as it stands, so an operation whose scorers never hold a
contact back waits on no score at Enter. A verdict that names fields while
the callbook lookup is still out waits for it, no longer than the exchange
complaints do (§ When the info area's pills appear), and is scored again: a
state or grid the lookup guesses is one a scorer reads, and a slid spot is
logged before any lookup has answered. A scorer that fails or does not
answer holds nothing back, and neither does a field the row cannot show:
with nowhere to type it and no `?` to give it, a phone would have no way on.
An edit to a contact from an earlier segment is not held either: the row
and the score are the current segment's, and that contact was never in it.

Where it sits on Enter is part of the contract:

- **After the band-or-frequency refusal**, which speaks first because it is
  about every contact, not one contest's.
- **Before Enter Sends Messages logs, and after it asks.** An ESM step that
  keys their call or the exchange logs nothing, so it runs regardless:
  asking for the exchange is how the missing fields get filled. A step that
  thanks and logs is refused before the TU is keyed, since a TU for a
  contact that stays in the entry row thanks a station still being worked.
- **Edits too.** An edit is where a contact logged past the gate gets
  repaired, as with the band-or-frequency refusal.
- **A spot slid to log** goes through it like Enter. Held back, the panel
  comes forward with the cursor on the first field named
  (`LoggingSession.onLogRequestHeld`): the operator slid the row on the spots
  list, where neither the message nor the field is in sight.

**A field a scorer names is on the row.** The reports, State and Grid are
the operator's to hide, but once a verdict in this operation names one it is
shown whatever the settings say, for the rest of the operation: a field
Enter waits on and the operator cannot see leaves only Shift or a `?` as the
way on. It stays after the value is in, or it would leave the row while
being typed into.

**A `?` stays visible after the log.** The QSO list paints an exchange
holding one in the same orange as an incomplete call, since it is a contact
the operator comes back to fix.

Only what is *missing* holds a contact back. An exchange that is present
but wrong — a section that is not a section — stays an `invalidExchange`
pill and logs: the operator copied something, and the scorer cannot know
better than they did what was sent.

## When the info area's pills appear

The candidate is scored as the call is typed, again as each lookup pass
lands, and again after every exchange edit — an exchange the scorer never
sees is a county mult it never announces. Painting each verdict as it
arrives makes the pill row jump, so appearing is held back
(`CallLookupModel`) while disappearing never is:

- **A typed call settles for 600ms** before any scored pill or the
  worked-before count shows, a dupe aside; each keystroke restarts the
  clock. Both are fetched meanwhile, so they arrive together. Only a
  keystroke that changes the call field's text holds anything. A call that
  arrives whole — a spot, a QSO opened for editing, a restored draft, a
  stack's remainder after a log — is not held, nor is a caret move, nor
  any call while the field holds a `,` list or a `//` stack.
- **A dupe is never held.** The operator decides whether to call a station
  off it, often before they stop typing, so a typed call is scored at the
  keystroke, ahead of its lookup, and a dupe shows the moment its verdict
  lands, with the worked-before count and the scorer naming it beside it.
  A partial call on the way to another (`K1AB` → `K1ABC`) can flash Dupe;
  that is the price. A call typed into a `,` list or a `//` stack is not
  held, so nothing would keep its other pills from flashing too: it waits
  out the usual 300ms score debounce instead. One live score runs at a
  time: a keystroke's score that has to fold a long log would otherwise
  queue a fold per keystroke, each for a call already typed past, and the
  next call's verdict comes from the score after the one in flight. An
  Enter that finds no verdict yet waits for that score rather than
  starting a second one behind it.
- **An exchange complaint** (`missingExchange`, `invalidExchange`,
  `shortGrid`) also waits until the lookup finishes, since the lookup often
  fills the field it complains about — or 2s, for a lookup that never
  answers — and until 500ms after the last keystroke in an exchange field
  (the State and Grid fields count as exchange fields here).
  Each of these ends on the verdict scored *after* it, not on the event: the
  verdict in hand when a lookup lands, an exchange is typed or a lookup's
  suggestion fills a field was scored without it, and showing its complaint
  shows the one the rescore is about to withdraw. Other alerts show as soon
  as the call settles and are corrected if the exchange changes the
  verdict.
- **The worked-before count stays beside a dupe**, where app-polo drops it:
  for a call that is not held the count can show first, and withdrawing it
  when the dupe lands reads as the history being taken back.

## More than one call in the field

The callsign field takes three multi-call syntaxes. They are separate
features that meet on the same Enter, so the order they are resolved in is
part of the contract, not an implementation detail.

**A comma list logs one QSO per call** — `W1AW,K1ABC` writes two contacts
sharing every other attribute, each five seconds after the last. The
displayed serial belongs to the first call only, the one number the operator
actually read out; everyone after it takes the next in the series. No entry
inherits another's looked-up name or guess: each is saved bare and gets its
own background lookup, rather than every call in the list carrying whatever
was cached for the one the operator happened to be on. A typed grid or state
still reaches all of them — that is usually a station-wide correction — but a
typed name is not duplicated, being specific to whoever it was entered for.
(Editing is the exception: the record being edited keeps everything it
already had, and only the calls added alongside it are new.) A single call
with no comma is just a one-item list, so this is also the common path. The
list is all-or-nothing: one implausible entry and nothing logs (an
incomplete one is not implausible).

**A numbered entry logs one call at a time.** Where the entry sends a serial
(a contest's numbered exchange), a list logs only the call under the cursor,
with the number shown, and the rest stay in the field as a stack's do: each
station worked from it is sent the number shown when its turn comes. Logged
together, the calls after the first would be numbered from the log alone,
blind to the number the other SO2R set is showing. A `//` segment holding a
list plays out the same way, one call at a time, its other calls kept in
its place.

**`//` stacks calls** — a second station worked in while the first is still
queued up. `K1ABC//W1AW` holds both, and Enter logs *one* segment: the one
the cursor is in, or, when that isn't a callsign yet, the first one to its
left that is. An incomplete call under the cursor is picked, not skipped —
skipping it would log the station before it instead. The rest stay in the field for the next contact. Nothing
carries over between them — logging one wipes the entry fully (refs, notes,
overrides, reports, a suggestion's time) before restoring the remainder, exactly as
if the operator had just typed it. Manual time entry is not the entry's, and
stays (§ "Manual time entry").

A stacked segment may itself be a comma list, and then every call in it logs.
That shape is what a mid-stack note expansion leaves behind, so treating it
as un-loggable would strand the operator on a key they had just expanded.

**A note key expands into calls** — `//KEY` looks up a Callsign Notes entry
whose note reads as a plain comma list of calls and replaces the field with
it (the `call-notes` extension's `command` hook; see
[extensions/commands.md](../extensions/commands.md)). The same works on one segment
of a stack: `KI2D//1AB` expands to `KI2D//W1AB,W1AC`, leaving the calls
already stacked ahead of it untouched. A key can also lead the stack —
`//1AB//W1AW` is both syntaxes at once, and gets both, one Enter at a time:
the stack's first segment is simply empty, and which of the two an Enter acts
on is decided by the cursor, exactly as step 2 below describes. The leading
`//` is a separator, never a segment the cursor is inside, so a cursor at the
very start belongs to the key that follows it.

**An expansion logs nothing.** It is a rewrite of the field that the *next*
Enter then acts on, and it is exempt from the band-or-frequency refusal
above — there is no contact yet for a missing band to spoil, and refusing
would leave the operator unable to even see what the key expands to. The
cursor stays on the segment that expanded, because that is the segment the
next Enter has to pick.

The order on Enter, and why each step is where it is:

1. **A whole-field command runs first**, note expansion included. A field
   that starts with `//` is a stack like any other, so what keeps `//W1AW`
   from logging W1AW — a note key is usually itself a valid-looking callsign
   — is this step running before stacking does, not stacking refusing the
   field. A key nothing recognizes falls through and logs as the callsign it
   looks like.
   An installed extension's answer for a field that holds a call to log is
   passed over here: a hook chooses what it matches, and this step comes
   before the log.
2. **Then the segment under the cursor is offered for expansion**, which is
   the only way a key stacked alongside other calls is ever seen — step 1
   only ever looks at the whole field. An installed extension's answer counts
   here for a callsign too, since a note is most often kept under one: all it
   can do is put other text in that segment's place, which the operator sees
   before the next Enter logs it.
3. **Then stacking**, which takes priority over the comma list: a field can't
   meaningfully be both, and `//` is the more specific syntax.
4. **Then the comma list**, which a plain single callsign also travels.

**A key expands at most once per composing entry.** In a stack the `//` is
the separator between calls, not the operator asking to expand, so a note
keyed on a real callsign — the common case for a stacked segment — would
otherwise capture that station for good: Enter expands it, and deleting what
the expansion added and pressing Enter expands it again. Spending the key
instead means taking the expansion back and pressing Enter logs the call
itself. That state belongs to the draft, not the session: it resets on
log/wipe, on the field emptying, and when a QSO context is populated, so the
next contact typing the same key gets its expansion. It is deliberately *not*
reset on a keystroke, which would forget the expansion the operator had just
undone. A whole-field `//KEY` consults none of this — there the `//` is
explicit.

## Local spots

The station being worked goes on the operator's own Spots list, so the board
says who is on each frequency as the operator works the band, not only what
the networks last heard. It is the operator's choice, off until **Enable
local spots** in Settings › Spotting turns it on, and a set makes them only
while a rig reports its frequency (`radio1IsLive`, Radio B's connection
under SO2R): without CAT the entry's frequency is whatever was last typed
in, not where the operator is listening. A radio dropping out moves no spot
and makes none, but takes none down either: the station was there when its
spot was made. Band tags (below) need only the setting. **Leaving the call field with a call in it** —
Space, Tab, an arrow, a tap anywhere else — makes the entry a spot
(`LoggingSession.onDraftSpot`), stamped now, at the entry's frequency, band
and mode, with its references (a park, a summit) and a contest's received
exchange as its label. **Logging a new contact** makes one too, from the
record as logged, so a call entered and logged straight from the call field
is on the board as well. A call not fully copied ("W1A?") is spotted like a
whole one: someone is on that frequency. Text that is neither makes no spot
when the field is left; a callsign half typed is not news. Nor does a call a
spot row put there, tapped or peeked at, while nobody has typed over it,
unless the field is left by Space: that station is on the board already, and
spotted again on any leave it would only be restamped as heard now, as would
every station the operator clicks past. Space is the operator going on to
work it, and makes the spot; logging it does too. A peeked row let go
takes back the spot Space made of it. Only a new contact
at the live time makes one: an
earlier contact being edited is a record, not a station on the air, and so is
one under manual time entry or with a start time of its own.

From then on the spot follows the entry under one key: an exchange typed, a
reference added, a busted call corrected on the way back out of the field.
Nothing is sent while the call field has focus, since a call being retyped is
half a callsign at every keystroke. Which wipes take it back follows what each
says about the station. **The operator's wipe** (the button, Alt+W) means a
wrong call or a station gone, so the spot goes too, and the wipe's undo puts
it back, taking down the spot of any entry it replaces. **Logging the contact** sends it once more, as logged, then ends the
follow, as **a QSY wipe** does too, and either leaves the spot standing, since
the station really was there. The next contact
starts a spot of its own. An entry moved to the other SO2R set, a panel
closed, or a spot row's fill taking the entry's place ends the follow the
same way.

The app holds these spots beside the fetched ones, under the `local` source
(`app/lib/services/local_spots.dart`, `SpotsService.putLocalSpot`), on this
device only. They age out with the rest of the board. On the board
(`withLocalSpots`, in `mergedSpotBoard`) a local spot does three things, each
on its own band and family of modes:

- It **takes in** every spot of its own station posted within 30 minutes of
  it, the window the board merges one call's spots by, from any source and at
  any frequency there, as one row: where, in what mode, when and with what word
  (a QRT, say) from the newest of them, and the references of all. The label
  is the newest one given, since a local spot's is a contest exchange at most
  and the network's park line still says what the station is doing; a row
  with none names its reference codes. It never hides its own station: that
  would take the network's park and status off the board while the operator
  works it. Nor does it take in one from further off: that may be another
  outing, whose park would ride on a row stamped now that the age filter
  never drops. It stays a row of its own.
- It **hides** another station's spot within 100 Hz in phone or 20 Hz in CW,
  posted no later than it: it says who is on that frequency now. A spot
  posted after it is news it cannot speak for, and stays. So does every one,
  once a newer spot of its own station has moved its row more than that
  window away: the network says the station has left the frequency.
- It **replaces** an older local spot of its own station, or of any station
  within that window: the operator's own entries say who is there now.

None of it deletes anything. It happens after the operator's source filter,
so switching the local source off, or taking a local spot back, brings back
what it hid or took in as it was, and an extension asking for one source's
spots gets all of them. Digital modes make no local spot: every station
in the passband shares one dial frequency, so a frequency says nothing about
who is on it. Settings › Spotting turns the whole thing off, and takes down
the local spots and band tags already up.

**A band tag** marks a place on the band rather than a station: any text
ending in `!` in the call field, and Enter ("QRM!", "NET!", "CONTEST!"), puts
the text without its `!` at the radio's frequency as the operator's own band
annotation (`general`, under the source `user`; `putBandTag`), and empties
the call field for the next call. It is no spot: it is not on the Spots list
and hides no spot, and panels that draw a band's annotations, the Band Scope
among them, show it where it is. It stays as long as a local spot would.
**A lone `!`** and Enter clears the local spots there instead — every one
within the window above on that band and family of modes, those hidden under
the newest too — and the band tags within that window on the band, whatever
mode they were tagged in. A command takes Enter first, so text that
interprets as one runs as the command and tags nothing. Only a single entry
tags: in a call stack or list (`//`, `,`) Enter is the logging path's, which
keeps the queued calls.

When no spot or tag can be made — no frequency, a time other than the live
one, or local spots off in Settings — the text stays in the field and the
message slot says why; emptied, the field would read as done.

Each tag is its own, under a key of its own, so two "QRM"s are two places on
the band. A call not fully copied hides and replaces by frequency alone, and
takes nothing in: the text names
no station, and two stations both copied as "W1A?" are two places on the
band, nor does the board merge one with another spot by its text. It names no
operator (`spotOperatorCalls` answers none, `isLocalSpotWithoutStation`): on
the board, but never looked up, scored, chased, counted on a continent or
taken for our own call, each of which would act on text nobody heard as a
callsign. Its row offers no Ignore, which keeps a verdict per operator; a lone
`!` takes it down.

## Commands on a station

A command can name the station it is about: the callsign, a colon, then the
command, typed into the call field. The call goes back into the field once
the command runs, and the rest of the entry stays as it was, so the contact
being typed carries on.

- **`KI2D:SPOT [source:] [comment]`** spots the station: the entry as it
  stands, under that call, at its frequency and mode, as the Spotting
  control's button spots a contact being edited. The Q-codes (`KI2D:QRV`,
  `QRT`, `QSY`, `QRX`) lead the comment as they do on a self-spot; SPOTME,
  SPME and SELFSPOT name the operator, and take no station. Like a local spot
  it needs the live time: under manual time entry, or with a start time of its
  own, the entry is not a station on the air now. It needs a frequency, and a
  station that is a callsign (`FT8:SPOT` is refused, not posted). The spot
  goes on without holding the field: Enter logs the station while its
  sources are still answering.
- **`KI2D:FIND`** (or `KI2D:?`, or any of FIND's aliases) opens the Find bar
  on that exact call, as the call-info's Dupe pill does, with the keyboard
  left in the call field.

While the field holds a command on a station, the lookup, the call info and
the references guessed for it stay with the station; the station goes back in
place of the text, never through an empty field, which would take those
references back before the command ran.

The colon, not the `!` a band tag ends in: `KI2D!` already tags the band. A
station needs a letter and a digit, as every callsign has, so the time
commands (`12:34`, `:30`) are never read as one. Each command hook that takes
a station splits the input itself (`extensions/shared/callCommand.ts`).

## Focus and the secondary controls

**Landing on a pill opens it.** Arriving via Up from a main field, Down from
the QSO list, or a Tab/cursor-key crossing between pills all auto-open the
control the keyboard lands on and focus whichever field it's opened to type
in (the time control's time field, the radio control's frequency field, a
reference control's input) — there is no separate "select the pill, then
Enter to open it" step anymore. `more` is the one exception: it has no
fields of its own, so it stays chip-focused and pops its dialog on Enter or
a tap instead. A control with nothing to type into (e.g. spotting with its
comment hidden) leaves focus on the chip rather than yanking it somewhere
useless.

**Tab and the cursor keys move between controls differently.** Tab and
Shift-Tab step through a multi-field control's own fields first — Radio's
Band, Frequency, then Mode; Time's Time, then Date — in the order they're
laid out, only crossing to the neighbouring pill once those are exhausted,
and landing on its first (Tab) or last (Shift-Tab) field. Left and Right, by
contrast, treat a whole control as one stop the same way they treat one main
field: at the edge of the focused field's value they cross straight to the
neighbouring pill's own canonical field (Radio's Frequency, not Band or
Mode), skipping any other fields the control might have. Both wrap at the
ends of the strip.

Radio's Station Configuration button (the cat) and, while the Main VFO's own
radio is down, the plug beside it that connects it, are not fields: neither
takes focus, on a click or on Tab, so a mouse click on one never leaves Tab
computing from outside Band, Frequency and Mode.

The main field that had focus before is remembered, and gets it back when
the control is collapsed via Down or Enter (not the pill — see the ladder
below) — falling back to the callsign field if there was none, or if that
field is no longer on screen. Selecting a *different* secondary control
while one is already open moves focus straight to the new control's field
and keeps the remembered main field, so closing the strip still returns to
where the operator left off.

**Only the operator closes a control.** A control opened to set something
for every contact (a park, a note, the frequency) is one the operator is
about to set again for the next, so nothing that replaces the entry closes it:
not logging, not a wipe (the operator's own, Alt+W or the wipe button, or a
QSY's), not a spot or a deep link filling the entry, not loading a contact
from the list, and not that edit ending by a save, a cancel or Escape. Each of
these clears or replaces what the control shows, and the keyboard goes where
it would have anyway. An open Time control is written again each time, so it
shows the time of the contact now in the entry rather than the one that left.
The one exception is a chip turning disabled under an open control, which
leaves nothing to type into: an event row, whose controls are disabled but
Time's, and the keyer in a Digital mode ([cat.md](cat.md#voice-keying)). What closes a control is a tap on its
pill, picking another, Down, Enter or Up inside it, and Escape (below).

## Leaving the entry row: the focus ladder

Tab and the arrows above keep the operator inside the entry row. **Arrow Up
is the way out of it**, and out of each rung above it in turn; Arrow Down
walks back in. Between them the whole panel — and the QSO list above it — is
reachable without a pointer, but for one thing: a loaded row's own pills
(see "The QSO list" below). The list is a rung that never holds the
keyboard: arriving there loads a row and hands the keyboard back to the
fields, and the list is walked from there.

```
QSO list  ──▲──  secondary pills  ──▲──  main logging fields
          ──▼──                   ──▼──
```

**Above the log, everything is mirrored.** A panel drawn above its QSO list
(the Chasing view; `LoggingPreferences.aboveLog`) stacks its parts the other
way up — main fields at the top, then the keyer and the information area,
then the pills, with an open control expanding below them — and its list runs
newest first, so the live edge still meets the panel. Every rule in this
section then holds with Up and Down swapped: Down leaves the fields for the
pills and the pills for the list, Up walks back in, and the walk's Up moves
toward the newest contact and past it back to composing. The page and end
keys follow the screen too (Cmd+Up is the top, the newest). An `options`
suggestion menu opens below its field, best match nearest the field.

- **From a main field**, Up moves to the secondary pill strip, opening
  whichever pill the keyboard was last on (or the first) and focusing its
  field — see above. An open `options` suggestion menu keeps Up and Down for
  its own highlight, and while a row of the list is loaded they walk the
  list (see "The QSO list" below).
- **On the pills**, Left and Right cross straight to the next/previous pill
  and open it, wrapping at both ends; Tab and Shift-Tab step within a
  multi-field control first. Down returns to the remembered main field.
  Enter, landing on a pill that's already open (the ordinary case, since
  arrival auto-opens), closes it the same way it does from inside a field,
  below — it is no longer the way to open one, except for `more`, the one
  pill that stays chip-focused and pops its own dialog on Enter or a tap.
- **In an open control**, Down or Enter closes it and returns to the main
  field the operator was in before — not the pill. Up closes it too, but
  keeps going the same direction Up already takes from a bare pill: onward
  into the QSO list, and from there back to the main field. Enter does *not* log, in any secondary control —
  logging is one rung down, from a main field. (It used to log from all of
  them: the radio control by its own submit handler, the reference controls
  and the spot comment by falling through to the panel's Enter shortcut. The
  spot comment is a partial exception again now — see the Status section's
  note on the Send button.)
- **The QSO list** is reached by Up off the pills, which loads the newest
  contact (or the one already loaded) and puts the keyboard back in the main
  field the operator was last in; by a **click or tap on a row**, which
  loads it with the keyboard in the callsign field; or by Down or Enter in
  the Find bar (below), which do the same. Either way the keyboard stays where it is, and **the walk keys
  step through the list from that field**, loading each row into the editor
  — so the contact on screen can be corrected at once, with no key to get
  back to it. While a row of the list is loaded, Up and Down in a main
  field are the walk's, not the ladder's: Escape, or Down past the newest,
  ends the walk, as does Up off the top row while the Find bar is open
  (below), and Up climbs to the pills again. So a loaded row's pills are
  the one part of the panel the keyboard cannot reach: the way to them
  ends the walk, which unloads the row. Correcting a past contact's
  reference or power takes a pointer — the walk keeping the keyboard in
  the field is worth more than the climb it gives up.

  Event and annotation rows (operation start/break/end, NOTE/TODO/SOLAR/
  WEATHER) load too — the main fields swap for that row's inline event
  editor (a kind field and, for NOTE/TODO, its text) instead of a contact's
  fields, and every secondary control but Time is disabled — shown, not
  hidden, so the row's shape stays the same as a contact's. The event row
  holds the keyboard on its text, or on its read-only value for a kind with
  nothing to type, so the walk goes on across it. A locked row (above: a
  deleted contact shown for restore, or any row of an operation this device
  may not write to) has fields that take no focus, so the list itself holds
  the keyboard while one is loaded and takes the walk keys from there;
  walking off it puts the keyboard back in the fields. Escape does not end
  the walk there — it never closes a read-only view — so the way off is a
  walk key, a tap, or Restore. Down past the newest
  contact deselects back to the QSO that was being composed, the keyboard
  still in its field — see "The composing draft" below for what "deselects
  back to" actually restores.

  The walk keys (`qsoListWalkFor`) are the jumps every list is expected to
  take: **Up** and **Down** a row; **Page Up** and **Page Down**, and
  **Option+Up/Down**, a screenful (as many rows as fit, less one carried
  over for context); **Cmd+Up/Down** the oldest and newest contact.
  Option+Up/Down are the VFO's in the Operation and Chasing views by default
  ([keyboard-shortcuts.md](keyboard-shortcuts.md)) while a new contact is
  composed: there they page only with a logged contact loaded, and from the
  Find bar, whose arrows are its own; a main field drops a press the VFO
  took. Cmd+Up/Down are the spot keys' the same way, on the same terms. In a
  single-line field those chords only ever park the caret at an end of the
  text, which Left and Right reach too, so the walk takes them; **Home** and
  **End** stay the caret's. Unlike a single-row Down, no jump ever walks off
  the end of the list — they stop at the last contact, because nobody
  presses Page Down meaning "and then stop editing".

  Not on a phone with no physical keyboard: there a tap only loads the row,
  since focusing the callsign field would pop the on-screen keyboard.

**Escape** is the way *out*, at every rung, one layer per press — except
that while a message, chain or repeat is keying, Escape stops it and does
nothing else ([cat.md § CW keying](cat.md#cw-keying)). The keyer control in
particular stays open on that Escape, with the keyboard resting on its pill,
and the next Escape closes it. The layers: an open
suggestion menu, then an open control (back to the main fields, the same
destination Down/Enter reach above) — then the editing session, back
specifically to the callsign field, a "start a fresh QSO" gesture. It stops there: a
QSO being composed is never wiped by Escape, because Escape is aimed at menus
and open controls all day long and one press too many must not cost a
contact. It never walks back *in* either: in particular a second Escape does
not re-select the QSO the first one deselected. An Escape with nothing left
to back out of is not spent, though: the panel lets it go on to whatever
holds it, and a full-size logging pane closes on it
([layouts.md](layouts.md#full-size)). Swallowed, it would leave that pane
with no Escape out at all.

The **system back** — Android's back button or gesture, and a keyboard's Back
key, which many tablet keyboards send from their Escape key — stops a keying
message the same way before it does anything else, and with nothing keying
closes the Operation view as ever (`SystemBack`, `system_back.dart`). For a
keyboard whose Escape reaches the app as neither — One UI can make it Home —
`keyer.stop` puts the stop on a key of the operator's choosing
([keyboard-shortcuts.md](keyboard-shortcuts.md#commands)).

**Wipe and undo** have chords of their own, the info row's second button on
the keyboard. **Alt+W** wipes the QSO being composed (nothing else: while
editing, the button is Delete/Revert and the chord does nothing), with the
same 5-second undo offer as the button. It resets the whole draft, references
included, and goes one step past the button: with nothing the button counts
as composed — a lone report, a power entry — it still clears that and returns
to the callsign field, with no undo offer, since no other gesture resets it.
Alt+W is the one key in the panel the operator can rebind (`logging.wipe`,
[keyboard-shortcuts.md](keyboard-shortcuts.md)); every other key here is
fixed. **Cmd/Ctrl+Z** takes back a wipe while that offer lasts, or a staged delete.
It restores only onto a form with nothing composed since: the offer outlives
the operator starting the next contact, and a Cmd/Ctrl+Z aimed at a typo in
it must not swap that contact for the wiped one (the button still will — it
says what it is about to do). With nothing to take back the chord is left
alone, so it stays the focused field's own text undo — which is also why
Revert-changes is *not* on it: while editing, Cmd/Ctrl+Z means the last
keystroke, not the whole record. A staged delete disables every field, so
the panel above forwards the chords to the controls
(`LoggingControlsController.handleChord`), the same way it catches Escape.

**A QSY wipes the entry.** An entry is for the station on the frequency it
was started on, so the panel keeps the VFO — frequency, band and mode — as it
stood when the entry was started (`RadioControlModel.qsyFromStart`). When the
VFO leaves it with something composed, the entry is wiped with the same undo
offer, and the undo puts the entry back *and tunes the radio back* to where
it was started, since an entry restored onto another frequency would be
logged there (so does undoing the operator's own wipe, for the same reason). Leaving means another mode, another band, or a frequency more
than 1 kHz away in a phone mode and 200 Hz in CW or a digital one — the
tolerance is the dial nudged on the same station, to clear up a voice or
zero-beat a caller, and it is measured from the start rather than the last
reading, so a walk in small steps adds up. It wipes whatever moved the VFO:
the radio's own dial, a spot row tuning it, another program
through the CAT server, a frequency, band or mode command typed into the call
field. The entry's own surfaces are the exception — the Radio control's
Frequency, Band and Mode and the More pane edit the contact, so they move
where it is measured from instead, as does a spot that fills the entry and
tunes the radio for it. A move from one FM channel above 6 m to another is
no QSY either: an FM contact there starts on a calling frequency and moves to
a working channel, both stations together, so the new channel becomes the
start. SSB, CW and digital above 6 m keep the rule, being worked as HF is, and
so does a move out of FM or down onto 6 m or HF. Like the operator's own wipe
it leaves manual time entry, back to the live clock, and its undo goes back
into it; unlike it, it
leaves the command line's message alone. Focus goes back to the callsign
field only from another of the set's main fields, where the next station is
what the operator will type: anywhere else — the other SO2R set, the log, an
open control — they are working there, and the gesture was made at the
radio, not the panel.

**Message 1 keyed from its key starts a new entry.** F1 (or whatever key
message 1 is bound to, a MIDI controller's included) is a CQ, and whoever
answers it is a new contact. An empty entry takes the keyboard to its
callsign field. While Run and S&P are tracked at all (the tracking setting
anything but never), so does an entry a spot filled, still exactly as the
spot left it, wiped as the set's wipe button wipes it, undo and all; with
tracking off it is left as it is, the keyboard with it, since F1 then calls
the spotted station rather than starting a run. An entry the operator typed or changed anything in is
theirs, and is left as it is, the keyboard with it: what a lookup or a
guess filled in after the spot does not count as a change, anything the
operator did does. A logged contact open for editing is left as it is. Only the key does this: a
repeat's CQ goes out while the operator types a caller's call, and ESM's
goes out only with the call empty.

What the radio reports is not always a move. For three seconds after the
entry's own write, and after the radio connects, whatever it reports becomes
the start: a rig answers in its own terms (FT8 as USB on one without a data
mode, a band's remembered mode, a poll reply that left before the write
landed), and one coming on line is wherever its knob was left — the station
an entry typed meanwhile is for. While it transmits its readings count for
neither, since working split it reports the frequency it sends on. Both are
read as they stand when the reading arrives (`RadioHookup.readStatus`), not as
the panel last rebuilt with them, and the verdict waits a microtask: a driver
can report a packet's frequency ahead of the transmit flag beside it. While an
Enter is logging the entry, the panel holds off until the save is through:
the contact is logged where it was worked, and what the radio did meanwhile
is applied after. And a QSY made while an earlier contact was open still
wipes the entry on the way back, measured from where it was parked.

### The composing draft

Stepping away from a QSO being composed — Up into the list, or a click on an
earlier row — to look at or edit an earlier contact does not lose what was
typed. The draft (every field, including ones like grid/state that only
round-trip when explicitly touched) is snapshotted the instant the detour
starts and restored exactly when it ends, whichever way that happens:
Escape, Enter/save, or Down off the newest row. Switching directly between
two earlier contacts (arrowing further, or another click) keeps the
*original* snapshot — only the trip back to composing restores it, so a
detour through several contacts doesn't silently keep the last one's data
instead of the first's.

**Every rung claims bare keys only.** A held Cmd, Ctrl or Option makes the
keystroke a platform gesture (Cmd+Down is "caret to the end of the text" on
macOS), and Shift+arrow is a text selection — the ladder stands aside for
both, exactly as the entry row's own Tab and arrow rules do. The walk is the
one exception, for Cmd and Option on the arrows, and only while a row of the
list is loaded (above).

Each rung hangs its handling off a `FocusNode`'s own `onKeyEvent`, never a
panel-wide `Shortcuts` binding — a panel-wide arrow binding would swallow the
arrow keys for every field underneath it, caret movement included. Crossing
into the QSO list goes through `LoggingSession.onNavigateToQsoList`, and the
walk through `LoggingSession.onWalkQsoList`: the two are siblings, and the
panel above them owns the selection.

Whichever key moved the selection, the list scrolls to it — the row is placed
from its position in the log rather than measured, so a jump to the far end
lands as surely as a single step does.

### Find in the log

**Cmd/Ctrl+F** — or Find in Log in the logging pane's settings, which names
the chord, for a device with no keyboard — opens a Find bar at the top of the
QSO list and puts the keyboard in it, in the Operation and Chasing views alike,
with the caret after anything it already holds rather than selecting it.
So does the **FIND** command (SEARCH, JUMP and GOTO are the same one), on
whatever follows it: `FIND KN`, `GOTO 42`, `FIND K1AB.`. A tap on the
call-info's **Dupe** or **worked-before** pill opens it on that exact call —
both are about the station's other contacts — without taking the keyboard
out of the call field, so the contact being typed carries on; so does
`KI2D:?` ([Commands on a station](#commands-on-a-station)). What is typed there
decides what it does (`LogFindQuery`):

- **Digits alone** are a QSO number: the list scrolls to that contact and
  marks it — the selected row's border over a lighter fill, since it is not
  being edited — on every keystroke. The mark stays up with the bar, but
  once a walk moves on from it the list follows the walk.
- **Anything else** filters the list to the contacts whose callsign holds it
  anywhere, and **a trailing period** to that exact callsign. The rows keep
  the numbers and the column widths they have in the whole log.
- **An exact callsign** also brings every contact with that station the
  log does not hold — other operations', and in the Chasing view, earlier
  periods' and other station calls' chases — in a section after the log's
  own matches, whichever way up the list runs: two rows' blank from them,
  under a pinned header drawn as a day header is, "3 QSOs outside of this
  operation", or "3 past QSOs" in the Chasing view, which is not an
  operation. With no match in the log, the log's last day header and "No
  QSOs in this operation" ("in this period" when chasing) hold its place,
  so the section never reads as the log's own matches. The section runs in
  the list's own order, each row showing its date where a log row shows its
  time, its columns sized among themselves. The list rests on the log's
  newest match, not the section's end, and the section, read after the find
  applies, leaves the list where it was when it arrives. They are there to
  be read: never loaded, walked to or counted in the bar's result.
- **Down** loads the contact a number names, whatever row was loaded
  before, or else the row nearest the bar. The keyboard goes to the
  callsign field — the same as arriving in the list from the pills, with
  no Enter needed — and the walk goes on from there, over only the rows
  the filter shows. The bar stays up.
- **Up off the top row** of the list comes back to the bar, the caret at the
  end of what was typed and nothing left loaded, so Down from it lands on
  that same row again (on a number, the contact it names). Whichever way
  up the list runs, the top row is the one next to the bar — with the
  newest at the top, this takes the place of the step past the newest.
- **Enter** does the same for the newest match (or the contact a number
  names), and a number's bar closes.
- **Escape** in the field, or its close button, clears the find and hides
  the bar, and a keyboard that was in it returns to the main field the
  operator was last in. Escape that just stopped a CW message does only that.

The bar is the list's, not a rung of the focus ladder: the only arrow that
reaches it is Up off the list's top row.
The chord is taken from wherever focus is, by a `HardwareKeyboard` handler
on the host view, while that view is on screen and front-most.

The Logs view's search field is always on show; there Cmd/Ctrl+F only puts
the keyboard in it, the caret at the end as in the bar, a trailing period
means the exact callsign, and Escape clears it. Digits stay a search: that table has no Number column to jump by.

## Manual time entry

A new contact is stamped at the moment it is logged — until the operator
changes the Time control's time or date (or the More pane's) while
composing one. That enters **manual time entry**, for an operator
transcribing a paper log or catching up after the fact:

- The chip shows the stopped clock — a pause glyph on a dark red fill, the
  same in both themes — and the expanded control offers a filled **Now**
  button (a reset glyph) that returns to live time, plus a settings button whose dialog picks the **Increment per QSO**: None,
  or 1, 2, 5 or 10 minutes (a global logging setting, 1 minute unless
  changed).
- Logging does not hand the time back. Each Enter moves it on once by the
  increment, from the time just logged — a comma list is one moment, its
  calls keeping their usual five-second spacing.
- It is a mode, not part of the draft: the wipe after a log, a spot filling
  the fields, and editing another QSO all leave it in place, and an empty
  entry in it is not "composed" (the wipe button and a slid spot's prompt
  ignore it). The operator's own wipe — the button, or Alt+W — leaves it,
  and that wipe's undo goes back into it.
- It is the operation's: stored in its device-local `localData` and resumed
  when the operation is opened again, on this device only.

The same can be typed into the call field (the `time-commands` core
extension, which parses and leaves the clock to the panel's `setTime`
action):

| Typed | Does |
|---|---|
| `+1m`, `+30s`, `-1h`, `+3d` | Moves the time; a bare `+1` is minutes |
| `12:33`, `12:33:30` | Sets the time (UTC), keeping the date; seconds are `:00` unless given |
| `:34` | Sets the minutes only, and the seconds to `:00` |
| `::30` | Sets the seconds only |
| `3/18` | Sets the date, keeping the year — read in the device region's order, so `18/3` in most of the world (`HookContext.dateOrder`) |
| `NOW` | The **Now** button |

Each applies to the new contact's current time — the manual time, or now —
and lands as if typed into the Time control, entering manual time entry.
Like every call-field command, none runs while an existing QSO is being
edited; its time is the Time control's. An impossible value (`25:00`,
`4/31`) answers with an error rather than falling through to log as a
callsign, and the app refuses a `setTime` action out of range rather than
rolling it over. A Feb 29 in a common year — the contact's year — lands
on, and previews as, the 28th.

Two things set a time without entering it. Editing an existing QSO's time
changes that QSO alone. A suggestion's `startAtMillis` (a `/qso` deep link
reporting a contact already made) stamps that one contact, and the next
spot or wipe drops it.

## The More pane

The pill that opens a Modal Pane instead of expanding, and the one surface
that shows everything a contact can hold. Built in
`qso_edit_pane.dart` on the FormRenderer engine (`showFormPane`), in four
sections:

- **QSO** — Date, Time, Frequency, Band, Mode, Power, Sent, Rcvd.
- **Their info** — Call, Name, City, State, County, Entity, CQ Zone, ITU
  Zone, ARRL Section, Grid, Latitude, Longitude, Their power.
- **Our info** — Operator, Position.
- **Notes** — Notes.

Four rules hold that shape together.

**Sent and Rcvd stay in the QSO section, together.** app-polo's Edit QSO
screen splits them between Their Info and Our Info. Here they cannot be
split: one place resolves which is drawn first (`_rstPaneKeyOrder`), and the
row, the key cycle and the QSO list's report cell all read it — a pane that
put them under two headings would contradict the row that opened it.

**County and ARRL Section appear only for a US contact** — the same three
country-file entities the scorer calls US (`K`, `KL`, `KH6`), read from the
entered entity prefix and then the guess. app-polo asks on the bare `K`, which
hides both fields from Alaska and Hawaii; those carry no state of their own, so
the section is the only place their location could be recorded. Both name a US administrative
division, and offering one over a DX contact is offering a field with no
possible answer. **Entity is shown and never taken**: it follows from the
callsign, and nothing here could correct it.

**A value the pane merely displayed is never recorded as an entered one.**
Every `their` field the pane owns outright goes into the record through an
override map (`QsoDraft.theirExtra`, the same shape `ourExtra` has for
Operator/Position), and a key lands there only where the pane actually
CHANGED it. Without that, opening a contact and saving it would promote its
lookup's guesses to entered values and stop the lookup tracking them — the
same trap `QsoDraft.gridTouched` exists for on the primary Grid field.

**Editing the Grid drops the coordinate override, and blanks the two fields
on screen.** The drop is what counts: the pane's on-screen clear runs on blur,
and `submit()` reads its values before the unfocus it triggers is delivered, so
a grid typed and submitted from inside the field would otherwise be saved
alongside the pair it was meant to replace. A coordinate
outranks a grid wherever one is read ([locations.md](locations.md)), and the
save path already clears the pair for a typed grid; blanking the fields is
what keeps the pane from showing a locator the app is about to ignore. A
coordinate typed here still wins — the clear exists to stop a *stale* pair
surviving a typed grid, not to overrule one the operator just stated.

Three fields app-polo offers are deliberately absent. **Our station call**:
the save path stamps the operation's own, and which of several callsigns made
a given contact is not recorded per QSO. **Their exchange** and **our
exchange**: contest exchanges live in refs here, surfaced as their own
controls ([contests.md](contests.md)).

## SO2R

Behind the `so2r` experiment (`EXP SO2R`). Single Operator, Two Radios: a
Radio B picked in Station Configuration (`CatService.radio2`, local rigs
only) drives `vfoB` the way radio1 drives `vfoA`, and
the logging panel grows a second set of main fields for it.

**Two sets under one strip.** Each set is a whole `LoggingControls` —
draft, lookups, info area, wipe and log buttons — following its own VFO
(set B through `RadioVfoView`, which presents `vfoB` as the store's `vfoA`,
so nothing in the panel knows there are two). Set A draws the only strip,
and it holds Time, Radio A, Radio B and Spotting and nothing else; Radio B's
pill is set B's own Radio control, handed across by `So2rLink`. Each set's
info area and entry row take 90% of the panel width — set A's against
the leading edge, set B's against the trailing one — framed by a pill that
runs their full height, with a rule from its top across to the far edge of
the wipe and log buttons, ending in a round cap. The pill reads, bottom-aligned
against the entry row, the radio's letter, its band, and Run or S&P — and,
above the letter while an SO2R switcher switches, headphones on the pill of
each radio the operator hears (`So2rSet.heard`; [cat.md](cat.md) § The SO2R
switcher), the slot kept on the other so the letter never jumps. Each
radio has its own colour — violet for A, gold for B (the theme's `seriesA`
and `seriesB`), neither of them a colour the app or editing already uses —
and its pill and rule are filled
solid, with a wash of it behind the set, while the keyboard is in that set. A tap on the Run / S&P
line flips that radio's mode (each radio has its own, and its set's ESM sends
that half of the exchange); a tap anywhere else opens the radio's control in
the strip. The info area starts where the callsign field does, and its
operation stats count only that set's radio's contacts (one with no
`our.radio` counts as A's). Only set A draws the divider and shadow against
the log; nothing separates the two sets.

**The ladder gains a rung.** Set A's fields and set B's are two rungs:

```
QSO list  ──▲──  pills  ──▲──  set A's fields  ──▲──  set B's fields
          ──▼──           ──▼──                  ──▼──
```

From set A, the inward key crosses to set B's remembered field; from set B,
the outward key crosses back to set A's — never straight to the pills, which
are one more press away. Mirrored above the log, as everything else is.

**Which set an input goes to.** The set the keyboard was last in
(`So2rLink.active`) speaks for the panel: its draft and call info are what
the Info pane and the peers see, its command dispatcher is the one ⌘K
reaches, and it is the only one whose default focus is reclaimed. A set
forgets what it last published while the other speaks, so coming back it
publishes its draft afresh — the host would otherwise go on holding the
other set's, and a message would key the other station's call. Turning
SO2R on or off keeps set A mounted; it joins or leaves the link in place. A spot or
a log request goes to the set active when it ARRIVES and stays there, so
moving to the other set never reads as the suggestion being withdrawn. A
contact logged under SO2R records its radio (`our.radio`: `A` or `B`), and
picking it from the log loads it into that set — set A for one logged
without SO2R.

**SWAP moves each set's entry to the other set** — call, exchange, refs and
the frequency, band and mode it was on (`LoggingControlsController.takeEntry`
/ `putEntry`) — and the set it lands in tunes its radio there as the entry's
own write, so the radio's arrival is no QSY and wipes nothing. An Enter Sends
Messages answer goes with it, so the next Enter there thanks and logs. Power
does not move: each set's Power field goes back to its own rig's. The keyboard
stays in its set, now holding the other radio's entry. The panel says what
happened — swapped, or refused and why: while a set shows a logged contact (a
record, not an entry to move) or its fields are locked; the radios' side is
[cat.md](cat.md) § Radio B, for SO2R.

**Each set keys its own radio**, and the two take turns on the air — see
[cat.md](cat.md) § Radio B, for SO2R. Each set's FYI area (§ The FYI area)
has its radio's keyer line: the message going out, its repeat's countdown,
and what waits for the other radio under an indeterminate bar — and its
radio's SWR, when there is something to say about it. The keyer control, one for both
sets in the shared strip, is the radio of the set the operator is in: its
Run or S&P, buttons and ESM highlight. Each set publishes its ESM facts, and
the control reads the operator's set's, on that radio's Run or S&P.
Each set's call field stops only its own radio's message as a call is typed
over it, and the pill and rule of the radio on the air are red, whichever set
has the keyboard.

## Split

A split entry transmits on one frequency and listens on another
([station-model.md § 5.2](station-model.md); [cat.md](cat.md) § Split, and a
second receiver). While it is split, the strip shows its Radio control as two,
named after the radio's own VFOs and always in that order: **A**, its first
(Main), then **B**, its second. A radio normally listens on A and transmits on
B, as the bullets below say; one whose driver reports it listening on B
(`Vfo.listensOnB`, a split set up the other way round at its front panel) has
the transmit side on A, and the strip and the band scope's tags follow it. The
Kenwood line and the K3 say so in `IF`, a Hamlib daemon in `get_split_vfo`'s
`TX VFO`; a radio that does not say reads as listening on A. One set of main
fields serves both, unlike SO2R's sets A and B.

- **B is the transmit side**, and what the contact logs as its own frequency
  (`freq`); A is logged as the other station's (`their.freq`). B is a second
  `RadioControlModel` over the panel's own (`logging_controls_split.dart`),
  reading and writing its transmit frequency; A is the panel's own Radio
  control, the VFO's dial. A frequency typed in A moves the dial and leaves B.
- **A frequency command moves B**, in the radio's Normal split mode. Typed into
  the call field, a spot, the VFO keys, another app over the CAT server: while
  split, a frequency within the band is where to transmit, and A stays on the
  station being worked. In Running (Radio Controls' Mode, the `splitRunning`
  setting) it moves A and leaves B. On another band the dial goes there and
  the split ends. A band scope's own click or drag always moves A.
- **One mode for both**, which a radio whose split VFO keeps a mode of its own
  is told too.
- **SWAP** trades A and B. Under SO2R with a Radio B it trades the radios, as
  below.
- **A spot picked goes split or ends it.** One whose comment says UP (`UP 5`; a
  bare `UP`, or `UP 1`, is 1 kHz in CW and 5 elsewhere) is heard on its
  frequency, A, and worked that far up, B; any other spot is worked where it
  is, and the split ends.
- **Split is an operating style** (§ Operating style): the set's style while
  its VFO is split, recorded on the contact as `opStyle: split` whether or not
  Run and S&P are tracked, and never picked. A
  DX station running split, transmitting where it stays and listening up, is
  a style still to come.

## Related conventions

- **A default is a placeholder, never a pre-filled value.** The Sent and Rcvd
  reports show the mode's default as a faint hint over an empty field, the
  same way a looked-up Grid or State does, so giving a true report is one
  keystroke rather than a clear-then-type. The default becomes real on the way
  out, in the one place every consumer reads the QSO from, so what is logged,
  scored, spotted and exported is exactly what it was when the field held the
  text. The hint is absent while editing a saved record: there a blank field is
  stored data, and a hint would promise a value the save would not write.
- **A report is completed from its significant part.** `5` becomes `55`, `2`
  becomes `32` (readability tracks strength — an S2 signal isn't fully
  readable), and on CW and RTTY the tone digit is filled in too: `5` → `559`,
  `57` → `579`, with `4A` → `44A` for aurora. It happens when focus leaves the
  field *and* again where the default materializes — Enter never blurs, so the
  field the operator logs from is one that never left focus, and would
  otherwise carry a bare `5` into the record. `defaultRSTFor`/`expandRST` in
  halo_core hold both rules. The FT modes are exempt from all of it, and so
  are the other weak-signal modes that send a figure (JS8, the JT modes, Q65,
  MSK144, FST4): their exchange is a signal-to-noise figure (`+0`, `-12`),
  which every rule above would mangle.
- **A report is logged in digits, however it was keyed.** CW cut numbers
  typed into Sent or Rcvd become digits at the same two moments, before the
  completion above: `5NN` is `599`, `4NT` is `490`, a CW `5N` is `59` and
  then `599` (`rstFromCutNumbers`). Only `N` and `T`, the two cut letters a
  report uses, and only in a text shaped like a report: `A` is the aurora
  tone, never a cut 1, so `59A` stays. Every export and every log checker
  reads a report as digits; the keyer is where cut numbers belong
  (`{{ qso.rst | cut }}`).
- **The default is the operator's to change, in three bands** — phone, CW and
  data, and the FT and other weak-signal modes — from Logging settings. An empty setting means the
  standard report rather than a blank one, so clearing the field restores
  `59`/`599`/`+0` and nothing outside `defaultRSTFor` has to name them. The
  override changes the *value* only: which modes fall in which band, and what
  the completion above does with a partial report, stay properties of the
  mode. The phone and CW defaults take only a valid report in digits
  (`isValidRST`: `59`, `59+20`, `579`, `599X`, `59A`) — the setting refuses
  `5NN` and says why — and a stored one that isn't, saved before the check or
  synced from an app without it, reads as its digits or as the standard
  report (`cleanDefaultRST`), and is rewritten so at every start
  (`SettingsService.migrateDefaultReports`).
- All logging input is uppercase unless the input explicitly declares
  otherwise — `uppercase` defaults to true for exchange controls
  ([contests.md](contests.md)), callsign fields are always uppercase
  ([extensions/forms.md](../extensions/forms.md)), and only a command's
  `mixedCase` interpretation lifts the rule for the callsign field.
- In a digits-only serial field — ours (`kind: 'serial'`) or theirs
  (`field: 'theirSerial'` with `numeric: true`) — a period adds one to the
  number and a comma takes one away, and neither character stays. Only the
  single keystroke steps; a paste, or a keystroke over a selection, doesn't.
  An empty field steps from zero; nothing steps below `1`; leading zeros keep
  their width. A received field that isn't digits-only (nrrl-nfd's, which
  also takes a locator) never steps.
- The developer commands typed into the callsign field are listed in
  [DEVELOPMENT.md](../../DEVELOPMENT.md).
- Command output and reference validation errors go to the status bar, never
  a toast over the logging UI — see [user-interface.md](user-interface.md).

## Status

Implemented except for:

- Making "nothing focused → the callsign field" a standing invariant rather
  than something re-asserted after each action. Blocked on a decision, not on
  the work; see [backlog.md](../backlog.md). Enter is no longer one of the
  actions needing that re-assertion — it doesn't drop focus in the first
  place (§ "Enter and focus") — which narrows the rule without settling it.
  (The other mobile rule — starting with no field focused when no physical
  keyboard is attached — is implemented; see the carve-out in § "Which field
  has focus".)
- The Log button, which the focus ladder doesn't reach: Tab loops within the
  entry row and Arrow Up leaves it for the pills, so pressing Log still takes a
  pointer. Enter from any main field logs, so this is a gap in reaching the
  *button*, not in logging.
- The spotting control's Send button, same gap: Tab within an open control
  only steps through its own fields (see "Focus and the secondary controls"),
  never reaching a button. Enter from the comment field sends the spot before
  closing the control, the same substitute the Log button has, so this too is
  a gap in reaching the *button*, not in sending.
