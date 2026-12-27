import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  const appId = 'com.voidcatcn.everytodo';

  test('production application identifier is unified across platforms', () {
    final android = File('android/app/build.gradle.kts').readAsStringSync();
    expect(android, contains('namespace = "$appId"'));
    expect(android, contains('applicationId = "$appId"'));
    expect(android, isNot(contains('com.everytodo')));

    final kotlinRoot =
        'android/app/src/main/kotlin/${appId.replaceAll('.', '/')}';
    for (final filename in <String>[
      'MainActivity.kt',
      'UrgentTodoAccessibilityService.kt',
    ]) {
      final source = File('$kotlinRoot/$filename');
      expect(source.existsSync(), isTrue, reason: source.path);
      expect(source.readAsStringSync(), contains('package $appId'));
    }

    final iosProject = File('ios/Runner.xcodeproj/project.pbxproj')
        .readAsStringSync();
    expect(iosProject, contains('PRODUCT_BUNDLE_IDENTIFIER = $appId;'));
    expect(
      iosProject,
      contains('PRODUCT_BUNDLE_IDENTIFIER = $appId.RunnerTests;'),
    );
    expect(iosProject, isNot(contains('com.everytodo')));

    final macosConfig = File('macos/Runner/Configs/AppInfo.xcconfig')
        .readAsStringSync();
    expect(macosConfig, contains('PRODUCT_BUNDLE_IDENTIFIER = $appId'));
    expect(macosConfig, isNot(contains('com.everytodo')));
    expect(macosConfig, contains('PRODUCT_NAME = Every ToDo'));

    final macosProject = File('macos/Runner.xcodeproj/project.pbxproj')
        .readAsStringSync();
    expect(macosProject, contains('$appId.RunnerTests'));
    expect(macosProject, isNot(contains('com.everytodo')));

    final linux = File('linux/CMakeLists.txt').readAsStringSync();
    expect(linux, contains('set(APPLICATION_ID "$appId")'));

    final ohosApp = jsonDecode(
      File('ohos/AppScope/app.json5').readAsStringSync(),
    ) as Map<String, dynamic>;
    expect((ohosApp['app'] as Map<String, dynamic>)['bundleName'], appId);

    final windows = File('windows/runner/Runner.rc').readAsStringSync();
    expect(windows, contains('VALUE "CompanyName", "voidcatcn"'));
    expect(windows, isNot(contains('com.everytodo')));
  });

  test('Android release signing requires explicit production credentials', () {
    final gradle = File('android/app/build.gradle.kts').readAsStringSync();
    for (final name in <String>[
      'ANDROID_KEYSTORE_PATH',
      'ANDROID_KEYSTORE_PASSWORD',
      'ANDROID_KEY_ALIAS',
      'ANDROID_KEY_PASSWORD',
      'EVERY_TODO_ALLOW_DEBUG_SIGNING',
    ]) {
      expect(gradle, contains(name));
    }
    expect(gradle, contains('create("release")'));
    expect(gradle, contains('else if (allowDebugSigning)'));

    final gitignore = File('.gitignore').readAsStringSync();
    for (final pattern in <String>[
      '**/key.properties',
      '*.jks',
      '*.keystore',
      '*.p12',
      '*.pfx',
      '*.mobileprovision',
      '*.p7b',
    ]) {
      expect(gitignore, contains(pattern));
    }

    expect(File('android/key.properties.example').existsSync(), isTrue);

    final ci = File('.github/workflows/ci.yml').readAsStringSync();
    expect(
      'EVERY_TODO_ALLOW_DEBUG_SIGNING: "true"'.allMatches(ci).length,
      greaterThanOrEqualTo(3),
    );
    expect(ci, contains('python3 tool/release/preflight.py'));
    expect(ci, contains('build/macos/Build/Products/Release/Every ToDo.app'));
  });

  test('Web release CSP blocks third-party hosts and remote fonts', () {
    final html = File('web/index.html').readAsStringSync();
    final csp = RegExp(
      r'<meta http-equiv="Content-Security-Policy" content="([^"]+)"',
    ).firstMatch(html)!.group(1)!;

    expect(csp, contains("default-src 'self'"));
    expect(csp, contains("font-src 'self' data:"));
    expect(csp, contains("connect-src 'self'"));
    expect(csp, isNot(contains('https://')));
    expect(csp, isNot(contains('fonts.gstatic.com')));
  });

  test('production release material covers privacy and signing inventory', () {
    final privacy = File('PRIVACY.md').readAsStringSync();
    expect(privacy, contains('不收集'));
    expect(privacy, contains('do not collect'));

    final releaseDoc = File('docs/PRODUCTION_RELEASE.md').readAsStringSync();
    for (final secretName in <String>[
      'ANDROID_KEYSTORE_BASE64',
      'ANDROID_KEYSTORE_PASSWORD',
      'ANDROID_KEY_ALIAS',
      'ANDROID_KEY_PASSWORD',
      'APPLE_TEAM_ID',
      'IOS_DISTRIBUTION_CERT_P12_BASE64',
      'IOS_DISTRIBUTION_CERT_PASSWORD',
      'IOS_PROVISIONING_PROFILE_BASE64',
      'MACOS_DEVELOPER_ID_CERT_P12_BASE64',
      'APPLE_ID',
      'APPLE_APP_SPECIFIC_PASSWORD',
      'WINDOWS_CERT_PFX_BASE64',
      'WINDOWS_CERT_PASSWORD',
      'HARMONY_KEYSTORE_BASE64',
      'HARMONY_KEYSTORE_PASSWORD',
      'HARMONY_KEY_ALIAS',
      'HARMONY_KEY_PASSWORD',
      'HARMONY_PROFILE_BASE64',
    ]) {
      expect(releaseDoc, contains(secretName), reason: secretName);
    }

    expect(File('docs/STORE_METADATA.md').existsSync(), isTrue);
    expect(File('ios/ExportOptions.plist.example').existsSync(), isTrue);
    expect(File('tool/release/preflight.py').existsSync(), isTrue);
    expect(File('tool/release/package_release.py').existsSync(), isTrue);
  });

  test(
    'Apple release metadata enables export compliance and hardened runtime',
    () {
      for (final path in <String>[
        'ios/Runner/Info.plist',
        'macos/Runner/Info.plist',
      ]) {
        final plist = File(path).readAsStringSync();
        expect(
          plist,
          contains('<key>ITSAppUsesNonExemptEncryption</key>'),
          reason: path,
        );
        expect(plist, contains('<false/>'), reason: path);
      }

      final macosProject = File('macos/Runner.xcodeproj/project.pbxproj')
          .readAsStringSync();
      expect(macosProject, contains('ENABLE_HARDENED_RUNTIME = YES;'));

      final entitlements = File('macos/Runner/Release.entitlements')
          .readAsStringSync();
      expect(entitlements, contains('com.apple.security.app-sandbox'));
      expect(
        entitlements,
        isNot(contains('com.apple.security.network.client')),
      );
    },
  );

  test('HarmonyOS package metadata is aligned with the release version', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final version = RegExp(
      r'^version:\s*(\d+\.\d+\.\d+)\+\d+',
      multiLine: true,
    ).firstMatch(pubspec)!.group(1)!;

    final app = jsonDecode(
      File('ohos/AppScope/app.json5').readAsStringSync(),
    ) as Map<String, dynamic>;
    expect((app['app'] as Map<String, dynamic>)['versionName'], version);
    expect((app['app'] as Map<String, dynamic>)['bundleName'], appId);

    for (final path in <String>[
      'ohos/oh-package.json5',
      'ohos/entry/oh-package.json5',
    ]) {
      final package =
          jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
      expect(package['version'], version, reason: path);
      expect(package['author'], 'voidcatcn', reason: path);
      expect(package['license'], 'MPL-2.0', reason: path);
    }
  });
}
