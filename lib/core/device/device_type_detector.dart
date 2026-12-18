import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'device_type.dart';

abstract interface class DeviceTypeDetector {
  Future<DeviceType> detect(Size viewportSize);
}

class PlatformDeviceTypeDetector implements DeviceTypeDetector {
  const PlatformDeviceTypeDetector();

  static const MethodChannel _channel = MethodChannel('every_todo/device');

  @override
  Future<DeviceType> detect(Size viewportSize) async {
    if (kIsWeb) return _detectWeb(viewportSize);

    final platform = defaultTargetPlatform;
    if (platform == TargetPlatform.android) {
      final nativeType = await _detectAndroid();
      if (nativeType != null) return nativeType;
    }

    if (platform == TargetPlatform.windows ||
        platform == TargetPlatform.macOS ||
        platform == TargetPlatform.linux) {
      return DeviceType.desktop;
    }

    if (_isWatchViewport(viewportSize)) return DeviceType.watch;
    if (platform == TargetPlatform.iOS) {
      return _isTabletViewport(viewportSize)
          ? DeviceType.tablet
          : DeviceType.phone;
    }
    if (_isTabletViewport(viewportSize)) return DeviceType.tablet;
    return DeviceType.phone;
  }

  Future<DeviceType?> _detectAndroid() async {
    try {
      final raw = await _channel.invokeMethod<String>('getDeviceType');
      return switch (raw) {
        'watch' => DeviceType.watch,
        'tablet' => DeviceType.tablet,
        'phone' => DeviceType.phone,
        _ => null,
      };
    } catch (_) {
      // The native channel is optional; fall back to viewport detection.
      return null;
    }
  }

  DeviceType _detectWeb(Size viewportSize) {
    if (_isWatchViewport(viewportSize)) return DeviceType.watch;
    if (viewportSize.shortestSide >= 1024) return DeviceType.desktop;
    if (_isTabletViewport(viewportSize)) return DeviceType.tablet;
    return DeviceType.web;
  }

  bool _isWatchViewport(Size size) {
    return size.shortestSide <= 300 && size.longestSide <= 480;
  }

  bool _isTabletViewport(Size size) => size.shortestSide >= 600;
}
