import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/in_memory_settings_repository.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/repositories/settings_repository.dart';
import '../../domain/usecases/update_theme_preference_usecase.dart';
import '../../domain/usecases/watch_settings_usecase.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  final repository = InMemorySettingsRepository();
  ref.onDispose(repository.dispose);
  return repository;
});

final watchSettingsUseCaseProvider = Provider<WatchSettingsUseCase>((ref) {
  return WatchSettingsUseCase(ref.read(settingsRepositoryProvider));
});

final updateThemePreferenceUseCaseProvider =
    Provider<UpdateThemePreferenceUseCase>((ref) {
      return UpdateThemePreferenceUseCase(ref.read(settingsRepositoryProvider));
    });

final appSettingsProvider = StreamProvider<AppSettings>((ref) {
  return ref.read(watchSettingsUseCaseProvider).call();
});

final appThemeModeProvider = Provider<ThemeMode>((ref) {
  final preference =
      ref.watch(appSettingsProvider).asData?.value.themePreference ??
      AppThemePreference.system;

  return switch (preference) {
    AppThemePreference.system => ThemeMode.system,
    AppThemePreference.light => ThemeMode.light,
    AppThemePreference.dark => ThemeMode.dark,
  };
});
