import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Android manifest enables standalone Wear OS distribution', () {
    final manifest = File('android/app/src/main/AndroidManifest.xml')
        .readAsStringSync();

    expect(manifest, contains('android.hardware.type.watch'));
    expect(manifest, contains('android:required="false"'));
    expect(manifest, contains('com.google.android.wearable.standalone'));
    expect(manifest, contains('android:value="true"'));
  });

  test('CI builds and verifies the dedicated Wear OS artifact', () {
    final ci = File('.github/workflows/ci.yml').readAsStringSync();

    expect(ci, contains('name: Wear OS watch'));
    expect(
      ci,
      contains(
        'flutter test test/watch_layout_test.dart test/watch_platform_config_test.dart',
      ),
    );
    expect(ci, contains('flutter build apk --release'));
    expect(ci, contains('dump xmltree --file AndroidManifest.xml'));
    expect(ci, contains('android.hardware.type.watch'));
    expect(ci, contains('com.google.android.wearable.standalone'));
    expect(ci, contains('name: every-todo-wear-os-release'));
    expect(ci, contains('path: build/every-todo-wear-os.apk'));
    expect(
      ci,
      contains(
        'needs: [quality, android, watch, web, windows, linux, harmonyos, apple]',
      ),
    );
  });
}
