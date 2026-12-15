import 'dart:async';

import 'package:desktop_multi_window/desktop_multi_window.dart';
import 'package:material_ui/material_ui.dart';
import 'package:window_manager/window_manager.dart';

import '../../../app/theme/app_motion.dart';
import '../../../app/theme/app_theme.dart';
import 'desktop_reminder_overlay_payload.dart';

const WindowMethodChannel _overlayEventChannel = WindowMethodChannel(
  'every_todo/desktop_overlay_events',
  mode: ChannelMode.unidirectional,
);

Future<void> runDesktopReminderOverlay(
  WindowController controller,
  DesktopReminderOverlayPayload payload,
) async {
  runApp(DesktopReminderOverlayApp(payload: payload));
  WidgetsBinding.instance.addPostFrameCallback((_) async {
    await _safeWindowCall(windowManager.ensureInitialized);
    await _safeWindowCall(windowManager.waitUntilReadyToShow);
    await _safeWindowCall(windowManager.setAsFrameless);
    await _safeWindowCall(
      () => windowManager.setSize(
        payload.urgent ? const Size(960, 640) : const Size(420, 204),
      ),
    );
    await _safeWindowCall(() => windowManager.setAlwaysOnTop(true));
    await _safeWindowCall(() => windowManager.setSkipTaskbar(true));
    await _safeWindowCall(() => windowManager.setResizable(false));
    await _safeWindowCall(() => windowManager.setMovable(false));
    if (payload.urgent) {
      await _safeWindowCall(() => windowManager.setFullScreen(true));
      await _safeWindowCall(windowManager.show);
      await _safeWindowCall(windowManager.focus);
    } else {
      await _safeWindowCall(
        () => windowManager.setAlignment(Alignment.topLeft),
      );
      await _safeWindowCall(
        () => windowManager.setPosition(const Offset(16, 16)),
      );
      await _safeWindowCall(() => windowManager.show(inactive: true));
    }
  });
  unawaited(
    controller
        .setWindowMethodHandler((call) async {
          if (call.method == 'close') {
            await windowManager.close();
          }
          return null;
        })
        .catchError((_) {}),
  );
}

Future<void> _safeWindowCall(Future<void> Function() action) async {
  try {
    await action().timeout(const Duration(milliseconds: 900));
  } catch (_) {}
}

class DesktopReminderOverlayApp extends StatelessWidget {
  const DesktopReminderOverlayApp({super.key, required this.payload});

  final DesktopReminderOverlayPayload payload;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(quickAnimations: payload.quickAnimations),
      darkTheme: AppTheme.dark(quickAnimations: payload.quickAnimations),
      themeMode: payload.dark ? ThemeMode.dark : ThemeMode.light,
      home: Directionality(
        textDirection: payload.isRtl ? TextDirection.rtl : TextDirection.ltr,
        child: payload.urgent
            ? _UrgentReminderOverlay(payload: payload)
            : _ToastReminderOverlay(payload: payload),
      ),
    );
  }
}

class _ToastReminderOverlay extends StatefulWidget {
  const _ToastReminderOverlay({required this.payload});

  final DesktopReminderOverlayPayload payload;

  @override
  State<_ToastReminderOverlay> createState() => _ToastReminderOverlayState();
}

class _ToastReminderOverlayState extends State<_ToastReminderOverlay> {
  bool _visible = false;
  bool _closing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _visible = true);
    });
  }

  Future<void> _send(String action) async {
    if (_closing) return;
    _closing = true;
    await sendDesktopOverlayAction(widget.payload.todoId, action);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final motion = AppMotion.of(context);
    final payload = widget.payload;
    return AnimatedSlide(
      offset: _visible ? Offset.zero : const Offset(-1.15, 0),
      duration: motion.standard,
      curve: motion.enterCurve,
      child: Material(
        color: scheme.surfaceContainerLow,
        child: SizedBox.expand(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Material(
              color: scheme.surfaceContainerHigh,
              elevation: 5,
              shadowColor: scheme.shadow,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
                side: BorderSide(color: scheme.outlineVariant),
              ),
              clipBehavior: Clip.antiAlias,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 16, 14, 12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _OverlayIconBubble(
                          icon: Icons.notifications_active_rounded,
                          background: scheme.primaryContainer,
                          foreground: scheme.onPrimaryContainer,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                payload.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.titleMedium,
                              ),
                              const SizedBox(height: 3),
                              Text(
                                payload.detail,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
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
                          style: TextButton.styleFrom(
                            minimumSize: const Size(0, 44),
                          ),
                          onPressed: () => _send('dismiss'),
                          child: Text(payload.laterLabel),
                        ),
                        const SizedBox(width: 6),
                        FilledButton.tonal(
                          style: FilledButton.styleFrom(
                            minimumSize: const Size(0, 44),
                          ),
                          onPressed: () => _send('open'),
                          child: Text(payload.primaryLabel),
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
}

class _UrgentReminderOverlay extends StatelessWidget {
  const _UrgentReminderOverlay({required this.payload});

  final DesktopReminderOverlayPayload payload;

  Future<void> _send(String action) {
    return sendDesktopOverlayAction(payload.todoId, action);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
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
                    payload.heading,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    payload.title,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall,
                  ),
                  if (payload.note.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Text(
                      payload.note,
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
                        payload.detail,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: scheme.onSecondaryContainer,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  FilledButton.icon(
                    onPressed: () => _send('open'),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: Text(payload.primaryLabel),
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () => _send('dismiss'),
                    child: Text(payload.laterLabel),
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

class _OverlayIconBubble extends StatelessWidget {
  const _OverlayIconBubble({
    required this.icon,
    required this.background,
    required this.foreground,
  });

  final IconData icon;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      child: Icon(icon, color: foreground),
    );
  }
}

Future<void> sendDesktopOverlayAction(String todoId, String action) async {
  try {
    await _overlayEventChannel.invokeMethod<void>('action', <String, Object?>{
      'todoId': todoId,
      'action': action,
    });
  } catch (_) {
    // The main engine may already be closing with the app.
  }
  try {
    await windowManager.close();
  } catch (_) {}
}
