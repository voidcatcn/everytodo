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

  test('desktop multi-window plugins register every secondary engine', () {
    final windows = File('windows/runner/flutter_window.cpp')
        .readAsStringSync();
    final macos = File('macos/Runner/MainFlutterWindow.swift')
        .readAsStringSync();
    final linux = File('linux/runner/my_application.cc').readAsStringSync();
    final pubspec = File('pubspec.yaml').readAsStringSync();

    expect(windows, contains('DesktopMultiWindowSetWindowCreatedCallback'));
    expect(windows, contains('RegisterPlugins'));
    expect(
      macos,
      contains('FlutterMultiWindowPlugin.setOnWindowCreatedCallback'),
    );
    expect(macos, contains('RegisterGeneratedPlugins'));
    expect(
      linux,
      contains('desktop_multi_window_plugin_set_window_created_callback'),
    );
    expect(linux, contains('fl_register_plugins'));
    expect(pubspec, contains('desktop_multi_window: ^0.3.1'));
    expect(pubspec, contains('window_manager: ^0.5.2'));
  });
}
