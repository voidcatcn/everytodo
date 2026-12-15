import 'desktop_overlay_entry_stub.dart'
    if (dart.library.io) 'desktop_overlay_entry_native.dart'
    as impl;

Future<bool> runDesktopReminderOverlayIfRequested() {
  return impl.runDesktopReminderOverlayIfRequested();
}
