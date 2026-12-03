# Vendored `universal_ble` 3.4.2

A copy of `universal_ble` 3.4.2 from pub.dev, minus `example/`, `test/`,
`windows/test/`, `hil/`, `skills/` and its `AGENTS.md`, carrying four patches
to its Windows code. `app/pubspec.yaml` and `app_dist/pubspec.yaml` both point
`universal_ble` at this directory.

None of the four is in upstream 3.4.2. `app/test/platform/ble_plugin_overrides_test.dart`
asserts each is present: nothing in `./scripts/test.sh` compiles C++ or
configures CMake, so those assertions are the only part of this patch a Dart
test can see.

## The peripheral service map is written under its lock

`PeripheralAddServiceAsync` in `windows/src/universal_ble_plugin.cpp` inserts
the new service provider into `peripheral_service_provider_map_` after its
`co_await`s, on a thread-pool thread. Every other access to the map holds
`peripheral_mutex_`, including the provider's status and subscription
handlers, which run on WinRT's threads and walk the map. Upstream's insert
takes no lock, so a late event from a provider being replaced can walk the map
while it is being written. Peer sync reaches this path on Windows: it runs
`clearServices` → `addService` → `startAdvertising` every time it starts
advertising.

## Coroutines take their strings by value

`PairAsync`, `CustomPairAsync`, `IsPairedAsync` and `DiscoverServicesAsync`
are started from platform-channel handlers, which return at the coroutine's
first suspension and free the message their strings live in. Upstream takes
`device_id` as `const std::string &`; the first three read it again after a
`co_await` (in an error message, and in the pairing report's lambda), which
reads freed memory. `DiscoverServicesAsync` reads it only before its first
await, so it is safe as written, and by value here so that no edit to it can
make it unsafe. HaLo calls none of the pairing APIs today; the fix costs a
string copy.

## A notify can target one central

`UpdateCharacteristic` refuses a `device_id` upstream ("Windows does not
support targeting a specific device"), although WinRT has a
`NotifyValueAsync` overload that takes one `GattSubscribedClient`. Peer sync
notifies each central by its id, so wherever Windows is the peripheral the
link dies at its first frame. With a `device_id`, `NotifySubscribedClient`
finds that client among the characteristic's subscribed clients and notifies
it alone, replying once the notification is delivered or has failed, as
3.4.2 does for the broadcast. A central that is not subscribed is refused as
`not-found`; it is never notified through the broadcast, which would hand one
central's stream to every other.

## Release PDBs

`windows/CMakeLists.txt` adds `/Zi` (compile) and `/DEBUG` (link) for Release.
Both are needed: MSVC emits the linked PDB only when the linker gets `/DEBUG`,
and `/Zi` alone leaves compiler-side PDBs the release pipeline's symbol upload
never finds. It changes no compiled code, though a `/DEBUG` link keeps
unreferenced functions in the DLL instead of dropping them.

`app/windows/CMakeLists.txt` applies the same two flags to every generated
plugin, so these lines are redundant for the app build. They are kept because
they belong to the package: nothing guarantees the app-level loop outlives
this directory.

## Upstream now covers what earlier copies patched

The 2.1.1 copy carried a teardown gate and an atomic `hwnd_` in
`ui_thread_handler.hpp`, a destructor that stopped callbacks before tearing
down, by-value `.Completed` captures, device-map cleanups posted to the UI
thread, and no `InitializeAsync` guard. 3.4.2 has all of it, some by other
means: the destructor closes callback trackers and drains them before
resetting state; the connected-device map is guarded by
`connected_devices_mutex_` rather than kept to the UI thread; and
`InitializeAsync` catches its failures, logs them and reports `kUnsupported`.
Take upstream's versions of those on a re-vendor.

## Known, not patched

- **A failed Bluetooth initialisation is permanent.** A transient failure in
  `InitializeAsync` (the radio service not up yet, or no radio enumerated yet)
  reports `kUnsupported`, and nothing retries until the app restarts. The
  plugin logs it only through its own logger, which is off unless an app turns
  it on: peer sync shows "No Bluetooth radio" and the CAT row "This device has
  no Bluetooth LE." for the rest of the session.
- **Teardown pumps messages.** The destructor's callback drain dispatches
  window messages while a lease is held, for up to the length of a pending
  connect. Platform-channel calls that arrive meanwhile are not answered.
- **`old_radio_state_`** is written from both the UI thread and WinRT's
  threads. The worst case is a duplicate or missed availability event.

## Re-vendoring

Copy the new package over this directory, leaving out the paths listed at the
top, then re-apply, checking upstream first for each:

1. **The lock around the insert** in `PeripheralAddServiceAsync`. Check that
   every other access to `peripheral_service_provider_map_` still holds
   `peripheral_mutex_`.
2. **By-value `std::string` parameters** on every `fire_and_forget` coroutine,
   in the header and the definitions.
3. **The two Release-PDB lines** in `windows/CMakeLists.txt`.
4. **The targeted notify**: `NotifySubscribedClient` (declared in the header)
   and the `device_id` branch that calls it at the top of
   `UpdateCharacteristic`, in place of upstream's refusal.

Then run the guard test above, and update this file.
