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
    },
  );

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

  test('corrupt JSON returns no persisted state', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'every_todo.todos.v1': '{broken',
      'every_todo.settings.v1': '{broken',
    });
    final preferences = await SharedPreferences.getInstance();

    expect(await SharedPreferencesTodoRepository(preferences).load(), isNull);
    expect(
      await SharedPreferencesSettingsRepository(preferences).load(),
      isNull,
    );
  });
}
