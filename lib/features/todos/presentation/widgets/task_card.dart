import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_motion.dart';
import '../../../../core/utils/date_time_x.dart';
import '../../domain/todo_item.dart';
import '../todo_visuals.dart';

class TaskCard extends StatefulWidget {
  const TaskCard({
    super.key,
    required this.todo,
    required this.onToggle,
    required this.onEdit,
    this.now,
  });

  final TodoItem todo;
  final VoidCallback onToggle;
  final VoidCallback onEdit;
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
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(28),
    );

    return Material(
      key: ValueKey<String>('task-card-surface-${widget.todo.id}'),
      color: completed ? scheme.surfaceContainer : scheme.surfaceContainerLow,
      elevation: _hovered ? 1 : 0,
      shadowColor: scheme.shadow,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: InkWell(
          onTap: widget.onEdit,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 10, 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                            label: todo.category.label,
                            background: palette.background,
                            foreground: palette.foreground,
                          ),
                          if (todo.dueDate case final dueDate?)
                            _MetaPill(
                              icon: overdue
                                  ? Icons.notifications_active_rounded
                                  : Icons.schedule_rounded,
                              label: overdue
                                  ? '逾期 · ${friendlyDateLabel(dueDate, relativeTo: widget.now)}'
                                  : friendlyDateLabel(
                                      dueDate,
                                      relativeTo: widget.now,
                                    ),
                              background: overdue
                                  ? scheme.errorContainer
                                  : scheme.surfaceContainerHighest,
                              foreground: overdue
                                  ? scheme.onErrorContainer
                                  : scheme.onSurfaceVariant,
                            ),
                          if (todo.priority == TodoPriority.high)
                            _MetaPill(
                              icon: Icons.bolt_rounded,
                              label: '优先',
                              background: scheme.tertiaryContainer,
                              foreground: scheme.onTertiaryContainer,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 4),
                AnimatedOpacity(
                  opacity: _hovered ? 1 : 0.72,
                  duration: AppMotion.of(context).fast,
                  child: IconButton(
                    tooltip: '编辑任务',
                    onPressed: widget.onEdit,
                    icon: const Icon(Icons.edit_outlined),
                    visualDensity: VisualDensity.compact,
                  ),
                ),
              ],
            ),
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
    final motion = AppMotion.of(context);

    return Semantics(
      button: true,
      checked: completed,
      label: completed ? '标记为未完成' : '标记为完成',
      child: Tooltip(
        message: completed ? '恢复为未完成' : '完成任务',
        child: InkResponse(
          onTap: onPressed,
          radius: 24,
          child: AnimatedContainer(
            duration: motion.emphasized,
            curve: motion.enterCurve,
            width: 40,
            height: 40,
            decoration: ShapeDecoration(
              color: completed
                  ? scheme.primary
                  : scheme.surfaceContainerHighest,
              shape: StadiumBorder(
                side: BorderSide(
                  color: completed ? scheme.primary : scheme.outlineVariant,
                ),
              ),
            ),
            child: AnimatedSwitcher(
              duration: motion.fast,
              switchInCurve: Curves.easeOutBack,
              transitionBuilder: (child, animation) {
                return ScaleTransition(
                  scale: animation,
                  child: FadeTransition(opacity: animation, child: child),
                );
              },
              child: completed
                  ? Icon(
                      Icons.check_rounded,
                      key: const ValueKey('completed'),
                      color: scheme.onPrimary,
                      size: 24,
                    )
                  : Icon(
                      Icons.check_rounded,
                      key: const ValueKey('pending'),
                      color: scheme.onSurfaceVariant,
                      size: 20,
                    ),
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
