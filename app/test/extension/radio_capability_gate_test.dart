// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The radio host calls are manifest capabilities (`requiresRadioRead`,
// `requiresRadioWrite`, `requiresRadioRaw`). Ungated, any installed bundle
// could retune the rig, drop the CAT link or key the transmitter from any
// hook, with nothing in its manifest saying so.
//
// Driven through the REAL kernel with hand-written probe bundles, because the
// gate has two halves and either alone is worthless: the host checks a key, and
// the kernel is what makes that key the caller's own rather than an argument.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/panel_radio_service.dart';

import '../support/shipped_extensions.dart';

String probe(String key) =>
    '''
  globalThis.__halo.defineExtension({
    key: '$key',
    name: '$key probe',
    version: '0.0.1',
    onActivation({ registerHook, hostCall }) {
      registerHook('bench', {
        key: '$key',
        hook: {
          call: async (args) => await hostCall(args.method, args.params ?? {}),
        },
      });
    },
  });
''';

class FakeRadio extends Fake implements PanelRadioService {
  final commands = <String>[];
  final connected = <Object?>[];
  @override
  bool get viewOnly => false;
  @override
  List<Map<String, dynamic>> list() => [
    {'id': 'a'},
    {'id': 'split', 'opStyle': 'split'},
  ];
  @override
  Map<String, dynamic> read([String? selection]) => {'id': selection ?? 'a'};
  @override
  Map<String, dynamic> readFor(String? id, {String? scope}) => {...read(id), 'scope': ?scope, if (id == 'split') 'opStyle': 'split'};
  @override
  Map<String, dynamic> setConnection(Map<String, dynamic> args) {
    commands.add('connection');
    connected.add((args['id'], args['selection']));
    return {'accepted': true, 'state': null};
  }

  @override
  Future<Map<String, dynamic>> set(Map<String, dynamic> args, {bool listen = false}) async {
    commands.add('set');
    return {'accepted': true, 'state': null};
  }

  @override
  Map<String, dynamic> sendCw(Map<String, dynamic> args) {
    commands.add('cw');
    return {'accepted': true, 'state': null};
  }

  @override
  Map<String, dynamic> playVoice(Map<String, dynamic> args) {
    commands.add('voice');
    return {'accepted': true, 'state': null};
  }

  @override
  Map<String, dynamic> setPtt(Map<String, dynamic> args) {
    commands.add('ptt');
    return {'accepted': true, 'state': null};
  }

  @override
  Map<String, dynamic> stopTransmit(Map<String, dynamic> args) {
    commands.add('stop');
    return {'accepted': true, 'state': null};
  }

  @override
  Map<String, dynamic> setSpectrum(Map<String, dynamic> args) {
    commands.add('spectrum');
    return {'accepted': true, 'state': null};
  }

  @override
  Future<Map<String, dynamic>> sendRaw(Map<String, dynamic> args) async {
    commands.add('raw');
    return {'accepted': true, 'state': null};
  }
}

({String source, ExtensionInfo info}) bundle(String key, {bool read = false, bool write = false, bool raw = false, int? api}) => (
  source: probe(key),
  info: ExtensionInfo(
    key: key,
    file: '$key.js',
    source: ExtensionSource.dev,
    core: api == null,
    api: api,
    name: key,
    requiresRadioRead: read,
    requiresRadioWrite: write,
    requiresRadioRaw: raw,
  ),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ExtensionService extensions;
  late List<String> commands;

  setUp(() async {
    final radio = FakeRadio();
    commands = radio.commands;
    extensions = ExtensionService()..radioCalls.radio = radio;
    prepareExtensionServiceForTest(extensions);
    await extensions.setDevBundles({
      'reader': bundle('reader', read: true),
      'writer': bundle('writer', write: true),
      'tinkerer': bundle('tinkerer', raw: true),
      'plain': bundle('plain'),
      'reader33': bundle('reader33', read: true, api: 33),
      'reader34': bundle('reader34', read: true, api: 34),
      // A separately installed bundle NAMED like a sub-extension of `writer`.
      'writer-themes': bundle('writer-themes'),
    });
  });

  Future<dynamic> call(String who, String method, [Map<String, dynamic> params = const {}]) =>
      extensions.host!.invokeHook('bench', key: who, method: 'call', args: {'method': method, 'params': params}, timeout: const Duration(seconds: 10));

  // Every call that commands a radio, with arguments it would accept. The
  // keying calls are here because they put the transmitter on the air.
  const writes = <String, Map<String, dynamic>>{
    'setRadio': {'id': 'a', 'frequencyHz': 7000000},
    'tuneRadio': {'id': 'a', 'frequencyHz': 7000000},
    'setRadioConnection': {'id': 'a', 'connected': false},
    'setRadioSpectrum': {'id': 'a', 'spanHz': 50000},
    'sendRadioCw': {'id': 'a', 'text': 'CQ'},
    'playRadioVoice': {'id': 'a', 'memory': 1},
    'setRadioPtt': {'id': 'a', 'on': true},
    'stopRadioTransmit': {'id': 'a'},
  };

  // Any command at all, the transmitter's included: a grant of its own,
  // stronger than write's, since nothing about it is checked.
  const raw = {'id': 'a', 'text': 'TX1;'};

  Matcher blockedFor(String capability) => throwsA(isA<ExtensionHostException>().having((e) => e.toString(), 'message', contains(capability)));

  // The station's switches and rotators come under the same grants, through
  // the same kernel stamp: reading them is the radio's read, moving one its
  // write.
  // An extension built before API 34 knows `run` and `normal` alone: told `split`, one that lays
  // out a run unless it hears `normal` would put a split contact's exchange the run's way round.
  test("readRadio and listRadios tell an extension built before API 34 a split set's style as normal", () async {
    expect((await call('reader34', 'readRadio', {'id': 'split'}) as Map)['opStyle'], 'split');
    expect((await call('reader33', 'readRadio', {'id': 'split'}) as Map)['opStyle'], 'normal');
    List<Object?> styles(Object? radios) => [for (final radio in radios! as List) (radio as Map)['opStyle']];
    expect(styles(await call('reader34', 'listRadios')), [null, 'split']);
    expect(styles(await call('reader33', 'listRadios')), [null, 'normal']);
  });

  test('antenna switches and rotators are read under radio read and moved only under radio write', () async {
    await expectLater(call('plain', 'listEquipment'), blockedFor('requiresRadioRead'));
    expect(await call('reader', 'listEquipment'), isEmpty, reason: 'no equipment service behind it here');
    for (final method in ['setAntenna', 'setRotator', 'stopRotator', 'setEquipmentConnection']) {
      await expectLater(call('reader', method, {'id': 'r'}), blockedFor('requiresRadioWrite'));
      expect(await call('writer', method, {'id': 'r'}), containsPair('reason', 'disconnected'), reason: method);
    }
  });

  test('an extension that declares nothing can neither read nor command a radio', () async {
    await expectLater(call('plain', 'listRadios'), blockedFor('requiresRadioRead'));
    await expectLater(call('plain', 'readRadio'), blockedFor('requiresRadioRead'));
    for (final MapEntry(key: method, value: params) in writes.entries) {
      await expectLater(call('plain', method, params), blockedFor('requiresRadioWrite'));
    }
    await expectLater(call('plain', 'sendRadioRaw', raw), blockedFor('requiresRadioRaw'));
    expect(commands, isEmpty);
  }, timeout: const Timeout(Duration(seconds: 60)));

  // Dropped on the way, a pane drawing its radio through an SDR would read the radio's own scope:
  // levels and spans of a scope it does not draw.
  test("a read names the scope it is drawn through", () async {
    expect((await call('reader', 'readRadio', {'id': 'b', 'scope': 'sdr-1'}) as Map)['scope'], 'sdr-1');
  }, timeout: const Timeout(Duration(seconds: 60)));

  // A logical address resolved anywhere past the host would reach the radio it named when the
  // extension asked, or, unresolved, a device the call does not know; one naming nothing here
  // must not fall through to whatever answers an id the radio service does not recognize.
  test('a logical address reaches the radio it names now, and one naming nothing reaches none', () async {
    final radio = extensions.radioCalls.radio! as FakeRadio;
    final asked = <(String, String?)>[];
    extensions.radioCalls.resolve = (address, {category}) {
      asked.add((address, category));
      return switch (address) {
        'tag:left' || 'set:A' => 'a',
        'set:B' => 'b',
        _ when address.contains(':') || address.contains('#') => null,
        _ => address,
      };
    };
    expect((await call('reader', 'readRadio', {'id': 'tag:left'}) as Map)['id'], 'a');
    expect((await call('reader', 'readRadio', {'id': 'rotator#9'}) as Map)['id'], '');
    expect((await call('reader', 'readRadio', {'id': 'b', 'scope': 'tag:nothing'}) as Map)['scope'], '');
    // The letters stay a set's, as reads have always taken them.
    expect((await call('reader', 'readRadio', {'id': 'B'}) as Map)['id'], 'B');
    // A command by role goes to the radio the role names, not the logging radio its id would then
    // fail to match; a selection by role is that radio too.
    await call('writer', 'setRadioConnection', {'id': 'set:B', 'connected': true});
    await call('writer', 'setRadioConnection', {'id': 'b', 'selection': 'set:B', 'connected': true});
    await call('writer', 'setRadioConnection', {'id': 'tag:gone', 'connected': true});
    expect(radio.connected, [('b', 'b'), ('b', 'b'), ('', '')]);
    // Each asks for the kind it takes: a tag on a radio and its rotator turns the rotator.
    asked.clear();
    await call('writer', 'setRotator', {'id': 'tag:tower', 'azimuth': 90});
    await call('reader', 'readRadio', {'id': 'tag:left', 'scope': 'tag:sdr'});
    expect(asked, [('tag:tower', 'rotator'), ('tag:left', 'transceiver'), ('tag:sdr', 'sdr')]);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('read does not grant write', () async {
    expect(await call('reader', 'listRadios'), hasLength(2));
    expect((await call('reader', 'readRadio', {'id': 'b'}) as Map)['id'], 'b');
    // A scope setting moves nothing on the air, but it is still the radio's
    // state another program shares — a reader must not change it, any more
    // than it may key the transmitter.
    for (final MapEntry(key: method, value: params) in writes.entries) {
      await expectLater(call('reader', method, params), blockedFor('requiresRadioWrite'));
    }
    expect(commands, isEmpty);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('write grants both: a command answers with the state a read would', () async {
    for (final MapEntry(key: method, value: params) in writes.entries) {
      expect((await call('writer', method, params) as Map)['accepted'], true, reason: method);
    }
    expect(await call('writer', 'listRadios'), hasLength(2));
    // `tuneRadio` is the API 6 name for `setRadio`, still answered for the
    // bundles built against it.
    expect(commands, ['set', 'set', 'connection', 'spectrum', 'cw', 'voice', 'ptt', 'stop']);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('write does not grant raw: the operator agreed to the commands the app checks, not to any', () async {
    await expectLater(call('writer', 'sendRadioRaw', raw), blockedFor('requiresRadioRaw'));
    await expectLater(call('reader', 'sendRadioRaw', raw), blockedFor('requiresRadioRaw'));
    expect(commands, isEmpty);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('raw grants all three: anything setRadio does, a raw command can', () async {
    expect((await call('tinkerer', 'sendRadioRaw', raw) as Map)['accepted'], true);
    for (final MapEntry(key: method, value: params) in writes.entries) {
      expect((await call('tinkerer', method, params) as Map)['accepted'], true, reason: method);
    }
    expect(await call('tinkerer', 'listRadios'), hasLength(2));
    expect(commands, ['raw', 'set', 'set', 'connection', 'spectrum', 'cw', 'voice', 'ptt', 'stop']);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('naming a capable extension in the call does not borrow its capability', () async {
    // The kernel stamps the caller's own key over whatever the params carry.
    // If the radio calls were missing from its identity list, this argument
    // would arrive at the host as-is — and be believed.
    for (final MapEntry(key: method, value: params) in writes.entries) {
      await expectLater(call('plain', method, {...params, 'extensionKey': 'writer'}), blockedFor('requiresRadioWrite'));
    }
    await expectLater(call('plain', 'sendRadioRaw', {...raw, 'extensionKey': 'tinkerer'}), blockedFor('requiresRadioRaw'));
    expect(commands, isEmpty);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('a bundle named like a capable one\'s sub-extension does not inherit its capability', () async {
    // Sub-extensions share their bundle's grant (`pota-all-parks` from `pota`),
    // and a bare prefix test is how: but `writer-themes` is a bundle of its
    // own, whose consent screen claimed nothing. Matched by prefix it would
    // retune the rig on `writer`'s say-so.
    await expectLater(call('writer-themes', 'tuneRadio', {'id': 'a', 'frequencyHz': 7000000}), blockedFor('requiresRadioWrite'));
    await expectLater(call('writer-themes', 'listRadios'), blockedFor('requiresRadioRead'));
    expect(commands, isEmpty);
  }, timeout: const Timeout(Duration(seconds: 60)));
}
