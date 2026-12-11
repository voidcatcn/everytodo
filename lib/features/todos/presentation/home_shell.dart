import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../app/theme/app_motion.dart';
import '../../../l10n/l10n.dart';
import '../../../shared/widgets/app_background.dart';
import '../../../shared/widgets/brand_mark.dart';
import '../../settings/presentation/settings_sheet.dart';
import '../application/todo_controller.dart';
import '../application/todo_view.dart';
import '../domain/todo_item.dart';
import 'task_editor_sheet.dart';
import 'todo_page.dart';

enum _HomeDestination { today, upcoming, all, completed, settings }

extension on _HomeDestination {
  TodoView? get todoView => switch (this) {
    _HomeDestination.today => TodoView.today,
    _HomeDestination.upcoming => TodoView.upcoming,
    _HomeDestination.all => TodoView.all,
    _HomeDestination.completed => TodoView.completed,
    _HomeDestination.settings => null,
  };
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell>
    with SingleTickerProviderStateMixin {
  _HomeDestination _destination = _HomeDestination.today;
  String _searchQuery = '';
  TodoCategory? _category;
  TabController? _tabController;
  bool? _quickMotion;
  Object? _reportedStorageError;

  TodoView get _view => _destination.todoView ?? TodoView.today;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final motion = AppMotion.of(context);
    if (_tabController == null || _quickMotion != motion.quick) {
      final previous = _tabController;
      final initialIndex = previous?.index ?? _destination.index;
      final controller = TabController(
        length: _HomeDestination.values.length,
        initialIndex: initialIndex,
        animationDuration: motion.emphasized,
        vsync: this,
      )..addListener(_handleTabChange);
      previous?.removeListener(_handleTabChange);
      previous?.dispose();
      _tabController = controller;
      _quickMotion = motion.quick;
    }
  }

  @override
  void dispose() {
    _tabController?.removeListener(_handleTabChange);
    _tabController?.dispose();
    super.dispose();
  }

  void _handleTabChange() {
    final controller = _tabController;
    if (controller == null || controller.indexIsChanging) return;
    final next = _HomeDestination.values[controller.index];
    if (next == _destination) return;
    setState(() {
      _destination = next;
      _searchQuery = '';
      _category = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final storageError = context.select<TodoController, Object?>(
      (controller) => controller.lastError,
    );
    final hasPendingWrite = context.select<TodoController, bool>(
      (controller) => controller.hasPendingWrite,
    );
    _scheduleStorageError(storageError, hasPendingWrite: hasPendingWrite);

    return LayoutBuilder(
      builder: (context, constraints) {
        final useRail = constraints.maxWidth >= 840;
        final extendedRail = constraints.maxWidth >= 1240;

        return Scaffold(
          backgroundColor: scheme.surface,
          body: AppBackground(
            child: SafeArea(
              bottom: !useRail,
              child: Row(
                children: [
                  if (useRail)
                    _AppNavigationRail(
                      selectedIndex: _destination.index,
                      extended: extendedRail,
                      onSelected: _selectDestination,
                    ),
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        _buildTodoPage(TodoView.today, useRail),
                        _buildTodoPage(TodoView.upcoming, useRail),
                        _buildTodoPage(TodoView.all, useRail),
                        _buildTodoPage(TodoView.completed, useRail),
                        SettingsPage(
                          key: const ValueKey('settings-page'),
                          wide: useRail,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: useRail
              ? null
              : _AppNavigationBar(
                  selectedIndex: _destination.index,
                  onSelected: _selectDestination,
                ),
        );
      },
    );
  }

  void _selectDestination(int index) {
    if (_destination.index == index) return;
    final motion = AppMotion.of(context);
    setState(() {
      _destination = _HomeDestination.values[index];
      _searchQuery = '';
      _category = null;
    });
    _tabController?.animateTo(
      index,
      duration: motion.emphasized,
      curve: motion.enterCurve,
    );
  }

  Widget _buildTodoPage(TodoView view, bool wide) {
    return TodoPage(
      key: ValueKey<TodoView>(view),
      view: view,
      wide: wide,
      searchQuery: _searchQuery,
      onSearchChanged: (value) {
        setState(() => _searchQuery = value);
      },
      category: _category,
      onCategoryChanged: (value) {
        setState(() => _category = value);
      },
      onAdd: () => _openTaskEditor(),
      onEdit: (todo) => _openTaskEditor(task: todo),
    );
  }

  Future<void> _openTaskEditor({TodoItem? task}) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final defaultDueDate = switch (_view) {
      TodoView.today => today,
      TodoView.upcoming => today.add(const Duration(days: 1)),
      TodoView.all || TodoView.completed => null,
    };
    final result = await showTaskEditor(
      context,
      task: task,
      initialDueDate: defaultDueDate,
    );
    if (!mounted || result == null) return;

    final controller = context.read<TodoController>();
    final l10n = context.l10n;
    switch (result) {
      case SaveTaskResult(:final draft):
        if (task == null) {
          controller.addTodo(draft);
          _showMessage(l10n.taskAdded);
        } else {
          controller.updateTodo(task.id, draft);
          _showMessage(l10n.taskUpdated);
        }
      case DeleteTaskResult():
        if (task != null) {
          controller.deleteTodo(task.id);
          _showMessage(l10n.taskDeleted);
        }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _scheduleStorageError(Object? error, {required bool hasPendingWrite}) {
    if (error == null) {
      _reportedStorageError = null;
      return;
    }
    if (identical(error, _reportedStorageError)) return;
    _reportedStorageError = error;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final l10n = context.l10n;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              hasPendingWrite ? l10n.storageSaveFailed : l10n.storageLoadFailed,
            ),
            action: hasPendingWrite
                ? SnackBarAction(
                    label: l10n.actionRetry,
                    onPressed: () {
                      unawaited(
                        context.read<TodoController>().retryPendingWrite(),
                      );
                    },
                  )
                : null,
          ),
        );
    });
  }
}

class _AppNavigationRail extends StatelessWidget {
  const _AppNavigationRail({
    required this.selectedIndex,
    required this.extended,
    required this.onSelected,
  });

  final int selectedIndex;
  final bool extended;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final destinations = _destinations(context.l10n);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        border: Border(right: BorderSide(color: scheme.outlineVariant)),
      ),
      child: SizedBox(
        width: extended ? 236 : 94,
        child: NavigationRail(
          extended: extended,
          selectedIndex: selectedIndex,
          onDestinationSelected: onSelected,
          labelType: extended
              ? NavigationRailLabelType.none
              : NavigationRailLabelType.all,
          minExtendedWidth: 236,
          leading: Padding(
            padding: EdgeInsets.fromLTRB(extended ? 20 : 14, 18, 14, 18),
            child: extended
                ? const BrandLockup()
                : const Center(child: BrandMark(size: 42)),
          ),
          destinations: destinations
              .map(
                (item) => NavigationRailDestination(
                  icon: Icon(item.icon),
                  selectedIcon: Icon(item.selectedIcon),
                  label: Text(item.label),
                ),
              )
              .toList(growable: false),
        ),
      ),
    );
  }
}

class _AppNavigationBar extends StatelessWidget {
  const _AppNavigationBar({
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final destinations = _destinations(context.l10n);
    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: onSelected,
      destinations: destinations
          .map(
            (item) => NavigationDestination(
              icon: Icon(item.icon),
              selectedIcon: Icon(item.selectedIcon),
              label: item.label,
            ),
          )
          .toList(growable: false),
    );
  }
}

class _NavigationItem {
  const _NavigationItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

List<_NavigationItem> _destinations(AppLocalizations l10n) {
  return <_NavigationItem>[
    _NavigationItem(
      label: l10n.navToday,
      icon: Icons.today_outlined,
      selectedIcon: Icons.today_rounded,
    ),
    _NavigationItem(
      label: l10n.navUpcoming,
      icon: Icons.event_outlined,
      selectedIcon: Icons.event_rounded,
    ),
    _NavigationItem(
      label: l10n.navAll,
      icon: Icons.checklist_outlined,
      selectedIcon: Icons.checklist_rounded,
    ),
    _NavigationItem(
      label: l10n.navCompleted,
      icon: Icons.task_alt_outlined,
      selectedIcon: Icons.task_alt_rounded,
    ),
    _NavigationItem(
      label: l10n.navSettings,
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings_rounded,
    ),
  ];
}
