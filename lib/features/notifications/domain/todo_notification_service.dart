import '../../todos/domain/todo_item.dart';
import 'todo_reminder.dart';

typedef TodoNotificationTapHandler = void Function(String todoId);
typedef UrgentLaunchHandler = void Function();

/// Platform boundary for reminders. Mobile systems use native notifications;
/// desktop systems use screen-level app overlays without system notifications.
abstract interface class TodoNotificationService {
  bool get supportsSystemNotifications;
  bool get supportsUrgentPermissions;
  bool get isAndroid;

  void setNotificationTapHandler(TodoNotificationTapHandler? handler);
  void setUrgentLaunchHandler(UrgentLaunchHandler? handler);

  Future<void> initialize();
  Future<bool> requestNotificationPermissions();
  Future<void> requestUrgentPermissions();
  Future<bool> isAccessibilityEnabled();
  Future<bool> consumeUrgentLaunchRequest();
  Future<String?> consumeNotificationLaunchTodoId();
  Future<void> cancelAll();
  Future<void> schedule(TodoReminder reminder);
  Future<void> showNow(TodoReminder reminder);
  Future<void> cancel(TodoItem todo);
}
