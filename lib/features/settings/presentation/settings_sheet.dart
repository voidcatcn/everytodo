import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../app/app_version.dart';
import '../../../app/theme/app_motion.dart';
import '../../../shared/layout/app_layout.dart';
import '../../../l10n/l10n.dart';
import '../../../shared/widgets/brand_mark.dart';
import '../../../shared/widgets/minute_slider_field.dart';
import '../../../shared/widgets/watch_choice_button.dart';
import '../../../shared/widgets/watch_choice_sheet.dart';
import '../../notifications/application/todo_notification_controller.dart';
import '../application/settings_controller.dart';
import '../domain/app_settings.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({
    super.key,
    required this.wide,
    this.watch = false,
    this.onOpenNavigation,
  });

  final bool wide;
  final bool watch;
  final VoidCallback? onOpenNavigation;

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<SettingsController>();
    final settings = controller.settings;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final motion = AppMotion.of(context);
    final l10n = context.l10n;
    final layout = AppLayoutMetrics.of(context);
    final sectionGap = watch ? layout.sectionGap : 28.0;
    final dividerIndent = watch ? 0.0 : 72.0;
    final tilePadding = watch
        ? const EdgeInsets.symmetric(horizontal: 12, vertical: 8)
        : const EdgeInsets.symmetric(horizontal: 18, vertical: 6);
    final platformPadding = watch
        ? const EdgeInsets.symmetric(horizontal: 12, vertical: 6)
        : const EdgeInsets.symmetric(horizontal: 18, vertical: 4);
    final sliderPadding = watch
        ? const EdgeInsets.fromLTRB(10, 12, 10, 8)
        : const EdgeInsets.fromLTRB(18, 14, 18, 8);
    final descriptionPadding = watch
        ? const EdgeInsets.fromLTRB(10, 0, 10, 10)
        : const EdgeInsets.fromLTRB(18, 0, 18, 12);

    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = watch
            ? layout.horizontalPadding
            : constraints.maxWidth > 1100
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
                watch ? 4 : 8,
                horizontalPadding,
                watch ? 20 : 40,
              ),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (watch)
                      ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 60),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Row(
                            children: [
                              WatchIconButton(
                                key: const ValueKey<String>(
                                  'settings-navigation-button',
                                ),
                                icon: Icons.apps_rounded,
                                tooltip: l10n.navigation,
                                tonal: true,
                                onPressed: onOpenNavigation,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  l10n.settingsTitle,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.titleLarge,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    else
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
                            if (!watch) ...[
                              Text(
                                l10n.settingsIntro,
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                              SizedBox(height: sectionGap),
                            ],
                            _SectionTitle(label: l10n.appearance),
                            const SizedBox(height: 12),
                            _SettingsCard(
                              watch: watch,
                              children: [
                                if (watch)
                                  Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Column(
                                      children: [
                                        WatchChoiceButton(
                                          key: const ValueKey<String>(
                                            'watch-theme-system',
                                          ),
                                          label: l10n.themeSystem,
                                          icon: Icons.brightness_auto_rounded,
                                          selected:
                                              settings.themePreference ==
                                              AppThemePreference.system,
                                          onPressed: () =>
                                              controller.setThemePreference(
                                                AppThemePreference.system,
                                              ),
                                        ),
                                        const SizedBox(height: 8),
                                        WatchChoiceButton(
                                          key: const ValueKey<String>(
                                            'watch-theme-light',
                                          ),
                                          label: l10n.themeLight,
                                          icon: Icons.light_mode_rounded,
                                          selected:
                                              settings.themePreference ==
                                              AppThemePreference.light,
                                          onPressed: () =>
                                              controller.setThemePreference(
                                                AppThemePreference.light,
                                              ),
                                        ),
                                        const SizedBox(height: 8),
                                        WatchChoiceButton(
                                          key: const ValueKey<String>(
                                            'watch-theme-dark',
                                          ),
                                          label: l10n.themeDark,
                                          icon: Icons.dark_mode_rounded,
                                          selected:
                                              settings.themePreference ==
                                              AppThemePreference.dark,
                                          onPressed: () =>
                                              controller.setThemePreference(
                                                AppThemePreference.dark,
                                              ),
                                        ),
                                      ],
                                    ),
                                  )
                                else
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
                                              <
                                                ButtonSegment<
                                                  AppThemePreference
                                                >
                                              >[
                                                ButtonSegment<
                                                  AppThemePreference
                                                >(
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
                                                ButtonSegment<
                                                  AppThemePreference
                                                >(
                                                  value:
                                                      AppThemePreference.light,
                                                  icon: showIcons
                                                      ? const Icon(
                                                          Icons
                                                              .light_mode_rounded,
                                                        )
                                                      : null,
                                                  label: Text(l10n.themeLight),
                                                ),
                                                ButtonSegment<
                                                  AppThemePreference
                                                >(
                                                  value:
                                                      AppThemePreference.dark,
                                                  icon: showIcons
                                                      ? const Icon(
                                                          Icons
                                                              .dark_mode_rounded,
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
                            SizedBox(height: sectionGap),
                            _SectionTitle(label: l10n.language),
                            const SizedBox(height: 12),
                            _SettingsCard(
                              watch: watch,
                              children: [
                                if (watch)
                                  Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: WatchChoiceButton(
                                      key: const ValueKey<String>(
                                        'watch-language-picker',
                                      ),
                                      label: _languageLabel(
                                        l10n,
                                        settings.languagePreference,
                                      ),
                                      icon: Icons.language_rounded,
                                      trailingIcon: Icons.chevron_right_rounded,
                                      selected: false,
                                      onPressed: () => _openWatchLanguagePicker(
                                        context,
                                        controller,
                                      ),
                                    ),
                                  )
                                else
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
                                                _languageLabel(
                                                  l10n,
                                                  preference,
                                                ),
                                              ),
                                              onSelected: (_) {
                                                controller
                                                    .setLanguagePreference(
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
                            SizedBox(height: sectionGap),
                            _SectionTitle(label: l10n.reminders),
                            const SizedBox(height: 12),
                            _SettingsCard(
                              watch: watch,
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
                                  secondary: watch
                                      ? null
                                      : _IconBubble(
                                          icon: Icons
                                              .notifications_active_rounded,
                                          background: scheme.primaryContainer,
                                          foreground: scheme.onPrimaryContainer,
                                        ),
                                  title: Text(l10n.notificationsEnabled),
                                  subtitle: Text(l10n.notificationsDescription),
                                  contentPadding: tilePadding,
                                  minTileHeight: watch ? 72 : null,
                                  minVerticalPadding: watch ? 12 : null,
                                ),
                                if (settings.notificationsEnabled) ...[
                                  Divider(height: 1, indent: dividerIndent),
                                  Padding(
                                    padding: sliderPadding,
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
                                    padding: descriptionPadding,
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
                                    Divider(height: 1, indent: dividerIndent),
                                    _UrgentTakeoverTile(watch: watch),
                                  ],
                                ],
                              ],
                            ),
                            SizedBox(height: sectionGap),
                            _SectionTitle(label: l10n.motionAndFeedback),
                            const SizedBox(height: 12),
                            _SettingsCard(
                              watch: watch,
                              children: [
                                SwitchListTile.adaptive(
                                  value: settings.quickAnimations,
                                  onChanged: controller.setQuickAnimations,
                                  secondary: watch
                                      ? null
                                      : _IconBubble(
                                          icon: Icons.bolt_rounded,
                                          background: scheme.tertiaryContainer,
                                          foreground:
                                              scheme.onTertiaryContainer,
                                        ),
                                  title: Text(l10n.quickMode),
                                  subtitle: Text(l10n.quickModeDescription),
                                  contentPadding: tilePadding,
                                  minTileHeight: watch ? 72 : null,
                                  minVerticalPadding: watch ? 12 : null,
                                ),
                                Divider(height: 1, indent: dividerIndent),
                                SwitchListTile.adaptive(
                                  value: settings.hapticsEnabled,
                                  onChanged: controller.setHapticsEnabled,
                                  secondary: watch
                                      ? null
                                      : _IconBubble(
                                          icon: Icons.vibration_rounded,
                                          background: scheme.secondaryContainer,
                                          foreground:
                                              scheme.onSecondaryContainer,
                                        ),
                                  title: Text(l10n.haptics),
                                  subtitle: Text(l10n.hapticsDescription),
                                  contentPadding: tilePadding,
                                  minTileHeight: watch ? 72 : null,
                                  minVerticalPadding: watch ? 12 : null,
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Material(
                              color: scheme.primaryContainer,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  layout.cardRadius,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(watch ? 12 : 18),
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
                            SizedBox(height: sectionGap),
                            _SectionTitle(label: l10n.platforms),
                            const SizedBox(height: 12),
                            _SettingsCard(
                              watch: watch,
                              children: [
                                ListTile(
                                  contentPadding: platformPadding,
                                  minTileHeight: watch ? 64 : null,
                                  minVerticalPadding: watch ? 10 : null,
                                  leading: const Icon(Icons.devices_rounded),
                                  title: Text(l10n.sharedPlatformsTitle),
                                  subtitle: Text(
                                    l10n.sharedPlatformsDescription,
                                  ),
                                ),
                                Divider(height: 1, indent: dividerIndent),
                                ListTile(
                                  contentPadding: platformPadding,
                                  minTileHeight: watch ? 64 : null,
                                  minVerticalPadding: watch ? 10 : null,
                                  leading: const Icon(Icons.language_rounded),
                                  title: const Text('Web'),
                                  subtitle: Text(l10n.webPlatformDescription),
                                ),
                                Divider(height: 1, indent: dividerIndent),
                                ListTile(
                                  contentPadding: platformPadding,
                                  minTileHeight: watch ? 64 : null,
                                  minVerticalPadding: watch ? 10 : null,
                                  leading: const Icon(
                                    Icons.phone_android_rounded,
                                  ),
                                  title: const Text('HarmonyOS'),
                                  subtitle: Text(
                                    l10n.harmonyPlatformDescription,
                                  ),
                                  trailing: watch
                                      ? null
                                      : DecoratedBox(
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
                                                    color: scheme
                                                        .onSecondaryContainer,
                                                  ),
                                            ),
                                          ),
                                        ),
                                ),
                                Divider(height: 1, indent: dividerIndent),
                                ListTile(
                                  contentPadding: platformPadding,
                                  minTileHeight: watch ? 64 : null,
                                  minVerticalPadding: watch ? 10 : null,
                                  leading: const Icon(Icons.watch_rounded),
                                  title: Text(l10n.watchTitle),
                                  subtitle: Text(l10n.watchDescription),
                                ),
                              ],
                            ),
                            SizedBox(height: sectionGap),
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

  Future<void> _openWatchLanguagePicker(
    BuildContext context,
    SettingsController controller,
  ) async {
    final l10n = context.l10n;
    final items = AppLanguagePreference.values
        .map(
          (preference) => WatchChoiceItem<AppLanguagePreference>(
            value: preference,
            label: _languageLabel(l10n, preference),
            icon: Icons.language_rounded,
          ),
        )
        .toList(growable: false);
    final selected = await showWatchChoiceSheet<AppLanguagePreference>(
      context,
      title: l10n.language,
      items: items,
      selected: controller.settings.languagePreference,
    );
    if (selected != null && context.mounted) {
      controller.setLanguagePreference(selected);
    }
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
  const _UrgentTakeoverTile({this.watch = false});

  final bool watch;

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
    final watch = widget.watch;
    return ListTile(
      contentPadding: watch
          ? const EdgeInsets.symmetric(horizontal: 12, vertical: 8)
          : const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
      minTileHeight: watch ? 72 : null,
      minVerticalPadding: watch ? 12 : null,
      leading: _IconBubble(
        size: watch ? 40 : 44,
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
        size: watch ? 26 : 24,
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
  const _SettingsCard({required this.children, this.watch = false});

  final List<Widget> children;
  final bool watch;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(watch ? 24 : 28),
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
    this.size = 44,
  });

  final IconData icon;
  final Color background;
  final Color foreground;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      child: Icon(icon, color: foreground),
    );
  }
}
