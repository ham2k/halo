// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A browser tells a page nothing dependable about the machine's memory or
// disk, so the web build reports none of it.

import 'system_resources.dart';

Future<SystemResources> readSystemResources(String? databasePath) async => const SystemResources();
