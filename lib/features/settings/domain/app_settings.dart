enum AppThemePreference { system, light, dark }

enum AppLanguagePreference {
  system,
  zh,
  zhHant,
  en,
  es,
  fr,
  de,
  pt,
  ru,
  it,
  tr,
  ar,
  hi,
  ja,
  ko,
  id,
  vi,
}

class AppSettings {
  const AppSettings({
    this.themePreference = AppThemePreference.system,
    this.languagePreference = AppLanguagePreference.system,
    this.quickAnimations = false,
    this.hapticsEnabled = true,
    this.notificationsEnabled = true,
    this.notificationLeadMinutes = 10,
  });

  final AppThemePreference themePreference;
  final AppLanguagePreference languagePreference;
  final bool quickAnimations;
  final bool hapticsEnabled;
  final bool notificationsEnabled;
  final int notificationLeadMinutes;

  AppSettings copyWith({
    AppThemePreference? themePreference,
    AppLanguagePreference? languagePreference,
    bool? quickAnimations,
    bool? hapticsEnabled,
    bool? notificationsEnabled,
    int? notificationLeadMinutes,
  }) {
    return AppSettings(
      themePreference: themePreference ?? this.themePreference,
      languagePreference: languagePreference ?? this.languagePreference,
      quickAnimations: quickAnimations ?? this.quickAnimations,
      hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      notificationLeadMinutes:
          notificationLeadMinutes ?? this.notificationLeadMinutes,
    );
  }

  Map<String, Object?> toJson() => <String, Object?>{
    'themePreference': themePreference.name,
    'languagePreference': languagePreference.name,
    'quickAnimations': quickAnimations,
    'hapticsEnabled': hapticsEnabled,
    'notificationsEnabled': notificationsEnabled,
    'notificationLeadMinutes': notificationLeadMinutes,
  };

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    final themeValue = json['themePreference'];
    final theme = themeValue is String
        ? AppThemePreference.values.firstWhere(
            (value) => value.name == themeValue,
            orElse: () => AppThemePreference.system,
          )
        : AppThemePreference.system;
    final languageValue = json['languagePreference'];
    final language = languageValue is String
        ? AppLanguagePreference.values.firstWhere(
            (value) => value.name == languageValue,
            orElse: () => AppLanguagePreference.system,
          )
        : AppLanguagePreference.system;
    final quickValue = json['quickAnimations'];
    final hapticsValue = json['hapticsEnabled'];
    final notificationsValue = json['notificationsEnabled'];
    final leadValue = json['notificationLeadMinutes'];

    return AppSettings(
      themePreference: theme,
      languagePreference: language,
      quickAnimations: quickValue is bool ? quickValue : false,
      hapticsEnabled: hapticsValue is bool ? hapticsValue : true,
      notificationsEnabled: notificationsValue is bool
          ? notificationsValue
          : true,
      notificationLeadMinutes: leadValue is int && leadValue >= 0
          ? leadValue
          : 10,
    );
  }
}
