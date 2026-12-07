import 'package:material_ui/material_ui.dart';

import '../domain/todo_item.dart';

extension TodoCategoryVisuals on TodoCategory {
  IconData get icon => switch (this) {
    TodoCategory.inbox => Icons.inbox_rounded,
    TodoCategory.personal => Icons.wb_sunny_rounded,
    TodoCategory.work => Icons.work_rounded,
    TodoCategory.health => Icons.favorite_rounded,
    TodoCategory.study => Icons.auto_stories_rounded,
  };
}

extension TodoPriorityVisuals on TodoPriority {
  IconData get icon => switch (this) {
    TodoPriority.low => Icons.south_rounded,
    TodoPriority.normal => Icons.remove_rounded,
    TodoPriority.high => Icons.bolt_rounded,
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
