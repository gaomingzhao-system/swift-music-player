import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tempo_weather_app/core/storage/key_value_store.dart';
import 'package:tempo_weather_app/core/storage/preferences_file.dart';

import '../../support/fixtures.dart';

void main() {
  late File file;

  setUp(() {
    final folder = Directory.systemTemp.createTempSync('tempo');
    addTearDown(() => folder.deleteSync(recursive: true));
    file = File('${folder.path}/shared_preferences.json');
  });

  /// What the file holds when everything is fine.
  final whole = {
    'places': jsonEncode({
      'cities': [tromso.toJson()],
    }),
    'settings': r'{"note":"\\ \" 東京"}',
    'cache/forecast/a': jsonEncode({'body': fixture('forecast_tokyo')}),
    'cache/forecast/b': jsonEncode({'body': fixture('forecast_tromso')}),
  };

  Future<Object?> repaired(List<int> bytes) async {
    file.writeAsBytesSync(bytes);
    await PreferencesFile(file).repair();
    return jsonDecode(file.readAsStringSync());
  }

  test('keeps what was stored before the file broke off', () async {
    final bytes = utf8.encode(jsonEncode(whole));
    expect(await repaired(bytes), whole);
    expect(
      await repaired(bytes.sublist(0, bytes.length - 1000)),
      {...whole}..remove('cache/forecast/b'),
    );
    expect(await repaired(bytes.sublist(0, bytes.length ~/ 4)), {
      'places': whole['places'],
      'settings': whole['settings'],
    });
    // In the middle of a letter that takes two bytes.
    expect(await repaired(bytes.sublist(0, bytes.indexOf(0xc3) + 1)), isEmpty);
  });

  test('starts over when nothing can be saved', () async {
    expect(await repaired(List.filled(4096, 0)), isEmpty);
    expect(await repaired(utf8.encode('{"places":"{}"')), isEmpty);
    expect(await repaired([]), isEmpty);
  });

  group('the store', () {
    test('survives a damaged file and stores again', () async {
      file.writeAsStringSync(r'{"settings":"{}","places":"{\"cit');
      var repairs = 0;
      final store = PreferencesStore(
        _FilePreferences(file),
        repair: () async {
          repairs++;
          await PreferencesFile(file).repair();
        },
      );
      // Settings and places are read at the same time.
      expect(await (store.read('settings'), store.read('places')).wait, (
        '{}',
        null,
      ));
      expect(repairs, 1);

      await store.write('places', '[]');
      expect(await store.read('places'), '[]');
      expect(await store.keys(), {'settings', 'places'});
    });

    test('never throws', () async {
      for (final repair in [null, () async => throw const FormatException()]) {
        file.writeAsStringSync('{');
        final store = PreferencesStore(_FilePreferences(file), repair: repair);
        expect(await store.read('settings'), isNull);
        expect(await store.keys(), isEmpty);
        await store.write('settings', '{}');
        await store.remove({'settings'});
        expect(await store.read('settings'), isNull);
      }
    });
  });
}

/// Works like the plugin on Windows and Linux.
final class _FilePreferences(final File _file)
    extends Fake
    implements SharedPreferencesAsync {
  Map<String, Object?> _read() =>
      jsonDecode(_file.readAsStringSync()) as Map<String, Object?>;

  @override
  Future<String?> getString(String key) async => _read()[key] as String?;

  @override
  Future<Set<String>> getKeys({Set<String>? allowList}) async =>
      _read().keys.toSet();

  @override
  Future<void> setString(String key, String value) async =>
      _file.writeAsStringSync(jsonEncode(_read()..[key] = value));

  @override
  Future<void> clear({Set<String>? allowList}) async => _file.writeAsStringSync(
    jsonEncode(_read()..removeWhere((key, _) => allowList!.contains(key))),
  );
}
