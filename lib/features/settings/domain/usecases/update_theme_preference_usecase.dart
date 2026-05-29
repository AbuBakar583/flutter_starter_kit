import '../entities/app_settings.dart';
import '../repositories/settings_repository.dart';

class UpdateThemePreferenceUseCase {
  UpdateThemePreferenceUseCase(this._repository);

  final SettingsRepository _repository;

  Future<void> call(AppThemePreference preference) {
    return _repository.updateThemePreference(preference);
  }
}
