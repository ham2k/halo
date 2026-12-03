// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The experiments catalog's contract: experiments.yaml parses into
// definitions with sane defaults; a malformed entry is skipped without
// taking down the catalog (the file is hand-edited); and EXP-command token
// resolution matches keys and aliases case-insensitively — command input
// arrives uppercased by the call field, while the yaml is naturally
// lowercase, so a case-sensitive match would break every EXP invocation.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/config/experiments.dart';

void main() {
  test('the SHIPPED catalog parses and keeps Remote Screens private', () {
    // The real file, not a fixture: a hand-edit that breaks parsing should
    // fail here, not silently empty the Experiments list.
    final definitions = parseExperimentsYaml(File('experiments.yaml').readAsStringSync());
    expect(definitions, isNotEmpty);
    // Remote Screens is not ready for the list: reachable by EXP only.
    expect(findExperiment(definitions, 'REMOTE')?.private, isTrue);
    // A `default:` that is not a bool (`yes`, `on`) drops the whole entry,
    // and with it the native map and the switch that turns it off.
    expect(findExperiment(definitions, 'nativemap')?.onByDefault, isTrue);
  });

  test('parses full and minimal entries with defaults', () {
    final definitions = parseExperimentsYaml('''
experiments:
  - key: layouts
    name: Customizable Layouts
    description: Drag panes around.
    aliases: [layout, dock]
    private: false
    default: true
  - key: bare
''');
    expect(definitions, hasLength(2));
    final layouts = definitions[0];
    expect(layouts.key, 'layouts');
    expect(layouts.name, 'Customizable Layouts');
    expect(layouts.description, 'Drag panes around.');
    expect(layouts.aliases, ['layout', 'dock']);
    expect(layouts.private, isFalse);
    expect(layouts.onByDefault, isTrue);
    final bare = definitions[1];
    expect(bare.name, 'bare', reason: 'name falls back to the key');
    expect(bare.description, isNull);
    expect(bare.aliases, isEmpty);
    expect(bare.private, isFalse);
    expect(bare.onByDefault, isFalse, reason: 'an experiment is off until something turns it on');
  });

  test('every experiment that is on by default is listed in the SHIPPED catalog', () {
    // A private one hides its switch from the Experiments screen, so an
    // operator who never typed EXP has no way to turn it off.
    final definitions = parseExperimentsYaml(File('experiments.yaml').readAsStringSync());
    for (final definition in definitions.where((d) => d.onByDefault)) {
      expect(definition.private, isFalse, reason: '${definition.key} is on by default');
    }
  });

  test('skips malformed entries without losing the rest', () {
    final definitions = parseExperimentsYaml('''
experiments:
  - key: good
  - name: no key here
  - just a string
  - key: also-good
    aliases: not-a-list
''');
    // `aliases: not-a-list` fails that entry's cast; `- just a string` and
    // the keyless map are skipped — only clean entries survive.
    expect([for (final d in definitions) d.key], ['good']);
  });

  test('empty, non-map, or syntactically broken documents parse to an empty catalog', () {
    expect(parseExperimentsYaml('experiments: []'), isEmpty);
    expect(parseExperimentsYaml(''), isEmpty);
    expect(parseExperimentsYaml('- a\n- b'), isEmpty);
    // A whole-file syntax error must not throw: loadExperiments caches its
    // future, so a thrown parse would poison the session.
    expect(parseExperimentsYaml('experiments:\n  - key: x\n "broken'), isEmpty);
  });

  test('findExperiment matches key and aliases case-insensitively', () {
    final definitions = parseExperimentsYaml('''
experiments:
  - key: layouts
    aliases: [layout, dock]
''');
    // The call field uppercases command input; yaml is lowercase.
    expect(findExperiment(definitions, 'LAYOUTS')?.key, 'layouts');
    expect(findExperiment(definitions, 'DOCK')?.key, 'layouts');
    expect(findExperiment(definitions, 'layout')?.key, 'layouts');
    expect(findExperiment(definitions, 'nope'), isNull);
    expect(findExperiment(definitions, ''), isNull);
  });
}
