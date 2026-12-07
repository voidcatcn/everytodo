import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../app/theme/app_motion.dart';
import '../../../core/utils/date_time_x.dart';
import '../../../shared/feedback/celebration_overlay.dart';
import '../../../shared/widgets/brand_mark.dart';
import '../../settings/application/settings_controller.dart';
import '../application/todo_controller.dart';
import '../application/todo_view.dart';
import '../domain/todo_item.dart';
import 'todo_visuals.dart';
import 'widgets/task_card.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({
    super.key,
    required this.view,
    required this.wide,
    required this.searchQuery,
    required this.onSearchChanged,
    required this.category,
    required this.onCategoryChanged,
    required this.onAdd,
    required this.onEdit,
    required this.onOpenSettings,
  });

  final TodoView view;
  final bool wide;
  final String searchQuery;
  final ValueChanged<String> onSearchChanged;
  final TodoCategory? category;
  final ValueChanged<TodoCategory?> onCategoryChanged;
  final VoidCallback onAdd;
  final ValueChanged<TodoItem> onEdit;
  final VoidCallback onOpenSettings;

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.searchQuery);
  }

  @override
  void didUpdateWidget(covariant TodoPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.searchQuery != _searchController.text) {
      _searchController.value = TextEditingValue(
        text: widget.searchQuery,
        selection: TextSelection.collapsed(offset: widget.searchQuery.length),
      );
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<TodoController>();
    final tasks = controller.visibleTodos(
      view: widget.view,
      query: widget.searchQuery,
      category: widget.category,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = constraints.maxWidth > 1180
            ? (constraints.maxWidth - 1120) / 2
            : widget.wide
            ? 32.0
            : 16.0;

        return CustomScrollView(
          key: PageStorageKey<String>('todo-page-${widget.view.name}'),
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                22,
                horizontalPadding,
                0,
              ),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _PageTopBar(
                      wide: widget.wide,
                      onOpenSettings: widget.onOpenSettings,
                    ),
                    const SizedBox(height: 28),
                    _PageIntro(view: widget.view),
                    const SizedBox(height: 24),
                    _OverviewSection(
                      controller: controller,
                      onAdd: widget.onAdd,
                    ),
                    const SizedBox(height: 16),
                    _QuickCaptureCard(onTap: widget.onAdd),
                    const SizedBox(height: 24),
                    SearchBar(
                      controller: _searchController,
                      hintText: '搜索任务或备注…',
                      leading: const Icon(Icons.search_rounded),
                      trailing: <Widget>[
                        if (widget.searchQuery.isNotEmpty)
                          IconButton(
                            tooltip: '清除搜索',
                            onPressed: _clearSearch,
                            icon: const Icon(Icons.close_rounded),
                          ),
                      ],
                      onChanged: (value) {
                        setState(() {});
                        widget.onSearchChanged(value);
                      },
                      elevation: const WidgetStatePropertyAll(0),
                    ),
                    const SizedBox(height: 14),
                    _CategoryFilters(
                      selected: widget.category,
                      onChanged: widget.onCategoryChanged,
                    ),
                    const SizedBox(height: 26),
                    _ListHeading(
                      view: widget.view,
                      count: tasks.length,
                      filtered:
                          widget.searchQuery.trim().isNotEmpty ||
                          widget.category != null,
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
            if (tasks.isEmpty)
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  6,
                  horizontalPadding,
                  120,
                ),
                sliver: SliverToBoxAdapter(
                  child: _EmptyState(
                    view: widget.view,
                    filtered:
                        widget.searchQuery.trim().isNotEmpty ||
                        widget.category != null,
                    onAdd: widget.onAdd,
                    onClearFilters: _clearFilters,
                  ),
                ),
              )
            else
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  4,
                  horizontalPadding,
                  124,
                ),
                sliver: SliverList.builder(
                  itemCount: tasks.length * 2 - 1,
                  itemBuilder: (context, index) {
                    if (index.isOdd) return const SizedBox(height: 12);
                    final todo = tasks[index ~/ 2];
                    return TaskCard(
                      key: ValueKey<String>(todo.id),
                      todo: todo,
                      onToggle: () => _toggleTodo(todo),
                      onEdit: () => widget.onEdit(todo),
                    );
                  },
                ),
              ),
          ],
        );
      },
    );
  }

  void _clearSearch() {
    _searchController.clear();
    widget.onSearchChanged('');
    setState(() {});
  }

  void _clearFilters() {
    _clearSearch();
    widget.onCategoryChanged(null);
  }

  void _toggleTodo(TodoItem todo) {
    final controller = context.read<TodoController>();
    final settings = context.read<SettingsController>().settings;
    final result = controller.toggleTodo(todo.id);

    if (settings.hapticsEnabled) {
      unawaited(HapticFeedback.mediumImpact());
    }

    if (!result.nowCompleted) return;

    final progress = controller.todayProgress;
    final completedAllToday =
        progress.total > 0 && progress.completed == progress.total;
    final message = completedAllToday
        ? '今天的清单，全部点亮了！'
        : _praise(controller.completedTodayCount);

    CelebrationOverlay.show(
      context,
      quick: settings.quickAnimations,
      message: message,
    );

    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: Duration(
            milliseconds: settings.quickAnimations ? 1300 : 2100,
          ),
          content: Row(
            children: [
              const Icon(Icons.auto_awesome_rounded, size: 20),
              const SizedBox(width: 10),
              Expanded(child: Text(message)),
            ],
          ),
          action: SnackBarAction(
            label: '撤销',
            onPressed: () => controller.toggleTodo(todo.id),
          ),
        ),
      );
  }

  String _praise(int count) {
    const lines = <String>[
      '漂亮，又前进了一步。',
      '这一小步，真的算数。',
      '节奏正好，继续保持。',
      '完成得干净利落！',
      '你在给今天加分。',
    ];
    return lines[(count - 1) % lines.length];
  }
}

class _PageTopBar extends StatelessWidget {
  const _PageTopBar({required this.wide, required this.onOpenSettings});

  final bool wide;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final scheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        if (!wide)
          const BrandLockup(compact: true)
        else
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerLow.withValues(alpha: 0.78),
              borderRadius: BorderRadius.circular(99),
              border: Border.all(
                color: scheme.outlineVariant.withValues(alpha: 0.45),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.calendar_today_rounded,
                  size: 16,
                  color: scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 8),
                Text(
                  fullDateLabel(now),
                  style: Theme.of(context).textTheme.labelLarge
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        const Spacer(),
        IconButton(
          tooltip: '打开设置',
          onPressed: onOpenSettings,
          icon: const Icon(Icons.tune_rounded),
        ),
        if (!wide) ...[
          const SizedBox(width: 4),
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.auto_awesome_rounded,
              size: 19,
              color: scheme.onPrimaryContainer,
            ),
          ),
        ],
      ],
    );
  }
}

class _PageIntro extends StatelessWidget {
  const _PageIntro({required this.view});

  final TodoView view;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return AnimatedSwitcher(
      duration: AppMotion.of(context).emphasized,
      switchInCurve: Curves.easeOutCubic,
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.035),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        );
      },
      child: Column(
        key: ValueKey<TodoView>(view),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  color: scheme.tertiary,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
              const SizedBox(width: 9),
              Text(
                _eyebrow(view),
                style: theme.textTheme.labelLarge?.copyWith(
                  letterSpacing: 1.4,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            _headline(view),
            style: theme.textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.w900,
              height: 1.03,
              letterSpacing: -1.8,
            ),
          ),
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Text(
              _description(view),
              style: theme.textTheme.bodyLarge?.copyWith(
                color: scheme.onSurfaceVariant,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _eyebrow(TodoView view) => switch (view) {
    TodoView.today => 'YOUR DAY, YOUR PACE',
    TodoView.upcoming => 'A LITTLE ROOM AHEAD',
    TodoView.all => 'EVERY SMALL THING COUNTS',
    TodoView.completed => 'PROGRESS YOU CAN SEE',
  };

  String _headline(TodoView view) => switch (view) {
    TodoView.today => '把今天，\n过得轻一点。',
    TodoView.upcoming => '为接下来，\n留一点从容。',
    TodoView.all => '每一件小事，\n都算数。',
    TodoView.completed => '这些努力，\n都被记住了。',
  };

  String _description(TodoView view) => switch (view) {
    TodoView.today => '只看见眼前这一小步。完成一件，就给自己一点正反馈。',
    TodoView.upcoming => '提前看见未来几天的节奏，不急着一次做完所有事。',
    TodoView.all => '这里收好所有未完成的想法，随时挑一件继续。',
    TodoView.completed => '回头看看已经走过的路，也是在为下一步积攒力量。',
  };
}

class _OverviewSection extends StatelessWidget {
  const _OverviewSection({required this.controller, required this.onAdd});

  final TodoController controller;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontal = constraints.maxWidth >= 760;
        final progress = _TodayProgressCard(
          progress: controller.todayProgress,
          onAdd: onAdd,
        );
        final momentum = _MomentumCard(
          streak: controller.currentStreak,
          completedToday: controller.completedTodayCount,
          totalCompleted: controller.todos
              .where((todo) => todo.isCompleted)
              .length,
        );

        if (horizontal) {
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(flex: 5, child: progress),
                const SizedBox(width: 14),
                Expanded(flex: 3, child: momentum),
              ],
            ),
          );
        }

        return _CompactOverviewCard(
          progress: controller.todayProgress,
          streak: controller.currentStreak,
          completedToday: controller.completedTodayCount,
        );
      },
    );
  }
}

class _CompactOverviewCard extends StatelessWidget {
  const _CompactOverviewCard({
    required this.progress,
    required this.streak,
    required this.completedToday,
  });

  final TodayProgress progress;
  final int streak;
  final int completedToday;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final motion = AppMotion.of(context);
    final percentage = (progress.value * 100).round();

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            scheme.primaryContainer,
            Color.alphaBlend(
              scheme.secondaryContainer.withValues(alpha: 0.72),
              scheme.primaryContainer,
            ),
          ],
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(20),
          bottomRight: Radius.circular(30),
          bottomLeft: Radius.circular(20),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  progress.total == 0
                      ? '今天还没有排期'
                      : '今天完成 ${progress.completed} / ${progress.total}',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: scheme.onPrimaryContainer,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  progress.total == 0
                      ? '挑一件小事，给今天一个起点。'
                      : progress.completed == progress.total
                      ? '全部完成，今天的节奏很漂亮。'
                      : '完成一件，就给自己一点正反馈。',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onPrimaryContainer.withValues(alpha: 0.80),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(
                      Icons.local_fire_department_rounded,
                      size: 17,
                      color: scheme.onPrimaryContainer,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      streak == 0 ? '从今天开始' : '连续 $streak 天',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: scheme.onPrimaryContainer,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Icon(
                      Icons.done_all_rounded,
                      size: 17,
                      color: scheme.onPrimaryContainer,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      '今日 $completedToday 件',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: scheme.onPrimaryContainer,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(end: progress.value),
            duration: motion.emphasized,
            curve: Curves.easeOutCubic,
            builder: (context, value, _) {
              return SizedBox.square(
                dimension: 70,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CustomPaint(
                      painter: _ProgressRingPainter(
                        value: value,
                        trackColor: scheme.onPrimaryContainer.withValues(
                          alpha: 0.13,
                        ),
                        startColor: scheme.primary,
                        endColor: scheme.tertiary,
                      ),
                    ),
                    Center(
                      child: Text(
                        '$percentage%',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: scheme.onPrimaryContainer,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _TodayProgressCard extends StatelessWidget {
  const _TodayProgressCard({required this.progress, required this.onAdd});

  final TodayProgress progress;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final motion = AppMotion.of(context);
    final percentage = (progress.value * 100).round();

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            scheme.primaryContainer,
            Color.alphaBlend(
              scheme.secondaryContainer.withValues(alpha: 0.72),
              scheme.primaryContainer,
            ),
          ],
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(34),
          topRight: Radius.circular(22),
          bottomRight: Radius.circular(34),
          bottomLeft: Radius.circular(22),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.wb_sunny_rounded,
                      size: 18,
                      color: scheme.onPrimaryContainer,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '今日节奏',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: scheme.onPrimaryContainer,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 13),
                Text(
                  progress.total == 0
                      ? '轻装上阵'
                      : '${progress.completed} / ${progress.total}',
                  style: theme.textTheme.headlineLarge?.copyWith(
                    color: scheme.onPrimaryContainer,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1.2,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  progress.total == 0
                      ? '今天还没有排期，挑一件小事开始吧。'
                      : progress.completed == progress.total
                      ? '今天的任务已经全部完成，做得很好。'
                      : '每一次勾选，都会让今天更轻盈一点。',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onPrimaryContainer.withValues(alpha: 0.82),
                  ),
                ),
                const SizedBox(height: 14),
                TextButton.icon(
                  onPressed: onAdd,
                  style: TextButton.styleFrom(
                    foregroundColor: scheme.onPrimaryContainer,
                    backgroundColor: scheme.surface.withValues(alpha: 0.55),
                  ),
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('加一件小事'),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(end: progress.value),
            duration: motion.emphasized,
            curve: Curves.easeOutCubic,
            builder: (context, value, _) {
              return SizedBox.square(
                dimension: 94,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CustomPaint(
                      painter: _ProgressRingPainter(
                        value: value,
                        trackColor: scheme.onPrimaryContainer.withValues(
                          alpha: 0.13,
                        ),
                        startColor: scheme.primary,
                        endColor: scheme.tertiary,
                      ),
                    ),
                    Center(
                      child: Text(
                        '$percentage%',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: scheme.onPrimaryContainer,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ProgressRingPainter extends CustomPainter {
  const _ProgressRingPainter({
    required this.value,
    required this.trackColor,
    required this.startColor,
    required this.endColor,
  });

  final double value;
  final Color trackColor;
  final Color startColor;
  final Color endColor;

  @override
  void paint(Canvas canvas, Size size) {
    final strokeWidth = size.width * 0.085;
    final rect = Offset.zero & size;
    final arcRect = rect.deflate(strokeWidth / 2 + 2);
    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..color = trackColor;
    canvas.drawArc(arcRect, 0, math.pi * 2, false, track);

    if (value <= 0) return;
    final progressPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        startAngle: -math.pi / 2,
        endAngle: math.pi * 1.5,
        colors: <Color>[startColor, endColor],
      ).createShader(rect);
    canvas.drawArc(
      arcRect,
      -math.pi / 2,
      math.pi * 2 * value.clamp(0.0, 1.0),
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ProgressRingPainter oldDelegate) {
    return oldDelegate.value != value ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.startColor != startColor ||
        oldDelegate.endColor != endColor;
  }
}

class _MomentumCard extends StatelessWidget {
  const _MomentumCard({
    required this.streak,
    required this.completedToday,
    required this.totalCompleted,
  });

  final int streak;
  final int completedToday;
  final int totalCompleted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: scheme.tertiaryContainer,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(22),
          topRight: Radius.circular(34),
          bottomRight: Radius.circular(22),
          bottomLeft: Radius.circular(34),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: scheme.surface.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  Icons.local_fire_department_rounded,
                  color: scheme.onTertiaryContainer,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      streak == 0 ? '从今天开始' : '连续 $streak 天',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: scheme.onTertiaryContainer,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '正反馈会留下来',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onTertiaryContainer.withValues(
                          alpha: 0.75,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              _MiniStat(
                value: '$completedToday',
                label: '今日完成',
                color: scheme.onTertiaryContainer,
              ),
              const SizedBox(width: 22),
              _MiniStat(
                value: '$totalCompleted',
                label: '累计完成',
                color: scheme.onTertiaryContainer,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({
    required this.value,
    required this.label,
    required this.color,
  });

  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: theme.textTheme.headlineSmall?.copyWith(
            color: color,
            fontWeight: FontWeight.w900,
          ),
        ),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: color.withValues(alpha: 0.72),
          ),
        ),
      ],
    );
  }
}

class _QuickCaptureCard extends StatelessWidget {
  const _QuickCaptureCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Material(
      color: scheme.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: scheme.primary,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(Icons.add_rounded, color: scheme.onPrimary),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '写下下一件小事',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '先记下来，再慢慢完成。',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_rounded, color: scheme.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryFilters extends StatelessWidget {
  const _CategoryFilters({required this.selected, required this.onChanged});

  final TodoCategory? selected;
  final ValueChanged<TodoCategory?> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        children: [
          _CategoryChip(
            label: '全部',
            icon: Icons.apps_rounded,
            selected: selected == null,
            onSelected: () => onChanged(null),
            chipKey: const ValueKey<String>('category-filter-all'),
          ),
          const SizedBox(width: 8),
          ...TodoCategory.values.map(
            (category) => Padding(
              padding: const EdgeInsets.only(right: 8),
              child: _CategoryChip(
                label: category.label,
                icon: category.icon,
                selected: selected == category,
                onSelected: () => onChanged(category),
                chipKey: ValueKey<String>('category-filter-${category.name}'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onSelected,
    this.chipKey,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onSelected;
  final Key? chipKey;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final motion = AppMotion.of(context);
    final foreground = selected
        ? scheme.onSecondaryContainer
        : scheme.onSurfaceVariant;

    return Semantics(
      button: true,
      selected: selected,
      label: '$label分类',
      child: Material(
        key: chipKey,
        color: Colors.transparent,
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onSelected,
          child: AnimatedContainer(
            duration: motion.fast,
            curve: motion.enterCurve,
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
            decoration: BoxDecoration(
              color: selected
                  ? scheme.secondaryContainer
                  : scheme.surfaceContainerLow.withValues(alpha: 0.72),
              borderRadius: BorderRadius.circular(99),
              border: Border.all(
                color: selected
                    ? Colors.transparent
                    : scheme.outlineVariant.withValues(alpha: 0.72),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 17, color: foreground),
                const SizedBox(width: 6),
                Text(
                  label,
                  maxLines: 1,
                  softWrap: false,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: foreground,
                    fontWeight: FontWeight.w700,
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

class _ListHeading extends StatelessWidget {
  const _ListHeading({
    required this.view,
    required this.count,
    required this.filtered,
  });

  final TodoView view;
  final int count;
  final bool filtered;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Row(
      children: [
        Text(
          filtered ? '筛选结果' : '${view.label}清单',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(width: 9),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
          decoration: BoxDecoration(
            color: scheme.secondaryContainer,
            borderRadius: BorderRadius.circular(99),
          ),
          child: Text(
            '$count',
            style: theme.textTheme.labelMedium?.copyWith(
              color: scheme.onSecondaryContainer,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const Spacer(),
        if (!filtered)
          Text(
            switch (view) {
              TodoView.today => '只做今天的',
              TodoView.upcoming => '按日期排列',
              TodoView.all => '优先看重点',
              TodoView.completed => '按完成时间',
            },
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.view,
    required this.filtered,
    required this.onAdd,
    required this.onClearFilters,
  });

  final TodoView view;
  final bool filtered;
  final VoidCallback onAdd;
  final VoidCallback onClearFilters;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final title = filtered
        ? '没有找到匹配的任务'
        : switch (view) {
            TodoView.today => '今天很轻盈',
            TodoView.upcoming => '接下来还没有安排',
            TodoView.all => '清单空空的',
            TodoView.completed => '第一枚勾选在等你',
          };
    final description = filtered
        ? '换个关键词或分类看看，也可以清空筛选。'
        : switch (view) {
            TodoView.today => '没有排期也没关系。加一件小事，让今天有一个轻盈的起点。',
            TodoView.upcoming => '把未来想做的事放进来，日期会替你记住。',
            TodoView.all => '先记下一件想完成的事，剩下的慢慢来。',
            TodoView.completed => '完成第一件任务后，这里会收藏你的每一次前进。',
          };

    return Container(
      padding: const EdgeInsets.fromLTRB(24, 34, 24, 30),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow.withValues(alpha: 0.72),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(34),
          topRight: Radius.circular(22),
          bottomRight: Radius.circular(34),
          bottomLeft: Radius.circular(22),
        ),
        border: Border.all(
          color: scheme.outlineVariant.withValues(alpha: 0.55),
        ),
      ),
      child: Column(
        children: [
          SizedBox(
            width: 112,
            height: 92,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 78,
                  height: 78,
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                ),
                Transform.rotate(
                  angle: -0.12,
                  child: Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: scheme.tertiaryContainer,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Icon(
                      filtered
                          ? Icons.search_off_rounded
                          : Icons.auto_awesome_rounded,
                      color: scheme.onTertiaryContainer,
                      size: 28,
                    ),
                  ),
                ),
                Positioned(
                  right: 4,
                  top: 6,
                  child: Icon(
                    Icons.add_rounded,
                    color: scheme.primary,
                    size: 27,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Text(
              description,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(height: 18),
          if (filtered)
            OutlinedButton.icon(
              onPressed: onClearFilters,
              icon: const Icon(Icons.filter_alt_off_rounded),
              label: const Text('清空筛选'),
            )
          else
            FilledButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add_rounded),
              label: const Text('添加第一件任务'),
            ),
        ],
      ),
    );
  }
}
