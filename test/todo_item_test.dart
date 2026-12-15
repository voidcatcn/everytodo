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
      dueMinutes: 14 * 60 + 30,
      createdAt: DateTime(2026, 12, 7, 9, 30),
      completedAt: DateTime(2026, 12, 7, 10),
      recurrence: TodoRecurrence.monthly(1),
      recurrenceSourceId: 'previous-occurrence',
      estimatedMinutes: 45,
    );

    final restored = TodoItem.fromJson(todo.toJson());

    expect(restored.id, todo.id);
    expect(restored.title, todo.title);
    expect(restored.note, todo.note);
    expect(restored.category, todo.category);
    expect(restored.priority, todo.priority);
    expect(restored.dueDate, todo.dueDate);
    expect(restored.dueMinutes, 14 * 60 + 30);
    expect(restored.createdAt, todo.createdAt);
    expect(restored.completedAt, todo.completedAt);
    expect(restored.recurrence, todo.recurrence);
    expect(restored.recurrenceSourceId, 'previous-occurrence');
    expect(restored.estimatedMinutes, 45);
    expect(restored.isUrgent, isTrue);
    expect(restored.toJson().containsKey('isUrgent'), isFalse);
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

  test('legacy todo data receives safe reminder defaults', () {
    final restored = TodoItem.fromJson(<String, dynamic>{
      'id': 'legacy',
      'title': '旧任务',
      'createdAt': '2026-12-07T10:00:00.000',
    });

    expect(restored.estimatedMinutes, 30);
    expect(restored.isUrgent, isFalse);
    expect(restored.dueMinutes, isNull);
  });

  test('legacy urgent records migrate to high priority', () {
    final restored = TodoItem.fromJson(<String, dynamic>{
      'id': 'legacy-urgent',
      'title': '旧紧急任务',
      'priority': 'normal',
      'isUrgent': true,
      'createdAt': '2026-12-07T10:00:00.000',
    });

    expect(restored.priority, TodoPriority.high);
    expect(restored.isUrgent, isTrue);
  });

  test('specific due time drives overdue precision', () {
    final todo = TodoItem(
      id: 'timed',
      title: '定时任务',
      createdAt: DateTime(2026, 12, 7),
      dueDate: DateTime(2026, 12, 7),
      dueMinutes: 10 * 60,
    );

    expect(todo.dueAt, DateTime(2026, 12, 7, 10));
    expect(todo.isOverdue(DateTime(2026, 12, 7, 9, 59)), isFalse);
    expect(todo.isOverdue(DateTime(2026, 12, 7, 10, 1)), isTrue);
  });
}
