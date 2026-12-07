import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../app/theme/app_motion.dart';
import '../../../shared/widgets/brand_mark.dart';
import '../application/settings_controller.dart';
import '../domain/app_settings.dart';

Future<void> showSettingsSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    constraints: const BoxConstraints(maxWidth: 680),
    builder: (_) => const SettingsSheet(),
  );
}

class SettingsSheet extends StatelessWidget {
  const SettingsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<SettingsController>();
    final settings = controller.settings;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final motion = AppMotion.of(context);

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.9,
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 2, 22, 34),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const BrandMark(size: 44),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('设置', style: theme.textTheme.headlineMedium),
                          Text(
                            '把 Every ToDo 调成你喜欢的样子',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: '关闭设置',
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                const _SectionTitle(label: '外观'),
                const SizedBox(height: 12),
                SegmentedButton<AppThemePreference>(
                  segments: const <ButtonSegment<AppThemePreference>>[
                    ButtonSegment<AppThemePreference>(
                      value: AppThemePreference.system,
                      icon: Icon(Icons.brightness_auto_rounded),
                      label: Text('跟随系统'),
                    ),
                    ButtonSegment<AppThemePreference>(
                      value: AppThemePreference.light,
                      icon: Icon(Icons.light_mode_rounded),
                      label: Text('浅色'),
                    ),
                    ButtonSegment<AppThemePreference>(
                      value: AppThemePreference.dark,
                      icon: Icon(Icons.dark_mode_rounded),
                      label: Text('深色'),
                    ),
                  ],
                  selected: <AppThemePreference>{settings.themePreference},
                  onSelectionChanged: (selection) {
                    controller.setThemePreference(selection.first);
                  },
                ),
                const SizedBox(height: 26),
                const _SectionTitle(label: '动效与反馈'),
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
                      title: const Text('快速模式'),
                      subtitle: const Text('只保留勾选、切换和短促反馈，跳过长时庆祝动效。'),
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
                      title: const Text('触感反馈'),
                      subtitle: const Text('在支持的设备上，完成任务时给出轻柔触感。'),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 6,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer.withValues(alpha: 0.62),
                    borderRadius: BorderRadius.circular(24),
                  ),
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
                              ? '当前使用 MD3E 快速动效：反馈更利落，仍保留完成任务时的即时满足感。'
                              : '当前使用完整 MD3E 动效：弹簧、彩纸与庆祝提示会一起出现。',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                const _SectionTitle(label: '跨平台'),
                const SizedBox(height: 12),
                _SettingsCard(
                  children: [
                    const ListTile(
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 4,
                      ),
                      leading: Icon(Icons.devices_rounded),
                      title: Text('Android · iOS · macOS · Linux · Windows'),
                      subtitle: Text('共享同一套 Flutter 业务核心与响应式界面。'),
                    ),
                    const Divider(height: 1, indent: 72),
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 4,
                      ),
                      leading: const Icon(Icons.phone_android_rounded),
                      title: const Text('HarmonyOS'),
                      subtitle: const Text('通过 Flutter OHOS 工具链接入，核心层无需改动。'),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: scheme.secondaryContainer,
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Text(
                          '适配层',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: scheme.onSecondaryContainer,
                          ),
                        ),
                      ),
                    ),
                    const Divider(height: 1, indent: 72),
                    const ListTile(
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 4,
                      ),
                      leading: Icon(Icons.watch_rounded),
                      title: Text('手表端'),
                      subtitle: Text('路线图中：将复用领域模型与仓储接口，单独设计小屏交互。'),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Center(
                  child: Text(
                    'Every ToDo · 0.1.0\n每一件小事，都算数。',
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
      ),
    );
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
          ?.copyWith(fontWeight: FontWeight.w800),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: scheme.outlineVariant.withValues(alpha: 0.55),
        ),
      ),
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
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Icon(icon, color: foreground),
    );
  }
}
