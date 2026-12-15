import '../presentation/desktop_reminder_overlay_payload.dart';

typedef DesktopReminderOverlayActionHandler = void Function(
  String todoId,
  bool openTask,
);

abstract class DesktopReminderOverlayCoordinator {
  bool get isSupported;

  void setActionHandler(DesktopReminderOverlayActionHandler? handler);
  Future<void> initialize();
  Future<void> show(DesktopReminderOverlayPayload payload);
  Future<void> hide();
}
