import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../../shared/localization/date_labels.dart';
import '../application/todo_view.dart';
import '../domain/todo_item.dart';
import '../domain/todo_recurrence.dart';

extension TodoCategoryVisuals on TodoCategory {
  IconData get icon => switch (this) {
    TodoCategory.inbox => Icons.inbox_rounded,
    TodoCategory.personal => Icons.wb_sunny_rounded,
    TodoCategory.work => Icons.work_rounded,
    TodoCategory.health => Icons.favorite_rounded,
    TodoCategory.study => Icons.auto_stories_rounded,
  };

  String localizedLabel(AppLocalizations l10n) => switch (this) {
    TodoCategory.inbox => l10n.categoryInbox,
    TodoCategory.personal => l10n.categoryPersonal,
    TodoCategory.work => l10n.categoryWork,
    TodoCategory.health => l10n.categoryHealth,
    TodoCategory.study => l10n.categoryStudy,
  };
}

extension TodoPriorityVisuals on TodoPriority {
  IconData get icon => switch (this) {
    TodoPriority.low => Icons.south_rounded,
    TodoPriority.normal => Icons.remove_rounded,
    TodoPriority.high => Icons.bolt_rounded,
  };

  String localizedLabel(AppLocalizations l10n) => switch (this) {
    TodoPriority.low => l10n.priorityLow,
    TodoPriority.normal => l10n.priorityNormal,
    TodoPriority.high => l10n.priorityHigh,
  };
}

extension TodoViewLocalization on TodoView {
  String localizedTitle(AppLocalizations l10n) => switch (this) {
    TodoView.today => l10n.tasksTodayTitle,
    TodoView.upcoming => l10n.tasksUpcomingTitle,
    TodoView.all => l10n.tasksAllTitle,
    TodoView.completed => l10n.tasksCompletedTitle,
  };
}

extension TodoRecurrenceLocalization on TodoRecurrence {
  String localizedLabel(AppLocalizations l10n) => switch (type) {
    TodoRecurrenceType.weekly => l10n.recurrenceWeekly(
      weekdayShortLabel(weekday!, l10n.localeName),
    ),
    TodoRecurrenceType.monthly => l10n.recurrenceMonthly(monthDay!),
  };
}

class CategoryPalette {
  const CategoryPalette({required this.background, required this.foreground});

  final Color background;
  final Color foreground;
}

CategoryPalette categoryPalette(TodoCategory category, ColorScheme scheme) {
  return switch (category) {
    TodoCategory.inbox || TodoCategory.health => CategoryPalette(
      background: scheme.secondaryContainer,
      foreground: scheme.onSecondaryContainer,
    ),
    TodoCategory.personal || TodoCategory.study => CategoryPalette(
      background: scheme.tertiaryContainer,
      foreground: scheme.onTertiaryContainer,
    ),
    TodoCategory.work => CategoryPalette(
      background: scheme.primaryContainer,
      foreground: scheme.onPrimaryContainer,
    ),
  };
}
