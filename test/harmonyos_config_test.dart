import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('HarmonyOS host and persistence plugin are wired', () {
    final app = File('ohos/AppScope/app.json5').readAsStringSync();
    final module = File('ohos/entry/src/main/module.json5').readAsStringSync();
    final plugin = File('packages/shared_preferences_ohos/pubspec.yaml')
        .readAsStringSync();
    final notificationPlugin = File(
      'packages/everytodo_notifications_ohos/pubspec.yaml',
    ).readAsStringSync();
    final notificationModule = File(
      'packages/everytodo_notifications_ohos/ohos/src/main/module.json5',
    ).readAsStringSync();
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final ci = File('.github/workflows/ci.yml').readAsStringSync();
    final overrides = File('tool/ohos/pubspec_overrides.yaml')
        .readAsStringSync();
    final embeddingPatch = File('tool/ohos/patch_flutter_embedding.py')
        .readAsStringSync();

    expect(app, contains('"bundleName": "com.everytodo.everytodo"'));
    expect(app, contains('"versionName": "0.5.0"'));
    expect(module, contains('"phone"'));
    expect(module, contains('"tablet"'));
    expect(module, isNot(contains('ohos.permission.INTERNET')));
    expect(plugin, contains('implements: shared_preferences'));
    expect(plugin, contains('ohos:'));
    expect(pubspec, contains('shared_preferences_ohos:'));
    expect(pubspec, contains('path: packages/shared_preferences_ohos'));
    expect(pubspec, contains('path: packages/everytodo_notifications_ohos'));
    expect(notificationPlugin, contains('pluginClass:'));
    expect(
      notificationModule,
      contains('ohos.permission.PUBLISH_AGENT_REMINDER'),
    );
    expect(notificationModule, isNot(contains('NOTIFICATION_CONTROLLER')));
    expect(module, contains('ohos.permission.PUBLISH_AGENT_REMINDER'));
    expect(module, isNot(contains('NOTIFICATION_CONTROLLER')));
    expect(ci, contains('HarmonyOS HAP cross-compile'));
    expect(ci, contains('flutter build hap --release --no-codesign'));
    expect(ci, contains('--target-platform=ohos-arm64'));
    expect(ci, contains('tool/ohos/pubspec_overrides.yaml'));
    expect(overrides, contains('material_ui:'));
    expect(overrides, contains('cupertino_ui:'));
    expect(overrides, contains('44d1c332baaa9df02e20e8054675a4977d299140'));
    expect(ci, contains('patch_flutter_embedding.py'));
    expect(embeddingPatch, contains('CompatFillRequest'));
    expect(embeddingPatch, contains('(autoFillManager as ESObject)'));
  });

  test('HarmonyOS resource strings are valid UTF-8 JSON', () {
    for (final path in <String>[
      'ohos/AppScope/resources/base/element/string.json',
      'ohos/entry/src/main/resources/base/element/string.json',
      'ohos/entry/src/main/resources/en_US/element/string.json',
      'ohos/entry/src/main/resources/zh_CN/element/string.json',
    ]) {
      final decoded = jsonDecode(File(path).readAsStringSync());
      expect(decoded, isA<Map<String, dynamic>>());
    }
  });
}
