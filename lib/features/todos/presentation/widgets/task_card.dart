import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_motion.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/localization/date_labels.dart';
import '../../domain/todo_item.dart';
import '../todo_visuals.dart';

class TaskCard extends StatefulWidget {
  const TaskCard({
    super.key,
    required this.todo,
    required this.onToggle,
    required this.onEdit,
    this.onSelect,
    this.selectionMode = false,
    this.selected = false,
    this.now,
  });

  final TodoItem todo;
  final VoidCallback onToggle;
  final VoidCallback onEdit;
  final VoidCallback? onSelect;
  final bool selectionMode;
  final bool selected;
  final DateTime? now;

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final todo = widget.todo;
    final completed = todo.isCompleted;
    final overdue = todo.isOverdue(widget.now ?? DateTime.now());
    final palette = categoryPalette(todo.category, scheme);
    final motion = AppMotion.of(context);
    final l10n = context.l10n;
    final showEditButton = MediaQuery.sizeOf(context).width >= 600;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(28),
    );

    return RepaintBoundary(
      child: Material(
        key: ValueKey<String>('task-card-surface-${widget.todo.id}'),
        color: widget.selected
            ? scheme.secondaryContainer
            : completed
            ? scheme.surfaceContainer
            : scheme.surfaceContainerLow,
        elevation: _hovered ? 1 : 0,
        shadowColor: scheme.shadow,
        animationDuration: motion.standard,
        shape: shape,
        clipBehavior: Clip.antiAlias,
        child: MouseRegion(
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: InkWell(
            onTap: widget.selectionMode ? widget.onSelect : widget.onEdit,
            onLongPress: widget.onSelect,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 10, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (widget.selectionMode)
                    _SelectionIndicator(
                      selected: widget.selected,
                      onChanged: widget.onSelect,
                    )
                  else
                    _CompletionButton(
                      completed: completed,
                      onPressed: widget.onToggle,
                    ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          todo.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleMedium?.copyWith(
                            decoration: completed
                                ? TextDecoration.lineThrough
                                : null,
                            decorationColor: scheme.onSurfaceVariant,
                            color: completed
                                ? scheme.onSurfaceVariant
                                : scheme.onSurface,
                          ),
                        ),
                        if (todo.note.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            todo.note,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                        const SizedBox(height: 9),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            _MetaPill(
                              icon: todo.category.icon,
                              label: todo.category.localizedLabel(l10n),
                              background: palette.background,
                              foreground: palette.foreground,
                            ),
                            if (todo.dueDate case final dueDate?)
                              _MetaPill(
                                icon: overdue
                                    ? Icons.notifications_active_rounded
                                    : Icons.schedule_rounded,
                                label: overdue
                                    ? l10n.overdueDate(
                                        friendlyDateLabel(
                                          l10n,
                                          dueDate,
                                          localeName: l10n.localeName,
                                          relativeTo: widget.now,
                                        ),
                                      )
                                    : friendlyDateLabel(
                                        l10n,
                                        dueDate,
                                        localeName: l10n.localeName,
                                        relativeTo: widget.now,
                                      ),
                                background: overdue
                                    ? scheme.errorContainer
                                    : scheme.surfaceContainerHighest,
                                foreground: overdue
                                    ? scheme.onErrorContainer
                                    : scheme.onSurfaceVariant,
                              ),
                            if (todo.recurrence case final recurrence?)
                              _MetaPill(
                                icon: Icons.repeat_rounded,
                                label: recurrence.localizedLabel(l10n),
                                background: scheme.surfaceContainerHighest,
                                foreground: scheme.onSurfaceVariant,
                              ),
                            if (todo.priority == TodoPriority.high)
                              _MetaPill(
                                icon: Icons.bolt_rounded,
                                label: l10n.priorityBadge,
                                background: scheme.tertiaryContainer,
                                foreground: scheme.onTertiaryContainer,
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (!widget.selectionMode && showEditButton) ...[
                    const SizedBox(width: 4),
                    IconButton(
                      tooltip: l10n.editTask,
                      onPressed: widget.onEdit,
                      icon: const Icon(Icons.edit_outlined),
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SelectionIndicator extends StatelessWidget {
  const _SelectionIndicator({required this.selected, required this.onChanged});

  final bool selected;
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    return SizedBox.square(
      dimension: 48,
      child: Center(
        child: Transform.scale(
          scale: 1.08,
          child: Checkbox(
            value: selected,
            onChanged: onChanged == null ? null : (_) => onChanged!(),
            semanticLabel: selected ? l10n.deselectTask : l10n.selectTask,
            shape: const CircleBorder(),
            side: BorderSide(color: scheme.outlineVariant),
          ),
        ),
      ),
    );
  }
}

class _CompletionButton extends StatelessWidget {
  const _CompletionButton({required this.completed, required this.onPressed});

  final bool completed;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    return Tooltip(
      message: completed ? l10n.markIncomplete : l10n.completeTask,
      child: SizedBox.square(
        dimension: 48,
        child: Center(
          child: Transform.scale(
            scale: 1.08,
            child: Checkbox(
              value: completed,
              onChanged: (_) => onPressed(),
              semanticLabel: completed
                  ? l10n.markIncomplete
                  : l10n.completeTask,
              shape: const CircleBorder(),
              side: BorderSide(color: scheme.outlineVariant),
            ),
          ),
        ),
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({
    required this.icon,
    required this.label,
    required this.background,
    required this.foreground,
  });

  final IconData icon;
  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: background,
        shape: const StadiumBorder(),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: foreground),
            const SizedBox(width: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall
                  ?.copyWith(color: foreground),
            ),
          ],
        ),
      ),
    );
  }
}
