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
    final cmake = File('windows/runner/CMakeLists.txt').readAsStringSync();
    final overlayPlugin = File('windows/runner/desktop_overlay_plugin.cpp')
        .readAsStringSync();
    final pubspec = File('pubspec.yaml').readAsStringSync();

    expect(windows, contains('DesktopMultiWindowSetWindowCreatedCallback'));
    expect(windows, contains('RegisterPlugins'));
    expect(windows, contains('RegisterEveryTodoDesktopOverlayPlugin'));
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
    expect(cmake, contains('desktop_overlay_plugin.cpp'));
    expect(overlayPlugin, contains('CreateRoundRectRgn'));
    expect(overlayPlugin, contains('SetWindowRgn'));
    expect(overlayPlugin, contains('WS_EX_TOOLWINDOW'));
    expect(pubspec, contains('desktop_multi_window: ^0.3.1'));
    expect(pubspec, contains('window_manager: ^0.5.2'));
  });
}
