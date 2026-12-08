import '../../../core/utils/date_time_x.dart';

enum TodoRecurrenceType { weekly, monthly }

class TodoRecurrence {
  const TodoRecurrence._({required this.type, this.weekday, this.monthDay});

  factory TodoRecurrence.weekly(int weekday) {
    assert(weekday >= DateTime.monday && weekday <= DateTime.sunday);
    return TodoRecurrence._(type: TodoRecurrenceType.weekly, weekday: weekday);
  }

  factory TodoRecurrence.monthly(int monthDay) {
    assert(monthDay >= 1 && monthDay <= 31);
    return TodoRecurrence._(
      type: TodoRecurrenceType.monthly,
      monthDay: monthDay,
    );
  }

  final TodoRecurrenceType type;
  final int? weekday;
  final int? monthDay;

  String get label {
    return switch (type) {
      TodoRecurrenceType.weekly => '每周${_weekdayLabel(weekday!)}',
      TodoRecurrenceType.monthly => '每月$monthDay日',
    };
  }

  DateTime nextOccurrence(DateTime from, {bool inclusive = false}) {
    final base = from.dateOnly;
    return switch (type) {
      TodoRecurrenceType.weekly => _nextWeekly(base, inclusive: inclusive),
      TodoRecurrenceType.monthly => _nextMonthly(base, inclusive: inclusive),
    };
  }

  DateTime _nextWeekly(DateTime base, {required bool inclusive}) {
    var delta = (weekday! - base.weekday) % DateTime.daysPerWeek;
    if (delta < 0) delta += DateTime.daysPerWeek;
    if (delta == 0 && !inclusive) delta = DateTime.daysPerWeek;
    return base.add(Duration(days: delta));
  }

  DateTime _nextMonthly(DateTime base, {required bool inclusive}) {
    var candidate = _dateForMonth(base.year, base.month, monthDay!);
    if (candidate.isBefore(base) ||
        (!inclusive && candidate.isAtSameMomentAs(base))) {
      final nextMonth = DateTime(base.year, base.month + 1);
      candidate = _dateForMonth(nextMonth.year, nextMonth.month, monthDay!);
    }
    return candidate;
  }

  DateTime _dateForMonth(int year, int month, int day) {
    final lastDay = DateTime(year, month + 1, 0).day;
    return DateTime(year, month, day.clamp(1, lastDay));
  }

  Map<String, Object?> toJson() => <String, Object?>{
    'type': type.name,
    'weekday': weekday,
    'monthDay': monthDay,
  };

  factory TodoRecurrence.fromJson(Map<String, dynamic> json) {
    final typeName = json['type'] as String?;
    return switch (TodoRecurrenceType.values.firstWhere(
      (value) => value.name == typeName,
      orElse: () => TodoRecurrenceType.weekly,
    )) {
      TodoRecurrenceType.weekly => TodoRecurrence.weekly(
        json['weekday'] as int? ?? DateTime.monday,
      ),
      TodoRecurrenceType.monthly => TodoRecurrence.monthly(
        json['monthDay'] as int? ?? 1,
      ),
    };
  }

  static String _weekdayLabel(int weekday) {
    return const <String>['一', '二', '三', '四', '五', '六', '日'][weekday - 1];
  }

  @override
  bool operator ==(Object other) {
    return other is TodoRecurrence &&
        other.type == type &&
        other.weekday == weekday &&
        other.monthDay == monthDay;
  }

  @override
  int get hashCode => Object.hash(type, weekday, monthDay);
}
