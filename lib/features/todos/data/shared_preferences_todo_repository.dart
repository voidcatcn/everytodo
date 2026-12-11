import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/todo_item.dart';
import '../domain/todo_repository.dart';

class SharedPreferencesTodoRepository implements TodoRepository {
  SharedPreferencesTodoRepository(this._preferences);

  static const String _storageKey = 'every_todo.todos.v1';
  static const String _backupKey = 'every_todo.todos.backup.v1';
  static const String _recoveryKey = 'every_todo.todos.recovery.v1';
  static const int _schemaVersion = 2;

  final SharedPreferences _preferences;
  int _nextRevision = 1;

  @override
  Future<List<TodoItem>?> load() async {
    final primaryRaw = _preferences.getString(_storageKey);
    final backupRaw = _preferences.getString(_backupKey);
    final candidates = <_StoredTodos>[
      ?_decodeNullable(primaryRaw),
      ?_decodeNullable(backupRaw),
    ];

    if (candidates.isEmpty) {
      final raw = primaryRaw ?? backupRaw;
      if (raw == null) return null;
      await _preserveRecoveryPayload(raw);
      throw StateError(
        'Stored todo data could not be decoded; a recovery copy was preserved.',
      );
    }

    for (final candidate in candidates) {
      if (candidate.hadInvalidRecords) {
        await _preserveRecoveryPayload(candidate.raw);
      }
    }
    candidates.sort((a, b) {
      if (a.hadInvalidRecords != b.hadInvalidRecords) {
        return a.hadInvalidRecords ? 1 : -1;
      }
      final revisionComparison = b.revision.compareTo(a.revision);
      if (revisionComparison != 0) return revisionComparison;
      return b.validRecordCount.compareTo(a.validRecordCount);
    });
    final selected = candidates.first;
    _nextRevision = selected.revision + 1;
    return List<TodoItem>.unmodifiable(selected.todos);
  }

  @override
  Future<void> save(List<TodoItem> todos) async {
    final payload = jsonEncode(<String, Object?>{
      'schema': _schemaVersion,
      'revision': _nextRevision++,
      'todos': todos.map((todo) => todo.toJson()).toList(growable: false),
    });

    // Keep two complete copies. If the app or storage fails between writes,
    // the newest valid revision remains recoverable on the next launch.
    await _writeVerified(_backupKey, payload);
    await _writeVerified(_storageKey, payload);
  }

  _StoredTodos? _decodeNullable(String? raw) {
    return raw == null ? null : _decode(raw);
  }

  _StoredTodos? _decode(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return _parseTodos(decoded, raw: raw, revision: 0);
      }
      if (decoded is! Map) return null;

      final todos = decoded['todos'];
      if (todos is! List) return null;
      final revision = decoded['revision'];
      return _parseTodos(
        todos,
        raw: raw,
        revision: revision is int && revision >= 0 ? revision : 0,
      );
    } catch (_) {
      return null;
    }
  }

  _StoredTodos _parseTodos(
    List<dynamic> entries, {
    required String raw,
    required int revision,
  }) {
    final todos = <TodoItem>[];
    var hadInvalidRecords = false;
    for (final entry in entries) {
      if (entry is! Map) {
        hadInvalidRecords = true;
        continue;
      }
      try {
        todos.add(TodoItem.fromJson(Map<String, dynamic>.from(entry)));
      } catch (_) {
        // Preserve the original payload for recovery instead of silently
        // discarding the entire local list.
        hadInvalidRecords = true;
      }
    }
    return _StoredTodos(
      todos: todos,
      raw: raw,
      revision: revision,
      validRecordCount: todos.length,
      hadInvalidRecords: hadInvalidRecords,
    );
  }

  Future<void> _writeVerified(String key, String payload) async {
    final didWrite = await _preferences.setString(key, payload);
    if (!didWrite || _preferences.getString(key) != payload) {
      throw StateError('Could not persist todo data to $key.');
    }
  }

  Future<void> _preserveRecoveryPayload(String? raw) async {
    if (raw == null || _preferences.getString(_recoveryKey) == raw) return;
    await _preferences.setString(_recoveryKey, raw);
  }
}

class _StoredTodos {
  const _StoredTodos({
    required this.todos,
    required this.raw,
    required this.revision,
    required this.validRecordCount,
    required this.hadInvalidRecords,
  });

  final List<TodoItem> todos;
  final String raw;
  final int revision;
  final int validRecordCount;
  final bool hadInvalidRecords;
}
