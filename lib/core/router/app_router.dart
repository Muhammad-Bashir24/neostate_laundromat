import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../widgets/app_error_view.dart';
import 'app_routes.dart';

part 'app_router.g.dart';

/// Centralized [GoRouter] instance provided via Riverpod.
///
/// Register feature routes here as independent features are added.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: AppRoutes.homePath,
    debugLogDiagnostics: false,
    routes: [
      GoRoute(
        path: AppRoutes.homePath,
        name: AppRoutes.homeName,
        builder: (context, state) => const _FoundationPlaceholderPage(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: AppErrorView(
        message: 'Page not found: ${state.uri.path}',
        onRetry: () => context.go(AppRoutes.homePath),
      ),
    ),
  );
}

class _FoundationPlaceholderPage extends StatelessWidget {
  const _FoundationPlaceholderPage();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Neostate Laundromat')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.architecture,
                size: 56,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text(
                'Architecture Foundation Ready',
                style: theme.textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Clean Architecture + Riverpod + GoRouter',
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
