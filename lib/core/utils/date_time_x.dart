extension DateTimeX on DateTime {
  DateTime get dateOnly => DateTime(year, month, day);

  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999);

  bool isSameDate(DateTime other) =>
      year == other.year && month == other.month && day == other.day;

  bool isBeforeDate(DateTime other) => dateOnly.isBefore(other.dateOnly);

  bool isAfterDate(DateTime other) => dateOnly.isAfter(other.dateOnly);
}
