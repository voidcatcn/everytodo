import 'package:intl/intl.dart';

import '../../core/utils/date_time_x.dart';
import '../../l10n/generated/app_localizations.dart';

String weekdayLongLabel(int weekday, String localeName) {
  return DateFormat.EEEE(localeName).format(_dateForWeekday(weekday));
}

String weekdayShortLabel(int weekday, String localeName) {
  return DateFormat.E(localeName).format(_dateForWeekday(weekday));
}

String friendlyDateLabel(
  AppLocalizations l10n,
  DateTime date, {
  required String localeName,
  DateTime? relativeTo,
}) {
  final now = (relativeTo ?? DateTime.now()).dateOnly;
  final target = date.dateOnly;
  final difference = target.difference(now).inDays;

  return switch (difference) {
    0 => l10n.dueToday,
    1 => l10n.dueTomorrow,
    -1 => l10n.yesterday,
    > 1 && < 7 => l10n.daysFromNow(difference),
    < -1 && > -7 => l10n.daysAgo(-difference),
    _ => DateFormat.MMMEd(localeName).format(target),
  };
}

String compactDateLabel(DateTime date, String localeName) {
  return DateFormat.MMMd(localeName).format(date);
}

DateTime _dateForWeekday(int weekday) {
  assert(weekday >= DateTime.monday && weekday <= DateTime.sunday);
  return DateTime(2024, 1, weekday);
}
