enum AppThemePreference { system, light, dark }

class AppSettings {
  const AppSettings({
    this.themePreference = AppThemePreference.system,
    this.quickAnimations = false,
    this.hapticsEnabled = true,
  });

  final AppThemePreference themePreference;
  final bool quickAnimations;
  final bool hapticsEnabled;

  AppSettings copyWith({
    AppThemePreference? themePreference,
    bool? quickAnimations,
    bool? hapticsEnabled,
  }) {
    return AppSettings(
      themePreference: themePreference ?? this.themePreference,
      quickAnimations: quickAnimations ?? this.quickAnimations,
      hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
    );
  }

  Map<String, Object?> toJson() => <String, Object?>{
    'themePreference': themePreference.name,
    'quickAnimations': quickAnimations,
    'hapticsEnabled': hapticsEnabled,
  };

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    final themeValue = json['themePreference'];
    final theme = themeValue is String
        ? AppThemePreference.values.firstWhere(
            (value) => value.name == themeValue,
            orElse: () => AppThemePreference.system,
          )
        : AppThemePreference.system;
    final quickValue = json['quickAnimations'];
    final hapticsValue = json['hapticsEnabled'];

    return AppSettings(
      themePreference: theme,
      quickAnimations: quickValue is bool ? quickValue : false,
      hapticsEnabled: hapticsValue is bool ? hapticsValue : true,
    );
  }
}
