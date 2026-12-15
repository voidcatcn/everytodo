import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../core/utils/date_time_x.dart';
import '../../../core/utils/id_generator.dart';
import '../domain/todo_draft.dart';
import '../domain/todo_item.dart';
import '../domain/todo_repository.dart';
import 'todo_view.dart';

class TodoToggleResult {
  const TodoToggleResult({
    required this.todo,
    required this.nowCompleted,
    this.nextOccurrenceId,
  });

  final TodoItem todo;
  final bool nowCompleted;
  final String? nextOccurrenceId;
}

class TodayProgress {
  const TodayProgress({required this.completed, required this.total});

  final int completed;
  final int total;

  double get value => total == 0 ? 0 : completed / total;
}

class TodoController extends ChangeNotifier {
  TodoController(
    this._repository, {
    DateTime Function()? now,
    String Function()? idGenerator,
  }) : _now = now ?? DateTime.now,
       _idGenerator = idGenerator ?? generateTodoId;

  final TodoRepository _repository;
  final DateTime Function() _now;
  final String Function() _idGenerator;

  List<TodoItem> _todos = const <TodoItem>[];
  Future<void> _writeChain = Future<void>.value();
  bool _isReady = false;
  Object? _lastError;
  List<TodoItem>? _pendingSnapshot;
  int _commitVersion = 0;

  List<TodoItem> get todos => List<TodoItem>.unmodifiable(_todos);
  bool get isReady => _isReady;
  Object? get lastError => _lastError;
  bool get hasPendingWrite => _pendingSnapshot != null;

  Future<void> initialize() async {
    try {
      final loaded = await _repository.load() ?? const <TodoItem>[];
      _todos = _repairDuplicateIds(loaded);
    } catch (error) {
      _lastError = error;
      _todos = const <TodoItem>[];
    } finally {
      _isReady = true;
      notifyListeners();
    }
  }

  List<TodoItem> visibleTodos({
    required TodoView view,
    String query = '',
    TodoCategory? category,
  }) {
    final now = _now();
    final normalizedQuery = query.trim().toLowerCase();
    final filtered = _todos.where((todo) {
      if (category != null && todo.category != category) return false;

      if (normalizedQuery.isNotEmpty) {
        final haystack = '${todo.title} ${todo.note}'.toLowerCase();
        if (!haystack.contains(normalizedQuery)) return false;
      }

      final dueDate = todo.dueDate;
      return switch (view) {
        TodoView.today =>
          !todo.isCompleted &&
              dueDate != null &&
              !dueDate.dateOnly.isAfter(now.dateOnly),
        TodoView.upcoming =>
          !todo.isCompleted &&
              dueDate != null &&
              dueDate.dateOnly.isAfter(now.dateOnly),
        TodoView.all => !todo.isCompleted,
        TodoView.completed => todo.isCompleted,
      };
    }).toList();

    filtered.sort((a, b) => _compareTodos(a, b, view));
    return filtered;
  }

  int visibleCount({
    required TodoView view,
    String query = '',
    TodoCategory? category,
  }) {
    return visibleTodos(view: view, query: query, category: category).length;
  }

  TodayProgress get todayProgress {
    final now = _now();
    final relevant = _todos
        .where((todo) {
          final due = todo.dueDate;
          return due != null && !due.dateOnly.isAfter(now.dateOnly);
        })
        .toList(growable: false);
    return TodayProgress(
      completed: relevant.where((todo) => todo.isCompleted).length,
      total: relevant.length,
    );
  }

  int get completedTodayCount {
    final now = _now();
    return _todos
        .where((todo) => todo.completedAt?.isSameDate(now) ?? false)
        .length;
  }

  int get currentStreak {
    final completedDates = _todos
        .map((todo) => todo.completedAt?.dateOnly)
        .whereType<DateTime>()
        .toSet();
    if (completedDates.isEmpty) return 0;

    final now = _now().dateOnly;
    var cursor = completedDates.contains(now)
        ? now
        : now.subtract(const Duration(days: 1));
    var streak = 0;

    while (completedDates.contains(cursor)) {
      streak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }

  TodoItem addTodo(TodoDraft draft) {
    final now = _now();
    final todo = TodoItem(
      id: _nextUniqueId(),
      title: draft.title.trim(),
      note: draft.note.trim(),
      category: draft.category,
      priority: draft.priority,
      dueDate: draft.dueDate?.dateOnly,
      dueMinutes: draft.dueDate == null ? null : draft.dueMinutes,
      recurrence: draft.recurrence,
      estimatedMinutes: draft.estimatedMinutes,
      createdAt: now,
    );
    _todos = <TodoItem>[todo, ..._todos];
    _commit();
    return todo;
  }

  void updateTodo(String id, TodoDraft draft) {
    _replace(
      id,
      (todo) => todo.copyWith(
        title: draft.title.trim(),
        note: draft.note.trim(),
        category: draft.category,
        priority: draft.priority,
        dueDate: draft.dueDate?.dateOnly,
        dueMinutes: draft.dueDate == null ? null : draft.dueMinutes,
        recurrence: draft.recurrence,
        recurrenceSourceId: null,
        estimatedMinutes: draft.estimatedMinutes,
      ),
    );
  }

  TodoToggleResult toggleTodo(String id) {
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index == -1) {
      throw StateError('Todo $id was not found.');
    }

    final current = _todos[index];
    if (current.isCompleted) {
      final reopened = current.copyWith(completedAt: null);
      _todos = _todos
          .map((todo) => todo.id == current.id ? reopened : todo)
          .where(
            (todo) => todo.isCompleted || todo.recurrenceSourceId != current.id,
          )
          .toList(growable: false);
      _commit();
      return TodoToggleResult(todo: reopened, nowCompleted: false);
    }

    final now = _now();
    final completed = current.copyWith(completedAt: now);
    TodoItem? nextOccurrence;

    if (current.recurrence case final recurrence?) {
      final dueDate = current.dueDate;
      final recurrenceBase = dueDate != null && dueDate.isAfter(now)
          ? dueDate
          : now;
      nextOccurrence = TodoItem(
        id: _nextUniqueId(),
        title: current.title,
        note: current.note,
        category: current.category,
        priority: current.priority,
        dueDate: recurrence.nextOccurrence(recurrenceBase),
        dueMinutes: current.dueMinutes,
        recurrence: recurrence,
        recurrenceSourceId: current.id,
        estimatedMinutes: current.estimatedMinutes,
        createdAt: now,
      );
    }

    _todos = <TodoItem>[
      ..._todos.take(index),
      completed,
      ?nextOccurrence,
      ..._todos.skip(index + 1),
    ];
    _commit();
    return TodoToggleResult(
      todo: completed,
      nowCompleted: true,
      nextOccurrenceId: nextOccurrence?.id,
    );
  }

  void undoCompletion(String id, {String? nextOccurrenceId}) {
    var nextTodos = _todos;
    if (nextOccurrenceId != null) {
      nextTodos = nextTodos
          .where((todo) => todo.id != nextOccurrenceId)
          .toList(growable: false);
    }

    final index = nextTodos.indexWhere((todo) => todo.id == id);
    if (index == -1) return;
    final reopened = nextTodos[index].copyWith(completedAt: null);
    _todos = <TodoItem>[
      ...nextTodos.take(index),
      reopened,
      ...nextTodos.skip(index + 1),
    ];
    _commit();
  }

  void deleteTodo(String id) {
    _todos = _todos.where((todo) => todo.id != id).toList(growable: false);
    _commit();
  }

  void deleteTodos(Iterable<String> ids) {
    final selected = ids.toSet();
    if (selected.isEmpty) return;
    _todos = _todos
        .where((todo) => !selected.contains(todo.id))
        .toList(growable: false);
    _commit();
  }

  List<TodoItem> _repairDuplicateIds(List<TodoItem> todos) {
    final seen = <String>{};
    final repaired = <TodoItem>[];
    for (final todo in todos) {
      if (todo.id.isNotEmpty && seen.add(todo.id)) {
        repaired.add(todo);
        continue;
      }
      final id = _nextUniqueId(reserved: seen);
      repaired.add(todo.copyWith(id: id));
    }
    return List<TodoItem>.unmodifiable(repaired);
  }

  String _nextUniqueId({Set<String>? reserved}) {
    final used = reserved ?? _todos.map((todo) => todo.id).toSet();
    for (var attempt = 0; attempt < 32; attempt++) {
      final candidate = _idGenerator();
      if (candidate.isNotEmpty && used.add(candidate)) return candidate;
    }

    var suffix = 0;
    String candidate;
    do {
      candidate = '${_now().microsecondsSinceEpoch}-recovered-$suffix';
      suffix++;
    } while (used.contains(candidate));
    return candidate;
  }

  void _replace(String id, TodoItem Function(TodoItem todo) transform) {
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index == -1) return;
    _todos = <TodoItem>[
      ..._todos.take(index),
      transform(_todos[index]),
      ..._todos.skip(index + 1),
    ];
    _commit();
  }

  Future<void> flushWrites() => _writeChain;

  Future<void> retryPendingWrite() {
    final snapshot = _pendingSnapshot;
    if (snapshot == null) return _writeChain;
    final version = _commitVersion;
    _writeChain = _writeChain.then((_) => _saveSnapshot(snapshot, version));
    return _writeChain;
  }

  void _commit() {
    notifyListeners();
    final snapshot = List<TodoItem>.of(_todos, growable: false);
    final version = ++_commitVersion;
    _pendingSnapshot = snapshot;
    _writeChain = _writeChain.then((_) => _saveSnapshot(snapshot, version));
  }

  Future<void> _saveSnapshot(List<TodoItem> snapshot, int version) async {
    try {
      await _repository.save(snapshot);
      if (identical(_pendingSnapshot, snapshot) && version == _commitVersion) {
        final hadError = _lastError != null;
        _pendingSnapshot = null;
        _lastError = null;
        if (hadError) notifyListeners();
      }
    } catch (error) {
      if (identical(_pendingSnapshot, snapshot) && version == _commitVersion) {
        _lastError = error;
        notifyListeners();
      }
    }
  }

  int _compareTodos(TodoItem a, TodoItem b, TodoView view) {
    if (view == TodoView.completed) {
      return (b.completedAt ?? b.createdAt).compareTo(
        a.completedAt ?? a.createdAt,
      );
    }

    final priorityComparison = b.priority.index.compareTo(a.priority.index);
    if (priorityComparison != 0) return priorityComparison;

    final aDue = a.dueDate;
    final bDue = b.dueDate;
    if (aDue != null && bDue != null) {
      final dateComparison = aDue.compareTo(bDue);
      if (dateComparison != 0) return dateComparison;
      final timeComparison = (a.dueMinutes ?? 24 * 60).compareTo(
        b.dueMinutes ?? 24 * 60,
      );
      if (timeComparison != 0) return timeComparison;
    } else if (aDue != null) {
      return -1;
    } else if (bDue != null) {
      return 1;
    }

    return b.createdAt.compareTo(a.createdAt);
  }
}
