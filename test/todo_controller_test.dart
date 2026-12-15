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

    test('repairs duplicate persisted ids without dropping tasks', () async {
      final controller = TodoController(
        FakeTodoRepository(<TodoItem>[
          _todo('duplicate', title: 'First'),
          _todo('duplicate', title: 'Second'),
        ]),
        now: () => now,
        idGenerator: () => 'repaired',
      );
      await controller.initialize();

      expect(controller.todos.length, 2);
      expect(controller.todos.map((todo) => todo.title), <String>[
        'First',
        'Second',
      ]);
      expect(controller.todos.map((todo) => todo.id).toSet().length, 2);
    });

    test('skips generated id collisions', () async {
      final generatedIds = <String>['same', 'same', 'unique'];
      var generatedIndex = 0;
      final controller = TodoController(
        FakeTodoRepository(),
        now: () => now,
        idGenerator: () => generatedIds[generatedIndex++],
      );
      await controller.initialize();

      controller.addTodo(const TodoDraft(title: 'First'));
      controller.addTodo(const TodoDraft(title: 'Second'));

      expect(controller.todos.map((todo) => todo.id), <String>[
        'unique',
        'same',
      ]);
    });

    test('keeps failed writes pending and retries them', () async {
      final repository = FakeTodoRepository()..saveFailuresRemaining = 1;
      final controller = TodoController(
        repository,
        now: () => now,
        idGenerator: () => 'retry-task',
      );
      await controller.initialize();

      controller.addTodo(const TodoDraft(title: 'Do not lose me'));
      await controller.flushWrites();

      expect(controller.todos.single.title, 'Do not lose me');
      expect(controller.lastError, isNotNull);
      expect(controller.hasPendingWrite, isTrue);
      expect(repository.stored, isNull);

      await controller.retryPendingWrite();

      expect(controller.lastError, isNull);
      expect(controller.hasPendingWrite, isFalse);
      expect(repository.stored?.single.title, 'Do not lose me');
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
          dueMinutes: 9 * 60 + 30,
          estimatedMinutes: 45,
        ),
      );
      expect(controller.todos.single.title, '写一个测试');
      expect(controller.todos.single.estimatedMinutes, 45);
      expect(controller.todos.single.isUrgent, isTrue);
      expect(controller.todos.single.dueMinutes, isNull);

      controller.updateTodo(
        'generated',
        const TodoDraft(
          title: '写完测试',
          dueDate: null,
          dueMinutes: 10 * 60,
          estimatedMinutes: 60,
          priority: TodoPriority.normal,
        ),
      );
      expect(controller.todos.single.title, '写完测试');
      expect(controller.todos.single.priority, TodoPriority.normal);
      expect(controller.todos.single.estimatedMinutes, 60);
      expect(controller.todos.single.isUrgent, isFalse);
      expect(controller.todos.single.dueMinutes, isNull);
    });

    test('persists a specific due time with high-priority urgency', () async {
      final controller = TodoController(
        FakeTodoRepository(),
        now: () => now,
        idGenerator: () => 'scheduled',
      );
      await controller.initialize();

      controller.addTodo(
        TodoDraft(
          title: '定时发布',
          priority: TodoPriority.high,
          dueDate: DateTime(2026, 12, 8),
          dueMinutes: 14 * 60 + 30,
        ),
      );

      final todo = controller.todos.single;
      expect(todo.dueDate, DateTime(2026, 12, 8));
      expect(todo.dueMinutes, 14 * 60 + 30);
      expect(todo.dueAt, DateTime(2026, 12, 8, 14, 30));
      expect(todo.isUrgent, isTrue);
    });

    test(
      'sorts same-priority tasks by specific time with all-day last',
      () async {
        final controller = TodoController(
          FakeTodoRepository(<TodoItem>[
            _todo(
              'afternoon',
              dueDate: DateTime(2026, 12, 7),
              dueMinutes: 15 * 60,
            ),
            _todo('all-day', dueDate: DateTime(2026, 12, 7)),
            _todo(
              'morning',
              dueDate: DateTime(2026, 12, 7),
              dueMinutes: 9 * 60,
            ),
          ]),
          now: () => now,
        );
        await controller.initialize();

        final todays = controller
            .visibleTodos(view: TodoView.today)
            .map((todo) => todo.id)
            .toList();
        expect(todays, <String>['morning', 'afternoon', 'all-day']);
      },
    );
  });
}

TodoItem _todo(
  String id, {
  String? title,
  String note = '',
  TodoCategory category = TodoCategory.inbox,
  DateTime? dueDate,
  int? dueMinutes,
  DateTime? completedAt,
}) {
  return TodoItem(
    id: id,
    title: title ?? id,
    note: note,
    category: category,
    dueDate: dueDate,
    dueMinutes: dueMinutes,
    createdAt: DateTime(2026, 12, 1),
    completedAt: completedAt,
  );
}
