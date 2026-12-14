import '../../../core/utils/date_time_x.dart';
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
    this.completedAt,
    this.recurrence,
    this.recurrenceSourceId,
    this.estimatedMinutes = 30,
    this.isUrgent = false,
  });

  final String id;
  final String title;
  final String note;
  final TodoCategory category;
  final TodoPriority priority;
  final DateTime? dueDate;
  final DateTime createdAt;
  final DateTime? completedAt;
  final TodoRecurrence? recurrence;
  final String? recurrenceSourceId;
  final int estimatedMinutes;
  final bool isUrgent;

  bool get isCompleted => completedAt != null;
  bool get repeats => recurrence != null;

  bool isOverdue(DateTime now) {
    final due = dueDate;
    return !isCompleted && due != null && due.dateOnly.isBefore(now.dateOnly);
  }

  TodoItem copyWith({
    String? id,
    String? title,
    String? note,
    TodoCategory? category,
    TodoPriority? priority,
    Object? dueDate = _unset,
    Object? completedAt = _unset,
    Object? recurrence = _unset,
    Object? recurrenceSourceId = _unset,
    int? estimatedMinutes,
    bool? isUrgent,
  }) {
    return TodoItem(
      id: id ?? this.id,
      title: title ?? this.title,
      note: note ?? this.note,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      dueDate: identical(dueDate, _unset) ? this.dueDate : dueDate as DateTime?,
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
      isUrgent: isUrgent ?? this.isUrgent,
    );
  }

  Map<String, Object?> toJson() => <String, Object?>{
    'id': id,
    'title': title,
    'note': note,
    'category': category.name,
    'priority': priority.name,
    'dueDate': dueDate?.toIso8601String(),
    'createdAt': createdAt.toIso8601String(),
    'completedAt': completedAt?.toIso8601String(),
    'recurrence': recurrence?.toJson(),
    'recurrenceSourceId': recurrenceSourceId,
    'estimatedMinutes': estimatedMinutes,
    'isUrgent': isUrgent,
  };

  factory TodoItem.fromJson(Map<String, dynamic> json) {
    final categoryName = json['category'] as String?;
    final priorityName = json['priority'] as String?;
    final recurrenceJson = json['recurrence'];

    return TodoItem(
      id: json['id'] as String,
      title: json['title'] as String,
      note: json['note'] as String? ?? '',
      category: TodoCategory.values.firstWhere(
        (value) => value.name == categoryName,
        orElse: () => TodoCategory.inbox,
      ),
      priority: TodoPriority.values.firstWhere(
        (value) => value.name == priorityName,
        orElse: () => TodoPriority.normal,
      ),
      dueDate: _tryParseDate(json['dueDate']),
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
      isUrgent: json['isUrgent'] is bool ? json['isUrgent'] as bool : false,
    );
  }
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
