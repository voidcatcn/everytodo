import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_motion.dart';
import '../../../../shared/layout/app_layout.dart';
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
    this.watch = false,
  });

  final TodoItem todo;
  final VoidCallback onToggle;
  final VoidCallback onEdit;
  final VoidCallback? onSelect;
  final bool selectionMode;
  final bool selected;
  final DateTime? now;
  final bool watch;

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
    final layout = AppLayoutMetrics.of(context);
    final watch = widget.watch;
    final showEditButton = !watch && MediaQuery.sizeOf(context).width >= 600;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(layout.cardRadius),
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
              padding: watch
                  ? const EdgeInsets.fromLTRB(8, 8, 8, 10)
                  : const EdgeInsets.fromLTRB(12, 12, 10, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (widget.selectionMode)
                    _SelectionIndicator(
                      selected: widget.selected,
                      onChanged: widget.onSelect,
                      watch: watch,
                    )
                  else
                    _CompletionButton(
                      key: ValueKey<String>('complete-task-${widget.todo.id}'),
                      completed: completed,
                      onPressed: widget.onToggle,
                      watch: watch,
                    ),
                  SizedBox(width: watch ? 6 : 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          todo.title,
                          maxLines: watch ? 3 : 2,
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
                            maxLines: watch ? 2 : 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                        const SizedBox(height: 9),
                        Wrap(
                          spacing: watch ? 4 : 6,
                          runSpacing: watch ? 4 : 6,
                          children: [
                            _MetaPill(
                              watch: watch,
                              icon: todo.category.icon,
                              label: todo.category.localizedLabel(l10n),
                              background: palette.background,
                              foreground: palette.foreground,
                            ),
                            if (todo.dueDate case final dueDate?)
                              ..._buildDueMetaPills(
                                context,
                                l10n,
                                dueDate,
                                overdue,
                                scheme,
                              ),
                            if (todo.recurrence case final recurrence?)
                              _MetaPill(
                                watch: watch,
                                icon: Icons.repeat_rounded,
                                label: recurrence.localizedLabel(l10n),
                                background: scheme.surfaceContainerHighest,
                                foreground: scheme.onSurfaceVariant,
                              ),
                            if (todo.priority == TodoPriority.high)
                              _MetaPill(
                                watch: watch,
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

  List<Widget> _buildDueMetaPills(
    BuildContext context,
    AppLocalizations l10n,
    DateTime dueDate,
    bool overdue,
    ColorScheme scheme,
  ) {
    final date = friendlyDateLabel(
      l10n,
      dueDate,
      localeName: l10n.localeName,
      relativeTo: widget.now,
    );
    final minutes = widget.todo.dueMinutes;
    final dateBackground = overdue
        ? scheme.errorContainer
        : scheme.surfaceContainerHighest;
    final dateForeground = overdue
        ? scheme.onErrorContainer
        : scheme.onSurfaceVariant;

    if (widget.watch && minutes != null) {
      final time = TimeOfDay(
        hour: minutes ~/ 60,
        minute: minutes % 60,
      ).format(context);
      return <Widget>[
        _MetaPill(
          watch: true,
          icon: overdue
              ? Icons.notifications_active_rounded
              : Icons.calendar_today_rounded,
          label: overdue ? l10n.overdueDate(date) : date,
          background: dateBackground,
          foreground: dateForeground,
        ),
        _MetaPill(
          watch: true,
          icon: Icons.schedule_rounded,
          label: time,
          background: scheme.surfaceContainerHighest,
          foreground: scheme.onSurfaceVariant,
        ),
      ];
    }

    final label = minutes == null
        ? date
        : '$date · ${TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60).format(context)}';
    return <Widget>[
      _MetaPill(
        watch: widget.watch,
        icon: overdue
            ? Icons.notifications_active_rounded
            : Icons.schedule_rounded,
        label: overdue ? l10n.overdueDate(label) : label,
        background: dateBackground,
        foreground: dateForeground,
      ),
    ];
  }
}

class _SelectionIndicator extends StatelessWidget {
  const _SelectionIndicator({
    required this.selected,
    required this.onChanged,
    this.watch = false,
  });

  final bool selected;
  final VoidCallback? onChanged;
  final bool watch;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    return SizedBox.square(
      dimension: watch ? 64 : 48,
      child: Center(
        child: Transform.scale(
          scale: watch ? 1.26 : 1.08,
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
  const _CompletionButton({
    super.key,
    required this.completed,
    required this.onPressed,
    this.watch = false,
  });

  final bool completed;
  final VoidCallback onPressed;
  final bool watch;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    return Tooltip(
      message: completed ? l10n.markIncomplete : l10n.completeTask,
      child: SizedBox.square(
        dimension: watch ? 64 : 48,
        child: Center(
          child: Transform.scale(
            scale: watch ? 1.26 : 1.08,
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
    this.watch = false,
    required this.icon,
    required this.label,
    required this.background,
    required this.foreground,
  });

  final bool watch;
  final IconData icon;
  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: watch ? 128 : 320),
      child: DecoratedBox(
        decoration: ShapeDecoration(
          color: background,
          shape: const StadiumBorder(),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: watch ? 7 : 9,
            vertical: watch ? 4 : 4,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: watch ? 14 : 13, color: foreground),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  softWrap: false,
                  style: Theme.of(context).textTheme.labelSmall
                      ?.copyWith(color: foreground),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
