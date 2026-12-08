import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/todo_item.dart';
import '../domain/todo_repository.dart';

class SharedPreferencesTodoRepository implements TodoRepository {
  const SharedPreferencesTodoRepository(this._preferences);

  static const String _storageKey = 'every_todo.todos.v1';

  final SharedPreferences _preferences;

  @override
  Future<List<TodoItem>?> load() async {
    final raw = _preferences.getString(_storageKey);
    if (raw == null) return null;

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return null;

      final todos = <TodoItem>[];
      for (final entry in decoded) {
        if (entry is! Map) continue;
        try {
          todos.add(TodoItem.fromJson(Map<String, dynamic>.from(entry)));
        } catch (_) {
          // Skip one corrupted record instead of losing the whole local list.
        }
      }
      return todos;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> save(List<TodoItem> todos) async {
    final payload = todos.map((todo) => todo.toJson()).toList(growable: false);
    await _preferences.setString(_storageKey, jsonEncode(payload));
  }
}
