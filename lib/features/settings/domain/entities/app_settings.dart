enum AppThemePreference { system, light, dark }

class AppSettings {
  const AppSettings({required this.themePreference});

  final AppThemePreference themePreference;

  AppSettings copyWith({AppThemePreference? themePreference}) {
    return AppSettings(
      themePreference: themePreference ?? this.themePreference,
    );
  }
}
