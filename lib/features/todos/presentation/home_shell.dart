import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../shared/widgets/app_background.dart';
import '../../../shared/widgets/brand_mark.dart';
import '../../settings/presentation/settings_sheet.dart';
import '../application/todo_controller.dart';
import '../application/todo_view.dart';
import '../domain/todo_item.dart';
import 'task_editor_sheet.dart';
import 'todo_page.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  TodoView _view = TodoView.today;
  String _searchQuery = '';
  TodoCategory? _category;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final useRail = constraints.maxWidth >= 840;
        final extendedRail = constraints.maxWidth >= 1240;

        return Scaffold(
          backgroundColor: Colors.transparent,
          body: AppBackground(
            child: SafeArea(
              bottom: !useRail,
              child: Row(
                children: [
                  if (useRail)
                    _AppNavigationRail(
                      selectedView: _view,
                      extended: extendedRail,
                      onSelected: _selectView,
                      onOpenSettings: () => showSettingsSheet(context),
                    ),
                  Expanded(
                    child: TodoPage(
                      view: _view,
                      wide: useRail,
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
                      onOpenSettings: () => showSettingsSheet(context),
                    ),
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: useRail
              ? null
              : _AppNavigationBar(selectedView: _view, onSelected: _selectView),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _openTaskEditor(),
            icon: const Icon(Icons.add_rounded),
            label: const Text('新任务'),
          ),
        );
      },
    );
  }

  void _selectView(int index) {
    setState(() {
      _view = TodoView.values[index];
      _searchQuery = '';
      _category = null;
    });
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
    switch (result) {
      case SaveTaskResult(:final draft):
        if (task == null) {
          controller.addTodo(draft);
          _showMessage('已加入清单，慢慢来就好。');
        } else {
          controller.updateTodo(task.id, draft);
          _showMessage('任务已更新。');
        }
      case DeleteTaskResult():
        if (task != null) {
          controller.deleteTodo(task.id);
          _showMessage('任务已删除。');
        }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

class _AppNavigationRail extends StatelessWidget {
  const _AppNavigationRail({
    required this.selectedView,
    required this.extended,
    required this.onSelected,
    required this.onOpenSettings,
  });

  final TodoView selectedView;
  final bool extended;
  final ValueChanged<int> onSelected;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: extended ? 236 : 94,
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow.withValues(alpha: 0.60),
        border: Border(
          right: BorderSide(
            color: scheme.outlineVariant.withValues(alpha: 0.42),
          ),
        ),
      ),
      child: NavigationRail(
        extended: extended,
        selectedIndex: selectedView.index,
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
        trailing: Padding(
          padding: const EdgeInsets.only(bottom: 18),
          child: IconButton(
            tooltip: '设置',
            onPressed: onOpenSettings,
            icon: const Icon(Icons.tune_rounded),
          ),
        ),
        destinations: _destinations
            .map(
              (item) => NavigationRailDestination(
                icon: Icon(item.icon),
                selectedIcon: Icon(item.selectedIcon),
                label: Text(item.label),
              ),
            )
            .toList(growable: false),
      ),
    );
  }
}

class _AppNavigationBar extends StatelessWidget {
  const _AppNavigationBar({
    required this.selectedView,
    required this.onSelected,
  });

  final TodoView selectedView;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selectedView.index,
      onDestinationSelected: onSelected,
      destinations: _destinations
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

const List<_NavigationItem> _destinations = <_NavigationItem>[
  _NavigationItem(
    label: '今日',
    icon: Icons.today_outlined,
    selectedIcon: Icons.today_rounded,
  ),
  _NavigationItem(
    label: '即将到来',
    icon: Icons.event_outlined,
    selectedIcon: Icons.event_rounded,
  ),
  _NavigationItem(
    label: '全部',
    icon: Icons.checklist_outlined,
    selectedIcon: Icons.checklist_rounded,
  ),
  _NavigationItem(
    label: '已完成',
    icon: Icons.task_alt_outlined,
    selectedIcon: Icons.task_alt_rounded,
  ),
];
