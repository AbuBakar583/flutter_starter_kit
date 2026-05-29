import '../entities/app_settings.dart';

abstract interface class SettingsRepository {
  Stream<AppSettings> watchSettings();

  Future<void> updateThemePreference(AppThemePreference preference);
}
