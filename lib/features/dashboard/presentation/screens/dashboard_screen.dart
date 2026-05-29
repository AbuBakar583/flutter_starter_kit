import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/widgets/feature_overview_card.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../settings/domain/entities/app_settings.dart';
import '../../../settings/presentation/providers/settings_providers.dart';
import '../../../../app/router/app_router.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(authSessionProvider).asData?.value;
    final settings = ref.watch(appSettingsProvider).asData?.value;
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).colorScheme.primaryContainer,
            Theme.of(context).colorScheme.surface,
          ],
        ),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text('Multi-feature starter kit', style: textTheme.headlineMedium),
            const SizedBox(height: 12),
            Text(
              'A scalable Flutter foundation with feature-first boundaries, routed shell navigation, theme settings, demo auth, and a full data-driven posts feature.',
              style: textTheme.bodyLarge,
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                Chip(
                  avatar: const Icon(Icons.layers_outlined, size: 18),
                  label: const Text('Feature-first modules'),
                ),
                Chip(
                  avatar: const Icon(Icons.route_outlined, size: 18),
                  label: const Text('GoRouter shell'),
                ),
                Chip(
                  avatar: const Icon(Icons.hub_outlined, size: 18),
                  label: Text(
                    session == null
                        ? 'No active session'
                        : 'Signed in as ${session.role}',
                  ),
                ),
                Chip(
                  avatar: const Icon(Icons.palette_outlined, size: 18),
                  label: Text(
                    'Theme: ${_labelForTheme(settings?.themePreference ?? AppThemePreference.system)}',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            FeatureOverviewCard(
              title: 'Posts feature',
              description:
                  'End-to-end example with remote fetch, local cache, repository contract, use case, and UI status for live vs cached data.',
              icon: Icons.article_outlined,
              accentColor: Theme.of(context).colorScheme.primary,
              actionLabel: 'Open posts',
              onTap: () => context.goNamed(AppRoute.posts.name),
            ),
            const SizedBox(height: 16),
            FeatureOverviewCard(
              title: 'Settings feature',
              description:
                  'App-wide settings module that owns theme preference state and exposes it through providers the app shell can consume.',
              icon: Icons.tune_outlined,
              accentColor: Theme.of(context).colorScheme.tertiary,
              actionLabel: 'Open settings',
              onTap: () => context.goNamed(AppRoute.settings.name),
            ),
            const SizedBox(height: 16),
            FeatureOverviewCard(
              title: 'Auth feature',
              description:
                  'Demo account flow with repository and use-case boundaries so teams can later swap the implementation with a real backend.',
              icon: Icons.verified_user_outlined,
              accentColor: Theme.of(context).colorScheme.secondary,
              actionLabel: session == null
                  ? 'Sign in demo user'
                  : 'Open account',
              onTap: () => context.pushNamed(AppRoute.auth.name),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'What to copy for new features',
                      style: textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      '1. Create `data`, `domain`, and `presentation` folders inside the new feature.',
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '2. Define domain entities, repository contracts, and use cases before wiring UI.',
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '3. Register the feature route in the app router and add it to the shell when it is top-level.',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _labelForTheme(AppThemePreference preference) {
    return switch (preference) {
      AppThemePreference.system => 'System',
      AppThemePreference.light => 'Light',
      AppThemePreference.dark => 'Dark',
    };
  }
}
