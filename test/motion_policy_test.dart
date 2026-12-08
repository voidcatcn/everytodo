import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'lib uses Material component motion instead of custom animation APIs',
    () {
      final violations = <String>[];
      final forbidden = RegExp(
        r'TweenAnimationBuilder|AnimationController|AnimatedSwitcher|'
        r'FadeTransition|SlideTransition|ScaleTransition|Curves\.ease',
      );
      final files = Directory('lib')
          .listSync(recursive: true)
          .whereType<File>()
          .where((file) => file.path.endsWith('.dart'));

      for (final file in files) {
        final lines = file.readAsLinesSync();
        for (var index = 0; index < lines.length; index++) {
          if (forbidden.hasMatch(lines[index])) {
            violations.add('${file.path}:${index + 1}: ${lines[index].trim()}');
          }
        }
      }

      expect(violations, isEmpty, reason: violations.join('\n'));
    },
  );
}
