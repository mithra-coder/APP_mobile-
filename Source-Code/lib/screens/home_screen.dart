import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onExplore,
    required this.onOpenSaved,
  });

  final VoidCallback onExplore;
  final VoidCallback onOpenSaved;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            AppConstants.appName,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            AppConstants.appTagline,
            style: theme.textTheme.titleMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colors.primary, colors.tertiary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'PROJECT FOUNDATION READY',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colors.onPrimary.withValues(alpha: 0.8),
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Welcome to ${AppConstants.appName}',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: colors.onPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'An offline-first Flutter Android shell configured for clean architecture and APK generation.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onPrimary.withValues(alpha: 0.9),
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: onExplore,
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.onPrimary,
                    foregroundColor: colors.primary,
                  ),
                  icon: const Icon(Icons.explore),
                  label: const Text('Explore workspace'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Card(
            color: colors.surfaceContainerLow,
            child: ListTile(
              leading: Icon(Icons.bookmark_outline, color: colors.primary),
              title: const Text('Saved Items'),
              subtitle: const Text('Local offline-first storage via SharedPreferences'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: onOpenSaved,
            ),
          ),
          const SizedBox(height: 10),
          Card(
            color: colors.surfaceContainerLow,
            child: const ListTile(
              leading: Icon(Icons.android),
              title: Text('Android APK Ready'),
              subtitle: Text('Package: ${AppConstants.packageId} (v${AppConstants.appVersion})'),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            color: colors.surfaceContainerLow,
            child: const ListTile(
              leading: Icon(Icons.layers_outlined),
              title: Text('Clean Architecture'),
              subtitle: Text('core, models, providers, routes, screens, services, theme, utils, widgets'),
            ),
          ),
        ],
      ),
    );
  }
}
