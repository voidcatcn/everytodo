import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../layout/app_layout.dart';
import 'watch_choice_button.dart';

class WatchChoiceItem<T> {
  const WatchChoiceItem({
    required this.value,
    required this.label,
    required this.icon,
  });

  final T value;
  final String label;
  final IconData icon;
}

Future<T?> showWatchChoiceSheet<T>(
  BuildContext context, {
  required String title,
  required List<WatchChoiceItem<T>> items,
  T? selected,
}) {
  final size = MediaQuery.sizeOf(context);
  final layout = AppLayoutMetrics.of(context);
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: false,
    shape: const RoundedRectangleBorder(),
    constraints: BoxConstraints(maxWidth: size.width, maxHeight: size.height),
    builder: (sheetContext) {
      final theme = Theme.of(sheetContext);
      final scheme = theme.colorScheme;
      final l10n = sheetContext.l10n;
      final padding = layout.horizontalPadding;

      return SizedBox(
        height: size.height,
        child: Material(
          color: scheme.surface,
          child: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(padding, 6, padding, 6),
                  child: Row(
                    children: [
                      WatchIconButton(
                        icon: Icons.close_rounded,
                        tooltip: l10n.actionClose,
                        onPressed: () => Navigator.of(sheetContext).pop(),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    padding: EdgeInsets.fromLTRB(padding, 4, padding, padding),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return WatchChoiceButton(
                        key: ValueKey<String>(
                          'watch-choice-${item.value.toString()}',
                        ),
                        label: item.label,
                        icon: item.icon,
                        selected: item.value == selected,
                        onPressed: () =>
                            Navigator.of(sheetContext).pop(item.value),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
