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
    final themeName = json['themePreference'] as String?;
    final theme = AppThemePreference.values.firstWhere(
      (value) => value.name == themeName,
      orElse: () => AppThemePreference.system,
    );

    return AppSettings(
      themePreference: theme,
      quickAnimations: json['quickAnimations'] as bool? ?? false,
      hapticsEnabled: json['hapticsEnabled'] as bool? ?? true,
    );
  }
}
