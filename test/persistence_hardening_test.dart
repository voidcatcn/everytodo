import 'dart:convert';

import 'package:every_todo/features/settings/data/shared_preferences_settings_repository.dart';
import 'package:every_todo/features/todos/data/shared_preferences_todo_repository.dart';
import 'package:every_todo/features/todos/domain/todo_item.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test(
    'todo repository skips malformed records and keeps valid tasks',
    () async {
      final valid = TodoItem(
        id: 'valid',
        title: 'Valid task',
        createdAt: DateTime(2026, 12, 8),
      ).toJson();
      SharedPreferences.setMockInitialValues(<String, Object>{
        'every_todo.todos.v1': jsonEncode(<Object>[
          valid,
          'not-a-map',
          <String, Object>{'id': 42},
        ]),
      });
      final preferences = await SharedPreferences.getInstance();

      final loaded = await SharedPreferencesTodoRepository(preferences).load();

      expect(loaded?.map((todo) => todo.id), <String>['valid']);
      expect(preferences.getString('every_todo.todos.recovery.v1'), isNotNull);
    },
  );

  test('todo repository recovers from a valid backup copy', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final preferences = await SharedPreferences.getInstance();
    final repository = SharedPreferencesTodoRepository(preferences);
    final todo = TodoItem(
      id: 'backed-up',
      title: 'Backed up task',
      createdAt: DateTime(2026, 12, 8),
    );

    await repository.save(<TodoItem>[todo]);
    await preferences.setString('every_todo.todos.v1', '{broken');

    final loaded = await SharedPreferencesTodoRepository(preferences).load();

    expect(loaded?.single.id, 'backed-up');
    expect(loaded?.single.title, 'Backed up task');
  });

  test(
    'prefers a complete backup over a partially corrupt newer copy',
    () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final preferences = await SharedPreferences.getInstance();
      final todos = <TodoItem>[
        TodoItem(id: 'a', title: 'First', createdAt: DateTime(2026, 12, 11)),
        TodoItem(id: 'b', title: 'Second', createdAt: DateTime(2026, 12, 11)),
      ];
      await SharedPreferencesTodoRepository(preferences).save(todos);

      await preferences.setString(
        'every_todo.todos.v1',
        jsonEncode(<String, Object?>{
          'schema': 2,
          'revision': 99,
          'todos': <Object?>[
            todos.first.toJson(),
            <String, Object?>{'id': 42},
          ],
        }),
      );

      final loaded = await SharedPreferencesTodoRepository(preferences).load();

      expect(loaded?.map((todo) => todo.id), <String>['a', 'b']);
      expect(
        preferences.getString('every_todo.todos.recovery.v1'),
        contains('revision'),
      );
    },
  );

  test('shared preferences round trip keeps 500 tasks exactly once', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final preferences = await SharedPreferences.getInstance();
    final todos = List<TodoItem>.generate(
      500,
      (index) => TodoItem(
        id: 'bulk-$index',
        title: 'Bulk task $index',
        createdAt: DateTime(2026, 12, 11, 9),
      ),
      growable: false,
    );

    await SharedPreferencesTodoRepository(preferences).save(todos);
    final loaded = await SharedPreferencesTodoRepository(preferences).load();

    expect(loaded?.length, 500);
    expect(loaded?.map((todo) => todo.id).toSet().length, 500);
    expect(loaded?.map((todo) => todo.title).toSet().length, 500);
    expect(
      loaded?.map((todo) => todo.toJson()).toList(),
      todos.map((todo) {
        return todo.toJson();
      }).toList(),
    );
  });

  test(
    'settings repository falls back safely for invalid value types',
    () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        'every_todo.settings.v1': jsonEncode(<String, Object?>{
          'themePreference': 7,
          'quickAnimations': 'yes',
          'hapticsEnabled': null,
        }),
      });
      final preferences = await SharedPreferences.getInstance();

      final loaded = await SharedPreferencesSettingsRepository(preferences)
          .load();

      expect(loaded?.themePreference.name, 'system');
      expect(loaded?.quickAnimations, isFalse);
      expect(loaded?.hapticsEnabled, isTrue);
    },
  );

  test('corrupt JSON is preserved and reported instead of discarded', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'every_todo.todos.v1': '{broken',
      'every_todo.settings.v1': '{broken',
    });
    final preferences = await SharedPreferences.getInstance();

    await expectLater(
      SharedPreferencesTodoRepository(preferences).load(),
      throwsStateError,
    );
    expect(preferences.getString('every_todo.todos.recovery.v1'), '{broken');
    expect(
      await SharedPreferencesSettingsRepository(preferences).load(),
      isNull,
    );
  });
}
