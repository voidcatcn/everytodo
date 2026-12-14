import '../../todos/domain/todo_item.dart';

/// Task dates currently have day precision. Reminders use 09:00 local time on
/// that date, then subtract the user's lead time.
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

  final dueAt = DateTime(
    dueDate.year,
    dueDate.month,
    dueDate.day,
    todoReminderHour,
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
