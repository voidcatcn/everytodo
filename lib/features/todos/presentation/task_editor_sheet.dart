import 'package:material_ui/material_ui.dart';

import '../../../core/utils/date_time_x.dart';
import '../domain/todo_draft.dart';
import '../domain/todo_item.dart';
import 'todo_visuals.dart';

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
    final viewInsets = MediaQuery.viewInsetsOf(context);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));

    return AnimatedPadding(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      padding: EdgeInsets.only(bottom: viewInsets.bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.92,
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(22, 2, 22, 28),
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
                                _isEditing ? '编辑任务' : '记下一件小事',
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                _isEditing
                                    ? '调整细节，让它更适合现在的你'
                                    : '不用想得太远，此刻的一步就很好',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: '关闭',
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
                      decoration: const InputDecoration(
                        labelText: '要做什么？',
                        hintText: '例如：整理本周的阅读笔记',
                        counterText: '',
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return '先写下一个任务吧';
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
                      decoration: const InputDecoration(
                        labelText: '补充说明（可选）',
                        hintText: '给未来的自己留一点上下文',
                        counterText: '',
                      ),
                    ),
                    const SizedBox(height: 22),
                    const _FieldLabel(label: '放进哪个分类'),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: TodoCategory.values
                          .map((category) {
                            return ChoiceChip(
                              label: Text(category.label),
                              avatar: Icon(category.icon, size: 18),
                              selected: _category == category,
                              onSelected: (_) {
                                setState(() => _category = category);
                              },
                            );
                          })
                          .toList(growable: false),
                    ),
                    const SizedBox(height: 22),
                    const _FieldLabel(label: '优先级'),
                    const SizedBox(height: 10),
                    SegmentedButton<TodoPriority>(
                      segments: TodoPriority.values
                          .map((priority) {
                            return ButtonSegment<TodoPriority>(
                              value: priority,
                              icon: Icon(priority.icon, size: 18),
                              label: Text(priority.label),
                            );
                          })
                          .toList(growable: false),
                      selected: <TodoPriority>{_priority},
                      onSelectionChanged: (selection) {
                        setState(() => _priority = selection.first);
                      },
                    ),
                    const SizedBox(height: 22),
                    const _FieldLabel(label: '什么时候做'),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        ChoiceChip(
                          label: const Text('不设日期'),
                          selected: _dueDate == null,
                          onSelected: (_) {
                            setState(() => _dueDate = null);
                          },
                        ),
                        ChoiceChip(
                          label: const Text('今天'),
                          selected: _dueDate?.isSameDate(today) ?? false,
                          onSelected: (_) {
                            setState(() => _dueDate = today);
                          },
                        ),
                        ChoiceChip(
                          label: const Text('明天'),
                          selected: _dueDate?.isSameDate(tomorrow) ?? false,
                          onSelected: (_) {
                            setState(() => _dueDate = tomorrow);
                          },
                        ),
                        ChoiceChip(
                          avatar: const Icon(
                            Icons.calendar_month_rounded,
                            size: 18,
                          ),
                          label: Text(_customDateLabel(today, tomorrow)),
                          selected:
                              _dueDate != null &&
                              !_dueDate!.isSameDate(today) &&
                              !_dueDate!.isSameDate(tomorrow),
                          onSelected: (_) => _pickDate(today),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    Row(
                      children: [
                        if (_isEditing) ...[
                          IconButton.filledTonal(
                            tooltip: '删除任务',
                            onPressed: _confirmDelete,
                            icon: const Icon(Icons.delete_outline_rounded),
                          ),
                          const SizedBox(width: 12),
                        ],
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: _submit,
                            icon: const Icon(Icons.check_rounded),
                            label: Text(_isEditing ? '保存修改' : '加入清单'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _customDateLabel(DateTime today, DateTime tomorrow) {
    final date = _dueDate;
    if (date == null || date.isSameDate(today) || date.isSameDate(tomorrow)) {
      return '选择日期';
    }
    return '${date.month}月${date.day}日';
  }

  Future<void> _pickDate(DateTime today) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? today,
      firstDate: today.subtract(const Duration(days: 365)),
      lastDate: today.add(const Duration(days: 3650)),
      helpText: '选择任务日期',
      cancelText: '取消',
      confirmText: '确定',
    );
    if (picked != null) {
      setState(() => _dueDate = picked);
    }
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.of(context).pop(
      SaveTaskResult(
        TodoDraft(
          title: _titleController.text,
          note: _noteController.text,
          category: _category,
          priority: _priority,
          dueDate: _dueDate,
        ),
      ),
    );
  }

  Future<void> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.delete_outline_rounded),
        title: const Text('删除这条任务？'),
        content: const Text('删除后无法恢复，但你的其他进度不会受到影响。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('保留'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('删除'),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      Navigator.of(context).pop(const DeleteTaskResult());
    }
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
