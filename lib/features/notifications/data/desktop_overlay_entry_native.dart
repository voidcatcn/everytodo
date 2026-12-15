import 'package:desktop_multi_window/desktop_multi_window.dart';
import 'package:flutter/foundation.dart';

import '../presentation/desktop_reminder_overlay_app.dart';
import '../presentation/desktop_reminder_overlay_payload.dart';

Future<bool> runDesktopReminderOverlayIfRequested() async {
  if (kIsWeb ||
      (defaultTargetPlatform != TargetPlatform.windows &&
          defaultTargetPlatform != TargetPlatform.macOS &&
          defaultTargetPlatform != TargetPlatform.linux)) {
    return false;
  }
  try {
    final controller = await WindowController.fromCurrentEngine();
    final payload = DesktopReminderOverlayPayload.tryDecode(
      controller.arguments,
    );
    if (payload == null) return false;
    await runDesktopReminderOverlay(controller, payload);
    return true;
  } catch (_) {
    return false;
  }
}
