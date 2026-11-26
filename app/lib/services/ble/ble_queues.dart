// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:universal_ble/universal_ble.dart';

/// Sets how `universal_ble` orders its commands, before anything issues one.
///
/// Central commands run through one queue for every device, so peer sync and
/// a BLE CAT gateway connected together never overlap on the radio stack.
/// Peripheral commands (peer sync's notifications to its subscribers) run
/// unqueued. The package's own default, `QueueType.auto`, runs central
/// commands in parallel on Apple platforms and Windows; nothing here has
/// been verified that way.
void configureBleQueues() {
  UniversalBle.queueType = QueueType.global;
  UniversalBlePeripheral.queueType = QueueType.none;
}
