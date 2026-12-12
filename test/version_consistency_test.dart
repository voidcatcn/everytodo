import 'dart:io';

import 'package:every_todo/app/app_version.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Flutter and HarmonyOS versions stay aligned', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final ohosApp = File('ohos/AppScope/app.json5').readAsStringSync();

    expect(pubspec, contains('version: 0.3.0+3'));
    expect(ohosApp, contains('"versionCode": 3'));
    expect(ohosApp, contains('"versionName": "0.3.0"'));
    expect(appVersion, '0.3.0');
  });
}
