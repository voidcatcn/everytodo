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
}
