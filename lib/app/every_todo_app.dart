import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../features/settings/application/settings_controller.dart';
import '../features/settings/domain/app_settings.dart';
import '../features/todos/presentation/home_shell.dart';
import '../l10n/l10n.dart';
import 'theme/app_theme.dart';

class EveryTodoApp extends StatelessWidget {
  const EveryTodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsController>().settings;
    final themeMode = switch (settings.themePreference) {
      AppThemePreference.system => ThemeMode.system,
      AppThemePreference.light => ThemeMode.light,
      AppThemePreference.dark => ThemeMode.dark,
    };

    return MaterialApp(
      onGenerateTitle: (context) => context.l10n.appTitle,
      debugShowCheckedModeBanner: false,
      locale: _localeFor(settings.languagePreference),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: AppTheme.light(quickAnimations: settings.quickAnimations),
      darkTheme: AppTheme.dark(quickAnimations: settings.quickAnimations),
      themeMode: themeMode,
      themeAnimationStyle: AnimationStyle(
        duration: settings.quickAnimations
            ? Durations.short3
            : Durations.medium2,
        curve: Easing.emphasizedDecelerate,
      ),
      home: const HomeShell(),
    );
  }
}

Locale? _localeFor(AppLanguagePreference preference) {
  return switch (preference) {
    AppLanguagePreference.system => null,
    AppLanguagePreference.zh => const Locale('zh'),
    AppLanguagePreference.en => const Locale('en'),
  };
}
