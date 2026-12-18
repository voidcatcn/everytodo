import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoDialogAction;
import 'package:material_ui/material_ui.dart';

import '../../core/device/device_type.dart';
import '../../core/device/device_type_detector.dart';
import '../../l10n/l10n.dart';
import '../layout/app_layout.dart';

class DeviceCompatibilityGate extends StatefulWidget {
  const DeviceCompatibilityGate({
    super.key,
    required this.child,
    required this.target,
    this.detector = const PlatformDeviceTypeDetector(),
  });

  final Widget child;
  final DeviceTarget target;
  final DeviceTypeDetector detector;

  @override
  State<DeviceCompatibilityGate> createState() =>
      _DeviceCompatibilityGateState();
}

class _DeviceCompatibilityGateState extends State<DeviceCompatibilityGate> {
  bool _checkedForTarget = false;
  bool _checkScheduled = false;

  @override
  void initState() {
    super.initState();
    _scheduleCheck();
  }

  @override
  void didUpdateWidget(covariant DeviceCompatibilityGate oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.target != widget.target ||
        !identical(oldWidget.detector, widget.detector)) {
      _checkedForTarget = false;
      _scheduleCheck();
    }
  }

  void _scheduleCheck() {
    if (_checkScheduled) return;
    _checkScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkScheduled = false;
      _checkCompatibility();
    });
  }

  Future<void> _checkCompatibility() async {
    if (!mounted || _checkedForTarget) return;
    _checkedForTarget = true;

    final target = widget.target;
    if (target == DeviceTarget.auto) return;

    final viewportSize = MediaQuery.sizeOf(context);
    final DeviceType detected;
    try {
      detected = await widget.detector.detect(viewportSize);
    } catch (_) {
      return;
    }
    if (!mounted || widget.target != target || target.matches(detected)) return;

    await showDeviceMismatchDialog(
      context,
      target: target,
      detectedDevice: detected,
    );
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

Future<void> showDeviceMismatchDialog(
  BuildContext context, {
  required DeviceTarget target,
  required DeviceType detectedDevice,
}) {
  final l10n = context.l10n;
  final message = target == DeviceTarget.phone
      ? l10n.deviceMismatchPhoneBuild
      : l10n.deviceMismatchWatchBuild;

  if (detectedDevice == DeviceType.watch) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      useSafeArea: true,
      builder: (dialogContext) => _WatchDeviceMismatchDialog(
        title: l10n.deviceMismatchTitle,
        message: message,
      ),
    );
  }

  final platform = Theme.of(context).platform;
  if (detectedDevice != DeviceType.web &&
      (platform == TargetPlatform.iOS || platform == TargetPlatform.macOS)) {
    return _showCupertinoMismatchDialog(
      context,
      title: l10n.deviceMismatchTitle,
      message: message,
      closeLabel: l10n.actionClose,
    );
  }

  return _showMaterialMismatchDialog(
    context,
    title: l10n.deviceMismatchTitle,
    message: message,
    closeLabel: l10n.actionClose,
  );
}

Future<void> _showMaterialMismatchDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String closeLabel,
}) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      final scheme = Theme.of(dialogContext).colorScheme;
      return PopScope(
        canPop: false,
        child: AlertDialog(
          key: const ValueKey<String>('device-mismatch-dialog'),
          icon: Icon(Icons.watch_rounded, color: scheme.primary),
          title: Text(title, textAlign: TextAlign.center),
          content: Text(message),
          actions: [
            TextButton(
              key: const ValueKey<String>('device-mismatch-close'),
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(closeLabel),
            ),
          ],
        ),
      );
    },
  );
}

Future<void> _showCupertinoMismatchDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String closeLabel,
}) {
  return showAdaptiveDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      final scheme = Theme.of(dialogContext).colorScheme;
      return PopScope(
        canPop: false,
        child: AlertDialog.adaptive(
          key: const ValueKey<String>('device-mismatch-dialog'),
          icon: Icon(Icons.watch_rounded, color: scheme.primary),
          title: Text(title, textAlign: TextAlign.center),
          content: Text(message),
          actions: [
            CupertinoDialogAction(
              key: const ValueKey<String>('device-mismatch-close'),
              isDefaultAction: true,
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(closeLabel),
            ),
          ],
        ),
      );
    },
  );
}

class _WatchDeviceMismatchDialog extends StatelessWidget {
  const _WatchDeviceMismatchDialog({
    required this.title,
    required this.message,
  });

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    final horizontalPadding = AppLayoutMetrics.of(context).horizontalPadding;

    return PopScope(
      canPop: false,
      child: Dialog.fullscreen(
        key: const ValueKey<String>('device-mismatch-watch-dialog'),
        backgroundColor: scheme.surface,
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 8,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: 4),
                        Icon(
                          Icons.watch_rounded,
                          size: 42,
                          color: scheme.primary,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          title,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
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
                const SizedBox(height: 8),
                FilledButton(
                  key: const ValueKey<String>('device-mismatch-close'),
                  onPressed: () => Navigator.of(context).pop(),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(64),
                  ),
                  child: Text(
                    l10n.actionClose,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
