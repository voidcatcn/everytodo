export 'desktop_overlay_coordinator_contract.dart';

import 'desktop_overlay_coordinator_stub.dart'
    if (dart.library.io) 'desktop_overlay_coordinator_native.dart'
    as impl;
import 'desktop_overlay_coordinator_contract.dart';

DesktopReminderOverlayCoordinator createDesktopReminderOverlayCoordinator() {
  return impl.createDesktopReminderOverlayCoordinator();
}
