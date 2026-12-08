import 'package:every_todo/features/todos/application/todo_controller.dart';
import 'package:every_todo/features/todos/domain/todo_item.dart';
import 'package:every_todo/features/todos/domain/todo_recurrence.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fakes.dart';

void main() {
  final now = DateTime(2026, 12, 7, 12);

  test(
    'completing a recurring todo creates and can undo the next occurrence',
    () async {
      final repository = FakeTodoRepository(<TodoItem>[
        TodoItem(
          id: 'weekly',
          title: 'Weekly review',
          createdAt: DateTime(2026, 12, 1),
          dueDate: DateTime(2026, 12, 9),
          recurrence: TodoRecurrence.weekly(DateTime.wednesday),
        ),
      ]);
      final controller = TodoController(
        repository,
        now: () => now,
        idGenerator: () => 'next-weekly',
      );
      await controller.initialize();

      final result = controller.toggleTodo('weekly');

      expect(result.nowCompleted, isTrue);
      expect(result.nextOccurrenceId, 'next-weekly');
      expect(controller.todos.length, 2);
      expect(
        controller.todos
            .singleWhere((todo) => todo.id == 'next-weekly')
            .dueDate,
        DateTime(2026, 12, 16),
      );

      controller.undoCompletion(
        'weekly',
        nextOccurrenceId: result.nextOccurrenceId,
      );

      expect(controller.todos.length, 1);
      expect(controller.todos.single.isCompleted, isFalse);
    },
  );

  test(
    'overdue recurring todos schedule their next future occurrence',
    () async {
      final controller = TodoController(
        FakeTodoRepository(<TodoItem>[
          TodoItem(
            id: 'overdue',
            title: 'Late recurring task',
            createdAt: DateTime(2026, 11, 1),
            dueDate: DateTime(2026, 12, 2),
            recurrence: TodoRecurrence.weekly(DateTime.wednesday),
          ),
        ]),
        now: () => now,
        idGenerator: () => 'next-overdue',
      );
      await controller.initialize();

      controller.toggleTodo('overdue');

      expect(
        controller.todos
            .singleWhere((todo) => todo.id == 'next-overdue')
            .dueDate,
        DateTime(2026, 12, 9),
      );
    },
  );

  test('deleteTodos removes every selected task in one commit', () async {
    final repository = FakeTodoRepository(<TodoItem>[
      TodoItem(id: 'a', title: 'A', createdAt: now),
      TodoItem(id: 'b', title: 'B', createdAt: now),
      TodoItem(id: 'c', title: 'C', createdAt: now),
    ]);
    final controller = TodoController(repository, now: () => now);
    await controller.initialize();

    controller.deleteTodos(<String>{'a', 'c'});
    await Future<void>.delayed(Duration.zero);

    expect(controller.todos.map((todo) => todo.id), <String>['b']);
    expect(repository.stored?.map((todo) => todo.id), <String>['b']);
  });
}
