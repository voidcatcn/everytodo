import 'package:material_ui/material_ui.dart';

class WatchIconButton extends StatelessWidget {
  const WatchIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.selected = false,
    this.selectedIcon,
    this.filled = false,
    this.tonal = false,
    this.size = 56,
    this.iconSize = 28,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final bool selected;
  final IconData? selectedIcon;
  final bool filled;
  final bool tonal;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final background = filled
        ? scheme.primary
        : tonal
        ? scheme.secondaryContainer
        : null;
    final foreground = filled
        ? scheme.onPrimary
        : tonal
        ? scheme.onSecondaryContainer
        : selected
        ? scheme.primary
        : scheme.onSurfaceVariant;

    return SizedBox.square(
      dimension: size,
      child: IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        isSelected: selectedIcon == null ? null : selected,
        icon: Icon(icon, size: iconSize),
        selectedIcon: selectedIcon == null
            ? null
            : Icon(selectedIcon, size: iconSize),
        constraints: BoxConstraints.tightFor(width: size, height: size),
        padding: EdgeInsets.zero,
        style: IconButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          padding: EdgeInsets.zero,
        ),
      ),
    );
  }
}

class WatchChoiceButton extends StatelessWidget {
  const WatchChoiceButton({
    super.key,
    required this.label,
    required this.icon,
    required this.selected,
    required this.onPressed,
    this.trailingIcon,
    this.height = 64,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback? onPressed;
  final IconData? trailingIcon;
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final foreground = selected
        ? scheme.onSecondaryContainer
        : scheme.onSurface;

    return Semantics(
      button: true,
      selected: selected,
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            minimumSize: Size.fromHeight(height),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            backgroundColor: selected
                ? scheme.secondaryContainer
                : scheme.surfaceContainerLowest,
            foregroundColor: foreground,
            disabledForegroundColor: scheme.onSurfaceVariant,
            side: BorderSide(
              color: selected
                  ? scheme.secondaryContainer
                  : scheme.outlineVariant,
            ),
            shape: const StadiumBorder(),
            alignment: AlignmentDirectional.centerStart,
            tapTargetSize: MaterialTapTargetSize.padded,
          ),
          child: Row(
            children: [
              Icon(icon, size: 26, color: foreground),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: foreground,
                  ),
                ),
              ),
              if (selected) ...[
                const SizedBox(width: 8),
                Icon(Icons.check_rounded, size: 24, color: foreground),
              ] else if (trailingIcon != null) ...[
                const SizedBox(width: 8),
                Icon(trailingIcon, size: 24, color: foreground),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
