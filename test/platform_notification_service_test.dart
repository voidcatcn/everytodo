import 'package:every_todo/features/notifications/data/platform_notification_service.dart';
import 'package:every_todo/features/notifications/domain/todo_reminder.dart';
import 'package:every_todo/features/todos/domain/todo_item.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('every_todo/notifications_ohos');

  test(
    'HarmonyOS notification channel schedules and cancels reminders',
    () async {
      final calls = <MethodCall>[];
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            calls.add(call);
            return switch (call.method) {
              'isAvailable' => true,
              'requestPermissions' => true,
              _ => null,
            };
          });
      addTearDown(() {
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null);
      });

      final service = PlatformNotificationService();
      await service.initialize();
      expect(service.supportsSystemNotifications, isTrue);
      expect(await service.requestNotificationPermissions(), isTrue);

      final todo = TodoItem(
        id: 'ohos-task',
        title: '鸿蒙提醒',
        dueDate: DateTime(2027, 1, 1),
        createdAt: DateTime(2026, 12, 1),
        priority: TodoPriority.high,
        dueMinutes: 9 * 60 + 30,
      );
      final reminder = reminderForTodo(todo, leadMinutes: 10)!;
      await service.schedule(reminder);
      await service.showNow(reminder);
      await service.cancel(todo);
      await service.cancelAll();

      expect(
        calls.map((call) => call.method),
        containsAll(<String>[
          'isAvailable',
          'requestPermissions',
          'zonedSchedule',
          'show',
          'cancel',
          'cancelAll',
        ]),
      );
      final scheduled = calls.singleWhere(
        (call) => call.method == 'zonedSchedule',
      );
      final arguments = scheduled.arguments as Map<Object?, Object?>;
      expect(
        arguments['scheduledDate'],
        reminder.reminderAt.millisecondsSinceEpoch,
      );
      expect(arguments['payload'], 'ohos-task');
    },
  );
}
