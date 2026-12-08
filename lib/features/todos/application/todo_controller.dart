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

  List<TodoItem> get todos => List<TodoItem>.unmodifiable(_todos);
  bool get isReady => _isReady;
  Object? get lastError => _lastError;

  Future<void> initialize() async {
    try {
      _todos = await _repository.load() ?? const <TodoItem>[];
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
      id: _idGenerator(),
      title: draft.title.trim(),
      note: draft.note.trim(),
      category: draft.category,
      priority: draft.priority,
      dueDate: draft.dueDate?.dateOnly,
      recurrence: draft.recurrence,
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
        recurrence: draft.recurrence,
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
      _todos = <TodoItem>[
        ..._todos.take(index),
        reopened,
        ..._todos.skip(index + 1),
      ];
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
        id: _idGenerator(),
        title: current.title,
        note: current.note,
        category: current.category,
        priority: current.priority,
        dueDate: recurrence.nextOccurrence(recurrenceBase),
        recurrence: recurrence,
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

  void _commit() {
    notifyListeners();
    final snapshot = List<TodoItem>.of(_todos, growable: false);
    _writeChain = _writeChain.then((_) async {
      try {
        await _repository.save(snapshot);
        _lastError = null;
      } catch (error) {
        _lastError = error;
      }
    });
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
    } else if (aDue != null) {
      return -1;
    } else if (bDue != null) {
      return 1;
    }

    return b.createdAt.compareTo(a.createdAt);
  }
}
