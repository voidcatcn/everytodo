import '../presentation/desktop_reminder_overlay_payload.dart';
import 'desktop_overlay_coordinator_contract.dart';

class _DisabledDesktopReminderOverlayCoordinator
    implements DesktopReminderOverlayCoordinator {
  @override
  bool get isSupported => false;

  @override
  void setActionHandler(DesktopReminderOverlayActionHandler? handler) {}

  @override
  Future<void> initialize() async {}

  @override
  Future<void> show(DesktopReminderOverlayPayload payload) async {}

  @override
  Future<void> hide() async {}
}

DesktopReminderOverlayCoordinator createDesktopReminderOverlayCoordinator() {
  return _DisabledDesktopReminderOverlayCoordinator();
}
