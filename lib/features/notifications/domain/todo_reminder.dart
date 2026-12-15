import '../../todos/domain/todo_item.dart';

/// Reminders use the task's specific local time when set. Date-only tasks keep
/// the existing 09:00 convention, then subtract the user's lead time.
const int todoReminderHour = 9;

class TodoReminder {
  const TodoReminder({required this.todo, required this.reminderAt});

  final TodoItem todo;
  final DateTime reminderAt;

  bool get isUrgent => todo.isUrgent;
  int get notificationId => todoNotificationIdFor(todo.id);
}

TodoReminder? reminderForTodo(TodoItem todo, {required int leadMinutes}) {
  final dueDate = todo.dueDate;
  if (dueDate == null) return null;

  final dueMinutes = todo.dueMinutes;
  final dueAt = DateTime(
    dueDate.year,
    dueDate.month,
    dueDate.day,
    dueMinutes == null ? todoReminderHour : dueMinutes ~/ 60,
    dueMinutes == null ? 0 : dueMinutes % 60,
  );
  return TodoReminder(
    todo: todo,
    reminderAt: dueAt.subtract(
      Duration(minutes: leadMinutes < 0 ? 0 : leadMinutes),
    ),
  );
}

int todoNotificationIdFor(String id) {
  var hash = 0x811c9dc5;
  for (final codeUnit in id.codeUnits) {
    hash ^= codeUnit;
    hash = (hash * 0x01000193) & 0x7fffffff;
  }
  return hash;
}
