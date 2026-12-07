extension DateTimeX on DateTime {
  DateTime get dateOnly => DateTime(year, month, day);

  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999);

  bool isSameDate(DateTime other) =>
      year == other.year && month == other.month && day == other.day;

  bool isBeforeDate(DateTime other) => dateOnly.isBefore(other.dateOnly);

  bool isAfterDate(DateTime other) => dateOnly.isAfter(other.dateOnly);
}

String friendlyDateLabel(DateTime date, {DateTime? relativeTo}) {
  final now = (relativeTo ?? DateTime.now()).dateOnly;
  final target = date.dateOnly;
  final difference = target.difference(now).inDays;

  if (difference == 0) return '今天';
  if (difference == 1) return '明天';
  if (difference == -1) return '昨天';
  if (difference > 1 && difference < 7) return '$difference 天后';
  if (difference < -1 && difference > -7) return '${-difference} 天前';

  const weekdays = <String>['一', '二', '三', '四', '五', '六', '日'];
  return '${date.month}月${date.day}日 周${weekdays[date.weekday - 1]}';
}

String fullDateLabel(DateTime date) {
  const weekdays = <String>['一', '二', '三', '四', '五', '六', '日'];
  return '${date.month}月${date.day}日 · 周${weekdays[date.weekday - 1]}';
}
