import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../app/app_version.dart';
import '../../../app/theme/app_motion.dart';
import '../../../l10n/l10n.dart';
import '../../../shared/widgets/brand_mark.dart';
import '../../../shared/widgets/minute_slider_field.dart';
import '../../notifications/application/todo_notification_controller.dart';
import '../application/settings_controller.dart';
import '../domain/app_settings.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key, required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<SettingsController>();
    final settings = controller.settings;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final motion = AppMotion.of(context);
    final l10n = context.l10n;

    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = constraints.maxWidth > 1100
            ? (constraints.maxWidth - 980) / 2
            : wide
            ? 24.0
            : 12.0;

        return CustomScrollView(
          key: const PageStorageKey<String>('settings-page'),
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                8,
                horizontalPadding,
                40,
              ),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 64),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          children: [
                            if (!wide) ...[
                              const BrandMark(size: 32),
                              const SizedBox(width: 8),
                            ],
                            Text(
                              l10n.settingsTitle,
                              style: theme.textTheme.titleLarge,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 980),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              l10n.settingsIntro,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 28),
                            _SectionTitle(label: l10n.appearance),
                            const SizedBox(height: 12),
                            _SettingsCard(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: LayoutBuilder(
                                    builder: (context, constraints) {
                                      final showIcons =
                                          constraints.maxWidth >= 430;
                                      return SegmentedButton<
                                        AppThemePreference
                                      >(
                                        showSelectedIcon: false,
                                        segments:
                                            <ButtonSegment<AppThemePreference>>[
                                              ButtonSegment<AppThemePreference>(
                                                value:
                                                    AppThemePreference.system,
                                                icon: showIcons
                                                    ? const Icon(
                                                        Icons
                                                            .brightness_auto_rounded,
                                                      )
                                                    : null,
                                                label: Text(l10n.themeSystem),
                                              ),
                                              ButtonSegment<AppThemePreference>(
                                                value: AppThemePreference.light,
                                                icon: showIcons
                                                    ? const Icon(
                                                        Icons
                                                            .light_mode_rounded,
                                                      )
                                                    : null,
                                                label: Text(l10n.themeLight),
                                              ),
                                              ButtonSegment<AppThemePreference>(
                                                value: AppThemePreference.dark,
                                                icon: showIcons
                                                    ? const Icon(
                                                        Icons.dark_mode_rounded,
                                                      )
                                                    : null,
                                                label: Text(l10n.themeDark),
                                              ),
                                            ],
                                        selected: <AppThemePreference>{
                                          settings.themePreference,
                                        },
                                        onSelectionChanged: (selection) {
                                          controller.setThemePreference(
                                            selection.first,
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 28),
                            _SectionTitle(label: l10n.language),
                            const SizedBox(height: 12),
                            _SettingsCard(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: AppLanguagePreference.values
                                        .map(
                                          (preference) => ChoiceChip(
                                            key: ValueKey<String>(
                                              'language-${preference.name}',
                                            ),
                                            selected:
                                                settings.languagePreference ==
                                                preference,
                                            showCheckmark: true,
                                            label: Text(
                                              _languageLabel(l10n, preference),
                                            ),
                                            onSelected: (_) {
                                              controller.setLanguagePreference(
                                                preference,
                                              );
                                            },
                                          ),
                                        )
                                        .toList(growable: false),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 28),
                            _SectionTitle(label: l10n.reminders),
                            const SizedBox(height: 12),
                            _SettingsCard(
                              children: [
                                SwitchListTile.adaptive(
                                  value: settings.notificationsEnabled,
                                  onChanged: (enabled) async {
                                    if (!enabled) {
                                      controller.setNotificationsEnabled(false);
                                      return;
                                    }
                                    final granted = await context
                                        .read<TodoNotificationController>()
                                        .enableSystemNotifications();
                                    if (!granted && context.mounted) {
                                      ScaffoldMessenger.of(context)
                                        ..hideCurrentSnackBar()
                                        ..showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              l10n.notificationPermissionFailed,
                                            ),
                                          ),
                                        );
                                    }
                                  },
                                  secondary: _IconBubble(
                                    icon: Icons.notifications_active_rounded,
                                    background: scheme.primaryContainer,
                                    foreground: scheme.onPrimaryContainer,
                                  ),
                                  title: Text(l10n.notificationsEnabled),
                                  subtitle: Text(l10n.notificationsDescription),
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical: 6,
                                  ),
                                ),
                                if (settings.notificationsEnabled) ...[
                                  const Divider(height: 1, indent: 72),
                                  Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                      18,
                                      14,
                                      18,
                                      8,
                                    ),
                                    child: MinuteSliderField(
                                      label: l10n.notificationLeadTime,
                                      value: settings.notificationLeadMinutes,
                                      min: 0,
                                      max: 240,
                                      snapStep: 10,
                                      snapThreshold: 3,
                                      unitLabel: l10n.minutesUnit,
                                      textFieldKey: const ValueKey<String>(
                                        'notification-lead-input',
                                      ),
                                      sliderKey: const ValueKey<String>(
                                        'notification-lead-slider',
                                      ),
                                      onChanged:
                                          controller.setNotificationLeadMinutes,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                      18,
                                      0,
                                      18,
                                      12,
                                    ),
                                    child: Text(
                                      l10n.notificationLeadDescription,
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(
                                            color: scheme.onSurfaceVariant,
                                          ),
                                    ),
                                  ),
                                  if (context
                                      .watch<TodoNotificationController>()
                                      .isAndroid) ...[
                                    const Divider(height: 1, indent: 72),
                                    const _UrgentTakeoverTile(),
                                  ],
                                ],
                              ],
                            ),
                            const SizedBox(height: 28),
                            _SectionTitle(label: l10n.motionAndFeedback),
                            const SizedBox(height: 12),
                            _SettingsCard(
                              children: [
                                SwitchListTile.adaptive(
                                  value: settings.quickAnimations,
                                  onChanged: controller.setQuickAnimations,
                                  secondary: _IconBubble(
                                    icon: Icons.bolt_rounded,
                                    background: scheme.tertiaryContainer,
                                    foreground: scheme.onTertiaryContainer,
                                  ),
                                  title: Text(l10n.quickMode),
                                  subtitle: Text(l10n.quickModeDescription),
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical: 6,
                                  ),
                                ),
                                const Divider(height: 1, indent: 72),
                                SwitchListTile.adaptive(
                                  value: settings.hapticsEnabled,
                                  onChanged: controller.setHapticsEnabled,
                                  secondary: _IconBubble(
                                    icon: Icons.vibration_rounded,
                                    background: scheme.secondaryContainer,
                                    foreground: scheme.onSecondaryContainer,
                                  ),
                                  title: Text(l10n.haptics),
                                  subtitle: Text(l10n.hapticsDescription),
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical: 6,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Material(
                              color: scheme.primaryContainer,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(28),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(18),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      motion.quick
                                          ? Icons.fast_forward_rounded
                                          : Icons.auto_awesome_rounded,
                                      color: scheme.onPrimaryContainer,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        motion.quick
                                            ? l10n.quickMotionStatus
                                            : l10n.fullMotionStatus,
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                              color: scheme.onPrimaryContainer,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 28),
                            _SectionTitle(label: l10n.platforms),
                            const SizedBox(height: 12),
                            _SettingsCard(
                              children: [
                                ListTile(
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical: 4,
                                  ),
                                  leading: const Icon(Icons.devices_rounded),
                                  title: Text(l10n.sharedPlatformsTitle),
                                  subtitle: Text(
                                    l10n.sharedPlatformsDescription,
                                  ),
                                ),
                                const Divider(height: 1, indent: 72),
                                ListTile(
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical: 4,
                                  ),
                                  leading: const Icon(Icons.language_rounded),
                                  title: const Text('Web'),
                                  subtitle: Text(l10n.webPlatformDescription),
                                ),
                                const Divider(height: 1, indent: 72),
                                ListTile(
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical: 4,
                                  ),
                                  leading: const Icon(
                                    Icons.phone_android_rounded,
                                  ),
                                  title: const Text('HarmonyOS'),
                                  subtitle: Text(
                                    l10n.harmonyPlatformDescription,
                                  ),
                                  trailing: DecoratedBox(
                                    decoration: ShapeDecoration(
                                      color: scheme.secondaryContainer,
                                      shape: const StadiumBorder(),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 6,
                                      ),
                                      child: Text(
                                        l10n.adapterBadge,
                                        style: theme.textTheme.labelMedium
                                            ?.copyWith(
                                              color:
                                                  scheme.onSecondaryContainer,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                                const Divider(height: 1, indent: 72),
                                ListTile(
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical: 4,
                                  ),
                                  leading: const Icon(Icons.watch_rounded),
                                  title: Text(l10n.watchTitle),
                                  subtitle: Text(l10n.watchDescription),
                                ),
                              ],
                            ),
                            const SizedBox(height: 28),
                            Center(
                              child: Text(
                                '${l10n.appTitle} · $appVersion\n${l10n.appTagline}',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

String _languageLabel(AppLocalizations l10n, AppLanguagePreference preference) {
  return switch (preference) {
    AppLanguagePreference.system => l10n.languageSystem,
    AppLanguagePreference.zh => l10n.languageChinese,
    AppLanguagePreference.zhHant => l10n.languageChineseTraditional,
    AppLanguagePreference.en => l10n.languageEnglish,
    AppLanguagePreference.es => l10n.languageSpanish,
    AppLanguagePreference.fr => l10n.languageFrench,
    AppLanguagePreference.de => l10n.languageGerman,
    AppLanguagePreference.pt => l10n.languagePortuguese,
    AppLanguagePreference.ru => l10n.languageRussian,
    AppLanguagePreference.it => l10n.languageItalian,
    AppLanguagePreference.tr => l10n.languageTurkish,
    AppLanguagePreference.ar => l10n.languageArabic,
    AppLanguagePreference.hi => l10n.languageHindi,
    AppLanguagePreference.ja => l10n.languageJapanese,
    AppLanguagePreference.ko => l10n.languageKorean,
    AppLanguagePreference.id => l10n.languageIndonesian,
    AppLanguagePreference.vi => l10n.languageVietnamese,
  };
}

class _UrgentTakeoverTile extends StatefulWidget {
  const _UrgentTakeoverTile();

  @override
  State<_UrgentTakeoverTile> createState() => _UrgentTakeoverTileState();
}

class _UrgentTakeoverTileState extends State<_UrgentTakeoverTile>
    with WidgetsBindingObserver {
  bool _enabled = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _refresh());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(_refresh());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
      leading: _IconBubble(
        icon: _enabled
            ? Icons.verified_user_rounded
            : Icons.accessibility_new_rounded,
        background: _enabled
            ? scheme.tertiaryContainer
            : scheme.secondaryContainer,
        foreground: _enabled
            ? scheme.onTertiaryContainer
            : scheme.onSecondaryContainer,
      ),
      title: Text(
        _enabled ? l10n.accessibilityEnabled : l10n.enableAccessibility,
      ),
      subtitle: Text(l10n.urgentAccessibilityDescription),
      trailing: Icon(
        _enabled ? Icons.check_circle_rounded : Icons.open_in_new_rounded,
        color: _enabled ? scheme.primary : scheme.onSurfaceVariant,
      ),
      onTap: _enabled
          ? null
          : () async {
              await context
                  .read<TodoNotificationController>()
                  .requestUrgentPermissions();
              if (mounted) unawaited(_refresh());
            },
    );
  }

  Future<void> _refresh() async {
    final enabled = await context
        .read<TodoNotificationController>()
        .isAccessibilityEnabled();
    if (mounted && enabled != _enabled) {
      setState(() => _enabled = enabled);
    }
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: Theme.of(context).textTheme.titleMedium
          ?.copyWith(fontWeight: FontWeight.w600),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }
}

class _IconBubble extends StatelessWidget {
  const _IconBubble({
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
