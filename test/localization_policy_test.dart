import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('ARB locales expose the same application messages', () {
    final files = <String>['lib/l10n/app_en.arb', 'lib/l10n/app_zh.arb'];
    final messageKeys = files
        .map((path) {
          final json =
              jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
          return json.keys.where((key) => !key.startsWith('@')).toSet();
        })
        .toList(growable: false);

    expect(messageKeys[0], isNotEmpty);
    expect(messageKeys[1], messageKeys[0]);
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
