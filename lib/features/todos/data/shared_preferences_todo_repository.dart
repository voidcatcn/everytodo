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
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(TodoItem.fromJson)
          .toList(growable: false);
    } on FormatException {
      return null;
    }
  }

  @override
  Future<void> save(List<TodoItem> todos) async {
    final payload = todos.map((todo) => todo.toJson()).toList(growable: false);
    await _preferences.setString(_storageKey, jsonEncode(payload));
  }
}
