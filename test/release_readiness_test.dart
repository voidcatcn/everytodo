import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  const appId = 'top.meali.everytodo';

  test('production application identifier is unified across platforms', () {
    final android = File('android/app/build.gradle.kts').readAsStringSync();
    expect(android, contains('namespace = "$appId"'));
    expect(android, contains('applicationId = "$appId"'));
    expect(android, isNot(contains('com.everytodo')));
    expect(android, isNot(contains('com.voidcatcn')));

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
    expect(iosProject, isNot(contains('com.voidcatcn')));

    final macosConfig = File('macos/Runner/Configs/AppInfo.xcconfig')
        .readAsStringSync();
    expect(macosConfig, contains('PRODUCT_BUNDLE_IDENTIFIER = $appId'));
    expect(macosConfig, contains('PRODUCT_NAME = Every ToDo'));
    expect(macosConfig, isNot(contains('com.everytodo')));
    expect(macosConfig, isNot(contains('com.voidcatcn')));

    final macosProject = File('macos/Runner.xcodeproj/project.pbxproj')
        .readAsStringSync();
    expect(macosProject, contains('$appId.RunnerTests'));
    expect(macosProject, isNot(contains('com.everytodo')));
    expect(macosProject, isNot(contains('com.voidcatcn')));

    final linux = File('linux/CMakeLists.txt').readAsStringSync();
    expect(linux, contains('set(APPLICATION_ID "$appId")'));

    final ohosApp = jsonDecode(
      File('ohos/AppScope/app.json5').readAsStringSync(),
    ) as Map<String, dynamic>;
    final harmonyApp = ohosApp['app'] as Map<String, dynamic>;
    expect(harmonyApp['bundleName'], appId);
    expect(harmonyApp['vendor'], 'meali');

    final windows = File('windows/runner/Runner.rc').readAsStringSync();
    expect(windows, contains('VALUE "CompanyName", "meali"'));
    expect(windows, isNot(contains('com.everytodo')));
    expect(windows, isNot(contains('com.voidcatcn')));
  });

  test('production digital signing is intentionally deferred', () {
    final gradle = File('android/app/build.gradle.kts').readAsStringSync();
    for (final name in <String>[
      'ANDROID_KEYSTORE_PATH',
      'ANDROID_KEYSTORE_PASSWORD',
      'ANDROID_KEY_ALIAS',
      'ANDROID_KEY_PASSWORD',
      'EVERY_TODO_ALLOW_DEBUG_SIGNING',
      'create("release")',
    ]) {
      expect(gradle, isNot(contains(name)), reason: name);
    }
    expect(gradle, contains('Production signing is intentionally deferred'));
    expect(
      gradle,
      contains('signingConfig = signingConfigs.getByName("debug")'),
    );

    final ci = File('.github/workflows/ci.yml').readAsStringSync();
    expect(ci, isNot(contains('EVERY_TODO_ALLOW_DEBUG_SIGNING')));
    expect(ci, contains('python3 tool/release/preflight.py'));
    expect(ci, contains('build/macos/Build/Products/Release/Every ToDo.app'));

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

  test('production release material covers privacy and deferred signing', () {
    final privacy = File('PRIVACY.md').readAsStringSync();
    expect(privacy, contains('不收集'));
    expect(privacy, contains('do not collect'));

    final releaseDoc = File('docs/PRODUCTION_RELEASE.md').readAsStringSync();
    expect(releaseDoc, contains(appId));
    expect(releaseDoc, contains('数字签名'));
    expect(releaseDoc, contains('暂缓'));

    expect(File('docs/STORE_METADATA.md').existsSync(), isTrue);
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
      expect(package['author'], 'meali', reason: path);
      expect(package['license'], 'MPL-2.0', reason: path);
    }
  });
}
