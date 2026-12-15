import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/notifications/application/todo_notification_controller.dart';
import '../features/notifications/data/desktop_overlay_coordinator.dart';
import '../features/settings/application/settings_controller.dart';
import '../features/settings/data/shared_preferences_settings_repository.dart';
import '../features/todos/application/todo_controller.dart';
import '../features/todos/data/shared_preferences_todo_repository.dart';
import 'every_todo_app.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  final preferences = await SharedPreferences.getInstance();
  final settingsController = SettingsController(
    SharedPreferencesSettingsRepository(preferences),
  );
  final todoController = TodoController(
    SharedPreferencesTodoRepository(preferences),
  );
  final notificationController = TodoNotificationController(
    todoController,
    settingsController,
  );
  final desktopOverlayCoordinator = createDesktopReminderOverlayCoordinator();
  await desktopOverlayCoordinator.initialize();

  await Future.wait<void>([
    settingsController.initialize(),
    todoController.initialize(),
  ]);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<SettingsController>.value(
          value: settingsController,
        ),
        ChangeNotifierProvider<TodoController>.value(value: todoController),
        ChangeNotifierProvider<TodoNotificationController>.value(
          value: notificationController,
        ),
        Provider<DesktopReminderOverlayCoordinator>.value(
          value: desktopOverlayCoordinator,
        ),
      ],
      child: const EveryTodoApp(),
    ),
  );

  await notificationController.initialize();
}
