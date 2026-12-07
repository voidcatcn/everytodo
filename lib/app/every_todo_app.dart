import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../features/settings/application/settings_controller.dart';
import '../features/settings/domain/app_settings.dart';
import '../features/todos/presentation/home_shell.dart';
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
      title: 'Every ToDo',
      debugShowCheckedModeBanner: false,
      locale: const Locale('zh', 'CN'),
      supportedLocales: const <Locale>[Locale('zh', 'CN'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: AppTheme.light(quickAnimations: settings.quickAnimations),
      darkTheme: AppTheme.dark(quickAnimations: settings.quickAnimations),
      themeMode: themeMode,
      themeAnimationStyle: AnimationStyle(
        duration: settings.quickAnimations
            ? const Duration(milliseconds: 120)
            : const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
      ),
      home: const HomeShell(),
    );
  }
}
