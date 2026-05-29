import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/app_settings.dart';
import '../providers/settings_providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings =
        ref.watch(appSettingsProvider).asData?.value ??
        const AppSettings(themePreference: AppThemePreference.system);
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('App settings', style: textTheme.headlineSmall),
                  const SizedBox(height: 12),
                  Text(
                    'Use this feature as the home for user preferences, remote config toggles, and app-level presentation settings.',
                    style: textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 20),
                  Text('Theme mode', style: textTheme.titleMedium),
                  const SizedBox(height: 12),
                  SegmentedButton<AppThemePreference>(
                    segments: const [
                      ButtonSegment(
                        value: AppThemePreference.system,
                        label: Text('System'),
                        icon: Icon(Icons.brightness_auto_outlined),
                      ),
                      ButtonSegment(
                        value: AppThemePreference.light,
                        label: Text('Light'),
                        icon: Icon(Icons.light_mode_outlined),
                      ),
                      ButtonSegment(
                        value: AppThemePreference.dark,
                        label: Text('Dark'),
                        icon: Icon(Icons.dark_mode_outlined),
                      ),
                    ],
                    selected: {settings.themePreference},
                    onSelectionChanged: (selection) async {
                      final preference = selection.first;
                      await ref
                          .read(updateThemePreferenceUseCaseProvider)
                          .call(preference);
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Starter-kit notes', style: textTheme.titleLarge),
                  const SizedBox(height: 12),
                  const Text(
                    'Keep app-level concerns here, not inside individual features.',
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Examples: theme, locale, notification preferences, experiments, and onboarding state.',
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'If settings become complex, add dedicated models, mappers, and persistent local data sources.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
