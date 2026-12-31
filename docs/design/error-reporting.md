# Error reporting

What happens to an exception that escapes the code that raised it: where it
is classified, who acts on the classification, and how to change either.

Related: [telemetry.md](telemetry.md) covers deliberate event tracking, which
is a separate system with a separate (consent-gated) privacy model.

## The decision, in one place

`app/lib/services/error_policy.dart` classifies **every** escaped error into
one of five dispositions. Nothing else may hardcode a "but not this one"
check — if an error isn't worth a notice, or isn't worth uploading, that
belongs in `ErrorPolicy.rules` with the reasoning attached.

| disposition | console | backend upload | user notice |
| --- | --- | --- | --- |
| `ignore` | once per session | no | no |
| `logOnly` | every time | no | no |
| `reportOnce` | every time | the first per rule each session | no |
| `report` | every time | yes | no |
| `notify` | every time | yes | yes |

`reportOnce` is for one fact re-raised on every call — a refused database
refusing every query, a hung hook timing out on each — where uploading each
would bury real crashes and uploading none would hide how often the fact
happens. Every upload path asks `ErrorPolicy.admitsUpload` rather than the
tier alone: it admits the first error such a rule matches in a session, and
that same object once more, for the backend's own check that follows an
explicit report or a framework error. Keyed by rule, so two different
hooks timing out are one fact; a rule whose occurrences are separate facts
stays at `report`.

**`notify` is the default**, and deliberately so: an error nobody has
classified is a bug we haven't seen yet, and it should be noisy. Only a
matching rule can quieten one.

The notice is the once-per-session *"Something went wrong"* StatusBar entry,
with a **Copy details** action. One per session, however many errors follow —
a session with a repeating error must not bury the operator's real notices.
In Next and Regular builds its text is a reassurance followed by the first
line of the error's message (without an exception type an operator cannot
read, and with any URL's query string cut, since that is where a request
carries its key), so a support message can at least say which thing failed; in a Dev
build it is the error itself (cut to a few lines) and the innermost stack
frame in our own code, since whoever runs Dev is whoever will fix it.

### Current rules

Every rule in `ErrorPolicy.rules` has a row here, with its disposition; `app/test/guards/error_rules_table_test.dart` fails the build when the two disagree.

| rule | disposition | why |
| --- | --- | --- |
| `write-refused` | `logOnly` | The app declined a write rather than failing at one — a travelled clock over a record that is not test data (`WritePolicy`, [time.md §4](time.md)). An expected outcome carrying its own operator-facing reason, so it is never uploaded and never wears the generic "Something went wrong" notice; `ErrorReportingService.noticeWriteRefused` shows the reason instead, keyed so repeats replace rather than stack. Reaching a global handler at all means a write site did not deal with its own refusal, which is what the console line is for. |
| `import-copy-lost` | `report` | A file the operator imported was left with no copy: the sync service refused it for good (`ImportCopyLost`). The import itself went through and nothing the operator does can bring the copy back, so a notice would only alarm; the upload is the only record that the file can no longer be read back. |
| `import-copy-refused` | `report` | The sync service, or something between it and the app, answered a request for an imported file's copy with a status the app does not act on (`ImportCopyRefused`). An upload keeps the copy and tries again later, reported only once it fails every time; a download says so in its own notice, so a generic one would add nothing. |
| `sync-records-rejected` | `report` | The sync server accepted the round but refused individual records — a guest editing an operation they do not own, a validation failure — or could not read some of what was sent (`SyncRecordsRejected`, `SyncPayloadUnreadable`). Worth knowing in aggregate, since it means data on a device the server does not have; but the record stays dirty and keeps being offered, so a notice would recur against a state the operator cannot clear mid-contact. |
| `web-focus-traversal-null` | `ignore` | An unsound `!` in Flutter's own `ReadingOrderTraversalPolicy`, thrown on every browser focus change on web (ham2k/halo-dist#271). |
| `web-focus-inactive-element` | `logOnly` | Flutter's own `findRenderObject` assertion, "Cannot get renderObject of inactive element", raised inside the view-focus dispatch on web when a route opens and the browser moves focus mid-frame. Debug-only; the same assertion anywhere else stays loud. |
| `hot-restart-stale-object` | `logOnly` | An object stranded by a hot reload/restart, read after its class lost the field: DDC returns `undefined` and the failure surfaces as `TypeError: Cannot read properties of undefined (reading 'Symbol(…)')`, typically from framework internals with no line of ours in it. A development artifact that a cold start clears, so it never wears a notice and never uploads. Guarded by `kDebugMode` **and** `kIsWeb` — a reload cannot happen in profile or release, where the same TypeError would be a real compiler or interop bug and stays loud. |
| `bottom-chrome-squeezed` | `logOnly` | The window is too short to seat all of the bottom chrome above the keyboard, so the status footer and then the numbers row give way (`BottomChromeBudget`). The operator loses status while typing and cannot tell why, which is what the console line is for; it is nothing they can act on mid-contact. |
| `spot-rows-unplaced` | `report` | A section of the spots list found rows its layout never placed when it came to paint, take a tap or measure a row (`SpotRowsUnplaced`). The likely path is the viewport running out of layout passes while the list was still correcting its scroll offset, which a release build allows without a word; which path leaves the rows there is what the upload is for. Painting such a row throws, and a hit test that throws drops the whole pointer event, so the list skips painting and taps for that frame and asks for another layout instead, up to five in a row; past that it waits for the next layout anything else asks for. Nothing is lost and the operator has nothing to do, so no notice. Raised through the framework's error hook, so a test or a debug run fails on it. Uploaded at most twice a session: the first time, carrying the section and the list's constraints and geometry, and if a section is still stranded after five layouts in a row. |
| `renderflex-overflow` | `logOnly` | A debug-only layout assertion; release builds clip silently and never throw it. Flutter already stripes the offending widget on screen. |
| `web-semantics-node-map-inconsistent` | `logOnly` | The web engine's own reachability check over its semantics node map, thrown when a subtree is replaced wholesale in one update and a leaf of the old one is left behind (`_finalizeTree` misses a child whose parent was itself replaced). Costs a stale DOM node and a map entry; nothing on screen changes. Doubly out of a user's reach: the throw sits inside an `assert`, and the accessibility tree is only turned on at all in dev builds (`main.dart`'s `ensureSemantics`, for agent tooling). Reproduced by the pinned `CollapsibleBand`s of the Settings pane; upstream it is the family of flutter/flutter#170753. |
| `set-state-during-build` | `logOnly` | A build-ordering bug of ours, invisible to the operator: the frame renders stale, the next one is correct. Repeats on every rebuild, so uploading it would bury real crashes. |
| `focus-node-cannot-request-focus` | `logOnly` | `EditableText` losing a race with its own teardown — a field disposed or disabled in the same frame something asks it to focus. The framework recovers; nothing is lost but a caret. |
| `extension-host-disposed` | `logOnly` | An in-flight hook call cut off by a deliberate runtime replacement (extension toggle, `restartOnChange` commit, shutdown). The caller self-heals against the new runtime; every subsystem with a call in flight reports the same teardown at once, so uploading it buries real crashes. `DataFileManager` raises the same exception when it finds no host at all between a download and its import — the same restart, one await earlier — and skips its per-file failure notice for a host failure on an UNFORCED import once the runtime it started against is gone or replaced, since the restart's own sync pass imports that still-stale file again. A forced import (a Refresh tap, Update All, RELOAD) keeps its notice — that pass skips a file stamped fresh — and so does a crashed runtime still in place, which may be the import's own doing. |
| `extension-runtime-dead` | `logOnly` | A hook call refused fast because the runtime already crashed. The crash itself is reported once with its real diagnostic (`extensions:restart`); these are per-call duplicates of that known state. |
| `hook-timed-out` | `reportOnce` | A hook that did not answer within the timeout its caller allowed (`HookTimeoutException`) — a slow upstream service, or an extension taking too long over a large local pass. Every caller already degrades on its own: a lookup returns nothing and the next keystroke asks again, a fan-out keeps the hooks that did answer. The callsign lookup pipeline is why this exists — it reports every timeout it catches, and since the notice fires only once per session, a slow lookup service spends that one notice on something the operator cannot act on and the next real error arrives silently. Uploaded once a session rather than dropped: how many sessions hit one says whether a timeout is too tight or a hook is genuinely hung, and a hung hook times out on every call after the first. Matched on the TYPE alone, so a hook throwing its own "timed out" message stays loud, and a timeout wrapped in another exception (`ScoringHookFailure`) keeps its own rule. |
| `sync-pull-stuck-while-offline` | `logOnly` | A `SyncPullStuck` whose cause is a connection failure (a lookup, a refusal, a reset — the `ClientException` shapes of `network-unreachable-while-offline`) while `ConnectivityService` believes we are offline. Offline, every pull fails unchanged, so the report is an activation rather than a page the server cannot serve. Deliberately NOT a timeout: that is how a page too large to arrive fails, and timeouts are what set the offline verdict in the first place, so a captive portal that times out still reports. |
| `sync-pull-stuck` | `report` | A sync pull failing on the same request round after round while `SyncEngine` shrinks its page (`SyncPullStuck`, raised once per request on the third consecutive failure, counted from the first rather than from the page floor: the shrunken page lives in memory, so a phone opened for minutes at a time would never reach the floor). The page the last failure asked for is carried too, which tells a pull no page size fixes from one that may still clear. The cause underneath is usually a `hook-timed-out` timeout, which alone reads exactly like a slow link; the wrapper carries the request (direction, each side's watermark, whether it sent a row cursor), which is what tells a page the server cannot serve from a bad connection. It also carries how many records rode along in the same request, since a push the server fails on every round fails the pull with it. The other cause is a page that arrives and fails to merge here the same way every round — a constraint, a record this build cannot read. Only the `mergeFromSync` calls count that way, and such a failure keeps the page's size: a smaller page could stop short of the record, land, and hide it. It is reported even while pushes keep landing, which reset every other sync report, and it never takes the generic `sync:round` report, which would upload the raw failure (a failed write names the values it bound) and notice the operator; that report goes to the next failure of the streak that is not a merge. The wrapper keeps only the first line of its cause, read through a failed rollback to the failure it wraps. Never noticed: the device holds less than the account, but what clears it is on the server, or in an update. |
| `connectivity-backend-unavailable` | `logOnly` | connectivity_plus's Linux backend needs NetworkManager over D-Bus and throws out of its own stream setup without it, unreachable by any onError of ours. The app degrades to no reconnect-resync. |
| `linux-keyring-unreachable` | `reportOnce` | The Linux secret service is not running (`PlatformException(Libsecret error)`) or is locked — a GNOME keyring not unlocked at login (`KeyringLocked`) — so every read of a stored credential throws until that is settled. The app runs without sync and without signed-in accounts meanwhile and reads again later (`SettingsService.ensureSyncDeviceKey` returns null rather than throw); a notice per read would repeat one fact the operator settles outside the app. |
| `windows-webview-unavailable` | `report` | Windows refused the app a webview: WebView2 missing, too old for an extension's HTML panel ([quirks.md](../quirks.md#windows-webview2-hands-a-link-to-another-program-to-the-system)), or its user data folder unwritable where the app is installed. The Map tab falls back to OpenStreetMap, the panel says it cannot be shown, and the account login says it cannot sign in here, so nothing is left for the operator to do. |
| `cat-equipment-unreachable` | `logOnly` | A radio that didn't answer a connect attempt — off, unplugged, held by another program, or refusing the login. The equipment row already shows it, and `CatService` retries the designated radio all session, so a rig left switched off would otherwise notify and upload every few minutes. Scoped by the `CatConnectFailure` wrapper `CatService` reports through: only a connect-time `SocketException`/`TimeoutException`/`CatUnreachable` is quiet, so a bug raised inside a connect stays loud. |
| `voice-audio-failure` | `report` | The computer's voice keyer met a sound-system or file failure and dealt with it — a message refused or cut short, a recording left as it was, a device list that would not come — and says so in the Phone Keyer dialog in words the operator can act on (`ComputerVoiceProblem`), or, for a folder that would not open, in the status bar. The generic notice on top would say less, and spend the one notice a session has. Uploaded for the reason the sound system gave, which the dialog's text leaves out and which is what tells a device that would not open from a bug of ours. Scoped by the `VoiceAudioFailure` wrapper the keyer reports through, so a `HaloAudioException` that escapes on its own stays loud. The wrapper carries the reason without the path a file or process error names (behind the consent gate, below), and the keyer uploads each reason once a session, since `report()` has no dedup and a device another program holds fails the same way on every key pressed; repeats go to the console. |
| `oauth-login-refused` | `logOnly` | A sign-in that ended in an answer rather than a fault (`OAuthLoginRefused`): the operator or the service declined it (`access_denied`, `temporarily_unavailable`), LoFi's relay could not carry it, or the code came home from the wrong place (reported once, on its own). The status bar says so. Any other provider error code is a fault — `invalid_scope` or `unauthorized_client` fails every operator's sign-in — and uploads, as does an incomplete answer, an extension that declares no redirect, a discovery or token endpoint answering other than 200, an answer that is not the tokens, or a dropped connection, with the pane open or already closed. A failed token exchange is named by its status and its `error` code, never its body, which can carry the code or a token. |
| `export-refused` | `logOnly` | An export that ended in an answer rather than a fault (`ExportException`): nothing to export, an extension runtime not up yet, a save the platform refused — a full disk, a read-only folder, an Android save that failed. The screen that ran it says so, and every export catch site reports through `report()` like any other error, so the rule is the one place this is decided. `ExportService` wraps only the file system's and the platform channel's own failures this way; anything else thrown under a save stays unwrapped and loud. |
| `set-file-refused` | `logOnly` | A file picked for import in the set manager that is not a set this build can read (`SetFileException`): another kind, a newer format, damaged, or not a set at all. The manager names the problem in its snackbar; the file is the operator's, not a fault of ours. |
| `peer-media-unreachable` | `logOnly` | A peer that refused or never answered the media link a screen pane dials (HALO-369) — a firewall between the two, a peer that left mid-dial. The pane already says "not connected" and re-dials every few seconds; the view reports through the failure streak, which asks the policy before counting, so a refusal this rule matches neither uploads nor spends the streak's one report — a firewall between two peers is not a defect, and the defect that may follow it still reports. Scoped by the `PeerMediaDialFailure` wrapper `PeerScreenViews` reports through: only an `IOException` or `TimeoutException` inside it is quiet, so a bug raised by a dial stays loud. |
| `keychain-cannot-enumerate` | `logOnly` | The keychain refused to LIST its items (`errSecParam`, -50). macOS answers that for a `readAll` against the file keychain this app has to use, so it is a property of the platform rather than a fault of ours. The two callers that ask — copying an extension's secrets onto its new key, and removing them on uninstall — fall back to the account names they can construct without a listing, and carry on; what they cannot construct is a settings-panel secret's field name, so those are left behind there. Console-only because it says the same thing every time and the thing it says is already known, and because the fallback means nothing is lost that a louder tier would recover. Scoped to that one `OSStatus`, read as an int from `details` — the same reading `keychain-locked` does, and -34018 stays loud for the same reason. |
| `keychain-move-refused` | `logOnly` | The macOS keychain move (`MacKeychainMove`, `edition_keychain.dart`) could not read an item under the name the editions share without the login keychain password (`errSecInteractionNotAllowed`), or the password dialog a Retry showed was turned down (`errSecUserCanceled`, `errSecAuthFailed`). The first is the expected answer for an item another edition created, on any Mac with two editions installed, and the move tells the operator itself, with a notice offering to retry or continue without it; uploading it would send one event per launch for as long as that notice goes unanswered. Matches only a `KeychainMoveIncomplete` wrapping one of those statuses: any other failure of the move is reported as usual. |
| `keychain-shared-item-not-ours` | `logOnly` | macOS would not let this edition delete or change a keychain item another edition created (`errSecInvalidOwnerEdit`, -25244), while the keychain move (`MacKeychainMove`) is pending and every secret is still under the name the editions share. An extension's login that two editions both use is one item there, so an uninstall or an account disconnect meets this on any Mac with both installed; the item staying is right for the edition still using it, and the move's own notice is what tells the operator. Scoped to a pending move: anywhere else nothing explains the refusal, and it stays at the default. |
| `extension-keychain-unreadable` | `ignore` | An extension's `host.keychainSet` values could not be read, or one would not decode (`ExtensionKeychainUnreadable`). Its hooks get no `ctx.keychain`, or the value is left out, and the extension tells the operator itself. A refusing keychain is asked again every few seconds per extension, so the console gets it once per session and nothing more. |
| `keychain-locked` | `report` | The keychain refused an operation with `errSecInteractionNotAllowed`, which it returns whenever it cannot serve one without an unlock it has no way to ask for — a read or a write, on any of the secrets the app keeps there. Usually a locked device with the app still working behind it (the CAT idle-retry loop reopening a radio, an extension fetching an account), which the next unlock resolves; a macOS session that can never prompt is refused for the length of the process. Neither is something the operator can act on mid-activation, and the notice fires once per session — spending it on a background retry leaves the next real error to arrive silently. Uploaded, because the rate says how often the app reaches for a secret it cannot have. Scoped to that ONE `OSStatus`, read as an int from the `details` the darwin plugin puts it in and paired with the one `code` that plugin gives every keychain failure: -34018, a missing entitlement, is a signing defect of ours and stays loud. |
| `network-unreachable-while-offline` | `logOnly` | A network call that got no answer, raised while `ConnectivityService` already believes we have no internet — no route at all, or nothing answering over the one there is. In the field that is the session's normal state, and one event per retry per subsystem for the length of an activation would bury the online failures the two rules below exist to surface. Matched on SHAPE as well as state: only the two internet-facing transport shapes (`host.fetch` wrapped in an `ExtensionHostException`, and `package:http`'s `ClientException`), so a parse bug or a bad token raised during an outage still uploads, and the same timeout online keeps its `report` tier. A bare `SocketException` is deliberately excluded — peer sync's LAN transport throws those, and a LAN or BLE link failing has nothing to do with internet reachability. |
| `fetch-transport-transient` | `report` | A `host.fetch` call failed at the transport layer (connection reset, refused, closed mid-body, or timed out) rather than because of anything our code did; the caller (e.g. `SyncEngine`'s backoff loop) already retries. |
| `lofi-backup-capture-also-failed` | `notify` | The ham2k-lofi extension already fell back to the standalone backup capture on a LoFi outage, and that capture also failed: this device now holds the only copy of the payload. Unlike an ordinary LoFi failure, which still has a backup somewhere, this one is worth a notice. |
| `picked-copy-left-behind` | `report` | A mobile picker's copy of a file that the app could not remove after reading it (`PickedCopyLeftBehind`): its directory matched neither the Android channel's `<cache>/picked/<pick>` nor iOS's `<container>/tmp/<bundle>-Inbox`, or the delete failed. The pick worked and the copy is swept later, so the operator has nothing to act on; but the file may be a credential, and only a phone runs this, where a console line reaches no one. Uploaded so a change in where a picker copies to shows at once instead of leaving every copy behind. The reason names directories, never the file, whose name often carries a callsign. |
| `hdxip-mdns` | `report` | An HDXIP browse, or the withdrawal of an advertisement, failed (`HdxipMdnsFailure`). A failed browse already shows as no programs found, and an advertisement the platform kept goes with the app, so a notice would give the operator nothing to act on. Uploaded because a browse that fails on every device looks, to the operator, exactly like an empty network. |
| `extensions-not-wired` | `report` | The extension service was handed no catalog, so nothing can be fetched, adopted or restored. A wiring defect rather than a server that cannot be reached, so it uploads without a notice: the operator can do nothing about it, and the audience is whoever changes the service graph. Matched on `CatalogNotWired`, a type that exists for this rule to name. |
| `catalog-unreachable` | `report` | The extension catalog did not answer — a connection failure or the request timeout — or answered with an error status other than 404 (`CatalogRefused`; a 404 is an answer about a key that does not exist), on a check the operator did not ask for. The service reports it as a failure streak, so a dead catalog is visible in aggregate while a captive portal never wears a notice. Only a 200 resets the streak: a catalog refusing every request would otherwise never report. |
| `update-server-unreachable` | `report` | An update check's server did not answer — a connection or TLS failure, or the request timeout — or answered with an error status other than 404 (`UpdateServerUnreachable`; a 404 is an answer about an edition with nothing approved yet). Check for Updates and UPDATE APP already say they couldn't check, and the service reports it only as a failure streak, so a dead update server is visible in aggregate. Only a 200 resets the streak. |
| `bundle-would-not-evaluate` | `report` | An installed extension the JS engine refused, now kept out of the runtime so the rest can load. The operator is told in a notice and on the panel row, so it uploads without a notice — and it must upload, because a refused bundle never loads again and its boot failure stops arriving under `extensions:restart`: the rate is the only thing that tells one bad download from a release the catalog is serving broken to everybody. |
| `upgrade-left-no-runtime` | `report` | Extensions that just arrived — pre-loaded, adopted or restored — left the runtime unable to start even with every bundle the boot named set aside, so the install is running no extensions at all. The operator is told, so this uploads without a notice: what the backend adds is the rate, which is the only way to tell one corrupt download from a bundle the catalog is shipping broken to everybody. |
| `extension-timers-suspended` | `report` | An extension's timers broke their budget and were stopped (`extensions/sdk/src/timerQueue.ts`) — a defect in that one extension, whose hooks keep answering. Developer mode names it in a notice of its own, so the policy adds none; uploaded because in the field it is otherwise invisible: the operator sees a feature stop, and only the rate says whether an extension trips its budget on real hardware. |
| `malformed-spot-data` | `report` | A spots hook returned a field of the wrong type (`MalformedSpotDataException`, from `validSpots`): a defect in that one extension. The spot is dropped and the panel's other sources are unaffected. |
| `malformed-band-annotation` | `report` | A `bandAnnotations` hook answered an annotation the app cannot read (`MalformedBandAnnotationException`): a defect in that one extension, and only that annotation is left out. |
| `malformed-keyer-set` | `report` | A `keyerSets` hook answered a set the app cannot read (`MalformedKeyerSetException`): a defect in that one extension, and only that set is left out. |
| `malformed-theme` | `report` | A `themes` hook answered a document the app cannot read (`MalformedThemeException`): a defect in that one extension, and only that theme is left out. |
| `data-file-remove-hook-absent` | `logOnly` | Removing a data file offers its extension an `onRemoveRawData` hook and most do not implement one, so the kernel answers "no hook registered" — the ordinary case, not a fault, and nothing the operator can act on mid-removal. Matched on that one answer rather than on the `DataFileRemoveHookFailed` wrapper: a hook that exists and threw left raw data behind, and falls through to the default tier where an unclassified failure belongs. |
| `http-client-connection-transient` | `report` | A direct `package:http` call (`DataFileManager`'s download, not `host.fetch`) failed at the connection layer (DNS, refused, reset), reaching the policy as a raw `http.ClientException` rather than an `ExtensionHostException`. Scoped to the type alone — deliberately excludes a bare `TimeoutException`, too generic a type to match app-wide; the download's own timeout arrives wrapped (`data-file-unavailable`). |
| `data-file-unavailable` | `report` | A data file's server did not answer within the headers or body timeout, or answered with a status other than 200 or 304 (`DataFileUnavailable`, naming the key, the host, and which wait ran out or the status). The offline data already on the device stays and the next pass retries; a refresh the operator asked for (a Refresh tap, Update All, RELOAD) raises its own translated notice, so the unattended boot and reconnect passes stay quiet. Uploaded for the rate per host. |
| `data-file-not-a-database` | `report` | A `sqlite` data file's server answered 200 with something other than a SQLite database, most often a Wi-Fi network's sign-in page (`DataFileNotADatabase`, naming the key and the host). The download fails and its ETag goes with it, so the next pass fetches the file again; the data already on the device stays. A refresh the operator asked for words its own notice, telling them to try again once online. Uploaded for the rate per host, which says whether a source has stopped serving the file. |
| `extension-url-refused` | `report` | An extension named an address its manifest does not reach — a host it did not declare, plain http, the local network — and the request was refused before anything was sent (`ExtensionUrlRefused`). The extension's to fix, not the operator's: a data file's notice names the host, an outline quietly stays off the map. The rate per extension shows a manifest missing a host it uses. |
| `data-file-import-shrank` | `report` | A data file mapped to fewer than 30% of the rows its category already holds, so `DataFileManager` refused it before the stale sweep could delete the rest (`DataFileImportShrank`). The file stays unstamped for the next pass and its Offline Data row says the last download was refused; an explicit refresh (a Refresh tap, Update All, RELOAD) is forced, accepts it, and is reported the same way (`forced`). Uploaded because only the rate tells a source serving short bodies from a broken mapper. |
| `n1mm-call-history-unavailable` | `report` | N1MM's call history pages led to no file: none matches the data file's stem, the download was refused, or a page changed shape (`N1mmCallHistoryUnavailable`). The offline data already on the device stays, and a refresh the operator asked for says so in its own notice. The rate says whether N1MM changed its site, which breaks every `n1mm-history:` data file at once. |
| `malformed-qson-data` | `report` | A QSON record reached storage with a field typed differently than the model reads it — a `String` freq, a `bool` mode (`qson_values.dart`'s normalizer, raised on the write paths, `encodeQsoData`/`encodeOperationData` in `repo_support.dart`). Nothing is broken by the time it is raised: the value has already been parsed or dropped and the record stored. It is uploaded purely to identify the WRITER, which read-side coercion alone leaves unknown, and reported at the first occurrence per write path and field rather than once per sync round. The same normalizer also runs on the READ path (`qsoFromRow` in `repo_support.dart`, `_operationFromRow`), healing a record stored before the writers coerced anything, and reports there too under the contexts `qsos:read`/`operations:read` — it has to, because healing on read hands the write path a clean map, so an edit to such a record would otherwise stop reporting it and the fix would cost the very signal that says those records exist. Read-path reports are sampled per decode batch rather than emitted per row: the question is which fields arrive wrong-typed, and the first few answer it. The violations travel back out of the decode isolate as data rather than reporting in place, so a large operation reports the same as a small one. |
| `unreadable-qso-row` | `report` | A stored QSO row whose `data` is not JSON, or not a JSON object (`UnreadableQsoRowException`, [unreadable_qsos.dart](../../packages/halo_core/lib/src/repo/unreadable_qsos.dart)). Only the Logs view's read leaves such a row out (`readQsoLog`): it shows the rest of the log, and one banner for the whole log names the rows it could not show, with a dialog holding every detail they still carry and a Copy details for a support request. So no generic notice on top. Its Export refuses the log while that period holds such a row, with a notice saying why. Exports, transfers, an import's duplicate check and the claims scans read without the skip and still fail on such a row: working on a log quietly missing a contact is worse than not working. Uploaded once per row per session (the app dedupes; a live list re-reads on every write), carrying the uuid and the kind of problem, never the parser's message or the data, which quote the stored text. |
| `scoring-hook-failed` | `report` | One scoring hook threw or timed out (`ScoringHookFailure`): a defect in that extension, and nothing the operator can act on mid-activation. The pass drops that scorer's verdicts rather than keeping stale ones, so the board reads available rather than worked. |
| `chasing-hook-failed` | `report` | One chasing program threw, timed out or answered malformed claims (`ChasingHookFailure`): a defect in that extension. That program's claims for the batch are missing, so its checklist reads as less worked than it is. |
| `website-panel-offline` | `logOnly` | A Web Site pane failed to load while the device was offline. A pane on a refresh interval retries on a schedule, so an off-grid activation fails every one of them: the absence of coverage, not a defect. |
| `website-panel-away` | `logOnly` | A page the operator reached by following a link in a Web Site pane failed to load: some other site's dead link, not the page the pane shows, and the pane already says so. |
| `malformed-lookup-data` | `report` | A callsign lookup answered a guess field typed differently than its readers read it — a numeric `continent`, a `bool` emoji (`normalizeLookupResult` in `qson_values.dart`, applied in `ExtensionService.lookupCall`). The field is dropped before any reader sees it, so the rest of the answer still shows and nothing is broken by the time it is raised. It is uploaded to name the FIELD an extension gets wrong; the guess is the lookup pipeline's merged answer, so the extension that wrote it cannot be named. Reported at the first occurrence per field, never with the value, since guesses carry names and notes. |
| `map-offline` | `logOnly` | A `MapError` stamped offline at arrival (`ConnectivityService`): with no network every style and tile fetch fails as a matter of course, and that is the normal state of an off-grid activation. Only the kinds that fetch something match (`_mapFetchKinds`: the GL error event, script load, style watchdogs, tiles and imagery, an overlay's file, the page reporting ready, the native engine's style, source, glyphs and sprite); a marker image that will not decode or markers drifting from their records fail the same with or without coverage and are still uploaded off-grid (`map-error`). The same error online is uploaded too — that's the evidence a "why is my map blank" report needs. The map ready watchdog (`map_ready_watchdog.dart`) goes further for its own `never-ready` and `ready-late`: it counts only time online, so a map that waited out an offline spell and came once the device was back, stamped online, is not filed at all. |
| `map-error` | `report` | Any other `MapError` (`MapErrorReporter`, the one funnel every map backend reports through): a style or tile that went unanswered on a working connection, a style watchdog, a page that never reported ready, a layer or marker failure of ours. Uploaded, since raised online these are the evidence a "why is my map blank" report needs, but without the generic notice, which is the wrong surface for any of them: once a session, shared with every other error, and worded as a backend name, a GL event and a style URL. A pane with no map paints its own empty state (`MapUnavailableState`). A degraded map has no signal of its own — a ready map whose tiles never came, an overlay that drew nothing, a marker that fell back to a dot — and one that needs telling the operator gets a notice or a pane state in its own words, not this rule loosened. The rule is what keeps the generic one off: Sentry's `beforeSend` decides again on each captured event, and an unmatched `MapError` would notify there. Listed after `map-offline`, which keeps an off-grid device's fetches off the upload. |
| `database-closed-on-exit` | `logOnly` | A write that landed after the database was closed on the way out. Usually a sync round or a peer event whose reply arrived during the quit, but it covers the operator's own last edit just as much: past the close, no write of any origin has anywhere to go, and a notice the process outlives by milliseconds helps nobody. Matched on the message drift's BACKGROUND isolate raises (the shipped connection type; the in-process wording is matched too, for tests and any future same-isolate connection). Scoped to the quit itself (`ErrorPolicy.appIsExiting`, set by `shutdownOnExit`) as well as to drift's two post-close messages: nothing else ever closes the database, so the same error mid-session means something closed it that shouldn't have, and that stays loud. |
| `unclean-database-quit` | `report` | The **previous** run's teardown did not finish: its stage mark (`markQuitStage`'s pref) survived the process, naming the step that was still running — saying goodbye to the radios, draining the database, or closing it — or that the close gave up (`databaseCloseFailed`). Whichever it was, writes the run still had queued went with it. Each step marks itself BEFORE it runs, so the stage found is the step in progress rather than the last one that succeeded; the one exception is `databaseCloseFailed`, written AFTER a close that threw or ran out of time, which is what tells a close that gave up from a process ended inside it; the radios matter most, because a serial close wedges instead of failing and a wedged quit leaves a process that never dies to report anything. Reported from the next boot, which is the first moment anything can be: the quit itself has no time to reach the backend. Uploaded rather than noticed — what was lost is already lost, and the rate across installs, per step, is what says whether the quit path is sound. Uploaded at most once per stage per device per day (`quitReportWindow`): a quit that dies at a step dies there on every quit, so a per-launch upload would let one wedged radio outweigh every other install; a repeat inside the window is console-only and still consumes the mark. A quit that died AFTER the teardown finished, in the engine's own VM shutdown, leaves no mark at all: it is cleared by then and no Dart runs afterwards to write another. |
| `log-from-newer-build` | `reportOnce` | The log on disk was written by a build with a higher `schemaVersion`, and drift's downgrade path refuses it rather than stamping it back down (`LogFromNewerBuild`, [database.dart](../../packages/halo_core/lib/src/db/database.dart)). The operator has already been told more than a generic notice could say: the database is opened deliberately in `bootstrap()`, so boot posts a notice naming both storage versions and the folder the log is in, instead of an app that quietly stops saving. Uploaded once a session because a refused database refuses **every** query — each stream rebuild, sync round and list read — so any tier uploading each would send the same fact thousands of times, and one upload is what says how often a downgrade happens in the field. Matched through `LogFromNewerBuild.within`: the app opens its database over a background isolate, so the refusal arrives wrapped in a `DriftRemoteException` and a bare `is` test would never fire outside a test harness. |
| `preferences-file-unreadable` | `report` | The preferences file did not parse and `guardPreferencesFile` repaired it at boot — the backup put back, or defaults where there was no usable one ([app_storage.dart](../../app/lib/services/app_storage.dart)). Uploaded rather than noticed only because the operator has ALREADY been told, by a status notice that names which of the two happened and where the unreadable file was moved to; the generic notice on top of it would say strictly less. The rate is what says whether the atomic write actually closed the window it exists to close. |
| `form-field-commit-failed` | `report` | A setting the operator committed in a form (`FormRenderer`, through its `onChange`) could not be written: a store, keychain or platform-channel failure, or an extension's hook throwing. Only a settings list, where `onChange` is the write, wraps it (`FormFieldCommitFailed`); the form shows "Not saved" under the field, which keeps what was typed, so the upload goes without the generic notice. Matched by the wrapper's type, since a report's context describes itself only in a debug build, and Sentry's `beforeSend` decides again with no details at all. |
| `midi-unavailable` | `logOnly` | The platform has no MIDI for a MIDI controller to use (`MidiUnavailable`, [midi_backend.dart](../../app/lib/services/midi/midi_backend.dart)) — a browser without Web MIDI, Safari among them. Nothing is broken and nothing would mend it, and the controller pane says so on its status line, which is where an operator who set one up looks. Only the plugin's own `UnsupportedError` becomes one: access refused, or a plugin fault, stays unclassified. |

Each rule carries its full reasoning as a doc comment on its predicate. The
console line for a quiet error names the rule and its tier, so an error that
"vanished" can always be traced back to the rule that claimed it — and, for
everything but the `ignore` tier, carries the stack trace: a quiet tier
returns before `FlutterError.presentError`, so that line is the *only* output
the error gets, and the framework's message names the widget that suffered,
never the call that did it. The one exception is a quiet failure handed to
`reportIfRepeated` (below): it prints nothing here, because its call site
prints its own attempt line and the call may repeat every few seconds.

### Adding a rule

Add an `ErrorRule` to `ErrorPolicy.rules` with a stable `id`, a one-line
`reason` (it is what prints to the console), and a matcher. Then keep it
**narrow** — a rule that matches by message alone will eventually swallow a
real bug of ours that merely reads the same. Every existing rule has tests in
`app/test/errors/error_policy_test.dart` asserting both that it matches its target
*and* that a near-miss stays loud; match that.

Set `logOncePerSession` only for `ignore`-tier noise, where the whole point
is that it fires constantly.

**Check the type before the message.** Every matcher runs against every
error, from inside the error handler itself, so a matcher that calls
`toString()` on an object it hasn't type-checked can raise a second exception
where the first one is lost — and, on the async path, re-enter the handler
that raised it. Matching a framework type first also keeps the rule narrow:
an exception of ours quoting a framework message stays loud.

## Who applies it

`app/lib/services/error_reporting_service.dart` is the plumbing. It installs
the hooks around `runApp()` — long before `bootstrap()` exists — and carries
each decision out to the console, the backend, and the StatusBar:

- **`FlutterError.onError`** — framework errors (build, layout, paint). The
  chain stops before `previousOnError` (where a real backend's own capture
  hook lives) for anything below the `report` tier.
- **the fallback zone** — uncaught async errors when no backend took
  ownership of startup.
- **`ErrorReportingService.report(error, stack, context:)`** — an explicit
  catch. Also policy-gated, so a `try/catch` added later can't force known
  noise into the backend. An error object uploads once however many catches
  report it on its way up, so a catch that reports and rethrows under one
  that reports what reaches it does not upload the failure twice. "The same
  failure" is the same error object with the same trace object, which a
  rethrow carries along: the object alone would merge every throw of a
  `const` exception into the first.
  - **`notice: ErrorNotice(…)`** is the caller's own words for a failure of
    something the operator asked for — a Refresh tap, a save, a restamp. The
    service shows it whatever the policy decides (its title, the error's
    message without its type name unless the caller words the body itself,
    and **Copy details** with the error and its trace), and the generic
    notice skips that error: it would say strictly less, on top. The upload
    is still the policy's alone. Unlike the generic notice it is kept in
    history by default — its text names the failure, so it still says
    something once **Copy details** is gone after a restart. It is shown at
    once, after the upload, so a caller that awaits the failure finds it on
    the bar and a bar that cannot take it never costs the upload; the generic
    notice is posted from a microtask instead, since it runs inside the
    framework's own error handler.
  - **`told:`** is the same for a caller that told the operator its own way —
    a snackbar, a dialog — so the generic notice skips it there too. Pass
    what was actually shown (`messenger != null`, `context.mounted`), never a
    bare `true` ahead of a message that may not appear: a told failure with
    nothing on screen is silent.
  - `ErrorReportingService.messageOf(error)` is the message those notices
    and snackbars show: an `ExtensionHostException`'s own message, a plain
    `Exception`'s without its `Exception: ` prefix.
  - `DataFileManager.processDataFile` reports its own download and import
    failures, with a notice when the pass is attended and the import was not
    cut by a restart, so a Refresh tap and Update All/RELOAD say and upload
    the same thing; the unattended boot and reconnect passes report without
    one, and the generic notice speaks for an unclassified failure there.
- **`ErrorReportingService.reportIfRepeated(key, error, stack)`** — a
  retried call that reports once it has failed three times running. It asks
  the policy *before* counting: a quiet failure neither advances the streak
  nor resets it, so a call whose common failure is noise (a firewalled peer,
  no internet) still reports the defect that follows.
- **the backend's own capture hook** — for the real (Sentry) backend, this is
  the *only* path an uncaught async error takes: on web it arrives through
  Sentry's zone rather than `PlatformDispatcher.onError`, so the local hook
  never sees it. It applies the same policy and drops the event outright
  below the `report` tier.

A widget whose build throws also degrades to the compact `HaLoErrorTile` in
its own slot (`ErrorWidget.builder`) rather than taking the app — or the raw
grey box — with it.

## What this is *not*

Local `catch` blocks that recover at the point of failure — an extension host
call falling back to an empty list, a data file refetch, a lookup timing out
— are not part of this. They pick their own fallback value and log with their
own `[tag]` prefix; only what escapes them reaches the policy. Some of them
also call `report()` deliberately, which is how a swallowed-but-notable
failure gets uploaded without a notice.

`SyncEngine.onAuthError` is likewise separate: an expired token is an outcome
of the sync flow, not a bug, so it is never crash-reported and gets its own
status-bar notice instead.

So is `SyncEngine.onStuck`, which tells the operator rather than the backend.
A round failure reaches `report()` once, at the third in a row, and that
upload is all a sync broken for days would otherwise produce: the operator's
log is not backed up and nothing on screen says so. Once rounds have failed
for an hour while the service answered, a status-bar notice names when the
failing began and opens Sync settings. A good round takes it down, as does
anything that stops rounds failing on their own account: sync turned off, a
rejected login (whose own notice says more), an account question, a log
starting over. A round nothing answered restarts the hour, so a device that
is simply offline, at a portable activation say, is never told.

`ErrorReportingService.breadcrumb(message, category:)` is separate too: it
records context, not an event, so there is nothing for the policy to decide —
it always reaches the backend and rides along with whatever that backend
captures next, including a native crash that reaches none of the hooks above
at all. A *synchronous* backend failure is swallowed (call sites run this
right before their own `dispose()`, which must always still run); an
asynchronous one is not — same as any other unawaited call — and can still
reach the fallback zone above.

`ErrorReportingService.diagnostic(title:, body:)` and
`updateEquipmentContext(radio:)` are outside the policy for the same reason:
neither is an error, so there is nothing to decide. The diagnostic is an
info-level report that groups by its title — a benchmark result, or one of
the app-initiated reports, each gated on `consentAppData` at its call site:
the "Extension engine busy" report when extensions leave the engine under 30%
idle and the "Extension hooks slow" report when one hook's calls run slow
([js-engine.md](js-engine.md) § Engine load), and the first-success radio
report ([telemetry.md](telemetry.md) § Radios owns that rule). The equipment context is a scope tag naming the connected radio's
catalogue key, so every later event says what was on the other end of the
cable. Both swallow a synchronous backend failure, exactly as `breadcrumb`
does and for the same reason: they ride along with something the operator
actually asked for, and a reporting backend that cannot send must not take
that with it.

## Vendor split

The public repo contains only the `ErrorReportingBackend` interface (no-op by
default) and everything above. The Sentry SDK, the DSN, and the
user-context attachment live entirely in `app_dist`. A plain
`flutter run` of the public repo uploads nothing at all, but still logs and
still shows notices.

Crash reporting itself is **not** consent-gated (unlike telemetry); only the
identifying user context is, via `SettingsService.consentAppData`, and that
gate lives in the public service so the backend can't bypass it. That context
is the callsign, the LoFi account id, and the log database's full path. The
path is behind the gate because it names the operator's OS account
(`C:\Users\<name>\…`); it is sent at all because which folder the log sits
in — a synced Documents folder, or the app's own — is what a `database is
locked` report needs to be read.
