import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('web shell keeps a restrictive release CSP', () {
    final html = File('web/index.html').readAsStringSync();

    expect(html, contains("default-src 'self'"));
    expect(html, contains("object-src 'none'"));
    expect(html, contains("base-uri 'self'"));
    expect(html, contains("form-action 'none'"));
    expect(html, contains("worker-src 'self' blob:"));
    expect(html, contains('ws://localhost:*'));
    expect(html, isNot(contains('connect-src \'self\' ws: wss:')));
    expect(html, isNot(contains('fonts.gstatic.com')));
    expect(html, isNot(contains('<script src="https://')));

    final csp = RegExp(
      r'<meta http-equiv="Content-Security-Policy" content="([^"]+)"',
    ).firstMatch(html)!.group(1)!;
    expect(csp, isNot(contains('https://')));
    expect(csp, contains("font-src 'self' data:"));
    expect(csp, contains("connect-src 'self'"));
  });

  test('release platform manifests keep network and backup hardening', () {
    final android = File('android/app/src/main/AndroidManifest.xml')
        .readAsStringSync();
    final macos = File('macos/Runner/Release.entitlements').readAsStringSync();

    expect(android, isNot(contains('android.permission.INTERNET')));
    expect(android, contains('android:allowBackup="false"'));
    expect(macos, contains('com.apple.security.app-sandbox'));
    expect(macos, contains('<true/>'));
  });
}
