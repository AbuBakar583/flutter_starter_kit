import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/providers/auth_providers.dart';
import '../../features/posts/presentation/providers/posts_providers.dart';
import '../router/app_router.dart';

class AppShell extends ConsumerWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(authSessionProvider).asData?.value;
    final shellState = _ShellState.fromIndex(navigationShell.currentIndex);

    return Scaffold(
      appBar: AppBar(
        title: Text(shellState.title),
        actions: [
          if (navigationShell.currentIndex == 1)
            IconButton(
              onPressed: () => ref.invalidate(postsProvider),
              icon: const Icon(Icons.refresh),
              tooltip: 'Refresh posts',
            ),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              onPressed: () => context.pushNamed(AppRoute.auth.name),
              tooltip: session == null ? 'Sign in' : 'Account',
              icon: CircleAvatar(
                radius: 14,
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                child: Text(
                  session?.initials ?? 'IN',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ),
            ),
          ),
        ],
      ),
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.space_dashboard_outlined),
            selectedIcon: Icon(Icons.space_dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.article_outlined),
            selectedIcon: Icon(Icons.article),
            label: 'Posts',
          ),
          NavigationDestination(
            icon: Icon(Icons.tune_outlined),
            selectedIcon: Icon(Icons.tune),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

class _ShellState {
  const _ShellState(this.title);

  final String title;

  static _ShellState fromIndex(int index) {
    return switch (index) {
      0 => const _ShellState('Dashboard'),
      1 => const _ShellState('Posts'),
      2 => const _ShellState('Settings'),
      _ => const _ShellState('Enterprise Starter Kit'),
    };
  }
}
