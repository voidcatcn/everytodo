import 'package:flutter/widgets.dart';

import 'app/bootstrap.dart';
import 'features/notifications/data/desktop_overlay_entry.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (await runDesktopReminderOverlayIfRequested()) return;
  await bootstrap();
}
