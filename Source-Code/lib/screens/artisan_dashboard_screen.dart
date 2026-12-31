import 'package:material_ui/material_ui.dart';

import '../models/artisan_profile.dart';
import '../models/user_profile.dart';
import '../theme/app_theme.dart';
import '../widgets/heritage_card.dart';
import '../widgets/kolam_pattern.dart';
import 'artisan_profile_screen.dart';
import 'learning_section_screen.dart';
import 'mentorship_requests_screen.dart';
import 'messaging_screen.dart';
import 'notifications_screen.dart';

/// Dedicated dashboard for registered Artisans with profile details,
/// quick metrics, navigation menu, and craft-sharing features.
class ArtisanDashboardScreen extends StatelessWidget {
  const ArtisanDashboardScreen({
    super.key,
    required this.profile,
    required this.savedCount,
    required this.onExplore,
    required this.onOpenSaved,
    required this.onOpenAccount,
    required this.onLogout,
    this.artisanProfile,
    this.onArtisanProfileSaved,
  });

  final UserProfile profile;
  final int savedCount;
  final VoidCallback onExplore;
  final VoidCallback onOpenSaved;
  final VoidCallback onOpenAccount;
  final VoidCallback onLogout;
  final ArtisanProfile? artisanProfile;
  final ValueChanged<ArtisanProfile>? onArtisanProfileSaved;

  void _showFeatureNotice(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        children: [
          Row(
            children: [
              const MandalaBadge(size: 46),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Artisan Studio', style: theme.textTheme.headlineMedium),
                    Text(
                      'Welcome back, ${profile.name}',
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: colors.primary,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Notifications',
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const NotificationsScreen(),
                    ),
                  );
                },
                icon: Icon(Icons.notifications_outlined, color: colors.primary),
              ),
              IconButton(
                tooltip: 'Log out',
                onPressed: onLogout,
                icon: Icon(Icons.logout, color: colors.primary),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppTheme.deepTerracotta,
                    AppTheme.terracotta,
                    colors.tertiary,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: KolamBackdrop(
                patternColor: const Color(0xFFFFE7C2),
                opacity: 0.14,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.turmericGold.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Text(
                          'ARTISAN PROFILE',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: const Color(0xFFFFF3D6),
                            letterSpacing: 0.9,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        profile.name,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: const Color(0xFFFFFAF2),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        profile.email,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFFF7EADA),
                        ),
                      ),
                      Text(
                        profile.phone,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFFF7EADA),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: HeritageCard(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('3', style: theme.textTheme.headlineSmall),
                      Text('Crafts Shared', style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: HeritageCard(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('$savedCount', style: theme.textTheme.headlineSmall),
                      Text('Saved', style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: HeritageCard(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('2', style: theme.textTheme.headlineSmall),
                      Text('Workshops', style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const TempleBorderDivider(verticalPadding: 18),
          if (artisanProfile != null) ...[
            HeritageCard(
              borderColor: colors.secondary.withValues(alpha: 0.55),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text('Craft Bio', style: theme.textTheme.titleMedium),
                      const Spacer(),
                      Text(
                        '${artisanProfile!.experienceYears} yrs',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colors.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${artisanProfile!.traditionalSkill} · ${artisanProfile!.location} · ${artisanProfile!.language}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(artisanProfile!.bio, style: theme.textTheme.bodyMedium),
                ],
              ),
            ),
            const SizedBox(height: 14),
          ],
          Text('Artisan Menu', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => ArtisanProfileScreen(
                    initialProfile: artisanProfile,
                    onSaved: onArtisanProfileSaved ?? (_) {},
                  ),
                ),
              );
            },
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.badge_outlined, color: colors.primary),
              title: Text(
                artisanProfile == null
                    ? 'Create Artisan Profile'
                    : 'Edit Artisan Profile',
              ),
              subtitle: const Text(
                'Photo, skill, experience, location, language & bio',
              ),
              trailing: const Icon(Icons.arrow_forward),
            ),
          ),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      const MentorshipRequestsScreen(isArtisanView: true),
                ),
              );
            },
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.handshake_outlined, color: colors.secondary),
              title: const Text('Mentorship Requests'),
              subtitle: const Text('View, accept, or reject learner requests'),
              trailing: const Icon(Icons.arrow_forward),
            ),
          ),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => LearningSectionScreen(
                    canUpload: true,
                    authorName: profile.name,
                  ),
                ),
              );
            },
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.add_circle_outline, color: colors.primary),
              title: const Text('Share a Traditional Skill'),
              subtitle: const Text('Upload lessons with images & video links'),
              trailing: const Icon(Icons.arrow_forward),
            ),
          ),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => MessagingScreen(
                    currentUserName: profile.name,
                    currentUserRole: profile.role.label,
                  ),
                ),
              );
            },
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.chat_outlined, color: colors.tertiary),
              title: const Text('Messages'),
              subtitle: const Text('Chat with learners about lessons & mentorship'),
              trailing: const Icon(Icons.arrow_forward),
            ),
          ),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: () => _showFeatureNotice(
              context,
              'Workshop scheduling will open here.',
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.event_outlined, color: colors.secondary),
              title: const Text('Manage Workshops'),
              subtitle: const Text('Host live demos for interested learners'),
              trailing: const Icon(Icons.arrow_forward),
            ),
          ),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: onExplore,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.explore_outlined, color: colors.tertiary),
              title: const Text('Explore Heritage Catalog'),
              subtitle: const Text('Browse traditions, crafts, and festivals'),
              trailing: const Icon(Icons.arrow_forward),
            ),
          ),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: onOpenSaved,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.bookmark_outline, color: colors.primary),
              title: const Text('Saved References'),
              subtitle: Text('$savedCount bookmarked offline stories'),
              trailing: const Icon(Icons.arrow_forward),
            ),
          ),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: onOpenAccount,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.settings_outlined),
              title: Text('Account & Appearance'),
              subtitle: Text('Switch theme mode or manage session'),
              trailing: Icon(Icons.arrow_forward),
            ),
          ),
        ],
      ),
    );
  }
}
