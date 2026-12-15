import 'todo_recurrence.dart';

enum TodoCategory { inbox, personal, work, health, study }

enum TodoPriority { low, normal, high }

const Object _unset = Object();

class TodoItem {
  const TodoItem({
    required this.id,
    required this.title,
    required this.createdAt,
    this.note = '',
    this.category = TodoCategory.inbox,
    this.priority = TodoPriority.normal,
    this.dueDate,
    this.dueMinutes,
    this.completedAt,
    this.recurrence,
    this.recurrenceSourceId,
    this.estimatedMinutes = 30,
  });

  final String id;
  final String title;
  final String note;
  final TodoCategory category;
  final TodoPriority priority;
  final DateTime? dueDate;
  final int? dueMinutes;
  final DateTime createdAt;
  final DateTime? completedAt;
  final TodoRecurrence? recurrence;
  final String? recurrenceSourceId;
  final int estimatedMinutes;

  bool get isCompleted => completedAt != null;
  bool get repeats => recurrence != null;
  bool get isUrgent => priority == TodoPriority.high;

  DateTime? get dueAt {
    final date = dueDate;
    final minutes = dueMinutes;
    if (date == null || minutes == null) return null;
    return DateTime(
      date.year,
      date.month,
      date.day,
      minutes ~/ 60,
      minutes % 60,
    );
  }

  DateTime? get dueDeadline {
    final date = dueDate;
    if (date == null) return null;
    return dueAt ?? DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
  }

  bool isOverdue(DateTime now) {
    final deadline = dueDeadline;
    return !isCompleted && deadline != null && deadline.isBefore(now);
  }

  TodoItem copyWith({
    String? id,
    String? title,
    String? note,
    TodoCategory? category,
    TodoPriority? priority,
    Object? dueDate = _unset,
    Object? dueMinutes = _unset,
    Object? completedAt = _unset,
    Object? recurrence = _unset,
    Object? recurrenceSourceId = _unset,
    int? estimatedMinutes,
  }) {
    return TodoItem(
      id: id ?? this.id,
      title: title ?? this.title,
      note: note ?? this.note,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      dueDate: identical(dueDate, _unset) ? this.dueDate : dueDate as DateTime?,
      dueMinutes: identical(dueMinutes, _unset)
          ? this.dueMinutes
          : dueMinutes as int?,
      createdAt: createdAt,
      completedAt: identical(completedAt, _unset)
          ? this.completedAt
          : completedAt as DateTime?,
      recurrence: identical(recurrence, _unset)
          ? this.recurrence
          : recurrence as TodoRecurrence?,
      recurrenceSourceId: identical(recurrenceSourceId, _unset)
          ? this.recurrenceSourceId
          : recurrenceSourceId as String?,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
    );
  }

  Map<String, Object?> toJson() => <String, Object?>{
    'id': id,
    'title': title,
    'note': note,
    'category': category.name,
    'priority': priority.name,
    'dueDate': dueDate?.toIso8601String(),
    'dueMinutes': dueMinutes,
    'createdAt': createdAt.toIso8601String(),
    'completedAt': completedAt?.toIso8601String(),
    'recurrence': recurrence?.toJson(),
    'recurrenceSourceId': recurrenceSourceId,
    'estimatedMinutes': estimatedMinutes,
  };

  factory TodoItem.fromJson(Map<String, dynamic> json) {
    final categoryName = json['category'] as String?;
    final priorityName = json['priority'] as String?;
    final legacyUrgent = json['isUrgent'] == true;
    final recurrenceJson = json['recurrence'];

    return TodoItem(
      id: json['id'] as String,
      title: json['title'] as String,
      note: json['note'] as String? ?? '',
      category: TodoCategory.values.firstWhere(
        (value) => value.name == categoryName,
        orElse: () => TodoCategory.inbox,
      ),
      priority: legacyUrgent
          ? TodoPriority.high
          : TodoPriority.values.firstWhere(
              (value) => value.name == priorityName,
              orElse: () => TodoPriority.normal,
            ),
      dueDate: _tryParseDate(json['dueDate']),
      dueMinutes: _tryParseDueMinutes(json['dueMinutes']),
      createdAt: _tryParseDate(json['createdAt']) ?? DateTime.now(),
      completedAt: _tryParseDate(json['completedAt']),
      recurrence: recurrenceJson is Map<String, dynamic>
          ? TodoRecurrence.fromJson(recurrenceJson)
          : null,
      recurrenceSourceId: json['recurrenceSourceId'] is String
          ? json['recurrenceSourceId'] as String
          : null,
      estimatedMinutes: json['estimatedMinutes'] is int
          ? json['estimatedMinutes'] as int
          : 30,
    );
  }
}

int? _tryParseDueMinutes(Object? value) {
  if (value is! int || value < 0 || value >= 24 * 60) return null;
  return value;
}

DateTime? _tryParseDate(Object? value) {
  if (value is! String || value.isEmpty) return null;
  return DateTime.tryParse(value);
}

extension TodoItemDateX on TodoItem {
  bool get hasDueDate => dueDate != null;

  DateTime get createdAtDate =>
      DateTime(createdAt.year, createdAt.month, createdAt.day);
}
