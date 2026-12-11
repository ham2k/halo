// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// `host.theme.get` is how a hook that is not a panel draws in the app's
// colors: it answers the theme the app is in, in the mode it is in, in the
// names and notation a panel's environment uses. Asked of the services as the
// app wires them, since an answer from an unwired service is the built-in
// light theme whatever the operator picked.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;

import '../support/halo_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test("answers the app's theme in the mode it is in, every color by name", () async {
    final services = (await makeHaLoServices()).services;
    Future<Map<String, dynamic>> theme() async => (await services.extensions.debugHandleHostCall('themeGet', {}) as Map).cast<String, dynamic>();

    await services.settings.setThemeMode(ThemeMode.dark);
    final dark = await theme();
    expect((dark['key'], dark['brightness']), (ham2kThemeKey, 'dark'));
    expect(dark['colors'], extensionColors(HaloTokens.dark.resolved));

    await services.settings.setThemeMode(ThemeMode.light);
    final light = await theme();
    expect(light['brightness'], 'light');
    expect(light['colors'], extensionColors(HaloTokens.light.resolved));
    expect(light['colors']['surface'], isNot(dark['colors']['surface']));
  });
}
