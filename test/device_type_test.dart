import 'package:every_todo/core/device/device_type.dart';
import 'package:every_todo/core/device/device_type_detector.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('DeviceTarget', () {
    test('parses configured build targets and ignores unknown values', () {
      expect(parseDeviceTarget('phone'), DeviceTarget.phone);
      expect(parseDeviceTarget(' WATCH '), DeviceTarget.watch);
      expect(parseDeviceTarget('auto'), DeviceTarget.auto);
      expect(parseDeviceTarget('invalid'), DeviceTarget.auto);
      expect(parseDeviceTarget(null), DeviceTarget.auto);
    });

    test('matches dedicated phone and watch distributions', () {
      expect(DeviceTarget.auto.matches(DeviceType.watch), isTrue);
      expect(DeviceTarget.auto.matches(DeviceType.desktop), isTrue);

      expect(DeviceTarget.phone.matches(DeviceType.phone), isTrue);
      expect(DeviceTarget.phone.matches(DeviceType.tablet), isTrue);
      expect(DeviceTarget.phone.matches(DeviceType.desktop), isTrue);
      expect(DeviceTarget.phone.matches(DeviceType.web), isTrue);
      expect(DeviceTarget.phone.matches(DeviceType.watch), isFalse);

      expect(DeviceTarget.watch.matches(DeviceType.watch), isTrue);
      expect(DeviceTarget.watch.matches(DeviceType.phone), isFalse);
      expect(DeviceTarget.watch.matches(DeviceType.tablet), isFalse);
      expect(DeviceTarget.watch.matches(DeviceType.desktop), isFalse);
      expect(DeviceTarget.watch.matches(DeviceType.web), isFalse);
    });
  });

  group('PlatformDeviceTypeDetector', () {
    const channel = MethodChannel('every_todo/device');

    tearDown(() {
      debugDefaultTargetPlatformOverride = null;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null);
    });

    test('uses the Android platform channel result', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            expect(call.method, 'getDeviceType');
            return 'watch';
          });

      final detected = await const PlatformDeviceTypeDetector().detect(
        const Size(1080, 1080),
      );

      expect(detected, DeviceType.watch);
    });

    test(
      'falls back to viewport classification when Android channel fails',
      () async {
        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, (_) async {
              throw MissingPluginException();
            });

        const detector = PlatformDeviceTypeDetector();
        expect(await detector.detect(const Size(240, 240)), DeviceType.watch);
        expect(await detector.detect(const Size(390, 844)), DeviceType.phone);
        expect(await detector.detect(const Size(800, 1280)), DeviceType.tablet);
      },
    );

    test('classifies iPhone and iPad viewports', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      const detector = PlatformDeviceTypeDetector();

      expect(await detector.detect(const Size(390, 844)), DeviceType.phone);
      expect(await detector.detect(const Size(768, 1024)), DeviceType.tablet);
    });

    test('classifies desktop platforms as desktop', () async {
      const detector = PlatformDeviceTypeDetector();
      for (final platform in <TargetPlatform>[
        TargetPlatform.windows,
        TargetPlatform.macOS,
        TargetPlatform.linux,
      ]) {
        debugDefaultTargetPlatformOverride = platform;
        expect(
          await detector.detect(const Size(240, 240)),
          DeviceType.desktop,
          reason: platform.name,
        );
      }
    });
  });
}
