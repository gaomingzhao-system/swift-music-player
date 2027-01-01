import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

/// The JSON file that holds the preferences on Windows and Linux.
///
/// The plugin overwrites it in place, so a crash or a full disk can cut it
/// off. It also reads the file before every write. Once damaged, nothing could
/// be read or stored ever again.
class const PreferencesFile(final File _file) {
  /// Finds the file where the plugin puts it.
  static Future<PreferencesFile> find() async {
    final folder = await getApplicationSupportDirectory();
    return PreferencesFile(File('${folder.path}/shared_preferences.json'));
  }

  /// A key with its value. This app stores nothing but strings.
  static final _entry = RegExp('[{,]($_string):($_string)(?=[,}])');
  static const _string = r'"[^"\\\x00-\x1f]*(?:\\.[^"\\\x00-\x1f]*)*"';

  /// Keeps all entries up to the damage and drops the rest.
  Future<void> repair() async {
    final text = utf8.decode(await _file.readAsBytes(), allowMalformed: true);
    Match? entryAt(int start) => _entry.matchAsPrefix(text, start);

    final intact = <String, Object?>{};
    for (var entry = entryAt(0); entry != null; entry = entryAt(entry.end)) {
      intact[jsonDecode(entry[1]!) as String] = jsonDecode(entry[2]!);
    }
    // Renaming replaces the file in one step, so this cannot damage it too.
    final copy = File('${_file.path}.repaired');
    await copy.writeAsString(jsonEncode(intact), flush: true);
    await copy.rename(_file.path);
  }
}
