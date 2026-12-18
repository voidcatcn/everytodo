import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../app/theme/app_motion.dart';
import '../../../shared/layout/app_layout.dart';
import '../../../l10n/l10n.dart';
import '../../../shared/widgets/brand_mark.dart';
import '../../../shared/widgets/watch_choice_button.dart';
import '../../../shared/widgets/watch_choice_sheet.dart';
import '../../../shared/widgets/watch_confirmation_sheet.dart';
import '../../settings/application/settings_controller.dart';
import '../application/todo_controller.dart';
import '../application/todo_view.dart';
import '../domain/todo_item.dart';
import 'todo_visuals.dart';
import 'widgets/task_card.dart';

enum _TodoPageMenuAction { select }

const int _watchSearchAction = -1;
const int _watchFilterAction = -2;
const int _watchSelectAction = -3;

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
    this.watch = false,
    this.onOpenNavigation,
    this.watchDestinations = const <WatchChoiceItem<int>>[],
    this.currentDestinationIndex = 0,
    this.onSelectDestination,
  });

  final TodoView view;
  final bool wide;
  final bool watch;
  final VoidCallback? onOpenNavigation;
  final List<WatchChoiceItem<int>> watchDestinations;
  final int currentDestinationIndex;
  final ValueChanged<int>? onSelectDestination;
  final String searchQuery;
  final ValueChanged<String> onSearchChanged;
  final TodoCategory? category;
  final ValueChanged<TodoCategory?> onCategoryChanged;
  final VoidCallback onAdd;
  final ValueChanged<TodoItem> onEdit;

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  late final TextEditingController _searchController;
  late final FocusNode _searchFocusNode;
  bool _searchVisible = false;
  bool _filtersVisible = false;
  bool _selectionMode = false;
  final Set<String> _selectedIds = <String>{};

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.searchQuery);
    _searchFocusNode = FocusNode();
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
    if (oldWidget.view != widget.view) {
      _selectionMode = false;
      _selectedIds.clear();
      _searchVisible = false;
      _filtersVisible = false;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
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
    final filtered =
        widget.searchQuery.trim().isNotEmpty || widget.category != null;
    final allVisibleSelected =
        tasks.isNotEmpty &&
        tasks.every((todo) => _selectedIds.contains(todo.id));
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final layout = AppLayoutMetrics.of(context);
    final watch = widget.watch;

    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = watch
            ? layout.horizontalPadding
            : constraints.maxWidth > 1100
            ? (constraints.maxWidth - 980) / 2
            : widget.wide
            ? 24.0
            : 12.0;
        final motion = AppMotion.of(context);

        final scrollView = CustomScrollView(
          key: PageStorageKey<String>('todo-page-${widget.view.name}'),
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                watch ? 4 : 8,
                horizontalPadding,
                0,
              ),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_selectionMode)
                      _SelectionTopBar(
                        selectedCount: _selectedIds.length,
                        onCancel: _exitSelection,
                        watch: watch,
                        allSelected: allVisibleSelected,
                        onSelectAll: () => _selectAll(tasks),
                      )
                    else
                      _TodoTopBar(
                        view: widget.view,
                        wide: widget.wide,
                        watch: watch,
                        count: tasks.length,
                        progress: controller.todayProgress,
                        streak: controller.currentStreak,
                        filtered: filtered,
                        searchVisible: _searchVisible,
                        filtersVisible: _filtersVisible,
                        filterActive: widget.category != null,
                        onAdd: widget.onAdd,
                        onToggleSearch: _toggleSearch,
                        onToggleFilters: _toggleFilters,
                        onOpenNavigation: () => _openWatchMenu(tasks.length),
                        onStartSelection: () {
                          setState(() {
                            _selectionMode = true;
                            _selectedIds.clear();
                            _searchVisible = false;
                            _filtersVisible = false;
                          });
                        },
                      ),
                    AnimatedSize(
                      duration: AppMotion.of(context).standard,
                      curve: AppMotion.of(context).enterCurve,
                      alignment: Alignment.topCenter,
                      child: _searchVisible
                          ? Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: SearchBar(
                                controller: _searchController,
                                focusNode: _searchFocusNode,
                                hintText: l10n.searchTasksOrNotes,
                                leading: Icon(
                                  Icons.search_rounded,
                                  size: watch ? 28 : 24,
                                ),
                                constraints: watch
                                    ? const BoxConstraints(
                                        minHeight: 64,
                                        maxHeight: 64,
                                      )
                                    : null,
                                trailing: <Widget>[
                                  if (widget.searchQuery.isNotEmpty)
                                    IconButton(
                                      tooltip: l10n.clearSearch,
                                      onPressed: _clearSearch,
                                      icon: const Icon(Icons.close_rounded),
                                      constraints: watch
                                          ? const BoxConstraints.tightFor(
                                              width: 56,
                                              height: 56,
                                            )
                                          : null,
                                    ),
                                ],
                                onChanged: (value) {
                                  setState(() {});
                                  widget.onSearchChanged(value);
                                },
                                elevation: const WidgetStatePropertyAll(0),
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                    AnimatedSize(
                      duration: AppMotion.of(context).standard,
                      curve: AppMotion.of(context).enterCurve,
                      alignment: Alignment.topCenter,
                      child: _filtersVisible
                          ? Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: _CategoryFilters(
                                selected: widget.category,
                                onChanged: widget.onCategoryChanged,
                                watch: watch,
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                    if (!_filtersVisible && widget.category != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: _ActiveCategoryChip(
                            category: widget.category!,
                            onClear: () => widget.onCategoryChanged(null),
                            watch: watch,
                          ),
                        ),
                      ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
            if (tasks.isEmpty)
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  10,
                  horizontalPadding,
                  28,
                ),
                sliver: SliverToBoxAdapter(
                  child: _EmptyState(
                    view: widget.view,
                    filtered: filtered,
                    onAdd: widget.onAdd,
                    onClearFilters: _clearFilters,
                    watch: watch,
                  ),
                ),
              )
            else
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  2,
                  horizontalPadding,
                  watch
                      ? (_selectionMode ? 92 : 16)
                      : (_selectionMode ? 112 : 28),
                ),
                sliver: SliverList.builder(
                  itemCount: tasks.length * 2 - 1,
                  itemBuilder: (context, index) {
                    if (index.isOdd) {
                      return SizedBox(height: watch ? layout.cardSpacing : 8);
                    }
                    final todo = tasks[index ~/ 2];
                    return TaskCard(
                      key: ValueKey<String>(todo.id),
                      todo: todo,
                      selectionMode: _selectionMode,
                      selected: _selectedIds.contains(todo.id),
                      watch: watch,
                      onSelect: () => _toggleSelection(todo.id),
                      onToggle: () => _toggleTodo(todo),
                      onEdit: () => widget.onEdit(todo),
                    );
                  },
                ),
              ),
          ],
        );

        return Stack(
          children: [
            scrollView,
            if (!watch)
              Positioned(
                left: horizontalPadding,
                right: horizontalPadding,
                bottom: 12,
                child: ClipRect(
                  child: AnimatedSize(
                    duration: motion.standard,
                    curve: motion.enterCurve,
                    alignment: Alignment.bottomCenter,
                    child: _selectionMode
                        ? _SelectionActionBar(
                            selectedCount: _selectedIds.length,
                            allSelected: allVisibleSelected,
                            onSelectAll: () => _selectAll(tasks),
                            onDelete: _deleteSelected,
                          )
                        : const SizedBox.shrink(),
                  ),
                ),
              ),
            if (watch && _selectionMode)
              Positioned(
                right: horizontalPadding,
                bottom: horizontalPadding,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 64),
                  child: FloatingActionButton.extended(
                    key: const ValueKey<String>('watch-delete-fab'),
                    heroTag: 'delete-${widget.view.name}',
                    onPressed: _selectedIds.isEmpty ? null : _deleteSelected,
                    backgroundColor: scheme.errorContainer,
                    foregroundColor: scheme.onErrorContainer,
                    icon: const Icon(Icons.delete_outline_rounded, size: 26),
                    label: Text(
                      l10n.deleteSelectedCount(_selectedIds.length),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  void _toggleSearch() {
    setState(() => _searchVisible = !_searchVisible);
    if (_searchVisible) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _searchFocusNode.requestFocus();
      });
    } else {
      _searchFocusNode.unfocus();
    }
  }

  void _toggleFilters() {
    setState(() => _filtersVisible = !_filtersVisible);
  }

  void _clearSearch() {
    _searchController.clear();
    widget.onSearchChanged('');
    setState(() {});
  }

  void _clearFilters() {
    _searchController.clear();
    widget.onSearchChanged('');
    widget.onCategoryChanged(null);
    setState(() {});
  }

  void _toggleSelection(String id) {
    setState(() {
      if (!_selectionMode) {
        _selectionMode = true;
        _selectedIds.clear();
        _searchVisible = false;
        _filtersVisible = false;
      }

      if (_selectedIds.remove(id)) {
        if (_selectedIds.isEmpty) _selectionMode = false;
      } else {
        _selectedIds.add(id);
      }
    });
  }

  void _selectAll(List<TodoItem> tasks) {
    setState(() {
      final allIds = tasks.map((todo) => todo.id).toSet();
      if (allIds.isNotEmpty && _selectedIds.containsAll(allIds)) {
        _selectedIds.clear();
        _selectionMode = false;
      } else {
        _selectedIds
          ..clear()
          ..addAll(allIds);
      }
    });
  }

  void _exitSelection() {
    setState(() {
      _selectionMode = false;
      _selectedIds.clear();
    });
  }

  Future<void> _openWatchMenu(int taskCount) async {
    final l10n = context.l10n;
    final items = <WatchChoiceItem<int>>[
      ...widget.watchDestinations,
      WatchChoiceItem<int>(
        value: _watchSearchAction,
        label: l10n.searchTasks,
        icon: Icons.search_rounded,
      ),
      WatchChoiceItem<int>(
        value: _watchFilterAction,
        label: l10n.filterTasks,
        icon: Icons.filter_list_rounded,
      ),
      if (taskCount > 0)
        WatchChoiceItem<int>(
          value: _watchSelectAction,
          label: l10n.batchSelect,
          icon: Icons.checklist_rounded,
        ),
    ];
    final selected = await showWatchChoiceSheet<int>(
      context,
      title: l10n.navigation,
      items: items,
      selected: widget.currentDestinationIndex,
    );
    if (!mounted || selected == null) return;
    if (selected >= 0) {
      widget.onSelectDestination?.call(selected);
      return;
    }
    switch (selected) {
      case _watchSearchAction:
        _toggleSearch();
      case _watchFilterAction:
        _toggleFilters();
      case _watchSelectAction:
        setState(() {
          _selectionMode = true;
          _selectedIds.clear();
          _searchVisible = false;
          _filtersVisible = false;
        });
    }
  }

  Future<void> _deleteSelected() async {
    final ids = Set<String>.of(_selectedIds);
    if (ids.isEmpty) return;
    final l10n = context.l10n;
    final confirmed = widget.watch
        ? await showWatchConfirmationSheet(
            context,
            title: l10n.deleteTasksTitle(ids.length),
            message: l10n.deleteIrreversible,
            confirmLabel: l10n.actionDelete,
            cancelLabel: l10n.actionCancel,
          )
        : await showDialog<bool>(
            context: context,
            builder: (dialogContext) => AlertDialog(
              scrollable: true,
              icon: const Icon(Icons.delete_outline_rounded),
              title: Text(l10n.deleteTasksTitle(ids.length)),
              content: Text(l10n.deleteIrreversible),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: Text(l10n.actionCancel),
                ),
                FilledButton(
                  onPressed: () => Navigator.of(dialogContext).pop(true),
                  child: Text(l10n.actionDelete),
                ),
              ],
            ),
          );
    if (confirmed != true || !mounted) return;
    context.read<TodoController>().deleteTodos(ids);
    _exitSelection();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.deletedTasksMessage(ids.length))),
    );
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
    final l10n = context.l10n;
    final message = completedAllToday
        ? l10n.allDoneToday
        : _praise(controller.completedTodayCount, l10n);

    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: settings.quickAnimations
              ? Durations.short4
              : Durations.long1,
          content: Row(
            children: [
              const Icon(Icons.check_circle_rounded, size: 20),
              const SizedBox(width: 10),
              Expanded(child: Text(message)),
            ],
          ),
          action: SnackBarAction(
            label: l10n.actionUndo,
            onPressed: () => controller.undoCompletion(
              todo.id,
              nextOccurrenceId: result.nextOccurrenceId,
            ),
          ),
        ),
      );
  }

  String _praise(int count, AppLocalizations l10n) {
    final lines = <String>[
      l10n.praiseCompleted,
      l10n.praiseSmallStep,
      l10n.praiseNiceWork,
      l10n.praiseCrisp,
      l10n.praiseProgress,
    ];
    return lines[(count - 1) % lines.length];
  }
}

class _TodoTopBar extends StatelessWidget {
  const _TodoTopBar({
    required this.view,
    required this.wide,
    required this.watch,
    required this.count,
    required this.progress,
    required this.streak,
    required this.filtered,
    required this.searchVisible,
    required this.filtersVisible,
    required this.filterActive,
    required this.onAdd,
    required this.onToggleSearch,
    required this.onToggleFilters,
    required this.onOpenNavigation,
    required this.onStartSelection,
  });

  final TodoView view;
  final bool wide;
  final bool watch;
  final VoidCallback? onOpenNavigation;
  final int count;
  final TodayProgress progress;
  final int streak;
  final bool filtered;
  final bool searchVisible;
  final bool filtersVisible;
  final bool filterActive;
  final VoidCallback onAdd;
  final VoidCallback onToggleSearch;
  final VoidCallback onToggleFilters;
  final VoidCallback onStartSelection;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    final title = filtered ? l10n.filteredResults : view.localizedTitle(l10n);

    if (watch) {
      return _buildWatchBar(context, title);
    }

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 74),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            if (!wide) ...[const BrandMark(size: 32), const SizedBox(width: 8)],
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      const SizedBox(width: 6),
                      _CountBadge(count: count),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _statusText(l10n),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  if (view == TodoView.today && progress.total > 0) ...[
                    const SizedBox(height: 4),
                    LinearProgressIndicator(
                      value: progress.value,
                      minHeight: 4,
                      color: scheme.primary,
                      backgroundColor: scheme.secondaryContainer,
                    ),
                  ],
                ],
              ),
            ),
            IconButton.filled(
              key: const ValueKey<String>('add-task-button'),
              tooltip: l10n.newTask,
              onPressed: onAdd,
              icon: const Icon(Icons.add_rounded),
            ),
            IconButton(
              tooltip: searchVisible ? l10n.collapseSearch : l10n.searchTasks,
              isSelected: searchVisible,
              onPressed: onToggleSearch,
              icon: const Icon(Icons.search_rounded),
              selectedIcon: const Icon(Icons.search_off_rounded),
            ),
            Badge(
              isLabelVisible: filterActive,
              child: IconButton(
                tooltip: filtersVisible
                    ? l10n.collapseFilters
                    : l10n.filterTasks,
                isSelected: filtersVisible,
                onPressed: onToggleFilters,
                icon: const Icon(Icons.filter_list_rounded),
                selectedIcon: const Icon(Icons.filter_list_off_rounded),
              ),
            ),
            PopupMenuButton<_TodoPageMenuAction>(
              key: const ValueKey<String>('todo-menu-button'),
              tooltip: l10n.moreActions,
              icon: const Icon(Icons.more_vert_rounded),
              onSelected: (action) {
                switch (action) {
                  case _TodoPageMenuAction.select:
                    onStartSelection();
                }
              },
              itemBuilder: (context) => <PopupMenuEntry<_TodoPageMenuAction>>[
                PopupMenuItem<_TodoPageMenuAction>(
                  value: _TodoPageMenuAction.select,
                  enabled: count > 0,
                  child: Row(
                    children: [
                      const Icon(Icons.checklist_rounded),
                      const SizedBox(width: 12),
                      Text(l10n.batchSelect),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWatchBar(BuildContext context, String title) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 60),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: [
            WatchIconButton(
              key: const ValueKey<String>('watch-navigation-button'),
              icon: Icons.apps_rounded,
              tooltip: l10n.navigation,
              tonal: true,
              onPressed: onOpenNavigation,
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall,
                  ),
                  const SizedBox(height: 3),
                  if (view == TodoView.today && progress.total > 0)
                    LinearProgressIndicator(
                      value: progress.value,
                      minHeight: 4,
                      color: scheme.primary,
                      backgroundColor: scheme.secondaryContainer,
                    )
                  else
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: _CountBadge(count: count),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            WatchIconButton(
              key: const ValueKey<String>('add-task-button'),
              icon: Icons.add_rounded,
              tooltip: l10n.newTask,
              filled: true,
              onPressed: onAdd,
            ),
          ],
        ),
      ),
    );
  }

  String _statusText(AppLocalizations l10n) {
    if (filtered) return l10n.resultCount(count);
    return switch (view) {
      TodoView.today =>
        progress.total == 0
            ? l10n.noScheduleToday
            : l10n.todayProgressSummary(
                progress.completed,
                progress.total,
                streak,
              ),
      TodoView.upcoming => l10n.upcomingScheduledCount(count),
      TodoView.all => l10n.openTaskCount(count),
      TodoView.completed => l10n.completedRecordCount(count),
    };
  }
}

class _SelectionTopBar extends StatelessWidget {
  const _SelectionTopBar({
    required this.selectedCount,
    required this.onCancel,
    this.watch = false,
    this.allSelected = false,
    this.onSelectAll,
  });

  final int selectedCount;
  final VoidCallback onCancel;
  final bool watch;
  final bool allSelected;
  final VoidCallback? onSelectAll;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    if (watch) {
      return ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 60),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(
            children: [
              WatchIconButton(
                icon: Icons.close_rounded,
                tooltip: l10n.exitSelection,
                onPressed: onCancel,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  l10n.selectedCount(selectedCount),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall,
                ),
              ),
              const SizedBox(width: 6),
              WatchIconButton(
                key: const ValueKey<String>('select-all-button'),
                icon: Icons.select_all_rounded,
                selectedIcon: Icons.checklist_rounded,
                selected: allSelected,
                tonal: true,
                tooltip: l10n.selectAll,
                onPressed: onSelectAll,
              ),
            ],
          ),
        ),
      );
    }
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 64),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            IconButton(
              tooltip: l10n.exitSelection,
              onPressed: onCancel,
              icon: const Icon(Icons.close_rounded),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                l10n.selectedCount(selectedCount),
                style: theme.textTheme.titleMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SelectionActionBar extends StatelessWidget {
  const _SelectionActionBar({
    required this.selectedCount,
    required this.allSelected,
    required this.onSelectAll,
    required this.onDelete,
  });

  final int selectedCount;
  final bool allSelected;
  final VoidCallback onSelectAll;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    return Material(
      key: const ValueKey<String>('selection-action-bar'),
      color: scheme.surfaceContainerHigh,
      elevation: 3,
      shadowColor: scheme.shadow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            Expanded(
              flex: 4,
              child: Align(
                alignment: Alignment.centerLeft,
                child: ChoiceChip(
                  key: const ValueKey<String>('select-all-button'),
                  selected: allSelected,
                  showCheckmark: true,
                  label: Text(l10n.selectAll),
                  onSelected: (_) => onSelectAll(),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 5,
              child: Tooltip(
                message: l10n.deleteSelectedTasks,
                child: FilledButton.icon(
                  onPressed: selectedCount == 0 ? null : onDelete,
                  style: FilledButton.styleFrom(
                    backgroundColor: scheme.errorContainer,
                    foregroundColor: scheme.onErrorContainer,
                  ),
                  icon: const Icon(Icons.delete_outline_rounded),
                  label: Text(
                    l10n.deleteSelectedCount(selectedCount),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: scheme.secondaryContainer,
        shape: const StadiumBorder(),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
        child: Text(
          '$count',
          style: Theme.of(context).textTheme.labelSmall
              ?.copyWith(color: scheme.onSecondaryContainer),
        ),
      ),
    );
  }
}

class _CategoryFilters extends StatelessWidget {
  const _CategoryFilters({
    required this.selected,
    required this.onChanged,
    this.watch = false,
  });

  final TodoCategory? selected;
  final ValueChanged<TodoCategory?> onChanged;
  final bool watch;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SizedBox(
      height: watch ? 64 : 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _CategoryChip(
            label: l10n.filterAll,
            icon: Icons.apps_rounded,
            selected: selected == null,
            onSelected: () => onChanged(null),
            watch: watch,
            chipKey: const ValueKey<String>('category-filter-all'),
          ),
          const SizedBox(width: 8),
          ...TodoCategory.values.map(
            (category) => Padding(
              padding: const EdgeInsets.only(right: 8),
              child: _CategoryChip(
                label: category.localizedLabel(l10n),
                icon: category.icon,
                selected: selected == category,
                onSelected: () => onChanged(category),
                watch: watch,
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
    this.watch = false,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onSelected;
  final Key? chipKey;
  final bool watch;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final foreground = selected
        ? scheme.onSecondaryContainer
        : scheme.onSurfaceVariant;

    return ChoiceChip(
      key: chipKey,
      selected: selected,
      showCheckmark: false,
      onSelected: (_) => onSelected(),
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: foreground),
          const SizedBox(width: 6),
          Text(
            label,
            maxLines: 1,
            softWrap: false,
            style: Theme.of(context).textTheme.labelLarge
                ?.copyWith(color: foreground),
          ),
        ],
      ),
      selectedColor: scheme.secondaryContainer,
      backgroundColor: scheme.surfaceContainerLow,
      side: BorderSide(
        color: selected ? scheme.secondaryContainer : scheme.outlineVariant,
      ),
      shape: const StadiumBorder(),
      labelPadding: watch
          ? const EdgeInsets.symmetric(horizontal: 6, vertical: 10)
          : null,
      padding: watch
          ? const EdgeInsets.symmetric(horizontal: 8, vertical: 4)
          : null,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      visualDensity: watch ? VisualDensity.standard : VisualDensity.compact,
    );
  }
}

class _ActiveCategoryChip extends StatelessWidget {
  const _ActiveCategoryChip({
    required this.category,
    required this.onClear,
    this.watch = false,
  });

  final TodoCategory category;
  final VoidCallback onClear;
  final bool watch;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return InputChip(
      avatar: Icon(category.icon, size: 16),
      label: Text(category.localizedLabel(l10n)),
      onDeleted: onClear,
      deleteButtonTooltipMessage: l10n.clearCategoryFilter,
      deleteIcon: watch ? const Icon(Icons.close_rounded, size: 22) : null,
      labelPadding: watch
          ? const EdgeInsets.symmetric(horizontal: 6, vertical: 8)
          : null,
      padding: watch
          ? const EdgeInsets.symmetric(horizontal: 8, vertical: 6)
          : null,
      materialTapTargetSize: MaterialTapTargetSize.padded,
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.view,
    required this.filtered,
    required this.onAdd,
    required this.onClearFilters,
    this.watch = false,
  });

  final TodoView view;
  final bool filtered;
  final VoidCallback onAdd;
  final VoidCallback onClearFilters;
  final bool watch;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    final title = filtered
        ? l10n.emptyFilteredTitle
        : switch (view) {
            TodoView.today => l10n.emptyTodayTitle,
            TodoView.upcoming => l10n.emptyUpcomingTitle,
            TodoView.all => l10n.emptyAllTitle,
            TodoView.completed => l10n.emptyCompletedTitle,
          };
    final description = filtered
        ? l10n.emptyFilteredDescription
        : switch (view) {
            TodoView.today => l10n.emptyTodayDescription,
            TodoView.upcoming => l10n.emptyUpcomingDescription,
            TodoView.all => l10n.emptyAllDescription,
            TodoView.completed => l10n.emptyCompletedDescription,
          };

    return Material(
      color: scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: Padding(
        padding: EdgeInsets.all(watch ? 14 : 24),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final icon = Container(
              width: watch ? 44 : 56,
              height: watch ? 44 : 56,
              decoration: ShapeDecoration(
                color: scheme.primaryContainer,
                shape: const StadiumBorder(),
              ),
              child: Icon(
                filtered ? Icons.search_off_rounded : Icons.add_task_rounded,
                color: scheme.onPrimaryContainer,
              ),
            );
            final copy = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: watch
                      ? theme.textTheme.titleMedium
                      : theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 6),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: Text(
                    description,
                    style:
                        (watch
                                ? theme.textTheme.bodySmall
                                : theme.textTheme.bodyMedium)
                            ?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ),
              ],
            );
            final action = filtered
                ? OutlinedButton.icon(
                    onPressed: onClearFilters,
                    style: watch
                        ? OutlinedButton.styleFrom(
                            minimumSize: const Size.fromHeight(64),
                          )
                        : null,
                    icon: const Icon(Icons.filter_alt_off_rounded),
                    label: Text(l10n.clearFilters),
                  )
                : FilledButton.tonalIcon(
                    onPressed: onAdd,
                    style: watch
                        ? FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(64),
                          )
                        : null,
                    icon: const Icon(Icons.add_rounded),
                    label: Text(l10n.addTask),
                  );

            if (watch) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      icon,
                      const SizedBox(width: 12),
                      Expanded(child: copy),
                    ],
                  ),
                  const SizedBox(height: 12),
                  action,
                ],
              );
            }

            if (constraints.maxWidth < 430) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      icon,
                      const SizedBox(width: 16),
                      Expanded(child: copy),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Align(alignment: Alignment.centerRight, child: action),
                ],
              );
            }

            return Row(
              children: [
                icon,
                const SizedBox(width: 16),
                Expanded(child: copy),
                const SizedBox(width: 12),
                action,
              ],
            );
          },
        ),
      ),
    );
  }
}
