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
    final motion = AppMotion.of(context);
    final todo = widget.todo;
    final completed = todo.isCompleted;
    final overdue = todo.isOverdue(widget.now ?? DateTime.now());
    final palette = categoryPalette(todo.category, scheme);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: motion.fast,
        curve: motion.enterCurve,
        transform: Matrix4.translationValues(0, _hovered ? -2 : 0, 0),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(18),
            bottomRight: Radius.circular(30),
            bottomLeft: Radius.circular(18),
          ),
          boxShadow: <BoxShadow>[
            if (_hovered)
              BoxShadow(
                color: scheme.shadow.withValues(alpha: 0.08),
                blurRadius: 24,
                offset: const Offset(0, 12),
              ),
          ],
        ),
        child: Material(
          color: completed
              ? scheme.surfaceContainerLow.withValues(alpha: 0.72)
              : scheme.surfaceContainerLow,
          shape: RoundedRectangleBorder(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(18),
              bottomRight: Radius.circular(30),
              bottomLeft: Radius.circular(18),
            ),
            side: BorderSide(
              color: _hovered
                  ? scheme.primary.withValues(alpha: 0.35)
                  : scheme.outlineVariant.withValues(alpha: 0.55),
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: widget.onEdit,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 17, 14, 17),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _CompletionButton(
                    completed: completed,
                    onPressed: widget.onToggle,
                    accent: palette.foreground,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          todo.title,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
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
                          const SizedBox(height: 6),
                          Text(
                            todo.note,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 7,
                          runSpacing: 7,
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
                  const SizedBox(width: 8),
                  AnimatedOpacity(
                    opacity: _hovered ? 1 : 0.68,
                    duration: motion.fast,
                    child: IconButton(
                      tooltip: '编辑任务',
                      onPressed: widget.onEdit,
                      icon: const Icon(Icons.edit_outlined),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CompletionButton extends StatelessWidget {
  const _CompletionButton({
    required this.completed,
    required this.onPressed,
    required this.accent,
  });

  final bool completed;
  final VoidCallback onPressed;
  final Color accent;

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
          radius: 28,
          child: AnimatedContainer(
            duration: motion.emphasized,
            curve: motion.enterCurve,
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: completed
                  ? scheme.primary
                  : scheme.surfaceContainerHighest,
              shape: BoxShape.circle,
              border: Border.all(
                color: completed
                    ? scheme.primary
                    : scheme.outlineVariant.withValues(alpha: 0.9),
                width: 1.5,
              ),
              boxShadow: <BoxShadow>[
                if (completed)
                  BoxShadow(
                    color: scheme.primary.withValues(alpha: 0.23),
                    blurRadius: 14,
                    spreadRadius: 1,
                  ),
              ],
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
                      size: 26,
                    )
                  : Icon(
                      Icons.check_rounded,
                      key: const ValueKey('pending'),
                      color: accent.withValues(alpha: 0.55),
                      size: 22,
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: foreground),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall
                ?.copyWith(color: foreground, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
