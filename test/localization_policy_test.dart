import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('all ARB locales expose identical messages and placeholders', () {
    final files =
        Directory('lib/l10n')
            .listSync()
            .whereType<File>()
            .where((file) => RegExp(r'app_[^/]+\.arb$').hasMatch(file.path))
            .toList(growable: false)
          ..sort((a, b) => a.path.compareTo(b.path));
    expect(files.length, 16);

    final documents = files
        .map(
          (file) => jsonDecode(file.readAsStringSync()) as Map<String, dynamic>,
        )
        .toList(growable: false);
    final template = documents.first;
    final templateKeys = template.keys
        .where((key) => !key.startsWith('@'))
        .toSet();

    expect(templateKeys, isNotEmpty);
    for (var index = 1; index < documents.length; index++) {
      final document = documents[index];
      final keys = document.keys.where((key) => !key.startsWith('@')).toSet();
      expect(keys, templateKeys, reason: files[index].path);

      for (final key in templateKeys) {
        final expected = _placeholders(template[key] as String);
        final actual = _placeholders(document[key] as String);
        expect(actual, expected, reason: '${files[index].path}: $key');
      }
    }
  });

  test('platform language declarations cover all supported locales', () {
    final android = File('android/app/src/main/res/xml/locales_config.xml')
        .readAsStringSync();
    final ios = File('ios/Runner/Info.plist').readAsStringSync();
    final macos = File('macos/Runner/Info.plist').readAsStringSync();
    const locales = <String>[
      'en',
      'zh-Hans',
      'zh-Hant',
      'es',
      'fr',
      'de',
      'pt',
      'ru',
      'it',
      'tr',
      'ar',
      'hi',
      'ja',
      'ko',
      'id',
      'vi',
    ];

    for (final locale in locales) {
      expect(android, contains('android:name="$locale"'));
      expect(ios, contains('<string>$locale</string>'));
      expect(macos, contains('<string>$locale</string>'));
    }
  });

  test('application UI strings live in localization resources', () {
    final han = RegExp(r'[\u3400-\u9fff]');
    final violations = <String>[];
    final files = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'))
        .where((file) => !file.path.replaceAll('\\', '/').contains('/l10n/'));

    for (final file in files) {
      final lines = file.readAsLinesSync();
      for (var index = 0; index < lines.length; index++) {
        if (han.hasMatch(lines[index])) {
          violations.add('${file.path}:${index + 1}: ${lines[index].trim()}');
        }
      }
    }

    expect(violations, isEmpty, reason: violations.join('\n'));
  });
}

Set<String> _placeholders(String value) {
  return RegExp(r'\{([A-Za-z][A-Za-z0-9]*)\}')
      .allMatches(value)
      .map((match) => match.group(1)!)
      .toSet();
}
