import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/user_profile.dart';
import '../theme/app_theme.dart';
import '../widgets/heritage_card.dart';
import '../widgets/kolam_pattern.dart';
import 'login_screen.dart';
import 'register_screen.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
    required this.onRegistered,
    required this.isLoggedIn,
    required this.onLoggedIn,
    required this.onLogout,
    this.userProfile,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;
  final ValueChanged<UserProfile> onRegistered;
  final bool isLoggedIn;
  final ValueChanged<String> onLoggedIn;
  final VoidCallback onLogout;
  final UserProfile? userProfile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Center(
            child: Column(
              children: [
                const MandalaBadge(size: 72),
                const SizedBox(height: 12),
                Text(AppConstants.appName, style: theme.textTheme.headlineMedium),
                const SizedBox(height: 4),
                Text(
                  AppConstants.appTagline,
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const TempleBorderDivider(verticalPadding: 18),
          HeritageCard(
            onTap: isLoggedIn
                ? null
                : () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => LoginScreen(
                          initialEmail: userProfile?.email ?? '',
                          onLoggedIn: onLoggedIn,
                          onRegistered: onRegistered,
                        ),
                      ),
                    );
                  },
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: colors.primary.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    isLoggedIn ? Icons.badge_outlined : Icons.login,
                    color: colors.primary,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isLoggedIn
                            ? (userProfile?.name ?? 'Signed In')
                            : 'Sign In',
                        style: theme.textTheme.titleMedium,
                      ),
                      Text(
                        isLoggedIn
                            ? '${userProfile?.role.label ?? 'Member'} · ${userProfile?.email ?? 'Active session'}'
                            : 'Access your MarabuBridge account',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                if (isLoggedIn)
                  TextButton.icon(
                    onPressed: onLogout,
                    icon: const Icon(Icons.logout, size: 18),
                    label: const Text('Log out'),
                  )
                else
                  Icon(Icons.arrow_forward, color: colors.onSurfaceVariant),
              ],
            ),
          ),
          if (!isLoggedIn) ...[
            const SizedBox(height: 10),
            HeritageCard(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => RegisterScreen(
                      initialProfile: userProfile,
                      onRegistered: onRegistered,
                    ),
                  ),
                );
              },
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Icon(Icons.person_add_outlined, color: colors.tertiary),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      userProfile == null
                          ? 'New here? Register as Artisan or Learner'
                          : 'Update registration details',
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                  Icon(Icons.arrow_forward, color: colors.onSurfaceVariant),
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),
          HeritageCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.palette_outlined, color: colors.primary),
                    const SizedBox(width: 10),
                    Text('Appearance', style: theme.textTheme.titleMedium),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<ThemeMode>(
                    segments: const [
                      ButtonSegment(value: ThemeMode.system, label: Text('System')),
                      ButtonSegment(value: ThemeMode.light, label: Text('Light')),
                      ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
                    ],
                    selected: {themeMode},
                    onSelectionChanged: (selection) {
                      if (selection.isNotEmpty) {
                        onThemeModeChanged(selection.first);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          HeritageCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Earthy Heritage Palette', style: theme.textTheme.titleMedium),
                const SizedBox(height: 12),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _Swatch(color: AppTheme.terracotta, label: 'Terracotta'),
                    _Swatch(color: AppTheme.turmericGold, label: 'Turmeric'),
                    _Swatch(color: AppTheme.peacockTeal, label: 'Peacock'),
                    _Swatch(color: AppTheme.sandstone, label: 'Sandstone', bordered: true),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          HeritageCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: const Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.auto_awesome_outlined),
                  title: Text('Patterns & Typography'),
                  subtitle: Text(
                    'Pulli-kolam lattice, zari dividers, lotus mandala, and readable serif/sans pairings.',
                  ),
                ),
                Divider(),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.offline_bolt_outlined),
                  title: Text('Offline-first design'),
                  subtitle: Text(
                    'Bookmarks and theme preferences stay stored locally on the device.',
                  ),
                ),
                Divider(),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.android),
                  title: Text('Android Package'),
                  subtitle: Text(
                    '${AppConstants.packageId} · v${AppConstants.appVersion}',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({
    required this.color,
    required this.label,
    this.bordered = false,
  });

  final Color color;
  final String label;
  final bool bordered;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: bordered ? Border.all(color: AppTheme.sandBorder, width: 1.5) : null,
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12)),
      ],
    );
  }
}
