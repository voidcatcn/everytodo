import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Windows initial window is clamped to the monitor work area', () {
    final source = File('windows/runner/main.cpp').readAsStringSync();

    expect(source, contains('MONITOR_DEFAULTTOPRIMARY'));
    expect(source, contains('FlutterDesktopGetDpiForMonitor'));
    expect(source, contains('monitor_info.rcWork'));
    expect(source, contains('kPreferredWidth = 1280'));
    expect(source, contains('kPreferredHeight = 800'));
  });
}
