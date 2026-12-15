import 'package:desktop_multi_window/desktop_multi_window.dart';
import 'package:flutter/foundation.dart';
import 'package:window_manager/window_manager.dart';

import '../presentation/desktop_reminder_overlay_payload.dart';
import 'desktop_overlay_coordinator_contract.dart';

const WindowMethodChannel _overlayEventChannel = WindowMethodChannel(
  'every_todo/desktop_overlay_events',
  mode: ChannelMode.unidirectional,
);

class _NativeDesktopReminderOverlayCoordinator
    implements DesktopReminderOverlayCoordinator {
  WindowController? _overlayController;
  DesktopReminderOverlayActionHandler? _actionHandler;
  bool _initialized = false;
  bool _available = _supportsPlatform;

  static bool get _supportsPlatform =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.macOS ||
          defaultTargetPlatform == TargetPlatform.linux);

  @override
  bool get isSupported => _available;

  @override
  void setActionHandler(DesktopReminderOverlayActionHandler? handler) {
    _actionHandler = handler;
  }

  @override
  Future<void> initialize() async {
    if (!_available || _initialized) return;
    _initialized = true;
    try {
      await windowManager.ensureInitialized();
      await _overlayEventChannel.setMethodCallHandler((call) async {
        if (call.method != 'action') return null;
        final arguments = call.arguments;
        if (arguments is! Map) return null;
        final todoId = arguments['todoId'];
        final action = arguments['action'];
        if (todoId is! String || todoId.isEmpty || action is! String) {
          return null;
        }
        _overlayController = null;
        final openTask = action == 'open';
        if (openTask) {
          await windowManager.show();
          await windowManager.focus();
        }
        _actionHandler?.call(todoId, openTask);
        return null;
      });
    } catch (_) {
      _available = false;
      await _overlayEventChannel.setMethodCallHandler(null);
    }
  }

  @override
  Future<void> show(DesktopReminderOverlayPayload payload) async {
    if (!_available) return;
    await initialize();
    if (!_available) return;
    await _closeCurrent();
    try {
      _overlayController = await WindowController.create(
        WindowConfiguration(hiddenAtLaunch: true, arguments: payload.encode()),
      );
    } catch (_) {
      _overlayController = null;
    }
  }

  @override
  Future<void> hide() async {
    if (!_available) return;
    await _closeCurrent();
  }

  Future<void> _closeCurrent() async {
    final controller = _overlayController;
    _overlayController = null;
    if (controller == null) return;
    try {
      await controller.invokeMethod<void>('close');
    } catch (_) {
      try {
        await controller.hide();
      } catch (_) {}
    }
  }
}

DesktopReminderOverlayCoordinator createDesktopReminderOverlayCoordinator() {
  return _NativeDesktopReminderOverlayCoordinator();
}
