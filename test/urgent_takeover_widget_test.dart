import 'package:every_todo/app/every_todo_app.dart';
import 'package:every_todo/features/notifications/application/todo_notification_controller.dart';
import 'package:every_todo/features/notifications/data/desktop_overlay_coordinator_contract.dart';
import 'package:every_todo/features/settings/application/settings_controller.dart';
import 'package:every_todo/features/settings/domain/app_settings.dart';
import 'package:every_todo/features/todos/application/todo_controller.dart';
import 'package:every_todo/features/todos/domain/todo_item.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'support/fakes.dart';

void main() {
  testWidgets('urgent alerts use a full-screen takeover that Later can close', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final now = DateTime(2026, 12, 14, 10);
    final todoController = TodoController(
      FakeTodoRepository(<TodoItem>[
        TodoItem(
          id: 'urgent',
          title: '立即处理线上故障',
          dueDate: DateTime(2026, 12, 14),
          createdAt: DateTime(2026, 12, 1),
          priority: TodoPriority.high,
        ),
      ]),
    );
    final settingsController = SettingsController(
      FakeSettingsRepository(
        const AppSettings(languagePreference: AppLanguagePreference.zh),
      ),
    );
    await todoController.initialize();
    await settingsController.initialize();
    final notificationController = buildTestNotificationController(
      todoController,
      settingsController,
      now: () => now,
    );
    addTearDown(notificationController.dispose);
    await notificationController.initialize();
    final desktopOverlay = FakeDesktopReminderOverlayCoordinator();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<TodoController>.value(value: todoController),
          ChangeNotifierProvider<SettingsController>.value(
            value: settingsController,
          ),
          ChangeNotifierProvider<TodoNotificationController>.value(
            value: notificationController,
          ),
          Provider<DesktopReminderOverlayCoordinator>.value(
            value: desktopOverlay,
          ),
        ],
        child: const EveryTodoApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(Dialog), findsOneWidget);
    expect(find.text('立即处理线上故障'), findsWidgets);
    expect(find.text('稍后'), findsOneWidget);

    await tester.tap(find.text('稍后'));
    await tester.pumpAndSettle();

    expect(find.byType(Dialog), findsNothing);
    expect(notificationController.currentAlert, isNull);
  });

  testWidgets('desktop reminders appear as a left-sliding in-app card', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final now = DateTime(2026, 12, 14, 10);
    final todoController = TodoController(
      FakeTodoRepository(<TodoItem>[
        TodoItem(
          id: 'reminder',
          title: '整理发布说明',
          dueDate: DateTime(2026, 12, 14),
          createdAt: DateTime(2026, 12, 1),
          estimatedMinutes: 25,
        ),
      ]),
    );
    final settingsController = SettingsController(
      FakeSettingsRepository(
        const AppSettings(languagePreference: AppLanguagePreference.zh),
      ),
    );
    await todoController.initialize();
    await settingsController.initialize();
    final notificationController = buildTestNotificationController(
      todoController,
      settingsController,
      now: () => now,
    );
    addTearDown(notificationController.dispose);
    await notificationController.initialize();
    final desktopOverlay = FakeDesktopReminderOverlayCoordinator();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<TodoController>.value(value: todoController),
          ChangeNotifierProvider<SettingsController>.value(
            value: settingsController,
          ),
          ChangeNotifierProvider<TodoNotificationController>.value(
            value: notificationController,
          ),
          Provider<DesktopReminderOverlayCoordinator>.value(
            value: desktopOverlay,
          ),
        ],
        child: const EveryTodoApp(),
      ),
    );
    await tester.pumpAndSettle();

    final toast = find.byKey(const ValueKey<String>('reminder-toast-reminder'));
    expect(toast, findsOneWidget);
    expect(find.text('查看任务'), findsOneWidget);

    await tester.tap(find.text('稍后'));
    await tester.pumpAndSettle();

    expect(toast, findsNothing);
    expect(notificationController.currentAlert, isNull);
  });
}
