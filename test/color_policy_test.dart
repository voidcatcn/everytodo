import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('lib has no hardcoded UI colors', () {
    final violations = <String>[];
    final colorPattern = RegExp(r'Color\(0x|Colors\.|withValues\(');
    final files = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'));

    for (final file in files) {
      final lines = file.readAsLinesSync();
      for (var index = 0; index < lines.length; index++) {
        if (colorPattern.hasMatch(lines[index])) {
          violations.add('${file.path}:${index + 1}: ${lines[index].trim()}');
        }
      }
    }

    expect(violations, isEmpty, reason: violations.join('\n'));
  });
}
