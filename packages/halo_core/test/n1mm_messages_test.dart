// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// N1MM Logger+'s messages both ways, read from the samples in its "External
// UDP Messages" appendix: what an extension is handed for each, and that
// what the app writes reads back as what was meant.

import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

Map<String, Object?>? _read(String datagram) => readN1mmTyped(readN1mmMessage(datagram)!);

const _radioInfo = '''<?xml version="1.0" encoding="utf-8"?>
<RadioInfo>
  <app>N1MM</app>
  <StationName>CW-STATION</StationName>
  <RadioNr>1</RadioNr>
  <Freq>352211</Freq>
  <TXFreq>352211</TXFreq>
  <Mode>CW</Mode>
  <mycall>W1AW</mycall>
  <OpCall>W1AW</OpCall>
  <IsRunning>False</IsRunning>
  <FocusEntry>00000</FocusEntry>
  <EntryWindowHwnd>264866</EntryWindowHwnd>
  <Antenna>2</Antenna>
  <Rotors></Rotors>
  <FocusRadioNr>1</FocusRadioNr>
  <IsStereo>False</IsStereo>
  <IsSplit>False</IsSplit>
  <ActiveRadioNr>1</ActiveRadioNr>
  <IsTransmitting>True</IsTransmitting>
  <FunctionKeyCaption></FunctionKeyCaption>
  <RadioName>K3</RadioName>
  <AuxAntSelected>-1</AuxAntSelected>
  <AuxAntSelectedName></AuxAntSelectedName>
  <IsConnected></IsConnected>
</RadioInfo>''';

const _results = '''<?xml version="1.0"?>
<dynamicresults>
  <contest>ARRL-FIELD-DAY</contest>
  <call>N8SL</call>
  <ops>N8SL</ops>
  <class power="HIGH" assisted="ASSISTED" transmitter="UNLIMITED" ops="MULTI-OP" bands="ALL" mode="MIXED" overlay="N/A"></class>
  <club>Fake Club</club>
  <qth>
    <dxcccountry>K</dxcccountry>
    <cqzone>4</cqzone>
    <iaruzone>8</iaruzone>
    <arrlsection>MI</arrlsection>
    <stprvoth>MI</stprvoth>
    <grid6>EN82</grid6>
  </qth>
  <breakdown>
    <qso band="80" mode="CW">12</qso>
    <qso band="total" mode="ALL">40</qso>
    <point band="80" mode="CW">24</point>
    <point band="total" mode="ALL">80</point>
  </breakdown>
  <score>160</score>
  <timestamp>2020-01-17 17:33:37</timestamp>
</dynamicresults>''';

void main() {
  group('reading', () {
    test('a RadioInfo arrives typed, its frequencies in kHz', () {
      final message = _read(_radioInfo)!;
      expect(message, {
        'type': 'RadioInfo',
        'app': 'N1MM',
        'stationName': 'CW-STATION',
        'radioNr': 1,
        'freq': 3522.11,
        'txFreq': 3522.11,
        'mode': 'CW',
        'myCall': 'W1AW',
        'opCall': 'W1AW',
        'isRunning': false,
        'focusEntry': 0,
        'entryWindowHwnd': 264866,
        'antenna': 2,
        'rotors': '',
        'focusRadioNr': 1,
        'isStereo': false,
        'isSplit': false,
        'activeRadioNr': 1,
        'isTransmitting': true,
        'functionKeyCaption': '',
        'radioName': 'K3',
        'auxAntSelected': -1,
        'auxAntSelectedName': '',
      }, reason: 'an empty IsConnected says neither true nor false, so it is left out');
    });

    // N1MM writes numbers with the sending PC's decimal separator.
    test('a spot arrives typed, a comma decimal read as a point', () {
      final message = _read(
        '<spot><app>N1MM</app><dxcall>K1ABC</dxcall><frequency>7061,2</frequency><spottercall>W1AW</spottercall>'
        '<timestamp>2020-01-17 17:19:37</timestamp><action>add</action><mode>CW</mode><status>single mult</status></spot>',
      )!;
      expect(message['type'], 'spot');
      expect(message['dxCall'], 'K1ABC');
      expect(message['frequency'], 7061.2);
      expect(message['timestamp'], DateTime.utc(2020, 1, 17, 17, 19, 37).millisecondsSinceEpoch);
      expect(message['status'], 'single mult');
    });

    test('a score report arrives with its class, its qth and its breakdown by band and mode', () {
      expect(_read(_results), {
        'type': 'dynamicresults',
        'contest': 'ARRL-FIELD-DAY',
        'call': 'N8SL',
        'ops': 'N8SL',
        'class': {'power': 'HIGH', 'assisted': 'ASSISTED', 'transmitter': 'UNLIMITED', 'ops': 'MULTI-OP', 'bands': 'ALL', 'mode': 'MIXED', 'overlay': 'N/A'},
        'club': 'Fake Club',
        'qth': {'dxccCountry': 'K', 'cqZone': '4', 'iaruZone': '8', 'arrlSection': 'MI', 'stPrvOth': 'MI', 'grid6': 'EN82'},
        'breakdown': {
          'qsos': [
            {'band': '80', 'mode': 'CW', 'count': 12},
            {'band': 'total', 'mode': 'ALL', 'count': 40},
          ],
          'points': [
            {'band': '80', 'mode': 'CW', 'count': 24},
            {'band': 'total', 'mode': 'ALL', 'count': 80},
          ],
        },
        'score': 160.0,
        'timestamp': DateTime.utc(2020, 1, 17, 17, 33, 37).millisecondsSinceEpoch,
      });
    });

    test('the commands N1MM takes arrive typed', () {
      expect(
        _read(
          '<radio_setfrequency><app>WaterfallBandmap</app><radionr>1</radionr><frequency>14053.284</frequency><mousebutton>Left</mousebutton></radio_setfrequency>',
        ),
        {'type': 'radio_setfrequency', 'app': 'WaterfallBandmap', 'radioNr': 1, 'frequency': 14053.284, 'mouseButton': 'Left'},
      );
      expect(
        _read(
          '<Spectrum><app>WaterfallBandmap</app><Name>IC-7300</Name><LowScopeFrequency>14000</LowScopeFrequency><HighScopeFrequency>14055</HighScopeFrequency>'
          '<ScalingFactor>0.3125</ScalingFactor><DataCount>4</DataCount><SpectrumData>0,10,160,3</SpectrumData></Spectrum>',
        ),
        {
          'type': 'Spectrum',
          'app': 'WaterfallBandmap',
          'name': 'IC-7300',
          'lowScopeFrequency': 14000.0,
          'highScopeFrequency': 14055.0,
          'scalingFactor': 0.3125,
          'dataCount': 4,
          'spectrumData': [0, 10, 160, 3],
        },
      );
    });

    test('a contact arrives as N1MM sent its fields, and as a QSO; a delete as its fields alone', () {
      const fields = '<call>W1AW</call><timestamp>2020-01-17 16:43:38</timestamp><txfreq>352519</txfreq><mode>CW</mode><ID>f9ffac4f</ID>';
      for (final type in ['contactinfo', 'contactreplace', 'lookupinfo']) {
        final message = _read('<$type>$fields</$type>')!;
        expect(message['type'], type);
        expect((message['fields'] as Map)['id'], 'f9ffac4f', reason: type);
        expect(((message['qso'] as Map)['their'] as Map)['call'], 'W1AW', reason: type);
      }
      final delete = _read('<contactdelete>$fields</contactdelete>')!;
      expect(delete.containsKey('qso'), isFalse);
      expect((delete['fields'] as Map)['call'], 'W1AW');
    });

    // Anyone on the network can send this to a port an extension listens
    // on, and the app reads it where its screen is drawn: a scan that goes
    // back over the message for every unclosed tag takes seconds on it.
    test('a score report built to be slow to read is read at once', () {
      final crafted = '<dynamicresults>${'<qso' * 16000}${'<qth>' * 8000}<class ${'a' * 20000}</dynamicresults>';
      final watch = Stopwatch()..start();
      _read(crafted);
      expect(watch.elapsedMilliseconds, lessThan(1000));
    });

    // A value missing from a spectrum would put every value after it on the
    // wrong frequency.
    test('a spectrum with a value that is not a whole number arrives without its data', () {
      final message = _read('<Spectrum><LowScopeFrequency>14000</LowScopeFrequency><SpectrumData>0,,160,3.5</SpectrumData></Spectrum>')!;
      expect(message.containsKey('spectrumData'), isFalse);
      expect(message['lowScopeFrequency'], 14000.0);
    });

    // An extension granted N1MM hears N1MM, not whatever XML reaches the
    // port it listens on.
    test('a message that is none of N1MM\'s is not read; one of N1MM\'s is, whatever its case', () {
      expect(_read('<thermostat><setpoint>21</setpoint></thermostat>'), isNull);
      expect(_read('<radioinfo><RadioNr>2</RadioNr></radioinfo>'), {'type': 'RadioInfo', 'radioNr': 2});
    });
  });

  group('writing', () {
    test('what is written reads back as what was meant', () {
      final messages = <String, Map<String, Object?>>{
        'RadioInfo': {'app': 'Ham2K Logger', 'radioNr': 1, 'freq': 14025.4, 'txFreq': 14025.4, 'mode': 'CW', 'isRunning': true, 'isTransmitting': false},
        'AppInfo': {'app': 'Ham2K Logger', 'contestNr': 2, 'contestName': 'ARRL-FIELD-DAY', 'myCall': 'N8SL'},
        'spot': {'dxCall': 'K1ABC', 'frequency': 7061.2, 'timestamp': DateTime.utc(2020, 1, 17, 17, 19, 37).millisecondsSinceEpoch, 'action': 'add'},
        'radio_setfrequency': {'radioNr': 1, 'frequency': 14053.284, 'mouseButton': 'Left'},
        'Spectrum': {
          'name': 'Ham2K Logger',
          'lowScopeFrequency': 14000.0,
          'highScopeFrequency': 14055.0,
          'scalingFactor': 0.3125,
          'dataCount': 3,
          'spectrumData': [0, 10, 160],
        },
      };
      for (final MapEntry(key: type, value: fields) in messages.entries) {
        expect(_read(writeN1mmFields(type, fields)), {'type': type, ...fields}, reason: type);
      }
    });

    test('a frequency is written in tens of Hz where N1MM sends it so, and a Spectrum counts its data', () {
      expect(writeN1mmFields('RadioInfo', {'freq': 14025.4}), contains('<Freq>1402540</Freq>'));
      expect(
        writeN1mmFields('Spectrum', {
          'lowScopeFrequency': 14000,
          'highScopeFrequency': 14055,
          'spectrumData': [1, 2, 3],
        }),
        contains('<DataCount>3</DataCount>'),
      );
    });

    test('a message N1MM does not take from fields, one missing what it needs, or a field of the wrong kind is refused', () {
      expect(() => writeN1mmFields('dynamicresults', const {}), throwsFormatException);
      expect(
        () => writeN1mmFields('radio_setfrequency', const {'radioNr': 1}),
        throwsA(isA<FormatException>().having((e) => e.message, 'message', contains('frequency'))),
      );
      expect(() => writeN1mmFields('RadioInfo', const {'radioNr': 1.5}), throwsFormatException);
      expect(() => writeN1mmFields('RadioInfo', const {'isRunning': 'yes'}), throwsFormatException);
      expect(
        () => writeN1mmFields('Spectrum', const {
          'lowScopeFrequency': 1,
          'highScopeFrequency': 2,
          'spectrumData': ['a'],
        }),
        throwsFormatException,
      );
      expect(
        () => writeN1mmFields('spot', const {'dxCall': 'K1ABC', 'frequency': 7061.2, 'timestamp': 1.7e18}),
        throwsA(isA<FormatException>().having((e) => e.message, 'message', contains('timestamp'))),
      );
    });

    // A number past what the datagram can say would go out as another
    // number, or not at all, while the transmit reported success.
    test('a number the datagram cannot say is refused', () {
      for (final (type, fields) in <(String, Map<String, Object?>)>[
        ('RadioInfo', {'freq': 1e307}),
        ('RadioInfo', {'radioNr': 1e300}),
        ('spot', {'dxCall': 'K1ABC', 'frequency': 7061.2, 'timestamp': DateTime.utc(-1).millisecondsSinceEpoch}),
        (
          'Spectrum',
          {
            'lowScopeFrequency': 1,
            'highScopeFrequency': 2,
            'spectrumData': [70000],
          },
        ),
      ]) {
        expect(() => writeN1mmFields(type, fields), throwsFormatException, reason: '$type $fields');
      }
    });

    // Written as N1MM spells them, the fields would be left out and an empty
    // RadioInfo broadcast to every N1MM listener on the network.
    test('a field the message does not have is refused, naming it', () {
      expect(
        () => writeN1mmFields('RadioInfo', const {'RadioNr': 1}),
        throwsA(isA<FormatException>().having((e) => e.message, 'message', 'n1mm: RadioInfo has no RadioNr')),
      );
    });
  });
}
