// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:halo_extension_host/halo_extension_host.dart';

import '../cat/equipment.dart' show kCategoryAmplifier, kCategoryAntennaSwitch, kCategoryRotator, kCategorySdr, kCategoryTransceiver;
import '../cat/station_positions.dart' show kSetA, kSetB;
import 'extension_info.dart';
import 'modem_host_calls.dart';
import '../panel_equipment_service.dart';
import '../panel_radio_service.dart';

/// The radio host calls and the manifest capabilities that gate them:
/// `requiresRadioRead` for `listRadios`/`readRadio` and the station's antenna
/// switches, rotators and amplifiers (`listEquipment`), `requiresRadioWrite`
/// for everything that commands one — settings, connection, scope, keying (CW,
/// voice memories, PTT), an antenna selected, a rotator turned, an amplifier's
/// key or power, any of them connected — and `requiresRadioRaw` for `sendRadioRaw`, any
/// command in the radio's own protocol, which implies both. Without the gate
/// any installed bundle could retune the rig, drop the CAT link or key the
/// transmitter from any hook, with nothing in its manifest saying so.
///
/// `host.modems` is a read too: the app's own decoders on a radio's receive
/// audio hear what the radio hears ([ModemHostCalls]).
///
/// `tuneRadio` is `setRadio`'s name through extension API 6, still answered
/// for bundles built against it.
///
/// `params['extensionKey']` is the caller's identity only because the kernel
/// stamps it (kernel.ts `IDENTITY_HOST_METHODS`); a method missing from that
/// list arrives carrying whatever the extension chose to write there.
class RadioHostCalls {
  static const _reads = {'listRadios', 'readRadio', 'listEquipment'};
  static const _writes = {
    'setRadio',
    'tuneRadio',
    'setRadioConnection',
    'setRadioSpectrum',
    'sendRadioCw',
    'playRadioVoice',
    'setRadioPtt',
    'stopRadioTransmit',
    'modemTransmit',
    'modemStop',
    'setAntenna',
    'setRotator',
    'stopRotator',
    'setEquipmentConnection',
    'setAmplifier',
    'showRadioSettings',
  };

  static const _raw = 'sendRadioRaw';

  /// The commands that still go where whoever is at this device may only look
  /// (`RadioService.viewOnly`): the scope, which is how a pane is looked at,
  /// and every stop. `setRadioPtt` is among them for its release;
  /// [PanelRadioService] refuses the key.
  static const _viewerMay = {'setRadioSpectrum', 'setRadioPtt', 'stopRadioTransmit', 'modemStop', 'stopRotator'};

  static bool handles(String method) => _reads.contains(method) || _writes.contains(method) || method == _raw || ModemHostCalls.handles(method);

  /// `host.modems`, under [canRead]'s grant.
  late final modems = ModemHostCalls(bundleOf: (extensionKey) => _read.ownerOf(extensionKey) ?? extensionKey);

  /// Null on a host with no CAT service behind it: reads answer empty and
  /// commands are refused as `disconnected`.
  PanelRadioService? radio;

  /// The antenna switches and rotators; null on a host with no CAT service,
  /// answered as for [radio].
  PanelEquipmentService? equipment;

  /// The one entry a logical address names, the first of [category] where it names several
  /// (`CatService.resolveAddress`); null on a host with no CAT service, which takes every id as it
  /// is.
  String? Function(String address, {String? category})? resolve;

  /// What each equipment command's `id` names; a radio call's is a radio, and a connection any.
  static const _equipmentKinds = {
    'setAntenna': kCategoryAntennaSwitch,
    'setRotator': kCategoryRotator,
    'stopRotator': kCategoryRotator,
    'setAmplifier': kCategoryAmplifier,
    'setEquipmentConnection': null,
  };

  /// The first extension API whose `readRadio` answers `opStyle: 'split'`; an
  /// extension built for an older one, which knows `run` and `normal` alone,
  /// is answered `normal`, the side of the pileup a split contact is on.
  static const splitStyleApi = 34;

  /// Each loaded extension's API level, by key ([allow]).
  Map<String, int> _apis = const {};

  CapabilityGrant _read = const CapabilityGrant();
  CapabilityGrant _write = const CapabilityGrant();
  CapabilityGrant _rawGrant = const CapabilityGrant();

  /// Resolved once per runtime start, like the location allowlist. A write
  /// key is in both sets: a command answers with the radio's state. A raw
  /// key is in all three: anything `setRadio` does, a raw command can.
  void allow(Iterable<ExtensionInfo> loaded) {
    bool raw(ExtensionInfo info) => info.requiresRadioRaw;
    bool write(ExtensionInfo info) => raw(info) || info.requiresRadioWrite;
    _read = CapabilityGrant.among(loaded, (info) => write(info) || info.requiresRadioRead);
    _write = CapabilityGrant.among(loaded, write);
    _rawGrant = CapabilityGrant.among(loaded, raw);
    _apis = {for (final info in loaded) info.key: ?info.runtimeApi};
    modems.closeAll();
  }

  /// Whether [extensionKey] may read the radio — and so be shown its
  /// spectrum, which the host draws for it without the data crossing.
  bool canRead(String? extensionKey) => _read.allows(extensionKey);

  /// Whether [extensionKey] may command the radio — and so have a scene's
  /// spectrum move the radio's scope to follow the VFO.
  bool canWrite(String? extensionKey) => _write.allows(extensionKey);

  Future<dynamic> handle(String method, Map<String, dynamic> params) async {
    final extensionKey = params['extensionKey'] as String?;
    final (grant, name) = method == _raw
        ? (_rawGrant, 'requiresRadioRaw')
        : _writes.contains(method)
        ? (_write, 'requiresRadioWrite')
        : (_read, 'requiresRadioRead');
    if (!grant.allows(extensionKey)) {
      throw ExtensionHostException("$method blocked: extension '${extensionKey ?? 'unknown'}' does not declare $name");
    }
    const unavailable = {'accepted': false, 'reason': 'disconnected', 'state': null};
    if ((method == _raw || _writes.contains(method)) && !_viewerMay.contains(method) && (radio?.viewOnly ?? false)) {
      // A modem's `transmit` answers in a shape of its own: read as one, the other says the message went out.
      return method == 'modemTransmit' ? const {'sent': false, 'problem': 'refused'} : unavailable;
    }
    if (ModemHostCalls.handles(method)) return modems.handle(method, method == 'modemOpen' || method == 'modemKindFor' ? _modemRadio(method, params) : params);
    final args = _physical(method, params);
    return switch (method) {
      'listRadios' => [for (final answer in radio?.list() ?? const <Map<String, dynamic>>[]) _forApi(extensionKey, answer)],
      'listEquipment' => equipment?.list() ?? [],
      'setAntenna' => equipment?.setAntenna(args) ?? unavailable,
      'setRotator' => equipment?.setRotator(args) ?? unavailable,
      'stopRotator' => equipment?.stopRotator(args) ?? unavailable,
      'setEquipmentConnection' => equipment?.setConnection(args) ?? unavailable,
      'setAmplifier' => equipment?.setAmplifier(args) ?? unavailable,
      'readRadio' => _forApi(
        extensionKey,
        radio?.readFor(
          args['id'] as String?,
          // Anything but an SDR's id names no scope the app draws, and is answered with none.
          scope: switch (args['scope']) {
            null => null,
            final scope => '$scope',
          },
        ),
      ),
      'setRadioConnection' => radio?.setConnection(args) ?? unavailable,
      'setRadioSpectrum' => radio?.setSpectrum(args) ?? unavailable,
      'sendRadioCw' => radio?.sendCw(args) ?? unavailable,
      'playRadioVoice' => radio?.playVoice(args) ?? unavailable,
      'setRadioPtt' => radio?.setPtt(args) ?? unavailable,
      'stopRadioTransmit' => radio?.stopTransmit(args) ?? unavailable,
      'showRadioSettings' => _showSettings(extensionKey, params, args),
      _raw => await radio?.sendRaw(args) ?? unavailable,
      _ => await radio?.set(args) ?? unavailable,
    };
  }

  /// `host.showRadioSettings`: it puts a dialog in front of the operator, so only while the caller's
  /// `panel.onEvent` answers a click (`duringPanelEvent`, the kernel's stamp); from a timer or a
  /// render it would open over whatever the operator is doing with nothing on screen asking for it.
  Map<String, dynamic> _showSettings(String? extensionKey, Map<String, dynamic> params, Map<String, dynamic> args) {
    if (params['duringPanelEvent'] != true) {
      throw ExtensionHostException("showRadioSettings blocked: extension '$extensionKey' called it outside its panel's onEvent");
    }
    return radio?.showSettings(args) ?? const {'accepted': false, 'reason': 'disconnected', 'state': null};
  }

  /// [params] with its `id`, `selection` and `scope` physical: a logical address
  /// (station-model.md § 8) resolved to the first entry of the kind the call takes, and one naming
  /// nothing here made an id no entry has, so the call answers as for a device that is not there
  /// rather than reaching another. A radio command addressed by role with no `selection` goes to
  /// the radio the role names, not the logging radio its `id` would then fail to match. `A` and
  /// `B` stay `readRadio`'s letters for a set, and an empty `scope` a form's None.
  Map<String, dynamic> _physical(String method, Map<String, dynamic> params) {
    final resolve = this.resolve;
    if (resolve == null) return params;
    String? physical(Object? id, String? category) => id is! String || id.isEmpty || id == kSetA || id == kSetB ? null : resolve(id, category: category) ?? '';
    final equipment = _equipmentKinds.containsKey(method);
    final id = physical(params['id'], equipment ? _equipmentKinds[method] : kCategoryTransceiver);
    final selection = physical(params['selection'], kCategoryTransceiver);
    final scope = physical(params['scope'], kCategorySdr);
    final byRole = !equipment && id != null && id != params['id'] && params['selection'] == null;
    return {...params, 'id': ?id ?? params['id'], 'selection': ?selection ?? (byRole ? id : params['selection']), 'scope': ?scope ?? params['scope']};
  }

  /// [params] with its `radio` physical, as [_physical] makes an `id`: a modem stays on the radio
  /// an address named at its open. One naming no radio here is refused, never opened on another.
  Map<String, dynamic> _modemRadio(String method, Map<String, dynamic> params) {
    final (resolve, radio) = (this.resolve, params['radio']);
    if (resolve == null || radio is! String || radio.isEmpty || radio == kSetA || radio == kSetB) return params;
    final node = resolve(radio, category: kCategoryTransceiver);
    if (node == null) throw ExtensionHostException('$method: no radio $radio');
    return {...params, 'radio': node};
  }

  /// [answer] as [extensionKey]'s API level knows it ([splitStyleApi]).
  Map<String, dynamic>? _forApi(String? extensionKey, Map<String, dynamic>? answer) {
    if (answer == null || answer['opStyle'] != 'split' || (_apis[extensionKey] ?? splitStyleApi) >= splitStyleApi) return answer;
    return {...answer, 'opStyle': 'normal'};
  }
}
