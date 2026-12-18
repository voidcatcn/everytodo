import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../layout/app_layout.dart';
import 'watch_choice_button.dart';

Future<DateTime?> showWatchDatePicker(
  BuildContext context, {
  required DateTime initialDate,
}) {
  final size = MediaQuery.sizeOf(context);
  final layout = AppLayoutMetrics.of(context);
  return showModalBottomSheet<DateTime>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: false,
    shape: const RoundedRectangleBorder(),
    constraints: BoxConstraints(maxWidth: size.width, maxHeight: size.height),
    builder: (_) => _WatchDatePickerSheet(
      initialDate: initialDate,
      screenHeight: size.height,
      padding: layout.horizontalPadding,
    ),
  );
}

Future<int?> showWatchTimePicker(
  BuildContext context, {
  required int initialMinutes,
}) {
  final size = MediaQuery.sizeOf(context);
  final layout = AppLayoutMetrics.of(context);
  return showModalBottomSheet<int>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: false,
    shape: const RoundedRectangleBorder(),
    constraints: BoxConstraints(maxWidth: size.width, maxHeight: size.height),
    builder: (_) => _WatchTimePickerSheet(
      initialMinutes: initialMinutes,
      screenHeight: size.height,
      padding: layout.horizontalPadding,
    ),
  );
}

class _WatchDatePickerSheet extends StatefulWidget {
  const _WatchDatePickerSheet({
    required this.initialDate,
    required this.screenHeight,
    required this.padding,
  });

  final DateTime initialDate;
  final double screenHeight;
  final double padding;

  @override
  State<_WatchDatePickerSheet> createState() => _WatchDatePickerSheetState();
}

class _WatchDatePickerSheetState extends State<_WatchDatePickerSheet> {
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
  }

  void _shiftDays(int days) {
    setState(() {
      _selectedDate = _selectedDate.add(Duration(days: days));
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    final dateLabel = MaterialLocalizations.of(context)
        .formatFullDate(_selectedDate);

    return SizedBox(
      height: widget.screenHeight,
      child: Material(
        color: scheme.surface,
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  widget.padding,
                  6,
                  widget.padding,
                  6,
                ),
                child: Row(
                  children: [
                    WatchIconButton(
                      icon: Icons.close_rounded,
                      tooltip: l10n.actionClose,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.chooseTaskDate,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.fromLTRB(
                    widget.padding,
                    4,
                    widget.padding,
                    widget.padding,
                  ),
                  children: [
                    Text(
                      dateLabel,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    WatchChoiceButton(
                      label: '-1',
                      icon: Icons.chevron_left_rounded,
                      selected: false,
                      onPressed: () => _shiftDays(-1),
                    ),
                    const SizedBox(height: 8),
                    WatchChoiceButton(
                      label: '+1',
                      icon: Icons.chevron_right_rounded,
                      selected: false,
                      onPressed: () => _shiftDays(1),
                    ),
                    const SizedBox(height: 8),
                    WatchChoiceButton(
                      label: '-7',
                      icon: Icons.keyboard_double_arrow_left_rounded,
                      selected: false,
                      onPressed: () => _shiftDays(-7),
                    ),
                    const SizedBox(height: 8),
                    WatchChoiceButton(
                      label: '+7',
                      icon: Icons.keyboard_double_arrow_right_rounded,
                      selected: false,
                      onPressed: () => _shiftDays(7),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  widget.padding,
                  4,
                  widget.padding,
                  8,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    key: const ValueKey<String>('watch-date-confirm'),
                    onPressed: () => Navigator.of(context).pop(_selectedDate),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(64),
                    ),
                    icon: const Icon(Icons.check_rounded),
                    label: Text(l10n.actionConfirm),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WatchTimePickerSheet extends StatefulWidget {
  const _WatchTimePickerSheet({
    required this.initialMinutes,
    required this.screenHeight,
    required this.padding,
  });

  final int initialMinutes;
  final double screenHeight;
  final double padding;

  @override
  State<_WatchTimePickerSheet> createState() => _WatchTimePickerSheetState();
}

class _WatchTimePickerSheetState extends State<_WatchTimePickerSheet> {
  late int _minutes;

  @override
  void initState() {
    super.initState();
    _minutes = widget.initialMinutes % 1440;
  }

  void _shiftMinutes(int delta) {
    setState(() {
      _minutes = (_minutes + delta + 1440) % 1440;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    final time = TimeOfDay(hour: _minutes ~/ 60, minute: _minutes % 60);

    return SizedBox(
      height: widget.screenHeight,
      child: Material(
        color: scheme.surface,
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  widget.padding,
                  6,
                  widget.padding,
                  6,
                ),
                child: Row(
                  children: [
                    WatchIconButton(
                      icon: Icons.close_rounded,
                      tooltip: l10n.actionClose,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.dueTime,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.fromLTRB(
                    widget.padding,
                    4,
                    widget.padding,
                    widget.padding,
                  ),
                  children: [
                    Text(
                      time.format(context),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 12),
                    WatchChoiceButton(
                      label: '-1h',
                      icon: Icons.remove_rounded,
                      selected: false,
                      onPressed: () => _shiftMinutes(-60),
                    ),
                    const SizedBox(height: 8),
                    WatchChoiceButton(
                      label: '+1h',
                      icon: Icons.add_rounded,
                      selected: false,
                      onPressed: () => _shiftMinutes(60),
                    ),
                    const SizedBox(height: 8),
                    WatchChoiceButton(
                      label: '-10m',
                      icon: Icons.remove_rounded,
                      selected: false,
                      onPressed: () => _shiftMinutes(-10),
                    ),
                    const SizedBox(height: 8),
                    WatchChoiceButton(
                      label: '+10m',
                      icon: Icons.add_rounded,
                      selected: false,
                      onPressed: () => _shiftMinutes(10),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  widget.padding,
                  4,
                  widget.padding,
                  8,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    key: const ValueKey<String>('watch-time-confirm'),
                    onPressed: () => Navigator.of(context).pop(_minutes),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(64),
                    ),
                    icon: const Icon(Icons.check_rounded),
                    label: Text(l10n.actionConfirm),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
