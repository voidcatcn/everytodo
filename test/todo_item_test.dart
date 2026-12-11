import 'package:every_todo/features/todos/domain/todo_item.dart';
import 'package:every_todo/features/todos/domain/todo_recurrence.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('TodoItem JSON round trip preserves task fields', () {
    final todo = TodoItem(
      id: 'task-1',
      title: '整理笔记',
      note: '把本周的阅读整理成卡片',
      category: TodoCategory.study,
      priority: TodoPriority.high,
      dueDate: DateTime(2026, 12, 8),
      createdAt: DateTime(2026, 12, 7, 9, 30),
      completedAt: DateTime(2026, 12, 7, 10),
      recurrence: TodoRecurrence.monthly(1),
      recurrenceSourceId: 'previous-occurrence',
    );

    final restored = TodoItem.fromJson(todo.toJson());

    expect(restored.id, todo.id);
    expect(restored.title, todo.title);
    expect(restored.note, todo.note);
    expect(restored.category, todo.category);
    expect(restored.priority, todo.priority);
    expect(restored.dueDate, todo.dueDate);
    expect(restored.createdAt, todo.createdAt);
    expect(restored.completedAt, todo.completedAt);
    expect(restored.recurrence, todo.recurrence);
    expect(restored.recurrenceSourceId, 'previous-occurrence');
  });

  test('copyWith can clear a completed state', () {
    final todo = TodoItem(
      id: 'task-1',
      title: '喝水',
      createdAt: DateTime(2026, 12, 7),
      completedAt: DateTime(2026, 12, 7, 10),
    );

    expect(todo.copyWith(completedAt: null).isCompleted, isFalse);
  });
}
