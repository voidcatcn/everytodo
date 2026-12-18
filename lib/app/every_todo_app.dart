import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/device/device_type.dart';
import '../core/device/device_type_detector.dart';
import '../features/settings/application/settings_controller.dart';
import '../features/settings/domain/app_settings.dart';
import '../features/todos/presentation/home_shell.dart';
import '../l10n/l10n.dart';
import '../shared/widgets/device_compatibility_gate.dart';
import 'theme/app_theme.dart';

class EveryTodoApp extends StatelessWidget {
  const EveryTodoApp({super.key, this.deviceTarget, this.deviceDetector});

  final DeviceTarget? deviceTarget;
  final DeviceTypeDetector? deviceDetector;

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
      localeListResolutionCallback: _resolveLocale,
      theme: AppTheme.light(quickAnimations: settings.quickAnimations),
      darkTheme: AppTheme.dark(quickAnimations: settings.quickAnimations),
      themeMode: themeMode,
      themeAnimationStyle: AnimationStyle(
        duration: settings.quickAnimations
            ? Durations.short3
            : Durations.medium2,
        curve: Easing.emphasizedDecelerate,
      ),
      home: DeviceCompatibilityGate(
        target: deviceTarget ?? DeviceTarget.configured,
        detector: deviceDetector ?? const PlatformDeviceTypeDetector(),
        child: const HomeShell(),
      ),
    );
  }
}

Locale? _localeFor(AppLanguagePreference preference) {
  return switch (preference) {
    AppLanguagePreference.system => null,
    AppLanguagePreference.zh => const Locale('zh'),
    AppLanguagePreference.zhHant => const Locale.fromSubtags(
      languageCode: 'zh',
      scriptCode: 'Hant',
    ),
    AppLanguagePreference.en => const Locale('en'),
    AppLanguagePreference.es => const Locale('es'),
    AppLanguagePreference.fr => const Locale('fr'),
    AppLanguagePreference.de => const Locale('de'),
    AppLanguagePreference.pt => const Locale('pt'),
    AppLanguagePreference.ru => const Locale('ru'),
    AppLanguagePreference.it => const Locale('it'),
    AppLanguagePreference.tr => const Locale('tr'),
    AppLanguagePreference.ar => const Locale('ar'),
    AppLanguagePreference.hi => const Locale('hi'),
    AppLanguagePreference.ja => const Locale('ja'),
    AppLanguagePreference.ko => const Locale('ko'),
    AppLanguagePreference.id => const Locale('id'),
    AppLanguagePreference.vi => const Locale('vi'),
  };
}

Locale _resolveLocale(List<Locale>? preferred, Iterable<Locale> supported) {
  final supportedLocales = supported.toList(growable: false);
  for (final candidate in preferred ?? const <Locale>[]) {
    for (final locale in supportedLocales) {
      if (candidate.languageCode == locale.languageCode &&
          candidate.scriptCode != null &&
          candidate.scriptCode == locale.scriptCode) {
        return locale;
      }
    }

    if (candidate.languageCode == 'zh') {
      final isTraditional =
          candidate.countryCode == 'TW' ||
          candidate.countryCode == 'HK' ||
          candidate.countryCode == 'MO';
      if (isTraditional) {
        for (final locale in supportedLocales) {
          if (locale.languageCode == 'zh' && locale.scriptCode == 'Hant') {
            return locale;
          }
        }
      }
    }

    for (final locale in supportedLocales) {
      if (candidate.languageCode == locale.languageCode &&
          locale.scriptCode == null) {
        return locale;
      }
    }

    for (final locale in supportedLocales) {
      if (candidate.languageCode == locale.languageCode) return locale;
    }
  }
  return const Locale('en');
}
