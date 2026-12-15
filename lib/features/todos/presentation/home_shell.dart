import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../app/theme/app_motion.dart';
import '../../../l10n/l10n.dart';
import '../../../shared/widgets/app_background.dart';
import '../../../shared/widgets/brand_mark.dart';
import '../../notifications/application/todo_notification_controller.dart';
import '../../notifications/data/desktop_overlay_coordinator_contract.dart';
import '../../notifications/presentation/desktop_reminder_overlay_payload.dart';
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
  String? _urgentAlertId;
  String? _desktopOverlayAlertId;
  DesktopReminderOverlayCoordinator? _desktopOverlayCoordinator;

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
    final overlay = context.read<DesktopReminderOverlayCoordinator>();
    if (!identical(_desktopOverlayCoordinator, overlay)) {
      _desktopOverlayCoordinator?.setActionHandler(null);
      _desktopOverlayCoordinator = overlay;
      overlay.setActionHandler(_handleDesktopOverlayAction);
    }
  }

  @override
  void dispose() {
    _desktopOverlayCoordinator?.setActionHandler(null);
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
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final motion = AppMotion.of(context);
    final l10n = context.l10n;
    final storageError = context.select<TodoController, Object?>(
      (controller) => controller.lastError,
    );
    final hasPendingWrite = context.select<TodoController, bool>(
      (controller) => controller.hasPendingWrite,
    );
    final notificationController = context.watch<TodoNotificationController>();
    final alert = notificationController.currentAlert;
    final desktopOverlay = context.read<DesktopReminderOverlayCoordinator>();
    final useDesktopOverlay = desktopOverlay.isSupported;
    _scheduleStorageError(storageError, hasPendingWrite: hasPendingWrite);
    _syncDesktopReminderOverlay(
      desktopOverlay,
      alert,
      theme: theme,
      motion: motion,
      l10n: l10n,
    );
    if (useDesktopOverlay) {
      _urgentAlertId = null;
    } else {
      _scheduleUrgentAlert(notificationController, alert);
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final useRail = constraints.maxWidth >= 840;
        final extendedRail = constraints.maxWidth >= 1240;

        return Scaffold(
          backgroundColor: scheme.surface,
          body: Stack(
            children: [
              Positioned.fill(
                child: AppBackground(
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
              ),
              if (alert != null && !alert.isUrgent && !useDesktopOverlay)
                Positioned(
                  left: 12,
                  top: 12,
                  right: 12,
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: _InAppReminderToast(
                      key: ValueKey<String>('reminder-toast-${alert.todo.id}'),
                      alert: alert,
                      onOpen: () {
                        notificationController.dismissCurrent();
                        unawaited(_openTaskEditor(task: alert.todo));
                      },
                      onLater: notificationController.dismissCurrent,
                    ),
                  ),
                ),
            ],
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

  void _scheduleUrgentAlert(
    TodoNotificationController controller,
    TodoReminderAlert? alert,
  ) {
    if (alert == null) {
      _urgentAlertId = null;
      return;
    }
    if (!alert.isUrgent || _urgentAlertId == alert.todo.id) return;
    _urgentAlertId = alert.todo.id;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted || controller.currentAlert?.todo.id != alert.todo.id) return;
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => Dialog.fullscreen(
          child: PopScope(
            canPop: false,
            child: _UrgentTakeoverDialog(
              alert: alert,
              onStart: () {
                Navigator.of(dialogContext).pop();
                controller.dismissCurrent();
                unawaited(_openTaskEditor(task: alert.todo));
              },
              onLater: () {
                Navigator.of(dialogContext).pop();
                controller.dismissCurrent();
              },
            ),
          ),
        ),
      );
      if (mounted && controller.currentAlert?.todo.id == alert.todo.id) {
        controller.dismissCurrent();
      }
    });
  }

  void _syncDesktopReminderOverlay(
    DesktopReminderOverlayCoordinator coordinator,
    TodoReminderAlert? alert, {
    required ThemeData theme,
    required AppMotion motion,
    required AppLocalizations l10n,
  }) {
    if (!coordinator.isSupported) {
      _desktopOverlayAlertId = null;
      return;
    }
    if (alert == null) {
      if (_desktopOverlayAlertId == null) return;
      _desktopOverlayAlertId = null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(coordinator.hide());
      });
      return;
    }
    if (_desktopOverlayAlertId == alert.todo.id) return;
    _desktopOverlayAlertId = alert.todo.id;
    final payload = DesktopReminderOverlayPayload(
      todoId: alert.todo.id,
      heading: l10n.urgentTakeoverTitle,
      title: alert.todo.title,
      note: alert.todo.note,
      detail: l10n.reminderMinutes(alert.todo.estimatedMinutes),
      primaryLabel: alert.isUrgent ? l10n.startNow : l10n.reminderOpen,
      laterLabel: l10n.reminderLater,
      urgent: alert.isUrgent,
      dark: theme.brightness == Brightness.dark,
      quickAnimations: motion.quick,
      isRtl: Directionality.of(context) == TextDirection.rtl,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final current = context.read<TodoNotificationController>().currentAlert;
      if (current?.todo.id == alert.todo.id) {
        unawaited(coordinator.show(payload));
      }
    });
  }

  void _handleDesktopOverlayAction(String todoId, bool openTask) {
    if (!mounted) return;
    final notificationController = context.read<TodoNotificationController>();
    if (notificationController.currentAlert?.todo.id == todoId) {
      notificationController.dismissCurrent();
    }
    if (!openTask) return;
    TodoItem? matched;
    for (final todo in context.read<TodoController>().todos) {
      if (todo.id == todoId) {
        matched = todo;
        break;
      }
    }
    if (matched != null) {
      unawaited(_openTaskEditor(task: matched));
    }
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

class _InAppReminderToast extends StatefulWidget {
  const _InAppReminderToast({
    super.key,
    required this.alert,
    required this.onOpen,
    required this.onLater,
  });

  final TodoReminderAlert alert;
  final VoidCallback onOpen;
  final VoidCallback onLater;

  @override
  State<_InAppReminderToast> createState() => _InAppReminderToastState();
}

class _InAppReminderToastState extends State<_InAppReminderToast> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _visible = true);
    });
  }

  Future<void> _close(VoidCallback action) async {
    if (!_visible) return;
    final duration = AppMotion.of(context).standard;
    setState(() => _visible = false);
    await Future<void>.delayed(duration);
    if (mounted) action();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final motion = AppMotion.of(context);
    final l10n = context.l10n;
    return AnimatedSlide(
      offset: _visible ? Offset.zero : const Offset(-1.15, 0),
      duration: motion.standard,
      curve: motion.enterCurve,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 380),
        child: Material(
          color: scheme.surfaceContainerHigh,
          elevation: 3,
          shadowColor: scheme.shadow,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
            side: BorderSide(color: scheme.outlineVariant),
          ),
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.notifications_active_rounded,
                      color: scheme.primary,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.alert.todo.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 3),
                          Text(
                            l10n.reminderMinutes(
                              widget.alert.todo.estimatedMinutes,
                            ),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        unawaited(_close(widget.onLater));
                      },
                      child: Text(l10n.reminderLater),
                    ),
                    const SizedBox(width: 6),
                    FilledButton.tonal(
                      onPressed: () {
                        unawaited(_close(widget.onOpen));
                      },
                      child: Text(l10n.reminderOpen),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _UrgentTakeoverDialog extends StatelessWidget {
  const _UrgentTakeoverDialog({
    required this.alert,
    required this.onStart,
    required this.onLater,
  });

  final TodoReminderAlert alert;
  final VoidCallback onStart;
  final VoidCallback onLater;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    return Material(
      color: scheme.surface,
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 88,
                    height: 88,
                    decoration: ShapeDecoration(
                      color: scheme.errorContainer,
                      shape: const CircleBorder(),
                    ),
                    child: Icon(
                      Icons.priority_high_rounded,
                      size: 48,
                      color: scheme.onErrorContainer,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    l10n.urgentTakeoverTitle,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    alert.todo.title,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall,
                  ),
                  if (alert.todo.note.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Text(
                      alert.todo.note,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  DecoratedBox(
                    decoration: ShapeDecoration(
                      color: scheme.secondaryContainer,
                      shape: const StadiumBorder(),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 9,
                      ),
                      child: Text(
                        l10n.reminderMinutes(alert.todo.estimatedMinutes),
                        textAlign: TextAlign.center,
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: scheme.onSecondaryContainer,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  FilledButton.icon(
                    onPressed: onStart,
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: Text(l10n.startNow),
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: onLater,
                    child: Text(l10n.reminderLater),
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
