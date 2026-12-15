import 'package:every_todo/features/settings/application/settings_controller.dart';
import 'package:every_todo/features/settings/domain/app_settings.dart';
import 'package:every_todo/features/notifications/domain/todo_reminder.dart';
import 'package:every_todo/features/todos/application/todo_controller.dart';
import 'package:every_todo/features/todos/domain/todo_item.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fakes.dart';

void main() {
  testWidgets('desktop reminders surface in-app without system notifications', (
    tester,
  ) async {
    final now = DateTime(2026, 12, 14, 10);
    final todo = _todo(dueDate: DateTime(2026, 12, 14));
    final service = FakeTodoNotificationService();
    final todoController = TodoController(FakeTodoRepository(<TodoItem>[todo]));
    final settingsController = SettingsController(
      FakeSettingsRepository(const AppSettings()),
    );
    await todoController.initialize();
    await settingsController.initialize();
    final controller = buildTestNotificationController(
      todoController,
      settingsController,
      notificationService: service,
      now: () => now,
    );
    addTearDown(controller.dispose);

    await controller.initialize();

    expect(controller.currentAlert?.todo.id, todo.id);
    expect(service.scheduled, isEmpty);
    expect(service.shownNow, isEmpty);
  });

  testWidgets(
    'system reminders schedule ahead and notification taps open them',
    (tester) async {
      final now = DateTime(2026, 12, 14, 7);
      final todo = _todo(
        dueDate: DateTime(2026, 12, 14),
        dueMinutes: 9 * 60 + 30,
      );
      final service = FakeTodoNotificationService(
        systemNotifications: true,
        android: true,
      );
      final todoController = TodoController(
        FakeTodoRepository(<TodoItem>[todo]),
      );
      final settingsController = SettingsController(
        FakeSettingsRepository(const AppSettings()),
      );
      await todoController.initialize();
      await settingsController.initialize();
      final controller = buildTestNotificationController(
        todoController,
        settingsController,
        notificationService: service,
        now: () => now,
      );
      addTearDown(controller.dispose);

      await controller.initialize();

      expect(service.permissionRequests, 1);
      expect(service.scheduled.single.todo.id, todo.id);
      expect(
        service.scheduled.single.reminderAt,
        DateTime(2026, 12, 14, 9, 20),
      );
      expect(controller.currentAlert, isNull);

      service.simulateNotificationTap(todo.id);
      expect(controller.currentAlert?.todo.id, todo.id);
    },
  );

  testWidgets('urgent accessibility launch requests an in-app takeover', (
    tester,
  ) async {
    final now = DateTime(2026, 12, 14, 10);
    final todo = _todo(dueDate: DateTime(2026, 12, 14), isUrgent: true);
    final service = FakeTodoNotificationService(
      systemNotifications: true,
      android: true,
    )..urgentLaunchRequested = true;
    final todoController = TodoController(FakeTodoRepository(<TodoItem>[todo]));
    final settingsController = SettingsController(
      FakeSettingsRepository(const AppSettings()),
    );
    await todoController.initialize();
    await settingsController.initialize();
    final controller = buildTestNotificationController(
      todoController,
      settingsController,
      notificationService: service,
      now: () => now,
    );
    addTearDown(controller.dispose);

    await controller.initialize();

    expect(controller.currentAlert?.todo.id, todo.id);
    expect(controller.currentAlert?.isUrgent, isTrue);
    expect(service.shownNow.single.todo.id, todo.id);
  });

  testWidgets('one reminder is not delivered twice after it is dismissed', (
    tester,
  ) async {
    final now = DateTime(2026, 12, 14, 10);
    final todo = _todo(dueDate: DateTime(2026, 12, 14));
    final service = FakeTodoNotificationService();
    final todoController = TodoController(FakeTodoRepository(<TodoItem>[todo]));
    final settingsController = SettingsController(
      FakeSettingsRepository(const AppSettings()),
    );
    await todoController.initialize();
    await settingsController.initialize();
    final controller = buildTestNotificationController(
      todoController,
      settingsController,
      notificationService: service,
      now: () => now,
    );
    addTearDown(controller.dispose);

    await controller.initialize();
    expect(controller.currentAlert?.todo.id, todo.id);
    controller.dismissCurrent();
    await controller.syncNow();

    expect(controller.currentAlert, isNull);
  });

  testWidgets('disabled reminders do not show or schedule anything', (
    tester,
  ) async {
    final now = DateTime(2026, 12, 14, 10);
    final todo = _todo(dueDate: DateTime(2026, 12, 14), isUrgent: true);
    final service = FakeTodoNotificationService(
      systemNotifications: true,
      android: true,
    );
    final todoController = TodoController(FakeTodoRepository(<TodoItem>[todo]));
    final settingsController = SettingsController(
      FakeSettingsRepository(const AppSettings(notificationsEnabled: false)),
    );
    await todoController.initialize();
    await settingsController.initialize();
    final controller = buildTestNotificationController(
      todoController,
      settingsController,
      notificationService: service,
      now: () => now,
    );
    addTearDown(controller.dispose);

    await controller.initialize();

    expect(controller.currentAlert, isNull);
    expect(service.scheduled, isEmpty);
    expect(service.shownNow, isEmpty);
  });

  testWidgets('desktop reminders can be re-enabled without system permission', (
    tester,
  ) async {
    final now = DateTime(2026, 12, 14, 10);
    final todo = _todo(dueDate: DateTime(2026, 12, 14));
    final service = FakeTodoNotificationService();
    final todoController = TodoController(FakeTodoRepository(<TodoItem>[todo]));
    final settingsController = SettingsController(
      FakeSettingsRepository(const AppSettings(notificationsEnabled: false)),
    );
    await todoController.initialize();
    await settingsController.initialize();
    final controller = buildTestNotificationController(
      todoController,
      settingsController,
      notificationService: service,
      now: () => now,
    );
    addTearDown(controller.dispose);
    await controller.initialize();

    final enabled = await controller.enableSystemNotifications();

    expect(enabled, isTrue);
    expect(settingsController.settings.notificationsEnabled, isTrue);
    expect(service.permissionRequests, 0);
    expect(controller.currentAlert?.todo.id, todo.id);
  });

  testWidgets('denied system notification permission disables reminders', (
    tester,
  ) async {
    final now = DateTime(2026, 12, 14, 10);
    final todo = _todo(dueDate: DateTime(2026, 12, 15), isUrgent: true);
    final service = FakeTodoNotificationService(
      systemNotifications: true,
      android: true,
      notificationPermissionGranted: false,
    );
    final todoController = TodoController(FakeTodoRepository(<TodoItem>[todo]));
    final settingsController = SettingsController(
      FakeSettingsRepository(const AppSettings()),
    );
    await todoController.initialize();
    await settingsController.initialize();
    final controller = buildTestNotificationController(
      todoController,
      settingsController,
      notificationService: service,
      now: () => now,
    );
    addTearDown(controller.dispose);

    await controller.initialize();

    expect(service.permissionRequests, 1);
    expect(settingsController.settings.notificationsEnabled, isFalse);
    expect(service.scheduled, isEmpty);
    expect(controller.currentAlert, isNull);
  });

  test('high priority is urgent and specific time controls the reminder', () {
    final todo = _todo(
      dueDate: DateTime(2026, 12, 14),
      dueMinutes: 14 * 60 + 30,
      isUrgent: true,
    );

    final reminder = reminderForTodo(todo, leadMinutes: 25)!;

    expect(todo.isUrgent, isTrue);
    expect(reminder.isUrgent, isTrue);
    expect(reminder.reminderAt, DateTime(2026, 12, 14, 14, 5));
  });
}

TodoItem _todo({
  required DateTime dueDate,
  bool isUrgent = false,
  int? dueMinutes,
}) {
  return TodoItem(
    id: 'notification-task',
    title: '提交方案',
    dueDate: dueDate,
    dueMinutes: dueMinutes,
    createdAt: DateTime(2026, 12, 1),
    estimatedMinutes: 45,
    priority: isUrgent ? TodoPriority.high : TodoPriority.normal,
  );
}
