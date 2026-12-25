# Kiosk mode

A device left out for the public: a club's open day, a booth, a special event
station. Kiosk mode locks the app to one operation until a PIN is given or the
app is closed. Whoever walks up can log under their own callsign, or only look,
and change how the operation is shown. They cannot reach the owner's other
operations, accounts or settings, and what they changed is undone when the
kiosk ends.

It is behind the `kiosk` experiment, and starts with the `KIOSK` command, or
`LOCK`. Settings has no row for it.

What it locks is the app. The device around it is held as far as each platform
lets an ordinary app hold it ([below](#keeping-the-app-on-screen)), and that
is what keeps a visitor from [closing the app](#closing-the-app) to be out of
the kiosk.

## Starting

`KIOSK` opens a dialog over whatever is on screen, where the owner picks four
things:

- **The operation.** Any that is not deleted, its own or shared with this
  device. The one created or joined last is offered first.
- **The access.** *Logger* or *Viewer*. In a shared operation this device
  cannot give away more than it was granted: at `watch`, only Viewer is
  offered. Editor is not offered at all, since a kiosk's visitor never
  changes another operator's contact (below).
- **Whether to keep the app on screen**, on unless turned off. A station that
  runs a digital mode program or radio control beside the app needs it off.
- **The PIN**, typed twice.

`KioskMode` (`app/lib/services/kiosk/kiosk_mode.dart`) holds all of it in
memory. Starting first stores what the next launch needs if the app is closed
(below), and a device that cannot store it starts no kiosk.

`KIOSK` does not start while a dialog that refuses to close is up, as during
an import. Starting takes down everything over the first route, and code whose
dialog went from under it pops whatever is on top when it ends.

## Closing the app

A kiosk ends with the app. However it was closed (quit, crashed, swept away,
the power gone, the page reloaded), the next launch opens the home view, asks
for no PIN, and has the owner's settings and operator call back.

So whoever can close the app is out of the kiosk, and so is an owner who lost
the PIN. Keeping the app on screen is what holds a visitor, as far as the
table [below](#keeping-the-app-on-screen) says. With that off, closing the app
is anyone's. Two ways are refused either way. Android's Back closes an app from
its first screen, and a visitor presses it without meaning to leave
(`KioskHome`). And the app does not close itself: the dialog that says this
version is out of date, whose button restarts the app, waits until the kiosk
ends (`StalenessService`), and `RestartService` refuses.

`StoredKiosk` keeps the settings snapshot, the operation, and what this device
alone keeps of it that a visitor can change (`OwnLocalData`: the operator call
and the time set by hand), all from before the kiosk, and nothing about the
PIN. Two steps use them:

1. `SettingsService.load` puts the settings back before anything of the launch
   reads one.
2. `KioskMode`, once there is a log to write to, puts the operator call and
   the time back, says so on the status bar if the settings did not go back,
   and forgets the kiosk.

## What holds the lock

Three layers, each enough for what it covers, so a screen that forgets to
leave something out does not open the device.

1. **The database.** `HaLoDatabase.kioskLock` answers the operation and
   whether it may be logged in, and the repositories refuse any operator's
   write the lock does not allow (`WritePolicy.forKioskContact`,
   `forKioskOperation`). It is a rule of its own beside a shared operation's
   membership ([shared-operations.md](shared-operations.md)): both have to
   allow a write.
2. **The navigator.** The kiosk's operation is the navigator's first route,
   in the home view's place, so there is nothing under it to go back to.
   `KioskRouteGuard` takes down any page pushed over it. An operation's own
   sheets and dialogs are popup routes and stay.
3. **The entry points.** Screens leave out what a visitor may not do. Where
   one cannot (a menu bar, a deep link, a dropped file, an extension's
   action), the function starts with `refusedInKiosk()`, which says "Not
   available in kiosk mode" on the status bar.

The lock is judged on what a person does. Sync, peers, lookups, following the
GPS and contacts a listener captures go on in a kiosk as they do outside one.

## Notices

The status bar shows a visitor what went wrong and what the app refused. A
notice that offers to do something (get an update, open a view) offers it to
the owner, and waits until the kiosk ends. Two kinds have a button and are
shown all the same (`StatusBarNotice.inKiosk`): an error, whose button copies
its details, and a radio that would not leave split. A viewer sees them
without their buttons. A notice kept from an earlier launch has lost its
buttons, so its kind is stored with it: an offer waits in the next kiosk too.

## Keeping the app on screen

`KioskMode` asks for the hold as the kiosk starts and lets go as it ends. A
platform that refuses is told on the status bar, since the kiosk looks the same
without the hold. Declining Android's question is not a refusal the app hears
of. `WindowChromeService.keepOnScreen` carries it to the platform's runner;
refusing to quit is in `app_exit.dart`, which says no before any of the
teardown begins.

| | What a visitor cannot do | What is left |
|---|---|---|
| macOS | Quit, close, minimize, switch app, force quit, log out, reach the Dock or the menu bar | The power button |
| Windows | Close, minimize, move the window, see the taskbar on that screen | The Windows key, Alt+Tab, Task Manager |
| Linux | Close, minimize, move the window | The window manager's own keys |
| Android | Leave the app, open another one | The unpin gesture, below |
| iOS | Nothing by itself | Everything, until the owner starts Guided Access |
| Web | Nothing | Everything |

- **macOS** (`KioskScreen.swift`) sets the system's kiosk presentation options,
  covers the screen with the window and every other screen with black. The
  options hold only while the app is the active one, so it takes the front and
  the keyboard back when something else gets them. The window sits above other
  programs' panels: a launcher such as Raycast opens from a shortcut of its
  own, which no option turns off. The system's own prompts for a password, a
  fingerprint or a permission keep the keyboard until they are done
  (`systemPrompts`). It does not use the system's full
  screen, which is a Space that a swipe leaves. If the app hangs, only the
  power button ends it: Force Quit is off too.
- **Windows and Linux** fill the monitor, above other windows. An app cannot
  take the system's own keys away; a Windows account set up as a kiosk
  (assigned access) can.
- **Android** pins the app (`KeepOnScreenChannel.kt`). The system asks whoever is there to
  agree, at the start and each time the app comes back unpinned, and lets
  anyone unpin with a gesture. On a device with a screen lock, unpinning locks
  the device, unless its App pinning setting says otherwise; so does leaving
  the kiosk with the PIN. An app that a device owner has allowlisted is locked
  with no question and no gesture.
- **iOS** lets only a supervised device's app lock itself. The dialog says how
  to start Guided Access instead.

A held window has no controls of its own: the header drops the traffic lights
or the caption buttons and the room kept for them, as it does in full screen
(`macOSWindowIsFullScreen`). Its frame is not remembered for the next launch.

## Contacts

| | Viewer | Logger |
|---|---|---|
| Log a contact | no | yes |
| Change or delete a contact of the current operator call | no | yes |
| Change or delete anyone else's contact | no | no |
| Notes and to-dos, anyone's | no | yes |
| Start, pause, end or restart the operation; breaks | no | no |

"Of the current operator call" is judged on the stored row
(`contactIsByOperatorOf`): an edit naming another operator would otherwise be
its own permission. A contact that names no operator counts as the station
call's. A note or to-do never names one, so any Logger may change it.

There are no accounts in a kiosk, so the operator call is whatever the
visitor says it is. Someone who sets another person's callsign can change
that person's contacts. The rule is there against accidents; the contacts'
history ([data-model.md](data-model.md)) is there for the rest.

Lookup All QSOs is left out of the logging settings: it writes to every
contact in the log, whoever's it is.

## The header

The view's own buttons and the way back give way to three:

- **Tools**, which holds what is left of the others: Integrations and Edit
  Layout, and Layouts where named layouts are offered. Exports are left out.
- **Reset Settings**, which asks first, then puts the settings back as they
  were when the kiosk started, a time set by hand among them. The operator
  call and the contacts stay.
- **The lock**, always the rightmost, which asks for the PIN.

While the layout is being edited, the header holds the editing controls
alone, as it does outside a kiosk.

The title opens the Operator dialog and nothing else of the setup sheet: the
operator call is the one thing about the operation a visitor may change. It
is kept on this device, not in the shared record. A viewer's title opens
nothing.

## Commands

A command runs in a kiosk only when its extension opted in as it registered
it (`kiosk: true`, API 36;
[commands.md](../extensions/commands.md#in-kiosk-mode)). The extension kernel
holds the gate, so a command that has not opted in is neither listed nor
executed, wherever it was typed. The app refuses, whichever command carries
it, an action that leaves the operation or changes the app.

The app's own commands that opt in: `OPER`, `THEME`, the spotting ones
(`SPOT`, `SPOTLAST`, `RESPOT`, `KI2D:SPOT`), `FIND`, band, mode, frequency
and time, the radio and keyer ones, `NOTE` and `TODO`. `SOLAR` and `WEATHER`
do not.

A Viewer's kiosk runs `FIND` and `THEME` alone, which look or change how the
screen looks. The app names those two itself (`_viewerCommands`): opting in
says a stranger may run a command, not that it leaves the log and the radio
alone. No hook is asked to `execute` there.

The command dialog offers no other operation and no other view.

## What a viewer cannot move

A viewer looks at the station and leaves it alone: nothing on the screen or
the keyboard tunes the radio, keys it, or commands another device. The
logging fields are off there as they are for any device that may not log, but
a tapped spot, the VFO keys, the message keys, a scope's dial and an
extension's pane all reach the radio without them.

`RadioService.viewOnly` is the one switch, asked where those paths meet:

| Where | What it holds back |
|---|---|
| `RadioService.setVfo` | Frequency, mode, split and power, whoever asks |
| `CatService.changeNodeRitXit` | RIT and XIT, from the keys, the Radio pane or a MIDI knob |
| `RadioKeyer` | CW, voice messages, PTT, keyboard mode and the keyer's speed. `cannotTransmit` says why, which the keyer area and the message keys show |
| `PanelRadioService`, `RadioHostCalls` | An extension's commands to a radio, an antenna switch, a rotator or an amplifier, and its raw ones |
| `ProtocolHostCalls` | A message an extension sends another program that tunes it, answers a station or turns a rotator (`NetworkProtocol.commands`) |
| `CatRotatorSource` | Turning a rotator from the map, and connecting one |
| The Radio pane's power button | Connecting and disconnecting a radio |
| `CatMidiStation.setPower` | A MIDI knob on Radio B's power, which does not go through `setVfo` |

What goes on is what nobody at this screen asked for: the radio's own reports
and its knob, a program on the CAT server, another device this one offers its
radio to. The callers that carry those say so (`elsewhere`), or reach the
keyer below `RadioKeyer`. A stop is never held back, and neither is the scope:
its span and levels are how it is looked at.

An extension's own connections, a WebSocket or a web request, are not held:
the app cannot tell a command in one from a question. The owner chooses which
extensions are on.

A MIDI controller counts as the screen for tuning and keying. Its other
controls, such as the volume and the filter, still work.

## Panes

A visitor can arrange, resize, open and close panes, change a pane's own
settings, and add panes from what is installed and enabled. Installing or
enabling an extension is not offered. Neither are two panes that would be a
way out: Website, which opens any address, and Remote Screen, which shows
another device. One already in the layout keeps working and stays on what the
owner chose: its settings offer no other address and no other screen.

A pane that picks a piece of equipment, as Radio does, picks from what the
station has. "Add New…" is left out of its list, and so is the CAT server
from the Radio pane's settings. A password or a key in a pane's settings is
left out too: it is kept in the keychain, which no reset puts back.

Links out of the app, sharing, saving and opening files are refused. The panes
that hold a web page are held to it, since one link off it is a browser signed
in to the owner's accounts:

- **Website** stays on the site the owner chose: the host of its address, the
  one that address leads to, and any host under them. That is judged from when
  the first page comes up, before it has finished loading, because on Windows a
  press cannot be told from a redirect. So a page that sends itself to another
  site by script stays where it is. A frame within a page loads what the page
  asks. On the web the pane is a frame the app cannot hold.
- **Map** loads its own page and nothing else, in a kiosk or out of one. The
  links in its credits open in the browser, so in a kiosk they are refused.

## The keyers

The keyer area works as it does outside a kiosk, and its button opens CW
Messages or Voice Messages with less in them:

| A visitor may | A visitor may not |
|---|---|
| Send messages, set the speed and the repeat | Choose what keys CW or plays voice messages |
| Pick a message set, edit a message's text and label | Rename, delete, import or export a set |
| Listen to a recording | Record, or open the folder of recordings |
| | Change the sound devices and delays |
| | Rename a message on a radio that keeps the names itself |

The line is what a reset puts back. Message sets are settings, and it does.
Recordings are files, or memories in the radio. The station's equipment is a
preference `CatService` reads once and keeps writing to (the last frequency,
the keyer speed), so it is left out of the snapshot below.

What is set on the radio itself stays as the last visitor left it: the
frequency, the mode, the power, the CW speed, and the antenna `ANT` picks.

## Integrations

Only claiming and discarding captured contacts is left. Which integrations
are on, their settings and the ADIF import are not, nor in the settings of a
pane whose extension puts its integration there. A viewer has no
Integrations panel, since claiming a contact adds it to the log.

## The settings

As the kiosk starts, `KioskSettingsSnapshot` copies every setting a visitor
can reach. Resetting and leaving both put them back, and with them the time
set by hand, which the operation keeps; leaving also puts back the operator
call. Something that will not go back is told on the status bar
and keeps nobody in: the right PIN always unlocks.

The snapshot is an **allowlist** of preference keys. What it does not name is
left as it stands, because the device moves some of it by itself meanwhile
(sync's place in the log, the installed extensions, the radio's last
frequency) and winding that back would do damage. So a new setting a visitor
can change has to be added to the list, and one only the owner can change
does not.

An extension changing a setting in a kiosk (a pane's option, `THEME`) writes
one of these, so it is undone with the rest.

Three settings need more than their preference put back:

- **Which senders' contacts are added as they arrive.** The device moves each
  one's time forward with every contact, and a sender with none for six hours
  is switched off. The switches go back; the times stay. One a visitor stopped
  has no time to keep, and comes back as idle as it was when the kiosk started,
  so a long day does not leave it off. After the app was closed nothing says
  how long the kiosk ran, and it comes back at the time it had
  (`catchUpInboundAdding`).
- **Enter Sends Messages, and Run or S&P.** The logging panel follows a copy
  `CatService` makes once, so that copy is read again (`reloadEnterSends`).
- **How weak a signal the decoders read.** `ModemService` reads each level once
  and sets it on the decoders that are open, so both are done again
  (`reloadMinSnrs`).

Anything else that keeps its own copy of a setting has to be refreshed in
the same place, `_afterKioskRestore`.

## The PIN

Four digits or more, digits only, so any number pad can type it. It is held in
memory and never stored: the kiosk ends with the app, so no launch needs it.

Four wrong tries cost nothing. The fifth waits 30 seconds, and each one after
doubles that, up to 15 minutes. The wait is timed by a stopwatch and never by
the device's clock, which whoever is at the device may be able to move.

An owner who lost it closes the app. Where the app is held on screen, that
takes the way out the platform leaves: on a Mac, the power button.
