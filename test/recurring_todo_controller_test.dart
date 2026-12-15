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
          dueMinutes: 9 * 60 + 15,
          recurrence: TodoRecurrence.weekly(DateTime.wednesday),
          priority: TodoPriority.high,
          estimatedMinutes: 45,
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
      final next = controller.todos.singleWhere(
        (todo) => todo.id == 'next-weekly',
      );
      expect(next.estimatedMinutes, 45);
      expect(next.isUrgent, isTrue);
      expect(next.dueMinutes, 9 * 60 + 15);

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

  test(
    'reopening a recurring todo removes its pending next occurrence',
    () async {
      final generatedIds = <String>['next-1', 'next-2'];
      var generatedIndex = 0;
      final controller = TodoController(
        FakeTodoRepository(<TodoItem>[
          TodoItem(
            id: 'weekly',
            title: 'Weekly review',
            createdAt: DateTime(2026, 12, 1),
            dueDate: DateTime(2026, 12, 7),
            recurrence: TodoRecurrence.weekly(DateTime.monday),
          ),
        ]),
        now: () => now,
        idGenerator: () => generatedIds[generatedIndex++],
      );
      await controller.initialize();

      controller.toggleTodo('weekly');
      expect(controller.todos.length, 2);

      controller.toggleTodo('weekly');
      expect(controller.todos.length, 1);
      expect(controller.todos.single.id, 'weekly');
      expect(controller.todos.single.isCompleted, isFalse);

      controller.toggleTodo('weekly');
      expect(controller.todos.length, 2);
      expect(controller.todos.map((todo) => todo.id).toSet(), <String>{
        'weekly',
        'next-2',
      });
      expect(controller.todos.where((todo) => !todo.isCompleted).length, 1);
    },
  );

  test(
    'repeated complete and reopen cycles never accumulate duplicates',
    () async {
      var nextId = 0;
      final controller = TodoController(
        FakeTodoRepository(<TodoItem>[
          TodoItem(
            id: 'weekly',
            title: 'Weekly review',
            createdAt: DateTime(2026, 12, 1),
            dueDate: DateTime(2026, 12, 7),
            recurrence: TodoRecurrence.weekly(DateTime.monday),
          ),
        ]),
        now: () => now,
        idGenerator: () => 'cycle-${nextId++}',
      );
      await controller.initialize();

      for (var cycle = 0; cycle < 20; cycle++) {
        controller.toggleTodo('weekly');
        expect(controller.todos.length, 2, reason: 'complete cycle $cycle');
        controller.toggleTodo('weekly');
        expect(controller.todos.length, 1, reason: 'reopen cycle $cycle');
        expect(controller.todos.single.id, 'weekly');
      }

      await controller.flushWrites();
      expect(controller.todos.map((todo) => todo.id).toSet(), <String>{
        'weekly',
      });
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
