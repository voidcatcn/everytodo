import 'package:every_todo/features/todos/application/todo_controller.dart';
import 'package:every_todo/features/todos/application/todo_view.dart';
import 'package:every_todo/features/todos/domain/todo_draft.dart';
import 'package:every_todo/features/todos/domain/todo_item.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fakes.dart';

void main() {
  final now = DateTime(2026, 12, 7, 12);

  group('TodoController', () {
    test('groups today, upcoming, all and completed views', () async {
      final repository = FakeTodoRepository(<TodoItem>[
        _todo('today', dueDate: DateTime(2026, 12, 7)),
        _todo('overdue', dueDate: DateTime(2026, 12, 6)),
        _todo('upcoming', dueDate: DateTime(2026, 12, 9)),
        _todo('inbox'),
        _todo(
          'completed',
          dueDate: DateTime(2026, 12, 7),
          completedAt: DateTime(2026, 12, 7, 11),
        ),
      ]);
      final controller = TodoController(repository, now: () => now);
      await controller.initialize();

      expect(
        controller.visibleTodos(view: TodoView.today).map((todo) => todo.id),
        unorderedEquals(<String>['today', 'overdue']),
      );
      expect(
        controller.visibleTodos(view: TodoView.upcoming).map((todo) => todo.id),
        <String>['upcoming'],
      );
      expect(
        controller.visibleTodos(view: TodoView.all).map((todo) => todo.id),
        unorderedEquals(<String>['today', 'overdue', 'upcoming', 'inbox']),
      );
      expect(
        controller
            .visibleTodos(view: TodoView.completed)
            .map((todo) => todo.id),
        <String>['completed'],
      );
    });

    test('search and category filters compose', () async {
      final repository = FakeTodoRepository(<TodoItem>[
        _todo(
          'work-report',
          title: '写周报',
          category: TodoCategory.work,
          dueDate: DateTime(2026, 12, 7),
        ),
        _todo(
          'health-water',
          title: '喝水',
          note: '下午再来一杯',
          category: TodoCategory.health,
          dueDate: DateTime(2026, 12, 7),
        ),
      ]);
      final controller = TodoController(repository, now: () => now);
      await controller.initialize();

      final results = controller.visibleTodos(
        view: TodoView.today,
        query: '下午',
        category: TodoCategory.health,
      );

      expect(results.map((todo) => todo.id), <String>['health-water']);
    });

    test('completing today tasks updates progress and persists', () async {
      final repository = FakeTodoRepository(<TodoItem>[
        _todo('a', dueDate: DateTime(2026, 12, 7)),
        _todo('b', dueDate: DateTime(2026, 12, 7)),
      ]);
      final controller = TodoController(repository, now: () => now);
      await controller.initialize();

      final first = controller.toggleTodo('a');
      final second = controller.toggleTodo('b');
      await Future<void>.delayed(Duration.zero);

      expect(first.nowCompleted, isTrue);
      expect(second.nowCompleted, isTrue);
      expect(controller.todayProgress.completed, 2);
      expect(controller.todayProgress.total, 2);
      expect(controller.currentStreak, 1);
      expect(repository.stored?.every((todo) => todo.isCompleted), isTrue);
    });

    test('adds and updates todos through drafts', () async {
      final controller = TodoController(
        FakeTodoRepository(),
        now: () => now,
        idGenerator: () => 'generated',
      );
      await controller.initialize();

      controller.addTodo(
        const TodoDraft(
          title: '  写一个测试  ',
          category: TodoCategory.work,
          priority: TodoPriority.high,
          dueDate: null,
        ),
      );
      expect(controller.todos.single.title, '写一个测试');

      controller.updateTodo(
        'generated',
        const TodoDraft(title: '写完测试', dueDate: null),
      );
      expect(controller.todos.single.title, '写完测试');
      expect(controller.todos.single.priority, TodoPriority.normal);
    });
  });
}

TodoItem _todo(
  String id, {
  String? title,
  String note = '',
  TodoCategory category = TodoCategory.inbox,
  DateTime? dueDate,
  DateTime? completedAt,
}) {
  return TodoItem(
    id: id,
    title: title ?? id,
    note: note,
    category: category,
    dueDate: dueDate,
    createdAt: DateTime(2026, 12, 1),
    completedAt: completedAt,
  );
}
