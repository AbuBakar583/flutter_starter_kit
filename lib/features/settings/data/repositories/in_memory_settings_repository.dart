import 'dart:async';

import '../../domain/entities/app_settings.dart';
import '../../domain/repositories/settings_repository.dart';

class InMemorySettingsRepository implements SettingsRepository {
  InMemorySettingsRepository();

  final StreamController<AppSettings> _controller =
      StreamController<AppSettings>.broadcast();

  AppSettings _settings = const AppSettings(
    themePreference: AppThemePreference.system,
  );

  @override
  Stream<AppSettings> watchSettings() async* {
    yield _settings;
    yield* _controller.stream;
  }

  @override
  Future<void> updateThemePreference(AppThemePreference preference) async {
    _settings = _settings.copyWith(themePreference: preference);
    _controller.add(_settings);
  }

  void dispose() {
    _controller.close();
  }
}
