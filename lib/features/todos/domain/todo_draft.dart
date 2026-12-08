import 'todo_item.dart';
import 'todo_recurrence.dart';

class TodoDraft {
  const TodoDraft({
    required this.title,
    this.note = '',
    this.category = TodoCategory.inbox,
    this.priority = TodoPriority.normal,
    this.dueDate,
    this.recurrence,
  });

  final String title;
  final String note;
  final TodoCategory category;
  final TodoPriority priority;
  final DateTime? dueDate;
  final TodoRecurrence? recurrence;
}
