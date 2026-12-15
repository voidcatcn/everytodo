import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_motion.dart';
import '../../../core/utils/date_time_x.dart';
import '../../../l10n/l10n.dart';
import '../../../shared/localization/date_labels.dart';
import '../../../shared/widgets/minute_slider_field.dart';
import '../domain/todo_draft.dart';
import '../domain/todo_item.dart';
import '../domain/todo_recurrence.dart';
import 'todo_visuals.dart';

enum _RepeatChoice { none, weekly, monthly }

sealed class TaskEditorResult {
  const TaskEditorResult();
}

class SaveTaskResult extends TaskEditorResult {
  const SaveTaskResult(this.draft);

  final TodoDraft draft;
}

class DeleteTaskResult extends TaskEditorResult {
  const DeleteTaskResult();
}

Future<TaskEditorResult?> showTaskEditor(
  BuildContext context, {
  TodoItem? task,
  DateTime? initialDueDate,
}) {
  return showModalBottomSheet<TaskEditorResult>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    constraints: const BoxConstraints(maxWidth: 680),
    builder: (_) => TaskEditorSheet(task: task, initialDueDate: initialDueDate),
  );
}

class TaskEditorSheet extends StatefulWidget {
  const TaskEditorSheet({super.key, this.task, this.initialDueDate});

  final TodoItem? task;
  final DateTime? initialDueDate;

  @override
  State<TaskEditorSheet> createState() => _TaskEditorSheetState();
}

class _TaskEditorSheetState extends State<TaskEditorSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _noteController;
  late TodoCategory _category;
  late TodoPriority _priority;
  late DateTime? _dueDate;
  late int? _dueMinutes;
  late _RepeatChoice _repeatChoice;
  late int _weekday;
  late int _monthDay;
  late int _estimatedMinutes;

  bool get _isEditing => widget.task != null;

  @override
  void initState() {
    super.initState();
    final task = widget.task;
    _titleController = TextEditingController(text: task?.title ?? '');
    _noteController = TextEditingController(text: task?.note ?? '');
    _category = task?.category ?? TodoCategory.inbox;
    _priority = task?.priority ?? TodoPriority.normal;
    _dueDate = task?.dueDate ?? widget.initialDueDate;
    _dueMinutes = task?.dueMinutes;
    final recurrence = task?.recurrence;
    final seedDate = _dueDate ?? DateTime.now();
    _weekday = recurrence?.weekday ?? seedDate.weekday;
    _monthDay = recurrence?.monthDay ?? seedDate.day;
    _estimatedMinutes = task?.estimatedMinutes ?? 30;
    _repeatChoice = switch (recurrence?.type) {
      TodoRecurrenceType.weekly => _RepeatChoice.weekly,
      TodoRecurrenceType.monthly => _RepeatChoice.monthly,
      null => _RepeatChoice.none,
    };
  }

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final motion = AppMotion.of(context);
    final l10n = context.l10n;
    final viewInsets = MediaQuery.viewInsetsOf(context);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    final sheetHeight = math.min(
      MediaQuery.sizeOf(context).height * 0.92,
      860.0,
    );

    return AnimatedPadding(
      duration: motion.standard,
      curve: motion.enterCurve,
      padding: EdgeInsets.only(bottom: viewInsets.bottom),
      child: SizedBox(
        height: sheetHeight,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(22, 2, 22, 20),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 620),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 46,
                                height: 46,
                                decoration: BoxDecoration(
                                  color: scheme.primaryContainer,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Icon(
                                  _isEditing
                                      ? Icons.edit_rounded
                                      : Icons.add_task_rounded,
                                  color: scheme.onPrimaryContainer,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _isEditing
                                          ? l10n.editTaskHeading
                                          : l10n.addTaskHeading,
                                      style: theme.textTheme.headlineSmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.w800,
                                          ),
                                    ),
                                    Text(
                                      _isEditing
                                          ? l10n.editTaskSubtitle
                                          : l10n.addTaskSubtitle,
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(
                                            color: scheme.onSurfaceVariant,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                tooltip: l10n.actionClose,
                                onPressed: () => Navigator.of(context).pop(),
                                icon: const Icon(Icons.close_rounded),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          TextFormField(
                            controller: _titleController,
                            autofocus: !_isEditing,
                            textInputAction: TextInputAction.next,
                            maxLength: 120,
                            decoration: InputDecoration(
                              labelText: l10n.taskTitleLabel,
                              hintText: l10n.taskTitleHint,
                              counterText: '',
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return l10n.taskTitleValidation;
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _noteController,
                            minLines: 2,
                            maxLines: 4,
                            maxLength: 500,
                            decoration: InputDecoration(
                              labelText: l10n.taskNoteLabel,
                              hintText: l10n.taskNoteHint,
                              counterText: '',
                            ),
                          ),
                          const SizedBox(height: 22),
                          _FieldLabel(label: l10n.taskCategoryField),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: TodoCategory.values
                                .map((category) {
                                  return ChoiceChip(
                                    label: Text(category.localizedLabel(l10n)),
                                    avatar: Icon(category.icon, size: 18),
                                    showCheckmark: false,
                                    selected: _category == category,
                                    onSelected: (_) {
                                      setState(() => _category = category);
                                    },
                                  );
                                })
                                .toList(growable: false),
                          ),
                          const SizedBox(height: 22),
                          _FieldLabel(label: l10n.taskPriorityField),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: TodoPriority.values
                                .map((priority) {
                                  return ChoiceChip(
                                    avatar: Icon(priority.icon, size: 18),
                                    label: Text(priority.localizedLabel(l10n)),
                                    showCheckmark: false,
                                    selected: _priority == priority,
                                    onSelected: (_) {
                                      setState(() => _priority = priority);
                                    },
                                  );
                                })
                                .toList(growable: false),
                          ),
                          if (_priority == TodoPriority.high) ...[
                            const SizedBox(height: 8),
                            Text(
                              l10n.urgentTaskDescription,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                          const SizedBox(height: 22),
                          MinuteSliderField(
                            label: l10n.estimatedDuration,
                            value: _estimatedMinutes,
                            min: 1,
                            max: 480,
                            snapStep: 10,
                            snapThreshold: 3,
                            unitLabel: l10n.minutesUnit,
                            textFieldKey: const ValueKey<String>(
                              'estimated-minutes-input',
                            ),
                            sliderKey: const ValueKey<String>(
                              'estimated-minutes-slider',
                            ),
                            onChanged: (value) {
                              setState(() => _estimatedMinutes = value);
                            },
                          ),
                          const SizedBox(height: 22),
                          _buildScheduleSection(today, tomorrow),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              _TaskEditorFooter(
                isEditing: _isEditing,
                onDelete: _confirmDelete,
                onSubmit: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScheduleSection(DateTime today, DateTime tomorrow) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    final localeName = l10n.localeName;
    final recurrence = switch (_repeatChoice) {
      _RepeatChoice.none => null,
      _RepeatChoice.weekly => TodoRecurrence.weekly(_weekday),
      _RepeatChoice.monthly => TodoRecurrence.monthly(_monthDay),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _FieldLabel(label: l10n.scheduleAndRepeat),
        const SizedBox(height: 10),
        SegmentedButton<_RepeatChoice>(
          segments: <ButtonSegment<_RepeatChoice>>[
            ButtonSegment<_RepeatChoice>(
              value: _RepeatChoice.none,
              icon: const Icon(Icons.event_busy_rounded),
              label: Text(l10n.repeatNone),
            ),
            ButtonSegment<_RepeatChoice>(
              value: _RepeatChoice.weekly,
              icon: const Icon(Icons.repeat_rounded),
              label: Text(l10n.repeatWeekly),
            ),
            ButtonSegment<_RepeatChoice>(
              value: _RepeatChoice.monthly,
              icon: const Icon(Icons.calendar_view_month_rounded),
              label: Text(l10n.repeatMonthly),
            ),
          ],
          selected: <_RepeatChoice>{_repeatChoice},
          onSelectionChanged: (selection) {
            _setRepeatChoice(selection.first, today);
          },
        ),
        const SizedBox(height: 12),
        if (_repeatChoice == _RepeatChoice.none)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ChoiceChip(
                label: Text(l10n.noDueDate),
                selected: _dueDate == null,
                onSelected: (_) {
                  setState(() {
                    _dueDate = null;
                    _dueMinutes = null;
                  });
                },
              ),
              ChoiceChip(
                label: Text(l10n.dueToday),
                selected: _dueDate?.isSameDate(today) ?? false,
                onSelected: (_) {
                  setState(() => _dueDate = today);
                },
              ),
              ChoiceChip(
                label: Text(l10n.dueTomorrow),
                selected: _dueDate?.isSameDate(tomorrow) ?? false,
                onSelected: (_) {
                  setState(() => _dueDate = tomorrow);
                },
              ),
              ChoiceChip(
                avatar: const Icon(Icons.calendar_month_rounded, size: 18),
                label: Text(_customDateLabel(today, tomorrow)),
                showCheckmark: false,
                selected:
                    _dueDate != null &&
                    !_dueDate!.isSameDate(today) &&
                    !_dueDate!.isSameDate(tomorrow),
                onSelected: (_) => _pickDate(today),
              ),
            ],
          )
        else ...[
          DecoratedBox(
            decoration: ShapeDecoration(
              color: scheme.surfaceContainerHigh,
              shape: const StadiumBorder(),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                children: [
                  Icon(
                    Icons.event_repeat_rounded,
                    size: 18,
                    color: scheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.nextOccurrence(
                        _dueDateTimeLabel(
                          friendlyDateLabel(
                            l10n,
                            _dueDate ?? today,
                            localeName: localeName,
                            relativeTo: today,
                          ),
                        ),
                      ),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          if (_repeatChoice == _RepeatChoice.weekly)
            DropdownButtonFormField<int>(
              key: ValueKey<String>('weekly-day-$_weekday'),
              initialValue: _weekday,
              decoration: InputDecoration(labelText: l10n.weekdayField),
              items: List<DropdownMenuItem<int>>.generate(
                DateTime.daysPerWeek,
                (index) {
                  final weekday = index + 1;
                  return DropdownMenuItem<int>(
                    value: weekday,
                    child: Text(weekdayLongLabel(weekday, localeName)),
                  );
                },
              ),
              onChanged: (value) {
                if (value == null) return;
                setState(() {
                  _weekday = value;
                  _dueDate = TodoRecurrence.weekly(value)
                      .nextOccurrence(today, inclusive: true);
                });
              },
            )
          else ...[
            DropdownButtonFormField<int>(
              key: ValueKey<String>('monthly-day-$_monthDay'),
              initialValue: _monthDay,
              decoration: InputDecoration(labelText: l10n.dayOfMonthField),
              items: List<DropdownMenuItem<int>>.generate(31, (index) {
                final day = index + 1;
                return DropdownMenuItem<int>(
                  value: day,
                  child: Text(l10n.dayOfMonthOption(day)),
                );
              }),
              onChanged: (value) {
                if (value == null) return;
                setState(() {
                  _monthDay = value;
                  _dueDate = TodoRecurrence.monthly(value)
                      .nextOccurrence(today, inclusive: true);
                });
              },
            ),
            const SizedBox(height: 6),
            Text(
              l10n.monthlyFallback,
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            OutlinedButton.icon(
              key: const ValueKey<String>('due-time-button'),
              onPressed: () => _pickDueTime(today),
              icon: const Icon(Icons.schedule_rounded),
              label: Text(
                _dueMinutes == null
                    ? l10n.dueTime
                    : _formatDueTime(context, _dueMinutes!),
              ),
            ),
            if (_dueMinutes != null)
              IconButton.outlined(
                tooltip: l10n.clearDueTime,
                onPressed: () => setState(() => _dueMinutes = null),
                icon: const Icon(Icons.close_rounded),
              ),
          ],
        ),
        if (recurrence != null) ...[
          const SizedBox(height: 8),
          Text(
            recurrence.localizedLabel(l10n),
            style: theme.textTheme.labelMedium?.copyWith(color: scheme.primary),
          ),
        ],
      ],
    );
  }

  void _setRepeatChoice(_RepeatChoice choice, DateTime today) {
    setState(() {
      _repeatChoice = choice;
      switch (choice) {
        case _RepeatChoice.none:
          return;
        case _RepeatChoice.weekly:
          _weekday = _dueDate?.weekday ?? today.weekday;
          _dueDate = TodoRecurrence.weekly(_weekday)
              .nextOccurrence(today, inclusive: true);
        case _RepeatChoice.monthly:
          _monthDay = _dueDate?.day ?? today.day;
          _dueDate = TodoRecurrence.monthly(_monthDay)
              .nextOccurrence(today, inclusive: true);
      }
    });
  }

  String _customDateLabel(DateTime today, DateTime tomorrow) {
    final date = _dueDate;
    final l10n = context.l10n;
    if (date == null || date.isSameDate(today) || date.isSameDate(tomorrow)) {
      return l10n.selectDate;
    }
    return compactDateLabel(date, l10n.localeName);
  }

  Future<void> _pickDate(DateTime today) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? today,
      firstDate: today.subtract(const Duration(days: 365)),
      lastDate: today.add(const Duration(days: 3650)),
      helpText: context.l10n.chooseTaskDate,
      cancelText: context.l10n.actionCancel,
      confirmText: context.l10n.actionConfirm,
    );
    if (picked != null) {
      setState(() => _dueDate = picked);
    }
  }

  Future<void> _pickDueTime(DateTime today) async {
    final initialMinutes = _dueMinutes;
    final picked = await showTimePicker(
      context: context,
      initialTime: initialMinutes == null
          ? const TimeOfDay(hour: 9, minute: 0)
          : TimeOfDay(hour: initialMinutes ~/ 60, minute: initialMinutes % 60),
      helpText: context.l10n.dueTime,
      cancelText: context.l10n.actionCancel,
      confirmText: context.l10n.actionConfirm,
    );
    if (picked == null) return;
    setState(() {
      _dueDate ??= today;
      _dueMinutes = picked.hour * 60 + picked.minute;
    });
  }

  String _formatDueTime(BuildContext context, int minutes) {
    return TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60).format(context);
  }

  String _dueDateTimeLabel(String date) {
    final minutes = _dueMinutes;
    return minutes == null
        ? date
        : '$date · ${_formatDueTime(context, minutes)}';
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final recurrence = switch (_repeatChoice) {
      _RepeatChoice.none => null,
      _RepeatChoice.weekly => TodoRecurrence.weekly(_weekday),
      _RepeatChoice.monthly => TodoRecurrence.monthly(_monthDay),
    };
    final dueDate =
        recurrence?.nextOccurrence(DateTime.now(), inclusive: true) ?? _dueDate;
    Navigator.of(context).pop(
      SaveTaskResult(
        TodoDraft(
          title: _titleController.text,
          note: _noteController.text,
          category: _category,
          priority: _priority,
          dueDate: dueDate,
          dueMinutes: dueDate == null ? null : _dueMinutes,
          recurrence: recurrence,
          estimatedMinutes: _estimatedMinutes,
        ),
      ),
    );
  }

  Future<void> _confirmDelete() async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        scrollable: true,
        icon: const Icon(Icons.delete_outline_rounded),
        title: Text(l10n.deleteTaskTitle),
        content: Text(l10n.deleteTaskContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.keepTask),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.actionDelete),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      Navigator.of(context).pop(const DeleteTaskResult());
    }
  }
}

class _TaskEditorFooter extends StatelessWidget {
  const _TaskEditorFooter({
    required this.isEditing,
    required this.onDelete,
    required this.onSubmit,
  });

  final bool isEditing;
  final VoidCallback onDelete;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    return Material(
      color: scheme.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 12, 22, 12),
          child: Row(
            children: [
              if (isEditing) ...[
                IconButton.filledTonal(
                  tooltip: l10n.deleteTaskTooltip,
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete_outline_rounded),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: FilledButton.icon(
                  onPressed: onSubmit,
                  icon: const Icon(Icons.check_rounded),
                  label: Text(isEditing ? l10n.saveChanges : l10n.addToTodo),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: Theme.of(context).textTheme.titleSmall
          ?.copyWith(fontWeight: FontWeight.w800),
    );
  }
}
