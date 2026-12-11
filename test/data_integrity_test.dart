import 'dart:math';

import 'package:every_todo/features/todos/application/todo_controller.dart';
import 'package:every_todo/features/todos/domain/todo_draft.dart';
import 'package:every_todo/features/todos/domain/todo_item.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fakes.dart';

void main() {
  test(
    'randomized task lifecycle preserves exactly the expected ids',
    () async {
      final random = Random(20261211);
      final repository = FakeTodoRepository();
      var nextId = 0;
      final controller = TodoController(
        repository,
        now: () => DateTime(2026, 12, 11, 9),
        idGenerator: () => 'task-${nextId++}',
      );
      await controller.initialize();

      final expectedIds = <String>{};
      final expectedTitles = <String, String>{};

      for (var step = 0; step < 500; step++) {
        final existing = expectedIds.toList(growable: false);
        final action = random.nextInt(5);

        if (action == 0 || existing.isEmpty) {
          final title = 'Task $nextId';
          final todo = controller.addTodo(TodoDraft(title: title));
          expectedIds.add(todo.id);
          expectedTitles[todo.id] = title;
        } else if (action == 1) {
          final id = existing[random.nextInt(existing.length)];
          final title = 'Updated $step';
          controller.updateTodo(
            id,
            TodoDraft(
              title: title,
              note: 'note $step',
              category: TodoCategory
                  .values[random.nextInt(TodoCategory.values.length)],
              priority: TodoPriority
                  .values[random.nextInt(TodoPriority.values.length)],
              dueDate: DateTime(2026, 12, 1 + random.nextInt(31)),
            ),
          );
          expectedTitles[id] = title;
        } else if (action == 2) {
          final id = existing[random.nextInt(existing.length)];
          controller.toggleTodo(id);
        } else if (action == 3) {
          final id = existing[random.nextInt(existing.length)];
          controller.deleteTodo(id);
          expectedIds.remove(id);
          expectedTitles.remove(id);
        } else {
          final removeCount = 1 + random.nextInt(min(3, existing.length));
          final removed = <String>{};
          while (removed.length < removeCount) {
            removed.add(existing[random.nextInt(existing.length)]);
          }
          controller.deleteTodos(removed);
          expectedIds.removeAll(removed);
          for (final id in removed) {
            expectedTitles.remove(id);
          }
        }

        await controller.flushWrites();
        final actualIds = controller.todos.map((todo) => todo.id).toList();
        expect(actualIds.length, expectedIds.length, reason: 'step $step');
        expect(actualIds.toSet(), expectedIds, reason: 'step $step');
        expect(
          repository.stored?.map((todo) => todo.id).toSet(),
          expectedIds,
          reason: 'persisted snapshot at step $step',
        );
        expect(
          controller.todos.map((todo) => todo.id).toSet().length,
          controller.todos.length,
          reason: 'duplicate id at step $step',
        );
        for (final todo in controller.todos) {
          expect(todo.title, expectedTitles[todo.id], reason: 'step $step');
        }
      }

      final reloaded = TodoController(FakeTodoRepository(repository.stored));
      await reloaded.initialize();

      expect(reloaded.todos.length, controller.todos.length);
      expect(
        reloaded.todos.map((todo) => todo.toJson()).toList(),
        controller.todos.map((todo) => todo.toJson()).toList(),
      );
    },
  );

  test('bulk storage round trip keeps every task exactly once', () async {
    final repository = FakeTodoRepository();
    var nextId = 0;
    final controller = TodoController(
      repository,
      now: () => DateTime(2026, 12, 11, 9),
      idGenerator: () => 'bulk-${nextId++}',
    );
    await controller.initialize();

    for (var index = 0; index < 500; index++) {
      controller.addTodo(TodoDraft(title: 'Bulk task $index'));
    }
    await controller.flushWrites();

    expect(controller.todos.length, 500);
    expect(controller.todos.map((todo) => todo.id).toSet().length, 500);
    expect(repository.stored?.length, 500);

    final reloaded = TodoController(FakeTodoRepository(repository.stored));
    await reloaded.initialize();

    expect(reloaded.todos.length, 500);
    expect(
      reloaded.todos.map((todo) => todo.id).toSet(),
      controller.todos.map((todo) => todo.id).toSet(),
    );
  });
}
