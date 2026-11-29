// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:halo_mcp/halo_mcp.dart';
import 'package:test/test.dart';

void main() {
  group('the Linux config folder', () {
    // A relative value honoured as-is moves the kept tokens with the working
    // directory: an agent app started from another folder finds none, mints
    // a new one, and the operator is asked to allow it all over again.
    test('a relative or empty XDG_CONFIG_HOME falls back to ~/.config', () {
      for (final value in ['', 'relative/dir']) {
        expect(xdgConfigHome({'XDG_CONFIG_HOME': value, 'HOME': '/home/op'}), '/home/op/.config', reason: 'XDG_CONFIG_HOME=$value');
      }
    });

    test('an absolute XDG_CONFIG_HOME wins over the home directory', () {
      expect(xdgConfigHome({'XDG_CONFIG_HOME': '/xdg/config', 'HOME': '/home/op'}), '/xdg/config');
    });
  });
}
