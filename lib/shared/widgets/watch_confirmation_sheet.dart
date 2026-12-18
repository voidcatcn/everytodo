import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../layout/app_layout.dart';
import 'watch_choice_button.dart';

Future<bool> showWatchConfirmationSheet(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  required String cancelLabel,
  IconData icon = Icons.delete_outline_rounded,
  bool destructive = true,
}) async {
  final size = MediaQuery.sizeOf(context);
  final layout = AppLayoutMetrics.of(context);
  final result = await showModalBottomSheet<bool>(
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
      final confirmBackground = destructive
          ? scheme.errorContainer
          : scheme.primary;
      final confirmForeground = destructive
          ? scheme.onErrorContainer
          : scheme.onPrimary;

      return SizedBox(
        height: size.height,
        child: Material(
          color: scheme.surface,
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.all(padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: WatchIconButton(
                      icon: Icons.close_rounded,
                      tooltip: l10n.actionClose,
                      onPressed: () => Navigator.of(sheetContext).pop(false),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 8),
                          Icon(icon, size: 52, color: scheme.error),
                          const SizedBox(height: 12),
                          Text(
                            title,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleLarge,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            message,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  FilledButton(
                    onPressed: () => Navigator.of(sheetContext).pop(true),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(64),
                      backgroundColor: confirmBackground,
                      foregroundColor: confirmForeground,
                    ),
                    child: Text(
                      confirmLabel,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    onPressed: () => Navigator.of(sheetContext).pop(false),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(64),
                    ),
                    child: Text(
                      cancelLabel,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
  return result ?? false;
}
